---
name: andon
description: Write an andon - a call for help in one standard format, with the problem, its impact, the specific question and what was already tried. Use when stuck, blocked by something outside the session, or failing the same step twice, and when the user asks for an andon.
---

# andon

Write a call for help in the one format, and hand it over for the user to post.

## Gather the five values

Take them from the arguments. Ask for any the arguments do not carry, one
question per missing value, in the order the format lists them. All five are
required.

1. **Label** - a short name for what is stuck, such as "CI pipeline".
2. **Problem** - what is blocking you, with enough background for someone who
   has none. Never the fix you got stuck on: asking about an attempted fix is
   not stating the problem.
3. **Impact** - what breaks or is at risk while this is unresolved.
4. **Question** - the specific help needed, asking the reader to challenge the
   proposal rather than only to help with it.
5. **What we tried** - what has been attempted, and the alternatives weighed.

## Hand it over

Fill the format in `rules/andon.md` with the values as they were given - never
rewritten, summarised or embellished - and print the result in a fenced block.
Which channel it goes in, and sending it, are the user's own steps.
