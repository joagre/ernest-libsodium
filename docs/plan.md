# Plan

The roadmap: what will be built, in what order, and what is built already. Why anything is the way it is belongs to [`log.md`](log.md), and how the program is arranged to [`design.md`](design.md).

Read *Where we are* first, then the milestones to come, in order, where there are any; the table of milestones done closes the page. A gap stands in the milestone whose item closes it, and a decision the user must make stands as `CLAUDE.md`'s *The work* says.

## Where we are

The library binds every section of libsodium's documentation that the binding covers, but for what the design says it leaves unbound. Milestones 1 to 10 are built, and release 0.3.0, on Ernest 0.17.0 and ernest-template v0.17.3, was published on 2026-12-28. Milestone 11, the next release, 0.4.0, on Ernest 1.0.0, is open.

## Milestone 11: release 0.4.0

1. **Ernest 1.0.0 and ernest-template v1.0.2**, built on 2026-12-31: `package.conf` names Ernest 1.0.0, each module names the modules beside it as Ernest 1.0.0 reads a name, and `make test` passes on it. The sources hold none of the changes that Ernest 1.0.0 makes without a refusal.
2. **Ernest's answers**, built on 2026-12-31: the two lines of `language_feedback.md` were tried on Ernest 1.0.0 and are gone. `Scrypt` writes the prefix `$7$` as a string, and an address is still written by the binding.
3. **The style**, built on 2026-12-31: the sources, the examples and the README are written as the `guide/style.md` of Ernest 1.0.0 has it, but for the test vectors in hexadecimal, which stay split by whole octets.
4. **Release 0.4.0**, as [`release.md`](release.md) says: read, tagged and archived on 2026-12-31. It is pushed and published on the user's word.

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
| Milestone 10 | release 0.3.0 on Ernest 0.17.0: the floor, the full review of `88f175c`, and the release | 2026-12-28 | *Ernest 0.17.0 and template v0.17.0, v0.17.1 and v0.17.2*, *The full review of 88f175c*, *Release 0.3.0's reading*, *Release 0.3.0 published* |
