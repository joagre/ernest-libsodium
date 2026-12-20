# Helpers

Status: drafted on 2026-12-19, and its six decisions taken as recommended with the user on 2026-12-20, for milestone 6, both its items. With its decisions taken, the modules enter `design.md` as one section, with their tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, named for the page, and the library binds what libsodium's documentation documents.

## What libsodium documents

Three pages, read on 2026-12-19.

*Helpers*, each function in constant time for a given size:

- `sodium_memcmp(a, b, len)`: `0` where the bytes match, for secret data such as a key or a tag; "not a lexicographic comparator".
- `sodium_bin2hex` and `sodium_hex2bin(…, ignore, …)`, which skips the characters `ignore` names, such as `": "`.
- `sodium_bin2base64(…, variant)` and `sodium_base642bin(…, ignore, …, variant)`, in four variants: original, original without padding, URL-safe, URL-safe without padding. "Bindings are encouraged to define specialized encoding/decoding functions."
- Little-endian unsigned numbers of any length: `sodium_increment`, "to increment nonces", `sodium_add` and `sodium_sub` modulo 2^(8 × len), `sodium_compare`, "to prevent replay attacks", and `sodium_is_zero`.
- `sodium_stackzero`.

*Padding*: `sodium_pad(…, blocksize, …)` and `sodium_unpad`, ISO/IEC 7816-4, to hide a message's length. Pad before encrypting, unpad after decrypting.

*Secure memory*: `sodium_memzero`, `sodium_mlock`, `sodium_malloc` and their kin.

The binding's `libsodium_version` beyond the version string, `libsodium_runtime`'s processor features and `libsodium_crypto_verify_16`, `_32` and `_64` are in none of libsodium's pages.

## What the binding does

Probed on 2026-12-19, binding 3.0.1, `libsodium_utils`:

- `memcmp` raises `badarg` for two lengths, and answers `0` for two empty ones. `add`, `sub` and `compare` raise `badarg` for two lengths too.
- `hex2bin` takes either case, and answers `-1` for an odd count, another character, or an ignored character it was not told to ignore.
- `bin2base64` and `base642bin` take the four variants as atoms, and `base642bin` answers `-1` for the text of another variant.
- `increment` and `add` wrap around: `<<255, 255>>` and one more is `<<0, 0>>`.
- `pad` raises `badarg` for a block size of 0, and always adds at least one byte: four bytes padded to 4 are 8. `unpad` answers `-1` for bytes that are not padded to that block size.
- The binding has no `stackzero` and nothing of *Secure memory*.

## The modules

```ernest
// src/libsodium/helpers.ern, the namespace Libsodium.Helpers
export type Base64 = Original | OriginalNoPadding | UrlSafe | UrlSafeNoPadding

export fn areEqual(first : Bytes, second : Bytes) : Bool
export fn toHex(bytes : Bytes) : String
export fn fromHex(text : String, ignore : String) : Option(Bytes)
export fn toBase64(bytes : Bytes, variant : Base64) : String
export fn fromBase64(text : String, variant : Base64, ignore : String) : Option(Bytes)
export fn increment(number : Bytes) : Bytes
export fn add(first : Bytes, second : Bytes) : Option(Bytes)
export fn subtract(first : Bytes, second : Bytes) : Option(Bytes)
export fn compareNumbers(first : Bytes, second : Bytes) : Option(Ordering)
export fn isZero(number : Bytes) : Bool

// src/libsodium/padding.ern, the namespace Libsodium.Padding
export fn pad(message : Bytes, blockSize : Int) : Option(Bytes)
export fn unpad(padded : Bytes, blockSize : Int) : Option(Bytes)
```

A `Base64` has equality by its structure, since Ernest takes `derives equality` on an abstract type alone, corrected at the build. `areEqual` answers `false` for two lengths. `add`, `subtract` and `compareNumbers` answer `None` for two lengths. `pad` and `unpad` answer `None` for a block size below 1, and `unpad` for bytes not padded to the block size.

## The decisions

1. **`Libsodium.Helpers` for the *Helpers* page, and `Libsodium.Padding` for *Padding***, as design §1 names a module for its page. Recommended. The alternative splits the helpers by what they do, `ConstantTime`, `Base64` and the like, which no page names.
2. **The names `areEqual`, `toHex`, `fromHex`, `toBase64`, `fromBase64`, `increment`, `add`, `subtract`, `compareNumbers` and `isZero`.** Recommended by the style guide: a yes-or-no reads as the question; a conversion is named by the other type, as `Bytes.toHex` and `Bytes.fromHex` are; `subtract` spells out `sub`; and `compareNumbers` answers Ernest's `Ordering`, under a name of its own, since the style guide keeps `compare`, a prelude name, to the prelude's meaning; it was first `compare`, and was renamed with the user after the build. The alternatives are libsodium's names, `memcmp`, `bin2hex` and the like.
3. **Hexadecimal is bound, beside Ernest's `Bytes.toHex` and `Bytes.fromHex`.** Recommended: libsodium's runs in constant time for a given size, which a key's encoding needs and Ernest's does not promise, and it skips the characters a program names. The module's page says when each serves. The alternative leaves hexadecimal to Ernest (principle 2).
4. **A Base64 variant is a type of four constructors**, an argument of both functions, and `ignore` is always an argument, `""` where there is none. Recommended: libsodium asks bindings for specialized functions, and a type admits only its four variants (principle 1); one argument keeps one function a direction (principle 2). The alternative is eight functions, one for each variant and direction.
5. **Milestone 6's second item, version and processor features, goes.** Recommended: no page of libsodium's documents the binding's `libsodium_version` beyond `Libsodium.version()`, `libsodium_runtime` or `crypto_verify_*`, as design §1 binds only what a page documents; `Aes256Gcm.isAvailable` answers the one processor feature a page names, and `areEqual` the comparison `crypto_verify_*` makes. The alternative binds them as `Libsodium.Runtime`.
6. **What the modules bind**: the helpers and the padding the binding has. Left: `stackzero` and *Secure memory*, which the binding does not bind, `base64_encoded_len`, which `toBase64` makes needless, and `ip2bin` and `bin2ip`, which IP address encryption uses and leaves, as its fourth decision says. Recommended, as the package's scope says.
