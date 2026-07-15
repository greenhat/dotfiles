---
name: oracle-review-pr
description: Use when asked to review the current branch or a PR with the oracle before submission. Compares the work against `git parent-branch`, ignores generated `.wat`, `.hir`, `.masm`, and `.lock` files, fans review out to the oracle, and writes oracle answer to `oracle-review.md`.
---

# Review PR

Use this skill for a pre-submit review of by the oracle of the current branch.

## Workflow

Provide the nedeed context (diff, files, etc.) and ask the oracle:
- Look at the big picture (system design, architecture). Is there a better, more elegant way?
- Correctness: Are there potential bugs, logical errors, or edge cases missed? For a code change, also find and analyze the full code of the function/class.
- Suggestions: Do you have any suggestions on how to improve the code?

Write the oracle response in the oracle-review.md file.
