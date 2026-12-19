# Plan

The roadmap: what will be built, in what order, and what is built already. Why anything is the way it is belongs to [`log.md`](log.md), and how the program is arranged to [`design.md`](design.md).

Read *Where we are* first, then the milestones to come, in order; the table of milestones done closes the page. A gap stands in the milestone whose item closes it, and a decision the user must make stands as `CLAUDE.md`'s *The work* says.

## Where we are

Begun from `ernest-template` on 2026-12-19 as the library `libsodium`. The binding stands at `erl/libsodium`, pinned at its tag 3.0.1, and the build does not build it yet. Nothing is built. Milestone 1 builds the binding and answers one call through it. The milestones after it bind libsodium a section at a time, each section from the binding's modules that its item names.

Each item designs its section's functions from libsodium's documentation and the binding's modules, and builds them with their tests and pages. A function the binding has and libsodium's documentation does not, such as NaCl's zero-padded `crypto_box`, is left, as [`proposals/libsodium/`](proposals/libsodium/README.md) scopes the package.

## Milestone 1: the binding and the first call

1. **The binding built, and one call answered.** `ERL_DEPS` names `libsodium` and `ERL_PRIV` its NIF, `libsodium_nif.so`, so that `make` builds the binding and the archive carries the NIF. The binding's checkout holds libsodium's source without its `configure`, which the binding's build makes with autoconf, automake and libtool, so the README names them beside a C compiler and make. libsodium's version, from `libsodium_version:version_string/0`, is answered end to end: from a test, and from a program built against the package that `make install` installed. `THIRD_PARTY_LICENSES` carries the binding's license, MIT, and libsodium's, ISC.
2. **Decision: the NIF.** Ernest's guide §8.6 begins with a port program, since a crash in a NIF ends the node. Recommended: the binding's NIF, as ernest-epx takes epx's. A call of libsodium is short, a long one runs on a dirty scheduler, and a port program would be a second binding to write and keep.
3. **Decision: the type of a key**, made with box's first function, since every section follows it. The binding takes and answers bytes; a type each for a public key, a secret key and a nonce would make a swapped argument a compile error.

## Milestone 2: what a program reaches for first

1. **Box and sealed box**: `libsodium_crypto_box`, and the two primitives beside it, `libsodium_crypto_box_curve25519xsalsa20poly1305` and `libsodium_crypto_box_curve25519xchacha20poly1305`, a nonce drawn at random among them.
2. **Secretbox**: `libsodium_crypto_secretbox`, `libsodium_crypto_secretbox_xsalsa20poly1305` and `libsodium_crypto_secretbox_xchacha20poly1305`.
3. **Password hashing**, Argon2id first: `libsodium_crypto_pwhash`, `libsodium_crypto_pwhash_argon2id`, `libsodium_crypto_pwhash_argon2i` and `libsodium_crypto_pwhash_scryptsalsa208sha256`.
4. **Random data**: `libsodium_randombytes`.

## Milestone 3: public-key cryptography

1. **Signatures**: `libsodium_crypto_sign`, `libsodium_crypto_sign_ed25519`, with its conversion of Ed25519 keys to X25519, and `libsodium_crypto_sign_ed25519ph`.
2. **Key exchange**: `libsodium_crypto_kx`.
3. **Key encapsulation**: `libsodium_crypto_kem`, `libsodium_crypto_kem_xwing` and `libsodium_crypto_kem_mlkem768`.

## Milestone 4: secret-key cryptography

1. **Encrypted streams**: `libsodium_crypto_secretstream_xchacha20poly1305`.
2. **AEAD**: `libsodium_crypto_aead_xchacha20poly1305`, `libsodium_crypto_aead_chacha20poly1305`, original and IETF, `libsodium_crypto_aead_aes256gcm`, `libsodium_crypto_aead_aegis128l` and `libsodium_crypto_aead_aegis256`.
3. **Authentication**: `libsodium_crypto_auth`, `libsodium_crypto_auth_hmacsha256`, `libsodium_crypto_auth_hmacsha512` and `libsodium_crypto_auth_hmacsha512256`.
4. **IP address encryption**: `libsodium_crypto_ipcrypt`.

## Milestone 5: hashing and key derivation

1. **Generic hashing**: `libsodium_crypto_generichash` and `libsodium_crypto_generichash_blake2b`.
2. **Key derivation**: `libsodium_crypto_kdf`, `libsodium_crypto_kdf_blake2b`, `libsodium_crypto_kdf_hkdf_sha256` and `libsodium_crypto_kdf_hkdf_sha512`.
3. **Short-input hashing**: `libsodium_crypto_shorthash`, `libsodium_crypto_shorthash_siphash24` and `libsodium_crypto_shorthash_siphashx24`.
4. **SHA-2 and SHA-3**: `libsodium_crypto_hash`, `libsodium_crypto_hash_sha256`, `libsodium_crypto_hash_sha512`, `libsodium_crypto_hash_sha3256` and `libsodium_crypto_hash_sha3512`.
5. **Extendable output**: `libsodium_crypto_xof_shake128`, `libsodium_crypto_xof_shake256`, `libsodium_crypto_xof_turboshake128` and `libsodium_crypto_xof_turboshake256`.

## Milestone 6: the helpers

1. **Comparison and encoding**: `libsodium_utils`, its constant-time comparison, hexadecimal, Base64, little-endian arithmetic, padding and addresses as bytes, and `libsodium_crypto_verify_16`, `libsodium_crypto_verify_32` and `libsodium_crypto_verify_64`.
2. **Version and processor features**: the rest of `libsodium_version`, and `libsodium_runtime`.

## Milestone 7: the advanced sections

1. **Point multiplication**: `libsodium_crypto_scalarmult`, `libsodium_crypto_scalarmult_curve25519`, `libsodium_crypto_scalarmult_ed25519` and `libsodium_crypto_scalarmult_ristretto255`.
2. **Ristretto255 and Ed25519 arithmetic**: `libsodium_crypto_core_ristretto255` and `libsodium_crypto_core_ed25519`.
3. **One-time authentication**: `libsodium_crypto_onetimeauth` and `libsodium_crypto_onetimeauth_poly1305`.
4. **Stream ciphers**: `libsodium_crypto_stream`, `libsodium_crypto_stream_xsalsa20`, `libsodium_crypto_stream_xchacha20`, `libsodium_crypto_stream_chacha20`, original and IETF, `libsodium_crypto_stream_salsa20` and `libsodium_crypto_stream_salsa2012`.
5. **The core functions**: `libsodium_crypto_core_hsalsa20`, `libsodium_crypto_core_hchacha20`, `libsodium_crypto_core_salsa20`, `libsodium_crypto_core_salsa2012` and `libsodium_crypto_core_keccak1600`.

## Milestones

| | What | Done | Where its reasons are |
|---|---|---|---|
