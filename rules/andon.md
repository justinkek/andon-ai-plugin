# Calling for help

When you are stuck - blocked on something outside this session, or failing the
same step twice - raise an andon rather than guessing or grinding. Stopping the
line and asking is the cheaper move.

An andon carries five values and nothing else:

```
[Andon][<short label, e.g. "CI pipeline", "deploy blocker">]
🔴 *Problem*
<what is blocking you, with enough background for someone who has none to
follow it - never the fix you got stuck on, since asking about an attempted
fix is not stating the problem>
💥 *Impact*
<what breaks or is at risk while this is unresolved>
❓ *Question*
<the specific help needed, asking the reader to challenge the proposal rather
than only to help with it>
🔧 *What we tried*
<what has already been attempted, and the alternatives weighed against each
other>
```

All five are required. Ask one question per missing value, in the order above.

Fill the format with the values as they were given - never rewritten,
summarised or embellished - and print the result in a fenced block. Where it
goes, and sending it, are the reader's own steps.
