# Working with AI

**At the end:** you'll have the habits that make vibe coding work: small asks, save points, and describing what you see.

**Time:** about 10 minutes to read, then forever · **You need:** [an AI coding tool](ai-coding-tools.md)

You don't need to read code to make things with AI. You need to be good at saying what you want, noticing what's wrong, and undoing. Those are art-director skills, and you already have them.

* * *
## The loop

### 1. Ask for one small thing

Not "make me a game". Instead: "a square I can move with the arrow keys". Then "add a wall it can't go through". Then "when it touches the gem, play a sound". Each step is something you can check by looking.

### 2. Look at it yourself

Open it, click it, play it. Don't trust "done!" from the AI. It says that when things are broken too.

### 3. Say what you see, not what you think is wrong

Good: "The square goes through the wall when I hold right. It should stop at the wall's edge."
Less good: "Fix the collision bug."

Paste error messages whole, word for word. Screenshots work in most tools too.

### 4. Commit when it works

Every time something works, save it: "commit this". Then the next experiment is free, because you can always go back.

### 5. Undo when it spirals

If two or three tries at a fix make it worse, stop. Go back to the last commit (`git restore .`, or "undo everything since the last commit") and ask differently, or ask for the change in smaller pieces.

* * *
## Things that save time

- **Ask for a plan first** on anything big: "Don't write code yet. Tell me how you'd do this in steps." Fix the plan, then say go.
- **Ask it to explain** whenever you want to learn: "What does this file do, in two sentences?"
- **Start fresh** when a session gets long and confused. A new session with a clear ask beats arguing with a tired one.

* * *
## What AI is bad at

- **Knowing what's current.** It may suggest old versions or services that shut down. Check dates.
- **Saying it doesn't know.** It will invent a function or a setting that doesn't exist. If something "should work" and doesn't, ask it to check the real docs.
- **Money and security code.** Contracts, payments and logins need a second look from a person. See [Before mainnet](before-mainnet.md).
- **Taste.** That's your job.

* * *
## Ask your AI

Put this at the start of a session, or in your project's notes file:

> I'm an artist, not a developer. Work in small steps. After each step tell me what to open or click to check it, and wait for me. Commit after each step that works. Never delete files or run anything that touches money or keys without asking me first.

* * *
## If it went wrong

- **It keeps "fixing" the same thing** → stop, restore the last commit, describe what you see more concretely.
- **It says a package or command doesn't exist** → it may have made it up. Ask: "Is this real? Check its official docs."

* * *
## Words used

[prompt](../glossary.md#prompt) · [commit](../glossary.md#commit) · [vibe coding](../glossary.md#vibe-coding)

**Next:** [Keep your secrets secret](secrets.md)
