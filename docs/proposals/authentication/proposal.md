# Authentication

Status: drafted on 2026-12-19, and its five decisions taken as recommended with the user the same day, for milestone 4's third item. With its decisions taken, the modules enter `design.md` as one section, with their tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, a key is an abstract type of its module, a constant is a size, a yes-or-no reads as the question, `verifies`, and a message given a piece at a time is `Parts`, as signatures bind it.

## What libsodium documents

Two pages, read on 2026-12-19.

*Secret-key authentication*, `crypto_auth`, over HMAC-SHA-512-256:

- `crypto_auth(out, in, inlen, k)`: a tag of `BYTES` for the message under a key of `KEYBYTES`, the same at every call. `crypto_auth_verify(h, in, inlen, k)`: `0` where the tag is the message's, `-1` otherwise. `keygen`.
- "This operation does *not* encrypt the message."

*HMAC-SHA-2*, under *Advanced*, `crypto_auth_hmacsha256`, `crypto_auth_hmacsha512` and `crypto_auth_hmacsha512256`:

- Each with the single-part functions, a key of 32 bytes, and a multi-part API, `init`, `update` and `final`, whose `init` takes a key of any length.
- HMAC-SHA-256 "can be used to create AWS HMAC-SHA256 request signatures". HMAC-SHA-512 is "only provided for compatibility with legacy protocols". "Only use these functions for interoperability with 3rd party services."

## What the binding does

Probed on 2026-12-19, binding 3.0.1, `libsodium_crypto_auth` and the three `libsodium_crypto_auth_hmacsha*`:

- Every key from `keygen` is 32 bytes. Every tag is 32 bytes, but HMAC-SHA-512's, which is 64. `crypto_auth` is HMAC-SHA-512-256 under the same key.
- `verify` answers `-1` for a forged message, and raises `badarg` for a tag or a key of another length.
- `init` takes a key of any length, none and 200 bytes among them. Its state is a resource of the NIF; `update` answers a new state and leaves the one it took as it was, and `final` leaves its own as it was. `init`, `update` and `final` under a 32-byte key answer what the single-part function does.

## The modules

Signatures only, with the names the decisions below recommend.

```ernest
// src/libsodium/authentication.ern, the namespace Libsodium.Authentication
export abstract type Key = Key(Bytes)

export let keySize : Int             // 32
export let macSize : Int             // 32

export fn randomKey() : Key
export fn authenticate(message : Bytes, key : Key) : Bytes
export fn verifies(mac : Bytes, message : Bytes, key : Key) : Bool
export fn keyFromBytes(bytes : Bytes) : Option(Key)
export fn keyToBytes(key : Key) : Bytes

// src/libsodium/hmac_sha256.ern, the namespace Libsodium.HmacSha256, and
// HmacSha512 and HmacSha512256 the same, with their own sizes
export abstract type Key = Key(Bytes)
export abstract type Parts = Parts(State)

export let macSize : Int             // 32, and 64 for HmacSha512

export fn randomKey() : Key
export fn authenticate(message : Bytes, key : Key) : Bytes
export fn verifies(mac : Bytes, message : Bytes, key : Key) : Bool
export fn startParts(key : Key) : Parts
export fn addPart(parts : Parts, part : Bytes) : Parts
export fn authenticateParts(parts : Parts) : Bytes
export fn verifiesParts(mac : Bytes, parts : Parts) : Bool
export fn keyFromBytes(bytes : Bytes) : Key
export fn keyToBytes(key : Key) : Bytes
```

`verifies` answers `false` for a MAC of another length than `macSize`, which the shim answers before the binding.

## The decisions

1. **`Libsodium.Authentication` for `crypto_auth`, and a module for each HMAC**, `HmacSha256`, `HmacSha512` and `HmacSha512256`, the three from one page. Recommended: `Auth` would be an abbreviation, and each HMAC has its own size and is chosen by name, as each AEAD construction is. Design §1 gains that a page binding several functions of one shape binds a module for each. The alternative is one module `HmacSha2` with the hash as an argument.
2. **HMAC-SHA-2 stays in milestone 4**, though its page is under *Advanced*. Recommended: a program that checks a webhook's signature or signs a request to a service meets HMAC-SHA-256 among the first things it needs, which is why the plan built what a first user meets first; scrypt and ML-KEM768 moved because a first user does not. The alternative moves it to milestone 7, as their pages' place would say.
3. **The names `authenticate`, `verifies` and `mac`**, and `authenticateParts` and `verifiesParts`. Recommended: authenticating is an action, so a verb; `verifies` is signatures' question; and what libsodium calls a tag or an authenticator is a MAC, as box's `macSize` names it, since encrypted streams' `Tag` names another thing (one concept, one name). The alternatives are libsodium's `auth` and `verify`, and `tag`.
4. **An HMAC key takes any bytes.** `HmacSha256.keyFromBytes` answers a `Key` for every length, through libsodium's multi-part functions, since a service's secret is what it is, and `verifies` compares in constant time through libsodium's own comparison. `Authentication.keyFromBytes` answers `None` for a key that is not `keySize` bytes, as libsodium's page asks. Recommended: the HMAC pages exist for other services' keys, and libsodium's multi-part API takes any length. The alternative takes only 32 bytes, as the single-part functions do.
5. **What the modules bind**: the single-part and multi-part functions, the keys and the constants. Left: `primitive` and `statebytes`, which name the C interface, and `HmacSha*.keySize`, since every length serves. Recommended, as the package's scope says.
