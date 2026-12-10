---
name: test-ingame
description: Copy the addon from the current checkout into the Forever game folder so the user can test it in game. Use when the user asks to test, try or install the addon in game, and after changing files under ForeverDansk/ when the user is testing in game.
---

# Test in game

1. Run `make -C <checkout> install`, where `<checkout>` is the worktree you changed, not the shared main checkout. It runs `make check` first and stops if a test fails.
2. If it fails, report the error and fix it before trying again. Do not copy files by hand.
3. Tell the user, in one short message:
   - which branch was installed,
   - to type `/reload` in game (or start the game if it is closed),
   - what to look at: the windows the current change translates, and one combat check (enter combat, use the action bars, open the changed window) with no "blocked action" message or Lua error.
4. Ask for a screenshot of anything that looks wrong. Screenshots are in `~/Pictures/Screenshots`; read the newest one when the user says they took one.
