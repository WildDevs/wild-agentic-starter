---
description: Implement a feature from an issue following the repository rules.
---

1. Read the issue, `AGENTS.md` and the rule files in `docs/rules/`
   (at minimum 01, 04, 08, plus 05 for code).
2. Create a branch off current `main`: `feat/<issue>-<topic>` (WD-8.1).
3. Implement the smallest change that meets the acceptance criteria, with
   tests (WD-5) and documentation (WD-6) in the same change.
4. Run the smallest relevant suite and `./scripts/lint-template.sh`; put the
   exact command and result in the pull request (WD-5.3).
5. Open the pull request with the template filled in and the issue linked
   (WD-9.1).
