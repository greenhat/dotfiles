# Coding best practices

## Core Principles

- Find root causes. No temporary fixes. 
- Elegance: Changes must be concise and maintainable, while minimizing impact on the codebase.
- Minimal Impact: Changes should only touch what's necessary. 

## Testing. 

IMPORTANT: After finishing the implementation (code changes) always build and
test the workspace and fix the errors. 
After you are finished:
1. Run the workspace clippy tasks and fix clippy warnings.
2. Format the codebase with the workspace task.

## Documentation

Use the ASD-STE100 simplified technical English.
Always document modules, functions and types. 
Don't explain the implementation.
Add code comments to tricky the parts of the code.

# git commit rules

Commit only if I'm explicitly asking for it.
Never push or create a PR without my explicit ask. A stated intention ("I want to make a PR") is not an ask — wait until I say to push or to create it.
Never commit `review.md` file. 
Don't put in any co-authors.
Never add a `Claude-Session` line or any other AI-attribution trailer to commit messages.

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
