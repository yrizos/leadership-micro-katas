---
name: commit
description: Committing staged changes. Use only when the user asked for a commit this turn.
---

# Commit

Commit only when the user asked for a commit this turn. Earlier approval does not carry over.

## Sequence

Run immediately before the commit.

1. `git status --short`
2. `git diff --cached`
3. Read every staged file from disk, not from memory of the edit.
4. Confirm the staged diff holds only intended changes.
5. Write the message from the staged diff, following the section below.
6. Run `git commit` with the message.

- Commit everything staged as one commit. Never ask about splitting it.
- A failing hook: report its output and stop.
- Do not push.

## Message

Follow "Commit Messages" in `CONTRIBUTING.md`. The `gitlint` hook rejects a subject that breaks it. The message describes what is staged, not the agent's memory of the work.
