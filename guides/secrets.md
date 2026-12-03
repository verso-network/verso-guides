# Keep your secrets secret

**At the end:** you'll know what counts as a secret, where it goes, where it never goes, and what to do in the first five minutes if one leaks.

**Time:** about 10 minutes · **You need:** [Git basics](git-basics.md)

Bots scan every public GitHub push for keys, all day. A leaked API key gets used within minutes and can run up a bill. A leaked wallet key gets emptied, and nobody can reverse it. This is the guide that saves you money.

* * *
## What counts as a secret

- **API keys and tokens:** long random strings from services (AI APIs, storage, explorers). Often start with things like `sk-`, `ghp_`, `pk_`.
- **Wallet private keys and seed phrases.** The worst one to leak. See [Wallet safety](wallet-safety.md).
- **Passwords**, recovery codes, `.env` files, anything a service says to "keep safe".

* * *
## Steps

### 1. Secrets go in a .env file

In your project folder, a file named `.env`:

```
OPENAI_API_KEY=sk-abc123...
```

Your code reads it from there. The key itself never goes in your code files.

### 2. .env goes in .gitignore before your first commit

Make or open a file named `.gitignore` in the project folder and add:

```
.env
.env.*
```

Git now pretends `.env` doesn't exist. Check:

```
git status
```

`.env` must not be in the list. If it is, stop and fix `.gitignore` before committing anything.

### 3. Keep an example file instead

Commit a `.env.example` with the names and fake values (`OPENAI_API_KEY=your-key-here`), so you and others know what's needed.

### 4. Never paste a secret into

- an AI chat or agent prompt ("here's my key, set it up") — put it in `.env` yourself and tell the AI the variable's name
- a chat, forum or help post, anywhere. Screenshots too: crop or blur first
- a screen share with your `.env` or terminal history visible
- code in a public repo, a website's JavaScript, or a game build. Anything shipped to players' browsers can be read by them

### 5. Let your AI agent know the rules

Agents can read every file in the folder, `.env` included. Most can be asked not to. That's a request, not a lock, so the stronger habit is keeping your most dangerous secrets (wallet keys above all) out of project folders entirely. Ask anyway:

> Never read, print or commit .env. If you need a secret, tell me the variable name and I'll add it myself.

* * *
## If a secret leaks

Do these in order, fast:

1. **Kill it at the source.** Go to the service and revoke or rotate the key. For a wallet: move everything out to a new wallet now, from a different device if you think the computer is compromised.
2. **Then** clean up. Deleting the file or commit is not enough: the key is in the history and already copied. Revoking is what actually protects you.
3. **Check for damage:** the service's usage or billing page, or the wallet on a block explorer.
4. **Delete the message** if you posted it in a chat or forum. If you can't, ask a moderator there to.

GitHub's push protection blocks many known key formats on public repos. It's a safety net, not a plan.

* * *
## Ask your AI

> Check this repo for anything that looks like a secret: keys, tokens, private keys, passwords, in any file or anywhere in the git history. Make sure .env is in .gitignore. Don't print any secret you find; just tell me the file and line.

* * *
## If it went wrong

- **Not sure if `.env` was ever committed?** → `git log --all -- .env` lists every commit that touched it. Empty means never.
- **`.env` shows in `git status` even though it's in .gitignore** → it was committed before. Run `git rm --cached .env`, commit, then rotate the key anyway, since it's in the history.
- **You pushed a key to a public repo** → step 1 above, now. Then ask your AI how to scrub it from the history if you want, but the key is already dead to you.

* * *
## Words used

[API key](../glossary.md#api-key) · [.env](../glossary.md#env) · [.gitignore](../glossary.md#gitignore) · [private key](../glossary.md#private-key) · [seed phrase](../glossary.md#seed-phrase)

**Next:** [Get unstuck](asking-for-help.md)
