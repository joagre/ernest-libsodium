# Findings

The full review of 2026-12-20 at commit `25e5c9a`, as [`full_review.md`](full_review.md) runs it: K the cold reader, C the code reader in two halves (C1 to C6, C101 to C119), D the documents reader, S the security reader. A line names each finding and its recommended sort. A line stands until it is done, dropped or planned. Each reader's whole list stands below the lines.

## Decisions for the user

- **A1. S1, S2, K7, S7: a stored hash text chooses what `matches` spends.** `PasswordHash.matches` and `Scrypt.matches` run the passes, memory and N, r and p their text records, up to hours or years of a dirty scheduler, or memory the host grants and cannot back. `needsRehash` against the program's limits refuses every such text. Recommended, a narrower promise: §8, §25 and both pages say that the text chooses the cost, that a text from another party is matched only after `needsRehash(text, limits)` answers `false`, and that `matches` answers `false` where the host refuses the memory a text asks. The alternative is a `matches` that takes a bound.
- **A2. S3, C5: `Box.publicKeyFromBytes` takes a second encoding of a key.** Bytes with bit 255 set, or a number of 2^255 − 19 or more, are a `PublicKey` that `==` calls another key and that opens the same boxes, which defeats anything keyed on the sender's bytes. Recommended: `Box.publicKeyFromBytes` answers `None` for them, as no key libsodium makes has either, and `KeyExchange.publicKeyFromBytes` goes through it in place of its own copy of the check.
- **A3. S6: the HMAC modules take a key of no bytes.** A MAC under it is one anyone computes. Recommended: `keyFromBytes` of `HmacSha256`, `HmacSha512` and `HmacSha512256` answers `None` for no bytes, an `Option(Key)` where it answers a `Key` now.
- **A4. C4: two rules for a `-1` that cannot come.** About twenty shims of milestones 2 to 4 read a `Foreign.Term` and fault with a cause of their own where libsodium cannot answer `-1`; every later module declares what it answers. Recommended: the later rule throughout, which removes those faults.
- **A5. K1: the archive's NIF carries the build's paths and debug information.** It is 5.1 MB, not stripped, and holds the build directory 398 times, which a fault's cause prints. Recommended: an issue on the template, whose `make release` builds and carries the NIF, to map the paths and strip it; this release waits for it, in milestone 8.
- **A6. K18: `KeyExchange` has no `publicKey(secretKey)`**, which `Box` and `Signature` have. Recommended: add it, and §11 says so.
- **A7. D9: the list of modules stands in the README, in `Libsodium`'s page, and again in that page's *See also*.** Recommended: the README keeps its list for a reader on GitHub, the page keeps its list for a reader of `man`, and the *See also* stops repeating it.
- **A8. Ernest's findings**, as the section below sorts them: eleven carried to Ernest, and the rest not, each with its reason.

## Fixes

Each is made and reported, the code by an agent and a sentence by the session.

- **The code.** C1: `Aes256Gcm`'s check of the AES instructions is reached by a test, through a private form given the answer. C101: Scrypt's tests hold a text with no `$` at its place and one with a bad salt. S4, S9: `pad` and `unpad` answer `None` for a block size of 2^64 or more, and `unpad` for bytes shorter than the block. C103, C109: `ChaCha20Ietf.xorFromBlock` answers `None` past the limit as its counter refuses, and one size check serves `keystream` and `xor`. C3: `Signature.publicKey` and `seed` slice the secret key. C104: `OneTimeAuthentication` and the HMAC modules compare through `Helpers.areEqual`. C106: `Ed25519.add` and `subtract` compare with the identity's bytes. C108: Scrypt's and PasswordHash's bounds are constants held against the binding by a test.
- **The pages.** C2: Aegis128L's key is unlike the other AEAD keys. K2, S8, D11: `fromHex` skips an ignored character anywhere but within a pair. K13: GenericHash names `Helpers.areEqual`. C114: a domain other than 31 leaves FIPS 202. K17, K19, C107, C110, C111, C112, C113, C116, and the pages' sentences of K15.
- **The design.** D1: §2 points to the README for the machines the archive's NIF serves. D2: §8 and §12 no longer say scrypt and ML-KEM768 are unbound. D5: §1 gains the rule that a function libsodium's documentation does not name is left, and the plan drops the paragraph. D10: §14's `open` refuses past the limit and `macSize`. D12: the opening names no processes. D15: §1's modules are named for the page or its functions. D17, D18, C115. S5: §2 says that a size from another party is the program's to bound, since a host that grants memory it cannot back ends the node. D16: the glossary gains *MAC* and says *digest* and *fingerprint*.
- **The other documents.** D3, D8, D21: `docs/README.md`'s lines for the proposals, the known issues and the template's documents. D4, D22: the known issue on memory faults gains `Padding.pad` and its true floor. D6, D14: `CHANGES.md`'s stale lines and the facts held twice. D7, D13, D20, K4, D19, K5, K11, K14, the README's sentences of K15, and K18's systems and libsodium's version.

## Planned

- **K6**: the README shows a `package.conf` entry once the release's archive exists, in milestone 8's release.
- **K3**: `VERSION` moves to 0.1.0 at the release, as [`release.md`](release.md) says, so the pages' *Since 0.1.0* holds then.

## Dropped

- **C102**: the known issues already hold that no test reaches `ChaCha20Ietf.xor`'s check.
- **C105**: `Sha256.hash` binds libsodium's SHA-256 beside `Crypto.sha256`, as the SHA proposal decided.
- **K8, K9**: `None` over an `Either`, and an `Option` where a size is fixed, follow report §7.4 and the decided signatures.
- **K10**: a count below 0 is 0, a size outside an algorithm's range is `None`, and a bound with no room for `None` faults, which is report §7.4's one rule.
- **K16**: an *Errors* section names its causes, as report Appendix E.0's sixth rule asks.
- **K18**'s nonce sealed with its message: a format of the library's own, beyond libsodium (§1).
- **D16**'s order of arguments and verbs: libsodium's and the decided signatures'.

## Ernest's

Carried to Ernest, each a line of [`language_feedback.md`](language_feedback.md) and an issue:

- **L1, C117, D25**: modules of one shape cannot share their code. 29 of the 52 modules are copies in seven families, a fix made up to six times. The log's *IP address encryption built* claimed no gap for a level of visibility; these counts reopen it.
- **C118, D27**: no function answers an `Option`'s value or faults with a cause, at 74 sites, `bytesOf` in 18 modules.
- **S10**: a foreign return that does not match its type writes the host's term into the fault's cause, a binary's bytes among them, so a key or a plaintext can reach a log. It goes by Ernest's `SECURITY.md` and not as an issue, if it is a hole.
- **S11**: the report is silent on a process ended inside a long native call, whose scheduler stays busy.
- **S13, D26, D28, D29**: a foreign function's bytes-or-`-1` is decoded at 74 sites, and a foreign library's constants are written as literals and held by 158 test-only declarations.
- **K24**: `:load` of a library's root loads none of its modules.
- **K25**: `ern unpack` passes a manifest written for a later release, which only `ern build` refuses.
- **K26**: `ern run` refuses a build another `ern` compiled with a message naming neither release.
- **K27**: a foreign function's raised error reaches the reader as an Erlang term, which a library cannot word.
- **D24**: `ern install` carries a package's native code and not its license notices.
- **S14, D30**: two messages without help, a bit-syntax specifier joined by `:`, and `unknown name Int.parse`.

Not carried: L2, C119, S12, a tuple reader, which issue #14 declined; K20, which issue #97 answered; K21, since report §4.2 has no import on purpose; K22, K23 and K28, the language's design and not a gap; L3, the style guide's own rule; K29 and D31, nothing to ask.

## The template's

Carried to ernest-template's tracker: C6, `tools/docs.ern`'s names; K12, the release checked after the binding is built; D3, `CLAUDE.md`'s line for the proposals; D14's facts held in the template's files; D21, the openings of `release.md` and `full_review.md`; D23, no reader for `THIRD_PARTY_LICENSES`; A5's stripped NIF.

## The readers' lists

### K, the cold reader

```text
No fault in what the library computes; four defects in what a release ships and what the pages say; the rest clarity.

Worked in scratchpad/review/K with ern 0.14.0. Read README.md, build/doc/_index.md, build/doc/libsodium.md, 12 module pages whole, heads and signatures of the other 40. Line numbers are of the pages under build/doc/libsodium/.
- Building: make, make doc, make format, make clean, make release (runs make test) all passed; a build from a cleaned checkout took 1 minute with only the expected warnings.
- Installing: make install and make uninstall against a copy of the installation; man Ernest.Libsodium.Box read the page.
- Using: the README's --load-path and --libs-dir lines worked; the archive from make release worked from a project's package.conf.
- Refusals: a clone without --recursive stops with `erl/libsodium is empty: git submodule update --init`; without the binding's ebin and without the NIF, the causes the Libsodium page quotes.
- Calling: secret box, box, sealed box; password hash and verify; sign and verify; derived keys; hashed; a file sealer over PasswordHash and SecretStream.
- Outside answers: 18 hashes, MACs and derivations matched Python's hashlib; the ipcrypt specification's vector matched.
- Odd keys: every low-order X25519 key, every small-order, mixed-order, non-canonical or off-curve Ed25519 key, every malformed X-Wing and ML-KEM768 key made was refused.
Not tested: the two sudo lines; `ern: no job unpack` (no ern before 0.11.0); the archive's NIF on another system; AES256-GCM without AES; the refusal to carry a Parts to another node; the dirty-scheduler claims.
Programs: scratchpad/review/K/try/, scratchpad/review/K/vault/vault.ern.

## Defects

K1. The release archive's NIF carries the build machine's paths, and a fault's cause prints them. README.md:74 "whose NIF is the one the release's machine built"; make release. priv/libsodium_nif.so in build/libsodium-0.0.0.tar.gz is 5.1 MB, "with debug_info, not stripped", 398 strings with the absolute build directory. A real release publishes the releaser's home path, and two builds of one commit give different archives. `tar xzf build/libsodium-0.0.0.tar.gz -O libsodium-0.0.0/priv/libsodium_nif.so | strings | grep -c /tmp/claude` prints 398. `Libsodium.RandomBytes.draw(4611686018427387904)` faults with `foreign function libsodium_randombytes:buf/1 raised error:{error,{"/tmp/claude-1000/s/215466491581/scratchpad/review/fresh/ernest-libsodium/erl/libsodium/c_src/nif/api/randombytes.c",59},"Can't allocate memory"}`. Fix: build the release's NIF with -ffile-prefix-map and strip it, or the README says what the archive's NIF carries.

K2. Helpers.fromHex does not skip as its page says. helpers.md:28 "fromHex skips one only between two pairs of digits", helpers.md:140-141. It also skips an ignore character before the first pair and after the last; an ignore character that is a hex digit is read as a digit. `#(Libsodium.Helpers.fromHex(":69:fc:", ":"), Libsodium.Helpers.fromHex("::", ":"), Libsodium.Helpers.fromHex("69af", "a"))` answers `#(Some(<<105, 252>>), Some(<<>>), Some(<<105, 175>>))`. Fix: "skips one anywhere but within a pair, and reads a hexadecimal digit of ignore as a digit".

K3. Every page says "Since 0.1.0" in a library whose VERSION is 0.0.0. Line 3 of all 53 pages; VERSION. make release wrote libsodium-0.0.0.tar.gz, make install installed libsodium-0.0.0. The README doesn't say whether 0.1.0 exists. Fix: the README says the first release will be 0.1.0, or move VERSION when the pages are written.

K4. The README shipped in the archive links a file the archive doesn't carry. README.md:38 "[docs/plan.md](docs/plan.md) says what comes next". The archive carries README.md and under docs/ only design.md, man/, modules/. Dead in lib/libsodium/README.md and in the installation. `tar tzf build/libsodium-0.0.0.tar.gz | grep plan` prints nothing. Fix: word it as line 78 words docs/README.md, "in the repository".

## Clarity

K5. The README shows no line of Ernest and doesn't say where the calls are documented. README *Using it*; line 61 "make doc writes the module pages". The pages exist only after a clone, a C toolchain and a one-minute build; nothing says to start at build/doc/libsodium.md. Fix: put the SecretBox example in the README and name the page to start from.

K6. The package.conf route names no archive, no package name and no entry. README.md:74. Had to guess the name libsodium, make the archive by make release, invent a URL; the README doesn't say whether any release exists. Fix: show one entry, with its name and where a release's archive and digest are found.

K7. PasswordHash tells a program to store the limits, and not to bound them when it reads them back. password_hash.md:32-36 "A program stores the salt ... and the two numbers of the limits ... beside what the key protects. It makes them again by saltFromBytes and limits"; same at scrypt.md:55-59. limits accepts up to 4294967295 passes over 4398046510080 bytes; a file whose numbers were changed makes deriveKey fault the process or work without end, before any key is checked. matches has the same exposure "under the limits its text records". Nothing in the process turns the fault into a value. vault.ern with stored memory 4398046510080 ends `Vault.main faulted: the host refused the memory the limits ask, or the password is longer than 4294967295 bytes`. Fix: one sentence that a program bounds the numbers it reads back before it calls limits.

K8. None does not say which argument was refused. key_derivation.md:121-122 (id, context, size); scrypt.md:352-355 (N, r, p, size). Took apart a chain of keyFromBytes and deriveKey to find a key of 33 bytes. The guide's rule: a failure with a cause is an Either. Fix: an Either with the cause where more than one argument can be refused, or a type for the context.

K9. A size that cannot be wrong still answers Option. generic_hash.md:148 hash(message, size) : Option(Bytes); password_hash.md:308; every keyFromBytes. A key from a password is deriveKey(..., 32) then keyFromBytes, two Nones that can't happen; 3 of 7 Either.fromOption wrappers in vault.ern guard such cases. Fix: the user decides; a hash at hashSize and a derived key that enters a module without its bytes would remove most.

K10. An out-of-range size is treated three ways. random_bytes.md:248 "A count below 0 is 0"; hkdf_sha256.md:219; shake128.md:87; x_cha_cha20.md:134; generic_hash.md:151; random_bytes.md:278. GenericHash.hash(<<>>, 8) answers None, RandomBytes.drawInt(0) faults, RandomBytes.draw(-1), HkdfSha256.expand(key, <<>>, -5), Shake128.hash(m, -1), keystream(-1, ...) answer empty bytes. A negative size is a caller's mistake that passes unseen. Fix: one rule for a size below its range.

K11. The README gives the build's needs after the commands. README.md:46-59: "Clone with --recursive" and the packages gcc, make, autoconf, automake, libtool come after the block of make lines; make lib named at 57, not in the block; erl first appears at 44 inside the sudo paragraph; nothing says Erlang is needed. Fix: clone and packages first.

K12. An older ern is refused only after the binding is built. README.md:42 "An older ern stops make with a line that names both releases" holds, but the line comes last; in a fresh clone the reader waits for the whole C build. `ERN=~/opt/ernest-0.13.0-release/bin/ern make` runs ern unpack, then the binding's make, then `ern build: package.conf: written for ern from 0.14.0, and this is ern 0.13.0`. Fix: check the release before make lib.

K13. GenericHash sends a reader to another algorithm to verify. generic_hash.md:18-21 "Make a MAC that a program verifies with Libsodium.Authentication". Helpers.areEqual compares in constant time; the page doesn't name it. Fix: name Helpers.areEqual there.

K14. Two names differ only by a capital. README.md:5 "Libsodium is [libsodium]"; README.md:84 "Libsodium is released under ... 0BSD ... libsodium is under the ISC license". Fix: "this library" and "the C library".

K15. Sentences read twice:
- README.md:35 "the nonce extension of the page of key derivation, HChaCha20".
- README.md:44 "make runs first as yourself, and sudo env PATH="$PATH" make install after it, so that nothing in the checkout is compiled again and its files stay yours".
- README.md:57 "which make lib builds there by its own make, its NIF among it".
- README.md:80 "test/, where it exists, holds tests run end to end, modules of tests that run the library with the checkout as their working directory" (no test/ here).
- padding.md:7 "A sealed message is as long as the message and a fixed size".
- helpers.md:143-144 "or for any other character, one of ignore within a pair among them".
- secret_stream.md:34-37 "The reader stops at Final, and refuses a ciphertext after it ... seal and open go on past a Final ... so the reader's program stops by itself".
- x_cha_cha20_poly1305.md:50-51, and aes256_gcm.md, cha_cha20_poly1305.md, cha_cha20_poly1305_ietf.md: "Where an attacker can make a recipient open under another key, Libsodium.Aegis256 is assumed safe against this" — doesn't say what to do.
- x_cha_cha20_poly1305.md:39-40 "A program refuses a larger one before it reads it whole" — larger than what is a sentence back.
- scrypt.md:40-42 "gives an attacker who reads them what scrypt takes in place of the password".
- 26 pages, e.g. secret_box.md:26-27 "made only by this module's functions, and from outside bytes by keyFromBytes" — keyFromBytes is one of the module's functions.
- hkdf_sha256.md:219 and the XOF, stream cipher and scrypt pages: "A size below 1 answers no bytes" — means <<>> or Some(<<>>), not None.
- libsodium.md: "The page that converts Ed25519 keys to X25519 keys is bound in Libsodium.Box, the module of the keys it makes".

K16. Errors sections describe sizes no host holds. 12 pages, e.g. x_cha_cha20_poly1305.md:165-169 "Faults where the message is longer than 18446744073709551599 bytes", random_bytes.md:255-257 "For a count of 2^64 or more, which no host holds". A first reader meets these before anything that can happen. Fix: one sentence in the page's head.

K17. Prose names calls as only code inside Libsodium writes them. secret_stream.md:23 "let #(sealer, ciphertext) = SecretStream.seal(sealer, message, <<>>, tag)"; secret_stream.md:64 "keyFromBytes(SecretBox.keyToBytes(key))". A caller writes Libsodium.SecretStream.seal, as every example does. Fix: names whole.

K18. Wanted and not found:
- KeyExchange.publicKey(secretKey), which Box and Signature have; a stored secret key gives its public key only through Box.secretKeyFromBytes, Box.publicKey and KeyExchange.publicKeyFromBytes (checked: same key).
- A sealed message with its nonce in one value; every program writes <<nonceToBytes(nonce):bytes, ciphertext:bytes>> and splits it back through an Option.
- In the README: which systems a build from a checkout serves, and which libsodium the binding compiles (the page's example says 1.0.22).

K19. One line of a page not wrapped: aes256_gcm.md:57, 84 characters. Fix: wrap.

## Ernest's

K20. A package's C code is built by no job. Guide §9.6: of a package's Erlang, "No job compiles it". An archive with a NIF serves one system. Ask: a step that builds a package's erl/ when unpacked or installed.

K21. No module is named once. Libsodium.<Module>. stands 23 times in vault.ern's 86 lines, 240 times across ten programs. A type alias shortens a type; nothing shortens a function's module.

K22. A block is an Option chain or an Either chain, never both. Over a library answering Option, a program wanting reasons wraps each call; vault.ern has 7 Either.fromOption wrappers.

K23. A string hole takes only a name: `let text = Io.show(value)` before the hole, in 6 of 10 programs.

K24. :load takes one module. After `:load Libsodium`, `Libsodium.SecretBox.randomKey()` is "unknown name", and `:browse Libsodium.SealedBox` says "no module Libsodium.SealedBox is in scope". 53 modules need 53 loads.

K25. ern unpack passes a manifest written for a later release: ern unpack of 0.13.0 and 0.12.0 says nothing over "ernest": "0.14.0"; only ern build refuses. Why K12 is late.

K26. ern build takes a load path another ern compiled, and ern run refuses it: ern build --load-path of 0.14.0 over a build 0.14.2 compiled exits 0; ern run then says `libsodium.erc: compiled by another build of ern`, naming neither release nor what to do.

K27. A foreign function's error reaches the reader as an Erlang term: K1's cause `{error,{"...randombytes.c",59},"Can't allocate memory"}`; pages can only quote how it begins. Nothing in the guide lets a library give such a cause its own text.

K28. Nothing in a program turns a fault into a value: six entry points run with --main to see six documented faults. Test.faults serves a test; a program reading limits from a file (K7) has no such tool.

K29. A message understood at once: `Io.show needs a.show, which show does not declare`, with its help line.
```

### C, the code reader, first half

```text
Worked in scratchpad/review/C1 with ern 0.14.0; edited nothing in the repository; make test in the copy exits 0. No design section the half's code fails to keep, and no code no section states.

## Defects

C1. No test holds the AES-instruction check in Aes256Gcm on a host that has the instructions. src/libsodium/aes256_gcm.ern:184 (and 239, 283, 312): `checkAvailable(isAvailable());`. Design §14: Aes256Gcm's seals and opens fault where the processor has no AES instructions, whatever their arguments; without the check the node dies of an illegal instruction (binding_defects.md). The whereAvailable tests reach the fault only on a processor without AES; limitsChecked calls checkAvailable(false) directly, not through seal. Shown: line 184 replaced by a comment, `ern build src`, `ern test --libs-dir erl build/libsodium/aes256_gcm.erc` → "18 cases, 0 failed". No known_issues line holds it. Fix: route the four functions through a private form taking `available`, tested with false; or a known_issues line in "The repository's own tests and tools".

C2. Aegis128L page false: src/libsodium/aegis128_l.ern:50 "A key is 16 bytes, unlike every other construction's in libsodium." ShortHash (short_hash.ern:72), IpCrypt.Deterministic (ip_crypt/deterministic.ern:75) and IpCrypt.NonDeterministic (ip_crypt/non_deterministic.ern:79) have 16-byte keys. Fix: "unlike the other AEAD constructions'".

(Already recorded, not reported again: the unchecked wiring of SecretStream.seal and the AEAD seal size checks; §2's fault causes checked once by hand.)

## Clarity

C3. Signature.publicKey and Signature.seed call foreign functions for work Bytes.slice does. signature.ern:198-216, libsodium_crypto_sign_ed25519:sk_to_pk/1 and sk_to_seed/1; in sign_ed25519.c both only memmove bytes 32–64 and 0–32 and return 0. secretKeyFromBytes (line 412) guarantees the halves. Each carries a fault that cannot happen ("libsodium answered no public key, and every secret key holds one"). Shown: scratchpad/review/C1/slice/main.ern prints #(true, true, true). Fix: PublicKey(Bytes.slice(secretBytes, seedSize, secretKeySize)) and Bytes.slice(secretBytes, 0, seedSize); drops two foreign functions and two faults.

C4. Two ways for a -1 that cannot come (principle 2). The later rule (log lines 161, 171, 201, 207, 2026-12-20): where libsodium's -1 cannot come, every foreign function declares its bytes or state and no function faults. This half still reads Foreign.Term and faults with its own cause in about 20 shims: Authentication.authenticate (authentication.ern:100-107); HmacSha256/512/512256 authenticateParts (hmac_sha256.ern:178-186; libsodium's HMAC final and crypto_auth return 0 unconditionally, auth_hmacsha256.c — same case as OneTimeAuthentication, which declares Bytes); Box.seal, sealShared, publicKey, sharedKey; SealedBox.seal; SecretBox.seal; Signature.sign, signDetached, signParts; the six AEAD modules' seal; KeyExchange.publicBytesOf. Their detached siblings declare the pair instead: Box.sealDetached, SecretBox.sealDetached, the session keys, KeyEncapsulation, SecretStream's push. The boundary's own cause is clear: "the return of foreign function lists:last/1 does not match Bytes: is -1" (scratchpad/review/C1/boundary/main.ern). Fix: the user picks one rule; recommended the later one, deleting the match-and-fault blocks.

C5. KeyExchange repeats Box's whole low-order check: key_exchange.ern:246-261 against box.ern:402-417 (publicKeyFromBytes, probeScalar, rawScalarmult, the comment). Log line 101 already calls it "box's test". Fix: Option.map(Box.publicKeyFromBytes(bytes), fn(_) = PublicKey(bytes)), dropping the second probe and its foreign function.

C6. tools/docs.ern (template's): `naming` binds `place` twice in one block (`let place = placeOf(file, index + 1); let place = "\{place}\{namer} names ";`); `measure` beside `sentenceMeasure` without saying it measures paragraphs (`paragraphMeasure`); `indentation` stands under "The paragraphs" but only commandStep uses it. Fix: the template's tracker.

Nothing in the Makefile, package.conf, .gitignore, .gitmodules or .github/.

## Ernest's

L1. A library cannot share a shape between its modules without publishing the shared module (principle 2). export is the only boundary (report §4.2), and every module under src/ gets a user page, so each module copies its helpers. Counts in this half: six AEAD modules 3,247 lines (XChaCha20Poly1305 and ChaCha20Poly1305Ietf differ in 116 lines once names are swapped); three HMAC modules 1,100 lines; four IpCrypt modules 1,327 lines, each repeating addressBytes and rawBin2ip; the `forged` test helper defined in 16 of 23 modules; checkMessageSize, isMessageSize, isCiphertextSize repeated across the six AEAD modules and SecretStream. Ask: a visibility limited to a library's own namespace, or modules parameterized over a construction's sizes and functions.

L2. Already answered (no new ask): Foreign has no tuple conversion; SecretStream's openedOf goes through erlang:tuple_to_list/1 and list_to_tuple/1 (one site plus one test); Ernest declined on #14 and named this route.

L3. A required form repeated (minor): 297 parameters in src/ written `Ctor(x) as name : T` where the body never uses `name`, there only so the signature shows a name, as guide/style.md asks.

No page unclear or silent; no toolchain defect.
```

### C, the code reader, second half

```text
Worked in scratchpad/review/C2/ernest-libsodium with ern 0.14.0; every mutation reverted, copy clean. Programs under scratchpad/review/C2/progs/, mutation script scratchpad/review/C2/mut/mutate.sh. Read all 29 modules (near-copies: one whole, others diffed); Makefile lines 1–330 whole, rest by grep; package.conf, .gitignore, .gitmodules, .github/ISSUE_TEMPLATE; tools/docs.ern header only (1–200). 13 guards broken: 11 caught (helpers' ignore range and NUL; padding blockSize<1; TurboShake128 domain 0 and 128; HKDF negative size; OneTimeAuthentication MAC length in verifies and verifiesParts; GenericHash minimum key; KeyDerivation maximum id; Keccak1600 size<0; MlKem768 probe); 2 not (C101, C102).

## Defects

C101. Scrypt: no test covers the `$` and salt checks of the hash text. scrypt.ern:271–273 in isHashText: `&& Bytes.get(bytes, settingSize) == Some(dollar) && List.all(Bytes.toList(Bytes.slice(bytes, Bytes.size(hashPrefix), settingSize)), isEncoding)`. Design §25: needsRehash answers true for a text that is no hash. Deleting the three lines leaves all 26 Scrypt cases passing; the tests' `garbled` text (595, 617) changes only the part after the setting. progs/scrypt/main.ern: a text with the `$` at byte 57 replaced, one with `*` in the salt: at 25e5c9a needsRehash answers #(true, true); with the lines removed #(false, false). Fix: add both texts to rehashUnderOtherLimits, expecting true.

C102. ChaCha20Ietf: the limit test calls the checkers, not xor or xorFromBlock. cha_cha20_ietf.ern:398–415, test limitChecked; its comment says "keystream, xor and xorFromBlock fault past 274877906944 bytes" but calls checkMessageSize directly. Deleting checkMessageSize from xor (168) and xorFromBlock (214) leaves all 17 cases passing; the cause `a message is 274877906944 bytes or shorter` would become the binding's badarg. A 256 GiB message can't be built in a test. Fix: the test's comment says the calls in xor and xorFromBlock are checked by reading; or route all three through one checked path whose use the test runs.

C103. Design §29 gives two outcomes for one input to ChaCha20Ietf.xorFromBlock: "answers None … where the block and the message's blocks pass the counter's room, 2^32 blocks for ChaCha20Ietf" and "ChaCha20Ietf's functions fault for a message or a size past 274877906944 bytes". Every message longer than 2^38 bytes passes the room from any block ≥ 0, so both apply; a block below 0 with such a message too. The code faults: checkMessageSize(size) comes before fitsCounter (cha_cha20_ietf.ern:213–216). The fault is redundant with fitsCounter, which refuses every such message. Fix (user's decision): drop checkMessageSize from xorFromBlock and narrow the sentence to keystream and xor; or §29 states the fault comes first.

## Clarity and code

C104. OneTimeAuthentication.verifiesParts declares its own foreign fn for what Helpers does: one_time_authentication.ern:223–228 `Bytes.size(mac) == macSize && rawMemcmp(mac, authenticateParts(parts)) == 0` with its own `foreign fn rawMemcmp … "libsodium_utils:memcmp/2"`. Helpers.areEqual is the same expression. memcmp/2 is bound five times: helpers, hmac_sha256, hmac_sha512, hmac_sha512256, here. Fix: Helpers.areEqual(mac, authenticateParts(parts)), drop rawMemcmp (HMAC modules are the first half's).

C105. Sha256.hash binds a NIF for work Ernest already does: sha256.ern:84–89 rawCryptoHash → crypto_hash_sha256/1. Crypto.sha256 answers the same (design §26; page line 12). Second way (principle 2). Fix (user's decision): write Crypto.sha256(message), or keep the binding and say why in the log.

C106. Ed25519 runs a full validity check where only the identity can fail: ed25519.ern:144–145, 195–228; add and subtract (and pointFromUniform, randomPoint) go through pointOf → is_valid_point (curve, canonical, main subgroup by a multiplication by L, not small order). The sum of two valid points fails only when it is the identity. progs/ed/main.ern, 2000 calls: Ed25519.add ≈40 µs; pointFromBytes alone ≈30 µs; Ristretto255.add ≈10 µs. Fix: in add and subtract compare the bytes with the identity <<1, 0:size(248)>> instead of pointOf.

C107. MlKem768 declares one host function twice and probes keys with a full encapsulation: ml_kem768.ern:258–259 and 323–324, enc_deterministic/2 at Foreign.Term and at #(Bytes, Bytes). publicKeyFromBytes (244–255) runs a whole encapsulation to learn whether every 12-bit number is below 3329; Ernest could do it over 1152 bytes, but the probe ties the answer to libsodium. fn secretBoxKey (218) has no comment. Fix: comment secretBoxKey; leave the probe or note the trade-off in the log; the double declaration comes from C119.

C108. Scrypt asks the binding for bounds the design fixes: scrypt.ern:180–199, limits calls four foreign fns (opslimit_min/max, memlimit_min/max) on every call, though §25 fixes the numbers and the test at 680–690 pins them. KeyDerivation, HKDF and GenericHash hold bounds as lets tested against the binding; PasswordHash does as Scrypt. `let dollar : Int = 36` (295) has no comment. Fix: bounds as lets pinned to the binding in sizesAreTheBinding; a comment on dollar.

C109. Two near-identical size checks in ChaCha20Ietf: cha_cha20_ietf.ern:151–155, 179–180, checkKeystreamSize and checkMessageSize differ only in the noun. Fix: one checkSize(size, noun), or inline once C103 is settled.

C110. "the shim" names the wrong function: one_time_authentication.ern:157 "which the shim answers first"; the glossary and guide §8.6 call the foreign fn the shim; here it names verifies. Also authentication.ern:182, signature.ern:493, 580, random_bytes.ern:230, secret_stream.ern:556. Fix: "which `verifies` answers first".

C111. Names: lambda parameter `one` shadows the test helper one(), the scalar 1: ed25519.ern:565, 569, 696; ristretto255.ern:515, 519; the add example in ed25519's doc block. `let negation =` (ed25519.ern:695) holds the sum of a point and its negation. Fix: first/second; sum.

C112. Examples wrap Io.show in a lambda: `fn(nonce) = Io.show(nonce)` at cha_cha20.ern:82, cha_cha20_ietf.ern:87, salsa20.ern:80, salsa2012.ern:83; first half: aes256_gcm:115, cha_cha20_poly1305:108, cha_cha20_poly1305_ietf:108, secret_stream:168. progs/misc/main.ern: Option.map(…nonceFromBytes(...), Io.show) builds and answers Some("<abstract>"). Fix: pass Io.show.

C113. The ShortHash module example is true whatever hash answers: short_hash.ern:47–50 `let index = number % 16; index >= 0 && index < 16` with `// => true`. Fix: show the index, or that two calls agree.

C114. Shake128 and Shake256 pages don't say a non-standard domain leaves FIPS 202: shake128.ern:1, 24–27; same in shake256.ern. Under a domain other than 31 the output is libsodium's extension. Fix: one sentence each.

C115. Design §24 reads as if Ristretto255 used Ed25519's scalars: "Its scalar functions are `Ed25519`'s, over the same L." Ristretto255 has its own Scalar and functions (ristretto255.ern:109, 258–396). Fix: "Its scalar functions are named and answer as `Ed25519`'s, over the same L."

C116. Errors sections break a code span across lines: x_salsa20.ern:102–109, x_cha_cha20.ern:107–112, turbo_shake128.ern:83–90 ("begins `foreign function` / `libsodium_crypto_stream:crypto_stream/3 raised` / `error:`"). Renders, reads ragged. Fix: reflow.

## Ernest's

C117. No way to share one module's shape: 4 XOF modules (361–366 lines; any two differ in 91–96), 4 SHA (201–213; 96–106), 6 stream ciphers (306–405; 111–185), 2 HKDF (376/377; 159). 16 modules as copies, each fix up to six times. Design §1 decides a module per function; Ernest has no parameterized module. Principles 2 and 5. Ask: a module stated once over its host module's name.

C118. No way to unwrap an Option with a fault's cause: `match o { Some(v) -> v | None -> fault("…") }` at 74 sites in 46 files; `fn bytesOf(hex)` alone in 18 modules. Prelude Option has isSome, isNone, withDefault, map, andThen, forEach (library.md:555–560). Ask: Option.expect(option, cause), or the same in Test; its fault stays at its line (principle 3).

C119. No Foreign.toTuple: ml_kem768.ern:258, 323; a host function answering {Ciphertext, Secret} | -1 is told apart only by Foreign.toInt, its tuple arm reachable only through a second foreign fn at #(Bytes, Bytes). library.md:589–596 lists toInt, toFloat, toString, toBytes, toBool, toList. Second way, forced (principle 2). Ask: Foreign.toTuple : (Term) -> Option(List(Term)).

No page opaque or silent; no message not understood.
```

### D, the documents reader

```text
The documents hold up well; mostly staleness between documents and facts with two owners; no place where the code breaks a number or an edge rule of the design.

Ran in scratchpad/review/D/ with ern 0.14.0: the README's *Using it* commands, with and without --libs-dir, with the binding's ebin but no NIF; make doc, make install and make uninstall into a private prefix copy; make under ern 0.13.0 and 0.12.0; tools/build/docs.erc (passes); ~90 spot checks of design §5–§30 in work/p2/main.ern and work/p3/main.ern, all matching but D10, D11, D15. Not checked (no network): SECURITY.md's private reporting enabled; #96 and #97 exist and are open; the template's newest tag. Read the log's headings only (the plan's pointers resolve), the first lines of two proposal READMEs (D3).

## Defects: false, stale, or wrongly owned

D1. design.md §2 promises a NIF the archive doesn't give on most systems; design and CHANGES.md silent. "A program that names the package in its package.conf, and one run against the installation's package, have both from the package (report §11.9)." src/libsodium.ern 57–62 the same. README.md:74 and known_issues.md:18 say the archive's NIF serves Linux x86-64 glibc 2.33+ alone; the fact has two holders, neither its owner; the normative document contradicts it; CHANGES.md 0.1.0 has no line (91167be and 1aad4b8 touched neither). known_issues.md is headed "not planned" and "what a first user meets is not here", yet plan.md:17 plans this line, and a first user on macOS or ARM meets it. `objdump -T erl/libsodium/priv/libsodium_nif.so | grep -o 'GLIBC_[0-9.]*' | sort -V | tail -1` → GLIBC_2.33. Fix: one sentence in §2 (which systems, what happens elsewhere), one line in CHANGES.md, README and known issues pointing at §2.

D2. design §8 and §12 say the library doesn't bind what §25 and §28 bind. §8:57 "Password hashing binds neither Argon2i as a choice nor scrypt." §12:97 "Key encapsulation binds neither ML-KEM768 alone nor a deterministic encapsulation." Fix: drop "nor scrypt" and "ML-KEM768 alone", or point at §25 and §28.

D3. docs/README.md:14 describes proposals/ falsely; CLAUDE.md:28 (template's) the same: "what is designed and not decided, a directory for each proposal, from the first one on." The 24 directories are each decided and built (box's README: "decided and built ... kept for its reasons in full"). plan.md:13 leans on one as authority: "is left, as proposals/libsodium/ scopes the package", against "Nothing in it is authoritative". Fix: proposals kept for their reasons once decided; the CLAUDE.md wording to the template.

D4. known_issues.md:10 omits Padding.pad from the untested memory faults. §21: "pad faults where the host refuses the memory the block size asks"; padding.ern has no test (its four tests at 107–172). The line's second sentence opens "design §8's and §9's faults were checked once by hand" then lists §20, §25, §29; §21 nowhere. Fix: add Padding.pad and §21, open the sentence with all its sections.

D5. plan.md:13 stale and holds a scope rule the design doesn't: "Each item designs its section's functions from libsodium's documentation and the binding's modules, and builds them with their tests and pages." Line 11 says every section is built; milestone 8 has no such item. The rule "A function the binding has and libsodium's documentation does not ... is left" lives only here and in a proposal; §1 states only "stops where the binding stops". Unused binding modules it excuses: libsodium_crypto_verify_16, _32, _64, libsodium_crypto_core_hsalsa20, libsodium_crypto_hash, libsodium_runtime. Fix: delete the paragraph and give §1 the sentence.

D6. CHANGES.md: line 12 "Box, SecretBox and PasswordHash draw their nonces and salts through it" — eight modules now (also XChaCha20Poly1305, Aegis256, Aegis128L, XSalsa20, XChaCha20, Scrypt; `grep -rn -B1 'RandomBytes.draw' src`). Line 34 Keccak1600 cites "§4, §30"; §4 is keys, nonces, salts; Keccak1600 has only State. Line 13 Signature cites §5 for "Libsodium.Box converts a signing key pair"; §5 never mentions publicKeyFromSignature or secretKeyFromSignature; §10 does. Fix: RandomBytes line as §9 writes it; drop §4 from Keccak; drop §5 from Signature or state the two functions in §5.

D7. README.md:59 misquotes the binding's README: "The binding's own README names only a C compiler and make." erl/libsodium/README.md:49: "Building requires a C compiler, make, and Erlang/OTP 27 or later." Fix: "names a C compiler, make and Erlang/OTP 27, and not the autotools".

D8. docs/README.md:17 treats known_issues.md as not yet written: "known_issues.md, from its first line", unlinked; the file exists with seven lines; language_feedback.md beside it is linked. Fix: link it, drop "from its first line".

D9. The module list lives in two files, three times: README.md 7–36 and src/libsodium.ern's doc block 4–52 are the same 30 bullets; the block's See also (85–108) lists every module again. Fix: the README names the families and points at the module page make doc writes.

D10. design §14 states open's limit wrongly. Line 126: "open and openDetached answer None for a ciphertext longer than it." For open the code refuses past the limit plus macSize (isCiphertextSize, aes256_gcm.ern:255; test at 536). As written the longest sealed message wouldn't open. Fix: "open for a ciphertext longer than the limit and macSize, openDetached for one longer than the limit".

D11. design §21 states fromHex's skipping too narrowly. Line 178: "skipping each character of ignore between two pairs of digits". fromHex(":0a", ":") and fromHex("0a:", ":") both answer Some(<<10>>); only "0:a" answers None (work/p2/main.ern, "21 hex"). Fix: "skipping each character of ignore that does not split a pair of digits".

D12. design.md:3 promises processes the library doesn't have: "its processes and what each owns, its types, what each module owns". No section mentions a process. Template's opening left in the copy. Fix: cut "its processes and what each owns".

D13. assets/README.md:3 implies a library's installation carries the icon: "The archive and the installation leave it out", of social.png. A library's make install stages only package.conf, VERSION, src/, ebin/, priv/ (Makefile 498–512), confirmed in the installed tree; neither picture is installed. Fix: "The archive leaves it out, and a library's installation carries neither picture."

D14. Smaller facts in two places:
- plan.md 11 and 24–30: Where we are lists each milestone's sections, and so does the table; already differ (only the table has "and HKDF").
- design §14:126 and known_issues.md:13 both hold "AES256-GCM with precomputation is not bound"; no other "binds neither" has a known-issues line.
- The build's needs ("a C compiler, make, autoconf, automake and libtool") in README.md:59 and CHANGES.md:7.
- The pin "3.0.1" in plan.md:9, CHANGES.md:7, binding_defects.md:3.
- CHANGES.md:3 restates release.md step 6 on how the note is written.
- Template's: the make targets in the README's Building block, the Makefile's header and build.md:7; "Until 1.0 a later release may refuse" in README.md:42, CLAUDE.md and build.md:15.
- Template's: the documents and what each holds are listed in CLAUDE.md's Where a fact lives and docs/README.md; the first has no line for docs/binding_defects.md, a document the copy added.

## Clarity

D15. design §1 gives a naming rule the modules don't follow. Line 7: "Each page ... is a module under Libsodium, named for the page." Box, SecretBox, RandomBytes, SecretStream are named for libsodium's functions; X25519 and Ed25519 for the primitive; §30's HChaCha20 is part of the key derivation page and Keccak1600 is no page. (Page titles recalled, not fetched; the README's bullets agree.) README.md:5 says "a module each" before bullets naming up to six modules. Fix: "named for the page or for libsodium's name of its functions", and state §30's two.

D16. The glossary (254–264) leaves recurring names unsettled, against "one for each concept": "ciphertext" defined by seal and encapsulate alone, but §16's IpCrypt encrypt answers ciphertextSize bytes; "size" defined as "a constant's count of bytes" but also the parameter for bytes asked in hash, expand, deriveKey, keystream, extract, while RandomBytes.draw(count) and bytesFromSeed(seed, count) use count; §17 "hash", §19 "fingerprint", §26 "digest" for the same kind of answer, CHANGES.md calls GenericHash's a fingerprint; "MAC" used in 14 modules, not in the glossary, while Tag in §13 means something else; Box.sharedKey(peer, secretKey) (§5) and X25519.multiply(secretKey, publicKey) (§22) take the same pair in opposite order under different names; HChaCha20.derive(input, key) and KeyDerivation.deriveKey(key, ...) use two verbs and put the key at opposite ends. Fix: decide each and give it a glossary line.

D17. design §9:63 gloss narrower than the code: "A module of the library that draws random bytes itself, a nonce or a salt" leaves out MlKem768.keyPair (a seed) and HChaCha20.randomKey (a key). Fix: "such as a nonce or a salt".

D18. design §4:19 "A section's constants are sizes in bytes". PasswordHash.interactive, moderate, sensitive and Scrypt.interactive, sensitive are exported Limits constants. Fix: "sizes in bytes, but for the levels of §8 and §25".

D19. README.md:38 links docs/plan.md, which the archive leaves out (build.md:49); line 78 already avoids this for docs/README.md. Fix: unlinked, "in the repository".

D20. README.md:48–49 describe make test without its first step: ern format --check fails the target for a module not laid out; the Makefile's header calls it "the layout". Fix: add "the layout".

D21. docs/README.md marks only two of five template documents (9, 13: build.md, writing.md; agents.md, release.md, full_review.md are template's too); lists THIRD_PARTY_LICENSES and not LICENSE. Template's: release.md and full_review.md don't say they're the template's in their openings, as the other three do.

D22. known_issues.md:10 "ulimit -v must leave the host's BEAM about 16 GB": here, 24 cores, a run starts under ulimit -v 8000000 and fails under 4000000 ("Failed to create dirty io scheduler thread"). Fix: say it depends on the host's cores, or give the measured floor.

D23. Template's, full_review.md 26–32: no reader's area holds THIRD_PARTY_LICENSES or LICENSE; K reads the README, C the code, D "every tracked Markdown document". THIRD_PARTY_LICENSES makes checkable claims ("libsodium is built whole, so every part named below is in the NIF") nobody reads. Fix: give D the tracked documents that aren't Markdown.

## Ernest's

D24. ern install carries a package's native code and no license: report §11.9 (toolchain.md:736) copies package.conf, VERSION, src, ebin, priv; the installed libsodium holds priv/libsodium_nif.so with ISC and MIT code and no THIRD_PARTY_LICENSES. A gap beside #97.

D25. Modules of one shape can't share code: 29 of 52 modules are near copies in seven families (6 AEAD, 6 stream ciphers, 4 XOF, 4 SHA, 4 IpCrypt, 3 HMAC, 2 HKDF). aegis256/aegis128_l 520 lines, 110 differ; shake128/shake256 361, 90; hmac_sha256/hmac_sha512 361, 91; cha_cha20_poly1305 and IETF 528, 103. Nothing lets a module be written once over a set of foreign functions, sizes and its own abstract types.

D26. A bytes-backed abstract type costs the same four declarations each time: 59 xFromBytes/xToBytes pairs, each a type, a size constant, a length check, an unwrap.

D27. Test helpers copied into each module: bytesOf(hex) (Bytes.fromHex or a fault) in 18 modules, forged in 18, partsOf in 9, drawnNonce in 7. A helper can't be shared without exporting it onto the pages. No function answers an Option's value or faults with a cause; Option has only withDefault, map, andThen, forEach.

D28. A foreign library's constants are written as literals and then held by tests: 158 test-only `foreign fn binding...` across 40 tests named ...AreTheBinding, of 458 foreign fn in all.

D29. A NIF's "bytes or -1" answer decoded by hand at each site: 74 Foreign.Term, 70 Foreign.toBytes.

D30. `unknown name Int.parse` gives no hint; the function is String.toInt, found only by searching report/library.md. The other three messages met each said what to write (++ → <>, a match clause without |, Os.arguments()).

D31. Already carried, not rechecked: language_feedback.md's two lines, #96 and #97.

## Template's findings

D3 (the CLAUDE.md wording), D14 (its last two bullets), D21 (release.md and full_review.md), D23. D12 and D13 are template text in files the copy owns.

Work under scratchpad/review/D/: work/p1–p4, prefix, old. Nothing in the repository touched.
```

### S, the security reader

```text
Worked in scratchpad/review/S/ernest-libsodium with ern 0.14.0; edited nothing. Programs under scratchpad/review/S/progs/, built `ern build --load-path <copy>/build main.ern`, run `ern run --load-path <copy>/build --libs-dir <copy>/erl main.erc`. Nothing run that asks more memory than the host has; memory claims read from the code.

## Defects: real exposures

S1. PasswordHash.matches runs whatever passes and memory the stored text names, with no bound. password_hash.ern:247–248 `couldBeHash(hash) && rawStrVerify(hash, password) == 0`; design §8. couldBeHash checks only length (under 128) and no NUL; libsodium's argon2_verify hashes under the text's own t (up to 2^32−1) and m (up to 0xFFFFFFFF KiB, ~4 TiB). Time, progs/argon/main.ern at m=8 KiB: t=4294967 took 4.76 s, linear in t, so t=4294967295 ≈ 80 minutes a call. At 64 MiB (progs/argonpass/main.ern) ≈19 ms a pass, so the same t ≈ 2.6 years. Memory: Argon2 maps with mmap(... MAP_POPULATE) (argon2-core.c:103); under Linux's default overcommit a text whose m is near RAM plus swap is granted and filled at once, and the OOM killer, not a fault, ends the node. Each call holds one dirty CPU scheduler (one per processor, runtime.md §12) until it returns; killing the caller frees nothing, so a few texts stall every long native call on the node. The page says only "matches under the limits its text records"; §8 says nothing of what matches costs; the log treats the stored text as adversarial for faults ("a stored text never chooses a fault") but not for cost. Mitigation that works: needsRehash(text, programLimits) answered true for every forged text (libsodium compares t and m). Fix: §8 and the page state the text chooses the cost, and a text from another party is matched only after needsRehash(text, limits) answers false; otherwise matches takes a bound and answers false past it.

S2. Scrypt.matches has the same hole through N, r and p. scrypt.ern:255–256 `isHashText(hash) && rawStrVerify(hash, password) == 0`; design §25. isHashText checks shape only; escrypt_r runs the text's N (up to 2^31), r and p (r×p < 2^30), allocating 128·r·(N+p) bytes with MAP_POPULATE (scrypt_platform.c:50). progs/scrypt/main.ern, rewriting a real $7$ text: N=2^10, r=1, p=16384: 4.9 s at ~2 MiB; N=2^14, r=1, p=1024: 4.6 s vs 0.27 s at N=2^10, linear in N·r·p; so N=2^20, p=2^20 ≈ 3.7 days at ~256 MiB. needsRehash(text, interactive) answered true for each forged text. Fix: as S1, in §25 and the page.

S3. A Box.PublicKey has a second encoding that == calls a different key and that opens the same boxes. box.ern:402–414: publicKeyFromBytes accepts any bytes whose X25519 product under probeScalar is non-zero; box.ern:88 derives equality; design §4/§5. X25519 ignores bit 255 and reduces mod 2^255−19, so bytes with bit 255 set (and u ≥ p for small u) are accepted as a distinct PublicKey. progs/boxkey/main.ern sets the top bit of Alice's key: `other == alice: false`, `opens under other: Some(<<104, 101, 108, 108, 111>>)`, X25519 products equal. Exposure: a party in the middle flips the sender-key field and the box still opens; per-sender bookkeeping keyed on the key's bytes misses it (a replay cache of (sender, nonce), a revocation list, one session per key). KeyExchange (key_exchange.ern:246) accepts the same encodings; its session keys hash the key bytes, so there only an inequality of the same key. X25519's tests know the top bit is "read past" (x25519.ern:209) but check only low order. Fix: publicKeyFromBytes in Box (and KeyExchange) answers None for bytes with bit 255 set or a number of 2^255−19 or more; no key libsodium makes has either.

S4. Padding.unpad faults where §21 promises None. padding.ern:91–92 `if blockSize < 1 || Bytes.size(padded) % blockSize != 0`. For no bytes 0 % blockSize is 0, so <<>> with a block size of 2^64 or more reaches the binding, which raises badarg. progs/unpad/main.ern: unpad(<<>>, 16) → None; unpad(<<1,2,3>>, 2^64) → None; unpad(<<>>, 2^64) → `faulted: foreign function libsodium_utils:unpad/2 raised error:badarg`. Fix: also None where Bytes.size(padded) < blockSize, which libsodium refuses anyway.

## Defects: hardening

S5. Sizes from the caller are bounded only by the host, and "faults where the host refuses" is not what happens below RAM plus swap. Design §8, §9, §20, §21, §25, §29. RandomBytes.draw (random_bytes.ern:80) and bytesFromSeed (to 256 GiB); every stream cipher's keystream (ChaCha20Ietf to 256 GiB); the XOF modules' hash and hashParts; PasswordHash.deriveKey (size to 4 GiB, limits to 4 TiB); Scrypt.deriveKey and deriveKeyWithParameters; Padding.pad. A size taken from another party (a requested output length, a block size) is granted under Linux's default overcommit and written, and the node can be OOM-killed. known_issues.md mentions overcommit only as a matter for the tests. Not run. Fix: the design says the node may end where the host grants what it cannot back, and each page tells a program to bound a size it takes from another party.

S6. HmacSha256, HmacSha512 and HmacSha512256 take a key of no bytes. hmac_sha256.ern:226, hmac_sha512.ern:232, hmac_sha512256.ern:233 `keyFromBytes(bytes) = Key(bytes)`; design §15 "a key is any bytes". progs/hmac/main.ern MACs under keyFromBytes(<<>>), and verifies answers true for a MAC anyone can compute; an empty key from configuration is taken silently. Fix: keyFromBytes answers None for no bytes, or the page says so; a design choice for the user.

## Clarity

S7. §8 and §25 don't say matches answers false where the host refuses the memory a text asks: str_verify answers −1 on ARGON2_MEMORY_ALLOCATION_ERROR or a failed alloc_region, so a genuine hash under limits the host can't afford reads as a wrong password; hash and deriveKey fault for the same refusal. Read, not run. Fix: one sentence in each section.

S8. §21 says fromHex skips ignored characters "between two pairs of digits", but leading and trailing ones are skipped too. progs/b64/main.ern: fromHex(":0a", ":") and fromHex("0a:", ":") both answer Some(<<10>>); mid-pair "0:a0b" answers None. Fix: "before, between and after pairs of digits".

S9. Padding.pad with a block size of 2^64 or more faults with the binding's badarg, not a memory refusal. progs/unpad/pad.ern: `faulted: foreign function libsodium_utils:pad/2 raised error:badarg`. §21 names only the host's refusal. Fix: §21 names both, or pad checks the bound first with its own cause.

## Ernest's

S10. A foreign return's mismatch writes the host's term into the fault's cause (runtime.md §12.3, up to 80 characters). progs/badarg/main.ern declares erlang:list_to_tuple/1 as #(Bytes, Int): faults `... does not match #(Bytes, Int): field 2, is <<"PLAINTEXT">>`. For a crypto binding, any answer off its declared shape puts key or plaintext bytes into logs; nothing in this library reaches that today. A foreign raise writes no arguments (`raised error:badarg`, frames only). Principle 1. Ask: name the part and the term's type, not a binary's bytes, or let a declaration withhold it.

S11. The report is silent on a process ended while inside a long native call: runtime.md §12 says one scheduler per processor serves long native calls; nothing says a kill, or a timeout around the call, leaves that scheduler busy until the call returns. A program can't learn that wrapping matches in a timeout bounds nothing. Principle 3.

S12. Foreign reads no tuple from a Term (Appendix E.12): SecretStream.openedOf checks a -1 | {State, Bytes, Int} answer by a round trip through erlang:tuple_to_list and list_to_tuple (secret_stream.ern:403). One site. Ask: Foreign.toTuple, or a check of a Term against a type.

S13. Forms repeated: a binding's "−1 or bytes" answer needs a Foreign.Term declaration and `match Foreign.toBytes(raw…) { Some(x) -> … | None -> … }`: 29 sites, since a foreign fn can't declare a union return. The size-checked xFromBytes: 47 sites. The identity xToBytes: 59 sites.

S14. A bit-syntax message not understood: `<<head:31/bytes, last>>` gave a helpful "a size is written size(31)"; the resulting `<<head:size(31):bytes, last>>` gave only `expected ',' or '>>' instead of ':'`, with no help that specifiers join with `-`.

## Checked and found sound

Every open, verify, decrypt and decapsulate path checks lengths before the binding. Each sodium_misuse an input length can reach is guarded (stream and secret stream, ChaCha20-IETF in AEAD and stream, deterministic random bytes, BLAKE2b and PBKDF2 sizes). MACs and tags compared in constant time (sodium_memcmp, crypto_*_verify). Signature.secretKeyFromBytes refuses a mismatched public half. Ed25519 and Ristretto255 points canonical and refused off the main subgroup; ML-KEM's modulus check and X-Wing's low-order check run in publicKeyFromBytes. Base64 and hex decoding strict on padding and trailing bits. Every fault text is a literal; Io.show writes <abstract> for each key and state. The binding copies each state before using it and wipes it on free. libsodium uses sysrandom (getrandom), thread-safe.
```
