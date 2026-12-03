# Mint without code

**At the end:** you'll have minted a piece into your own contract using a creator tool, no terminal needed.

**Time:** about 20 minutes · **You need:** [Wallet safety](wallet-safety.md), a daily wallet with a little of the chain's coin, an artwork

The quickest real thing. Creator tools deploy a contract that you own, then give you a form for minting into it. Do this once before writing your own contract, so you know what the code has to do.

* * *
## Pick a tool

Several have been around for years, for example **Manifold**, **Transient Labs** and **Highlight**. They differ in which chains they support and what they charge. Before you pick:

- **Does it deploy a contract you own?** Look for words like "your own contract" or "creator contract". Owning it means your work stays at your address if the tool shuts down.
- **Does it support your chain?**
- **Where does it store the art?** Arweave or IPFS, not its own servers.

Things change: check each tool's own site for what it supports and charges today, and ask artists you trust what they're using now.

* * *
## Steps

### 1. Connect your daily wallet

Type the tool's address yourself. Connect the **daily** wallet, never the vault.

### 2. Deploy your contract

Give it a name and a short symbol (`BACK` for "Back of the Painting"). Choose ERC-721 for 1/1s, ERC-1155 for editions. Confirm in your wallet and pay the gas.

The name lives on chain. Choose it like a series title, not a test.

### 3. Mint a piece

Upload the art, fill in the title, description and traits, and set royalties if you want them. The tool stores the art and writes the metadata for you. Confirm in your wallet.

### 4. Check it

Your wallet and the marketplaces should show the piece within a few minutes. Open the contract on the chain's [explorer](../glossary.md#explorer), from the link the tool gives you: you are the owner.

### 5. Sell it, or don't

List it on a marketplace, run an auction, or keep it. Only approve marketplaces you know ([Wallet safety](wallet-safety.md), step 3).

* * *
## Ask your AI

> I want to mint [1/1s / an edition / a generative collection] on [chain]. Compare creator tools that deploy a contract I own: chains, fees, storage, and whether they're still active. Mark anything you're unsure of, and tell me what to check on their site.

* * *
## If it went wrong

- **"Insufficient funds"** → the wallet needs the chain's coin for gas, on the right chain.
- **Minted but not showing** → wait, then use the marketplace's refresh metadata button.
- **The tool asks for your seed phrase** → it's fake. Close it.

* * *
## Words used

[contract](../glossary.md#contract) · [mint](../glossary.md#mint) · [gas](../glossary.md#gas) · [explorer](../glossary.md#explorer)

**Next:** [Deploy a contract](deploy-a-contract.md)
