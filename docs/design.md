# Design

How the program is arranged, stated as rules: its processes and what each owns, its types, what each module owns, and the glossary of its names. This is the program's normative document; where the code and this differ, this is corrected first, then the log, then the code (CLAUDE.md, *Who decides*). Each section has a test whose comment names it, `// design §n: ...`, and every `design §n` in a module's comment names a section; `make test` holds both.

## 1. What the library does

Libsodium binds libsodium, the cryptography library, under the namespace `Libsodium`. It stands on the Erlang binding `libsodium`, a submodule at `erl/libsodium`, whose NIF compiles libsodium in. It binds each section of libsodium's documentation that the binding covers, and stops where the binding stops. It holds no C of its own.

## 2. The binding and its NIF

A program that calls the library runs with the binding's `ebin` on its load path, and the binding loads its NIF from the `priv` beside that `ebin`. A program that names the package in its `package.conf`, and one run against the installation's package, have both from the package (report §11.9). A run in this repository takes them from `erl/`, by `--libs-dir erl`. A call run without the binding's `ebin` faults with the cause `foreign function m:f/n: no module m on the load path`, `m` the binding's module that the function calls. A call whose NIF did not load faults with the cause `foreign function m:f/n raised error:undef`, and the host reports on standard error why the NIF did not load. A defect in the C code of libsodium or of the binding ends the node that loaded the NIF.

## 3. The version

`Libsodium.version()` answers the version of the libsodium that the binding compiles in, as libsodium's `sodium_version_string` writes it.

## Glossary

The names that recur across modules, one for each concept, in every module. A name the report states takes the report's; the names of the glossary of Ernest's `guide/style.md` hold here too.
