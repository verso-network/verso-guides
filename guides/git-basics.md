# Git basics: save, undo, send

**At the end:** your repo will be on your computer, and you'll have saved a change and sent it back up to GitHub.

**Time:** about 15 minutes · **You need:** [The terminal](terminal.md) and [a GitHub repo](github-account.md)

[Git](../glossary.md#git) is the save system for your project. Every [commit](../glossary.md#commit) is a save point you can go back to. This matters more with AI, not less: an AI can change twenty files in a second, and git is how you undo that.

* * *
## Steps

### 1. Check git is there

```
git --version
```

- **Mac:** if it asks to install "command line developer tools", say yes, wait, then run it again.
- **Windows:** if it's not found, install it from [git-scm.com](https://git-scm.com/downloads/win) with the default options, then open a new terminal.

You should see something like `git version 2.x`.

### 2. Log in to GitHub from the terminal

Install the GitHub CLI from [cli.github.com](https://cli.github.com), open a new terminal, then:

```
gh auth login
```

Pick **GitHub.com**, **HTTPS**, **Yes** to authenticate git, and **Login with a web browser**. It shows a code; paste it in the page that opens.

### 3. Download your repo

```
cd Desktop
gh repo clone yourname/my-first-thing
cd my-first-thing
```

Swap `yourname` for your username. That's a [clone](../glossary.md#clone): your repo is now a folder on your Desktop.

### 4. Change something and look at it

Open `README.md` in any text editor, add a line, save. Then:

```
git status
```

It lists `README.md` as modified. To see exactly what changed:

```
git diff
```

Press `q` to get out of it.

### 5. Save it (commit)

```
git add .
git commit -m "Say what I want to make"
```

`add .` picks up every change in the folder, new files included. So before you commit, look at the list from `git status` once more: nothing should be there that you wouldn't post publicly, like a `.env` file ([Keep your secrets secret](secrets.md)). `commit -m` saves it with a message. Write the message as what the change does.

### 6. Send it (push)

```
git push
```

Refresh your repo on GitHub. Your line is there.

### 7. Get changes from GitHub (pull)

If anything changed on GitHub (you edited in the browser, or someone else pushed):

```
git pull
```

Do this before you start working, every time.

* * *
## Three ways to undo

- **Throw away changes you haven't committed:** `git restore .` puts every file git already knows back to the last commit (gone for good, so check `git diff` first). New files you made stay; delete them yourself.
- **See your history:** `git log --oneline`. Each line is a commit with a short code like `a1b2c3d`.
- **Undo a commit that's already pushed:** `git revert a1b2c3d`. It adds a new commit that undoes that one, so nothing is lost.

* * *
## Ask your AI

Most AI coding tools can run git for you. Say it plainly:

> Commit everything with a message that says what changed, then push.

> Show me what changed since my last commit, in plain words.

> The last change broke things. Undo it with git revert, then show me the log.

* * *
## If it went wrong

- **"Please tell me who you are"** → git wants your name once: `git config --global user.name "Your Name"` and `git config --global user.email "you@example.com"`. Use the email GitHub shows as your private one under Settings → Emails if you don't want yours public.
- **Push says "rejected" or "fetch first"** → GitHub has commits you don't. Run `git pull`, then `git push` again. If pull talks about "divergent branches", ask your AI to walk you through it.
- **Something about a "merge conflict"** → two changes touched the same lines. Ask your AI: "I have a merge conflict, walk me through it."

* * *
## Words used

[git](../glossary.md#git) · [clone](../glossary.md#clone) · [commit](../glossary.md#commit) · [diff](../glossary.md#diff) · [push](../glossary.md#push) · [pull](../glossary.md#pull)

**Next:** [Find your way around GitHub](github-tour.md)
