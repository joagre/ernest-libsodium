# ML-KEM768

Status: drafted on 2026-12-20, and its four decisions taken as recommended with the user on 2026-12-20, for milestone 7's fifth item, its sixth once the curves' modules are three. With its decisions taken, the module enters `design.md` as its own section, with its tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, a key is an abstract type of its module, and design §12's key encapsulation is the shape an encapsulation takes.

## What libsodium documents

One page under *Advanced*, *ML-KEM768*, `crypto_kem_mlkem768`, read on 2026-12-20:

- "A low-level API. For most applications, use the high-level `crypto_kem_*()` API instead", whose X-Wing combines ML-KEM768 with X25519. ML-KEM768 alone suits a program that must interoperate.
- `keypair` and `seed_keypair` from a seed of `SEEDBYTES`, 64. "For long-term storage, save the 64-byte seed instead of the 2400-byte expanded secret key."
- `enc`, `enc_deterministic` from a seed of 32 bytes, "mainly useful for reproducible test vectors", and `dec`, each `-1` on failure.
- "It establishes a shared secret but does not authenticate the sender."

## What the binding does

Probed on 2026-12-20, binding 3.0.1, `libsodium_crypto_kem_mlkem768`:

- A public key is 1184 bytes, an expanded secret key 2400, a ciphertext 1088, a shared secret 32 and a seed 64. The expanded secret key holds the public key at its bytes 1152 to 2335.
- `enc` answers `-1` for a public key of 1184 bytes of 255, which FIPS 203's check of its coefficients refuses, and a pair for one of zeros.
- `dec` with an expanded key of 2400 bytes of 255 answers 32 bytes, so no check reaches an expanded key. `dec` of a ciphertext of another length raises `badarg`, and of a wrong ciphertext of the right length answers 32 bytes, ML-KEM's implicit rejection.

## The module

```ernest
// src/libsodium/ml_kem768.ern, the namespace Libsodium.MlKem768
export abstract type PublicKey = PublicKey(Bytes) derives equality
export abstract type SecretKey = SecretKey(seed : Bytes, expandedKey : Bytes)  // named fields, corrected at the build
export let publicKeySize : Int       // 1184
export let secretKeySize : Int       // 64
export let ciphertextSize : Int      // 1088
export let seedSize : Int            // 64

export fn keyPair() : #(PublicKey, SecretKey)
export fn keyPairFromSeed(seed : Bytes) : Option(#(PublicKey, SecretKey))
export fn encapsulate(publicKey : PublicKey) : #(Bytes, SecretBox.Key)
export fn decapsulate(ciphertext : Bytes, secretKey : SecretKey) : Option(SecretBox.Key)
export fn publicKeyFromBytes(bytes : Bytes) : Option(PublicKey)
export fn publicKeyToBytes(publicKey : PublicKey) : Bytes
export fn secretKeyFromBytes(bytes : Bytes) : Option(SecretKey)
export fn secretKeyToBytes(secretKey : SecretKey) : Bytes
```

`decapsulate` answers `None` for a ciphertext that is not `ciphertextSize` bytes. A secret key holds its seed and the expanded key that `seed_keypair` makes of it, once.

## The decisions

1. **`Libsodium.MlKem768` has `KeyEncapsulation`'s functions and names**, the shared secret a `SecretBox.Key`. Recommended (principle 1), as design §12 shapes an encapsulation. Its page says when X-Wing serves instead.
2. **A secret key is its seed**, of 64 bytes, as the page advises for storage: `secretKeyFromBytes` takes any seed and `secretKeyToBytes` answers it, and the expanded key never leaves the module. Recommended: as design §12 holds X-Wing's, and no check can tell an expanded key from 2400 other bytes. The alternative takes the expanded key, which `decapsulate` would use unchecked.
3. **`publicKeyFromBytes` refuses a key libsodium refuses to encapsulate to**, probed by `enc_deterministic`, so `encapsulate` never fails. Recommended, as design §12 refuses one.
4. **What the module binds**: the page but the deterministic encapsulation, which design §12 leaves too. Left: `sharedsecretbytes`, which `SecretBox.keySize` states. Recommended, as the package's scope says.
