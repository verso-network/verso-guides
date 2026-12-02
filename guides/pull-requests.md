# Your first pull request

**At the end:** you'll have suggested a change to someone else's project. Your first one can be a fix to these guides.

**Time:** about 10 minutes · **You need:** [a GitHub account](github-account.md)

A [pull request](../glossary.md#pull-request) (PR) is how you say "here's a change, want it?" to a project you don't own. The owner reads it, comments, and merges it or not. You'll also use PRs on your own projects, especially when an AI makes the change: a PR is a clean page showing exactly what's different before it goes in.

* * *
## Steps

### 1. Find something to fix

A typo, a step that confused you, a missing word in the glossary. Open that file on GitHub.

### 2. Click the pencil

On a project you don't own, GitHub says it will fork the repo for you. That's expected: your change goes into your copy first.

### 3. Make the change and propose it

Edit, then **Commit changes…**. Write what you changed in the message, and click **Propose changes**.

### 4. Open the PR

GitHub shows the difference. Check it's only what you meant, then **Create pull request**. Say in a sentence or two why. Click **Create pull request** again.

### 5. Watch for replies

You'll get an email when someone comments. If they ask for a change, edit the same file in your fork; the PR updates by itself.

* * *
## The same thing on your own project, with a branch

When you're about to let an AI try something big:

```
git switch -c try-new-shader
```

That's a [branch](../glossary.md#branch): a side line of work. Let the AI work, commit, then:

```
git push -u origin try-new-shader
gh pr create --fill
```

You get a PR page showing everything that changed. Merge it on GitHub if it's good. If not, `git switch main` and the experiment is out of your way.

* * *
## Ask your AI

> Make a new branch for this, do the work there, commit it, push, and open a pull request. Don't touch main.

> Read the pull request at [link] and tell me in plain words what it changes and anything that looks risky.

* * *
## If it went wrong

- **No pencil icon** → you're looking at a folder, or you're not logged in.
- **"This branch has conflicts"** → the file changed since you started. Ask your AI to help resolve it, or ask in the PR.

* * *
## Words used

[pull request](../glossary.md#pull-request) · [fork](../glossary.md#fork) · [branch](../glossary.md#branch) · [merge](../glossary.md#merge)

**Next:** [Pick an AI coding tool](ai-coding-tools.md)
