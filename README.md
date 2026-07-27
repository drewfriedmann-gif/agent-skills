# Agent Skills

Claude skills I actually use, packaged so you can drop them into your own setup.

A skill is a folder with a `SKILL.md` file in it. The file has a short front matter block (a name, and a description of when it should trigger) followed by instructions in plain markdown. Claude reads the description, decides when the skill applies, then follows the instructions. There is nothing to install and nothing to run. It is text.

## What is in here

| Project | What it is |
|---|---|
| [code-translator](code-translator/) | Explains what code actually says, in plain English, before you have to approve it. For people who work with AI agents but do not write code. |
| [capture-clarify-communicate](capture-clarify-communicate/) | Five skills that work as a sequence: get what is in your head onto the page, sort out what you actually think, then say it so the recipient hears it. |

Each folder has its own README explaining the thinking behind it.

## Installing a skill

Copy the skill folder into your skills directory:

- Claude Code: `~/.claude/skills/`
- Claude desktop or web: upload it as a skill in settings

For a bundle like `capture-clarify-communicate`, copy the individual skill folders inside it, not the wrapper.

## How this repo stays current

These skills live in a private master folder that Claude reads directly. This repo holds published copies of a chosen few. Keeping two copies of anything invites drift, so the copying is one direction and one direction only.

**`publish-list.txt`** decides what is public. A skill that is not named there is not published, and only `SKILL.md` travels unless extra files are named explicitly. Silence means private, which is the safe default when the master folder also contains client work and material from books.

**`publish-hold.txt`** names files that are deliberately different here, so a publish can never quietly revert an intentional edit.

**`publish.ps1`** does the copying. It never commits and never pushes. It reports what changed and stops, so a human looks before anything ships.

```powershell
.\publish.ps1           # rehearse, write nothing
.\publish.ps1 -Apply    # write the files, then review with git diff
```

Skills are edited in the master folder, never here. This repo is an output, not a workspace.
