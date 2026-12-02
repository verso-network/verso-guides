# Make a generative sketch

**At the end:** you'll have a sketch that draws a new picture from every seed, and the same picture every time for the same seed.

**Time:** about 15 minutes · **You need:** a text editor, a browser. [An AI coding tool](ai-coding-tools.md) helps

Generative art is code that makes the picture, with randomness steered by you. The [seed](../glossary.md#seed) is the key idea: it's a number that fixes the randomness, so output #7 always looks like output #7. That's what lets a sketch become a collection of 100 outputs, or an NFT that draws itself.

This uses [p5.js](https://p5js.org), the friendliest drawing library for the web.

* * *
## Steps

### 1. Get the starter

Copy [examples/generative-sketch/index.html](../examples/generative-sketch/index.html) into a new folder (or a new repo). Open it in your browser by double-clicking it.

You'll see a few circles on a dark square.

### 2. Play with it

- **R** draws a new random seed.
- **S** saves the current one as a PNG, named after its seed.
- Add `?seed=7` to the end of the address and press Enter: that's output 7. Reload all you like; it doesn't change.

### 3. Make it yours

Everything under `// Change everything below this line` is the drawing. Change the palette, the shapes, the counts. Or ask your AI:

> In this p5.js sketch, replace the circles with [flowing lines that follow noise / a grid of tiles that randomly rotate / your idea]. Keep using random() and noise() so the seed still controls everything. Never use Math.random() in draw().

### 4. Check the seed still works

Open `?seed=7`, save it, reload, save it again. The two PNGs should be identical. If they differ, something is using randomness that isn't seeded (usually `Math.random()` or time).

* * *
## Things that save time

- **Rarity comes from probabilities.** `if (random() < 0.05)` happens in about 1 output in 20. That's how rare traits work.
- **B** saves outputs 1 to `COUNT`. You'll use it in [Generative collection](generative-collection.md).
- **Small canvas while working**, big for final renders. Change `createCanvas(800, 800)`.

* * *
## Ask your AI

> I'm an artist new to generative art. Look at my sketch and suggest three directions that would make the outputs feel more varied but still like a family. Explain each in one sentence, then build the one I pick.

* * *
## If it went wrong

- **Blank page** → you may be offline (p5.js loads from the internet), or there's an error. Open the browser [console](../glossary.md#console) (Mac: Cmd + Option + J in Chrome; Windows: Ctrl + Shift + J) and paste the red text to your AI.
- **Same seed, different picture** → see step 4.

* * *
## Words used

[seed](../glossary.md#seed) · [generative](../glossary.md#generative) · [console](../glossary.md#console)

**Next:** [Make a tiny game](first-game.md)
