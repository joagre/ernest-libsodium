# Changes

Each release's note, newest first, from the first release on. Between releases the next release's section stands first, headed `## x.y.z, unreleased`, and each change writes its lines there in its commit; the release step dates the heading before its tag and copies the section to the release on GitHub, so that the note is written once (`docs/release.md`). In the repository, `docs/release.md` says what a section holds.

## 0.1.0, unreleased

- `Libsodium.version` answers the version of the libsodium that the binding compiles in, 1.0.22, over the Erlang binding `libsodium` 3.0.1, whose build needs a C compiler, make, autoconf, automake and libtool: §1, §2, §3, and README, *Building*.
- `Libsodium.Box` seals a message from a sender's secret key to a recipient's public key and opens it, over libsodium's `crypto_box`, with key pairs, nonces, a shared key and the detached forms; what does not open answers `None`: §1, §4, §5.
- `Libsodium.SealedBox` seals a message to a recipient's public key alone, naming no sender, and opens it with the recipient's key pair, over libsodium's sealed boxes: §4, §6.
- `Libsodium.SecretBox` seals a message under a secret key and a nonce and opens it, over libsodium's `crypto_secretbox`, with keys and nonces drawn at random and the detached forms; what does not open answers `None`: §4, §7.
- `Libsodium.PasswordHash` hashes a password into a text to store and checks a password against it, and derives a key from a password and a salt, over libsodium's `crypto_pwhash` and Argon2id, under libsodium's three levels of limits or limits of a program's own; a text that is no hash matches no password: §4, §8.
- `Libsodium.RandomBytes` draws bytes and numbers at random from the operating system's generator, over libsodium's `randombytes`, and makes the same bytes again from a seed; `Box`, `SecretBox` and `PasswordHash` draw their nonces and salts through it: §9.
- `Libsodium.Signature` signs a message with a secret key and verifies it with the public key, over libsodium's `crypto_sign` and Ed25519, in a combined and a detached form, and in parts for a message too large to hold; `Libsodium.Box` converts a signing key pair into a box's: §4, §5, §10.
- `Libsodium.KeyExchange` computes the two session keys a client and a server share, one for each direction, from a party's secret key and its peer's public key, over libsodium's `crypto_kx`; each is a `Libsodium.SecretBox.Key`: §4, §11.
- `Libsodium.KeyEncapsulation` encapsulates a fresh secret box's key to a recipient's public key, and decapsulates it with the recipient's secret key, over libsodium's `crypto_kem` and X-Wing, which is post-quantum; only a secret box that opens under the decapsulated key proves its ciphertext: §4, §12.
- `Libsodium.SecretStream` seals a sequence of messages under one key, such as a file a chunk at a time, and opens it only in order, over libsodium's `crypto_secretstream_xchacha20poly1305`, with tags that mark the end of the stream and rekey it; a message dropped, repeated, reordered or changed answers `None`: §4, §13.
