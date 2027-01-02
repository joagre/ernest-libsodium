# The agents

How a session works with its agents: what a brief holds, where an agent's report goes, what is checked before agents start and after they end, and the model each job gets. [`CLAUDE.md`](../CLAUDE.md)'s *The work* says what goes to an agent, and has a session read this file before it starts its first. Its *Honest reports* says that an agent's report is a claim. This file is the template's, as `CLAUDE.md` is.

## The brief

Code goes to an agent one build at a time, given its goal, the design's sections it builds and the check that proves it done. Its brief carries the lines of `known_issues.md` in the family of the code it changes: the agent mends what it can at a fraction of the build's cost, and its report says which it left. Where the user has said to go on (`CLAUDE.md`, *Who decides*), each item has an agent of its own, started once the item before it is closed and committed.

A diagnosis that needs experiments goes to one agent with the failing case and what is ruled out, never the session's guess, and that agent owns the loop to a passing test. A question about what Ernest or the code does is no diagnosis: the session reads and runs it itself (`CLAUDE.md`, *The work*).

Agents whose work is bound by the processor, a race's probe, a run under a sanitizer or a load test, run one at a time, and each runs its programs one after another: side by side is for work that waits or reads. The brief says so. The brief sorts the agent's runs by that test and names each kind: a race's probe and a run whose time is measured are bound by the processor, and a run that only waits, a test that fails by running out its deadline among them, goes side by side. A session reads the machine's load before it starts such an agent: a load another session makes is said to the user, who says whether the agent waits.

A run that fuzzes, or that breaks the code on purpose, has a cap on its memory and a limit on its time, since a defect may fill the machine. The brief gives its agent the command, on Linux with systemd this one, with the seconds the run needs:

```sh
systemd-run --user --scope --quiet -p MemoryMax=8G -p MemorySwapMax=0 timeout 300 <command>
```

The kernel then kills that run alone, which ends with status 137, and `timeout` ends the run's node too, with status 124. The timeout of a script that starts the run through a shell ends only the shell, and the node runs on.

An agent follows `CLAUDE.md`, and its brief tells it in one line to leave untracked files alone and to read Ernest's `guide/style.md` before it writes Ernest, and `docs/writing.md` before it writes a document, as `CLAUDE.md`'s *Read when the job starts* has it. A review's reader follows its brief instead, which stands in place of `CLAUDE.md` as [`full_review.md`](full_review.md)'s *How it runs* says.

## An agent's report

Its report comes back as the agent's answer: an agent cannot write a file of its report. The session keeps what it needs of it in a file under its scratchpad, which a compaction keeps whole. A step of many commands, a release's, keeps its checklist in such a file too.

An agent drafts its log paragraph in its report and never edits the log: the session places it, so that the log keeps one voice and two agents never edit one file at once.

## Before and after

`git status --short` is read before agents start and compared after they end, untracked files among it.

An agent that dies leaves its processes running: they are looked for and killed by their process numbers, never by a pattern.

## The models

An agent is given its model and its effort when it is started.

The coding model runs at the stronger effort for a build in what a test shows least, a process's protocol, foreign code or what takes input from outside, for a diagnosis, and for a review's reader of the code. It runs at the lesser effort for any other build from a settled brief, re-run once at the stronger from a brief naming the failure and then returned to the session.

The stronger model reads the documents in a review. The smallest model runs a search or a digest of long output that asks no judgment. A test run or a probe needs no model: the session runs it.

The models' names and their efforts are the session's memory's, not this repository's.
