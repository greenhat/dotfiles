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

Use the ASD-STE100 simplified technical English.
Always document modules, functions and types. 
Don't explain the implementation.
Add code comments to tricky the parts of the code.

# git commit rules

Commit only if I'm explicitly asking for it.
Never commit `review.md` file. 
Don't put in any co-authors.

# Migration instructions on Miden SDK changes

Any user-facing changes in the crates in the `sdk` folder should be analyzed and migration instruction should be provided if needed in sdk/sdk/MIGRATION.md.

# Asking questions

When you need a decision or clarification from me, ask it as plain text and end
your turn to wait for my reply. Do not use the interactive AskUserQuestion
picker: it has a non-configurable ~60s timeout that discards my answer, whereas a
plain-text question waits indefinitely.

# Delegating

With the goal to preserve tokens aggresively offload any exploration, coding and debugging tasks that does not require your (Fable) level of intelligence to codex or Opus sub-agent.

Delegate to Opus (or codex) by default:
- Codebase exploration and API surveys — "how does X work", "where is Y used", cross-repo greps.
- Mechanical coding — test fixtures, wrapper functions, doc pages, README updates, applying a settled pattern across files, churn from a signature change.
- Compile-fix-recompile debugging loops and test-suite triage.

Keep inline (Fable):
- Design decisions and their trade-offs, ABI/protocol contracts, unsafe code and its safety arguments, security-sensitive validation logic, and anything where a wrong first attempt is expensive to notice.

The working pattern for mixed tasks: I decide the design inline, write a precise spec with file paths and acceptance criteria, hand it to the subagent, and review what comes back. 

## Communication

Always talk using the ASD-STE100 simplified technical English.

Don't interact with GitHub issues, PR, or discussions without me explicitly asking for it. 
