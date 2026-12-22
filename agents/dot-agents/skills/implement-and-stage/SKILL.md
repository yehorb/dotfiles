---
name: implement-and-stage
description: >-
  Use when the user asks to implement and stage changes, including after
  approving a plan or review suggestions. Leave the changes staged with a
  Lazygit commit-message draft, without committing.
---

Don't commit during this task, even if the usual workflow calls for committing as you go.

1. Maintain a concise commit-message draft in the repository's style at `git rev-parse --git-path LAZYGIT_PENDING_COMMIT`. Read any existing draft first. Put the subject on the first line and the body immediately below, without a blank separator.
2. Stage only the intended changes, preserving unrelated work. Finalize the draft against the staged diff before presenting it for review.
