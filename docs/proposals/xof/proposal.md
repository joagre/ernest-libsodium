# Extendable output

Status: drafted on 2026-12-19, and its four decisions taken as recommended with the user the same day, for milestone 5's last item. With its decisions taken, the modules enter `design.md` as one section, with their tests.

What the earlier sections decided holds here unchanged: a page binding several functions of one shape binds a module for each, a constant is a size, a message given a piece at a time is `Parts`, and a count below 0 is 0.

## What libsodium documents

One page, *Extendable output functions*, read on 2026-12-19:

- Four functions whose output has any length the program asks: SHAKE128 and SHAKE256 of FIPS 202, and TurboSHAKE128 and TurboSHAKE256 of RFC 9861, twice as fast. "TurboSHAKE128 is the recommended choice for most applications."
- A single call, `crypto_xof_*(out, outlen, in, inlen)`, and a multi-part API: `init`, `update` to absorb, then `squeeze` "repeatedly to produce output", and "the concatenation of all squeezed outputs is identical to squeezing the total length at once". After squeezing begins, nothing more is absorbed.
- `init_with_domain(domain)`, a domain separator from 0x01 to 0x7F, for outputs unrelated to the standard ones.
- Uses: a hash, key derivation, a deterministic generator, domain-separated hashing.

## What the binding does

Probed on 2026-12-19, binding 3.0.1, the four `libsodium_crypto_xof_*`:

- The single call answers the size asked, none for 0. `squeeze` answers `{State, Output}`, a new state, and leaves the one it took as it was; two squeezes of 10 bytes are one of 20.
- `update` after a squeeze answers `-1`.
- `init_with_domain` takes 0 and 128, which libsodium's page refuses.

## The modules

```ernest
// src/libsodium/turbo_shake128.ern, the namespace Libsodium.TurboShake128, and
// TurboShake256, Shake128 and Shake256 the same
export abstract type Parts = Parts(State)

export fn hash(message : Bytes, size : Int) : Bytes
export fn startParts() : Parts
export fn startPartsInDomain(domain : Int) : Option(Parts)
export fn addPart(parts : Parts, part : Bytes) : Parts
export fn hashParts(parts : Parts, size : Int) : Bytes
```

A size below 0 is 0. `startPartsInDomain` answers `None` for a domain outside 1 to 127. `hash` and `hashParts` fault where the host refuses the memory for the size, as `RandomBytes.draw` does.

## The decisions

1. **A module for each function**: `TurboShake128`, `TurboShake256`, `Shake128` and `Shake256`. Recommended, as the HMACs are named.
2. **The output is asked once, `hashParts(parts, size)`.** Recommended: libsodium's squeezes in turn answer what one squeeze of their total does, and `hashParts` leaves its parts as they were, so a program that wants more asks again for the larger size; one function serves (principles 2 and 5). The alternative binds `squeeze` with a second type for the state that squeezes, which answers the next part of the output at each call.
3. **The domain is checked against the page**: `startPartsInDomain` answers `None` outside 1 to 127, where the binding takes 0 and 128 (principle 1). Recommended.
4. **What the modules bind**: the single call, parts and their domain. Left: `blockbytes`, `statebytes` and `domain_standard`, which name the C interface. Recommended, as the package's scope says.
