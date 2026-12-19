# libsodium for Ernest

Status: begun in Ernest's repository on 2026-12-18 as a note, and moved here on 2026-12-19, when this repository was made from ernest-template v0.14.5. Decided with the user on 2026-12-19: the package binds the whole of libsodium. Why Ernest's `libs/crypto` stays on the host's `crypto`, and holds only what Ernest itself needs, is Ernest's, its log's *`Crypto` Stays on the Host* (2026-12-19). The type of a key and the NIF are open.

The host's facts below were read on 2026-12-18, on OTP 29 over OpenSSL 3.5.10, and the bindings' on 2026-12-19.

## The question

How does an Ernest program get its cryptography? Ernest's `Crypto` is four shims over the host's `crypto` (report Appendix G.9): `sha1`, `sha256`, `randomBytes` and `bitXor`. It holds what Ernest itself needs and grows no further. A program's cryptography comes as this package, a typed Ernest library over libsodium.

## Why the whole of libsodium

libsodium's worth is one API that is hard to misuse: few choices, constant-time code, and one form of keys across it. A program that sealed with the package and signed through the host would hold two APIs and two forms of keys. So the package binds every section of libsodium's documentation that the binding below covers, what the host also has among it.

What only libsodium has:

- **Its high-level constructions**: box and sealed box, secretbox with a nonce that may be drawn at random, secretstream, and kx. Over the host's primitives, Ernest would design each construction or rewrite libsodium's from its description, and either is a library's work.
- **Argon2id**, the password hash.
- **Ristretto255**, a group whose points can be added and multiplied by a scalar, to build ElGamal encryption and proofs over it. The host multiplies a point only inside a key agreement, and does not add points. ElGamal over a prime field is the host's, with `mod_pow` and `Int`, at keys of 3,072 bits where Ristretto255's are 32 bytes.

What the host has too, which the package binds as libsodium has it: Ed25519 signatures, X25519, ChaCha20-Poly1305 and AES-GCM, SHA-2, SHA-3, BLAKE2b, HMAC and ML-KEM. ECDSA, RSA, PBKDF2 and ML-DSA are the host's alone. A program that uses the package has two ways to a SHA-256 digest and to random bytes, Ernest's `Crypto` and the package's. They stay, since Ernest's `ern unpack` must run without libsodium, and the package's pages say so.

## The binding

The package stands on the Hex package `libsodium` ([its documentation](https://libsodium.hexdocs.pm/readme.html), [its repository](https://github.com/potatosalad/erlang-libsodium)):

- **A NIF with libsodium 1.0.22's source compiled in.** The machine needs no system libsodium. The build needs a C compiler, make, and OTP 27 or later.
- **Version 3.0.1, of 2026-10-26.** Its NIF runs under ASan and UBSan in its tests, and it has no open issue. It was quiet from 2.0.0, of 2022-08-31, until 3.0.0.
- **One maintainer**, Andrew Bennett, who also wrote the Hex package `jose`, the JOSE library of Erlang and Elixir.
- **MIT, and libsodium itself ISC.**
- **What it covers**: nearly every section of libsodium, a module each, from box, secretbox, sign, pwhash, kx, secretstream, generichash, the AEADs and the KDFs to the Ristretto255 and Ed25519 cores, the stream ciphers, the XOFs, ipcrypt, and ML-KEM-768 and X-Wing. A call over 64 KiB, and every password hash, runs on a dirty scheduler.

The other bindings, read the same day:

| Package | Why not |
|---|---|
| `enacl` | No commit since 2021, 17 open issues, a chosen part of libsodium's API, and the machine needs libsodium installed. |
| `kcl` | A part of NaCl written in Elixir, not libsodium. |
| `ae_enacl`, `ex_sodium`, `nacl` | A release of `enacl` of 2019, a small binding for Elixir begun in 2025, and a binding of 2015. |

The binding fits the template as ernest-epx's epx does. It stands at `erl/libsodium`, a read-only submodule, pinned, that `ERL_DEPS` names. Its Makefile is erlang.mk's, so the template's `make -C erl/libsodium` builds it. The package's `NAME` is `libsodium`, the name of the binding's application, since the host finds a package's `priv/` only for the application of the package's name. `ERL_PRIV` names `libsodium_nif.so`.

## The order

Decided with the user on 2026-12-19:

1. **The binding as the template has it.** The submodule builds through `make`, its NIF loads, and one call answers end to end, from a test and from an installed package.
2. **The two open points below**, the type of a key and the NIF, decided with the first function, since every section follows them.
3. **Each section in turn**, as `docs/plan.md` lists them from the binding's coverage, box and sealed box, secretbox and Argon2id's password hash first, since a program reaches for them first. Where the binding stops, the package stops, with no C of its own.

## Open

- **The types of keys.** The binding takes and answers bytes. A type each for a public key, a secret key and a nonce would make a swapped argument a compile error. Whether that is worth a type each is decided with the first function, for every section.
- **The NIF.** Ernest's guide §8.6 begins with a port program, since a crash in a NIF ends the node. The recommendation is to take the binding's NIF as ernest-epx takes epx's. A call of libsodium is short, a long one runs dirty, and a port program would be a second binding to write and keep.
