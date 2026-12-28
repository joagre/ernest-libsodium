# Findings

The full review of commit `88f175c`, under Ernest 0.17.1, as [`full_review.md`](full_review.md) runs it: K, C in two halves (C1 to C25, and C101 to C121), D and S, whose lists stand whole below the lines. A line stands until it is done, dropped, planned or a known issue. S1 to S7, S11, C101, C102 and C107 wait outside the repository for their fixes' commit, as *The findings* there says.

## The user decides

- **C1, S8**: `KeyEncapsulation.publicKeyFromBytes` takes a second encoding of the X25519 part, for which no secret key decapsulates.
- **D13**: the list of modules stands in the README and on the page of `Libsodium`.

## Fixes, code and tests

- **C4**: a test holds X25519's prime, in `Box` and `KeyExchange`.
- **C5**: tests hold the two bounds of `Scrypt.deriveKeyWithParameters`, and its `None` before a size.
- **C103**: a published vector for each AEAD module, which holds the order of nonce and key.
- **C104**: `Authentication` is held to HMAC-SHA-512-256, whose module has published vectors.
- **C105**: a test holds `xorFromBlock` at blocks from 2^32 on, in `ChaCha20`, `Salsa20` and `XChaCha20`.
- **C7, C11, C12, C13, C14, C16, C17**: names, comments and forms in the first half.
- **C109, D18, K7**: the example nonces count from the end `Helpers.increment` counts from.
- **C110, C111, C113, C114**: names and comments in the second half.

## Fixes, sentences

- **C2**: `PasswordHash.deriveKey` faults where the host refuses the memory of the size too: §8 and the page.
- **C6**: `fromHex` runs in constant time for a text of digits alone: §21 and the page.
- **C8, C9, C10**: what `fromBase64` refuses, Ernest's own Base64, and HKDF-SHA-512's page.
- **C112, D8**: *fingerprint* against the glossary. **D9**: a hash another message can share.
- **C116**: a seal and a stream cipher ask the host for memory too: the page of `Libsodium`.
- **D1**: the three ChaCha20-Poly1305 pages take libsodium's limit of 2^48 messages under a key.
- **D2**: the classical public-key pages say that they are not post-quantum secure.
- **D3**: the known issue on `make format` under an old `ern` is false, and goes.
- **D4**: two calls more that end the node stand in [`binding_defects.md`](binding_defects.md).
- **D5**: §1 and the plan name what is left unbound. **D16**: §1 leaves the list of examples to the README.
- **D6, D10**: what the NIF holds, and the terms of libsodium's parts. **D7**: Ristretto255's page. **D11**: the defect form's placeholder.
- **D12, K13**: the shell's `:load`. **D14**: the plan says its milestones once. **D19, D20**: a repeated nonce, and who draws by `draw`.
- **K2**: the README says that `make install` takes no `PREFIX` and no `DESTDIR`. **K4, K5, K6**: its sentences on `Crypto`, on the two copies of the binding and on Erlang.
- **K8, K12, K13**: page sentences. **K9**: which calls run on a dirty scheduler, on the page of `Libsodium`.
- **S9**: the README checks the archive's digest before `ern install`.

## Known issues

- **C106**: the line on the length checks gains `open`'s upper bound, and `Aes256Gcm`'s public functions on a processor with the instructions.

## The release's

- **C3, K1**: `VERSION` ends in `-dev` from the commit after 0.3.0's tag and not before, as the log's *Ernest 0.17.0 and template v0.17.0, v0.17.1 and v0.17.2* says.

## Ernest's

- **K15**, **C19**, **C23 with C119**, and **C121** are read against its tracker and filed. **C24** is its #166, and **S10** its #165.

## Dropped

- **C15**, **C18**, **C108**: the order of `Box.sharedKey`'s arguments is libsodium's, as the review of 2026-12-20 sorted it. Each example reads alone. The AEAD modules keep one shape, and a limit no host reaches costs one comparison.
- **C115**: each `randomKey` calls the function libsodium gives for that key, which is libsodium's to change.
- **C20, C21, C22, C117, C118, K16**: Ernest has answered each, in #13, #49, #98, #99 and #134. **C120, K17**: the report's own rules, §8.4 and §2.1. **K14**: Ernest's #75 and #129 decided the *Since* line.
- **C25, D15**: two cold readers asked where the binding's `ebin` comes from on the page they had open.
- **D17**: the README's sentence is the template's v0.17.1, since the archive does not carry `SECURITY.md`.
- **K3**: a README in the archive cannot hold that archive's digest. **K11**: a published note stands as published, and both of its sections are §30.
- **K10**: decided before, a narrower promise over a function that reads a text's limits.
- **S12**: no call holds a scheduler long by itself.

## The list of K

```text
K, cold reader: `ernest-libsodium` at `88f175c`, built and used under Ernest 0.17.1

No step of the README failed, and no claim of a module page that I could run was broken. The two defects are in the documents. Everything else is clarity, or Ernest's.

## Group 1: defects (each run)

**K1. The checkout calls itself 0.2.0 and is not 0.2.0.**
- Place: `VERSION:1`, `README.md:72`, `CHANGES.md:5`.
- Quote: "`make release` there writes an archive under that release's name with other code, and `make install` enters the build under that release's number."
- What is wrong: the README admits it, but a user who clones `main` as *Building* says and runs `make install` is told `ern install: libsodium 0.2.0 is installed` for code that `CHANGES.md` calls "0.3.0, unreleased". Ernest's guide §9.6 says the commit after a tag puts `-dev` back "so that a build of the checkout never says it is 1.3.0".
- Shown by:
  - `make release` in the clone wrote `build/libsodium-0.2.0.tar.gz` with sha256 `efa8293a…`; the published 0.2.0 is `e3ec1112…`.
  - A project with the README's own `package.conf` (`"ernest": "0.16.0"`) over that archive: `ern unpack` passes, then `ern build src` says `package.conf: written for ern from 0.16.0, and libsodium 0.2.0 from 0.17.0; write "ernest": "0.17.0"`.
  - The published archive under the same `package.conf` builds and runs.
- Fix: `VERSION` reads `0.3.0-dev` from the commit after the tag, and README:72 goes.

**K2. `CHANGES.md` points at README text that is not there.**
- Place: `CHANGES.md:8` and `:9`, both ending "README, *Building*".
- Quote: "`make install` and `make uninstall` refuse a `DESTDIR`, as they refuse a `PREFIX`".
- What is wrong: `grep -n -i "prefix\|destdir\|mask\|077" README.md` finds only line 19's `PrefixPreserving`. The README never says `make install` takes no `PREFIX` or `DESTDIR`; I learned it from make's own line.
- The behavior itself holds: `make install PREFIX=/tmp/x`, `make install DESTDIR=/tmp/x` and `make uninstall DESTDIR=/tmp/x` all stop with "it takes no PREFIX and no DESTDIR". A clone made under `umask 077` installs and runs.
- Fix: one sentence in *Building* on `PREFIX`/`DESTDIR`, or drop the two pointers.

## Group 2: clarity

**K3. The README gives the `package.conf` entry without its digest.**
- Place: `README.md:129`, `"sha256": "<the 64 hexadecimal digits of libsodium-0.2.0.tar.gz.sha256>"`.
- Guide §9.6 says "The package's README gives the entry, with its `url` and its `sha256`, for a reader to copy". I had to download the `.sha256` file: `e3ec11124d3001f6e1b54a8ddf2245c2baf068163d68dd8d36c1a0cee44cc7b7`.
- Fix: write the digest in the entry.

**K4. The `Crypto` paragraph. Read twice.**
- Place: `README.md:89`. "A program that uses the library has no module `Crypto` of its own. Eight of the library's modules name Ernest's `Crypto`…"
- The first sentence reads as a fact and is a rule. The eight are never named, so a reader cannot tell whether their program is touched.
- I ran it: a program with `crypto.ern` that names `Libsodium.Sha256` is refused at build (directory build), or only at run (file-by-file build). One that names only `SecretBox` builds and runs.
- Fix: "must have no module `Crypto`", and name the eight.

**K5. Two copies of the binding. Read twice.**
- Place: `README.md:46`. "lays its `ebin` and `priv` out at the top, `ebin/` and `priv/`, as the archive holds them. The tests take the binding's own … in place of the top ones. `lib/` holds the packages `package.conf` names, and it names none."
- I had to guess what the top copies are for (the archive and `make install`, I think), since every command the README gives uses `--libs-dir <repo>/erl`. There is also no `lib/` in the checkout after `make`.
- Fix: say who reads the top copies, and that `lib/` appears only once a package is named.

**K6. Which Erlang? Guessed.**
- Place: `README.md:48`. "The binding's own README names a C compiler, make and Erlang/OTP 27, and not the autotools."
- The README says what another README says, and not what I need. Ernest 0.17.1 needs OTP 29, and the build worked on 29.
- Fix: "the Erlang/OTP that Ernest runs on builds the binding".

**K7. "The first nonce of a counter" is big-endian; `Helpers.increment` counts little-endian.**
- Place: the top example and *Nonces* of `ChaCha20Poly1305Ietf`, `ChaCha20Poly1305`, `Aes256Gcm`, `ChaCha20`, `ChaCha20Ietf`, `Salsa20`, `Salsa2012`: `nonceFromBytes(<<1:size(96)>>)` (or `size(64)`) beside "`Libsodium.Helpers.increment` answers each later nonce's bytes".
- Ran: `Helpers.increment(<<1:size(96)>>)` is `<<1,0,0,0,0,0,0,0,0,0,0,1>>`, and `compareNumbers` of that against `<<2:size(96)>>` is `Less`. Nonces stay unique, but a reader who orders them as *A nonce kept as a counter* teaches gets a surprise.
- Fix: start the example at `Bytes.repeat(<<0>>, nonceSize)` or `<<1, 0:size(88)>>`.

**K8. "No bytes answer `None`". Read twice.**
- Place: pages `HmacSha256`, `HmacSha512`, `HmacSha512256`, heading `keyFromBytes`.
- It reads as "nothing is refused"; it means the empty bytes are refused.
- Fix: "Empty bytes answer `None`".

**K9. Which calls hold a scheduler? Wanted, not found.**
- `PasswordHash`, `Scrypt` and `RandomBytes` say they run on a dirty scheduler. No other page says what a seal or a hash of a very large message does to the node's other processes.
- Not run: a host with 24 cores hides it.
- Fix: one sentence on the root page.

**K10. No function reads the limits a stored text records. Wanted, not found.**
- Place: page `PasswordHash`, *A text chooses what `matches` spends*: "No function reads the limits a text records".
- A program can only test a text against each limit it remembers using (`examples/password.ern` keeps a list `used`). It cannot accept "anything up to N passes and M bytes", as texts hashed by another system need.
- Fix: a function answering a text's limits, or say that this is deliberate.

**K11. `CHANGES.md` section numbers.**
- Lines 27–56 cite bare "§1, §4, §5…", and only lines 19–20 say "design §21". I had to guess they are the design's.
- Lines 54 and 55 (`HChaCha20`, `Keccak1600`) both end "§30", and one looks wrong. I could not check without opening the design.
- Fix: write "design §n" throughout and check line 55.

**K12. `xorFromBlock` of no bytes past the last block.**
- Place: pages `ChaCha20`, `ChaCha20Ietf`, `XChaCha20`, `Salsa20`, heading `xorFromBlock`.
- Ran: `ChaCha20.xorFromBlock(<<>>, nonce, 2^64, key)` is `Some(<<>>)`, at `2^70` it is `None`. `ChaCha20Ietf` at `2^32` is `Some(<<>>)`. The page counts blocks "from 0" to 2^64 − 1 and is silent here.
- Fix: one clause.

**K13. Smaller sentences read twice.**
- Extendable-output pages, `hashParts`: "asking again with a larger size answers more". It answers the same output from its start, longer; the example shows it, the sentence suggests the next bytes.
- `KeyDerivation`: "in `contextSize`, 8, bytes of UTF-8".
- `Scrypt`, first paragraph: "as libsodium's page advises, whose Argon2id is libsodium's default". "whose" has no clear owner.
- `X25519.sharedSize` beside "The product is no key"; I looked for `productSize`.
- IpCrypt examples: `use Libsodium.IpCrypt.Deterministic` gives `Deterministic.encrypt(…)`, which says nothing of addresses at the call. `use Libsodium.IpCrypt` and `IpCrypt.Deterministic.encrypt` also compile.
- `README.md:86`: the shell command works, but nothing says a module needs `:load Libsodium.SecretBox` first. The shell's own message does.

## Group 3: Ernest's, not the library's

**K14. `ern doc` writes "*Since libsodium 0.1.0.*" on every page.**
- The line names the package, and this package bears the C library's name, so it reads as the C library's version. The root page and `README.md:115` have to explain it, and the web site already writes "For ernest-libsodium 0.2.0".
- Ask: a Since line that cannot be read as the wrapped library's.

**K15. With the library installed, the refusals of `--load-path` and `--libs-dir` do not say "installed".**
- `ern build --load-path <repo>/build main.ern`: "Libsodium is the package libsodium's, which …/lib/ernest/build/package/package.conf names; leave out --load-path …, give libsodium another name, or start the job in a directory that holds a package.conf". "Give libsodium another name" is no remedy for a user of the library.
- `ern run … --libs-dir <repo>/erl`: "…/erl/libsodium, under --libs-dir, and the named package …/build/package/lib/libsodium both hold the application libsodium, and the host loads one". No remedy at all.
- I understood both only because `README.md:117` had warned me.
- Ask: "libsodium is installed; leave out the options, or `ern uninstall libsodium`".

**K16. Constant bytes have no checked literal in hex, so every constant key is an `Option`.**
- My vector programs needed `must(Box.secretKeyFromBytes(must(Bytes.fromHex("7707…2c2a"), "hex")), "alice")` for each key. The guide's `<<0x…:size(256)>>` pads silently when the digits are miscounted.
- The direct spelling is refused: `Option.withDefault(SecretBox.keyFromBytes(bytes), fault("…"))` gives `[never-returns] … never returns, so Option.withDefault is never called`. The help is clear, but every program then writes its own `must`.
- The library's own pages show the same weight: `ShortHash.hash`'s and `HChaCha20.derive`'s examples run a published vector inside an `Option` chain.
- Ask: a bytes literal in hex checked at compile time, or a library `Option` function that faults with a text.

**K17. A string hole takes a name only.**
- `Io.println("sha256 \{Bytes.toHex(bytes)}")` gives `[malformed-hole] \{ needs a name, or a field of one`. Each printed line of my programs needed a `let` first. The message and the guide §2.1 are clear; it is one line more each time.

No page of the installation was opaque, and I met no defect of the toolchain.

## What I ran

- **Build routes:** clone at `88f175c`; `make` (45 s, the expected warnings); `make lib`, `test` (926 + 61 cases, 0 failed), `examples`, `doc`, `format`, `release`, `install`, `uninstall`, `clean`; `ERN=… make`; `man -M build/man`; `man` of an installed page.
- **Using it:** the four commands of *Using it*, and their refusal while installed; a program with no `package.conf` after `make install`; `ern install` and `ern uninstall` of the published archive and of my own; `ern unpack` in a project with each; the unpacked archive's `make`, an example by hand, and `man -M docs/man`.
- **Checks on claims:** `make release` refuses a changed file and an untracked file under `src`; the README's links answer; the NIF asks at most `GLIBC_2.33`.
- **Programs:** 52 of the 53 modules called (not `Aegis128L`, which only `make test` exercised), under `<scratch>/K/prog/`.
  - 139 lines of hashes and MACs identical to Python's `hashlib` and `hmac`.
  - 80 lines identical to a Python reference I wrote and checked against RFC vectors: X25519, box, secret box, sealed box, key exchange, Ed25519 and Ed25519ph, SipHash, key derivation, HKDF, six stream ciphers, three AEADs, Poly1305, HChaCha20, seeded random bytes, scrypt.
  - Published vectors: NIST AES-256-GCM cases 13, 14 and 16; ipcrypt deterministic and prefix-preserving; TurboSHAKE; ristretto255 and edwards25519 base points.
- **Edges, all as the pages say:**
  - sizes, empty bytes and `None`;
  - low-order and second encodings of public keys, a point of order 2L, a signature with S + L;
  - a sealer sealed twice, an opener reused, tags outside the four (ciphertexts crafted in Python);
  - NUL inside stored password texts;
  - every "host refuses the memory" fault, under `ulimit -v`;
  - the two faults without the binding's `ebin` or its NIF;
  - the compiler's refusal to carry a `Parts` to a peer.

## What I did not get to

- `make` under an older `ern` (`README.md:70`). My command for it also named `make install` against an installation outside my directory and was blocked; I did not retry, so the claim is unverified.
- The `sudo` lines.
- A processor without AES, and a machine the archive's NIF does not serve.
- Messages past a construction's largest size.
- The constant-time and dirty-scheduler claims.
- A second node.
```

## The list of C, first half

```text
Reader C, first half, at 88f175c, in the clone <scratch>/C1 with ern 0.17.1. Paths are relative to the clone. "Ran" means I ran it here. Every mutation was put back; tracked files are clean.

**No finding is a HOLE.** The binding calls I checked (declared type, argument order, bounds, -1 answers, sodium_misuse) are right, apart from what docs/binding_defects.md already lists.

## Defects

**C1. `KeyEncapsulation.publicKeyFromBytes` takes a public key that no secret key decapsulates for.**
- Place: src/libsodium/key_encapsulation.ern:257-266, `| None -> Some(PublicKey(bytes))`; design §12 is silent.
- X-Wing hashes the X25519 part's bytes into the key, and `decapsulate` hashes the canonical ones. A pair's key with its highest bit set is therefore taken, and the recipient gets another key.
- Ran: I set bit 255 of a pair's public key. It was taken, was not equal to the pair's key, and `decapsulate` answered a key that is not the sender's. `Box.publicKeyFromBytes` refuses the same 32 bytes. By the same reading a number of 2^255 − 19 or more does this too; I did not run that one.
- Fix: also ask `Box.publicKeyFromBytes` of the last 32 bytes, or say it on the page and in §12. The user decides which.

**C2. `PasswordHash.deriveKey` has a fault that neither its page nor the design states.**
- Place: src/libsodium/password_hash.ern:382-387 and design §8 (docs/design.md:61), "fault where the host refuses the memory the limits ask".
- `size` goes to 4294967295, and a refusal of that memory raises another cause. `Scrypt.deriveKey` and §25 state their own such fault.
- Ran: `deriveKey(<<1>>, salt, interactive, 4_294_967_295)` under `ulimit -v 8000000`. It faulted with `foreign function libsodium_crypto_pwhash:crypto_pwhash/6 raised error:{error,{...crypto_pwhash.c",330},"Can't allocate memory"}`.
- Fix: copy Scrypt's sentence to the page, and add "or the size" to §8.

**C3. `VERSION` says the checkout is the release.**
- Place: VERSION:1, `0.2.0`, while CHANGES.md heads `0.3.0, unreleased`. docs/release.md:32 has the commit after the tag set `-dev`. README.md:72 describes the opposite, "`VERSION` still names the last release".
- Ran: `make release` here refused nothing. It wrote libsodium-0.2.0.tar.gz with a package.conf that names 0.17.0. I removed it.
- Fix: set `VERSION` to `0.3.0-dev` and mend README:72.

**C4. The tests pass with X25519's prime wrong.**
- Place: src/libsodium/box.ern:472 `fieldPrime`; tests at box.ern:812 and key_exchange.ern:493.
- They try p, which encodes 0 and which the low-order probe refuses anyway, and 2^255 − 1. Nothing between is tried.
- Ran: with `fieldPrime = 2^255 - 1`, the tests of box, key_exchange and x25519 all pass, and p+2 to p+17 would be taken.
- Fix: add `publicKeyFromBytes(<<239, ones:bytes, 127>>)`, None, to both tests. Ran: both then fail on the mutant and pass on the code.

**C5. The tests of `Scrypt.deriveKeyWithParameters` leave two bounds and one promise unheld.**
- Place: src/libsodium/scrypt.ern:506 `maximumCost`, :508 `maximumBlocks`, and §25's "`None`, whatever the size"; test at :600.
- Ran, each passing all 29 cases: `maximumCost` lowered to 1048576; `maximumBlocks` lowered to 1000; a size below 1 answered `Some(<<>>)` before the parameters are checked. Raising either bound does fail.
- Fix: use size 0, which allocates nothing. Ran on the code: N = 2147483648 gives `Some(<<>>)`, r × p = 1073741823 gives `Some(<<>>)`, and N = 3 gives `None`.

**C6. `fromHex` does not run "in a time that depends on the size alone".**
- Place: src/libsodium/helpers.ern:16-18 and :140-141; design §21, "Both run in constant time for a given size".
- libsodium stops at the first character it does not read.
- Ran: 50 calls on 2,000,000 characters took 177 ms for all digits, 2 ms with `zz` first, and 149 ms with `zz` last.
- Fix: promise it for a text of digits alone, in both places. `toHex` keeps the promise.

**C7. A test's name and comment say the opposite of what it holds.**
- Place: src/libsodium/signature.ern:580-584, "and not as one part, detached or combined" and "a single part does not".
- The test expects `verifiesParts(signature, partsOf([whole]), ...)` to be `true`. What does not verify is the detached or combined form.
- Fix: "signParts and verifiesParts round-trip, and a signature in parts is no detached one".

## Clarity

**C8.** helpers.ern:197-200 lists what `fromBase64` refuses and omits two cases: leftover bits that are not zero (`Zh==`) and one character over (`Z` without padding). Ran: both answer `None`. Fix: name them.

**C9.** helpers.ern:21-24 names no second way for Base64, where :18 names Ernest's `Bytes.toHex`. Ernest ships `Base64.encode` and `decode` (report G.8). Fix: one sentence.

**C10.** hkdf_sha512.ern:7, "libsodium binds it for such protocols": libsodium provides it; this library binds. Fix: "has it".

**C11.** scrypt.ern:334-343 `isHashText` is five clauses over byte positions. The prefix clause is redundant: ran, removing it fails no test, since libsodium checks the prefix itself. Ran, all 29 cases pass with one pattern: `<<36, 55, 36, setting:bytes-size(54), 36, rest:bytes-size(43)>> -> List.all(Bytes.toList(<<setting:bytes, rest:bytes>>), isEncoding)`. `dollar` then goes.

**C12.** `Some(key) -> Some(key) | None -> fault(...)` rebuilds what it matched, at 3 sites: password_hash.ern:412, scrypt.ern:430 and :494. Fix: `None -> fault(...) | key -> key`; ran on password_hash. box.ern:461-464 is an `Option.map(..., fn(_) = PublicKey(bytes))`, as KeyExchange writes it; ran.

**C13.** scrypt.ern:485-498: the nested `if ... else match ... else None` hides which `if` the last `else` serves. Fix: answer `None` for refused parameters first.

**C14.** box.ern:483 and :505 name the parameter `key`. The same functions in Signature, KeyExchange, KeyEncapsulation and MlKem768 (8 sites) say `publicKey` and `secretKey`. Fix: follow them.

**C15.** `Box.sharedKey(peer, secretKey)` (box.ern:348) takes the public key first, while `KeyExchange.clientSessionKeys` and `serverSessionKeys` and `X25519.multiply` take the secret key first. The types catch a swap. The names are published, so this is the user's call.

**C16.** One number is written several ways:
- 2^32 − 1 is `4_294_967_295` at password_hash.ern:246 and scrypt.ern:255, and `0xFFFF_FFFF` at password_hash.ern:430.
- 2^64 − 1 is `Int.shiftLeft(1, 64) - 1` at padding.ern:83 and `0xFFFF_FFFF_FFFF_FFFF` at key_derivation.ern:163.
- A one followed by zeros is `0:size(248)` at ed25519.ern:255 and `Bytes.repeat(<<0>>, 31)` elsewhere in that file and in ristretto255.ern.

**C17.** Small ones:
- `sessionKey` (key_exchange.ern:286) and `secretBoxKey` (key_encapsulation.ern:235) have no comment, where ml_kem768.ern:253 has one.
- random_bytes.ern:205, "each in time", says nothing the test holds.
- random_bytes.ern:65-66 names 3 modules whose nonces and salts come from `draw`; Scrypt's do too, among others.
- One test helper has two names, `withHighestBit` (box.ern:829, key_exchange.ern:510) and `topBitSet` (x25519.ern:223).

**C18.** The seven programs of examples/ each repeat `checked`, `outputPath` and `write`, about 30 of their 74 to 132 lines, differing in the program's name alone. The Makefile lets a module stand in a directory under examples/. Fix: share them, or keep them so that each file reads alone.

## Ernest's, not the library's

Counts are for my modules, then for all of src/.

**C19. `Foreign` reads no tuple from a term.**
- secret_stream.ern:479-485 goes through `erlang:tuple_to_list/1` and `erlang:list_to_tuple/1`.
- key_encapsulation.ern:259 and `MlKem768.publicKeyFromBytes` take a key on any answer that is not an integer, since they cannot ask for the pair.
- Ask: a tuple reader beside `Foreign.toList`.

**C20. "A value or -1" has no declared form.** 30 / 42 `foreign fn`s declare `Foreign.Term` and read it by hand.

**C21. No function takes an `Option`'s value or faults with a cause.** `match ... { Some(x) -> x | None -> fault("...") }` stands at 21 / 43 sites.

**C22. No visibility between a library's own modules.**
- `SecretBox.keyFromBytes` is unwrapped with an impossible `None` at 3 sites: key_exchange.ern:289, key_encapsulation.ern:238, ml_kem768.ern:258.
- Test helpers are copied, since sharing them would export them. Over all of src/: `forged` 18 times, `bytesOf` 18, `counting` 4.

**C23. Opening an abstract argument names it twice.** `PublicKey(bytes) as publicKey : PublicKey` stands at 132 / 299 parameters.

**C24. A bitstring pattern takes no text literal.** `<<"$7$", ...>>` is refused with "an `int` segment: expected Int, found String" and no help line, so the prefix is written as octets. I tried the plain literal only, with no specifier.

**C25. The paragraph on the binding's `ebin` stands on 52 of 53 module pages.** I found no way to say it once for a package, and did not search the report for one.

## What I did

**Read whole:** libsodium.ern and my 19 modules; the seven examples; package.conf, .gitmodules, VERSION; the five Makefile variables; docs/design.md, binding_defects.md, known_issues.md; report §0 and E.0, and guide/style.md. In C, the NIFs and libsodium code behind my modules' calls. The exceptions are kx, ristretto255 and scrypt's `ll`, where I read parts, and ML-KEM's reference code, where I only searched for its failure returns.

**Checked and found right:**
- By reading and by tests: both public-key checks (but C4), `matches` and `needsRehash` of both hash modules, `Signature.publicKey` and `seed`, `Ed25519.add` and `subtract`, `fromHex`, `fromBase64`, `Padding`'s bounds.
- Ran: `pad` at 24 block sizes from 2^38 to 2^64 − 1 faults as its page says. Both causes on `Libsodium`'s page hold, without `ebin` and without the NIF.
- No export is newer than 0.1.0, so no `since` is missing.

**Ran:** each module's tests; `make release`, which passed `make test` within it; the seven examples from the checkout; two of them from an unpacked archive by their header's commands.

**Broke to test the tests:** about 50 mutations.
- They covered bounds, length checks, constants, argument order and tag numbers in box, sealed_box, password_hash, scrypt, random_bytes, signature, key_exchange, key_encapsulation, ml_kem768, ed25519, ristretto255, secret_stream, key_derivation, both hkdf modules, helpers and padding. secret_box and x25519 got none of their own.
- Tests failed on all but these: C4's, C5's three, C11's prefix, a zero `probeScalar` in Box (equivalent, since X25519 clamps it), and `couldBeHash` cut to 98 bytes in place of its constant. That last one would refuse real moderate-level texts, which examples/password.ern would catch.

**Not run:** a password over 2^32 − 1 bytes; refused memory for anything but `PasswordHash.deriveKey` and `Padding.pad`; block sizes near the host's own memory; the cost of a crafted hash text, where I judged by reading alone that there is no hole.
```

## The list of C, second half

```text
C, code reader, second half. Commit 88f175c, clone C2. Before any change all 33 modules built and their tests passed. No finding is marked HOLE. No value I found reaches `sodium_misuse`, and every `foreign fn` agrees with the binding in its order of arguments, its bounds and its answer. Everything below was run unless it says "read only". Paths are under `<scratch>/C2/src/libsodium/`.

## Defects

**C103. The AEAD tests do not hold the order of nonce and key.** `sealIsTheBinding`, 6 sites: `x_cha_cha20_poly1305.ern:453`, `aegis256.ern:451`, `aegis128_l.ern:453`, `aes256_gcm.ern:577`, `cha_cha20_poly1305_ietf.ern:462`, `cha_cha20_poly1305.ern:465`.
- The comment says "so the shims pass each argument in its place", but the test compares `seal` with `rawEncrypt`, which `seal` calls. No AEAD module has a published vector.
- Shown: I swapped `nonceBytes` and `keyBytes` in every raw call of `Aegis256` and `Aegis128L`, where the two sizes are equal. All 19 cases passed in each.
- The code is right today. The first 60 of libsodium's vectors for each AEGIS module and for AES256-GCM, RFC 8439 §2.8.2, the XChaCha20 draft's vector and libsodium's ChaCha20-Poly1305 vector all came out right.
- Fix: one published vector a module, in place of `sealIsTheBinding`.

**C104. `Authentication`'s tests do not hold which MAC it is.** `authentication.ern:223-234`, `macIsDeterministic`, compares `authenticate` with its own `rawCryptoAuth`.
- Shown: bound to `crypto_auth_hmacsha256` and its `verify`, all 13 cases passed.
- `hmac_sha512256.ern:8-9` claims "Under a key of 32 bytes, `Libsodium.Authentication` computes the MAC this module does". That is true (I ran it), and no test holds it.
- Fix: compare with `HmacSha512256.authenticate`, which has RFC 4231's vectors.

**C105. `xorFromBlock`'s blocks from 2^32 on are untested.** `cha_cha20.ern:210`, `salsa20.ern:208`, `x_cha_cha20.ern:210`.
- Shown: passing `block % 4_294_967_296` to the binding passes all 19 cases in each. `counterRoomChecked` looks only at the size of the last block's answer.
- The code is right today. For all three, block 2^32 equals the second block of a run from 2^32 - 1. ChaCha20's block 2^64 - 1 and ChaCha20Ietf's 2^32 - 1 equal openssl's.
- Fix: test that the 128 bytes from block 2^32 - 1 end with the 64 bytes from block 2^32.

**C106. The length checks' calls are untested.** `limitsChecked` tests the private check and never that `seal` calls it.
- With `checkMessageSize(...)` removed from `seal` and `sealDetached`, the tests pass in all 6 AEAD modules.
- With the upper bound removed from `open` and `openDetached`, they pass in `XChaCha20Poly1305`, the only module where I tried it.
- With `checkSize` removed from `ChaCha20Ietf.xor`, they pass too. There the binding still raises.
- With `true` in place of `isAvailable()` in `Aes256Gcm`'s four public functions, 21 of 21 pass on this machine, which has the instructions.
- The comments say honestly that no test builds such a message. It matters most in `ChaCha20Poly1305Ietf`, where a real message can pass the limit and end the node.
- Fix: a private form given the size, as `Aes256Gcm.sealGiven` is given the processor's answer, or a line in the known issues.

## Clarity

**C108. Four modules check a limit no message can reach.** `XChaCha20Poly1305` and `ChaCha20Poly1305` (18446744073709551599 bytes), `Aegis256` and `Aegis128L` (2305843009213693951 bytes).
- A binary is one run of memory, and this processor addresses 2^48 bytes, so `checkMessageSize` never faults there. This is reasoning, not a run.
- Each module carries a constant, two functions, a test, two Errors sections and a paragraph for it.
- Design §14's table states these limits, so the design would change first.
- Fix: keep the check in `Aes256Gcm` and `ChaCha20Poly1305Ietf` alone.

**C109. Nonce examples count from the other end than `Helpers.increment`.** 7 modules, 25 sites, such as `aes256_gcm.ern:91`: `<<1:size(96)>>`, called "the first nonce of a counter".
- `Helpers.increment`, which each page names for the next nonce, is little-endian. It turns that nonce into `<<1, 0, ..., 0, 1>>` (run).
- No nonce repeats, but the example is not the counter the page describes.
- Fix: `<<1:size(96)-little>>`.

**C110. `Keccak1600`'s private type is misnamed.** `keccak1600.ern:90-94`: `State(Permutation)`, "The state, a resource of the binding's NIF". The value is a state and never a permutation, and every variable `permutation` holds one.
- Fix: name the type and the variable for the resource, such as `Resource`.

**C111. A comment that does not hold.** `one_time_authentication.ern:325-327`: "15, 17 and 0, which they answer before the binding".
- `verifiesParts` (262) calls the binding's `final` first. The three HMAC siblings say "before the comparison".
- Read only. Fix: the siblings' words.

**C112. "Fingerprint" is used outside its glossary meaning.** The glossary gives it to `ShortHash` alone.
- `generic_hash.ern:3` and `:50`, and lines 3 and 6 of each of the four SHA modules, call a hash or a digest a fingerprint.
- Fix: widen the glossary, or say "identifies a message".

**C113. Foreign states without the reason they hold.** 18 of the 34 `foreign fn`s that answer a state have no comment saying why the binding's -1 cannot come.
- Without one: `rawInit` and `rawUpdate` in the three HMAC modules, `OneTimeAuthentication`, `Sha256` and `Sha512`; `rawUpdate` in `GenericHash`; `rawInit` in `Sha3256`, `Sha3512` and `Keccak1600`; and `Keccak1600`'s two permutes. SHAKE and TurboSHAKE give the reason each time.
- It matters because Ernest does not check these answers (C120). The binding's spec names -1 for HMAC-SHA-256's `init` and `update` and for `GenericHash`'s `update`.
- Fix: one line at each.

**C114. Small partings within families** (read only)
- `cha_cha20_ietf.ern:237-245`: `xorFromBlock` uses `let size` and `size == 0`, where its three siblings use `Bytes.isEmpty(message)`.
- `authentication.ern:152`: `rawVerify` has no comment, where `one_time_authentication.ern:193` says what it answers and raises.
- `keyToBytes`: "as libsodium writes them" in most modules, "as they were given or drawn" in 6 (`GenericHash`, `HChaCha20`, `ShortHash`, the three HMAC). The second is the clearer.
- The `keyFromBytes` example ends in `Option.isSome(...)` and `false` in 13 modules, and shows `None` itself in 8.
- `h_cha_cha20.ern:181-182`: "the lengths derive refuses first". `deriveWithConstant` refuses them.
- `sha3256.ern:199-201`, and the same comment in `sha3512.ern`: "hashes as it did, twice too, and takes more parts after it was hashed, each Parts made from it its own message" does not read.

**C115. `foreign fn`s whose work Ernest or the library already does** (read only)
- `Sha256.rawCryptoHash` is `Crypto.sha256`, as the module's own test shows. It may stay for the family's one shape.
- `rawKeygen` is bound in 23 modules, where `HChaCha20.randomKey` is `Key(RandomBytes.draw(keySize))`. libsodium's keygens draw the same bytes, so one line would replace each.

**C116. Pages silent on memory** (read only). `keystream` and the XOF hashes state the fault where the host refuses memory. `seal`, `xor` and their like allocate as much and do not. A sentence on the page of `Libsodium` would serve all.

## Ernest's, not the library's

**C117. No name is private to a library.** A declaration is its module's or everyone's (report §4.2), so helpers are copied. In my half: `forged` 11, `bytesOf` 13, `drawnNonce` 7, `checkMessageSize` 6, `fitsCounter` 4, `addressBytes` 4.

**C118. No way to write one module over several functions.** The families are copies: AEAD 6, stream ciphers 6, IpCrypt 4, SHA 4, extendable output 4, HMAC 3. C111 and C114 are what that costs. The paragraph on the load path stands in 33 pages, and "No key is wiped" in 24.

**C119. A name bound only for the signature.** `Key(keyBytes) as key : Key`, with `key` never used, is what the style guide asks so that the signature reads well: 85 sites for keys, 52 for nonces, 26 for parts.

**C120. A foreign type's answer is not checked.** Report §8.4 says so, but nothing shows it at the site. `foreign fn rawState(count : Int) : State = "erlang:abs/1"` answers 1, and the program goes on. The same function declared `Bytes` faults at once. A binding that answers a state or -1 can be held only by a comment.

**C121. `Tcp.ipAddress` has no inverse.** Nothing writes an address's bytes as text, so 4 modules bind `bin2ip`.

## What was read and done

- **Read whole:** design.md; the guide's style.md; the report's §0, Appendix D, E.0 and the sections I needed. Of my modules, the first of each family line by line, and the rest whole by a full diff against it. Of the binding and libsodium's C, the parts these modules call. `helpers.ern` and `random_bytes.ern` only as far as they are called.
- **Places you named, found sound:**
  - Large sizes: from 2^40 to 2^64, `keystream` (ChaCha20, XSalsa20, Salsa2012), `Shake128.hash` and `hashParts`, and `TurboShake256.hash` fault with the causes their pages give, and the node lives on.
  - Parts used twice: right with a part of 200,000 bytes (`GenericHash`, `Sha3256`) and from another process (`Shake128`).
  - Keccak's offsets hold at 2^128. A key of two equal halves does not leave an address clear under `PrefixPreserving`.
  - Every exported function appears in an example on its page, and the examples passed.
- **Broken to test the tests:**
  - The breaks of C103 to C106 passed unnoticed. So did sending `Shake256`'s domain 6 to 7, where no vector exists for a domain but 31.
  - `ChaCha20Ietf.keystream` without its check was caught.
  - Every change is put back, the clone is rebuilt and `git status` is clean. My probe files in `/tmp` are removed.
- **Not got to:** a machine without the AES instructions; a real message at any limit; sizes the host grants but cannot fill. The other tests I judged by reading and did not break. I did not count again how often C117's helpers stand in the other half.
```

## The list of D

```text
Reader D, the documents, at 88f175c. R = <scratch>/D.

No finding is a HOLE. Findings D1 to D12 are defects (false, stale or missing), most serious first. D13 to D20 are clarity and duplication.

## Defects

**D1. Three AEAD pages give libsodium's word for "no practical limit" on messages per key, and libsodium caps it at 2^48.**
- Sites: `src/libsodium/x_cha_cha20_poly1305.ern` l.25, `cha_cha20_poly1305_ietf.ern` l.36, `cha_cha20_poly1305.ern` l.36.
- Quote: "libsodium sets no practical limit on how many messages one key seals."
- Evidence: the *Limitations* part of libsodium's AEAD page (doc.libsodium.org, secret-key_cryptography/aead) lists "All ChaCha20-Poly1305 variants" at 2^48 encryptions. It says "the maximum number of encryptions is capped at 2^48 for constructions with 128-bit tags". It also gives forgery limits, about 2^61 at 16 KB down to 2^39 for the largest messages, and says periodic rekeying "remains highly recommended".
- libsodium contradicts itself: each construction's own page still says "practically unlimited". The two AEGIS pages say the same sentence and are right by the same table.
- Fix: say 2^48 messages under one key, and that libsodium advises rekeying, on the three pages.

**D2. Pages for classical public-key modules do not say they are not post-quantum, where libsodium's pages do.**
- Only `key_exchange.ern` l.26 says it. `box.ern`, `sealed_box.ern`, `signature.ern` and `x25519.ern` are silent. So are `ed25519.ern` and `ristretto255.ern`. A grep for "quantum" in `src` hits only KeyExchange, KeyEncapsulation and MlKem768.
- libsodium opens its pages with "`crypto_box` uses X25519 and is not post-quantum secure" and "Sealed boxes use X25519 and are not post-quantum secure". It calls `crypto_sign` a classical scheme, "not a post-quantum signature scheme". Its *Classical cryptography* page says to use these "when an existing protocol or file format requires them".
- `key_encapsulation.ern` l.22-24 sends a program that must know the sender to `Libsodium.Signature` without the warning. libsodium's page points to post-quantum signatures there. Those need libsodium 1.0.23, so the binding has none.
- Fix: KeyExchange's *Not post-quantum* paragraph on Box, SealedBox, Signature and X25519, and one clause at KeyEncapsulation l.24.

**D3. `docs/known_issues.md` l.28 is false now.**
- Quote: "`make format` under an `ern` before 0.16.0 does not stop, and may lay the modules out in that `ern`'s own layout."
- Run in a scratch clone under `ern` 0.15.0, 0.14.0 and 0.13.0: each stopped with status 2 and changed no file. 0.15.0 and 0.14.0 refuse `use` in `examples/`, and 0.13.0 refuses `derives equality` in `src/`.
- 0.16.0 and 0.16.1 stop on the manifest: "package.conf: written for ern from 0.17.0, and this is ern 0.16.0".
- Fix: remove the line, and its heading *A run by hand*, which holds nothing else.

**D4. `docs/binding_defects.md` misses two calls that end the node with small arguments.**
- `libsodium_crypto_pwhash:str_alg(<<"p">>, 2, 67108864, 99)`, an unknown algorithm: run, "Aborted", status 134. The NIF `c_src/nif/api/crypto_pwhash.c` l.472-487 checks only the integer's range. libsodium's `crypto_pwhash.c` l.169 calls `sodium_misuse`.
- `libsodium_utils:base64_encoded_len(16#FFFFFFFFFFFFFFFF, original)`: run, "Aborted", status 134. The NIF's `utils.c` l.499 checks `SIZE_MAX` alone, and libsodium's `codecs.c` l.179 aborts.
- These are easier to reach than any size listed. No program of the library's meets them: `base64_encoded_len` is not bound, and `str_alg/4` is named only in a test, `password_hash.ern` l.534-538, with a known algorithm.
- By reading alone, the AEGIS seals past 2^61 − 1 and the original and X ChaCha20-Poly1305 seals past 2^64 − 17 are also unchecked. No host reaches those sizes.
- The entries already listed are true of the C.
- Fix: add the two as a second bullet, "Arguments libsodium refuses end the node".

**D5. Design §1 and the plan claim a completeness that §14 and the known issues deny.**
- `docs/design.md` l.7: "It binds each section of libsodium's documentation that the binding covers". `docs/plan.md` l.11: "Every section of libsodium's documentation that the binding covers is bound."
- libsodium has a page *AES256-GCM with precomputation*, fetched today. The binding covers it: `beforenm/1` and the `*_afternm` functions in `libsodium_crypto_aead_aes256gcm.erl`. Design §14's last sentence and `known_issues.md` l.12 say it is not bound.
- Fix: §1 "but for what a section below says it leaves", and the same exception in the plan.

**D6. `THIRD_PARTY_LICENSES`, first paragraph: "libsodium is built whole, so every part named below is in the NIF" is false for two parts.**
- `crypto_stream/salsa20/ref`: `libsodium.a` has no member for it on x86-64, where the assembly is built instead (`HAVE_AMD64_ASM`).
- `crypto_stream/salsa208/ref`: it is in `libsodium.a`, but the linker leaves it out. `nm` on `libsodium_nif.so` shows no `crypto_stream_salsa208`.
- Both are public domain, so nothing is owed. The rest of the file is right: every libsodium source that carries terms is covered, the copyright lines match the headers, and the binding's only foreign notice (Meta and WhatsApp, `xnif_trace.c` and `.h`) is there.
- Fix: "The parts named below are those libsodium's source holds; a build for one processor leaves some out."

**D7. `src/libsodium/ristretto255.ern` l.82: "`Libsodium.Ed25519`, the curve's main subgroup with its cofactor".** The main subgroup has prime order and no cofactor; the curve has one. The same page's l.18 and Ed25519's l.18 have it right. Fix: "the main subgroup of a curve with a cofactor".

**D8. The word "fingerprint" is used against the design's glossary.**
- `docs/design.md` l.266 gives "fingerprint" to `ShortHash`, "digest" to SHA-2 and SHA-3, and says "`GenericHash` answers a hash".
- `generic_hash.ern` l.3 says "A hash is a fingerprint of a message", and l.50 "The fingerprint of a message". `sha256.ern`, `sha512.ern`, `sha3256.ern` and `sha3512.ern` l.3 say "A digest is a fingerprint", and l.6 of each speaks of a program's own fingerprints. `examples/generic_hash.ern` l.2 and l.4 do the same.
- Fix: say "hash" and "digest" there, or widen the glossary's line.

**D9. Five pages state collision resistance as an absolute.** `generic_hash.ern`, `sha256.ern`, `sha512.ern`, `sha3256.ern` and `sha3512.ern`, l.4 of each: "a message changed in any byte has another". Two messages can share a hash; no one is known to find a pair. Fix: "no one is known to find two messages with one digest".

**D10. `README.md` l.147 leaves out a third kind of terms.** It says libsodium's parts are "under the two-clause BSD license or dedicated to the public domain". `crypto_scrypt-common.c` and `scrypt_platform.c` are under neither: a permissive notice with no conditions, which `THIRD_PARTY_LICENSES` quotes. Fix: "some of its parts under terms of their own".

**D11. `.github/ISSUE_TEMPLATE/defect.yml` l.10: `placeholder: 0.1.0`.** The last release is 0.2.0, while the `ern` placeholder below it was brought to 0.17.0. Fix: `0.2.0`, or a placeholder no release makes stale.

**D12. `README.md` l.86 gives `ern shell --load-path ... --libs-dir ...` and not what comes next.** In that shell `Libsodium.version()` answers "unknown name Libsodium.version", with the help ":load Libsodium puts it in scope". Each module needs its own `:load`. Fix: one sentence after the block.

## Clarity and duplication

**D13. The module list stands word for word in two places.** `README.md` l.7-36 and `src/libsodium.ern` l.7-51 are the same list. All 53 modules are in the page, and README l.115 already calls that page the one that "lists every module". The README lacks only the page's note that converting Ed25519 keys is in `Box`. The design holds the modules by section, which it needs. Fix: keep the list in the page; the README names the families and points.

**D14. `docs/plan.md` says the milestones twice.** *Where we are* (l.9-13) and the *Milestones* table hold the same list and dates. Fix: keep the table, and leave *Where we are* only its last paragraph, l.15, which is true: `git diff v0.2.0 HEAD -- src` is empty.

**D15. One six-line paragraph on the load path is repeated on 52 pages.** It begins "A program that calls the module needs the binding's `ebin`...". It says "as the page of `Libsodium` says" and then says it again. Fix: keep the first sentence on each page.

**D16. The seven examples are listed in three live places.** Design §1 l.9, README l.91-113 and each example's own header. Fix: the README owns the list, and design §1 keeps the rule alone.

**D17. The security instruction is written three times.** `SECURITY.md`, README l.143 and `ISSUE_TEMPLATE/config.yml`. `docs/README.md` gives it to `SECURITY.md`. Fix: README l.143 links there. The issue form needs its own.

**D18. Example nonces are counters in the opposite byte order from the one the page advises.** Seven pages write `<<1:size(96)>>` or `<<1:size(64)>>`, which is big-endian: Aes256Gcm, ChaCha20Poly1305Ietf, ChaCha20Poly1305, ChaCha20, ChaCha20Ietf, Salsa20 and Salsa2012. The same pages send the reader to `Helpers.increment`, which is little-endian. No nonce repeats by it. Fix: `<<1:size(96)-little>>` or its Ernest form.

**D19. The cost of a repeated nonce is stated unevenly.** Aes256Gcm says it "destroys its security", and SecretStream l.24-26 says it shows how two messages differ. Box, SecretBox and the ChaCha20-Poly1305 pages only say "at most one message". None says that a repeat also lets a third party forge messages under that nonce, since Poly1305's one-time key repeats. I state that from the constructions, not from a run. Fix: one sentence on those pages.

**D20. `src/libsodium/random_bytes.ern` l.65-66 names three modules that draw by `draw`: Box, SecretBox and PasswordHash.** Eight more do in their public functions: XSalsa20, XChaCha20, Scrypt, HChaCha20, XChaCha20Poly1305, Aegis256, Aegis128L and MlKem768. Fix: "each module that draws a nonce or a salt".

## Ernest's, not the library's

Nothing in the report or the guide was opaque where I needed it, and no toolchain defect showed. Every message I met named its remedy: the hidden `Crypto`, the missing archive under `ern unpack`, `:load`, and a file standing inside another package.

One observation: when the NIF does not load, the program's fault is printed before the host's warning that says why.

## Checked and found true
- Every size, limit and `None` in design §5 to §30, against libsodium's headers and C.
- No leftover sibling name or number in any copied page.
- Every library name cited in the pages, README, CHANGES, design and plan exists, by script.
- README's four commands, all seven examples (built and run), and `man -M build/man`.
- The eight modules that name `Crypto`, and the build's refusal.
- glibc 2.33, by `objdump`, and `ern unpack` with no archive present.
- The two fault causes in design §2.
- Each of the 30 sections has a test that names it.
- 0.2.0's code is unchanged from 0.1.0, and the picture sizes are as stated.

## Read whole
- `README.md`, `CHANGES.md`, `LICENSE`, `THIRD_PARTY_LICENSES`, `ACKNOWLEDGMENTS.md`, `SECURITY.md`, `VERSION`, `package.conf` and `assets/README.md`.
- `docs/README.md`, `design.md`, `plan.md`, `known_issues.md` and `binding_defects.md`, and both issue forms.
- The module pages, in their sources: one of each family whole, and its siblings by diff against it. The generated pages I only skimmed for rendering.

## Not checked
- `docs/log.md` and the git messages, as the brief says.
- `make install`, `make uninstall`, `ern install`, `make release` and `make clean` were not run. What README and CHANGES say of them, the `DESTDIR` refusal among them, I read in the Makefile and the report only.
- `man -M docs/man` in an unpacked archive, and the pages on ernest-lang.org.
- Known issues l.9-11, l.13, l.17-19 and l.23-24 were judged by reading, not run.
- AES256-GCM on a processor without AES, and any size past this host's memory, by reading the C.
- NaCl's team in `ACKNOWLEDGMENTS.md`, against NaCl's own site.
- libsodium's documentation is today's text, and may be newer than the 1.0.22 compiled in.

I changed no tracked file. My scratch files are in `R/build/D` (ignored by git), `/tmp/D-docs` and `/tmp/D-work`.
```

## The list of S

```text
S, the security reader: libsodium at 88f175c

`src/` and `examples/` here are identical to v0.2.0, so every finding holds there. I checked the v0.1.0 text or code of each place; exceptions are named. All programs are in `<scratch>/S/sreview/prog/`, run as `./run.sh NAME`. That directory is untracked in the clone, and nothing tracked was changed. I did not run `make test`.

## Real exposures

## Hardening

**S8. `KeyEncapsulation.publicKeyFromBytes` accepts a second encoding of a key.**
- Place: `src/libsodium/key_encapsulation.ern:259`.
- Run (`edges.ern`): a valid key with the top bit of its last byte set is accepted, and is unequal to the original. A box sealed under what it encapsulates did not open at the real holder.
- It leaks nothing, but such a key fails late, where `Box`'s is refused at once.
- Fix: refuse a non-canonical X25519 part, as `Box` does, or say so on the page.

**S9. The README's `ern install libsodium-0.2.0.tar.gz` checks no digest and does not say so.**
- Place: `README.md:117`. Ernest's report §11.9 says the job unpacks "by `ern unpack`'s rules but the digest's". Read, not run. The line is in 0.2.0's README and not in 0.1.0's.
- Fix: put `sha256sum -c libsodium-0.2.0.tar.gz.sha256` before it.

## Ernest's

**S10. `Bytes.slice` past 64 bytes keeps the whole of what it was cut from, and the report does not say so.**
- Run (`copy.ern`): 65 bytes cut from 50 MB hold 50,000,000. `cut <> <<>>` still does; `Bytes.repeat(cut, 1)` holds 1216.
- I found no word of it in the installed report or guide, and no `Bytes.copy`.
- Ask: a `Bytes.copy`, or a sentence in Appendix E.20.

## The binding's

**S12. Public-key calls in a loop hold a scheduler (minor).**
- They run on a normal scheduler and I saw no `enif_consume_timeslice` in them; only the streaming updates call it. In `sched.erl`, 10,000 X-Wing decapsulations held one for up to 129 ms at a time, and 10,000 verifications for up to 45 ms.
- Fix: consume a timeslice in each such call.

I found no line of `docs/known_issues.md` or `docs/binding_defects.md` that is wrong, and no abort path beyond those listed that a real host can reach.

## Followed to the C and found sound

Run:
- **Hostile bytes** (`hostile.ern`): 633 inputs, at every length from 0 to 200 and ten larger, random, all zeros and all ones, to 50 opening, verifying, matching and `fromBytes` calls. None faulted, and nothing opened or verified.
- **Points and keys** (`edges.ern`): nine low-order or non-canonical X25519 encodings are refused by `Box`, `KeyExchange` and the X25519 part of `KeyEncapsulation`, for keys and ciphertexts. Nine Ed25519 ones are refused by `Signature` and `Ed25519`.
- **Signatures** (`edges.ern`): a signature with S + L does not verify. A secret key with another key's public half is refused.
- **Secrets in faults** (`secretfault.ern`): with the NIF missing, the fault names the function and `undef`, and no argument.
- **Loading** (`hello.ern`): a `.beam` planted in the working directory was not loaded.
- **Constructors** (`steal.ern`): taking a `SecretBox.Key` apart outside its module is refused.

By reading:
- **The binding's C**: I read the NIFs behind the modules in full or with boilerplate stripped, some through a sibling. All 320 output allocations are checked, fixed-size arguments have their length checked, and states are copied and never changed in place.
- **libsodium's C**: the Argon2 and scrypt cost checks, the parsers of hexadecimal, Base64 and IP addresses, X-Wing, Ed25519 verification, and the calls to `sodium_misuse`.
- **Other checks**: `ChaCha20Ietf.xorFromBlock`'s counter, AES256-GCM's processor check (made before any call into the C that needs it), `SecretStream`'s tags and rekey, and `Padding.unpad`'s bounds.
- **The NIF file**: its stack is not executable and it has no run path.

## Not done

- The C of the AEADs, BLAKE2b, Keccak, ML-KEM's arithmetic and the curves was not read inside libsodium. Its assembly and ARM code were not read.
- No sanitizer build and no fuzzing of the C beyond `hostile.ern`.
- No timing measurement of constant-time claims; `Helpers.areEqual` was read down to `sodium_memcmp`.
- Limits of 64 GB and more, and a processor without AES, were read and not run.
- `make release`, `make install` and `ern install` were read and not run. The published 0.1.0 and 0.2.0 archives were not opened.
```
