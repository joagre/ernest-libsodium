# Random data

Status: drafted on 2026-12-19, for milestone 2's last item, and its four decisions taken as recommended with the user the same day. Once they are decided, the module enters `design.md` as its own section, with its tests, and `Box`, `SecretBox` and `PasswordHash` draw through it.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, named for its functions' prefix and spelled out, and a constant is a size.

## What libsodium documents

One page, *Generating random data*, read on 2026-12-19:

- Unpredictable data "suitable for creating secret keys", from the operating system: `getrandom` on Linux.
- `randombytes_random`, a number from 0 to 2^32 − 1, and `randombytes_uniform(upper_bound)`, a number from 0 to below the bound, uniform "even when `upper_bound` is not a power of 2". A bound below 2 leaves only 0.
- `randombytes_buf`, bytes of a given count.
- `randombytes_buf_deterministic`, bytes from a seed of `SEEDBYTES`, "the same sequence" for a seed, up to 2^38 bytes, "mainly useful for writing tests".
- `randombytes_close`, which "is almost never required", and `randombytes_stir`, which the default generator does not need.
- "If this is used in an application inside a VM, and the VM is snapshotted and restored, then the above functions may produce the same output."

## What the binding does

Probed on 2026-12-19, binding 3.0.1, `libsodium_randombytes`:

- The generator is `sysrandom`, the operating system's.
- `buf(0)` answers no bytes. `buf` raises `badarg` for a negative count. 64 MiB took 221 ms here. The binding moves a draw past a threshold to a dirty scheduler.
- `uniform` answers 0 for the bounds 0 and 1, and raises `badarg` for a bound below 0 or above 2^32 − 1. Over 30,000 draws below 3, each number came about 10,000 times.
- `buf_deterministic` raises `badarg` for a seed that is not 32 bytes. A seed's bytes are one stream: 16 bytes are the first 16 of 40.
- `buf_deterministic` does not check libsodium's limit of 2^38 bytes. Past it, libsodium calls `sodium_misuse`, which aborts the node wherever the host grants the memory first.
- The binding also has `close`, `stir`, `set_implementation`, which swaps the generator for the whole node, `implementation_name`, and `randombytes/1`, which is `buf` under another name.

## The module

Signatures only, with the names the decisions below recommend.

```ernest
// src/libsodium/random_bytes.ern, the namespace Libsodium.RandomBytes
export let seedSize : Int            // 32

export fn draw(count : Int) : Bytes
export fn drawInt(bound : Int) : Int
export fn bytesFromSeed(seed : Bytes, count : Int) : Option(Bytes)
```

`draw` answers `count` bytes drawn at random, and a count below 0 is 0, as report §7.4 has every count. `drawInt` answers a number from 0 to below the bound, for a bound from 1 to 2^32, through `randombytes_random` at 2^32 and `randombytes_uniform` below. A bound outside faults, as `Random.nextInt` faults below 1. `bytesFromSeed` answers the first `count` bytes of the seed's stream, and `None` for a seed that is not `seedSize` bytes or a count above 2^38. The shim checks both before the call, so no count reaches libsodium's abort. `draw` and `bytesFromSeed` fault where the host refuses the memory, as §7.4 has a limit of the host met by the process's own work fault.

`Box.randomNonce`, `SecretBox.randomNonce` and `PasswordHash.randomSalt` call `draw`, and their private draws go. Corrected before the build: `SecretBox.randomKey` stays on libsodium's `keygen`, which draws its own bytes, as design §9 has it.

## The decisions

1. **The module is `Libsodium.RandomBytes`**, for libsodium's `randombytes` and its page *Generating random data*. Its file is `src/libsodium/random_bytes.ern`. Recommended: `Libsodium.Random` would share its last name with Ernest's `Random`. A module under `Libsodium` that writes `Random` would then reach this one without a word, as report §4.2 has the nearer module win, and a reader of both would take one for the other (principle 1).
2. **The names `draw`, `drawInt` and `bytesFromSeed`.** Recommended by the style guide: drawing is an action, so a verb, and the library's pages already say a nonce or a salt is "drawn at random". `drawInt` takes a bound as Ernest's `Random.nextInt` does, and covers both of libsodium's numbers in one function (principle 2). `bytesFromSeed` makes something from a seed, as `Box.keyPairFromSeed` does. The alternatives are libsodium's `buf`, `random`, `uniform` and `buf_deterministic`, which name the C interface.
3. **A seed is `Bytes`**, checked for its length at the call, as `Box.keyPairFromSeed` takes one. Recommended: a seed here makes test data, and plays no role a type would keep apart from another. The alternative is an abstract `Seed` with its conversions, whose name Ernest's `Random.Seed` also bears.
4. **What the module binds**: the three functions and the seed's size. Left:
   - `close` and `stir`, which libsodium's page calls almost never required, and not required with the default generator;
   - `set_implementation`, which swaps the generator for the whole node, and which the page leaves to C;
   - `implementation_name`, which the page does not name;
   - `randombytes/1`, which is `buf` under another name.

   Recommended, as the package's scope says.
