# Scrypt

Status: drafted on 2026-12-20, and its five decisions taken as recommended with the user on 2026-12-20, for milestone 7's third item, its fourth once the curves' modules are three. With its decisions taken, the module enters `design.md` as its own section, with its tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, a salt is an abstract type of its module, and design §8's password hashing is the shape a password's functions take.

## What libsodium documents

One page under *Advanced*, *The Scrypt memory-hard function*, `crypto_pwhash_scryptsalsa208sha256`, read on 2026-12-20:

- "Unless you have specific reasons to use scrypt, you should instead consider the default function, Argon2."
- Key derivation, `crypto_pwhash_scryptsalsa208sha256(out, outlen, passwd, passwdlen, salt, opslimit, memlimit)`, a key of `BYTES_MIN`, 16, to `BYTES_MAX` bytes, `-1` "usually because the operating system refused to allocate the amount of requested memory". A salt of `SALTBYTES`, 32.
- Password storage, `_str` and `_str_verify`, an ASCII text holding the hash, the salt and the limits, and `_str_needs_rehash`.
- Limits between `OPSLIMIT_MIN` and `_MAX` and `MEMLIMIT_MIN` and `_MAX`, with `_INTERACTIVE` and `_SENSITIVE`, and no moderate level.
- The traditional low-level API, `crypto_pwhash_scryptsalsa208sha256_ll(passwd, passwdlen, salt, saltlen, N, r, p, buf, buflen)`.
- "A password whose length is 65 bytes or more is reduced to `SHA-256(password)`."

## What the binding does

Probed on 2026-12-20, binding 3.0.1, `libsodium_crypto_pwhash_scryptsalsa208sha256`:

- The salt is 32 bytes, a hash text 101 bytes and begins `$7$`. Operations run from 32768 to 4294967295, memory from 16 MiB to 64 GiB. Interactive is 524288 over 16 MiB, sensitive 33554432 over 1 GiB. A key is 16 to 137438953440 bytes.
- `str` with limits of 1 and 1 answers a hash: libsodium raises a limit below its minimum to the minimum, unasked.
- `str_verify` and `str_needs_rehash` of a text that is no hash answer `-1`. Deriving 15 bytes answers `-1`.
- `ll` takes a salt of any length, and answers `-1` for an N of 3.

## The module

```ernest
// src/libsodium/scrypt.ern, the namespace Libsodium.Scrypt
export abstract type Salt = Salt(Bytes)
export abstract type Limits = Limits(Int, Int)
export let saltSize : Int            // 32
export let interactive : Limits
export let sensitive : Limits

export fn limits(operations : Int, memory : Int) : Option(Limits)
export fn operations(limits : Limits) : Int
export fn memory(limits : Limits) : Int
export fn hash(password : Bytes, limits : Limits) : String
export fn matches(hash : String, password : Bytes) : Bool
export fn needsRehash(hash : String, limits : Limits) : Bool
export fn randomSalt() : Salt
export fn deriveKey(password : Bytes, salt : Salt, limits : Limits, size : Int) : Option(Bytes)
export fn deriveKeyWithParameters(password : Bytes, salt : Bytes, cost : Int, blockSize : Int,
                                  parallelism : Int, size : Int) : Option(Bytes)
export fn saltFromBytes(bytes : Bytes) : Option(Salt)
export fn saltToBytes(salt : Salt) : Bytes
```

`limits` answers `None` outside libsodium's ranges, and `deriveKey` for a size outside 16 to 137438953440. `deriveKeyWithParameters` answers `None` for parameters scrypt refuses, which the design lists from libsodium's source. `hash`, `deriveKey` and `deriveKeyWithParameters` fault where the host refuses the memory.

## The decisions

1. **`Libsodium.Scrypt` has `PasswordHash`'s functions and names**, `hash`, `matches`, `needsRehash`, `deriveKey`, `limits` and the levels, with types of its own. Recommended (principle 1): a program that moves between the two meets the same shape, and a `PasswordHash.Limits` is Argon2's, whose ranges differ. The alternative shares `PasswordHash`'s types.
2. **`limits` refuses a count below libsodium's minimum**, which libsodium would raise unasked. Recommended, as design §8 refuses one and the library accepts no input silently. The alternative states the raising.
3. **Scrypt has `interactive` and `sensitive` alone**, as libsodium does. Recommended: a moderate level would be the library's own choice of limits.
4. **The low-level API is bound as `deriveKeyWithParameters`**, scrypt's N, r and p named `cost`, `blockSize` and `parallelism` as RFC 7914 names them, with a salt of any length. Recommended: the page documents it, and a program that must match another implementation's key, or RFC 7914's test vectors, has no other way. The alternative leaves it.
5. **What the module binds**: the page whole. Left: `strbytes` and `strprefix`, which `hash` makes needless, `passwd_min` and `passwd_max`, a range no program meets, and `bytes_min`, `bytes_max`, `opslimit_*` and `memlimit_*`, which the `None` states. Recommended, as the package's scope says.
