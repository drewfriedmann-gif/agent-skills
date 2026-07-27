# Code Translator

A Claude skill for people who work with AI agents but do not write code.

## The problem

An agent stops and asks permission to run something. On screen is a line like this:

```
git status --short; Write-Output "--- branch ---"; git branch --show-current; git rev-parse --abbrev-ref --symbolic-full-name '@{u}' 2>&1
```

Three buttons: deny, allow once, always allow. No explanation of what any of it does.

So you deny it, ask what it was, wait, then approve. Four steps, dozens of times a day. Or you stop reading and approve everything, which is worse.

Agents request consent for actions they never explained. That is not meaningful consent, and it is the actual thing this fixes.

## What it does

It explains the thing before you have to decide on it, in the message right above the prompt. Two layers, both delivered in the moment:

**Plain English.** What this does and why it wants to. One or two sentences.

**The vocabulary.** What `rev-parse` is, what `--abbrev-ref` does, what `@{u}` is shorthand for. Short definitions, a few words each.

The second layer is the point. Getting through today's popup is worth something. Being able to read next month's without help is worth more.

It covers anything with code in it, not just approval prompts: commands, diffs, errors, files the agent just wrote for you, and anything you paste in.

## It gets quieter as you learn

The failure mode for a tool like this is nagging. Explaining `-v` for the four hundredth time is how you end up turning it off and never turning it back on.

So it has two off switches.

**Retirement is permanent and specific.** Say `retire -v` and it never explains that again, in any session. The retired list lives at the bottom of `SKILL.md`. Only you add to it. The skill will never decide on its own that you have learned something, because some things take three reps and some take thirty, and guessing wrong on someone's behalf strands them.

**Quiet mode is temporary and total.** Say `quiet` and everything stops. Say `translate` and it comes back. That one is for being in a hurry, not for having graduated.

Output shrinks on its own over time, because there is less left that is new to you.

## What a skill is

A skill is a folder with a `SKILL.md` file in it. The file has a short front matter block (a name, and a description of when it should trigger) followed by instructions in plain markdown. Claude reads the description, decides when the skill applies, then follows the instructions.

There is nothing to install and nothing to run. It is text.

## Setup

Copy the `code-translator` folder into your skills directory:

- Claude Code: `~/.claude/skills/`
- Claude desktop or web: upload it as a skill in settings

For the explain-before-you-approve behavior specifically, add a line to your `CLAUDE.md` so it applies everywhere, not just when the skill happens to fire:

```markdown
Any time code is in play, say what it does in plain English first,
in the message immediately before it. Not after, and not only when
I ask. Keep it to roughly six lines. If I say "quiet," stop until
I say "translate."
```

That is what puts the explanation in eyeline at the moment you decide, instead of after you have already clicked.

## What it will not do

**It will not teach you to write code.** You are learning to read, the way a traveler learns to read menus and street signs without moving to the country. That is a complete goal on its own.

**It will not quiz you.** No comprehension questions at the end. Language learners go through a stretch where they understand far more than they can produce, and pushing people to perform during it is how you make them quit.

**It will not use a word without translating it.** Including words that feel like plain English to technical people: staged, upstream, remote, HEAD, dependency, environment. Handing over an untranslated term is the exact thing this exists to prevent.

**It will not lead with safety.** Whether something is reversible matters, but it is the second question. The first one is what is actually happening.

## One thing worth knowing

The scariness of a word has almost no relationship to the danger of the command.

`rm -rf node_modules` reads like a threat and is routine maintenance, because that folder exists to be regenerated. `git checkout -- notes.md` reads like nothing at all and permanently destroys every unsaved edit in that file.

Same word, two jobs: `git checkout main` switches branches and is harmless. `git checkout -- file` throws your work away. The `--` is the only tell.

That is why a list of frightening words does not work, and why this explains things instead.
