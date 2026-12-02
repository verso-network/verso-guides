// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

// VERSO starter: generative art drawn by the contract itself.
// Each mint gets a random seed. The contract turns that seed into an SVG
// every time someone looks, so the art lives on chain with no server and no IPFS.
// Change the drawing in `_draw` and the colors in `_palette`.
// Guide: guides/onchain-svg.md
// Keep the collection name free of double quotes and backslashes: it goes straight into the JSON.

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {ERC2981} from "@openzeppelin/contracts/token/common/ERC2981.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {Ownable2Step} from "@openzeppelin/contracts/access/Ownable2Step.sol";
import {Strings} from "@openzeppelin/contracts/utils/Strings.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract OnchainSVG is ERC721, ERC2981, Ownable2Step {
    using Strings for uint256;

    uint256 public immutable maxSupply;
    uint256 public price; // in wei. 0 = free mint
    uint256 public totalMinted;
    bool public mintOpen;

    mapping(uint256 tokenId => bytes32) public seedOf;

    constructor(
        string memory name_,
        string memory symbol_,
        uint256 maxSupply_,
        uint256 price_,
        address royaltyReceiver,
        uint96 royaltyBps
    ) ERC721(name_, symbol_) Ownable(msg.sender) {
        require(maxSupply_ > 0, "max supply is 0");
        maxSupply = maxSupply_;
        price = price_;
        _setDefaultRoyalty(royaltyReceiver, royaltyBps);
    }

    // ---------- minting ----------

    function mint() external payable {
        require(mintOpen, "mint closed");
        require(msg.value == price, "wrong amount sent");
        _mintOne(msg.sender);
    }

    function ownerMint(address to) external onlyOwner {
        _mintOne(to);
    }

    function _mintOne(address to) private {
        require(totalMinted < maxSupply, "sold out");
        uint256 tokenId = ++totalMinted; // first token is #1
        // Random enough for art. Not random enough for a lottery.
        seedOf[tokenId] = keccak256(abi.encode(block.prevrandao, block.timestamp, tokenId, to));
        _safeMint(to, tokenId);
    }

    // ---------- the art ----------

    function _palette(uint256 i) internal pure returns (string memory) {
        string[6] memory colors = ["#0b0b0b", "#f2efe6", "#ff3b1f", "#1f4bff", "#ffd400", "#00b37a"];
        return colors[i % colors.length];
    }

    /// Turn a seed into an SVG. Every number here comes from the seed,
    /// so the same token always draws the same picture.
    function _draw(bytes32 seed) internal pure returns (string memory svg, uint256 shapes) {
        uint256 r = uint256(seed);
        shapes = 3 + (r % 8); // 3 to 10 circles
        svg = string.concat(
            '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 1000">',
            '<rect width="1000" height="1000" fill="',
            _palette(r >> 8),
            '"/>'
        );
        for (uint256 i = 0; i < shapes; i++) {
            uint256 h = uint256(keccak256(abi.encode(seed, i))); // a fresh random number per circle
            svg = string.concat(
                svg,
                '<circle cx="',
                (h % 1000).toString(),
                '" cy="',
                ((h >> 16) % 1000).toString(),
                '" r="',
                (40 + (h >> 32) % 260).toString(),
                '" fill="',
                _palette(1 + ((h >> 48) % 5)), // never the darkest color, so circles show on a dark background
                '" fill-opacity="0.85"/>'
            );
        }
        svg = string.concat(svg, "</svg>");
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        _requireOwned(tokenId);
        (string memory svg, uint256 shapes) = _draw(seedOf[tokenId]);
        string memory json = string.concat(
            '{"name":"',
            name(),
            " #",
            tokenId.toString(),
            '","description":"Drawn on chain.","image":"data:image/svg+xml;base64,',
            Base64.encode(bytes(svg)),
            '","attributes":[{"trait_type":"Circles","value":',
            shapes.toString(),
            "}]}"
        );
        return string.concat("data:application/json;base64,", Base64.encode(bytes(json)));
    }

    // ---------- settings and money ----------

    function setMintOpen(bool open) external onlyOwner {
        mintOpen = open;
    }

    function setPrice(uint256 newPrice) external onlyOwner {
        price = newPrice;
    }

    function setRoyalty(address receiver, uint96 bps) external onlyOwner {
        _setDefaultRoyalty(receiver, bps);
    }

    function withdraw(address payable to) external onlyOwner {
        require(to != address(0), "no address");
        (bool ok,) = to.call{value: address(this).balance}("");
        require(ok, "withdraw failed");
    }

    /// Switched off on purpose: with no owner, nobody could ever withdraw or change settings again.
    /// To hand the contract to another wallet, use transferOwnership, then acceptOwnership from that wallet.
    function renounceOwnership() public pure override {
        revert("renounce disabled");
    }

    function supportsInterface(bytes4 interfaceId) public view override(ERC721, ERC2981) returns (bool) {
        return super.supportsInterface(interfaceId);
    }
}
