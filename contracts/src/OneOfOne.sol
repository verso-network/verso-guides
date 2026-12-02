// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

// VERSO starter: a collection of 1/1s.
// You (the owner) mint each piece yourself, one at a time, to any wallet.
// Each piece gets its own metadata link, set once at mint and never changed.
// Guide: guides/one-of-one.md

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {ERC2981} from "@openzeppelin/contracts/token/common/ERC2981.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {Ownable2Step} from "@openzeppelin/contracts/access/Ownable2Step.sol";

contract OneOfOne is ERC721, ERC2981, Ownable2Step {
    uint256 public totalMinted;
    mapping(uint256 tokenId => string) private _tokenURIs;

    /// @param name_ The collection's name, e.g. "Back of the Painting"
    /// @param symbol_ A short ticker, e.g. "BOTP"
    /// @param royaltyReceiver Where resale royalties go (usually your wallet)
    /// @param royaltyBps Royalty in basis points: 500 = 5%, 690 = 6.9%, 1000 = 10%
    constructor(string memory name_, string memory symbol_, address royaltyReceiver, uint96 royaltyBps)
        ERC721(name_, symbol_)
        Ownable(msg.sender)
    {
        _setDefaultRoyalty(royaltyReceiver, royaltyBps);
    }

    /// Mint a new piece. `uri` is the link to its metadata JSON,
    /// e.g. "ar://abc123" or "ipfs://bafy.../1.json". It can't be changed later.
    function mint(address to, string calldata uri) external onlyOwner returns (uint256 tokenId) {
        require(bytes(uri).length > 0, "empty uri");
        tokenId = ++totalMinted; // first piece is #1
        _tokenURIs[tokenId] = uri;
        _safeMint(to, tokenId);
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        _requireOwned(tokenId);
        return _tokenURIs[tokenId];
    }

    /// Change the royalty for every piece. Marketplaces may or may not honor it.
    function setRoyalty(address receiver, uint96 bps) external onlyOwner {
        _setDefaultRoyalty(receiver, bps);
    }

    /// Switched off on purpose: with no owner, nobody could ever mint or change settings again.
    /// To hand the contract to another wallet, use transferOwnership, then acceptOwnership from that wallet.
    function renounceOwnership() public pure override {
        revert("renounce disabled");
    }

    function supportsInterface(bytes4 interfaceId) public view override(ERC721, ERC2981) returns (bool) {
        return super.supportsInterface(interfaceId);
    }
}
