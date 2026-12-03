# Pick an AI coding tool

**At the end:** you'll know the three kinds of AI coding tool, which one to start with, and have one installed.

**Time:** about 10 minutes · **You need:** [The terminal](terminal.md), [Git basics](git-basics.md)

Tools change every few months, so this guide is about kinds, not winners. To see what's current, ask people who make things what they use, and check each tool's own site.

* * *
## The three kinds

| Kind | What it is | Good for | Examples (Dec 2026) |
|---|---|---|---|
| **Chat** | A website you talk to. You copy code in and out | Questions, learning, one-file sketches | Claude, ChatGPT, Gemini |
| **Editor** | A code editor with AI built in. You see the files and the changes | Watching what happens, small projects | VS Code with Copilot, Antigravity, Grok Build (was Cursor), Devin (was Windsurf) |
| **Agent** | Runs in the terminal, reads and edits your whole project, runs commands | Real projects, games, sites, contracts | Claude Code, Codex, Antigravity CLI (was Gemini CLI) |

**Where to start:** a chat to learn the words, then an agent once you have a repo. Agents do the most, and the git guides you just did are what keep them safe.

* * *
## Steps

### 1. Install one

Go to the tool's official site and follow its install steps. Type the address yourself, from the company's own docs. Fake installers are a real way people lose wallets.

### 2. Open it in a project folder

An agent works on whatever folder you start it in, and can touch everything inside. So always go into the project first:

```
cd Desktop/my-first-thing
```

Then start the tool there. Never start it in your home folder or Desktop itself.

### 3. Give it a first job

> Read this repo and tell me what's in it. Then add an index.html with a single page that says hello in big type, and commit it.

Watch what it does. Most agents ask before running a command or editing a file. Read each ask before saying yes.

### 4. Check its work

```
git log --oneline
git diff HEAD~1
```

The first shows its commit. The second shows exactly what it changed.

* * *
## Things that save time

- **Permission settings:** most agents let you allow safe things (reading files, running tests) without asking each time. Don't allow everything until you trust your setup.
- **A notes file:** many agents read a file in your repo (often `CLAUDE.md` or `AGENTS.md`) at the start of every session. Put what the project is, and your rules, in it.
- **Free tiers run out fast** on agents. Chat plans are cheapest for learning.

* * *
## Ask your AI

> I'm an artist new to coding. I want to make [a small browser game / a generative art piece / a website for my work]. Which kind of AI coding tool fits, and what's the smallest first version I could build this week?

* * *
## If it went wrong

- **"command not found" after installing** → close the terminal and open a new one. Still nothing: search the tool's install docs for the exact message ([Get unstuck](asking-for-help.md)).
- **It edited files you didn't want touched** → `git restore .` throws away everything since the last commit. That's why you commit often.

* * *
## Words used

[agent](../glossary.md#agent) · [prompt](../glossary.md#prompt) · [repo](../glossary.md#repo) · [diff](../glossary.md#diff)

**Next:** [Working with AI](working-with-ai.md)
