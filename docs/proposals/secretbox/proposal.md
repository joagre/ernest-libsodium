# Secret box

Status: drafted on 2026-12-19, for milestone 2's first item, and its three decisions taken as recommended with the user the same day. Once they are decided, the module enters `design.md` as its own section, with its tests.

What box decided holds here unchanged, and is not asked again: a page of libsodium's documentation is a module; the verbs are `seal` and `open`; a ciphertext that does not open answers `None` whatever its length or its MAC's; a conversion carries its type's name; a constant is a size; no key is wiped. Design §4 makes the key and the nonce abstract types of this module, and gives the key no equality.

## What libsodium documents

One page, *Authenticated encryption* under *Secret-key cryptography*, `crypto_secretbox`, read on 2026-12-19:

- XSalsa20 for encryption and Poly1305 for authentication, under one secret key.
- The combined mode, `easy` and `open_easy`, and the detached mode, where the MAC stands apart, in the order ciphertext, then MAC.
- `crypto_secretbox_keygen`, which draws a key at random.
- The constants `KEYBYTES`, `NONCEBYTES` and `MACBYTES`.
- A nonce "doesn't have to be confidential, but it should never ever be reused with the same key". "The easiest way to generate a nonce is to use `randombytes_buf()`", and the page on encrypting related messages calls a 192-bit nonce drawn at random safe.
- A key used with `crypto_secretbox` should not be used with `crypto_stream_xor`, and "a key should not be reused for different purposes".
- The NaCl interface, with its zero padding, is "supported, albeit not recommended".

The page names no variant but XSalsa20. No page of libsodium's documentation names `crypto_secretbox_xchacha20poly1305`. For XChaCha20, the documentation recommends the AEAD `crypto_aead_xchacha20poly1305_ietf`, which milestone 4 binds.

## What the binding does with bad input

Probed on 2026-12-19, binding 3.0.1, for `libsodium_crypto_secretbox` and `libsodium_crypto_secretbox_xchacha20poly1305` alike:

- `open_easy` answers `-1` for a forged ciphertext, one under another key, one shorter than the MAC, and an empty one.
- `open_detached` raises `badarg` for a MAC that is not 16 bytes, and answers `-1` for a forged MAC or an empty ciphertext.
- `easy` and `detached` raise `badarg` for a key that is not 32 bytes or a nonce that is not 24. They answer `-1` only for a message longer than `messagebytes_max`, 2^64 − 17 bytes.
- `libsodium_crypto_secretbox_xsalsa20poly1305` binds only the NaCl interface.

As in box, the shim checks a MAC's length before the call, so a ciphertext from outside never chooses a fault. The types close every other `badarg`.

## The module

Signatures only, with the names the decisions below recommend.

```ernest
// src/libsodium/secret_box.ern, the namespace Libsodium.SecretBox
export abstract type Key = Key(Bytes)
export abstract type Nonce = Nonce(Bytes)

export let keySize : Int             // 32
export let nonceSize : Int           // 24
export let macSize : Int             // 16

export fn randomKey() : Key
export fn randomNonce() : Nonce

export fn seal(message : Bytes, nonce : Nonce, key : Key) : Bytes
export fn open(ciphertext : Bytes, nonce : Nonce, key : Key) : Option(Bytes)
export fn sealDetached(message : Bytes, nonce : Nonce, key : Key) : #(Bytes, Bytes)
export fn openDetached(ciphertext : Bytes, mac : Bytes, nonce : Nonce, key : Key) : Option(Bytes)

export fn keyFromBytes(bytes : Bytes) : Option(Key)
export fn keyToBytes(key : Key) : Bytes
export fn nonceFromBytes(bytes : Bytes) : Option(Nonce)
export fn nonceToBytes(nonce : Nonce) : Bytes
```

`seal` and `sealDetached` answer without `Option`, since no message the node holds reaches libsodium's limit. The shim faults with a cause that says so if libsodium answers `-1` all the same. `keyFromBytes` and `nonceFromBytes` check the length alone, since libsodium refuses no key and no nonce of the right length.

A secret box's nonce is a type of its own, and not `Box.Nonce`, as §4 has it. Box counts a nonce against a pair of keys, and a secret box counts it against one key. The key's type also keeps it from the stream ciphers of milestone 7, as the page asks.

## The decisions

1. **The module is `Libsodium.SecretBox`**, named for libsodium's `crypto_secretbox` as `Box` is named for `crypto_box`. Its file is `src/libsodium/secret_box.ern`. Recommended: box's page and this one share the title *Authenticated encryption*, so the title cannot name a module. A reader who knows libsodium finds a module by the prefix of its functions (principle 1). The alternative, a module named for the title under its part, `Libsodium.SecretKey.AuthenticatedEncryption`, is long and departs from `Box`.
2. **The key is `Key`, drawn by `randomKey()`.** Its conversions are `keyFromBytes` and `keyToBytes`, and its size `keySize`. Recommended: libsodium's page calls it "a key". `SecretKey` names one half of a key pair in `Box`, and a reader of both modules would take the two for one role (principle 1). `randomKey()` names what it does, as `randomNonce()` does, where libsodium's `keygen` names the C function. The alternatives are `SecretKey`, and `keygen()` or `key()`.
3. **What the module binds**: the combined and the detached modes, a key and a nonce drawn at random, the conversions and the three sizes. Left: the NaCl interface and the binding's `boxzerobytes`, `zerobytes` and `primitive`, which belong to it; `libsodium_crypto_secretbox_xsalsa20poly1305`, the NaCl interface under its primitive's name; `libsodium_crypto_secretbox_xchacha20poly1305`, which no page of libsodium's documentation names; and `messagebytes_max`, which the page does not name and no message reaches. Recommended, as the package's scope and box's decision 5 say. It corrects the plan's item, which names the two primitive modules. A program that wants XChaCha20 takes the AEAD of milestone 4, which libsodium recommends for it.
