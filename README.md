<div align="center">

# ⚡ navtokens

### Squeeze your Claude tokens. Hard.

**Cut hundreds of tokens off every prompt, stretch your usage limits, and get the same answers — faster.**

[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
![Claude Skill](https://img.shields.io/badge/Claude-Skill-orange)
![Install](https://img.shields.io/badge/install-1%20command-blue)

</div>

---

## Why you want this

Claude is chatty by default: long preambles, recaps of what it just did, whole files pasted back, huge command dumps, re-reading things it already saw. **That's your usage limit burning on filler.**

`navtokens` is a tiny skill that tells Claude to stop wasting tokens, **saving hundreds of tokens per prompt** (and far more over a long session) while keeping answers correct.

| Without navtokens | With navtokens |
|---|---|
| "Great question! Let me take a look at that for you. First I'll..." | The answer. |
| Reads a 2,000-line file to find one function | Greps, reads 30 lines |
| Re-runs commands and re-reads files it already has | Reuses what's in context |
| Pastes back the code it just wrote | "Changed `auth.ts:42`." |
| One tool call per turn | Batched in parallel |
| Dumps 500 lines of command output | Trimmed to what matters |

**Less output. Less reading. Fewer turns. Longer sessions before you hit your limit.**

## Install (10 seconds)

**Claude Code** — one command:
```bash
git clone https://github.com/nandapranav/navtokens ~/.claude/skills/navtokens
```

**Single project only:**
```bash
git clone https://github.com/nandapranav/navtokens .claude/skills/navtokens
```

**Claude.ai / Claude desktop:** Code → Download ZIP → Settings → Capabilities → Skills → Upload skill.

Then just start chatting. Say `use navtokens`, or mention saving tokens and Claude loads it automatically.

Update anytime: `git pull` inside the skill folder.

## What it does

1. **Output diet** — answer first. No preamble, recap, filler, or echoing code back.
2. **Surgical reading** — grep, then read only the line range needed. Skips generated, vendored and lock files. Never re-reads.
3. **Lean tool use** — batches independent calls, caps command output, no repeated commands, subagents only when they pay off.
4. **Right-sized thinking** — effort matches difficulty; decides once; asks questions only when it must.
5. **Context hygiene** — one task per chat, `/clear` and `/compact` nudges, cheaper model for simple work, trims bloated MCP servers, plugins and CLAUDE.md.
6. **Token-smart prompting tips** — shows you how to write prompts that cost less.

## Tiny on purpose

The skill itself is only ~600 tokens. It pays for itself in the first reply.

## Safe by design

Correctness always wins over brevity. If a shortcut risks a wrong answer, Claude takes the extra step.

## Spread the word

If this saved you tokens, **⭐ star the repo** so other people running into usage limits can find it.

## Looking for...

How to save tokens on Claude · reduce Claude token usage · stop hitting Claude usage limits · Claude Code token saver · lower Claude API cost · Claude skill for fewer tokens · make Claude responses shorter · Claude context window tips

## License
MIT
