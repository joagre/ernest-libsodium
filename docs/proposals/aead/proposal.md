# AEAD

Status: drafted on 2026-12-19, and its five decisions taken as recommended with the user the same day, for milestone 4's second item. With its decisions taken, the modules enter `design.md` as one section, with their tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, a key and a nonce are abstract types of their module, a constant is a size, the verbs are `seal` and `open`, and both modes are bound, the combined one under the plain name. Encrypted streams' fifth decision, that additional data is always an argument, holds here too.

## What libsodium documents

The page *AEAD constructions* and six pages under it, read on 2026-12-19:

- Each construction encrypts a message under a key and a nonce, and authenticates it with additional data that is not encrypted. Each has a combined mode and a detached mode, and `keygen`.
- | Construction | Key | Nonce | MAC | A random nonce |
  |---|---|---|---|---|
  | XChaCha20-Poly1305-IETF | 32 | 24 | 16 | safe |
  | AEGIS-256 | 32 | 32 | 32 | safe |
  | AEGIS-128L | 16 | 16 | 32 | safe up to 2^48 messages |
  | AES256-GCM | 32 | 12 | 16 | not listed |
  | ChaCha20-Poly1305-IETF | 32 | 12 | 16 | not listed |
  | ChaCha20-Poly1305 | 32 | 8 | 16 | not listed |
- "If the target CPU has hardware AES acceleration … `AEGIS-256` is the safest choice. If not, use `XChaCha20-Poly1305-IETF`. Other choices are only present for interoperability."
- AES256-GCM needs the processor's AES instructions; `crypto_aead_aes256gcm_is_available` says whether it has them. A second page binds its key's expansion ahead of time, `beforenm`, for speed.
- The largest message is about 64 GB under AES256-GCM and 256 GB under ChaCha20-Poly1305-IETF. Applications "must enforce a limit on the maximum size of a ciphertext to decrypt".
- Under AES256-GCM and ChaCha20-Poly1305, other keys than the sealing one can open a ciphertext; AEGIS is assumed safe against this.

## What the binding does

Probed on 2026-12-19, binding 3.0.1, the five modules `libsodium_crypto_aead_*`:

- Every construction has the sizes above. `decrypt` answers `-1` for a ciphertext that does not open, a wrong additional data, one shorter than the MAC, and none. A nonce of another length raises `badarg`, and so does a detached MAC of another length.
- The detached ciphertext followed by its MAC is the combined ciphertext.
- `is_available` answers 1 here. `beforenm` answers a state of the NIF, and sealing over it answers what sealing over the key does.
- The binding does not check a message's limit. Past it libsodium aborts the node: 256 GB under ChaCha20-Poly1305-IETF, and far past any memory under the others. AES256-GCM refuses with `-1` a message past 68719476688 bytes, 16 short of the limit it states, and never aborts, which the build read in libsodium's source and design §14 takes as its limit.

## The modules

One module for each construction, each the same shape. XChaCha20-Poly1305 in full:

```ernest
// src/libsodium/x_cha_cha20_poly1305.ern, the namespace Libsodium.XChaCha20Poly1305
export abstract type Key = Key(Bytes)
export abstract type Nonce = Nonce(Bytes)

export let keySize : Int             // 32
export let nonceSize : Int           // 24
export let macSize : Int             // 16

export fn randomKey() : Key
export fn randomNonce() : Nonce
export fn seal(message : Bytes, additionalData : Bytes, nonce : Nonce, key : Key) : Bytes
export fn open(ciphertext : Bytes, additionalData : Bytes, nonce : Nonce, key : Key) : Option(Bytes)
export fn sealDetached(message : Bytes, additionalData : Bytes, nonce : Nonce, key : Key) : #(Bytes, Bytes)
export fn openDetached(ciphertext : Bytes, mac : Bytes, additionalData : Bytes, nonce : Nonce, key : Key) : Option(Bytes)

export fn keyFromBytes(bytes : Bytes) : Option(Key)
export fn keyToBytes(key : Key) : Bytes
export fn nonceFromBytes(bytes : Bytes) : Option(Nonce)
export fn nonceToBytes(nonce : Nonce) : Bytes
```

The others: `Libsodium.Aegis256`, `Libsodium.Aegis128L`, `Libsodium.Aes256Gcm`, `Libsodium.ChaCha20Poly1305Ietf` and `Libsodium.ChaCha20Poly1305`. `Aes256Gcm` adds `isAvailable() : Bool`.

`open` and `openDetached` answer `None` for a ciphertext that does not open, whatever its length and its MAC's, as box's do.

## The decisions

1. **A module for each construction**, named for it: `XChaCha20Poly1305`, `Aegis256`, `Aegis128L`, `Aes256Gcm`, `ChaCha20Poly1305Ietf` and `ChaCha20Poly1305`. Recommended: each is a page, its sizes differ, and a program names the construction it chose at every call. The style guide keeps a number that is the thing named, as `Crypto.sha256` does. The alternative is one module `Aead` with the construction as an argument, which would make every size a function of it.
2. **`randomNonce` only where libsodium calls a random nonce safe**: XChaCha20-Poly1305, AEGIS-256 and AEGIS-128L. The other three take a nonce through `nonceFromBytes`, a counter or what their protocol gives, and their pages say so. Recommended (principle 1): a module that offers a random nonce says it is safe to draw one. The alternative gives every module `randomNonce`, and the pages warn.
3. **A message's limit is checked before the binding**, as encrypted streams check it: `seal` and `sealDetached` fault for a message past the construction's limit, and `open` and `openDetached` answer `None` for a ciphertext past it, since libsodium aborts the node there (principle 3). Recommended, by report §7.4.
4. **AES256-GCM faults where the processor lacks the AES instructions**, and `Aes256Gcm.isAvailable()` says beforehand. Recommended: report §7.4 faults for a limit of the host, and a program that must run everywhere asks first. The module's page says, as libsodium's, to prefer AEGIS-256 or XChaCha20-Poly1305 unless a protocol asks for AES256-GCM. The alternative answers `Option` from every function.
5. **What the modules bind**: both modes and the constants of each construction, and `isAvailable`. Left: the key's expansion of *AES256-GCM with precomputation*, which changes the speed and nothing a program sees, with its line in the known issues; `nsec`, which no construction uses; `messagebytes_max`, which the check states; and the variants without additional data, which encrypted streams' fifth decision leaves. Recommended, as the package's scope says.
