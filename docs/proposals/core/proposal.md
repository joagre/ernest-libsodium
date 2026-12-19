# The core functions

Status: drafted on 2026-12-20, and its five decisions taken as recommended with the user on 2026-12-20, for milestone 7's eighth item, its ninth once the curves' modules are three. With its decisions taken, the modules enter `design.md` as their sections, with their tests.

What the earlier sections decided holds here unchanged: the library binds what a page of libsodium's documentation documents, a key is an abstract type of its module, and a NIF state of the binding is a private foreign type inside an abstract one.

## What libsodium documents

Two pages, read on 2026-12-20:

- *Key derivation*, its *Nonce extension*: `crypto_core_hchacha20(out, in, k, c)`, a PRF of a key of 32 bytes and an input of 16, answering 32 bytes "indistinguishable from random data", for building a cipher of a long nonce over one of a short nonce, as XChaCha20 is built. "Optionally, a 16-byte constant `c` can be specified to personalize the function to an application", `NULL` for the default.
- *Keccak-f[1600] permutation*, under *Advanced*, `crypto_core_keccak1600`: "a low-level API. For most applications, use the high-level XOF API." `init`, `xor_bytes(state, bytes, offset, length)` and `extract_bytes(state, bytes, offset, length)` over the 200 bytes of the state, with `offset + length <= 200`, `permute_24` and `permute_12`. Constant time.

`crypto_core_hsalsa20`, `crypto_core_salsa20` and `crypto_core_salsa2012` are in none of libsodium's pages.

## What the binding does

Probed on 2026-12-20, binding 3.0.1:

- `libsodium_crypto_core_hchacha20` takes the constant always, and raises `badarg` for one that is not 16 bytes. Under `<<"expand 32-byte k">>`, libsodium's default, it answers the test vector of the XChaCha20 draft, `82413b42…26d3ecdc`.
- `libsodium_crypto_core_keccak1600`: a state is persistent. `xor_bytes` and `extract_bytes` raise `badarg` for an offset below 0 or past the state's 200 bytes; at offset 200 with no bytes, they answer.

## The modules

```ernest
// src/libsodium/h_cha_cha20.ern, the namespace Libsodium.HChaCha20
export abstract type Key = Key(Bytes)
export let keySize : Int             // 32
export let inputSize : Int           // 16
export let constantSize : Int        // 16
export let outputSize : Int          // 32
export fn randomKey() : Key
export fn derive(input : Bytes, key : Key) : Option(Bytes)
export fn deriveWithConstant(input : Bytes, constant : Bytes, key : Key) : Option(Bytes)
export fn keyFromBytes(bytes : Bytes) : Option(Key)
export fn keyToBytes(key : Key) : Bytes

// src/libsodium/keccak1600.ern, the namespace Libsodium.Keccak1600
export abstract type State = State(Permutation)
export let stateSize : Int           // 200
export fn start() : State
export fn absorb(state : State, bytes : Bytes, offset : Int) : Option(State)
export fn extract(state : State, offset : Int, size : Int) : Option(Bytes)
export fn permute(state : State) : State
export fn permuteReduced(state : State) : State
```

`derive` and `deriveWithConstant` answer `None` for an input or a constant of another length. `absorb` and `extract` answer `None` where the bytes would fall outside the state's 200, and `extract` for a size below 0.

## The decisions

1. **`Libsodium.HChaCha20` binds the *Nonce extension***, a module of its own beside `KeyDerivation`, as the log's *Milestone 5 decided* leaves it to milestone 7. Recommended (principle 1): its key and its answer are no derivation key's. The alternative puts `hchacha20` in `KeyDerivation`.
2. **`derive` passes libsodium's default constant**, `"expand 32-byte k"`, which the binding cannot leave out, and `deriveWithConstant` takes one. Recommended: the page's default is the common use, and a test holds that it answers the draft's vector. The alternative takes the constant always.
3. **`Libsodium.Keccak1600` names its functions `start`, `absorb`, `extract`, `permute` and `permuteReduced`.** Recommended: the page's words for absorbing and extracting, and `permute` for the full 24 rounds the page calls "full-strength", `permuteReduced` for the 12 it calls reduced-round. The alternatives are `xorBytes`, `extractBytes`, `permute24` and `permute12`.
4. **`stateSize` is the permutation's 200 bytes**, which bound every offset, and not `statebytes`, 224, the C structure's. Recommended: the 200 is what a program counts against.
5. **What the modules bind**: both pages whole. Left: `crypto_core_hsalsa20`, `crypto_core_salsa20` and `crypto_core_salsa2012`, which no page documents, and so milestone 7's eighth item binds two of its five. Recommended, as design §1 binds what a page documents.
