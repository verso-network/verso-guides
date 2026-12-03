# Make a tiny game

**At the end:** you'll have a small game that runs in a browser, with your own art in it, online at a link you can share.

**Time:** an evening · **You need:** [an AI coding tool](ai-coding-tools.md), [Working with AI](working-with-ai.md), a new repo

The trick is to make something tiny and finished, not something big and half-done. One screen, one goal, one way to lose. Browser games are the easiest start: no install for players, and you can post a link.

* * *
## Steps

Each step is one ask. Play it after every step, and commit when it works.

### 1. Something on screen that moves

> Make a browser game in a single index.html using a canvas, no libraries. Show a square in the middle that I move with the arrow keys or WASD. Keep it inside the screen.

### 2. A goal

> Add a gem at a random spot. When the square touches it, add one to a score in the corner and move the gem somewhere new.

### 3. A way to lose

> Add an enemy that slowly follows the square. If it touches the square, show "game over" and the score, and restart when I press space.

You now have a game. Commit it.

### 4. Your art

Draw a player, a gem and an enemy. Save them as PNGs with transparent backgrounds in an `art` folder, then:

> Replace the square, the gem and the enemy with art/player.png, art/gem.png and art/enemy.png. Keep the hitboxes about the size of the drawings.

### 5. Feel

Feel is what separates a test from a game. Pick one at a time:

> Make the enemy speed up a little every 5 points.

> Add a small screen shake and a flash when I pick up a gem.

> Add sound effects: a blip on pickup, a low buzz on game over. Generate them in code with the Web Audio API so I don't need sound files.

### 6. Put it online

Follow [Put a page online](publish-a-page.md). Then send the link to someone: a game isn't finished until someone else has played it.

* * *
## Things that save time

- **Free art and sound to fill gaps:** [Kenney](https://kenney.nl/assets) makes thousands of game assets that anyone can use, even commercially. Check the license of anything else ([Credit and licenses](credit-and-licenses.md)).
- **Phones:** ask for touch controls early if you want people to play from an X link.
- **When it outgrows one file:** ask your AI about [Phaser](https://phaser.io) for bigger browser games, or [Godot](https://godotengine.org) for desktop and console-style games.

* * *
## Ask your AI

> I want to make a tiny game about [your idea]. Shrink it to the smallest version that's still fun: one screen, one goal, one way to lose. Give me five steps, each one I can play and check, and wait for me after each.

* * *
## If it went wrong

- **Blank page** → open the browser [console](../glossary.md#console) (Mac: Cmd + Option + J in Chrome; Windows: Ctrl + Shift + J) and paste the red text to your AI.
- **Images don't show when you double-click the file** → some browsers block loading files that way. Ask your AI: "how do I run a local server for this folder?"
- **It got worse with every fix** → restore the last commit that worked and ask in smaller steps.

* * *
## Words used

[console](../glossary.md#console) · [commit](../glossary.md#commit)

**Next:** [Credit and licenses](credit-and-licenses.md)
