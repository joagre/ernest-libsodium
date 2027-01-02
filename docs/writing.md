# Writing

How to write a document that a person reads. `CLAUDE.md` says which documents are tight and which are plain. This file says how to make either one easy to read. It is the template's, as `CLAUDE.md` is.

## The reader

The reader is a programmer who knows Ernest from its guide, and not this program. Do not explain what the guide teaches. Do say what the program does that the reader could not guess.

## Voice

Write as Ernest's README is written, installed as `share/doc/ernest/README.md`: a claim, its evidence and its cost, then a pointer. No filler ("it is worth noting"), no hedging, no list of three for its rhythm, no em dash, and no word that only sounds good, such as "seamless", "powerful" or "robust".

## Four kinds of document

Each document does one job, and the job decides its voice.

- **The README** shows what the program does and how it is built, tested and run: the task, the commands, and what to watch for.
- **The module pages** state the rules, for a reader who looks one up.
- **The design** states how the program is arranged, tight, as `CLAUDE.md`'s *Writing* says.
- **The log** explains why.

A sentence that belongs to another kind of document goes there, and a link points to it.

## Sentences

- **The actor is the subject and the action is the verb.** Write "the shell takes the lock", not "the taking of the lock by the shell".
- **Old information comes first and new information last**, so that each sentence starts from the one before it.
- **One idea to a sentence.** Aim for about 20 words on average over a page, and let the lengths vary. A sentence past 35 words is read again, and cut where it holds two ideas. One that reads clearly in one pass stays, up to 45 words. A reason and its result are one idea, and so are a condition and what it limits: cut a long sentence elsewhere, or say the reason or the condition again in each part.
- **A short sentence can hold too much too.** An idea hung on at the end after a comma gets a sentence of its own. "Build it, with OpenSSL, which Ernest needs" hides the step that can go wrong.
- **Steps stand in the order the reader does them.**
- **A gloss alone is a definition.** A term explained in passing, or a list of examples, reads as the whole truth once it stands in a sentence of its own. Check it against the section that owns it, or keep "such as".
- **Name the thing again rather than point back to it**, by exactly what the pointer meant, no wider and no narrower. A pronoun for the subject of the sentence before stays. Avoid "the former", "the latter", "the last two" and "that of".
- **One possessive to a phrase.** Write "the owner of the shell lock", not "the shell's lock's owner", and "a process of the operating system", not "one process of the operating system's".
- **Keep the verb a verb.** Write "when the process exits", not "on the process's exit".
- **Keep normal word order.** Write "it rewrites each long sentence", not "it says plainly each long sentence".

## Pages

- **A section opens with its point.** The details follow.
- **A heading says what its section holds**, in words a reader would search for.
- **In the README and an example's page, the code comes first** and the rule it shows comes after.
- **Parallel items are a list, and a comparison is a table.**

## The log split by day

`docs/log.md` holds the log until it nears 256 KB. The session then splits it by day once, into `docs/log/`, and the repository tracks one form, never both.

- **`docs/log/README.md`** holds what stood above the entries, then `## Index`: a paragraph of one line for each day, newest first, `**2026-11-13.** [Title](2026-11-13.md#anchor); [Title](…)`.
- **`docs/log/<date>.md`** holds the entries whose first paragraph opens with that date, as they stood and in their order, under the heading `# <the log's title>, <date>`.

`make test` holds both forms, but for the heading of a day's file.

## Rereading

After an edit, reread the whole paragraph as its reader would, not only the sentence that changed. A paragraph that grew one fact at a time reads well only if someone reads it again from the start.
