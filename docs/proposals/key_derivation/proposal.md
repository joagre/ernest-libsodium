# Key derivation

Status: drafted on 2026-12-19, and its five decisions taken as recommended with the user the same day, for milestone 5's second item. With its decisions taken, the modules enter `design.md` as one section, with their tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, a key is an abstract type of its module, a constant is a size, a page binding several functions of one shape binds a module for each, and a message given a piece at a time is `Parts`. `PasswordHash.deriveKey` names the operation.

## What libsodium documents

Two pages, read on 2026-12-19.

*Key derivation*, `crypto_kdf`, over BLAKE2b:

- Subkeys from one master key of `KEYBYTES`, 32: `derive_from_key(subkey, subkey_len, subkey_id, ctx, key)`. A subkey is 16 to 64 bytes, its id any number up to 2^64 − 1, and the context "an 8-character string describing what the key is going to be used for", such as `UserName`, exactly `CONTEXTBYTES`, 8, long.
- Given a subkey, nobody computes the master key or another subkey. `keygen`.

*HKDF*, `crypto_kdf_hkdf_sha256` and `crypto_kdf_hkdf_sha512`, RFC 5869:

- `extract(salt, ikm)`: a master key, the PRK, of `KEYBYTES`, from any input keying material and an optional salt; also in parts, `extract_init(salt)`, `extract_update` and `extract_final`.
- `expand(out, out_len, ctx, prk)`: a subkey of up to `BYTES_MAX` bytes from a context of any length. "Any pseudorandom key of `KEYBYTES` bytes can serve as `prk`", the shared secret of `crypto_kem` among them. `keygen`.
- HKDF-SHA-256 is "generally recommended"; HKDF-SHA-512 is for compatibility.

## What the binding does

Probed on 2026-12-19, binding 3.0.1, `libsodium_crypto_kdf` and the two `libsodium_crypto_kdf_hkdf_*`:

- `derive_from_key` raises `badarg` for a context that is not 8 bytes, any 8 bytes serving, and for an id below 0 or above 2^64 − 1. It answers `-1` for a size below 16 or above 64.
- HKDF-SHA-256's master key is 32 bytes and its largest subkey 8160; HKDF-SHA-512's are 64 and 16320. `expand` answers no bytes for a size of 0, `-1` above the largest, and raises `badarg` for a master key of another length. `extract` without a salt is `extract` with an empty one. The parts answer what the single call does.

## The modules

```ernest
// src/libsodium/key_derivation.ern, the namespace Libsodium.KeyDerivation
export abstract type Key = Key(Bytes)
export let keySize : Int             // 32
export let contextSize : Int         // 8

export fn randomKey() : Key
export fn deriveKey(key : Key, id : Int, context : String, size : Int) : Option(Bytes)
export fn keyFromBytes(bytes : Bytes) : Option(Key)
export fn keyToBytes(key : Key) : Bytes

// src/libsodium/hkdf_sha256.ern, the namespace Libsodium.HkdfSha256, and HkdfSha512 the same
export abstract type Key = Key(Bytes)
export abstract type Parts = Parts(State)
export let keySize : Int             // 32, and 64 for HkdfSha512
export let maximumSize : Int         // 8160, and 16320 for HkdfSha512

export fn randomKey() : Key
export fn extract(salt : Bytes, material : Bytes) : Key
export fn startParts(salt : Bytes) : Parts
export fn addPart(parts : Parts, part : Bytes) : Parts
export fn extractParts(parts : Parts) : Key
export fn expand(key : Key, context : Bytes, size : Int) : Option(Bytes)
export fn keyFromBytes(bytes : Bytes) : Option(Key)
export fn keyToBytes(key : Key) : Bytes
```

`deriveKey` answers `None` for an id outside 0 to 2^64 − 1, a context whose UTF-8 is not 8 bytes, and a size outside 16 to 64. `expand` answers `None` for a size above `maximumSize`, and a size below 0 is 0.

## The decisions

1. **`Libsodium.KeyDerivation` for `crypto_kdf`, and a module for each HKDF**, `HkdfSha256` and `HkdfSha512`. Recommended, as authentication named its modules. The alternative is one `Hkdf` with the hash as an argument.
2. **A subkey is `Bytes`.** Recommended: a subkey becomes some other module's key, through that module's `keyFromBytes`, and its size is the program's choice. The alternative answers a key type of this module, which the program converts again.
3. **A context is a `String`**, as libsodium's page calls it an 8-character string and its examples are words, `UserName`. Recommended (principle 1). The alternative is `Bytes`, which the binding takes.
4. **`deriveKey(key, id, context, size)`**, the master key first, as `PasswordHash.deriveKey` takes the password first and the size last. Recommended, one name for one operation. The alternative is libsodium's order, the size first.
5. **What the modules bind**: the derivation, HKDF's extraction in one part and in parts, its expansion, and the constants. Left: `bytes_min` and `bytes_max` of `crypto_kdf`, which the `None` states, `primitive`, `statebytes`, and the binding's `libsodium_crypto_kdf_blake2b`, which is `crypto_kdf` under BLAKE2b's name. The page's *Nonce extension*, `crypto_core_hchacha20`, stays with the core functions in milestone 7. Recommended, as the package's scope says.
