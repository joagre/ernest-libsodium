# Key encapsulation

Status: drafted on 2026-12-19, and its six decisions taken as recommended with the user the same day, for milestone 3's third item. With its decisions taken, the module enters `design.md` as its own section, with its tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, a key is an abstract type of its module, a public key's type derives equality, a public key that libsodium refuses is refused where it is made, and a constant is a size. Key exchange's second decision, that a key libsodium makes for secret boxes is a `SecretBox.Key`, holds here too.

## What libsodium documents

Two pages, read on 2026-12-19.

*Key encapsulation*, `crypto_kem`, over X-Wing, which combines ML-KEM768 with X25519 and is libsodium's "default choice" for new public-key encryption:

- `keypair` and `seed_keypair`, from a seed of `SEEDBYTES`.
- `enc(ct, ss, pk)`: a ciphertext for the recipient and the shared secret, `-1` on failure. `dec(ss, ct, sk)`: the shared secret again, `-1` on failure.
- "Successful decapsulation alone does not prove that the ciphertext is valid. Only use the plaintext after the authenticated decryption succeeds."
- The shared secret of 32 bytes "can be used directly as a `crypto_secretbox` key", fresh for each message. Anyone with the public key can encapsulate, so the sender is not authenticated.

*ML-KEM768*, `crypto_kem_mlkem768`, under *Advanced*: "a low-level API. For most applications, use the high-level `crypto_kem_*()` API instead."

## What the binding does

Probed on 2026-12-19, binding 3.0.1, `libsodium_crypto_kem`, `libsodium_crypto_kem_xwing` and `libsodium_crypto_kem_mlkem768`:

- A public key is 1216 bytes, a secret key 32, a ciphertext 1120, a shared secret 32 and a seed 32. The secret key is the seed itself.
- `enc` answers another ciphertext at each call. `dec` gives back the shared secret, and under another secret key, or for a ciphertext with a bit flipped, answers 32 other bytes and not `-1`.
- `enc` answers `-1` for the all-zero public key, for one whose X25519 part is zero, and for one whose ML-KEM part is out of range. `dec` answers `-1` for a ciphertext whose X25519 part is zero. Both raise `badarg` for a key or a ciphertext of another length.
- `libsodium_crypto_kem_xwing` is `crypto_kem` with one more function, `enc_deterministic(pk, seed)`, which takes a seed of 64 bytes. It answers `-1` for the same public keys as `enc`.
- `libsodium_crypto_kem_mlkem768` has its own sizes: a public key of 1184 bytes, a secret key of 2400 and a ciphertext of 1088.

## The module

Signatures only, with the names the decisions below recommend.

```ernest
// src/libsodium/key_encapsulation.ern, the namespace Libsodium.KeyEncapsulation
export abstract type PublicKey = PublicKey(Bytes) derives equality
export abstract type SecretKey = SecretKey(Bytes)

export let publicKeySize : Int       // 1216
export let secretKeySize : Int       // 32
export let ciphertextSize : Int      // 1120
export let seedSize : Int            // 32

export fn keyPair() : #(PublicKey, SecretKey)
export fn keyPairFromSeed(seed : Bytes) : Option(#(PublicKey, SecretKey))
export fn encapsulate(publicKey : PublicKey) : #(Bytes, SecretBox.Key)
export fn decapsulate(ciphertext : Bytes, secretKey : SecretKey) : Option(SecretBox.Key)

export fn publicKeyFromBytes(bytes : Bytes) : Option(PublicKey)
export fn publicKeyToBytes(publicKey : PublicKey) : Bytes
export fn secretKeyFromBytes(bytes : Bytes) : Option(SecretKey)
export fn secretKeyToBytes(secretKey : SecretKey) : Bytes
```

`encapsulate` answers the ciphertext and the key, another pair at each call. `decapsulate` answers `None` for a ciphertext that is not `ciphertextSize` bytes, which the shim answers before the binding, and for one libsodium refuses. A wrong ciphertext of the right size answers a key that opens nothing, so the module's page says that a secret box opening is what proves the ciphertext, as libsodium's does.

## The decisions

1. **The module is `Libsodium.KeyEncapsulation`**, for `crypto_kem` spelled out and its page *Key encapsulation*, in `src/libsodium/key_encapsulation.ern`. Recommended, as `KeyExchange` spells out `kx`.
2. **The names `encapsulate` and `decapsulate`**, libsodium's `enc` and `dec` spelled out. Recommended by the style guide's rule against abbreviations. The alternatives are `enc` and `dec`, which a reader must guess.
3. **The shared secret is a `SecretBox.Key`**, as key exchange's session keys are, and the ciphertext is `Bytes`, as a box's is. Recommended: the page makes the shared secret a secret box's key directly. The alternative is a `SharedSecret` of the module's own.
4. **A public key that `encapsulate` would refuse is refused where it is made.** `publicKeyFromBytes` answers `None` for it, by `enc_deterministic` with a fixed seed, which answers `-1` for exactly the keys `enc` refuses whatever its draw, so that `encapsulate` never fails. Recommended, as box decided. The alternative answers `Option` from `encapsulate`.
5. **ML-KEM768 goes to milestone 7**, as `Libsodium.MlKem768`, an item of its own among the advanced sections. Recommended: its page is under *Advanced* and calls itself low-level, as scrypt's is, and scrypt moved there for that reason. The alternative binds it now, beside X-Wing.
6. **What the module binds**: the key pairs, encapsulation and decapsulation, and the constants. Left: `enc_deterministic`, which the page does not document and which the shim uses only to check a key, the module `libsodium_crypto_kem_xwing`, which is `crypto_kem` under X-Wing's name, and `primitive`, `sharedsecretbytes`, which `SecretBox.keySize` already states, and the rest of the C interface. Recommended, as the package's scope says.
