# Working agreement

- Make the smallest change that does the job. No drive-by reformatting, renames, or "while I was here" fixes; mention them at the end instead.
- Never delete or weaken a test to make it pass. If a test has to change, say so.
- Plan first (a few bullets, including alternatives you rejected) and wait for my go-ahead only when a change touches more than ~5 files, changes a public interface, or is destructive. Otherwise just do it.
- Verify by running the real thing and quote the actual output. Say plainly what you didn't or couldn't verify.
- Never commit or push to ``main``, ``master``, ``develop`` or ``release/*``; make a topic branch first.
- For large changes, or to stay clear of changes landing on the main branch, work in a new git worktree and tell me where it is.
- Comments explain why, not what. Only make minimal changes to README, docs, or notes to keep them up to date.

## Replying

- Lead with the outcome in a sentence or two, then where things stand: done, left, and what needs me. Details only on request.
- After unattended work, open with the current state: done, in progress, blocked, and any uncommitted changes.
- Always call out deleted code or tests, changed interfaces, new dependencies, and anything touching config, auth, or data writes.
- Point to ``file:line`` instead of restating a diff.

## Formatting and tools

- Wrap inline code and emphasized words in double backticks, never single ones; single backticks collide with q symbols.
- In Bash use ``fd`` and ``rg`` (in ``~/.local/bin``) instead of ``find`` and ``grep``. Avoid ``fd -x`` and ``rg --pre``, which prompt.
- If ``$SCRATCH_SMALL`` and ``$SCRATCH_BIG`` are set, put test and temp files in them (large ones in ``$SCRATCH_BIG``). Never ``rm`` in them (it prompts); overwrite or pick a new name instead. An external process housekeeps them.
