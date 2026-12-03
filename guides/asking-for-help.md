# Get unstuck

**At the end:** you'll have a routine for solving a problem with your AI, finding answers yourself, and asking a person in a way that gets answered.

**Time:** about 10 minutes · **You need:** [Working with AI](working-with-ai.md)

Everyone gets stuck, many times a day. People who make things aren't stuck less often; they have a routine for it. This is the routine. Most problems end at step 3.

* * *
## Steps

### 1. Read the error, all of it

Something went wrong, and somewhere it said so: in the terminal, or in the browser's [console](../glossary.md#console). Read the whole message before doing anything. It usually names a file and a line number, and that's most of the answer.

Copy it as text, word for word. A photo of your screen can't be searched.

No error at all, it just looks or behaves wrong? Write down what you see and what you expected to see.

### 2. Tell your AI four things

1. **What you're making**, in one line.
2. **What you did**: the command you ran, or what you last asked for.
3. **What happened**: the whole error, or what looks wrong.
4. **What you expected** instead.

These four work everywhere: with an AI, in a search, and with a person.

### 3. Ask for the cause before the fix

An AI that jumps straight to fixing will guess, and a wrong guess leaves you with two problems. Ask it to look first:

> Don't change anything yet. Tell me what you think is causing this, and how we can check that you're right.

When the cause makes sense, let it fix that one thing. Then look for yourself: run it, click it, play it. "Fixed!" from the AI is a claim, not a result.

### 4. Two failed fixes means stop

If two tries haven't fixed it, a third try in the same conversation rarely will. The conversation is now full of wrong ideas and the AI keeps building on them.

1. Go back to the last [commit](../glossary.md#commit) that worked: `git restore .`, or say "undo everything since the last commit".
2. Start a new conversation.
3. Give it the four things from step 2, plus what you already tried and that it didn't work.

### 5. Make it look things up

AI answers from memory, and its memory is older than your tools. When it's guessing, send it to the source:

> Read the current official docs for [the tool] before answering. Tell me which version you're reading about and give me the link.

The source, in order of trust:

1. **The tool's own docs**, and its changelog if this worked last week and doesn't now.
2. **The tool's [issues](../glossary.md#issue) on GitHub.** Someone has usually hit the same error. Search the open and the closed ones.
3. **A web search for the error.** Put the exact message in quotes, and take out the parts that are only yours, like your folder names.

You can do all three yourself, with no AI. Check the date on anything you find: an answer from three years ago may be about a different version.

### 6. Make the problem smaller

Still stuck? Find the smallest thing that still breaks.

> Make the smallest possible example that shows this problem: one file, nothing else from my project.

Often the problem disappears in the small version, which tells you it's somewhere in what you left out. If it's still there, you now have something short enough to show a person.

### 7. Ask a person, anywhere

When the routine runs out, ask people. Good places: the tool's own issues or discussions on GitHub, its forum or chat, or any community you're part of. The same four things from step 2, plus your setup (Mac or Windows, which tool, which version) and what you tried.

When it's solved, go back and say what fixed it. The next person with your error will find it.

* * *
## Before you paste anything anywhere: check for secrets

Look at your text and screenshots for keys, `.env` contents, [seed phrases](../glossary.md#seed-phrase) or private keys. Crop or blur them. If one gets out, delete the message and rotate the key ([Keep your secrets secret](secrets.md)).

**Nobody helping you will ever need your seed phrase, private key, or to "verify your wallet".** Anyone who messages you privately after you ask a question in public, and asks for those, is a scammer. Real help happens in the open.

* * *
## Example

> **Making:** a little platformer in the browser.
> **Did:** asked my AI to add jumping, then opened index.html.
> **Happened:** the page is blank. Console says `Uncaught ReferenceError: player is not defined at game.js:42`
> **Expected:** the character on screen, jumping with space.
> **Tried:** asked for a fix twice; the error moved to line 45 both times.
> Mac, using an agent in the terminal.

* * *
## Things that save time

- **Commit every time something works.** Getting unstuck is easy when "go back to when it worked" is one command.
- **Ask a second AI.** A different one, given the same four things, often sees what the first one couldn't.
- **Walk away.** Ten minutes off the screen solves more than a tenth try.

* * *
## Ask your AI

> I'm stuck. Here's what I'm making, what I did, what happened and what I expected: [paste]. Don't change any files yet. Give me the two or three most likely causes, most likely first, and how to check each one. If you aren't sure, say so and read the official docs first.

* * *
## If it went wrong

- **It keeps saying "fixed" and it isn't** → step 4. Go back to the last commit and start a new conversation.
- **Every answer you find is about an old version** → ask your AI which version you have installed, then search with that version number.
- **You can't find any error message** → ask: "Where would an error for this show up, and how do I open that?"

* * *
## Words used

[console](../glossary.md#console) · [commit](../glossary.md#commit) · [issue](../glossary.md#issue) · [seed phrase](../glossary.md#seed-phrase)

**Next:** [Put a page online](publish-a-page.md)
