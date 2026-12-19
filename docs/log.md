# Decisions

The dated rationale for the design and the plan, newest last, and what was rejected. Never normative: the design says what the program is, and the plan what is built when. An entry says what was decided, the principle of the report's §0 that decided it, and what would change it.

## Begun from the template

*2026-12-19.* The repository was begun from `ernest-template` at its tag `v0.14.5`, whose files `CLAUDE.md` calls the template's are refreshed from there, as it says. The way of working is the template's; a change to it goes to the template first. Its proposal, [`proposals/libsodium/`](proposals/libsodium/README.md), was begun in Ernest's repository on 2026-12-18 and moved here the same day the repository was made.

## The sections and their order

*2026-12-19.* `docs/plan.md` lists libsodium's sections as the binding's own index groups its modules, an item to a section, each naming the modules it binds. The binding's application, its supervisor and its NIF's loader are no section of libsodium, and no item binds them. Neither does any bind libsodium's secure memory, `sodium_malloc` and its kin, which the binding leaves to libsodium's own C: where the binding stops, the package stops, as the proposal's order says. A section's name and grouping are libsodium's documentation's, which a reader who knows libsodium predicts (principle 1).

Box, secretbox and Argon2id come first, as the order decided with the user on 2026-12-19 has it. Random data comes with them, since a box's nonce is drawn at random. The rest follows what a program reaches for: public-key cryptography, secret-key cryptography, hashing and key derivation, then the helpers. The advanced sections come last, since a program reaches for them only to build a construction of its own. A section a user asks for sooner moves up.

The binding is a submodule from the first commit. The build takes it with milestone 1's first item, whose test is the first to call it. Its checkout holds libsodium's source without the `configure` that the Hex package carries, so its build makes one with autoconf, automake and libtool, which the binding's README does not name.

## The binding built, and its version answered

*2026-12-19.* `make` builds the binding: `ERL_DEPS` names `libsodium`, and `ERL_PRIV` names its NIF alone, `libsodium_nif.so`, so that the `.keep` of its `priv/` does not travel. `Libsodium.version` binds `libsodium_version:version_string/0`, the binding's public module, and not `libsodium_nif:version_version_string/0`, the internal name behind it, which the binding does not document (principle 1: a reader who knows the binding predicts its documented API). The choice fixes the cause design §2 states where the NIF did not load. `libsodium_version` loads, and its call into `libsodium_nif` finds no module, so the call faults with `raised error:undef`. A direct call of `libsodium_nif` would fault with its `on_load function failed` instead. Both causes were checked once, against a copy of the binding's `ebin` with no `priv` beside it. The host's report of why the NIF did not load comes before the fault on standard error under `ern run`. Under `ern test` the fault goes to standard output, so §2 states the report and not its order.

A library's `make install` writes into the installation of the `ern` that runs, and the shared prefix under `~/opt` is not this check's to change. So the install was checked against a copy of the Ernest installation. From a directory with no `package.conf`, `ern build` and `ern run` with no option printed `1.0.22`, and after `make uninstall` the run was refused. A program outside the repository, built with `--load-path` on the checkout's `build` and run with `--libs-dir` on its `erl`, printed it too, as the README's *Using it* has it. A fresh clone of the binding built in 40 seconds, printing the warnings from libsodium's `configure` and libtool that the README calls expected.

## The binding's NIF

*2026-12-19.* Decided with the user: the library takes the binding's NIF, and libsodium runs inside the node. A crash in a NIF ends the node that loaded it, where a crash in a port program ends that program alone. libsodium is mature, constant-time C. The binding runs its NIF under AddressSanitizer and UndefinedBehaviorSanitizer in its own tests, and refuses an argument of the wrong type or length before it reaches C. A long call runs on a dirty scheduler. A port program would be a second binding to write and keep, in C of the package's own, which the scope rules out. It would also carry every key and plaintext through a pipe, a round trip at each call (principle 5).

The hole is answered by a narrower promise and not by a mechanism: design §2 and the module's page state that a defect in the C code of libsodium or of the binding ends the node (principle 3, failure visible). A crash of the NIF met in use would reopen the decision. So would a function whose input from outside the binding passes to C unchecked.

## The type of a key

*2026-12-19.* Decided with the user: each section's keys and nonces are abstract types of the section's module, a type to a role, `Libsodium.Box.PublicKey`, `SecretKey` and `Nonce` for box. Only the section makes one: a key pair, a key pair from a seed, a nonce drawn at random, and `fromBytes`, which checks the length and answers `Option`. `toBytes` gives the bytes to store or send. A public key's type derives equality, and a secret key's and a nonce's do not, so that `==` outside the module never compares a secret in time that depends on it. Each function is the guide's shim pattern: a private `foreign fn` over bytes, and an exported function over the types.

Bytes, as the binding has them, was rejected. Box's public and secret keys are both 32 bytes, so a swapped pair passes the binding's length check and seals under the wrong keys in silence, and a box key would pass to signing. A foreign type over the binding's binaries was rejected too: it keeps `==` on a secret key, and making one from bytes takes an Erlang function as an identity cast. A reader who knows types as OCaml has them expects a key to be abstract, as OCaml's binding of libsodium has it (principle 1), and a key's role stands in its type and not in an argument's position (principle 3). The cost, a few small types to a section and each function written twice, is principle 5's, weighed and taken. The rule enters the design with box, whose test is the first to hold it. A section whose keys the binding answers in a shape no abstract type over bytes holds would reopen it.
