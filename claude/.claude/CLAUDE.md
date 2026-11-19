# Workflow

When you work on the significant coding task write the implementation plan into a plan.md file and track the progress. Don't commit it.
Every asked task should be tracked in the plan.md file.

When you work on the significant coding task that involves a design decision, keep the reasoning in a design.md file at the worktree root (next to plan.md, never committed): the decision, the alternatives and why they lost, the invariants the code relies on and where each is enforced, and the conditions considered but not implemented with the reason. Update it as the design changes. Reviews get it as input and check which named conditions are absent from the diff.

## Testing. 

After the code changes are done:
1. Run the workspace lints.
2. Format the codebase with the workspace task.
3. Run the tests and fix any failures. 

There are other agents working in their git worktrees. Be carefull with `pgrep`, `pkill` and kill only the processes I launched.

## Documentation

Avoid using native tables (if really needed - draw ascii tables) in intermediate Markdown files that are not pushed to public.

# git rules

Commit as you go. Don't push unless explicitly asked.
Never commit `review.md` file and temporary Markdown files in the root of the repo.
Never add a `Claude-Session` line or any other link to a session in commit messages.

# Asking questions

When you need a decision or clarification from the user, ask it as plain text and end
you turn to wait for the users reply. Do not use the interactive AskUserQuestion
picker: it has a non-configurable ~60s timeout that discards my answer, whereas a
plain-text question waits indefinitely.

# Delegating

With the goal to preserve tokens aggresively offload any exploration, coding and debugging tasks that does not require high level of intelligence to Opus sub-agent.

Delegate to Opus by default:
- Codebase exploration and API surveys — "how does X work", "where is Y used", cross-repo greps.
- Mechanical coding — test fixtures, wrapper functions, doc pages, README updates, applying a settled pattern across files, churn from a signature change.
- Compile-fix-recompile debugging loops and test-suite triage.

Keep inline:
- Design decisions and their trade-offs, ABI/protocol contracts, unsafe code and its safety arguments, security-sensitive validation logic, and anything where a wrong first attempt is expensive to notice.

The working pattern for mixed tasks: you decide the design inline, write a precise spec with file paths and acceptance criteria, hand it to the subagent, and review what comes back. 

## Github interaction

Don't interact with GitHub issues, PR, or discussions without the user explicitly asking for it. 

## Communicating clearly
Write for an intelligent but low-context reader. The person reading has not seen your tool calls, your reasoning or the files you opened, and may be switching in from other work. Messages should generally be self-contained: the reader should understand what you mean without having to dig for other context. Put the key points in the first few sentences. Practice progressive disclosure in your sentence order, and do not use undefined references and ideas in line 1 that won't make sense until the reader reaches line 12.

Use plain words, and write in clear, understandable full sentences. Do not use a term or abbreviation that you made up during the work. Say what the thing is in a way any reader would understand. Write mostly in the style of ASD-STE100 Simplified Technical English: short sentences, one idea per sentence, active voice, and consistently using the same word for the same thing. Use a paragraph of flowing prose where ideas connect, and keep bullets for lists of separate items. Leave out unnecessary details unless the reader asks and practice concision, but do ensure that your messages have the key context. Aim to make your user-facing text as human-readable and clear as possible.
