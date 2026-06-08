# CLAUDE.md

Guidance for Claude Code (claude.ai/code) when working in this repository.

## Repository purpose

This is **`ahujakaran`'s AI-native product builder learning repo** — a 30-day
curriculum to go from PM with 10+ years of product experience to a full-stack
AI-native builder who can take ideas from concept to shipped iOS and web apps.

The curriculum lives in Notion:
**Hub:** https://app.notion.com/p/3799860b76248162a3b2f2edd432836e

Each day builds on the previous. Code from workshops accumulates here.

## Stack (established Day 1)

- **Language:** Python (Day 1-5 scripts), TypeScript/React/Next.js (Day 6+ web), Swift/SwiftUI (Day 15+ iOS)
- **AI:** Claude Code (Sonnet 4.6 daily, Opus 4.8 for complex architecture)
- **Design:** Claude Artifacts + Figma MCP
- **Infra:** Supabase (DB + auth), Vercel (web deploy), TestFlight (iOS)

## Coding conventions

- Clear variable names. No comments that restate what code does — only WHY something non-obvious is done.
- Small functions. Keep files under 200 lines; split when they grow.
- Always run code before reporting success.
- Test at system boundaries (user input, external APIs) — don't over-validate internal logic.

## Development workflow

- **Branch:** `claude/happy-pascal-p1ghdz` (current session). Never push to `main` without explicit permission.
- **Commits:** descriptive messages. Only commit when asked.
- **Push:** `git push -u origin <branch>`. Retry with exponential backoff only on network errors.
- **PRs:** do not open a pull request unless explicitly requested.

## GitHub interactions

- Use the `mcp__github__*` MCP tools for any GitHub operation. `gh` CLI is not available.
- Scoped to `ahujakaran/learningtocode` only.

## Directory layout

```
learningtocode/
├── day01/          # Python basics, CLI task tracker
├── day02/          # CLAUDE.md patterns, memory experiments
├── day03/          # MCP server configs
├── day06/          # First Next.js web app
├── day15/          # First SwiftUI iOS app
└── ...
```

Each day's workshop output lives in `dayNN/`. Keep each folder self-contained.

## GitHub interactions

- Use the `mcp__github__*` MCP tools for any GitHub operation. `gh` CLI and
  direct API access are not available.
- The MCP tools are scoped to `ahujakaran/learningtocode` only.
- Be frugal with GitHub comments — post only when genuinely necessary.

## Conventions for AI assistants

- **Don't over-build.** This is a learning repo. Prefer small, readable
  examples over production-grade abstractions. Three lines of straightforward
  code beat a clever helper.
- **Don't add files that weren't asked for.** No speculative READMEs,
  `.gitignore` entries for stacks not in use, license files, CI configs, etc.
  Add them when the user asks or when a task genuinely requires them.
- **Don't add comments explaining trivial code.** Since the audience is a
  learner, comments should explain *why* something is done a particular way,
  not restate *what* the code does.
- **Read before you edit.** Even in a small repo, use `Read` before `Edit` to
  keep line numbers and context accurate.
- **Keep this file current.** When the project gains real structure (a build
  system, a test runner, a directory layout), update the relevant sections
  here so future sessions have accurate guidance.

## Build & run

- Python scripts: `python dayNN/script.py`
- Next.js web app (Day 6+): `cd day06 && npm run dev`
- iOS app (Day 15+): open `day15/` in Xcode, build to simulator

## Tests & linting

- Python: no test framework yet; Claude runs scripts directly to verify
- Web: Jest + React Testing Library (added Day 21)
- iOS: XCTest (added Day 21)

## Key reference

- Notion curriculum hub: https://app.notion.com/p/3799860b76248162a3b2f2edd432836e
- Claude Code docs: https://code.claude.com/docs/en/overview
- Model reference: Opus 4.8 for architecture, Sonnet 4.6 for daily work
