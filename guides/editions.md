# Starter contract: editions

**At the end:** you'll have a contract that sells copies of artworks: open editions that run for a set time, or limited ones with a cap.

**Time:** about 20 minutes · **You need:** [Art and metadata](art-and-metadata.md), [Deploy a contract](deploy-a-contract.md)

**The contract:** [contracts/src/Editions.sol](../contracts/src/Editions.sol)

Editions are the cheapest way for people to own your work: prints, not originals. Good for sketches, process pieces, music, zines, or a thank-you to people who've supported you. One contract holds as many artworks as you like.

* * *
## What it does

- It's an ERC-1155: each artwork is one token ID, with many copies.
- Each edition has its own metadata link, price, cap (0 = open) and end time (0 = never).
- Editions start **off sale**. You switch each one on and off.
- You can give copies away with owner mint. Money collects until you withdraw.

* * *
## Steps

### 1. Deploy once

Settings: name, symbol, royalty receiver, royalty.

```
forge create src/Editions.sol:Editions \
  --rpc-url RPC_ADDRESS --account deployer --broadcast \
  --constructor-args "Process" "PROC" 0xYOUR_WALLET 500
```

### 2. Add an artwork

Upload the art and metadata ([Art and metadata](art-and-metadata.md)). Then create the edition: metadata link, price in wei, cap, end time.

An open edition at 0.001 ETH for 48 hours:

```
cast send 0xCONTRACT "createEdition(string,uint256,uint256,uint64)" \
  "ar://METADATA_ID" $(cast to-wei 0.001) 0 $(( $(date +%s) + 172800 )) \
  --rpc-url RPC_ADDRESS --account deployer
```

`$(( $(date +%s) + 172800 ))` means "now plus 48 hours in seconds". The clock starts when you run this, not when you open the sale, so create it right before step 3. A limited edition of 25 with no end time: cap `25`, end `0`.

The first edition is ID 1, the next is 2, and so on.

### 3. Open it

```
cast send 0xCONTRACT "setOpen(uint256,bool)" 1 true --rpc-url RPC_ADDRESS --account deployer
```

### 4. People mint

They call `mint(id, amount)` with price × amount. On a testnet:

```
cast send 0xCONTRACT "mint(uint256,uint256)" 1 2 --value 0.002ether --rpc-url RPC_ADDRESS --account deployer
```

### 5. Withdraw

```
cast send 0xCONTRACT "withdraw(address)" 0xYOUR_WALLET --rpc-url RPC_ADDRESS --account deployer
```

* * *
## Changes worth asking for

> Make a mint page for my Editions contract at 0x… on [chain] that shows every edition with its image, price, how many minted and a countdown, with a mint button for each.

> Let me give a free copy to everyone who holds a token from [another contract], once each. Add tests.

* * *
## If it went wrong

- **"not on sale"** → step 3.
- **"sale ended"** → the end time passed. Create a new edition, or ask your AI to add a way to extend it. (Your own owner mints still work after the end.)
- **"no such edition"** → the ID doesn't exist yet. The first one is 1, not 0.

* * *
## Words used

[edition](../glossary.md#edition) · [metadata](../glossary.md#metadata) · [wei](../glossary.md#wei) · [mint](../glossary.md#mint)

**Next:** [Before mainnet](before-mainnet.md)
