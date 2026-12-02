# Starter contracts

Four small NFT contracts to copy, change and deploy. Each one has a guide that walks through it.

| File | What it's for | Guide |
|---|---|---|
| [OneOfOne.sol](src/OneOfOne.sol) | 1/1s. You mint each piece yourself | [1/1s](../guides/one-of-one.md) |
| [GenerativeCollection.sol](src/GenerativeCollection.sol) | A generative set, rendered ahead of time, with a public mint and a reveal | [Generative collection](../guides/generative-collection.md) |
| [OnchainSVG.sol](src/OnchainSVG.sol) | Generative art the contract draws itself. No hosting at all | [Onchain SVG](../guides/onchain-svg.md) |
| [Editions.sol](src/Editions.sol) | Many copies of one artwork, open or limited | [Editions](../guides/editions.md) |

All four:

- are built on [OpenZeppelin](https://www.openzeppelin.com/contracts) v5.4.0, the most used and checked contract library there is
- are owned by the wallet that deploys them, and nobody else can change settings
- carry a resale royalty (EIP-2981), which marketplaces may or may not pay
- have tests in [test/Starters.t.sol](test/Starters.t.sol), run with `forge test`

They're starting points, not audited products. Read [Before mainnet](../guides/before-mainnet.md) before real money touches one.

## Run the tests

You need Foundry ([Deploy a contract](../guides/deploy-a-contract.md), step 1). From this folder:

```
forge install --no-git foundry-rs/forge-std OpenZeppelin/openzeppelin-contracts@v5.4.0
forge test
```

You should see `15 tests passed`.
