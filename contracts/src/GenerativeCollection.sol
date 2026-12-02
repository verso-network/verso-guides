// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

// VERSO starter: a generative collection with a public mint.
// You render every output ahead of time from your sketch (one per token ID),
// upload the images and metadata as a folder, and point the contract at it.
// Until you reveal, every token shows the same placeholder.
// Guide: guides/generative-collection.md

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {ERC2981} from "@openzeppelin/contracts/token/common/ERC2981.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {Ownable2Step} from "@openzeppelin/contracts/access/Ownable2Step.sol";
import {Strings} from "@openzeppelin/contracts/utils/Strings.sol";

contract GenerativeCollection is ERC721, ERC2981, Ownable2Step {
    using Strings for uint256;

    uint256 public immutable maxSupply;
    uint256 public immutable maxPerWallet;
    uint256 public price; // in wei. 0 = free mint
    uint256 public totalMinted;
    bool public mintOpen;

    string public placeholderURI; // shown before reveal, e.g. "ar://xyz/hidden.json"
    string public baseURI; // after reveal, e.g. "ar://abc/" -> token 7 is "ar://abc/7.json"
    bool public metadataFrozen; // once true, the art can never be swapped

    mapping(address => uint256) public mintedBy;

    constructor(
        string memory name_,
        string memory symbol_,
        uint256 maxSupply_,
        uint256 maxPerWallet_,
        uint256 price_,
        string memory placeholderURI_,
        address royaltyReceiver,
        uint96 royaltyBps
    ) ERC721(name_, symbol_) Ownable(msg.sender) {
        require(maxSupply_ > 0, "max supply is 0");
        maxSupply = maxSupply_;
        maxPerWallet = maxPerWallet_;
        price = price_;
        placeholderURI = placeholderURI_;
        _setDefaultRoyalty(royaltyReceiver, royaltyBps);
    }

    // ---------- minting ----------

    /// Anyone can mint while the mint is open. Send price * quantity.
    function mint(uint256 quantity) external payable {
        require(mintOpen, "mint closed");
        require(quantity > 0, "quantity is 0");
        require(msg.value == price * quantity, "wrong amount sent");
        require(maxPerWallet == 0 || mintedBy[msg.sender] + quantity <= maxPerWallet, "wallet limit");
        mintedBy[msg.sender] += quantity;
        _mintMany(msg.sender, quantity);
    }

    /// Free mints for you: artist proofs, gifts, collaborators. Counts toward max supply.
    function ownerMint(address to, uint256 quantity) external onlyOwner {
        _mintMany(to, quantity);
    }

    function _mintMany(address to, uint256 quantity) private {
        uint256 first = totalMinted + 1; // first token is #1
        require(totalMinted + quantity <= maxSupply, "sold out");
        totalMinted += quantity; // count them before minting, so nothing can sneak in mid-loop
        for (uint256 i = 0; i < quantity; i++) {
            _safeMint(to, first + i);
        }
    }

    // ---------- metadata ----------

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        _requireOwned(tokenId);
        if (bytes(baseURI).length == 0) return placeholderURI;
        return string.concat(baseURI, tokenId.toString(), ".json");
    }

    /// Reveal (or fix a mistake) by pointing at the folder of metadata. Ends with a slash.
    function setBaseURI(string calldata newBaseURI) external onlyOwner {
        require(!metadataFrozen, "frozen");
        baseURI = newBaseURI;
    }

    function setPlaceholderURI(string calldata newURI) external onlyOwner {
        require(!metadataFrozen, "frozen");
        placeholderURI = newURI;
    }

    /// One way. After this, nobody (including you) can change the art. Do it once it's all on Arweave or IPFS.
    function freezeMetadata() external onlyOwner {
        require(bytes(baseURI).length > 0, "reveal first");
        metadataFrozen = true;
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

    /// Send everything the mint has collected to `to`.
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
