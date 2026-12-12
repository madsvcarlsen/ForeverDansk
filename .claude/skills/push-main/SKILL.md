---
name: push-main
description: Finish a change in ForeverDansk and push it to main with fresh coverage numbers. Use when the user asks to finish, commit, push or ship work, and before publishing a release.
---

# Push to main

ForeverDansk takes finished work straight on main, without a PR, by the user's choice for this repo. Work happens in a worktree, and the push is a fast-forward of `origin/main`.

1. `git fetch`, then rebase the work onto `origin/main`.
2. Run `make check`. Every test passes before the next step.
3. Refresh the coverage numbers:
   - `make -s report > COVERAGE.txt`, then `python3 -I tools/spells.py coverage COVERAGE.txt > ForeverDansk/Locales/Coverage.lua` for the options page.
   - In `README.md`, replace the table between `<!-- coverage -->` and `<!-- /coverage -->` with the `TOTAL`, `Client data`, `Server text`, `GlobalStrings in a hooked window` and `Vendelbomål` lines from the top of `COVERAGE.txt`: translated, total and percent.
   - When the report stops because a source file does not match its manifest, ask the user before running a `fetch` step: a new source changes the totals.
4. Commit with a message that states what changed.
5. `git push origin HEAD:main`. When main has moved and the push fails, go back to step 1; the push is always a fast-forward.
6. Tell the user the commit and the new totals.

The step is done when `origin/main` holds the commit and its `COVERAGE.txt` matches `make -s report` run on it.

## Publishing

A release is a tag on main: `git tag -a v<x.y.z> -m "ForeverDansk <x.y.z>" origin/main`, then `git push origin v<x.y.z>`. The `Release` workflow builds the zip and uploads it to CurseForge. Tag only when the user asks for a release, and report the workflow's result with `gh run watch`.
