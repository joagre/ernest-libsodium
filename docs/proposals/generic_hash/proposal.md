# Generic hashing

Status: drafted on 2026-12-19, and its five decisions taken as recommended with the user the same day, for milestone 5's first item. With its decisions taken, the module enters `design.md` as its own section, with its tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, a key is an abstract type of its module, a constant is a size, and a message given a piece at a time is `Parts`.

## What libsodium documents

Two pages, read on 2026-12-19.

*Generic hashing*, `crypto_generichash`, over BLAKE2b:

- A fingerprint of a message, of a size the program chooses from `BYTES_MIN`, 16, to `BYTES_MAX`, 64; `BYTES`, 32, is the least recommended.
- An optional key of up to `KEYBYTES_MAX`, 64, bytes, `KEYBYTES`, 32, recommended, and at least `KEYBYTES_MIN`, 16, "if the key is meant to be secret". Without a key, a message always has the same fingerprint, "like the `MD5` or `SHA-1` functions for which `crypto_generichash()` is a faster and more secure alternative". With one, it is a PRF.
- A multi-part API, `init(key, outlen)`, `update` and `final`, "especially useful to process very large files". `keygen`.
- Not for passwords, which `crypto_pwhash` is for.

*SHA-2* and *SHA-3*, under *Advanced*: SHA-256, SHA-512, SHA3-256 and SHA3-512, single-part and multi-part, "provided for interoperability … If you are looking for a generic hash function … `crypto_generichash()` (BLAKE2b) might be a better choice."

## What the binding does

Probed on 2026-12-19, binding 3.0.1, `libsodium_crypto_generichash`:

- A size below 16 or above 64 raises `badarg`, and so does a key longer than 64 bytes. A key of 0 or 15 bytes is taken.
- The state is a resource of the NIF; `update` answers a new state and leaves the one it took as it was. `init`, `update` and `final` answer what the single-part function does.
- `libsodium_crypto_hash_sha256` answers what Erlang's own `crypto:hash(sha256, …)` does, and Ernest's `Crypto.sha256` is that.

## The module

```ernest
// src/libsodium/generic_hash.ern, the namespace Libsodium.GenericHash
export abstract type Key = Key(Bytes)
export abstract type Parts = Parts(State)

export let hashSize : Int            // 32
export let minimumHashSize : Int     // 16
export let maximumHashSize : Int     // 64
export let keySize : Int             // 32
export let minimumKeySize : Int      // 16
export let maximumKeySize : Int      // 64

export fn hash(message : Bytes, size : Int) : Option(Bytes)
export fn hashWithKey(message : Bytes, key : Key, size : Int) : Option(Bytes)
export fn startParts(size : Int) : Option(Parts)
export fn startPartsWithKey(key : Key, size : Int) : Option(Parts)
export fn addPart(parts : Parts, part : Bytes) : Parts
export fn hashParts(parts : Parts) : Bytes

export fn randomKey() : Key
export fn keyFromBytes(bytes : Bytes) : Option(Key)
export fn keyToBytes(key : Key) : Bytes
```

Each function that takes a size answers `None` for one outside 16 to 64, as report §7.4 has an argument outside the domain answer where the result has room.

## The decisions

1. **The module is `Libsodium.GenericHash`**, for `crypto_generichash` spelled out, in `src/libsodium/generic_hash.ern`. Recommended, as `PasswordHash` is named.
2. **The size is an argument of every hash**, and the key a function of its own, `hashWithKey`. Recommended: libsodium takes the size at every call, and a program says how long a fingerprint it keeps (principle 3); a key is the exception, so it is named where it is used. The alternatives are a `hash(message)` of 32 bytes beside a `hashOfSize`, and an `Option(Key)` argument.
3. **A key is 16 to 64 bytes**, `keyFromBytes` answering `None` for any other length. Recommended: a key that is an abstract type is a secret, and libsodium's page asks a secret key for 16 bytes at least. The alternative takes 1 to 64, as the binding does.
4. **SHA-2 and SHA-3 move to milestone 7**, as `Libsodium.Sha256`, `Sha512`, `Sha3256` and `Sha3512`, an item of their own. Recommended: their pages are under *Advanced* and exist for interoperability, and Ernest's `Crypto.sha256` already answers the SHA-256 that a first user meets. The alternative builds them in this milestone, as the plan's fourth item.
5. **What the module binds**: the hashes with and without a key, in one part and in parts, and the constants. Left: `primitive` and `statebytes`, which name the C interface, and the binding's `libsodium_crypto_generichash_blake2b`, whose salt and personalization the page leaves to the lower-level header. Recommended, as the package's scope says.
