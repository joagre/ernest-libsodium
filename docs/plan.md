# Plan

The roadmap: what will be built, in what order, and what is built already. Why anything is the way it is belongs to [`log.md`](log.md), and how the program is arranged to [`design.md`](design.md).

Read *Where we are* first, then the milestones to come, in order; the table of milestones done closes the page. A gap stands in the milestone whose item closes it, and a decision the user must make stands as `CLAUDE.md`'s *The work* says.

## Where we are

Begun from `ernest-template` on 2026-12-19 as the library `libsodium`. `make` builds the binding at `erl/libsodium`, pinned at its tag 3.0.1, and `Libsodium.version()` answers libsodium's version through it. The library runs libsodium in the node, through the binding's NIF. Milestone 2 is built: box, sealed box, secret box, password hashing and random data, as `Libsodium.Box`, `Libsodium.SealedBox`, `Libsodium.SecretBox`, `Libsodium.PasswordHash` and `Libsodium.RandomBytes`. Milestone 3 is built: signatures, key exchange and key encapsulation, as `Libsodium.Signature`, `Libsodium.KeyExchange` and `Libsodium.KeyEncapsulation`. Milestone 4 is built: encrypted streams, AEAD, authentication and IP address encryption. Milestone 5's generic hashing is built, and its key derivation comes next, and the milestones after it bind libsodium a section at a time, each section from the binding's modules that its item names.

Each item designs its section's functions from libsodium's documentation and the binding's modules, and builds them with their tests and pages. A function the binding has and libsodium's documentation does not, such as NaCl's zero-padded `crypto_box`, is left, as [`proposals/libsodium/`](proposals/libsodium/README.md) scopes the package. Each section's keys, nonces and salts are abstract types of its module, a type to a role, as the log's *The type of a key* decides and design §4 holds.

## Milestone 5: hashing and key derivation

1. **Key derivation**: `libsodium_crypto_kdf` as `Libsodium.KeyDerivation`, and HKDF as `Libsodium.HkdfSha256` and `Libsodium.HkdfSha512`, as [`proposals/key_derivation/`](proposals/key_derivation/README.md) decides.
2. **Short-input hashing**: `libsodium_crypto_shorthash` and its 128-bit variant as `Libsodium.ShortHash`, as [`proposals/short_hash/`](proposals/short_hash/README.md) decides.
3. **Extendable output**: the four `libsodium_crypto_xof_*`, a module each, from `Libsodium.TurboShake128` to `Libsodium.Shake256`, as [`proposals/xof/`](proposals/xof/README.md) decides.

## Milestone 6: the helpers

1. **Helpers and padding**: `libsodium_utils` as `Libsodium.Helpers` and `Libsodium.Padding`, as [`proposals/helpers/`](proposals/helpers/README.md) decides.

## Milestone 7: the advanced sections

1. **X25519**: `libsodium_crypto_scalarmult` as `Libsodium.X25519`, over `Box`'s keys, as [`proposals/curves/`](proposals/curves/README.md) decides.
2. **Ed25519**: `libsodium_crypto_core_ed25519` and `libsodium_crypto_scalarmult_ed25519` as `Libsodium.Ed25519`, as [`proposals/curves/`](proposals/curves/README.md) decides.
3. **Ristretto255**: `libsodium_crypto_core_ristretto255` and `libsodium_crypto_scalarmult_ristretto255` as `Libsodium.Ristretto255`, as [`proposals/curves/`](proposals/curves/README.md) decides.
4. **Scrypt**: `libsodium_crypto_pwhash_scryptsalsa208sha256` as `Libsodium.Scrypt`, as [`proposals/scrypt/`](proposals/scrypt/README.md) decides.
5. **SHA-2 and SHA-3**: the four `libsodium_crypto_hash_sha*` as `Libsodium.Sha256`, `Libsodium.Sha512`, `Libsodium.Sha3256` and `Libsodium.Sha3512`, as [`proposals/sha/`](proposals/sha/README.md) decides.
6. **ML-KEM768**: `libsodium_crypto_kem_mlkem768` as `Libsodium.MlKem768`, as [`proposals/ml_kem768/`](proposals/ml_kem768/README.md) decides.
7. **One-time authentication**: `libsodium_crypto_onetimeauth` as `Libsodium.OneTimeAuthentication`, as [`proposals/one_time_authentication/`](proposals/one_time_authentication/README.md) decides.
8. **Stream ciphers**: `libsodium_crypto_stream`, `libsodium_crypto_stream_xchacha20`, `libsodium_crypto_stream_chacha20`, `libsodium_crypto_stream_salsa20` and `libsodium_crypto_stream_salsa2012` as `Libsodium.XSalsa20`, `Libsodium.XChaCha20`, `Libsodium.ChaCha20`, `Libsodium.ChaCha20Ietf`, `Libsodium.Salsa20` and `Libsodium.Salsa2012`, as [`proposals/stream_ciphers/`](proposals/stream_ciphers/README.md) decides.
9. **HChaCha20 and Keccak-f[1600]**: `libsodium_crypto_core_hchacha20` and `libsodium_crypto_core_keccak1600` as `Libsodium.HChaCha20` and `Libsodium.Keccak1600`, as [`proposals/core/`](proposals/core/README.md) decides.

## Milestones

| | What | Done | Where its reasons are |
|---|---|---|---|
| Milestone 1 | the binding built and its version answered; the NIF and the type of a key decided | 2026-12-19 | *Begun from the template*, *The sections and their order*, *The binding built, and its version answered*, *The binding's NIF*, *The type of a key* |
| Milestone 2 | what a program reaches for first: box, sealed box, secret box, password hashing and random data | 2026-12-19 | *Box and sealed box decided* and *built*, *Secretbox decided* and *built*, *Password hashing decided* and *built*, *Random data decided* and *built* |
| Milestone 3 | public-key cryptography: signatures, key exchange and key encapsulation | 2026-12-19 | *Signatures, key exchange and key encapsulation decided*, *Signatures built*, *Key exchange built*, *Key encapsulation built* |
| Milestone 4 | secret-key cryptography: encrypted streams, AEAD, authentication and IP address encryption | 2026-12-20 | *Milestone 4 decided*, *Encrypted streams built*, *AEAD built*, *Authentication built*, *IP address encryption built* |
