# What an NFT actually is

**At the end:** you'll understand the three parts of every NFT, which lets you make sense of every other guide here and every platform out there.

**Time:** about 10 minutes · **You need:** nothing

* * *
## The three parts

### 1. The contract

A small program living on a blockchain. It keeps a list: token #1 belongs to this wallet, token #2 to that one. It decides who can mint, for how much, and how many. Whoever deploys it owns it. **"Owning your contract" means your collection lives at your own address, not inside a platform's.**

### 2. The token

One entry in that list: a number (the token ID), and the wallet that holds it. That's the "non-fungible" part: #1 and #2 are different things, unlike coins.

### 3. The metadata

For each token, the contract gives a link to a small JSON file:

```json
{
  "name": "Back of the Painting #1",
  "description": "Oil on linen, scanned.",
  "image": "ar://abc123",
  "attributes": [{ "trait_type": "Palette", "value": "Night" }]
}
```

Marketplaces and wallets read this to show the name, the picture and the traits. **The image is usually not on the blockchain.** It's wherever that link points. If the link dies, the NFT shows nothing. That's why storage matters: [Art and metadata](art-and-metadata.md).

* * *
## The two standards

- **ERC-721:** every token is unique. 1/1s and generative collections.
- **ERC-1155:** each token ID can have many copies. Editions.

* * *
## Words you'll hear

- **Mint:** create a token. Whoever pays the mint usually gets it.
- **Gas:** the fee the network charges for any change (minting, selling, deploying). Paid in the chain's coin, and it varies with how busy the chain is.
- **Chain:** which blockchain. Ethereum is the oldest and dearest. Others (Base, Robinhood Chain and many more) work the same way for everything in these guides, much cheaper. Your contract lives on one chain only.
- **Testnet:** a practice copy of a chain with free fake money. Always deploy there first.
- **Royalties:** a percentage the contract asks for on resales. Marketplaces may honor it or not; it's a request, not a rule.
- **Explorer:** a website that shows everything on a chain (Etherscan and its siblings). Paste any address or transaction to see what happened.

* * *
## Three ways to mint

| Way | You need | You get |
|---|---|---|
| **A platform's shared contract** | An account | Fastest. Your work sits in their contract |
| **A no-code tool that deploys your own contract** | A wallet and a little gas | Your own contract, no code. [Mint without code](mint-no-code.md) |
| **Your own code** | These guides | Full control, any idea you can describe. [Deploy a contract](deploy-a-contract.md) |

* * *
## Ask your AI

> Explain what happens step by step, on chain and off, when someone mints an NFT from a contract, using the words contract, token ID, tokenURI, metadata and gas. Then quiz me with three questions.

* * *
## Words used

[contract](../glossary.md#contract) · [token](../glossary.md#token) · [metadata](../glossary.md#metadata) · [mint](../glossary.md#mint) · [gas](../glossary.md#gas) · [chain](../glossary.md#chain) · [testnet](../glossary.md#testnet) · [royalties](../glossary.md#royalties) · [explorer](../glossary.md#explorer)

**Next:** [Art and metadata](art-and-metadata.md)
