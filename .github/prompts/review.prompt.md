---
description: Review a pull request against the repository rules and Definition of Done.
---

1. Read `AGENTS.md`, the rule files in `docs/rules/` and the linked issue,
   then the diff.
2. Check, in order:
   - acceptance criteria of the issue are fully met (WD-9.2),
   - smallest possible diff, no drive-by changes (WD-4),
   - no secrets, no stray files (WD-7, WD-11),
   - tests exist, a regression test fails on the pre-change tree, and the
     reported test run matches the change (WD-5),
   - documentation is updated in the same commit (WD-6),
   - Conventional Commits, branch off current `main` (WD-8),
   - English only (WD-1) and no rule restated in a bridge file (WD-10.1).
3. Approve only when every item holds; otherwise request concrete changes
   referencing the rule ID that failed.
