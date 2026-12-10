---
description: Prepare and cut a release following the repository rules.
---

1. Read `AGENTS.md` and check that `main` is green.
2. Move the entries under `## [Unreleased]` in `CHANGELOG.md` to a new version
   section with the release date; keep Keep-a-Changelog order.
3. Summarize the changes since the last tag from Conventional Commit subjects.
4. Create the annotated tag (e.g. `v0.1.0`), push the tag, and publish the
   release notes from the changelog section.
5. Verify the release is listed and the tag points at the merged commit.
