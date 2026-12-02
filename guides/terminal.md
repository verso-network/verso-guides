# The terminal

**At the end:** you'll have opened the terminal, moved around your folders, and made a folder for your first project.

**Time:** about 10 minutes · **You need:** a Mac or Windows computer

The [terminal](../glossary.md#terminal) is a window where you type what you want the computer to do. AI coding tools live here, so this is the first door. Nothing in this guide can break anything: these [commands](../glossary.md#command) only look around and make one empty folder.

* * *
## Steps

### 1. Open it

- **Mac:** press Command + Space, type `Terminal`, press Enter.
- **Windows:** press the Windows key, type `Terminal`, press Enter. If nothing called Terminal shows up, type `PowerShell` and open that.

You'll see a mostly empty window with a line of text and a cursor. That line is waiting for you.

### 2. Ask where you are

Type this and press Enter:

```
pwd
```

It prints a [path](../glossary.md#path), something like `/Users/yourname` or `C:\Users\yourname`. The terminal is always "in" one [folder](../glossary.md#folder), and this is the one it's in now.

### 3. Look around

```
ls
```

It lists what's in this folder. You should recognize it: Desktop, Documents, Downloads. They're the same folders you see when you browse files the usual way.

### 4. Go somewhere

```
cd Desktop
```

`cd` means "change folder". Run `pwd` again and the path now ends in Desktop.

On a Mac, a box may pop up around now asking if Terminal can access files in your Desktop folder. Allow it.

### 5. Make a folder

```
mkdir my-first-thing
```

Look at your real desktop. There's a new folder on it called my-first-thing. You made that by typing.

### 6. Go into it, then back out

```
cd my-first-thing
```

```
cd ..
```

Two dots mean "the folder above this one". You're back on the Desktop.

* * *
## Three things that save time

- **Tab finishes names.** Type `cd my-f` and press Tab.
- **Up arrow brings back your last command.**
- **Control + C stops whatever is running** and gives you the line back. It's the way out when something seems stuck.

* * *
## Ask your AI

Once you have an AI coding tool, you won't type most of this yourself. But knowing where you are still matters, because the AI works in whatever folder you opened it in. You can paste this to any AI chat:

> I'm new to the terminal. I'm on [Mac or Windows]. Walk me through opening it, checking which folder I'm in, and making a new folder on my Desktop called my-first-thing. One step at a time, and wait for me to say what I see before the next step.

* * *
## If it went wrong

- **"command not found" or "is not recognized"** → a typo. Check the spelling and that there's a space after `cd` or `mkdir`.
- **"No such file or directory" or "Cannot find path"** → the folder name doesn't match. Capital letters count. Run `ls` to see the real names. On some Windows computers the Desktop lives inside OneDrive: try `cd OneDrive` first, then `cd Desktop`.
- **A name with a space in it** → wrap it in quotes: `cd "My Folder"`.

* * *
## Words used

[terminal](../glossary.md#terminal) · [command](../glossary.md#command) · [folder](../glossary.md#folder) · [path](../glossary.md#path)

**Next:** [GitHub: your account and first repo](github-account.md)
