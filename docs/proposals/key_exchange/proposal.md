# Key exchange

Status: drafted on 2026-12-19, and its five decisions taken as recommended with the user the same day, for milestone 3's second item. With its decisions taken, the module enters `design.md` as its own section, with its tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, a key is an abstract type of its module, a public key's type derives equality, a public key that libsodium refuses is refused where it is made, and a constant is a size.

## What libsodium documents

One page, *Key exchange*, `crypto_kx`, read on 2026-12-19:

- X25519 and BLAKE2b-512, "not post-quantum secure". For a new protocol the page points to key encapsulation.
- `keypair` and `seed_keypair`, from a seed of `SEEDBYTES`.
- `client_session_keys(rx, tx, client_pk, client_sk, server_pk)` and `server_session_keys(rx, tx, server_pk, server_sk, client_pk)`: two keys of 32 bytes, one to receive and one to transmit, and `-1` where the peer's public key "is not acceptable". The client's receiving key is the server's transmitting key, and the other way around.
- The keys serve "any functions requiring secret keys up to `crypto_kx_SESSIONKEYBYTES` bytes, including `crypto_secretbox_*()` and `crypto_aead_*()`".
- A single key for both directions, by passing `NULL` for one of the two.

## What the binding does

Probed on 2026-12-19, binding 3.0.1, `libsodium_crypto_kx`:

- Every key and every session key is 32 bytes, and the seed too. The session keys come as `{Rx, Tx}`, and the binding has no single key.
- The client's `Rx` is the server's `Tx`, and its `Tx` the server's `Rx`.
- The session keys answer `-1` for the all-zero public key and for a point of low order, and raise `badarg` for a key of another length.
- A client's own public key that is not its secret key's still gives two keys, which the server does not share.
- A public key is the X25519 multiplication of its secret key by the base point. The key pair of a seed is not `crypto_box`'s of the same seed.

## The module

Signatures only, with the names the decisions below recommend.

```ernest
// src/libsodium/key_exchange.ern, the namespace Libsodium.KeyExchange
export abstract type PublicKey = PublicKey(Bytes) derives equality
export abstract type SecretKey = SecretKey(Bytes)
export type SessionKeys = SessionKeys(incoming : SecretBox.Key, outgoing : SecretBox.Key)

export let publicKeySize : Int       // 32
export let secretKeySize : Int       // 32
export let seedSize : Int            // 32

export fn keyPair() : #(PublicKey, SecretKey)
export fn keyPairFromSeed(seed : Bytes) : Option(#(PublicKey, SecretKey))
export fn clientSessionKeys(secretKey : SecretKey, server : PublicKey) : SessionKeys
export fn serverSessionKeys(secretKey : SecretKey, client : PublicKey) : SessionKeys

export fn publicKeyFromBytes(bytes : Bytes) : Option(PublicKey)
export fn publicKeyToBytes(publicKey : PublicKey) : Bytes
export fn secretKeyFromBytes(bytes : Bytes) : Option(SecretKey)
export fn secretKeyToBytes(secretKey : SecretKey) : Bytes
```

`clientSessionKeys(secretKey, server).incoming` is `serverSessionKeys(serverSecretKey, client).outgoing`, and the other way around. Corrected at the build: the fields were `receive` and `transmit`, and `receive` is a reserved word in Ernest (report §2.4), so the user chose `incoming` and `outgoing`.

## The decisions

1. **The module is `Libsodium.KeyExchange`**, for `crypto_kx` spelled out and its page *Key exchange*, in `src/libsodium/key_exchange.ern`. Recommended, as `PasswordHash` spells out `pwhash`.
2. **A session key is a `SecretBox.Key`**, and the two come as `SessionKeys`, whose named fields are `incoming` and `outgoing`, as corrected at the build. Recommended: the page names secret boxes first among their uses, so a program seals with `keys.outgoing` and opens with `keys.incoming` at once, and named fields keep the two directions apart where a pair would let them swap (principle 1). A program that wants a key for another construction takes its bytes through `SecretBox.keyToBytes`. The module makes the keys through `SecretBox.keyFromBytes`, which accepts every 32 bytes. The alternatives are a `SessionKey` of the module's own, which a program converts through its bytes, with an `Option` that is never `None`, before every seal, and a pair `#(receive, transmit)`.
3. **The session keys take the secret key alone.** The module computes the party's own public key from it, the X25519 multiplication by the base point. Recommended: libsodium takes the public key too, and a pair that does not belong together gives keys the peer does not share, silently; computing it costs one multiplication and leaves no such call to write (principle 1). The alternative takes the public key as libsodium does.
4. **A public key of low order is refused where it is made.** `publicKeyFromBytes` answers `None` for a key the session keys would refuse, by the X25519 multiplication with a fixed scalar that box already uses, so that the session keys never fail. Recommended, as box decided. The alternative answers `Option(SessionKeys)`.
5. **What the module binds**: the key pairs, the session keys and the constants. Left: the single key for both directions, which the binding does not offer, and `primitive`, which names the C interface. Recommended, as the package's scope says.
