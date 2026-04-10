# CLAUDE.md

Guidance for Claude Code (claude.ai/code) when working in this repository.

## Repository status

This repository is currently **empty** — no source files, no commits, no build
configuration. It is a fresh scaffold named `learningtocode` owned by
`ahujakaran`.

When you (Claude) are asked to add code here, treat every decision as
establishing a convention for the project. There is no existing style, stack,
or structure to conform to yet.

## What to do on first real task

When the user makes the first substantive request (e.g. "set up a Python
project", "add a hello-world in Rust", "start a small web app"):

1. **Confirm the stack** if the user hasn't specified one. Don't silently pick
   a language or framework — ask which they want to learn, since the repo name
   suggests this is a learning project.
2. **Initialize minimally.** Add only what the task requires. Avoid scaffolding
   tools (cookiecutter, create-react-app, etc.) unless the user asks — they
   generate a lot of files that obscure what's actually going on, which
   defeats the point of a learning repo.
3. **Update this file** with the real conventions (build commands, test
   commands, directory layout) once the project has shape. Replace this
   "Repository status" section with actual content.

## Development workflow

- **Branch:** all development on this session happens on
  `claude/add-claude-documentation-gVclU`. Do not push to `main` or any other
  branch without explicit permission.
- **Commits:** create descriptive commits. Only commit when the user asks.
- **Push:** use `git push -u origin <branch>`. Retry with exponential backoff
  only on network errors.
- **PRs:** do not open a pull request unless the user explicitly requests one.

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

## Sections to fill in as the project grows

Leave these headings in place and populate them when the information exists.

### Build & run

_Not yet applicable — no code in the repository._

### Tests & linting

_Not yet applicable._

### Directory layout

_Not yet applicable._

### Key modules / entry points

_Not yet applicable._
