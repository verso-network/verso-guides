# Wallet safety

**At the end:** your wallets will be split so one mistake can't take everything, and you'll know the scams that hit artists most.

**Time:** about 15 minutes · **You need:** a crypto wallet app, or the wish to make one

Crypto is never required in VERSO. If you do use it, this is the guide to read twice. There's no bank to call: what leaves your wallet is gone.

* * *
## The two things that are your wallet

- **[Seed phrase](../glossary.md#seed-phrase)** (12 or 24 words): the master key to every account in that wallet.
- **[Private key](../glossary.md#private-key)**: the key to one account.

Anyone who has either has your money and your NFTs. Nobody legitimate ever needs them: not support, not a mod, not a mint site, not an AI.

* * *
## Steps

### 1. Write the seed phrase on paper

Paper, or stamped metal, kept somewhere safe. Never a photo, a screenshot, a notes app, a cloud drive, an email to yourself or a password manager's free-text note. Malware searches for those.

### 2. Split into wallets by job

| Wallet | Holds | Signs |
|---|---|---|
| **Vault** | Art and money you'd cry about. A hardware wallet if you can | Almost nothing. Sends to and from your other wallets |
| **Daily** | A little money for minting and buying | Mints and sales on sites you know |
| **Deployer** | Only what deploys cost. But it owns your contracts, so back it up like it matters | Contract deploys and settings from your terminal. See [Deploy a contract](deploy-a-contract.md) |

If the daily wallet gets drained, you lose the daily wallet. That's the whole idea.

### 3. Read before you sign

A signature can do more than pay. The ones that empty wallets:

- **"Set approval for all"** / "approve all": gives a contract the right to move every NFT in a collection. Normal when you list on a marketplace you know; a drain anywhere else.
- **"Permit"** signatures for tokens: an off-chain signature that lets someone spend your tokens later.
- **Blank or unreadable messages** on a site you don't know: say no.

If the wallet warns you, believe it.

### 4. Check and revoke approvals

Every few months, or after a weird signature, check what you've approved at [revoke.cash](https://revoke.cash) and revoke anything you don't use.

It can't see everything: a signed "permit" that hasn't been used yet doesn't show up anywhere, and revoking won't stop it. If you think you signed something bad, move your assets out (see the end of this guide).

* * *
## The scams that hit artists

- **"Free mint" / "claim your airdrop" / "your wallet needs validating"** from DMs, replies or a hacked friend's account.
- **Fake support** that DMs you after you ask a question publicly. Real help happens in the open, where others can see it.
- **Fake collectors**: "I'll buy your piece for 5 ETH, just mint it on this site first."
- **"Test our game / download our build"**: a program that steals wallets and passwords from your computer.
- **Fake installers** for wallets and AI tools from ads or search results. Type the address yourself.

* * *
## Never with AI or code

- Never give an AI your seed phrase or private key, or paste one into a chat, a prompt, a `.env` you'll share, or a repo.
- Never put your vault or daily wallet's key into a project. Deploys use a separate wallet, stored encrypted ([Deploy a contract](deploy-a-contract.md)).

* * *
## If something went wrong

1. **Move what's left** to a fresh wallet with a new seed phrase, from a device you trust. Don't wait to understand it first.
2. **Revoke approvals** on the old wallet at revoke.cash.
3. **Warn people** wherever the scam reached you, and report the account there, so it gets flagged for everyone else.

* * *
## Words used

[seed phrase](../glossary.md#seed-phrase) · [private key](../glossary.md#private-key) · [wallet](../glossary.md#wallet) · [approval](../glossary.md#approval)

**Next:** [What an NFT actually is](nfts-explained.md)
