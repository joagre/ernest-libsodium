# One-time authentication

Status: drafted on 2026-12-20, and its three decisions taken as recommended with the user on 2026-12-20, for milestone 7's sixth item, its seventh once the curves' modules are three. With its decisions taken, the module enters `design.md` as its own section, with its tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, a key is an abstract type of its module, and `Authentication`'s functions, decided for milestone 4, are the shape a MAC takes.

## What libsodium documents

One page under *Advanced*, *Secret-key single-message authentication using Poly1305*, `crypto_onetimeauth`, read on 2026-12-20:

- A tag of `BYTES`, 16, for a message under a key of `KEYBYTES`, 32. `verify` checks it in constant time.
- The key must be secret, unpredictable and unique: "A new key is required for every single message. The key can be recovered if two messages are authenticated with the same key." The standard way derives it from a key and a nonce, as the first bytes of a stream cipher.
- In parts, `init`, `update` and `final`, and `keygen`.

## What the binding does

Probed on 2026-12-20, binding 3.0.1, `libsodium_crypto_onetimeauth`: a key of 32 bytes and a tag of 16; a state is persistent; `verify` answers 0 for a tag that holds.

## The module

```ernest
// src/libsodium/one_time_authentication.ern, the namespace Libsodium.OneTimeAuthentication
export abstract type Key = Key(Bytes)
export abstract type Parts = Parts(State)
export let keySize : Int             // 32
export let macSize : Int             // 16

export fn randomKey() : Key
export fn authenticate(message : Bytes, key : Key) : Bytes
export fn verifies(mac : Bytes, message : Bytes, key : Key) : Bool
export fn startParts(key : Key) : Parts
export fn addPart(parts : Parts, part : Bytes) : Parts
export fn authenticateParts(parts : Parts) : Bytes
export fn verifiesParts(mac : Bytes, parts : Parts) : Bool
export fn keyFromBytes(bytes : Bytes) : Option(Key)
export fn keyToBytes(key : Key) : Bytes
```

`verifies` and `verifiesParts` answer `false` for a MAC that is not `macSize` bytes, and compare in constant time.

## The decisions

1. **The module is `Libsodium.OneTimeAuthentication`**, `crypto_onetimeauth` spelled out, with `Authentication`'s names. Recommended (principle 1), as `Authentication` names `crypto_auth`. The alternative is `Poly1305`, the primitive's name.
2. **A key authenticates one message, which the module's page states and nothing checks.** Recommended, as design §7 states a nonce's single use: the module cannot see which messages a key has met. The page shows the key drawn for each message, or taken from a stream cipher's first bytes.
3. **What the module binds**: the page whole. Left: `statebytes`, `primitive`, and the binding's `libsodium_crypto_onetimeauth_poly1305`, which is `crypto_onetimeauth` under Poly1305's name. Recommended, as the package's scope says.
