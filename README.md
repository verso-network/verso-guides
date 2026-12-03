# VERSO guides

Short guides for people who are new to making things with code and AI, artists first. Each one does one job and takes about ten minutes, unless it says otherwise.

## Learn with your AI agent

These guides are set up so an AI coding agent can walk you through them, one step at a time, checking your work as you go.

The guides are public: anyone can read them here or copy them, no account or invite needed.

1. Open the terminal ([The terminal](guides/terminal.md) shows how) and run:

   ```
   git clone https://github.com/verso-network/verso-guides.git ~/verso-guides
   cd ~/verso-guides
   ```

2. Start your AI agent in that folder and say:

   > Walk me through the VERSO guides.

It reads [AGENTS.md](AGENTS.md), asks what you want to make, picks the guides you need, and keeps your progress in `~/verso/verso-progress.md` so you can stop and pick up later. Your own projects go in `~/verso`, never in this folder.

Don't want to download anything? If your AI can browse the web, give it the link instead:

> Read AGENTS.md and curriculum.json at https://github.com/verso-network/verso-guides and walk me through the VERSO guides.

No agent yet? Start with the first three guides on your own, then [Pick an AI coding tool](guides/ai-coding-tools.md). Or paste a guide into any AI chat and say "walk me through this one step at a time".

To get updates to the guides later: `cd ~/verso-guides` then `git pull`.

## 1. Basics

1. [The terminal](guides/terminal.md)
2. [GitHub: your account and first repo](guides/github-account.md)
3. [Git basics: save, undo, send](guides/git-basics.md)
4. [Find your way around GitHub](guides/github-tour.md)
5. [Your first pull request](guides/pull-requests.md)

## 2. Making with AI

6. [Pick an AI coding tool](guides/ai-coding-tools.md)
7. [Working with AI](guides/working-with-ai.md)
8. [Keep your secrets secret](guides/secrets.md) ← read this one even if you skip the rest
9. [Get unstuck](guides/asking-for-help.md)

## 3. Make things

10. [Put a page online](guides/publish-a-page.md)
11. [Make a generative sketch](guides/generative-sketch.md)
12. [Make a tiny game](guides/first-game.md)
13. [Credit and licenses](guides/credit-and-licenses.md)

## 4. NFTs (optional: crypto is never required here)

14. [Wallet safety](guides/wallet-safety.md)
15. [What an NFT actually is](guides/nfts-explained.md)
16. [Art and metadata](guides/art-and-metadata.md)
17. [Mint without code](guides/mint-no-code.md)
18. [Deploy a contract](guides/deploy-a-contract.md)
19. Starter contracts: [1/1s](guides/one-of-one.md) · [Generative collection](guides/generative-collection.md) · [Onchain SVG](guides/onchain-svg.md) · [Editions](guides/editions.md)
20. [Before mainnet](guides/before-mainnet.md)

## Look things up

- [Glossary](glossary.md): every word the guides use, one sentence each
- [Starter contracts](contracts/README.md): the code, with tests
- [Examples](examples/): a generative sketch and a metadata script

## Something wrong or unclear?

[Open an issue](https://github.com/verso-network/verso-guides/issues) and say which guide and which step. If you want to fix it yourself, that's a good first contribution: [Your first pull request](guides/pull-requests.md) shows how.
