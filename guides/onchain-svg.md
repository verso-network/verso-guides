# Starter contract: onchain SVG

**At the end:** you'll have a generative collection that the contract draws itself, with no files hosted anywhere.

**Time:** an hour or two · **You need:** [Make a generative sketch](generative-sketch.md), [Deploy a contract](deploy-a-contract.md)

**The contract:** [contracts/src/OnchainSVG.sol](../contracts/src/OnchainSVG.sol)

Fully onchain art is as permanent as the chain. There's no Arweave, no IPFS, no server: the contract holds the drawing code, and every time anyone looks at a token, the contract draws it from that token's seed. Nobody knows what a token looks like until it's minted, including you.

The cost: the drawing language is [SVG](../glossary.md#svg) (shapes, lines, gradients, text), and the code is Solidity, which is clumsy for drawing. Keep it simple and let your AI do the translating.

* * *
## What it does

- Each mint stores a random [seed](../glossary.md#seed) for that token.
- `_draw` turns the seed into an SVG. The starter draws 3 to 10 circles from a six-color palette.
- `tokenURI` wraps the SVG and a trait (the circle count) into metadata, all on chain.
- Max supply, price, open/close mint, owner mint, withdraw and royalties, as in the [generative collection](generative-collection.md).

* * *
## Steps

### 1. See the starter's output

Deploy it to a testnet ([Deploy a contract](deploy-a-contract.md)) with: name, symbol, max supply, price in wei, royalty receiver, royalty.

```
forge create src/OnchainSVG.sol:OnchainSVG \
  --rpc-url RPC_ADDRESS --account deployer --broadcast \
  --constructor-args "Dots" "DOTS" 256 0 0xYOUR_WALLET 500
```

Mint one with `ownerMint(address)`, then read it:

```
cast call 0xCONTRACT "tokenURI(uint256)(string)" 1 --rpc-url RPC_ADDRESS
```

It prints a long `data:application/json;base64,…` string. Paste it, without the quotes, into your browser's address bar: you'll see the metadata as text. Copy the `image` value from it (it starts `data:image/svg+xml;base64,`) into a new tab to see the art.

### 2. Draw in the sketch first, then port it

Work out the look in your p5.js sketch, where it's fast to change. Then ask your AI to port it:

> Here's my p5.js sketch. Port its drawing to the `_draw` function in OnchainSVG.sol, producing SVG. Use only the seed for randomness, like the starter does with keccak256(seed, i). Keep it under 30 shapes. Add one or two traits to tokenURI's attributes. Update the tests and run forge test.

### 3. Check the art from the tests

Run `forge test -vv` and the test `test_mintAndRender` prints a token's metadata. Ask your AI:

> Write a quick script that renders tokens 1 to 20 from my contract on a local chain and saves the SVGs into a folder, so I can look at them.

Look at them all. This is your proof sheet.

### 4. Deploy for real

Only when the art is final: once deployed, the drawing code can't change. That's the permanence, and it cuts both ways.

* * *
## Limits to know

- **Size:** a contract can only be so big (about 24 KB of compiled code). Many shapes, long text or embedded fonts hit it.
- **Gas:** drawing happens when someone *reads* the token, which is free. But marketplaces give up on very slow drawings, so keep loops short.
- **Randomness:** the seed comes from the block. It's random enough for art, but a determined minter with their own contract can cancel any mint whose output they don't like and try again (they lose gas, not the price). If you plan rare traits that sell for much more, ask your AI about "commit-reveal" minting.
- **The name:** keep the collection name free of double quotes and backslashes; it goes straight into the JSON.

* * *
## Changes worth asking for

> Add a gradient background and one rare trait that shows up in about 1 in 20 tokens.

> Make the art change slowly over time using block.timestamp, so each piece evolves.

> Store the drawing code in a separate renderer contract I can point to, so I could fix a rendering bug once without changing the seeds. Add a lock so I can freeze the renderer for good.

* * *
## If it went wrong

- **The marketplace shows no image** → paste the tokenURI into a browser to check it's valid. A missing quote or comma breaks the JSON; ask your AI to check the string building in `tokenURI`.
- **"contract code size exceeds"** on deploy → too much code. Simplify the drawing, or ask your AI about moving it into a library or renderer contract.

* * *
## Words used

[SVG](../glossary.md#svg) · [seed](../glossary.md#seed) · [generative](../glossary.md#generative) · [metadata](../glossary.md#metadata)

**Next:** [Editions](editions.md)
