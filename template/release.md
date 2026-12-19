# The template's tags

What a tag of `ernest-template` runs, in order. The page is the template's own, under `template/`, which a copy removes; a copy's release is `docs/release.md`'s, and `template/design.md` §9 says when the template is tagged. The prefix where Ernest is installed and the names of the sessions are the session's memory's, not this page's.

## A test build of Ernest

Ernest's session may send the archive of a candidate, `ern <version>+<commit>`, before a release. The session copies it out of Ernest's build directory first, since the next build overwrites it, checks its SHA-256 against the digest Ernest's session gives, installs it at a prefix the user names, checks `ern --version` against the commit, and runs `make test` on a fresh clone. What the candidate asks of the template is built against it and committed, and waits for the release unpushed, as `CLAUDE.md`'s *The work* says. A copy known to run on that prefix is told before it is replaced or removed.

## The tag

1. **Ernest.** The release `package.conf` names, installed from its release archive at a prefix the user names, its SHA-256 checked. A new minor release is a new floor (report §8.7), so `package.conf`'s `ernest` and the placeholder of `.github/ISSUE_TEMPLATE/defect.yml` rise with it, on the user's word.
2. **`make test`** on a fresh clone with that `ern`, and what it refuses fixed first.
3. **What Ernest's release changed.** Its notes are read against `language_feedback.md` under `docs/`, where it stands, as *The work* says. Its installed `guide/style.md` is compared with the one the code last followed, and what is new is applied, since only Ernest's own style test checks it.
4. **A copy's first `make test`.** A fresh clone taken through the README's *Beginning from the template*, its first and last steps, passes `make test`: once as an application, and once as a library, with the launcher, *Running* and the `make run` line removed and its two install lines worded as the first step says. The library, committed, then passes `make release`, `make install` and `make uninstall`. No file a copy takes whole then names a path the template has and a copy lacks.
5. **The tag**, signed, `git tag -s v<version>`: its minor Ernest's, its patch the template's own. Its message says what a copy changes in its own files, read from the log's entries since the last tag: a risen floor, a line of the README, a variable of the Makefile. A pushed tag never moves, and later work goes to the next tag.
6. **The push**, of `main` and the tag, on the user's word. GitHub then marks the tag verified.
7. **The issues** the tag answers, each given a comment that names its commit, then closed, citing the commit and the tag.
8. **Ernest's session**, told the tag and its commit, passes the news to the copies in the order the user gives. No list of files goes with it.
