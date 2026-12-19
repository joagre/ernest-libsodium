# Encrypted streams

Status: drafted on 2026-12-19, and its seven decisions taken as recommended with the user the same day, for milestone 4's first item. With its decisions taken, the module enters `design.md` as its own section, with its tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, a key is an abstract type of its module, a constant is a size, and the verbs are `seal` and `open`.

## What libsodium documents

One page, *Encrypted streams and file encryption*, `crypto_secretstream_xchacha20poly1305`, read on 2026-12-19:

- A sequence of messages, or one message in chunks, under one key. Messages "cannot be truncated, removed, reordered, duplicated or modified" without the decryption seeing it, and the same sequence encrypted twice gives other ciphertexts. There is no practical limit to a stream's length.
- `init_push(state, header, k)`: a state and a header of `HEADERBYTES`, which is sent before the messages and need not be secret. `push(state, c, m, ad, tag)`: the message's ciphertext, `ABYTES` longer, under the state, which it advances. A message is at most `MESSAGEBYTES_MAX` bytes, about 256 GB.
- `init_pull(state, header, k)`, `-1` for an invalid header, and `pull(state, m, tag, c, ad)`: the message and its tag, `-1` for an invalid ciphertext.
- Four tags: `TAG_MESSAGE`, the usual one; `TAG_FINAL`, the end of the stream; `TAG_PUSH`, the end of a set of messages within it; `TAG_REKEY`, which derives a new key. A typical stream tags every message `MESSAGE` and its last `FINAL`. Tags are encrypted.
- Additional data per message, "rarely required".
- `rekey(state)`: a new key without a tag, which the decryption must call at the same place.
- `keygen`, and any key of `KEYBYTES` serves.

## What the binding does

Probed on 2026-12-19, binding 3.0.1, `libsodium_crypto_secretstream_xchacha20poly1305`:

- The state is a resource of the NIF. `push` answers `{State, Ciphertext}`, a new state, and leaves the one it took as it was, so pushing twice from one state answers the same ciphertext twice: the same keystream over two messages.
- `pull` answers `{State, Message, Tag}`, a new state, and leaves the one it took as it was. A ciphertext out of order answers `-1`. One shorter than 17 bytes raises `badarg`.
- `init_pull` raises `badarg` for a header that is not 24 bytes, and answers a state for 24 zero bytes. `init_push` raises `badarg` for a key that is not 32 bytes.
- `push` takes any tag from 0 to 255, and raises `badarg` for one below 0. Pushing after a `FINAL` tag still answers a ciphertext.
- The binding does not check `MESSAGEBYTES_MAX`, 274877906816, and libsodium aborts the node past it.

## The module

Signatures only, with the names the decisions below recommend.

```ernest
// src/libsodium/secret_stream.ern, the namespace Libsodium.SecretStream
export abstract type Key = Key(Bytes)
export abstract type Sealer = Sealer(State)
export abstract type Opener = Opener(State)
export type Tag = Message | Push | Rekey | Final

export let keySize : Int             // 32
export let headerSize : Int          // 24
export let overheadSize : Int        // 17

export fn randomKey() : Key
export fn startSealing(key : Key) : #(Sealer, Bytes)
export fn seal(sealer : Sealer, message : Bytes, additionalData : Bytes, tag : Tag) : #(Sealer, Bytes)
export fn rekeySealer(sealer : Sealer) : Sealer
export fn startOpening(header : Bytes, key : Key) : Option(Opener)
export fn open(opener : Opener, ciphertext : Bytes, additionalData : Bytes) : Option(#(Opener, Bytes, Tag))
export fn rekeyOpener(opener : Opener) : Opener

export fn keyFromBytes(bytes : Bytes) : Option(Key)
export fn keyToBytes(key : Key) : Bytes
```

`startSealing` answers a sealer and the header. `seal` answers the sealer for the next message and the ciphertext, `overheadSize` bytes longer than the message. A `Tag` has equality by its structure, since Ernest takes `derives equality` on an abstract type alone, corrected at the build. `open` answers the opener for the next ciphertext, the message and its tag, and `None` for a ciphertext that does not open there, whatever its length, and for one whose tag is none of the four. `startOpening` answers `None` for a header that is not `headerSize` bytes.

## The decisions

1. **The module is `Libsodium.SecretStream`**, for `crypto_secretstream` spelled out, in `src/libsodium/secret_stream.ern`. Recommended, as `SecretBox` is named for `crypto_secretbox`. The alternative is the page's title, `EncryptedStream`.
2. **A sealer seals one message, which the page states and nothing checks.** `seal` answers the next sealer, and a program that seals twice from one sealer repeats the keystream over two messages, as a nonce sealed twice does. Recommended: box and secret box answer a reused nonce the same way, and a type that cannot be reused would take a process for every stream, which a program then must stop. The alternative is that process: `startSealing` spawns one that holds the state, and `seal` asks it, so no sealer is ever reused.
3. **The names `startSealing`, `seal`, `startOpening` and `open`, and the types `Sealer` and `Opener`.** Recommended: `seal` and `open` are the library's verbs, a sealer and an opener are what holds each end, and a stream's state reads as `let #(sealer, ciphertext) = SecretStream.seal(sealer, …)`, as the style guide binds a value again under its name. The alternatives are libsodium's `initPush`, `push`, `initPull` and `pull`, and one type `State` for both ends.
4. **A tag is a type of four constructors**, `Message`, `Push`, `Rekey` and `Final`. Recommended: the binding takes any number up to 255, and libsodium documents four, so a type admits only those (principle 1). `open` answers `None` for a ciphertext whose tag is another, which only another program's sealing writes. The alternative is the tag as an `Int`.
5. **Additional data is always an argument**, `<<>>` where there is none. Recommended: one way to seal (principle 2), as libsodium's C function takes it, `NULL` aside. The alternative is a second `seal` and `open` without it.
6. **The limit of a message is checked before the binding.** `seal` faults for a message longer than 274877906816 bytes, and `open` answers `None` for a ciphertext longer than that and `overheadSize`, since past it libsodium aborts the node (principle 3). Recommended: report §7.4 faults for an argument outside the domain where the result has no room, and an `Option` has room.
7. **What the module binds**: the key, both ends with their rekeying, the four tags and the constants. Left: `messagebytes_max`, which the check states, `statebytes`, and the tags' numbers, which name the C interface. Recommended, as the package's scope says.
