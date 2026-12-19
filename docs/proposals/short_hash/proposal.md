# Short-input hashing

Status: drafted on 2026-12-19, and its four decisions taken as recommended with the user the same day, for milestone 5's third item. With its decisions taken, the module enters `design.md` as its own section, with its tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, a key is an abstract type of its module, and a constant is a size.

## What libsodium documents

One page, *Short-input hashing*, `crypto_shorthash`, over SipHash-2-4, read on 2026-12-19:

- A fingerprint of `BYTES`, 8, for a message under a secret key of `KEYBYTES`, 16, "suitable for picking a list in a hash table", against a denial of service by crafted keys. It is not collision-resistant. `keygen`.
- The key must stay secret, or the function does nothing against such an attack.
- "libsodium >= 1.0.12 also implements a variant of SipHash with the same key size but a 128-bit output, accessible as `crypto_shorthash_siphashx24()`."

## What the binding does

Probed on 2026-12-19, binding 3.0.1, `libsodium_crypto_shorthash` and `libsodium_crypto_shorthash_siphashx24`: a key of 16 bytes, a fingerprint of 8, and 16 from the variant.

## The module

```ernest
// src/libsodium/short_hash.ern, the namespace Libsodium.ShortHash
export abstract type Key = Key(Bytes)
export let keySize : Int             // 16
export let hashSize : Int            // 8
export let wideHashSize : Int        // 16

export fn randomKey() : Key
export fn hash(message : Bytes, key : Key) : Bytes
export fn wideHash(message : Bytes, key : Key) : Bytes
export fn keyFromBytes(bytes : Bytes) : Option(Key)
export fn keyToBytes(key : Key) : Bytes
```

## The decisions

1. **The module is `Libsodium.ShortHash`**, for `crypto_shorthash` spelled out, in `src/libsodium/short_hash.ern`. Recommended, as `GenericHash` is named.
2. **A fingerprint is `Bytes`**, as every hash of the library is. Recommended (principle 2): a program that picks a list reads a number from the bytes as it chooses its order. The alternative answers an `Int`, which would fix an order of the bytes that libsodium leaves to the program.
3. **The 128-bit variant is `wideHash`**, under the same key. Recommended: the page names it, and a program that needs fewer collisions meets it. The alternatives are leaving it, and a module of its own.
4. **What the module binds**: both hashes, the key and the constants. Left: `primitive`, and the binding's `libsodium_crypto_shorthash_siphash24`, which is `crypto_shorthash` under SipHash's name. Recommended, as the package's scope says.
