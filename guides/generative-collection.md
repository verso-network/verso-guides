# Starter contract: generative collection

**At the end:** your sketch will become a collection with a public mint, a placeholder until reveal, and art frozen for good afterwards.

**Time:** about an hour · **You need:** [Make a generative sketch](generative-sketch.md), [Art and metadata](art-and-metadata.md), [Deploy a contract](deploy-a-contract.md)

**The contract:** [contracts/src/GenerativeCollection.sol](../contracts/src/GenerativeCollection.sol)

This is the "rendered ahead" way, the most common one: you render every output from your sketch first (seed 1 for token #1, seed 2 for #2…), upload them, and the contract hands them out as people mint. For art the contract draws itself, see [Onchain SVG](onchain-svg.md).

* * *
## What it does

- A fixed **max supply**, a **price** (or free) and an optional **limit per wallet**. The limit counts public mints per address: it slows people down, but someone with ten wallets can still mint ten times.
- Mint is **closed** until you open it. You can close it again.
- **Before reveal** every token shows one placeholder. **After reveal** token 7 shows `7.json` from your folder.
- **Freeze** locks the art forever. Nobody can swap it after that, including you.
- Mint money collects in the contract until you **withdraw** it.
- **Owner mint**: free tokens for you, collaborators or gifts, counted in the supply.

* * *
## Steps

### 1. Render the outputs

In the starter sketch, set `COUNT` to your supply (say 100), open the page, and press **B**. Your browser saves `1.png` to `100.png`; allow multiple downloads if it asks. Look through them all. Bad outputs mean the sketch needs work, not that you should drop numbers.

### 2. Upload the images as one folder

Put the PNGs in a folder called `images` and upload the whole folder to Arweave or IPFS. Copy the ID that makes `ID/1.png` open in a gateway (on Arweave that's the manifest ID; see [Art and metadata](art-and-metadata.md)).

### 3. Make the metadata

From a folder with [examples/make-metadata.mjs](../examples/make-metadata.mjs) in it (you need [Node.js](https://nodejs.org)):

```
node make-metadata.mjs 100 ar://IMAGES_FOLDER_ID "Back of the Painting"
```

It writes `metadata/1.json` to `metadata/100.json`. Edit the description in the script first. For real traits (palette, shape count), ask your AI to have the sketch write them out with each PNG.

Upload the `metadata` folder as a folder too. Its link, **with a slash at the end**, is your base link: `ar://METADATA_FOLDER_ID/`.

### 4. Make a placeholder

One image (a teaser, a blur, a question mark) and one `hidden.json` pointing at it. Upload both. You need the `hidden.json` link.

### 5. Deploy

Settings, in order: name, symbol, max supply, max per wallet (0 = no limit), price in wei, placeholder link, royalty receiver, royalty.

```
forge create src/GenerativeCollection.sol:GenerativeCollection \
  --rpc-url RPC_ADDRESS --account deployer --broadcast \
  --constructor-args "Back of the Painting" "BACK" 100 3 $(cast to-wei 0.01) "ar://PLACEHOLDER_ID" 0xYOUR_WALLET 500
```

`$(cast to-wei 0.01)` turns 0.01 ETH into wei for you. For a free mint, use `0`.

### 6. Open the mint

```
cast send 0xCONTRACT "setMintOpen(bool)" true --rpc-url RPC_ADDRESS --account deployer
```

People mint by calling `mint(quantity)` with the right payment. On a testnet, mint one yourself:

```
cast send 0xCONTRACT "mint(uint256)" 1 --value 0.01ether --rpc-url RPC_ADDRESS --account deployer
```

For a mint page people can click, see "Changes worth asking for" below.

### 7. Reveal, then freeze

```
cast send 0xCONTRACT "setBaseURI(string)" "ar://METADATA_FOLDER_ID/" --rpc-url RPC_ADDRESS --account deployer
```

Check the first, a middle and the last token through a gateway and on a marketplace. Freezing is forever, so ask your AI to check them all first:

> Fetch every file from https://arweave.net/METADATA_ID/1.json to 100.json, check each is valid JSON and its image link opens, and list any that fail.

When all is right:

```
cast send 0xCONTRACT "freezeMetadata()" --rpc-url RPC_ADDRESS --account deployer
```

### 8. Withdraw

```
cast send 0xCONTRACT "withdraw(address)" 0xYOUR_VAULT_OR_DAILY --rpc-url RPC_ADDRESS --account deployer
```

* * *
## A note on fairness

Because outputs are rendered ahead, you (and anyone reading your folder before reveal) can know which number is which output. That's normal for this kind of mint. Keep the metadata folder unpublished until reveal. [Onchain SVG](onchain-svg.md) picks each output at mint instead, which has its own catch (see its "Limits to know").

* * *
## Changes worth asking for

> Make a single-page mint site for my GenerativeCollection contract at 0x… on [chain]: connect wallet, show price and how many are left, choose quantity, mint. Plain HTML and a well-known wallet library. I'll host it on GitHub Pages.

> Add an allowlist phase before the public mint, using a Merkle root, with tests.

> Split mint money between me and a collaborator automatically on withdraw, 70/30. Add tests.

* * *
## If it went wrong

- **"mint closed"** → step 6.
- **"wrong amount sent"** → the payment must be exactly price × quantity.
- **Tokens show the placeholder after reveal** → the base link needs the slash at the end, and marketplaces need a metadata refresh.
- **"frozen"** → you've frozen it. That's permanent; it's the point.

* * *
## Words used

[generative](../glossary.md#generative) · [seed](../glossary.md#seed) · [reveal](../glossary.md#reveal) · [wei](../glossary.md#wei) · [metadata](../glossary.md#metadata)

**Next:** [Onchain SVG](onchain-svg.md)
