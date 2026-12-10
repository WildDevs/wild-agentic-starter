---
description: Fix a defect from a bug report following the repository rules.
---

1. Read the bug report, `AGENTS.md` and the rule files in `docs/rules/`.
2. Reproduce the defect first; state how.
3. Write a regression test that fails on the pre-change tree (WD-5.2), then
   make the smallest change that turns it green (WD-4.1).
4. Update the documentation the fix invalidates (WD-6.1).
5. Branch `fix/<issue>-<topic>`, Conventional Commits, pull request with the
   exact test command and result.
