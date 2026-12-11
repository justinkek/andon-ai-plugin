<h1 align="center">andon-ai-plugin</h1>

<p align="center">stop the line and ask</p>

## 1. What it is

An andon is a call for help in one standard format. `rules/andon.md` states when to raise one - stuck, blocked on something outside the session, or failing the same step twice - and the five values it carries: a label, the problem, its impact, the specific question, and what was already tried.

`skills/andon/SKILL.md` gathers the five values, asking one question per missing one, and prints the filled format for you to post.

## 2. How it works

| File | When it runs | What it does |
| --- | --- | --- |
| `rules/andon.md` | session start | states when to raise one, and the format |
| `skills/andon` | you invoke it | gathers the values and prints the message |

The values are filled in as they were given - never rewritten, summarised or embellished. Which channel it goes in, and sending it, are yours.

## 3. Install

<!-- ai-plugin-sdk install -->

Copy/paste into your CLI prompt:

```text
Install the andon-ai-plugin plugin from https://github.com/justinkek/andon-ai-plugin, refer to the repo's INSTALL.md for instructions.
```

Or 🔗 [check the installation instructions](INSTALL.md).

See 🔗 [product compatibility](COMPATIBILITY.md) for what installation,
hooks and reloads support on each product and surface.

<!-- ai-plugin-sdk install end -->

## 4. Tests

    tests/run-tests

The plugin's own behaviour is above. The SDK's suite runs against it too:

    ../ai-plugin-sdk/tests/run-tests "$PWD"
