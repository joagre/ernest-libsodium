# Stream ciphers

Status: drafted on 2026-12-20, and its five decisions taken as recommended with the user on 2026-12-20, for milestone 7's seventh item, its eighth once the curves' modules are three. With its decisions taken, the modules enter `design.md` as one section, with their tests.

What the earlier sections decided holds here unchanged: a page binding several functions of one shape binds a module for each, a key and a nonce are abstract types of their module, `randomNonce` exists where libsodium calls a random nonce safe, and an input past which libsodium aborts the node is refused before the binding.

## What libsodium documents

Five pages under *Advanced*, read on 2026-12-20:

- *Stream ciphers*: Salsa20, XSalsa20, ChaCha20 and XChaCha20. "They do not provide authenticated encryption", and "are not alternatives to `crypto_secretbox_*()`".
- *XSalsa20*, as `crypto_stream`: `crypto_stream(c, clen, n, k)`, `pseudo random bytes`, and `crypto_stream_xor(c, m, mlen, n, k)`, and `keygen`. A nonce of 24 bytes is safe to draw at random.
- *XChaCha20*: the same, with `_xor_ic`, "the ability to set the initial value of the block counter", and a nonce safe at random.
- *ChaCha20*: the original, a nonce of 8 bytes and a 64-bit counter, and the IETF variant, a nonce of 12 bytes and a 32-bit counter, "up to 256 GB". Each has `_xor_ic`. "Increment the previous nonce instead of generating a random nonce."
- *Salsa20*: a nonce of 8 bytes, with `_xor_ic`, and the reduced-round Salsa20/12 and Salsa20/8 without it. "Prefer it over the reduced-round variants."

## What the binding does

Probed on 2026-12-20, binding 3.0.1:

- A stream of 0 bytes is `<<>>`; of -1 raises `badarg`. `xor` of zeros is the stream; `xor_ic` from block 1 is the stream past its first 64 bytes; a counter of -1 raises `badarg`.
- The longest message is 2^64 − 1 bytes but for IETF ChaCha20's, 274877906944, past which libsodium aborts the node. IETF ChaCha20's `xor_ic` aborts the node where the counter and the message's blocks pass 2^32. The binding refuses both with `badarg` before libsodium, corrected at the build.
- `libsodium_crypto_stream_salsa2012` has no `xor_ic`, and the binding has no Salsa20/8. `libsodium_crypto_stream` is XSalsa20, without `xor_ic`.

## The modules

```ernest
// src/libsodium/x_salsa20.ern, the namespace Libsodium.XSalsa20, and likewise
// x_cha_cha20.ern, cha_cha20.ern, cha_cha20_ietf.ern, salsa20.ern and salsa2012.ern
export abstract type Key = Key(Bytes)
export abstract type Nonce = Nonce(Bytes)
export let keySize : Int             // 32
export let nonceSize : Int           // 24, 24, 8, 12, 8 and 8

export fn randomKey() : Key
export fn randomNonce() : Nonce      // XSalsa20 and XChaCha20
export fn keystream(size : Int, nonce : Nonce, key : Key) : Bytes
export fn xor(message : Bytes, nonce : Nonce, key : Key) : Bytes
export fn xorFromBlock(message : Bytes, nonce : Nonce, block : Int, key : Key) : Option(Bytes)
                                     // all but XSalsa20 and Salsa2012
export fn keyFromBytes(bytes : Bytes) : Option(Key)
export fn keyToBytes(key : Key) : Bytes
export fn nonceFromBytes(bytes : Bytes) : Option(Nonce)
export fn nonceToBytes(nonce : Nonce) : Bytes
```

A size below 0 is 0. `xorFromBlock` answers `None` for a block below 0, or where the block and the message's blocks pass the counter's room: 2^32 for `ChaCha20Ietf`, 2^64 for the others. `ChaCha20Ietf`'s `keystream`, `xor` and `xorFromBlock` fault past 274877906944 bytes.

## The decisions

1. **A module for each cipher the pages document and the binding holds**: `XSalsa20`, `XChaCha20`, `ChaCha20`, `ChaCha20Ietf`, `Salsa20` and `Salsa2012`. Recommended, as design §1's rule on a page of one shape says. Left: Salsa20/8, which the binding lacks, and `libsodium_crypto_stream_xsalsa20`, which is `crypto_stream` under its primitive's name, with an `xor_ic` no page documents.
2. **The names `keystream`, `xor` and `xorFromBlock`.** Recommended: a cipher of this kind is its keystream, and `xor` says what one function does both ways, encrypting and decrypting; `xorFromBlock` names where the counter starts. The alternatives are `stream`, and `encrypt` with `decrypt` as two names of one function (principle 2).
3. **`randomNonce` exists for `XSalsa20` and `XChaCha20` alone**, whose pages call a random nonce safe. Recommended, as AEAD decides. The other four pages state that a nonce comes from a counter.
4. **A counter that wraps is refused**, as `None`, though libsodium lets the 64-bit counters wrap. Recommended: a counter that wraps repeats the keystream, and the library accepts no input silently. The alternative states the wrap.
5. **Each page states that the cipher authenticates nothing**, and points to `SecretBox` and the AEAD modules. Recommended, as libsodium's pages do.
