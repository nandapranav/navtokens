# navtokens

A Claude skill that makes Claude use as few tokens as possible: terse answers, targeted file reads, batched and trimmed tool calls, and good context hygiene — without sacrificing correctness.

## Install

**Claude Code (all projects):**
```bash
git clone https://github.com/nandapranav/navtokens ~/.claude/skills/navtokens
```

**Claude Code (one project):**
```bash
git clone https://github.com/nandapranav/navtokens .claude/skills/navtokens
```

**Claude.ai / Claude desktop:** download the repo as a ZIP (Code → Download ZIP), then Settings → Capabilities → Skills → Upload skill.

## Use

Start a session and say `use navtokens`, or just mention saving tokens — Claude loads it automatically. Update anytime with `git pull` inside the skill folder.

## What it does

1. **Output:** answer first, no preamble/recap/filler, no echoing code back.
2. **Reading:** grep then read line ranges; skip generated/vendored files; never re-read.
3. **Tools:** batch calls, cap command output, no repeated commands, subagents only when worthwhile.
4. **Thinking:** match effort to difficulty, decide once, ask only when needed.
5. **Context:** one task per chat, `/clear` and `/compact` prompts, model right-sizing, trim MCP/plugins/CLAUDE.md.

The skill is intentionally tiny (~600 tokens) so it pays for itself immediately.

## License
MIT
