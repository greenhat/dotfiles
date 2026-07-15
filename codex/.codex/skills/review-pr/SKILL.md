---
name: review-pr
description: Use when asked to review the current branch or a PR before submission. Compares the work against the parent branch or specified, ignores generated `.wat`, `.hir`, and `.lock` files, fans review out to focused subagents, and writes actionable numbered findings to `review.md`.
---

# Review PR

Use this skill for a pre-submit review of the current branch.

## Workflow

Analyze the code changes and the code surrounding it and answer the following questions:
- Look at the big picture (system design, architecture). Is there a better, more elegant way?
- Correctness: Are there potential bugs, logical errors, or edge cases missed? For a code change, also find and analyze the full code of the function/class.
- Suggestions: Do you have any suggestions on how to improve the code?
- Find any code or tests that do a similar thing or contradict each other. 
- Do a code review your style.

Run the following questions (all of them) in one separate subagent (figure out the fitting model size and effort):
- Style: Does the code changes adhere to the style this crate is written in? Error handling in particular.
- Readability: How easily comprehensible is the resulted code? Any need for splitting the functions to make them more comprehensible? 
- Maintainability: Do you see any ways to improve the maintainability of the new/changed code?
- Documentation: Modules, functions, types and structs should be documented. Need to add code comments to tricky, non-obvious parts of the code?
- Naming: Are new names descriptive and unambiguous? 
- Clean up: Any `dbg!` (including commented out) in the new code besides tests? Any commented out code that looks like it was forgotten and should be removed?
- Any `TODO:` left in the new code?
- Suggestions: Do you have any suggestions on how to improve the code?

Ask an expert (oracle).
Provide the nedeed context (diff, files, etc.) and ask the oracle:
- Look at the big picture (system design, architecture). Is there a better, more elegant way?
- Correctness: Are there potential bugs, logical errors, or edge cases missed? For a code change, also find and analyze the full code of the function/class.
- Suggestions: Do you have any suggestions on how to improve the code?
- Find any code or tests that do a similar thing or contradict each other. 

Analyze all the outputs, test the ideas if needed and provide your feedback. Assume the tests are green (you can still run them if you want). Combine everything into one `review.md` file sorted by severity (high/medium/low) and explained in details with the context. With issue discovered by oracle mark it with "Discovered by an expert (oracle)". For the high/medium severity issues include all the referenced code fragments with the file names and line numbers. Number each note and write them in a readable form to a file `review.md` (append if there is one).
Only include what you suggest to change/fix, skip the positive feedback where everything is fine. 
