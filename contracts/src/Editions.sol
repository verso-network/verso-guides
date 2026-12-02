// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

// VERSO starter: editions. One artwork, many identical copies.
// You add each artwork as an "edition" with its own price, cap and end time.
// Open edition = no cap, sold until a time runs out. Limited edition = a cap.
// Guide: guides/editions.md

import {ERC1155} from "@openzeppelin/contracts/token/ERC1155/ERC1155.sol";
import {ERC2981} from "@openzeppelin/contracts/token/common/ERC2981.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {Ownable2Step} from "@openzeppelin/contracts/access/Ownable2Step.sol";

contract Editions is ERC1155, ERC2981, Ownable2Step {
    struct Edition {
        string uri; // metadata JSON link, e.g. "ar://abc123"
        uint256 price; // in wei, per copy. 0 = free
        uint256 maxSupply; // 0 = open edition (no cap)
        uint256 minted;
        uint64 endsAt; // unix time when sales stop. 0 = never
        bool open;
    }

    string public name;
    string public symbol;
    uint256 public editionCount;
    mapping(uint256 id => Edition) public editions;

    constructor(string memory name_, string memory symbol_, address royaltyReceiver, uint96 royaltyBps)
        ERC1155("")
        Ownable(msg.sender)
    {
        name = name_;
        symbol = symbol_;
        _setDefaultRoyalty(royaltyReceiver, royaltyBps);
    }

    /// Add a new artwork. Returns its id (first is 1). Sales start closed; call setOpen to start.
    function createEdition(string calldata uri_, uint256 price, uint256 maxSupply, uint64 endsAt)
        external
        onlyOwner
        returns (uint256 id)
    {
        require(bytes(uri_).length > 0, "empty uri");
        id = ++editionCount;
        editions[id] = Edition(uri_, price, maxSupply, 0, endsAt, false);
    }

    function mint(uint256 id, uint256 amount) external payable {
        Edition storage e = editions[id];
        require(e.open, "not on sale");
        require(e.endsAt == 0 || block.timestamp < e.endsAt, "sale ended");
        require(msg.value == e.price * amount, "wrong amount sent");
        _mintEdition(msg.sender, id, amount);
    }

    /// Free copies for you: proofs, gifts, collaborators.
    function ownerMint(address to, uint256 id, uint256 amount) external onlyOwner {
        _mintEdition(to, id, amount);
    }

    function _mintEdition(address to, uint256 id, uint256 amount) private {
        Edition storage e = editions[id];
        require(id > 0 && id <= editionCount, "no such edition");
        require(amount > 0, "amount is 0");
        require(e.maxSupply == 0 || e.minted + amount <= e.maxSupply, "sold out");
        e.minted += amount; // count first, then mint
        _mint(to, id, amount, "");
    }

    function uri(uint256 id) public view override returns (string memory) {
        require(id > 0 && id <= editionCount, "no such edition");
        return editions[id].uri;
    }

    function setOpen(uint256 id, bool open) external onlyOwner {
        require(id > 0 && id <= editionCount, "no such edition");
        editions[id].open = open;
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

    function supportsInterface(bytes4 interfaceId) public view override(ERC1155, ERC2981) returns (bool) {
        return super.supportsInterface(interfaceId);
    }
}
