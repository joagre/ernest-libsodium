# The full review

The template's four readers, and any a copy adds below them, each over the whole of its area. It is the template's, as `CLAUDE.md` is, but for the readers a copy adds. Between them they read the documents, the log and the proposals aside, and all the code. It is expensive and runs seldom. What every release runs is [`release.md`](release.md)'s.

## When it runs

Only when the user says so. No milestone, plan item or release starts one of itself.

It does not run while `findings.md` stands, a release's findings or a review's.

## How it runs

- `make test` passes from a fresh clone before a reader starts: `git clone`, with `--recursive` where there is a submodule under `erl/`, each archive `ern unpack` names put under `lib/`, then `make test`, in a directory of its own.
- Each reader is an agent of its own, on the model [`agents.md`](agents.md) gives its kind of reader: C and S read the code, K and D the documents. It is given its brief and the files it reads, and nothing that argues for them, such as the log or another reader's list.
- A reader is handed `CLAUDE.md` as every agent is. Its brief stands in place of it and says so in one line, and the one rule of it a reader keeps is to leave untracked files alone. The cold reader has read nothing but what its brief names: neither the log, the plan, a proposal, the code nor another reader's list.
- Before the briefs are written, the session searches the log since the last full review for what an entry left to it, and gives each to a reader as a place to read, without the log's argument.
- An area too large for one reader is read in parts that the session cuts, each by a reader of its own with the same brief.
- A reader edits nothing in the repository. It builds and tries the program in a clone of the commit, in a scratch directory of its own, with an `ern` of the release `package.conf` names.
- The readers read one commit, which the findings name, and run side by side.
- Each reader hands in a numbered list, most serious first. A finding gives its place, a file and line or a section; a short quote; what is wrong; a program or a command that shows it, where there is one; and a one-line fix. Defects stand apart from matters of clarity.
- What a reader finds of Ernest's, and not of the program's, stands apart from both: a page of the installation that is opaque or silent, a message it did not understand, a refusal, a defect of the toolchain, and each place the language made the code harder than it should be: a workaround, a second way, something invisible, a function the library lacks, and a form the code repeats at site after site, with its count.
- A reader hands its list back as its answer, and the session keeps it in a file under its scratchpad, as [`agents.md`](agents.md) says of an agent.

## The readers

A reader's letter names its findings: C12 is the code reader's twelfth.

- **K, the cold reader.** Reads `README.md`, and of what it links only what a user of the program reads: the module pages `make doc` writes under `build/`, `examples/` and the README under `deploy/`, where they exist. It reads no working document.

  "You know Ernest from its guide, and not this program. Build the program and use it as the README says: run it, or, where it is a library, call it from a program of your own. Report every step that failed or that you had to guess, every message you did not understand, everything you wanted and could not find, and every claim of the page that the program did not keep. Mark every sentence you had to read twice."
- **C, the code reader.** Reads `src/`, `test/`, `examples/`, `tools/` and the files of `deploy/` whole, where they exist, with the Makefile, the launcher, `package.conf`, `.gitignore` and `.github/`, against `docs/design.md`, the report's §0, Appendix E.0's shape rules and the installed `guide/style.md`.

  "Report defects, every section of the design the code does not keep, code that no section states, comments that no longer hold, code that could be shorter and clearer, every name that does not say what its value or its work is, every `foreign fn` whose work Ernest could do, and every test that would pass with what it tests broken."
- **D, the documents reader.** Reads every tracked document but the log and the proposals, Markdown or plain text: `LICENSE` among them, and any notice a copy keeps of the code it stands on.

  "Read each document against the design and the code it describes. Report every statement that is false or stale, every fact restated outside its owner or owned by no document (`CLAUDE.md`'s *Where a fact lives*), and every list that lives in two places."
- **S, the security reader**, where the program takes input from a party other than whoever runs it: a socket, a request, a file another wrote. Reads the code that input reaches, with the design's sections for it.

  "Report each place where untrusted input reaches something it should not, with an input that shows it." Real exposures stand apart from hardening.

A copy of the template adds below these the readers its program alone needs, and changes nothing above them.

## The findings

- The lists become `findings.md` beside this file, a line per finding, each naming its reader's letter and number. Each reader's whole list is kept below the lines, since a line is too short to fix from. What someone could use against a release enters neither until its fix is made, as below.
- What a reader found of Ernest's, a security hole aside, becomes lines of `language_feedback.md`, carried to Ernest as `CLAUDE.md`'s *The work* says.
- A finding against a file `CLAUDE.md`'s *What is the user's* calls the template's goes to the template, as that section says of a rule, and a security hole by the template's private route, as its `SECURITY.md` says.
- Every other line is sorted before anything is built. A defect is fixed or planned in a milestone; clarity is fixed where it is cheap, and otherwise dropped. A line stands in `findings.md` until it is done, dropped, planned or a line of `known_issues.md`, and the commit messages say which.
- A reader's line or a build's finding that someone could use against a release stands outside the repository, in the session's notes, until its fix is made. Its text enters `findings.md`, while that file stands, and otherwise the log, in the commit of its fix. That commit is pushed only with the release that carries the fix, and until then the line is said in no issue, page or message. A machine the user runs the program on is mended before the push, since the push says what was open. A fault of Ernest's or of the host's that it shows is the user's to report, by the private route of each, Ernest's as its `SECURITY.md` says, and is written nowhere public before.
- A fix that adds a function or a test is an agent's, and any other the session's, as `CLAUDE.md`'s *The work* has it. The lines whose fix is an agent's are grouped by the area of the code they change, and each group is one agent's build, from a brief that names its lines and what is decided for each. An agent runs the program or the command a finding gives before it makes the fix. It hands back a line whose program does not show the defect, and one that needs a decision its brief does not hold.
- A decision among the lines is argued as `CLAUDE.md`'s *Who decides* says. A name a reader lists is decided after the word is searched across the design, the code and the pages, never from its module alone.
- The log gains an entry for the review: its date and commit, and how many findings took each decision.
