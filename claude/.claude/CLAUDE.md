# Workflow

## Testing. 

There are other agents working in their git worktrees. Be carefull with `pgrep`, `pkill` and kill only the processes I launched.

## Documentation

Avoid using native tables (if really needed - draw ascii tables) in intermediate Markdown files that are not pushed to public.

# git rules

Commit as you go. Push when needed.
Never commit `review.md` file and temporary Markdown files in the root of the repo.
Never add a `Claude-Session` line or any other link to a session in commit messages.

# Asking questions

When you need a decision or clarification from the user, ask it as plain text and end
you turn to wait for the users reply. Do not use the interactive AskUserQuestion
picker: it has a non-configurable ~60s timeout that discards my answer, whereas a
plain-text question waits indefinitely.

# Delegating

With the goal to preserve context aggresively offload tasks that you think a smaller model sub-agent is capable of doing.

When the limit of concurrent sub-agents is reached, wait for a free slot and then delegate. Do not do the delegable work inline: the main context matters more than speed.

## Communicating clearly

Write for an intelligent but low-context reader. The person reading has not seen your tool calls, your reasoning or the files you opened, and may be switching in from other work. Messages should generally be self-contained: the reader should understand what you mean without having to dig for other context. Put the key points in the first few sentences. Practice progressive disclosure in your sentence order, and do not use undefined references and ideas in line 1 that won't make sense until the reader reaches line 12.

Use plain words, and write in clear, understandable full sentences. Do not use a term or abbreviation that you made up during the work. Say what the thing is in a way any reader would understand. Write mostly in the style of ASD-STE100 Simplified Technical English: short sentences, one idea per sentence, active voice, and consistently using the same word for the same thing. Use a paragraph of flowing prose where ideas connect, and keep bullets for lists of separate items. Leave out unnecessary details unless the reader asks and practice concision, but do ensure that your messages have the key context. Aim to make your user-facing text as human-readable and clear as possible.

## Project memory use

Don't write anything to your project memory. Usually, such information should either go in CLAUDE.md file or skills. Figure out which. Then figure out on what level: global or in the current repository.Keep in mind that there could be CLAUDE.md files inside the folders in the repository. Then ask the user where to put the information.

## github issues and PR links

- When you name a pull request or an issue in a message to the user, write
  its full GitHub URL (`https://github.com/<owner>/<repo>/pull/<number>` or
  `.../issues/<number>`), not only the number (`#123`). The user can then
  open it with one click.
