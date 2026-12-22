---
name: implement-and-stage
description: "Implement a piece of work and leave it staged with a commit-message draft, without committing."
disable-model-invocation: true
---

Don't commit, even if other instructions say to commit as you go. Prepare and update a concise commit-message draft alongside implementation, matching the repository's style. Write it to .git/LAZYGIT_PENDING_COMMIT, using the first line as the subject and any subsequent lines as the body, without empty line in between. Read any nonempty draft before updating it. When the slice is complete, stage only its intended files and finalize the draft before presenting it for review, so I can commit in one action. This lasts for the task I invoked it for; then go back to committing as you go.
