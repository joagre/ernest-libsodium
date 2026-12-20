# Findings

The release 0.1.0's cold reader, K, at commit `aa6192b` under Ernest 0.15.0, as [`release.md`](release.md)'s third step runs it. A line names each finding and its sort. A line stands until it is done, dropped or planned. The reader's whole list stands below the lines.

## Fixes

- **K11** on `src/libsodium/x25519.ern`, the one page left: the user has it open with an unsaved edit.

## Planned

- **K3**: `VERSION` is 0.1.0 in the release's commit, as [`release.md`](release.md)'s seventh step says.

## Dropped

- **K9**: the module pages are read on ernest-lang.org, and the README names them there at the release after that page answers.
- **K10, K16**: a size out of range answers by report §7.4's rule, and the order of arguments is libsodium's and the decided signatures', as the full review of 2026-12-20 sorted them.
- **K14**: each example's opening comment says it is run by hand from a checkout.

## The template's

Carried to ernest-template's tracker as its #56: the README's *Building* sentences K7, K8, K12, K13, K19, K20, K21 and K22, which are the template's text.

## The reader's list

```text
K1. examples/password.ern l.33-52, password_hash.md l.27-40 and l.76-94 (the same in scrypt.md l.60-62). The guarded login `!needsRehash(stored, limits) && matches(...)` refuses every stored text once a program raises its limits (needsRehash(interactive text, moderate) is true). The example never rehashes; with one Limits the guard makes the "Stored text" advice vacuous. The only way out is l.38-40, read twice: "A program that raises its limits accepts a text that any limits it has used answer `false` for…". Fix: the example, or its comment, keeps the limits it has used, matches where needsRehash answers false under any, rehashes under the newest after a match; rewrite l.38-40 plainly.
K2. README l.162: "A program that names the library in its package.conf takes it from the release's archive" shows no entry and says nowhere where the archives and their digests are published. Fix: show the entry (name, version, release URL, sha256) and where the digest is.
K3. VERSION at aa6192b is 0.0.0; make install and make release write 0.0.0 while every page says "Since libsodium 0.1.0". Fix: 0.1.0 in the release commit.
K4. "libsodium" names the C library, the binding and this package; "Since libsodium 0.1.0" above "libsodium's crypto_box" reads as the C library's 0.1.0. Fix: one sentence on the root page and the README that a Since line gives this package's version.
K5. aes256_gcm.md l.32, cha_cha20_poly1305_ietf.md l.25, cha_cha20_poly1305.md l.25, cha_cha20.md l.28, cha_cha20_ietf.md l.29, salsa20.md l.27, salsa2012.md l.27: advise drawing the first nonce at random and incrementing it, naming neither RandomBytes.draw nor Helpers.increment; examples use a fixed nonce. Fix: an example or See also that draws, increments and goes through nonceFromBytes.
K6. README l.72-154: the quoted example is 80 lines, over half harness; a first user wants sealAndOpen. Fix: quote sealAndOpen and point to the file.
K7. README make table l.46-55 lacks make lib, make examples, make format, make clean, which the text and the examples name. Fix: list them.
K8. README l.61 "which man -M reads" gives no directory. Fix: give the command, man -M lib/libsodium/docs/man Ernest.Libsodium.Box.
K9. README l.158: the module pages exist only after make doc, which builds the C first. Fix: link a rendered copy, or say where it is published.
K10. Out-of-range sizes: draw(-5) and TurboShake128.hash(m, -1) answer <<>>; GenericHash.hash(m, 8), Keccak1600.extract below 0, KeyDerivation.deriveKey answer None; drawInt(0) faults. Fix: one convention, or the root page stating the rule.
K11. Every module page (box.md l.14-15): "A program that calls the module runs with the binding's ebin on its load path, as the page of Libsodium says." reads as a step; for an installation or a package it is nothing. Fix: say an installation or a package gives it, and a run against a checkout adds --libs-dir <repo>/erl.
K12. README l.42 "and strip where ERL_PRIV names anything": ERL_PRIV is never met. Fix: "and strip, for the binding's NIF".
K13. README l.48 and l.168 "test/ ... where they exist": this checkout has none. Fix: drop it or say there is none.
K14. The examples' headers (secret_box.ern l.15-18) use build and erl/; the archive carries the examples where there is no erl/. Fix: say checkout only, or add the package's form.
K15. README, The documents: no pointer to SECURITY.md. Fix: one line naming it.
K16. Box.sharedKey(peer, secretKey) takes the public key first; X25519.multiply(secretKey, publicKey) and KeyExchange.clientSessionKeys(secretKey, server) the secret key first; the types catch a swap. Fix: align before 1.0, or leave.
K17. README l.5 "binds these pages of libsodium's documentation, a module each". Fix: "has a module for each of these pages of libsodium's documentation".
K18. README l.35, libsodium.md l.53-54 "HChaCha20, which the page of key derivation gives to extend a nonce". Fix: "which libsodium's key-derivation page describes for extending a nonce".
K19. README l.44 "make runs first as yourself, and sudo env PATH="$PATH" make install after it". Fix: an instruction.
K20. README l.48 "a dependent's build of the library". Fix: "a build of a program that depends on the library".
K21. README l.57 "which make lib builds there by its own make, its NIF among it".
K22. README l.162 "which a program names by its own digest". Fix: "which a program's package.conf names by that archive's digest".
K23. libsodium.md l.57-58 "libsodium's page on converting Ed25519 keys to X25519 keys is bound in Libsodium.Box, whose keys the conversion answers." Fix: name Box.publicKeyFromSignature and Box.secretKeyFromSignature; the README never mentions the conversion.
K24. box.md l.28-31 "It refuses too the bytes that encode a key a second time, so a public key has one encoding, and two PublicKeys are one key only where they are equal." Fix: "It refuses a non-canonical encoding, so equal keys have equal bytes."
K25. key_exchange.md l.32-35: two chained "so" clauses.
K26. password_hash.md l.120-121, key_derivation.md l.69-70 "Libsodium.SecretBox, which a derived key of 32 bytes keys through keyFromBytes". Fix: "whose keyFromBytes takes a derived key of 32 bytes".
K27. helpers.md l.282 "No bytes are zero." Fix: "An empty byte string is zero."
K28. hmac_sha512256.md l.12-13 "Under a key of 32 bytes, it computes the MAC this module does." Fix: name Libsodium.Authentication for "it".
K29. authentication.md l.34, one_time_authentication.md l.42, ip_crypt/*.md l.40-45 "made only by randomKey, and from outside bytes by keyFromBytes". Fix: drop "only".
K30. random_bytes.md l.81, l.133 "A count below 0 is 0." Fix: "is taken as 0, and answers no bytes".
K31. examples/password.ern l.43 prints "a stored text of 4294967295 passes is refused unmatched". Fix: "is refused without being matched".

Ran: make (46 s); ern 0.14.2 and 0.12.0 refused as the README says; a clone without --recursive stops with its remedy; the 7 examples by hand; make doc (53 pages and manual pages); make test (926 and 55 cases, 0 failed); a program of its own with --load-path and --libs-dir, without --libs-dir faulting as the root page says; make install into a copy of the prefix, a program with no manifest, man, :load in ern shell, make uninstall; make release, a project naming the archive unpacked, built and ran; the archive without its NIF failing as the root page says; GLIBC_2.33; make clean; page claims probed beyond the examples, all holding. Not run: the sudo lines, make format, an ern before 0.11.0, another machine, a machine without AES, a Debian whose Erlang is apt's, an Argon2i text, the dirty-scheduler claims, CHANGES.md, LICENSE, THIRD_PARTY_LICENSES, ACKNOWLEDGMENTS.md.
```
