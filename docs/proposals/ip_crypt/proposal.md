# IP address encryption

Status: drafted on 2026-12-19, and its four decisions taken as recommended with the user the same day, for milestone 4's fourth item. With its decisions taken, the modules enter `design.md` as one section, with their tests.

What the earlier sections decided holds here unchanged: a key is an abstract type of its module, and a constant is a size.

## What libsodium documents

One page, *IP address encryption*, `crypto_ipcrypt`, read on 2026-12-19:

- Reversible encryption of IPv4 and IPv6 addresses, for logs, rate limiting, analytics and shared data.
- Four variants, each with its own `keygen`:

  | Variant | Key | Output | Property |
  |---|---|---|---|
  | deterministic | 16 | 16 | the same address gives the same output, itself an address |
  | ND, non-deterministic | 16 | 24 | another output at each call, from a random tweak of 8 bytes |
  | NDX, extended non-deterministic | 32 | 32 | the same, from a tweak of 16 bytes, for billions of encryptions |
  | PFX, prefix-preserving | 32 | 16 | addresses sharing a prefix share an encrypted prefix, and an IPv4 address stays IPv4 |
- Every variant works on 16 bytes, an IPv4 address as its IPv4-mapped IPv6 address. `sodium_ip2bin` and `sodium_bin2ip` convert between text and those bytes; `ip2bin` takes an IPv6 zone and drops it.

## What the binding does

Probed on 2026-12-19, binding 3.0.1, `libsodium_crypto_ipcrypt` and `libsodium_utils`:

- Each variant has the sizes above. `encrypt` raises `badarg` for an address that is not 16 bytes. The ND and NDX encryptions draw their tweak themselves; a second function of each takes the tweak.
- A decryption of ND or NDX output never fails: 24 or 32 bytes of anything answer an address.
- `ip2bin` answers `-1` for a host's name and for a trailing space, and takes `192.0.2.07` as `192.0.2.7` and `fe80::1%eth0` as `fe80::1`. Ernest's `Tcp.ipAddress` refuses both.
- `bin2ip` writes an IPv6 address in lower case with its longest run of zero groups as `::`, and an IPv4-mapped address as dotted IPv4, `192.0.2.1`.

## The modules

One module for each variant, under the namespace `Libsodium.IpCrypt`, each the same shape:

```ernest
// src/libsodium/ip_crypt/deterministic.ern, the namespace Libsodium.IpCrypt.Deterministic,
// and PrefixPreserving the same
export abstract type Key = Key(Bytes)
export let keySize : Int             // 16, and 32 for PrefixPreserving

export fn randomKey() : Key
export fn encrypt(address : String, key : Key) : Option(String)
export fn decrypt(address : String, key : Key) : Option(String)
export fn keyFromBytes(bytes : Bytes) : Option(Key)
export fn keyToBytes(key : Key) : Bytes

// src/libsodium/ip_crypt/non_deterministic.ern, the namespace
// Libsodium.IpCrypt.NonDeterministic, and ExtendedNonDeterministic the same
export abstract type Key = Key(Bytes)
export let keySize : Int             // 16, and 32 for ExtendedNonDeterministic
export let ciphertextSize : Int      // 24, and 32 for ExtendedNonDeterministic

export fn randomKey() : Key
export fn encrypt(address : String, key : Key) : Option(Bytes)
export fn decrypt(ciphertext : Bytes, key : Key) : Option(String)
export fn keyFromBytes(bytes : Bytes) : Option(Key)
export fn keyToBytes(key : Key) : Bytes
```

`encrypt` answers `None` for a text that is no IP address, and `decrypt` for a text that is none or for a ciphertext that is not `ciphertextSize` bytes.

## The decisions

1. **A module for each variant under `Libsodium.IpCrypt`**: `Deterministic`, `NonDeterministic`, `ExtendedNonDeterministic` and `PrefixPreserving`, in `src/libsodium/ip_crypt/`. Recommended: each variant has its own key, sizes and output, and a program names the variant it chose at each call, as it names an AEAD construction. `IpCrypt` is the scheme's own name, and the variants spell out libsodium's `nd`, `ndx` and `pfx`. Design §1 gains this as authentication's first decision gains HMAC's. The alternative is one module with four key types and four pairs of functions.
2. **An address is text**, read as Ernest's `Tcp.ipAddress` reads one, and written as libsodium's `sodium_bin2ip` writes it. Recommended: a program holds an address as the text `Tcp.remote` answers or a log holds. Reading through `Tcp.ipAddress` refuses what Ernest refuses everywhere, a zone and a leading zero among them, where libsodium's reader would take them silently (principle 2). Writing through libsodium keeps an IPv4 address IPv4. The ND and NDX outputs are `Bytes`, since they are no address. The alternative takes and answers the 16 bytes, which a program converts itself.
3. **The tweak is drawn by libsodium.** The ND and NDX encryptions draw their own tweak, and the functions that take one are left. Recommended: the page asks for a random tweak, and a tweak chosen by a program gives that program a deterministic encryption it has under another name. The alternative binds the tweak as an argument.
4. **What the modules bind**: the four variants with their keys and constants. Left: `sodium_ip2bin` and `sodium_bin2ip` as functions of their own, which the modules use, and the tweak's functions. Recommended, as the package's scope says.
