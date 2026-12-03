# Deploy a contract

**At the end:** your own NFT contract will be live on a testnet, you'll have minted from it, and you'll know the exact steps to do it for real.

**Time:** about 30 minutes · **You need:** [The terminal](terminal.md), [Wallet safety](wallet-safety.md), [Keep your secrets secret](secrets.md), [Art and metadata](art-and-metadata.md)

This uses [Foundry](https://getfoundry.sh), the standard toolkit for writing, testing and deploying contracts from the terminal. Every guide after this one uses these steps, with a different contract.

* * *
## Steps

### 1. Install Foundry

- **Mac:** in the terminal:

  ```
  curl -L https://foundry.paradigm.xyz | bash
  ```

  Close the terminal, open a new one, then:

  ```
  foundryup
  ```

- **Windows:** Foundry works best inside WSL (Linux on Windows). Ask your AI: "Set up WSL on my Windows computer, step by step, then install Foundry in it." Then follow the Mac steps inside WSL.

Check: `forge --version` prints a version.

### 2. Make a project

```
cd ~
forge init my-collection
cd my-collection
forge install OpenZeppelin/openzeppelin-contracts@v5.4.0
```

Delete the example files `src/Counter.sol`, `test/Counter.t.sol` and `script/Counter.s.sol`. Then open `foundry.toml` and add this line under `libs = ["lib"]`:

```
evm_version = "cancun"
```

It keeps the compiled contract to features that Ethereum and most chains built on it have supported since 2024. If your chain's docs say it's on an older version (look for "EVM version" or "Cancun"), check which version it supports before deploying there. [Get unstuck](asking-for-help.md) shows how to have your AI read the chain's current docs.

### 3. Add a starter contract

Copy all four starters from [contracts/src](../contracts/src/) into your `src/` folder, and [test/Starters.t.sol](../contracts/test/Starters.t.sol) into `test/`. This guide deploys `OneOfOne`; the others work the same way. Check it compiles and the tests pass:

```
forge build
forge test
```

You should see `15 tests passed`. Lines starting with `note[…]` are style tips, not errors.

### 4. Make a deployer wallet

A wallet just for deploying, stored encrypted on your computer. Its private key is never shown, never typed, and never in a file you could commit.

```
mkdir -p ~/.foundry/keystores
cast wallet new ~/.foundry/keystores deployer
```

It asks for a password (nothing appears as you type; that's normal) and prints the wallet's **Address**. Copy it.

**This wallet will own your contract.** Whoever controls it can withdraw mint money and change settings, so:

- Use a strong password, kept in your password manager. It can't be reset.
- Back up the keystore file (`~/.foundry/keystores/deployer`) somewhere off this computer, like an encrypted USB stick. The file is useless without the password, and the password is useless without the file.
- Lose either and you lose control of every contract it deployed. Making a new deployer doesn't get it back.

### 5. Get test money

Pick a testnet. This guide uses **Base Sepolia**. Get free test ETH from a faucet listed in [Base's docs](https://docs.base.org) (search their docs for "faucet"), sent to your deployer address. Other chains list their own testnets and faucets in their docs.

### 6. Deploy

```
forge create src/OneOfOne.sol:OneOfOne \
  --rpc-url https://sepolia.base.org \
  --account deployer \
  --broadcast \
  --constructor-args "Back of the Painting" "BACK" 0xYOUR_ROYALTY_ADDRESS 500
```

The constructor args are the starter's settings: name, symbol, who gets royalties, and the royalty (500 = 5%). Each contract's guide lists its own.

Enter your password. It prints `Deployed to: 0x…`: your contract's address. Save it.

### 7. Mint

```
cast send 0xCONTRACT_ADDRESS "mint(address,string)" 0xYOUR_DAILY_WALLET "ar://YOUR_METADATA_ID" \
  --rpc-url https://sepolia.base.org --account deployer
```

### 8. Check it

```
cast call 0xCONTRACT_ADDRESS "tokenURI(uint256)(string)" 1 --rpc-url https://sepolia.base.org
```

It prints your metadata link. Paste the contract address into [the Base Sepolia explorer](https://sepolia.basescan.org) to see the deploy and the mint.

* * *
## Doing it for real

The same commands with two changes: the chain's **mainnet RPC address** in place of the testnet one (the chain's docs list it), and the chain's real gas coin (ETH on most of them; the docs say) in the deployer wallet, just enough for gas. Read [Before mainnet](before-mainnet.md) first.

Once a collection matters, you can hand the contract to a safer wallet, such as a hardware wallet: `transferOwnership(address)` from the deployer, then `acceptOwnership()` from the new wallet. Both steps are needed, so a typo can't hand it to nobody.

* * *
## Things that save time

- **Run the tests** before every deploy: copy [test/Starters.t.sol](../contracts/test/Starters.t.sol) into `test/` and run `forge test`.
- **Save your settings** so commands get shorter: ask your AI to put the RPC address in `foundry.toml` as a named endpoint.
- **Verify your contract** so anyone can read its code on the explorer. Ask your AI: "verify my contract at 0x… on [chain] with forge verify-contract."

* * *
## Ask your AI

> I'm deploying [OneOfOne.sol] with Foundry to [chain]. I have a keystore account called deployer. Walk me through deploy, mint and checking it, one command at a time. Never ask for or use a private key directly; always use --account deployer.

* * *
## If it went wrong

- **"insufficient funds"** → the deployer wallet has no test ETH on this chain. Check the faucet went to the right address and network.
- **"Failed to decrypt keystore"** → wrong password. There's no reset. On a testnet, make a new deployer with a new name and start over. On mainnet, contracts it owns stay with the old one, which is why step 4 says to back up.
- **"invalid value … for '[TO]'"** → the contract address is missing or has a typo.

* * *
## Words used

[contract](../glossary.md#contract) · [testnet](../glossary.md#testnet) · [RPC](../glossary.md#rpc) · [keystore](../glossary.md#keystore) · [faucet](../glossary.md#faucet) · [explorer](../glossary.md#explorer)

**Next:** pick a starter: [1/1s](one-of-one.md) · [Generative collection](generative-collection.md) · [Onchain SVG](onchain-svg.md) · [Editions](editions.md)
