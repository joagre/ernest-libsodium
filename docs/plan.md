# Plan

The roadmap: what will be built, in what order, and what is built already. Why anything is the way it is belongs to [`log.md`](log.md), and how the program is arranged to [`design.md`](design.md).

Read *Where we are* first, then the milestones to come, in order, where there are any; the table of milestones done closes the page. A gap stands in the milestone whose item closes it, and a decision the user must make stands as `CLAUDE.md`'s *The work* says.

## Where we are

Begun from `ernest-template` on 2026-12-19 as the library `libsodium`. `make` builds the binding at `erl/libsodium`, pinned at its tag 3.0.1, and `Libsodium.version()` answers libsodium's version through it. The library runs libsodium in the node, through the binding's NIF.

Milestone 2 is built: box, sealed box, secret box, password hashing and random data, as `Libsodium.Box`, `Libsodium.SealedBox`, `Libsodium.SecretBox`, `Libsodium.PasswordHash` and `Libsodium.RandomBytes`. Milestone 3 is built: signatures, key exchange and key encapsulation, as `Libsodium.Signature`, `Libsodium.KeyExchange` and `Libsodium.KeyEncapsulation`. Milestone 4 is built: encrypted streams, AEAD, authentication and IP address encryption. Milestone 5 is built: generic hashing, key derivation, short-input hashing and extendable output. Milestone 6 is built: the helpers and padding. Milestone 7 is built: X25519, Ed25519, Ristretto255, scrypt, SHA-2 and SHA-3, one-time authentication, ML-KEM768, the stream ciphers, HChaCha20 and Keccak-f[1600]. Every section of libsodium's documentation that the binding covers is bound. Milestone 8 is built: the first release, 0.1.0, on Ernest 0.15.0, published on 2026-12-20 with its archive and its checksum.

Milestone 9 is built: the library rose to Ernest 0.16.0, over ernest-template v0.16.2, its examples name a module through a `use`, and release 0.2.0 was published on 2026-12-23 with its archive and its checksum.

The library is now written for Ernest 0.17.0, over ernest-template v0.17.2, its code unchanged since 0.2.0. The risen floor makes the next release a minor one, 0.3.0, and no milestone is open. Its release commit takes the template's README paragraph on a `VERSION` that ends in `-dev`, and the commit after its tag sets the first such `VERSION`, as [`release.md`](release.md) says.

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
| Milestone 8 | the first release: Ernest 0.15.0, the examples, and release 0.1.0 | 2026-12-20 | *Examples decided*, *Examples built*, *Three more examples decided*, *Ernest 0.15.0*, *Release 0.1.0's reading*, *Release 0.1.0 published* |
| Milestone 9 | release 0.2.0 on Ernest 0.16.0: the floor, `use` in the examples, and the release | 2026-12-23 | *Ernest 0.16.0 and template v0.16.2*, *`use` in the examples*, *Release 0.2.0's reading*, *Release 0.2.0 published* |
