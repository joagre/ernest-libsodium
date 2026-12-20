# Plan

The roadmap: what will be built, in what order, and what is built already. Why anything is the way it is belongs to [`log.md`](log.md), and how the program is arranged to [`design.md`](design.md).

Read *Where we are* first, then the milestones to come, in order, where there are any; the table of milestones done closes the page. A gap stands in the milestone whose item closes it, and a decision the user must make stands as `CLAUDE.md`'s *The work* says.

## Where we are

Begun from `ernest-template` on 2026-12-19 as the library `libsodium`. `make` builds the binding at `erl/libsodium`, pinned at its tag 3.0.1, and `Libsodium.version()` answers libsodium's version through it. The library runs libsodium in the node, through the binding's NIF.

Milestone 2 is built: box, sealed box, secret box, password hashing and random data, as `Libsodium.Box`, `Libsodium.SealedBox`, `Libsodium.SecretBox`, `Libsodium.PasswordHash` and `Libsodium.RandomBytes`. Milestone 3 is built: signatures, key exchange and key encapsulation, as `Libsodium.Signature`, `Libsodium.KeyExchange` and `Libsodium.KeyEncapsulation`. Milestone 4 is built: encrypted streams, AEAD, authentication and IP address encryption. Milestone 5 is built: generic hashing, key derivation, short-input hashing and extendable output. Milestone 6 is built: the helpers and padding. Milestone 7 is built: X25519, Ed25519, Ristretto255, scrypt, SHA-2 and SHA-3, one-time authentication, ML-KEM768, the stream ciphers, HChaCha20 and Keccak-f[1600]. Every section of libsodium's documentation that the binding covers is bound. The first release, 0.1.0, stands on Ernest 0.15.0, as milestone 8 says, and waits for that release.

## Milestone 8: the first release

1. **Ernest 0.15.0**: once Ernest publishes 0.15.0, `package.conf` names it, the library rises to it, and `make test` passes on it. Each line of [`language_feedback.md`](language_feedback.md) whose issue the release answers goes, the log citing its number: joagre/ernest#96, whose answer lets a test hold that a secret key derives no equality, joagre/ernest#97, whose answer settles the line on the archive's NIF in [`known_issues.md`](known_issues.md), and the review's #100, #101, #103 and #104, which 0.15.0 answers too. #98, #99, #102 and #105 are declined, each with its reason on its issue, and their lines go once the issues close, the log citing each verdict.
2. **Examples**: `examples/` holds `secret_box.ern`, `box.ern`, `signature.ern` and `password.ern`, and `sealed_box.ern`, `secret_stream.ern` and `generic_hash.ern`, all built on 2026-12-20, each a whole program of one use that `make test` builds and runs, as design §1 says. The README quotes `secret_box.ern` and names the rest.
3. **Release 0.1.0**, as [`release.md`](release.md) says, made in a fresh clone, since the checkout's libsodium was built before ernest-template v0.14.8 mapped its paths. The README's *Using it* then shows the `package.conf` entry that names the archive.

## Milestones

| | What | Done | Where its reasons are |
|---|---|---|---|
| Milestone 1 | the binding built and its version answered; the NIF and the type of a key decided | 2026-12-19 | *Begun from the template*, *The sections and their order*, *The binding built, and its version answered*, *The binding's NIF*, *The type of a key* |
| Milestone 2 | what a program reaches for first: box, sealed box, secret box, password hashing and random data | 2026-12-19 | *Box and sealed box decided* and *built*, *Secretbox decided* and *built*, *Password hashing decided* and *built*, *Random data decided* and *built* |
| Milestone 3 | public-key cryptography: signatures, key exchange and key encapsulation | 2026-12-19 | *Signatures, key exchange and key encapsulation decided*, *Signatures built*, *Key exchange built*, *Key encapsulation built* |
| Milestone 4 | secret-key cryptography: encrypted streams, AEAD, authentication and IP address encryption | 2026-12-20 | *Milestone 4 decided*, *Encrypted streams built*, *AEAD built*, *Authentication built*, *IP address encryption built* |
| Milestone 5 | hashing and key derivation: generic hashing, key derivation and HKDF, short-input hashing and extendable output | 2026-12-20 | *Milestone 5 decided*, *Generic hashing built*, *Key derivation built*, *Short-input hashing built*, *Extendable output built* |
| Milestone 6 | the helpers: comparison, encodings, little-endian numbers and padding | 2026-12-20 | *Milestones 6 and 7 decided*, *Helpers built* |
| Milestone 7 | the advanced sections: X25519, Ed25519, Ristretto255, scrypt, SHA-2 and SHA-3, one-time authentication, ML-KEM768, the stream ciphers, HChaCha20 and Keccak-f[1600] | 2026-12-20 | *Milestones 6 and 7 decided*, *Curves built*, *Scrypt built*, *SHA-2 and SHA-3 built*, *One-time authentication built*, *ML-KEM768 built*, *Stream ciphers built*, *HChaCha20 and Keccak-f[1600] built* |
