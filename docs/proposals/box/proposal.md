# Box and sealed box

Status: drafted on 2026-12-19, for milestone 2's first item, and its seven decisions taken as recommended with the user the same day. Once they are decided, the rule of keys and nonces and the two modules enter `design.md` with their tests.

## What libsodium documents

Two pages of libsodium's documentation, under *Public-key cryptography*, read on 2026-12-19:

- **Authenticated encryption**, `crypto_box`: a key pair, made at random or from a seed, and the public key computed from a secret key by `crypto_scalarmult_base`; the combined mode, `easy` and `open_easy`; the detached mode, where the MAC stands apart; the precalculation interface, a shared key from `beforenm` and the four `_afternm` functions over it; and the constants `PUBLICKEYBYTES`, `SECRETKEYBYTES`, `MACBYTES`, `NONCEBYTES`, `SEEDBYTES` and `BEFORENMBYTES`. A nonce drawn at random is safe at its size, 24 bytes. The NaCl interface, with its zero padding, is "supported, albeit not recommended".
- **Sealed boxes**: `seal` to a recipient's public key alone, under a key pair made for the one message, and `seal_open` with the recipient's key pair; the constant `SEALBYTES`. "Key pairs are compatible with other `crypto_box_*` operations."

Neither page names the XChaCha20 box, `crypto_box_curve25519xchacha20poly1305_*`, which the binding binds as a module of its own. Both pages recommend `crypto_kem` with authenticated encryption for a new protocol, since X25519 is not secure after quantum computers.

## What the binding does with bad input

Probed on 2026-12-19, binding 3.0.1:

- `open_easy` answers `-1` for a forged box, an empty one and one shorter than the MAC.
- `open_detached` raises `badarg` for a MAC that is not 16 bytes.
- `seal_open` raises `badarg` for a sealed box shorter than its 48 bytes of overhead, and answers `-1` for a forged one or the wrong key pair.
- `easy`, `beforenm` and `seal` answer `-1` for a public key of low order, the all-zero key among them: libsodium refuses to box to a key whose X25519 product is zero.
- `seed_keypair` raises `badarg` for a seed that is not 32 bytes.
- `libsodium_crypto_scalarmult:base/1` of a key pair's secret key is its public key.

A box to open comes from outside the program, so `badarg` there would be a fault that a sender chooses. The types close every other `badarg`: a key or a nonce of the wrong length cannot be made.

## The modules

Signatures only. The names and the parameters' order follow the decisions below as recommended.

```ernest
// src/libsodium/box.ern, the namespace Libsodium.Box
export abstract type PublicKey = PublicKey(Bytes) derives equality
export abstract type SecretKey = SecretKey(Bytes)
export abstract type Nonce = Nonce(Bytes)
export abstract type SharedKey = SharedKey(Bytes)

export let publicKeySize : Int       // 32
export let secretKeySize : Int       // 32
export let nonceSize : Int           // 24
export let macSize : Int             // 16
export let seedSize : Int            // 32

export fn keyPair() : #(PublicKey, SecretKey)
export fn keyPairFromSeed(seed : Bytes) : Option(#(PublicKey, SecretKey))
export fn publicKey(secretKey : SecretKey) : PublicKey
export fn randomNonce() : Nonce

export fn seal(message : Bytes, nonce : Nonce, recipient : PublicKey, sender : SecretKey) : Bytes
export fn open(ciphertext : Bytes, nonce : Nonce, sender : PublicKey, recipient : SecretKey) : Option(Bytes)
export fn sealDetached(message : Bytes, nonce : Nonce, recipient : PublicKey, sender : SecretKey) : #(Bytes, Bytes)
export fn openDetached(ciphertext : Bytes, mac : Bytes, nonce : Nonce, sender : PublicKey, recipient : SecretKey) : Option(Bytes)

export fn sharedKey(peer : PublicKey, secretKey : SecretKey) : SharedKey
export fn sealShared(message : Bytes, nonce : Nonce, key : SharedKey) : Bytes
export fn openShared(ciphertext : Bytes, nonce : Nonce, key : SharedKey) : Option(Bytes)
export fn sealSharedDetached(message : Bytes, nonce : Nonce, key : SharedKey) : #(Bytes, Bytes)
export fn openSharedDetached(ciphertext : Bytes, mac : Bytes, nonce : Nonce, key : SharedKey) : Option(Bytes)

export fn publicKeyFromBytes(bytes : Bytes) : Option(PublicKey)
export fn publicKeyToBytes(key : PublicKey) : Bytes
export fn secretKeyFromBytes(bytes : Bytes) : Option(SecretKey)
export fn secretKeyToBytes(key : SecretKey) : Bytes
export fn nonceFromBytes(bytes : Bytes) : Option(Nonce)
export fn nonceToBytes(nonce : Nonce) : Bytes
```

```ernest
// src/libsodium/sealed_box.ern, the namespace Libsodium.SealedBox
export let overheadSize : Int        // 48

export fn seal(message : Bytes, recipient : Box.PublicKey) : Bytes
export fn open(ciphertext : Bytes, publicKey : Box.PublicKey, secretKey : Box.SecretKey) : Option(Bytes)
```

A detached seal answers the ciphertext and the MAC, in libsodium's order. Each function is a shim, as the log's *The type of a key* has it: a private `foreign fn` over bytes, and the exported function over the types. Every type is written by `Io.show` as `<abstract>`, so a key in a log line shows nothing.

## The decisions

1. **A module for each page of libsodium's documentation.** `Libsodium.Box` binds authenticated encryption, and `Libsodium.SealedBox` sealed boxes, over `Box`'s key types, since libsodium makes them one key pair. Recommended, so that every later section takes the same rule: a page is a module, and its name says which page documents it. The alternative, `Box.sealAnonymous` and `Box.openAnonymous` in one module, mixes two pages and two kinds of sender.
2. **The verbs `seal` and `open`**, in both modules. Recommended: the module names the construction, a box, and `seal` and `open` say what is done to it, as Rust's sodiumoxide names them. Secret box takes the same pair. libsodium's own words are `easy` and `open_easy`, where `easy` names the C interface and not the operation; `encrypt` and `decrypt` are libsodium's words for its AEAD constructions, which a later section binds.
3. **A box that does not open answers `None`**, whatever its length and its MAC's. The shim answers `None` for a box or a MAC of a length the binding would refuse with `badarg`, before it calls the binding. Recommended by the report's shape rule 4: an operation with no answer for some inputs answers `Option`. libsodium gives no cause, so `Either` would have none to hold.
4. **A public key of low order is refused where it is made.** `publicKeyFromBytes` answers `None` for a key that libsodium refuses to box to, tested once by an X25519 multiplication with a fixed scalar, which answers `-1` exactly for those keys. So `seal`, `sealDetached`, `sharedKey` and `SealedBox.seal` answer without `Option`. Recommended: the failure stands once, where outside bytes enter, and not at every seal. The alternative leaves `publicKeyFromBytes` checking the length alone and has those four functions answer `Option`, though a key from `keyPair` never fails.
5. **What the modules bind**: the combined and the detached modes, the shared key and its four functions, the key pair from a seed, the public key from a secret key, which box's page documents through `crypto_scalarmult_base`, and the constants. Left: the NaCl interface, which libsodium does not recommend, and the XChaCha20 box, which libsodium's documentation does not name. `libsodium_crypto_box_curve25519xsalsa20poly1305` is `crypto_box` itself under its primitive's name, through the NaCl interface, and adds nothing. Recommended, as the package's scope says. It corrects the plan's item, which names the two primitives.
6. **The names of the conversions and the constants.** Ernest gives a type no functions of its own, so a conversion carries its type's name, `publicKeyFromBytes` and `publicKeyToBytes`. A shared key has none: libsodium makes it only by `beforenm`, and a program holds it while it talks to one peer. A constant is a size, `nonceSize`, as `Bytes.size` names one, where libsodium writes `NONCEBYTES`, and a sealed box's is `SealedBox.overheadSize`. Recommended by principle 1: the reader is Ernest's.
7. **No key is wiped.** A key's bytes stay in the node until the host collects them, and a program cannot wipe them, as libsodium's page asks of a shared key with `sodium_memzero`. The design states it, a narrower promise, and the module's page says so. Recommended: the host's binaries are immutable and shared, so a wipe would be a mechanism the binding does not have, and C of the package's own.
