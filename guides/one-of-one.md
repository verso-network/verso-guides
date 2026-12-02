# Starter contract: 1/1s

**At the end:** you'll have your own contract for one-of-one pieces, minting each one when it's ready.

**Time:** about 15 minutes after [Deploy a contract](deploy-a-contract.md) · **You need:** that guide done once on a testnet

**The contract:** [contracts/src/OneOfOne.sol](../contracts/src/OneOfOne.sol)

* * *
## What it does

- Only you (the wallet that deployed it) can mint.
- Each piece gets its own metadata link, set at mint and never changeable. Collectors can trust the piece they bought stays the piece they bought.
- Pieces are numbered from #1 in the order you mint them.
- You set a resale royalty for the whole collection, and can change it.

It's a body of work, one contract: a series, a year, a show.

* * *
## Steps

### 1. Deploy

Settings, in order: name, symbol, royalty receiver, royalty in basis points (100 = 1%).

```
forge create src/OneOfOne.sol:OneOfOne \
  --rpc-url RPC_ADDRESS --account deployer --broadcast \
  --constructor-args "Back of the Painting" "BACK" 0xYOUR_WALLET 690
```

### 2. Prepare each piece

Upload the art and its metadata ([Art and metadata](art-and-metadata.md)). You need the metadata link, like `ar://METADATA_ID`.

### 3. Mint it

Straight to your own wallet, or straight to a collector who bought it privately:

```
cast send 0xCONTRACT "mint(address,string)" 0xTO_WALLET "ar://METADATA_ID" \
  --rpc-url RPC_ADDRESS --account deployer
```

### 4. Sell it

List it on any marketplace that supports your chain, or put it up for auction. Your contract just makes the token; selling happens wherever you like.

* * *
## Changes worth asking for

> Change OneOfOne.sol so each piece can have its own royalty receiver, for collaborations. Use ERC2981's _setTokenRoyalty. Add a test.

> Add a way for me to fix a piece's metadata link, but only until I call lock(tokenId) on it, after which it can never change. Add tests.

> Let me hand minting rights to a second wallet (a minter role) without giving up ownership. Add tests.

Run `forge test` after each, and look at the tests yourself: they say in plain-ish words what the AI thinks the contract does.

* * *
## If it went wrong

- **"OwnableUnauthorizedAccount"** → you minted from a wallet that isn't the owner. Use `--account deployer`.
- **"empty uri"** → the metadata link is missing.

* * *
## Words used

[contract](../glossary.md#contract) · [mint](../glossary.md#mint) · [metadata](../glossary.md#metadata) · [royalties](../glossary.md#royalties)

**Next:** [Generative collection](generative-collection.md)
