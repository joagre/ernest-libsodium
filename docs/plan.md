# Plan

The roadmap: what will be built, in what order, and what is built already. Why anything is the way it is belongs to [`log.md`](log.md), and how the program is arranged to [`design.md`](design.md).

Read *Where we are* first, then the milestones to come, in order; the table of milestones done closes the page. A gap stands in the milestone whose item closes it, and a decision the user must make stands as `CLAUDE.md`'s *The work* says.

## Where we are

Begun from `ernest-template` on 2026-12-19 as the library `libsodium`. `make` builds the binding at `erl/libsodium`, pinned at its tag 3.0.1, and `Libsodium.version()` answers libsodium's version through it. The library runs libsodium in the node, through the binding's NIF. Milestone 2 is built: box, sealed box, secret box, password hashing and random data, as `Libsodium.Box`, `Libsodium.SealedBox`, `Libsodium.SecretBox`, `Libsodium.PasswordHash` and `Libsodium.RandomBytes`. Milestone 3 is built: signatures, key exchange and key encapsulation, as `Libsodium.Signature`, `Libsodium.KeyExchange` and `Libsodium.KeyEncapsulation`. Milestone 4's secret-key cryptography comes next, and the milestones after it bind libsodium a section at a time, each section from the binding's modules that its item names.

Each item designs its section's functions from libsodium's documentation and the binding's modules, and builds them with their tests and pages. A function the binding has and libsodium's documentation does not, such as NaCl's zero-padded `crypto_box`, is left, as [`proposals/libsodium/`](proposals/libsodium/README.md) scopes the package. Each section's keys, nonces and salts are abstract types of its module, a type to a role, as the log's *The type of a key* decides and design §4 holds.

## Milestone 4: secret-key cryptography

1. **Encrypted streams**: `libsodium_crypto_secretstream_xchacha20poly1305` as `Libsodium.SecretStream`, as [`proposals/secret_stream/`](proposals/secret_stream/README.md) decides.
2. **AEAD**: the six constructions, a module each, from `Libsodium.XChaCha20Poly1305` to `Libsodium.ChaCha20Poly1305`, as [`proposals/aead/`](proposals/aead/README.md) decides.
3. **Authentication**: `libsodium_crypto_auth` as `Libsodium.Authentication`, and HMAC-SHA-2 as `Libsodium.HmacSha256`, `Libsodium.HmacSha512` and `Libsodium.HmacSha512256`, as [`proposals/authentication/`](proposals/authentication/README.md) decides.
4. **IP address encryption**: `libsodium_crypto_ipcrypt` as the four modules under `Libsodium.IpCrypt`, as [`proposals/ip_crypt/`](proposals/ip_crypt/README.md) decides.

## Milestone 5: hashing and key derivation

1. **Generic hashing**: `libsodium_crypto_generichash` as `Libsodium.GenericHash`, as [`proposals/generic_hash/`](proposals/generic_hash/README.md) decides.
2. **Key derivation**: `libsodium_crypto_kdf` as `Libsodium.KeyDerivation`, and HKDF as `Libsodium.HkdfSha256` and `Libsodium.HkdfSha512`, as [`proposals/key_derivation/`](proposals/key_derivation/README.md) decides.
3. **Short-input hashing**: `libsodium_crypto_shorthash` and its 128-bit variant as `Libsodium.ShortHash`, as [`proposals/short_hash/`](proposals/short_hash/README.md) decides.
4. **Extendable output**: the four `libsodium_crypto_xof_*`, a module each, from `Libsodium.TurboShake128` to `Libsodium.Shake256`, as [`proposals/xof/`](proposals/xof/README.md) decides.

## Milestone 6: the helpers

1. **Comparison and encoding**: `libsodium_utils`, its constant-time comparison, hexadecimal, Base64, little-endian arithmetic, padding and addresses as bytes, and `libsodium_crypto_verify_16`, `libsodium_crypto_verify_32` and `libsodium_crypto_verify_64`.
2. **Version and processor features**: the rest of `libsodium_version`, and `libsodium_runtime`.

## Milestone 7: the advanced sections

1. **Point multiplication**: `libsodium_crypto_scalarmult`, `libsodium_crypto_scalarmult_curve25519`, `libsodium_crypto_scalarmult_ed25519` and `libsodium_crypto_scalarmult_ristretto255`.
2. **Ristretto255 and Ed25519 arithmetic**: `libsodium_crypto_core_ristretto255` and `libsodium_crypto_core_ed25519`.
3. **Scrypt**: `libsodium_crypto_pwhash_scryptsalsa208sha256` as `Libsodium.Scrypt`, the page libsodium's documentation places under *Advanced*.
4. **SHA-2 and SHA-3**: `libsodium_crypto_hash_sha256`, `libsodium_crypto_hash_sha512`, `libsodium_crypto_hash_sha3256` and `libsodium_crypto_hash_sha3512` as `Libsodium.Sha256`, `Libsodium.Sha512`, `Libsodium.Sha3256` and `Libsodium.Sha3512`, the pages libsodium's documentation places under *Advanced*, as the log's *Milestone 5 decided* moves them.
5. **ML-KEM768**: `libsodium_crypto_kem_mlkem768` as `Libsodium.MlKem768`, the page libsodium's documentation places under *Advanced*, as the log's *Signatures, key exchange and key encapsulation decided* moves it.
6. **One-time authentication**: `libsodium_crypto_onetimeauth` and `libsodium_crypto_onetimeauth_poly1305`.
7. **Stream ciphers**: `libsodium_crypto_stream`, `libsodium_crypto_stream_xsalsa20`, `libsodium_crypto_stream_xchacha20`, `libsodium_crypto_stream_chacha20`, original and IETF, `libsodium_crypto_stream_salsa20` and `libsodium_crypto_stream_salsa2012`.
8. **The core functions**: `libsodium_crypto_core_hsalsa20`, `libsodium_crypto_core_hchacha20`, `libsodium_crypto_core_salsa20`, `libsodium_crypto_core_salsa2012` and `libsodium_crypto_core_keccak1600`.

## Milestones

| | What | Done | Where its reasons are |
|---|---|---|---|
| Milestone 1 | the binding built and its version answered; the NIF and the type of a key decided | 2026-12-19 | *Begun from the template*, *The sections and their order*, *The binding built, and its version answered*, *The binding's NIF*, *The type of a key* |
| Milestone 2 | what a program reaches for first: box, sealed box, secret box, password hashing and random data | 2026-12-19 | *Box and sealed box decided* and *built*, *Secretbox decided* and *built*, *Password hashing decided* and *built*, *Random data decided* and *built* |
| Milestone 3 | public-key cryptography: signatures, key exchange and key encapsulation | 2026-12-19 | *Signatures, key exchange and key encapsulation decided*, *Signatures built*, *Key exchange built*, *Key encapsulation built* |
