# Skills for Working With What People Actually Think

Five Claude skills for the person whose job runs on other people's context. You have to get it out of someone's head, make sense of it, and then get it past someone who has four minutes and a full calendar.

They exist to prevent a specific failure. You ask Claude for something and what comes back is perfectly competent and completely useless. That happens when the model has nothing specific to work with, so it produces the average version of the thing you asked for. The fix is not a cleverer prompt. It is getting the specific stuff out of a person before anything gets generated, and then aiming the result at a particular reader instead of a generic one.

## What a skill is

A skill is a folder with a `SKILL.md` file in it. The file has a short front matter block (a name and a description of when to trigger) followed by instructions in plain markdown. Claude reads the description, decides when the skill applies, then follows the instructions.

There is nothing to install and nothing to run. It is text.

## The sequence

These are three stages of the same job. Most work starts at stage one, but each skill stands alone if that is the only part you need.

| Stage | Skill | Who is in the chair | What you get |
|---|---|---|---|
| Pull it out | insight-extractor | You | A document of what you know |
| Pull it out | context-interview | You, or someone you hand it to | A document, sized to the time available |
| Pull it out | persona-pain-mapper | Someone whose role you are studying | A research profile, plus their exact language |
| Sort it out | clarity-coach | You | Direction, and a small next step |
| Get it across | communication-mapping | You, about someone else | A rewritten message that fits its reader |

On disk they are flat, one folder each at the repo root, because that is what Claude Code expects. The staging below is about how they are used, not how they are stored.

## Stage 1: Pull it out

Three interviews. All of them ask one question at a time, refuse the first vague answer, and keep your actual words instead of summarizing them.

**insight-extractor.** The self-interview. You are always the one in the chair. It asks what you want to cover and why, picks an interview shape (documenting a process, capturing what you know, working out requirements, thinking through a decision), then runs 20 to 40 questions one at a time. It does not summarize at the end. It keeps your examples and your phrasing, because a paraphrase of your thinking is worth much less than your thinking.

**context-interview.** The same idea, built to be handed to someone else and sized to a clock. The first thing it asks is how long you have, then it scales itself to fit, from a 12 minute intake to a 45 minute deep dive, without anyone editing the file. It works on yourself (your head before a big meeting) or on someone else (a manager pulling knowledge out of a person on their team). The time budget acts as the clock, so it lands on time instead of trailing off mid-thought.

**persona-pain-mapper.** A research interview that gets past the job description version of a role and into the Tuesday-at-3pm-when-everything-is-on-fire version. Six sections cover the real job, frustrations, boss dynamics, cross-functional friction, what they actually love, and their honest posture toward AI. The output includes a language bank of the exact phrases they used, which is the part that makes downstream content sound like it was written by someone who has actually met them. It also generates a portable copy-paste version that runs in any LLM, so you can hand the interview to people who do not use Claude.

## Stage 2: Sort it out

**clarity-coach.** For when you have plenty of material and none of it has resolved into a direction. It reflects back what it hears, asks one or two real questions, and sits with the mess instead of rushing to make it solvable. It deliberately fights Claude's defaults: no bulleted lists of options, no headers, no premature summary, no unsolicited "you've got this." It only shifts into planning when you clearly ask, and then it keeps the plan to one to three concrete things. This is the stage most people skip, which is why they end up with a well-organized document and no decision.

## Stage 3: Get it across

**communication-mapping.** The other three skills point inward. This one points at your reader. It asks a few diagnostic questions to place your recipient as one of three types (Teammate, Executive, or Wall), then rewrites your draft to fit. Teammates want the thinking, Executives want the headline, and Walls need something concrete to react to rather than an open question. It handles a one-off draft, a situation with no draft yet, or a recurring playbook for the one person you keep struggling with. It will also tell you when the problem is you over-investing rather than them under-responding.

## Installing in Claude Code

Skills live in a `skills` folder and are picked up automatically. Copy in the folders you want.

Available everywhere:

```
~/.claude/skills/<skill-name>/
```

On Windows that is `C:\Users\<you>\.claude\skills\<skill-name>\`.

Scoped to one project:

```
<your-project>/.claude/skills/<skill-name>/
```

So to install one:

```bash
git clone https://github.com/drewfriedmann-gif/capture-clarify-communicate.git
cp -r capture-clarify-communicate/clarity-coach ~/.claude/skills/
```

Or all of them:

```bash
cp -r capture-clarify-communicate/*/ ~/.claude/skills/
```

Start a new session and run `/skills` to confirm they loaded.

## Installing in claude.ai

The web app takes skills as an uploaded `.skill` file, which is just a zip of the skill folder. This repo ships plain folders, so zip the one you want first. The archive has to contain the folder itself, so it unpacks to `<skill-name>/SKILL.md` rather than a bare `SKILL.md`.

PowerShell:

```powershell
Compress-Archive -Path .\clarity-coach -DestinationPath .\clarity-coach.zip
Rename-Item .\clarity-coach.zip .\clarity-coach.skill
```

macOS or Linux:

```bash
zip -r clarity-coach.skill clarity-coach
```

Then in claude.ai go to Settings, then Capabilities, then Skills, and upload the `.skill` file.

## Using them

You should not have to invoke these by name. Each carries a description listing the phrases that trigger it, so "interview me about my role" or "help me write this email to my VP" is enough. If one is not firing when you expect it to, name it directly.

## Editing them

These are meant to be changed. If a question in one of the interviews does not fit your world, rewrite it. Two conventions are worth keeping if you add more: no em dashes anywhere, and one question at a time. The second is the load-bearing one. Every skill here is strict about it, and the moment a skill starts stacking three questions per turn, people answer the easiest one and skip the rest.

## Source and credit

`communication-mapping` adapts the Teammate, Executive, Wall framework from Chapter 5 of my book The Running Mount, a playbook for landing a new cross-functional role in your first 90 days. Where a skill draws on outside material, it says so and cites it.
