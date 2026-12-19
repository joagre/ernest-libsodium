# Design

How the program is arranged, stated as rules: its processes and what each owns, its types, what each module owns, and the glossary of its names. This is the program's normative document; where the code and this differ, this is corrected first, then the log, then the code (CLAUDE.md, *Who decides*). Each section has a test whose comment names it, `// design §n: ...`, and every `design §n` in a module's comment names a section; `make test` holds both.

## 1. What the library does

Libsodium binds libsodium, the cryptography library, under the namespace `Libsodium`. It stands on the Erlang binding `libsodium`, a submodule at `erl/libsodium`, whose NIF compiles libsodium in. It binds each section of libsodium's documentation that the binding covers, and stops where the binding stops. It holds no C of its own.

## Glossary

The names that recur across modules, one for each concept, in every module. A name the report states takes the report's; the names of the glossary of Ernest's `guide/style.md` hold here too.
