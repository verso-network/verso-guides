// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {OneOfOne} from "../src/OneOfOne.sol";
import {GenerativeCollection} from "../src/GenerativeCollection.sol";
import {OnchainSVG} from "../src/OnchainSVG.sol";
import {Editions} from "../src/Editions.sol";
import {IERC721Receiver} from "@openzeppelin/contracts/token/ERC721/IERC721Receiver.sol";

contract OneOfOneTest is Test {
    OneOfOne c;
    address artist = address(this);
    address collector = makeAddr("collector");

    function setUp() public {
        c = new OneOfOne("Back", "BACK", artist, 690);
    }

    function test_ownerMints() public {
        uint256 id = c.mint(collector, "ar://piece1");
        assertEq(id, 1);
        assertEq(c.ownerOf(1), collector);
        assertEq(c.tokenURI(1), "ar://piece1");
        (address r, uint256 amt) = c.royaltyInfo(1, 1 ether);
        assertEq(r, artist);
        assertEq(amt, 0.069 ether);
    }

    function test_cannotRenounce() public {
        vm.expectRevert("renounce disabled");
        c.renounceOwnership();
    }

    function test_strangerCannotMint() public {
        vm.prank(collector);
        vm.expectRevert();
        c.mint(collector, "ar://x");
    }

    function test_emptyUriRejected() public {
        vm.expectRevert("empty uri");
        c.mint(collector, "");
    }
}

contract GenerativeTest is Test {
    GenerativeCollection c;
    address minter = makeAddr("minter");

    function setUp() public {
        c = new GenerativeCollection("Gen", "GEN", 5, 3, 0.01 ether, "ar://hidden.json", address(this), 500);
        vm.deal(minter, 1 ether);
    }

    function test_closedByDefault() public {
        vm.prank(minter);
        vm.expectRevert("mint closed");
        c.mint{value: 0.01 ether}(1);
    }

    function test_mintRevealFreeze() public {
        c.setMintOpen(true);
        vm.prank(minter);
        c.mint{value: 0.03 ether}(3);
        assertEq(c.ownerOf(3), minter);
        assertEq(c.tokenURI(2), "ar://hidden.json");
        c.setBaseURI("ar://folder/");
        assertEq(c.tokenURI(2), "ar://folder/2.json");
        c.freezeMetadata();
        vm.expectRevert("frozen");
        c.setBaseURI("ar://other/");
    }

    function test_limits() public {
        c.setMintOpen(true);
        vm.startPrank(minter);
        vm.expectRevert("wrong amount sent");
        c.mint{value: 0.01 ether}(2);
        vm.expectRevert("wallet limit");
        c.mint{value: 0.04 ether}(4);
        vm.stopPrank();
        c.ownerMint(address(this), 4);
        vm.prank(minter);
        vm.expectRevert("sold out");
        c.mint{value: 0.02 ether}(2);
    }

    function test_withdraw() public {
        c.setMintOpen(true);
        vm.prank(minter);
        c.mint{value: 0.02 ether}(2);
        address payable to = payable(makeAddr("treasury"));
        c.withdraw(to);
        assertEq(to.balance, 0.02 ether);
    }

    function test_ownerSafety() public {
        vm.expectRevert("renounce disabled");
        c.renounceOwnership();
        vm.expectRevert("no address");
        c.withdraw(payable(address(0)));
        // Handing over takes two steps: the new wallet has to accept.
        address vault = makeAddr("vault");
        c.transferOwnership(vault);
        assertEq(c.owner(), address(this));
        vm.prank(vault);
        c.acceptOwnership();
        assertEq(c.owner(), vault);
    }

    function test_reentrantMintCannotPassMaxSupply() public {
        c = new GenerativeCollection("Gen", "GEN", 5, 0, 0, "ar://hidden.json", address(this), 500);
        c.setMintOpen(true);
        Greedy g = new Greedy(c);
        vm.expectRevert(); // inner mint of 4 fails "sold out", which fails the whole thing
        g.go();
        assertEq(c.totalMinted(), 0);
    }

    function onERC721Received(address, address, uint256, bytes calldata) external pure returns (bytes4) {
        return IERC721Receiver.onERC721Received.selector;
    }

    receive() external payable {}
}

// Tries to mint more while being handed a token.
contract Greedy is IERC721Receiver {
    GenerativeCollection c;
    bool entered;

    constructor(GenerativeCollection c_) {
        c = c_;
    }

    function go() external {
        c.mint(3);
    }

    function onERC721Received(address, address, uint256, bytes calldata) external returns (bytes4) {
        if (!entered) {
            entered = true;
            c.mint(4);
        }
        return IERC721Receiver.onERC721Received.selector;
    }
}

contract OnchainSVGTest is Test {
    OnchainSVG c;
    address minter = makeAddr("minter");

    function setUp() public {
        c = new OnchainSVG("Dots", "DOTS", 2, 0, address(this), 500);
    }

    function test_mintAndRender() public {
        c.setMintOpen(true);
        vm.prank(minter);
        c.mint();
        string memory uri = c.tokenURI(1);
        assertEq(_prefix(uri, 29), "data:application/json;base64,");
        assertTrue(c.seedOf(1) != bytes32(0));
        // Same token, same picture, every time.
        assertEq(c.tokenURI(1), uri);
        emit log_string(uri);
    }

    function test_soldOut() public {
        c.setMintOpen(true);
        c.ownerMint(minter);
        c.ownerMint(minter);
        vm.expectRevert("sold out");
        c.mint();
    }

    function _prefix(string memory s, uint256 n) internal pure returns (string memory) {
        bytes memory b = bytes(s);
        bytes memory out = new bytes(n);
        for (uint256 i = 0; i < n; i++) {
            out[i] = b[i];
        }
        return string(out);
    }
}

contract EditionsTest is Test {
    Editions c;
    address minter = makeAddr("minter");

    function setUp() public {
        c = new Editions("Eds", "EDS", address(this), 500);
        vm.deal(minter, 1 ether);
    }

    function test_limitedEdition() public {
        uint256 id = c.createEdition("ar://ed1", 0.001 ether, 10, 0);
        c.setOpen(id, true);
        vm.prank(minter);
        c.mint{value: 0.005 ether}(id, 5);
        assertEq(c.balanceOf(minter, id), 5);
        assertEq(c.uri(id), "ar://ed1");
        vm.prank(minter);
        vm.expectRevert("sold out");
        c.mint{value: 0.006 ether}(id, 6);
    }

    function test_openEditionEnds() public {
        uint256 id = c.createEdition("ar://ed2", 0, 0, uint64(block.timestamp + 1 days));
        c.setOpen(id, true);
        vm.prank(minter);
        c.mint(id, 100);
        vm.warp(block.timestamp + 1 days);
        vm.prank(minter);
        vm.expectRevert("sale ended");
        c.mint(id, 1);
    }

    function test_unknownEdition() public {
        vm.expectRevert("no such edition");
        c.ownerMint(minter, 7, 1);
    }
}
