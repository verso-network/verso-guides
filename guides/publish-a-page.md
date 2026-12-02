# Put a page online

**At the end:** something you made will have a real web address you can post, for free.

**Time:** about 10 minutes · **You need:** [Git basics](git-basics.md), a repo with an `index.html` in it

GitHub Pages turns a repo into a website. It suits sketches, small games, portfolios and project pages: anything that's just files, with no server or database.

* * *
## Steps

### 1. Have an index.html at the top of the repo

That's the page people land on. No `index.html` yet? Ask your AI:

> Make an index.html for this repo: a simple page with my name, one line about my work, and links to [my X, my site]. Commit and push it.

### 2. Make the repo public

On free accounts, Pages only works for public repos. Repo → **Settings** → scroll to the bottom → **Change visibility** → **Public**.

Before you do, check there's nothing private in it ([Keep your secrets secret](secrets.md)). The whole history becomes public, not just the latest files.

### 3. Turn Pages on

Repo → **Settings** → **Pages**. Under **Build and deployment**:

- **Source:** Deploy from a branch
- **Branch:** the one your `index.html` is on (usually `main`), folder `/ (root)` → **Save**

### 4. Wait, then open it

After a few minutes (up to ten the first time) the Pages settings show your address:

```
https://yourname.github.io/my-first-thing/
```

Every time you push, the site updates within a minute or two.

* * *
## Things that save time

- **A repo named `yourname.github.io`** is served at `https://yourname.github.io/` with nothing after it. Good for a portfolio.
- **Your own domain** (like `yourname.art`) can point at it: Settings → Pages → Custom domain. Verify the domain first (your profile Settings → Pages → Add a domain), so nobody else can claim it if you later switch the site off. GitHub's docs and your domain seller say which records to add.

* * *
## Ask your AI

> Set this repo up to publish on GitHub Pages from the main branch. Make sure every link and image path works when the site lives at /repo-name/ rather than at the root.

* * *
## If it went wrong

- **404 page** → wait up to ten minutes. Still 404: check the file is called exactly `index.html` (lowercase), sits at the top of the repo, and is on the branch you picked.
- **The page loads but images or scripts are missing** → paths starting with `/` point at `yourname.github.io/` and skip your repo's name. Use `images/cat.png`, not `/images/cat.png`.
- **No Pages option** → the repo is still private, or it isn't yours (you need admin rights on the repo).

* * *
## Words used

[repo](../glossary.md#repo) · [push](../glossary.md#push) · [domain](../glossary.md#domain)

**Next:** [Make a generative sketch](generative-sketch.md)
