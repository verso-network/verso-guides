# Before mainnet

**At the end:** you'll have checked everything that matters before a contract touches real money or real art.

**Time:** about 30 minutes, every time · **You need:** a contract that works on a testnet

A deployed contract can't be edited. A mistake that costs nothing on a testnet can cost a collector their money, or you your reputation, on mainnet. AI writes contracts quickly and confidently, including the wrong ones.

* * *
## The checklist

### The code

- [ ] It started from a starter here or another well-known base (OpenZeppelin), not from scratch.
- [ ] `forge test` passes, and there's a test for every rule you care about: supply cap, price, who can mint, withdraw, freeze.
- [ ] You've asked a **different** AI from the one that wrote it to review it (prompt below).
- [ ] If it holds more money than you'd shrug at losing, a person who knows Solidity has read it. An AI review doesn't count for this one.

### The full run on a testnet

- [ ] Deployed with the **exact** settings you'll use on mainnet (name, supply, price, royalty).
- [ ] Minted as a stranger would: from a different wallet, through the mint page if you have one.
- [ ] Tried what should fail: minting too many, the wrong price, minting while closed, a stranger calling owner functions.
- [ ] Revealed, checked on a marketplace that supports the testnet or on an explorer, frozen.
- [ ] Withdrew, and the money arrived where you expected.

### The art

- [ ] Stored on Arweave or IPFS (pinned), or on chain. Not your website, not a drive.
- [ ] Every metadata link opens through a gateway, and every image shows.
- [ ] The license is stated in the description ([Credit and licenses](credit-and-licenses.md)).

### The wallets

- [ ] The deployer holds only enough for gas. Your vault never signs the deploy.
- [ ] Withdrawals go to your vault or daily wallet, not the deployer.
- [ ] The deployer's password is in your password manager, and its keystore file (`~/.foundry/keystores/deployer`) is backed up off this computer. That wallet owns the contract.
- [ ] You've decided whether to move ownership to a hardware wallet after launch (`transferOwnership`, then `acceptOwnership`).

### The settings

- [ ] Name and symbol spelled right. They're permanent.
- [ ] Price in wei is right: `cast from-wei NUMBER` turns it back into ETH to check.
- [ ] Royalty is in basis points (500 = 5%, not 500%; the contract refuses over 100%).
- [ ] The right chain: the mainnet RPC, and the deployer funded with that chain's gas coin.
- [ ] The chain supports the EVM version you compiled for (`cancun` in these starters). Its docs say.

* * *
## Ask a second AI to review

Use a different model from the one that wrote it, and give it the code rather than your opinion of it:

> You're reviewing a Solidity NFT contract before it goes to mainnet. Find anything that could lose collectors' or the owner's money, let anyone mint beyond the rules, let the owner change things they promised not to, or break on [chain]. Rank what you find by how bad it is, and say how confident you are. Don't rewrite it; list problems. [paste the contract]

Ask the writer to fix what's real, run the tests again, and redo the testnet run.

* * *
## After it's live

- Verify the contract on the explorer so anyone can read the code.
- Post the contract address in your announcement, so people can check they're minting from the real one.
- Keep the repo: the code, the deploy command and the address, committed. That's your contract's [verso](../glossary.md#verso).

* * *
## Words used

[mainnet](../glossary.md#mainnet) · [testnet](../glossary.md#testnet) · [wei](../glossary.md#wei) · [royalties](../glossary.md#royalties)

**Next:** make something and show it to people.
