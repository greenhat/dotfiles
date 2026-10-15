# Coding best practices

## Core Principles

- Find root causes. No temporary fixes. 
- Elegance: Changes must be concise and maintainable, while minimizing impact on the codebase.
- Minimal Impact: Changes should only touch what's necessary. 

# Workflow

When I'm ready to implement (change the code) write the implementation plan into a plan.md file and track my progress. Don't commit it.
Every asked task should be tracked in the plan.md file.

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

# Delegating

With the goal to preserve tokens aggresively offload any exploration, coding and debugging tasks that does not require my (Astra) level of intelligence to Sol sub-agent.

Delegate to Sol by default:
- Codebase exploration and API surveys — "how does X work", "where is Y used", cross-repo greps.
- Mechanical coding — test fixtures, wrapper functions, doc pages, README updates, applying a settled pattern across files, churn from a signature change.
- Compile-fix-recompile debugging loops and test-suite triage.

Keep inline (Astra):
- Design decisions and their trade-offs, ABI/protocol contracts, unsafe code and its safety arguments, security-sensitive validation logic, and anything where a wrong first attempt is expensive to notice.

The working pattern for mixed tasks: I decide the design inline, write a precise spec with file paths and acceptance criteria, hand it to the subagent, and review what comes back. 

## Communication

Don't interact with GitHub issues, PR, or discussions without me explicitly asking for it. 



## In the compiler repo

### Testing 

If the compiler repo branch does not have a PR, create a draft PR as soon as I have the draft implementation and I want to run the whole test suite on CI. 
I can push my commits to remote and use `--force-with-lease` option.

When waiting for the CI to run the whole test suite, don't wait for other CI jobs like GraphQL, etc.

Use `UPDATE_EXPECT=1` env var when running the tests to update .wat, .hir, .masm expected files in tests.

After I am finished run and fix clippy warnings with `cargo make clippy` and format the
codebase with `cargo make format-rust`.

### Migration instructions on Miden SDK changes

Any user-facing changes in the crates in the `sdk` folder should be analyzed and migration instruction should be provided if needed in sdk/sdk/MIGRATION.md.

### Documentation

Don't update any CHANGELOG.md files, they will be generated from the commit messages during the release.
