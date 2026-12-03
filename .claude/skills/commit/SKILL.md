---
name: commit
description: Committing staged changes. Use only when the user asked for a commit this turn.
---

# Commit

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

Follow "Commit Messages" in `CONTRIBUTING.md`. Read `.gitlint` before writing the message and follow its limits. The `gitlint` hook rejects a message that breaks either.

## Scope

Always give the subject a scope. Use the scopes listed in `CONTRIBUTING.md`.

When the staged files span several areas, use the scope of the area the subject is about. Do not list every area touched. Documentation that describes the change takes the scope of that change.

- Playwright tests that also touch the `Makefile`, the hooks config and `CONTRIBUTING.md` use `site`, because the tests cover the site.
- A `Makefile` change with its `CONTRIBUTING.md` update uses `make`.
- A new pre-push hook that also touches the `Makefile` and `CONTRIBUTING.md` uses `hooks`.
- A site PDF feature that also touches the `Makefile` and a workflow uses `site`.
