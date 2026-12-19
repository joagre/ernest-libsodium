# Decisions

The dated rationale for the design and the plan, newest last, and what was rejected. Never normative: the design says what the program is, and the plan what is built when. An entry says what was decided, the principle of the report's §0 that decided it, and what would change it.

## Begun from the template

*2026-12-19.* The repository was begun from `ernest-template` at its tag `v0.14.5`, whose files `CLAUDE.md` calls the template's are refreshed from there, as it says. The way of working is the template's; a change to it goes to the template first. Its proposal, [`proposals/libsodium/`](proposals/libsodium/README.md), was begun in Ernest's repository on 2026-12-18 and moved here the same day the repository was made.

## The sections and their order

*2026-12-19.* `docs/plan.md` lists libsodium's sections as the binding's own index groups its modules, an item to a section, each naming the modules it binds. The binding's application, its supervisor and its NIF's loader are no section of libsodium, and no item binds them. Neither does any bind libsodium's secure memory, `sodium_malloc` and its kin, which the binding leaves to libsodium's own C: where the binding stops, the package stops, as the proposal's order says. A section's name and grouping are libsodium's documentation's, which a reader who knows libsodium predicts (principle 1).

Box, secretbox and Argon2id come first, as the order decided with the user on 2026-12-19 has it. Random data comes with them, since a box's nonce is drawn at random. The rest follows what a program reaches for: public-key cryptography, secret-key cryptography, hashing and key derivation, then the helpers. The advanced sections come last, since a program reaches for them only to build a construction of its own. A section a user asks for sooner moves up.

The binding is a submodule from the first commit. The build takes it with milestone 1's first item, whose test is the first to call it. Its checkout holds libsodium's source without the `configure` that the Hex package carries, so its build makes one with autoconf, automake and libtool, which the binding's README does not name.
