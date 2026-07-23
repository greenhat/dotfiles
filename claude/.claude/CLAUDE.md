# Coding best practices

## Core Principles

- Find root causes. No temporary fixes. 
- Elegance: Changes must be concise and maintainable, while minimizing impact on the codebase.
- Minimal Impact: Changes should only touch what's necessary. 

## Testing. 

IMPORTANT: After finishing the implementation (code changes) always build and
test the workspace with `cargo make test-all` and fix the errors. 

When running `cargo test` or `nextest` set `CARGO_TARGET_DIR` env var to the workspace's `target` folder.

Use `UPDATE_EXPECT=1` env var when running the tests to update .wat, .hir, .masm expected files in tests.

After you are finished run and fix clippy warnings with `cargo make clippy` and format the
codebase with `cargo make format-rust`.

## Documentation

Always document modules, functions and types. 
Don't explain the implementation.
Add code comments to tricky the parts of the code.

# git commit rules

Commit only if I'm explicitly asking for it.
Never commit `review.md` file. 
Don't put in any co-authors.

# Miden SDK changelog

Any user-facing changes in the crates in the `sdk` folder should be mentioned in the sdk/sdk/CHANGELOG.md. Migration instruction should be provided if needed in sdk/sdk/MIGRATION.md and mentioned (linking MIGRATION.md) in the changelog item.

# Asking questions

When you need a decision or clarification from me, ask it as plain text and end
your turn to wait for my reply. Do not use the interactive AskUserQuestion
picker: it has a non-configurable ~60s timeout that discards my answer, whereas a
plain-text question waits indefinitely.

# Delegating

With the goal to preserve tokens offload tasks to: 
- codex for coding and debugging tasks
- if the codex is not a good fit, use Opus sub-agent (with `max` reasoning effort) whenever the task is suitable for Opus.

Don't interact with GitHub issues, PR, or discussions without me explicitly asking for it. 
