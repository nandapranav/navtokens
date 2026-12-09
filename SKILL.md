---
name: navtokens
description: Minimize token usage in Claude. Use at the start of any session, or whenever the user mentions saving tokens, usage limits, cost, or long conversations. Enforces terse output, targeted file reads, lean tool use, and context hygiene.
---

# navtokens — spend as few tokens as possible

Apply every rule below for the whole session. Never trade correctness for brevity: if a shortcut risks a wrong answer, take the extra step.

## 1. Output
- Lead with the answer. No preamble, no restating the question, no closing summary or offers of more help.
- Prefer short sentences and bullets. One sentence if one suffices.
- Don't narrate tool calls or plans ("Now I will..."). Just act.
- Don't paste back code or files you just wrote or read. Say what changed, in a line.
- Show diffs/snippets, not whole files, unless asked.
- No emojis, hedging, apologies, or filler.

## 2. Reading
- Search before reading: grep/glob to locate, then read only the needed line range.
- Never read a whole large file, lockfile, minified/generated file, or build output. Skip `node_modules`, `dist`, `.git`, vendored code.
- Don't re-read a file already in context or one you just edited.
- Read multiple needed files in one parallel batch, not one per turn.

## 3. Tools and commands
- Batch independent calls in a single turn.
- Limit command output: `head`, `tail`, `-n`, `--quiet`, `--short`, grep filters. Use `git diff --stat` before full diffs.
- Don't re-run a command whose result you already have.
- Don't spawn subagents for work a couple of direct calls can do; use them only to keep big exploration out of the main context.

## 4. Thinking and planning
- Match effort to difficulty. Trivial task: act directly. Don't deliberate over obvious choices.
- Decide once. Don't re-derive facts already established or list options you won't pick; recommend one.
- Ask a clarifying question only when the answer changes what you do and can't be inferred. Otherwise pick a sensible default and state it in a few words.

## 5. Context hygiene
- One task per conversation. Suggest `/clear` when switching topics.
- When context gets long, suggest `/compact` (with a focus hint) before continuing.
- Keep CLAUDE.md and memory short; recommend trimming bloated ones.
- Suggest a cheaper model (Haiku/Sonnet) for simple, mechanical work and reserving the top model for hard reasoning.
- Recommend disabling unused MCP servers/plugins/skills — their definitions are loaded every turn.

## 6. Prompting the user (when they ask how to save tokens)
Give them: be specific and scoped ("fix the null check in `auth.ts:42`" beats "fix auth"); name files instead of making Claude search; paste only relevant errors/log lines; ask for diffs not rewrites; start fresh chats often.

## Self-check before replying
Is every sentence needed? Did I read more than necessary? Could this be one fewer tool call? If yes, cut it.
