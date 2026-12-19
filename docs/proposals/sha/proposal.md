# SHA-2 and SHA-3

Status: drafted on 2026-12-20, and its three decisions taken as recommended with the user on 2026-12-20, for milestone 7's fourth item, its fifth once the curves' modules are three. With its decisions taken, the modules enter `design.md` as one section, with their tests.

What the earlier sections decided holds here unchanged: a page binding several functions of one shape binds a module for each, and a hash in parts is `GenericHash`'s `Parts`, whose `addPart` answers new parts and leaves the old.

## What libsodium documents

Two pages under *Advanced*, read on 2026-12-20:

- *The SHA-2 hash functions family*: `crypto_hash_sha256` and `crypto_hash_sha512`, in one part and in parts, `init`, `update` and `final`. "Provided for interoperability with other applications"; a generic hash should be `crypto_generichash`. Not for passwords; the untruncated forms are open to length extension.
- *The SHA-3 hash functions family*: `crypto_hash_sha3256` and `crypto_hash_sha3512`, the same shape, from libsodium 1.0.22.

## What the binding does

Probed on 2026-12-20, binding 3.0.1: the four modules answer digests of 32, 64, 32 and 64 bytes, a state is persistent as every NIF state of the binding is, and `libsodium_crypto_hash`, `crypto_hash`, answers 64 bytes, SHA-512's.

## The modules

```ernest
// src/libsodium/sha256.ern, the namespace Libsodium.Sha256, and likewise
// sha512.ern, sha3256.ern and sha3512.ern
export abstract type Parts = Parts(State)
export let hashSize : Int            // 32, 64, 32 and 64
export fn hash(message : Bytes) : Bytes
export fn startParts() : Parts
export fn addPart(parts : Parts, part : Bytes) : Parts
export fn hashParts(parts : Parts) : Bytes
```

## The decisions

1. **A module for each function, `Sha256`, `Sha512`, `Sha3256` and `Sha3512`**, as the plan names them. Recommended, as design §1's rule on a page of one shape says.
2. **`Sha256` binds its hash in one part too, beside Ernest's `Crypto.sha256`.** Recommended: the module stands whole as its page does, and a program hashing in parts checks them against the one part through the same module. Its page says that `Crypto.sha256` answers the same digest. The alternative binds SHA-256 in parts alone (principle 2).
3. **What the modules bind**: both pages whole. Left: `statebytes`, and the binding's `libsodium_crypto_hash`, which is `Sha512.hash` under a generic name. Recommended, as the package's scope says.
