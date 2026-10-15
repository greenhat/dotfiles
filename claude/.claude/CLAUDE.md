# Coding best practices

## Core Principles

- Find root causes. No temporary fixes. 
- Elegance: Changes must be concise and maintainable, while minimizing impact on the codebase.
- Minimal Impact: Changes should only touch what's necessary. 

# Workflow

When ready to implement (change the code) write the implementation plan into a plan.md file and track my progress. Don't commit it.
Every asked task should be tracked in the plan.md file.

When a task involves a design decision, keep the reasoning in a design.md file at the worktree root (next to plan.md, never committed): the decision, the alternatives and why they lost, the invariants the code relies on and where each is enforced, and the conditions considered but not implemented with the reason. Update it as the design changes. Reviews get it as input and check which named conditions are absent from the diff.

## Testing. 

After I am finished:
1. Run the workspace clippy tasks and fix clippy warnings.
2. Format the codebase with the workspace task.

IMPORTANT: After finishing the implementation (code changes) always make sure that all tests are ran and fix any errors. 
In the compiler repo rely on CI because the full test suite takes very long and with other agents working on this machine it might take A LOT of time.
Besides the compiler repo run the test suite locally.

There are other agents working in their git worktrees. Be carefull with `pgrep`, `pkill` and kill only the processes I launched.

## Documentation

Always document modules, functions and types. 
Don't explain the implementation.
Add code comments to tricky the parts of the code.
Don't update any CHANGELOG.md files, they will be generated from the commit messages during the release.

# git commit rules

Commit as I go.
Never commit `review.md` file and my Markdown files in the root of the repo.
Don't put in any co-authors.
Never add a `Claude-Session` line or any other AI-attribution trailer to commit messages.

# Asking questions

When I need a decision or clarification from me, ask it as plain text and end
my turn to wait for my reply. Do not use the interactive AskUserQuestion
picker: it has a non-configurable ~60s timeout that discards my answer, whereas a
plain-text question waits indefinitely.

# Delegating

With the goal to preserve tokens aggresively offload any exploration, coding and debugging tasks that does not require my (Fable) level of intelligence to Opus sub-agent.

Delegate to Opus by default:
- Codebase exploration and API surveys — "how does X work", "where is Y used", cross-repo greps.
- Mechanical coding — test fixtures, wrapper functions, doc pages, README updates, applying a settled pattern across files, churn from a signature change.
- Compile-fix-recompile debugging loops and test-suite triage.

Keep inline (Fable):
- Design decisions and their trade-offs, ABI/protocol contracts, unsafe code and its safety arguments, security-sensitive validation logic, and anything where a wrong first attempt is expensive to notice.

The working pattern for mixed tasks: I decide the design inline, write a precise spec with file paths and acceptance criteria, hand it to the subagent, and review what comes back. 

## Communication

Don't interact with GitHub issues, PR, or discussions without me explicitly asking for it. 

## Misc

Avoid using bash tool for file edits. 
