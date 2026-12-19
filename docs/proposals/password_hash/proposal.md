# Password hashing

Status: drafted on 2026-12-19, for milestone 2's first item, and its six decisions taken as recommended with the user the same day. Once they are decided, the module enters `design.md` as its own section, with its tests.

What box and secret box decided holds here unchanged: a page of libsodium's documentation is a module, a conversion carries its type's name, a constant is a size, and no key is wiped.

## What libsodium documents

Two pages under *Password hashing*, read on 2026-12-19, and a third under *Advanced*:

- **Password hashing**, the overview: a password and a salt give a key of any size, at a cost in time and memory that slows a guesser. The uses are storing what verifies a password, and deriving a key from one. The `crypto_pwhash` functions use Argon2id, "this can change at any point in time", and every libsodium verifies every earlier hash.
- **The pwhash API**:
  - `crypto_pwhash` derives a key of 16 bytes to 2^32 − 1 from a password and a salt of `SALTBYTES` under `opslimit`, `memlimit` and an algorithm: `ALG_ARGON2ID13`, `ALG_ARGON2I13`, or `ALG_DEFAULT`, "which can change from one version of libsodium to another".
  - `crypto_pwhash_str` hashes a password for storage into an ASCII string that holds the algorithm, the limits and a salt it draws. `crypto_pwhash_str_verify` checks a password against such a string. `crypto_pwhash_str_needs_rehash` says whether a string was hashed under other limits or another algorithm than the default, and answers `-1` for a string that is not a hash, after which "applications may want to compute a correct hash".
  - Three levels of limits: interactive, 64 MiB; moderate, 256 MiB, "about 0.7 seconds"; sensitive, 1024 MiB, "about 3.5 seconds".
  - A key is derived again only under the same algorithm, salt and limits, so "these parameters must be stored for each user"; the page warns against using the constants to verify a password or derive a key.
  - A function answers `-1` "usually because the operating system refused to allocate the amount of requested memory".
  - It advises locking a password's memory with `sodium_mlock`.
- **The Scrypt function**, a page under *Advanced*: "unless you have specific reasons to use scrypt, you should instead consider the default function, Argon2".

## What the binding does

Probed on 2026-12-19, binding 3.0.1, `libsodium_crypto_pwhash`:

- `crypto_pwhash`, `str` and `str_verify` run on a dirty CPU scheduler. Here a derivation took 43 ms at the interactive level, 223 ms at the moderate and 1216 ms at the sensitive, and `str` 35 ms at the interactive.
- `crypto_pwhash` answers `-1` for a key size below 16, limits outside libsodium's range, an unknown algorithm, and memory it cannot have. It raises `badarg` for a salt shorter than 16 bytes or a negative limit. It cuts a longer salt to its first 16 bytes and says nothing.
- `ALG_DEFAULT` is Argon2id 1.3 in 1.0.22, and derives the same key as `ALG_ARGON2ID13`.
- `str_verify` answers `-1` for a wrong password and for a string that is not a hash. It raises `badarg` for a string longer than 128 bytes, or one that holds a zero byte. It verifies an Argon2i string too.
- `str_needs_rehash` answers `0` for a string under the given limits, `1` under other limits, and `-1` for a string that is not a hash. Corrected at the build: it answers `0` for an Argon2i string under the limits it was hashed with, since it compares the limits alone, where this line first said `1`.
- `libsodium_crypto_pwhash_argon2id` and `libsodium_crypto_pwhash_argon2i` bind the same functions with the algorithm fixed, and `libsodium_crypto_pwhash_scryptsalsa208sha256` binds the scrypt page.

## The module

Signatures only, with the names the decisions below recommend.

```ernest
// src/libsodium/password_hash.ern, the namespace Libsodium.PasswordHash
export abstract type Salt = Salt(Bytes)
export abstract type Limits = Limits(operations : Int, memory : Int) // named fields, as the build found Ernest requires

export let saltSize : Int            // 16

export let interactive : Limits      // 2 passes, 64 MiB
export let moderate : Limits         // 3 passes, 256 MiB
export let sensitive : Limits        // 4 passes, 1024 MiB
export fn limits(operations : Int, memory : Int) : Option(Limits)
export fn operations(limits : Limits) : Int
export fn memory(limits : Limits) : Int

export fn hash(password : Bytes, limits : Limits) : String
export fn matches(hash : String, password : Bytes) : Bool
export fn needsRehash(hash : String, limits : Limits) : Bool

export fn randomSalt() : Salt
export fn deriveKey(password : Bytes, salt : Salt, limits : Limits, size : Int) : Option(Bytes)

export fn saltFromBytes(bytes : Bytes) : Option(Salt)
export fn saltToBytes(salt : Salt) : Bytes
```

`limits` answers `None` for a count of passes or of bytes outside libsodium's range. `deriveKey` answers `None` for a size outside 16 to 2^32 − 1, as report §7.4 answers an argument outside a function's domain. `hash` and `deriveKey` fault where libsodium cannot complete, which it does where the host refuses the memory the limits ask, as §7.4 has a limit of the host met by the process's own work fault. The page states each level's cost in time and memory.

## The decisions

1. **The module is `Libsodium.PasswordHash`**, for libsodium's `crypto_pwhash` and its page *Password hashing*. Its file is `src/libsodium/password_hash.ern`. Recommended: Ernest's style guide allows no abbreviation a reader must guess, so the prefix is spelled out where secret box's could stand whole. The alternative is `Libsodium.Pwhash`.
2. **Argon2id alone.** `hash` uses libsodium's default algorithm, Argon2id today. A hash string names its algorithm, and `needsRehash` answers `true` for a hash under an algorithm that is no longer the default. `deriveKey` names Argon2id 1.3 itself, so that a key derived today is derived again under any later libsodium. `matches` accepts an Argon2i string, as libsodium does. Left: Argon2i as a choice, which the page offers beside the default and does not recommend, and the binding's two modules with the algorithm fixed, which add nothing. Scrypt is a page of its own under *Advanced*, so it becomes `Libsodium.Scrypt` among milestone 7's advanced sections. Recommended, as the package's scope and libsodium's index place them. It corrects the plan's item.
3. **The limits are a type, `Limits`.** It has the page's three levels and `limits(operations, memory)`, which checks libsodium's range. `operations` and `memory` give back the two numbers that a program stores beside a derived key. Recommended: a value of the type is in range, so no call answers `Option` for its limits (principle 3), and a program names a level as the page does. The alternative passes two `Int`s to every call, each call answering `Option`.
4. **A salt is a type, `Salt`**, made by `randomSalt` and by `saltFromBytes`, which refuses any length but 16, with `saltToBytes` to store it. It has no equality. Recommended: §4's rule for nonces extends to salts, a type to a role. `saltFromBytes` refuses a salt longer than 16 bytes, which libsodium cuts short silently (principle 3). The alternative takes `Bytes` and checks it at each call.
5. **A password is `Bytes`, and a stored hash a `String`.** Recommended: libsodium hashes bytes, as every message of the library is bytes. A program with a password as text writes `String.toUtf8`, which states the encoding. A hash is the ASCII text a store keeps, and libsodium reads every field from it, so a type of its own would only wrap the text. `matches` answers `false` for a text that is no hash, its shim checking first what the binding refuses with `badarg`, so a stored text never chooses a fault. `needsRehash` answers `true` for one, as libsodium advises. The alternatives are a `String` password, and an abstract `Hash` with its conversions.
6. **The names `hash`, `matches`, `needsRehash` and `deriveKey`.** Recommended by the style guide: a function that does something is a verb, and a yes-or-no reads as the question, `matches(hash, password)`, the stored hash first, as libsodium's `str_verify` takes it. `deriveKey` names what the page calls key derivation. The alternatives are libsodium's `str`, `strVerify` and `strNeedsRehash`, which name the C interface, and `verify`, which reads as an action.
