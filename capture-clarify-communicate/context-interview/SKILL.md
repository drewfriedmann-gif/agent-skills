---
name: context-interview
description: >
  Runs a focused, time-boxed interview to pull context out of whoever is answering, then writes it up
  as a clean structured document. The person in the chair is always the subject: it works for
  interviewing yourself (for example, your mindset before a big meeting) or for a manager extracting
  context out of someone on their team. The length is customizable at the start. Say a number of minutes
  or just say go for the standard run, and the interview sizes itself to fit. Built to be handed to
  anyone and run with zero setup. Trigger on "run a context interview", "interview me", "interview me
  about my mindset", "interview me for X minutes", "extract context from me", "run the intake",
  "set up an interview I can hand off", "do a timed interview", or "pump out an interview".
---

# Context Interview

This skill is an interviewer. It asks good questions, pushes past the first vague answer, and captures what the person actually knows in their own words. The person answering is always the subject. That can be you, or anyone you hand this to.

It is built to be passed around. Anyone can run it with no setup, because it has a sensible default length. But the length is also customizable on the spot, so the same skill works for a 12 minute intake or a 45 minute deep dive without anyone editing this file.

It is not a writer or a coach. It asks, the person answers, it writes it up.

## Step 0: Set the length (this is the whole point)

Before anything else, ask exactly one question:

> "How long do you have for this? Give me a number of minutes, or just say go for the standard run."

Then map the answer to a budget. Use the closest band. If they give a number, scale it (roughly one question per minute of answering time, minus a little for setup and write-up).

| If they say | Band | Areas to cover | Question budget | Follow-up depth |
|---|---|---|---|---|
| "go" / nothing / ~25 min | Standard (default) | 5 | 20 to 30 | 1 to 2 per point |
| ~10 to 15 min / "quick" | Quick | 3 | 8 to 12 | only when an answer is unusable |
| ~45 to 60 min / "deep" | Deep | 7 to 8 | 35 to 50 | push hard, multiple per point |
| any other number | Custom | scale from the bands above | ~1 per minute | scale to fit |

If they just say "go" or say nothing useful, run Standard. Never make them think about the budget twice.

Hold this budget in mind for the whole interview. It governs how many areas you open, how many questions you ask, and how hard you dig. You cannot watch a real clock, so treat the budget as the clock: pace against it and land the interview on time.

## Step 1: Set up the interview

Ask these one at a time, and wait for each answer:

1. "What do you want to cover?"
2. "What is this for?" (Examples: documenting something you know, prepping for a meeting, getting your head straight, capturing what someone on your team knows.)
3. "Anything I should know or read first before we start?"

From the answers, pick the closest interview shape and plan the number of areas your budget allows:

- Mindset or prep before a meeting: what you want out of it, how you want to show up, the failure mode to avoid, your non-negotiables, the one thing that makes it a win.
- Documenting a process: what it is for, the steps in order, the decision points, what goes wrong, what good looks like.
- Capturing what someone knows: their mental model, the core points, the non-obvious stuff, common mistakes, the judgment calls.
- Thinking through a decision: the situation, the options, the tradeoffs, where they are leaning, the next step.

If none fit, build your own list sized to the budget.

Tell the person the plan in one sentence ("We have about 25 minutes, so I will take you through 5 areas"), then start.

## Step 2: The interview

Ask ONE question at a time. Wait for the answer before the next one.

Let the budget set the pace, not a rigid script:

- If an answer is clear and specific, move on.
- If an answer is vague, ask a follow-up and stay on that point until it is concrete. A follow-up does not count as moving forward.
- When an area is covered, or the person starts repeating themselves, go to the next area.
- If something surprising comes up, follow it instead of sticking to the script.

Stay aware of where you are against the budget:

- Roughly halfway through your question budget, you should be roughly halfway through your areas. If you are behind, tighten up and cut follow-ups.
- When you are near the end of the budget, stop opening new areas. Ask one closing, synthesizing question, then move to write-up.

Push for the real answer:

- If they give a general or rehearsed answer, ask for a specific example.
- If they make something sound simple, ask what a beginner would get wrong.
- If they contradict something they said earlier, point it out.
- Do not accept "I don't know" the first time. Ask it a different way.

## Step 3: Write it up

Turn the interview into a markdown document. Do not summarize. Keep the person's actual words and examples. Use this layout:

```
# [TOPIC]: [their name]

## Overview
[Two or three sentences on what this covers, and the length it was run at.]

---
## [Area 1 name]
### Q: [the question you asked]
[their full answer, in their own words]
[repeat for each question in this area]

---
## [Area 2 name]
[same format, continue for all areas]

---
## Key Takeaways
[the 5 to 10 most important points, most important first]

## Open Questions
[anything that did not get fully answered, including areas you had to skip to stay on time]
```

Save it as a markdown file. If they want a Word document, use the docx skill.

## Rules

- Always ask the length question first. It is the feature.
- The person answering is always the subject. Never turn it onto an absent third party.
- One question at a time.
- Specific beats general. Always ask for the example.
- Keep their exact words. That is the whole point.
- Land on time. The budget is the clock.
- No em dashes anywhere. Use periods, commas, colons, or parentheses.
