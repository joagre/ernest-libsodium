# Design

How the program is arranged, stated as rules: its types, what each module owns, and the glossary of its names. This is the program's normative document; where the code and this differ, this is corrected first, then the log, then the code (CLAUDE.md, *Who decides*). Each section has a test whose comment names it, `// design §n: ...`, and every `design §n` in a module's comment names a section; `make test` holds both.

## 1. What the library does

Libsodium binds libsodium, the cryptography library, under the namespace `Libsodium`. It stands on the Erlang binding `libsodium`, a submodule at `erl/libsodium`, whose NIF compiles libsodium in. It binds each section of libsodium's documentation that the binding covers, but for what a section below leaves unbound, and stops where the binding stops. A function the binding has and libsodium's documentation does not name is left.

Each page of that documentation it binds is a module under `Libsodium`, named for the page or for libsodium's name of its functions, as `Box` is, but for the page that converts Ed25519 keys to X25519, which is bound in `Box`, the module of the keys it makes. A page whose functions share one shape binds a module for each, named for its function, as HMAC-SHA-2's binds `HmacSha256`, `HmacSha512` and `HmacSha512256`. The page of IP address encryption binds a module for each of its variants, under `Libsodium.IpCrypt`. It holds no C of its own.

`examples/` holds a whole program for each use a program comes to the library for first, and `make test` builds and runs each. The README lists them.

## 2. The binding and its NIF

A program that calls the library runs with the binding's `ebin` on its load path, and the binding loads its NIF from the `priv` beside that `ebin`. A program that names the package in its `package.conf`, and one run against the installation's package, have both from the package (report §11.9). The archive's NIF loads on the machines the README names, and elsewhere a call faults as one whose NIF did not load. A run in this repository takes them from `erl/`, by `--libs-dir erl`.

A call run without the binding's `ebin` faults with the cause `foreign function m:f/n: no module m on the load path`, `m` the binding's module that the function calls. A call whose NIF did not load faults with the cause `foreign function m:f/n raised error:undef`, and the host reports on standard error why the NIF did not load. A defect in the C code of libsodium or of the binding ends the node that loaded the NIF. A size or a cost another party chooses is the program's to bound: libsodium asks the host for the memory it names, and a host that grants memory it cannot back ends the node. The page of each function that takes such a size states it.

## 3. The version

`Libsodium.version()` answers the version of the libsodium that the binding compiles in, as libsodium's `sodium_version_string` writes it.

## 4. Keys, nonces and salts

A section's keys, nonces and salts are abstract types of the section's module, a type to a role. Only the module makes one: by its functions, and by a conversion from bytes, `publicKeyFromBytes` and its kin, that answers `None` for bytes of the wrong length or that the section's rule refuses. A value made from bytes never holds a longer message that they were cut from. A conversion to bytes, `publicKeyToBytes` and its kin, answers the bytes libsodium writes.

A public key's type derives equality, and no other key's type, no nonce's and no salt's does.

Two parties who count nonces have a key for each direction, and a nonce kept as a counter outlives a restart, which the page of `Helpers` states and the pages that count nonces point to. A ciphertext opens at either end of a key that both directions share, and any number of times, which the page of each module that seals under such a key states. A MAC, a signature, a sealed box and an encapsulated key are taken again when they are sent again, which their pages state. `Io.show` writes each key, nonce and salt as `<abstract>`. No key is wiped: its bytes stay in the node until the host collects them. A section's constants are sizes in bytes, named for what they measure, `nonceSize`, but for the levels of §8 and §25.

## 5. Box

`Libsodium.Box` binds libsodium's public-key authenticated encryption, `crypto_box`, over X25519, XSalsa20 and Poly1305. Its types are `PublicKey`, `SecretKey`, `Nonce` and `SharedKey`. Its sizes are `publicKeySize`, 32, `secretKeySize`, 32, `nonceSize`, 24, `macSize`, 16, and `seedSize`, 32.

`keyPair()` answers a key pair drawn at random. `keyPairFromSeed(seed)` answers the key pair of a seed of `seedSize` bytes, and `None` for any other seed. `publicKey(secretKey)` answers the public key of a secret key. `randomNonce()` answers a nonce drawn at random. A nonce seals at most one message between two key pairs, in either direction, which the module's page states and nothing checks. Both directions share one key.

`seal(message, nonce, recipient, sender)` answers the message sealed from the sender's secret key to the recipient's public key, `macSize` bytes longer than the message. `open(ciphertext, nonce, sender, recipient)` answers the message, and `None` for a ciphertext that does not open under those keys and that nonce, whatever its length. `sealDetached` answers the ciphertext, as long as the message, and the MAC apart. `openDetached` takes them apart, and answers `None` for a MAC that is not `macSize` bytes too. `seal` answers the MAC that `sealDetached` answers followed by its ciphertext.

`sharedKey(peer, secretKey)` answers the key that a public key and a secret key share, the same at both ends. `sealShared`, `openShared`, `sealSharedDetached` and `openSharedDetached` seal and open over it as the four above do over the two keys, and each opens what its counterpart over the two keys seals.

`publicKeyFromBytes` answers `None` for a public key of low order, to which libsodium refuses to seal, and for one with its highest bit set or a number of 2^255 − 19 or more, a second encoding of another key. `secretKeyFromBytes` and `nonceFromBytes` check the length alone. A shared key has no conversion. Box binds neither the NaCl interface nor the XChaCha20 box.

## 6. Sealed box

`Libsodium.SealedBox` binds libsodium's sealed boxes, over `Box`'s key types. `seal(message, recipient)` answers the message sealed to the recipient's public key, `overheadSize`, 48, bytes longer than the message, which names no sender. Each seal draws a key pair of its own, so two seals of one message differ. `open(ciphertext, publicKey, secretKey)` answers the message, and `None` for a ciphertext that does not open under that key pair, whatever its length.

## 7. Secret box

`Libsodium.SecretBox` binds libsodium's secret-key authenticated encryption, `crypto_secretbox`, over XSalsa20 and Poly1305. Its types are `Key` and `Nonce`. Its sizes are `keySize`, 32, `nonceSize`, 24, and `macSize`, 16.

`randomKey()` answers a key drawn at random, and `randomNonce()` a nonce drawn at random. A nonce seals at most one message under a key, and a key serves secret boxes alone, which the module's page states and nothing checks.

`seal(message, nonce, key)` answers the message sealed under the key and the nonce, `macSize` bytes longer than the message. `open(ciphertext, nonce, key)` answers the message, and `None` for a ciphertext that does not open under that key and that nonce, whatever its length. `sealDetached` answers the ciphertext, as long as the message, and the MAC apart. `openDetached` takes them apart, and answers `None` for a MAC that is not `macSize` bytes too. `seal` answers the MAC that `sealDetached` answers followed by its ciphertext.

`keyFromBytes` and `nonceFromBytes` check the length alone. Secret box binds neither the NaCl interface nor the XChaCha20 secret box.

## 8. Password hashing

`Libsodium.PasswordHash` binds libsodium's password hashing, `crypto_pwhash`, over Argon2id. Its types are `Salt` and `Limits`. Its size is `saltSize`, 16.

`interactive`, `moderate` and `sensitive` are libsodium's three levels of limits: 2 passes over 64 MiB, 3 over 256 MiB and 4 over 1024 MiB. The module's page states the time libsodium's documentation gives the two larger, about 0.7 and 3.5 seconds. `limits(operations, memory)` answers the limits of that many passes over that many bytes, and `None` for a count outside libsodium's range. `operations` and `memory` answer the two counts back. libsodium counts memory in whole KiB, so the bytes past the last whole KiB change no hash and no key. A `Limits` has no equality, and `Io.show` writes it as `<abstract>`.

`hash(password, limits)` answers the text that verifies the password, under libsodium's default algorithm and a salt it draws: ASCII, shorter than 128 bytes, and another text at each call. `matches(hash, password)` answers whether the text verifies the password, a text hashed under Argon2i or in more lanes among them, and `false` for a text that is no hash or whose memory the host refuses.

The text chooses the passes, the memory and the lanes `matches` spends, so a program matches a text another party could write only after `needsRehash(hash, limits)` answers `false`, which the module's page states. A program that raises its limits accepts a text that any limits it has used answer `false` for, and hashes the password again under the new ones once it matches. `needsRehash(hash, limits)` answers whether the text was hashed under other limits or under an algorithm that is no longer the default. It answers `true` too for a text of more lanes than the one that `hash` writes, since lanes raise what `matches` spends, and for a text that is no hash.

`randomSalt()` answers a salt drawn at random. `deriveKey(password, salt, limits, size)` answers the key of `size` bytes that the password and the salt give under the limits and Argon2id 1.3, the same at every call, and `None` for a size outside 16 to 2^32 − 1. `saltFromBytes` checks the length alone.

`hash` and `deriveKey` fault where the host refuses the memory the limits or the size ask, and for a password longer than 2^32 − 1 bytes. Password hashing binds no choice of Argon2i.

## 9. Random data

`Libsodium.RandomBytes` binds libsodium's random data, `randombytes`, from the operating system's generator. Its size is `seedSize`, 32. Its page names Ernest's `Crypto.randomBytes`, a second way to random bytes that needs no libsodium.

`draw(count)` answers `count` bytes drawn at random, and a count below 0 is 0. `drawInt(bound)` answers a number drawn at random from 0 to below the bound, uniform for a bound from 1 to 2^32, and faults for any other bound. `bytesFromSeed(seed, count)` answers the first `count` bytes of the stream a seed of `seedSize` bytes gives, the same at every call, and `None` for a seed of another length or a count above 2^38. `draw` and `bytesFromSeed` fault where the host refuses the memory. A module of the library that draws random bytes itself, such as a nonce or a salt, draws them through `draw`, where libsodium does not draw them.

Random data binds neither `close`, `stir` nor the choice of the generator.

## 10. Signatures

`Libsodium.Signature` binds libsodium's public-key signatures, `crypto_sign`, over Ed25519. Its types are `PublicKey`, `SecretKey` and `Parts`. Its sizes are `publicKeySize`, 32, `secretKeySize`, 64, `signatureSize`, 64, and `seedSize`, 32.

`keyPair()` answers a key pair drawn at random. `keyPairFromSeed(seed)` answers the key pair of a seed of `seedSize` bytes, and `None` for any other seed. `publicKey(secretKey)` and `seed(secretKey)` answer the public key and the seed that a secret key holds.

`sign(message, secretKey)` answers the signature followed by the message. `open(signedMessage, publicKey)` answers the message, and `None` for a signed message that does not verify under the key, whatever its length. `signDetached(message, secretKey)` answers the signature alone. `verifies(signature, message, publicKey)` answers whether the signature verifies the message under the key, and `false` for a signature that is not `signatureSize` bytes. A signature is `Bytes`, the same at every call for one message and one key.

`startParts()` answers a message of no parts, and `addPart(parts, part)` the message with one more part. No function changes the parts it takes. `signParts` and `verifiesParts` sign and verify the whole, wherever it was split, as `signDetached` and `verifies` do, under Ed25519ph, so a signature made in parts verifies only in parts. A `Parts` is bound to its node (report §3.11) and has no equality, and `Io.show` writes it as `<abstract>`.

`publicKeyFromBytes` answers `None` for bytes that libsodium's `crypto_core_ed25519_is_valid_point` refuses: no canonical encoding of an Ed25519 point of the main subgroup, or one of small order, which no key pair has. `secretKeyFromBytes` answers `None` for bytes whose second half is not the public key of the first. `Box.publicKeyFromSignature` and `Box.secretKeyFromSignature` answer the box's keys of a signature's keys, a pair that X25519 agrees on, and neither fails. Each module's page states that distinct key pairs for signing and for boxes are better where a program can afford them. The pages of `Box`, `SealedBox`, `Signature`, `KeyExchange` and `X25519` state that libsodium calls them not post-quantum secure.

## 11. Key exchange

`Libsodium.KeyExchange` binds libsodium's key exchange, `crypto_kx`, over X25519 and BLAKE2b. Its types are `PublicKey`, `SecretKey` and `SessionKeys`. Its sizes are `publicKeySize`, 32, `secretKeySize`, 32, and `seedSize`, 32.

`keyPair()` answers a key pair drawn at random. `keyPairFromSeed(seed)` answers the key pair of a seed of `seedSize` bytes, and `None` for any other seed. A key pair of a seed is not box's of the same seed.

`clientSessionKeys(secretKey, server)` and `serverSessionKeys(secretKey, client)` answer the `SessionKeys` a party shares with its peer, from the party's secret key and the peer's public key, the same at every call. New session keys take a new key pair, which the module's page states and nothing checks. Its named fields are `incoming`, the key that opens what the peer seals, and `outgoing`, the key that seals what the party sends, each a `SecretBox.Key`. The client's `incoming` is the server's `outgoing`, and its `outgoing` the server's `incoming`. Each function computes the party's own public key from its secret key. Secret box's rule for a nonce holds under each key. `SessionKeys` has no equality, and `Io.show` writes its keys as `<abstract>`.

`publicKeyFromBytes` answers `None` for every key `Box.publicKeyFromBytes` refuses, so neither function fails. `publicKey(secretKey)` answers the public key of a secret key. `secretKeyFromBytes` checks the length alone. Key exchange binds no single key for both directions.

## 12. Key encapsulation

`Libsodium.KeyEncapsulation` binds libsodium's key encapsulation, `crypto_kem`, over X-Wing, ML-KEM768 with X25519. Its types are `PublicKey` and `SecretKey`. Its sizes are `publicKeySize`, 1216, `secretKeySize`, 32, `ciphertextSize`, 1120, and `seedSize`, 32.

`keyPair()` answers a key pair drawn at random. `keyPairFromSeed(seed)` answers the key pair of a seed of `seedSize` bytes, and `None` for any other seed. A secret key is its seed.

`encapsulate(publicKey)` answers a ciphertext and the `SecretBox.Key` it encapsulates, another pair at each call. `decapsulate(ciphertext, secretKey)` answers the key, and `None` for a ciphertext that is not `ciphertextSize` bytes or whose X25519 part is of low order, which libsodium refuses. A ciphertext of the right size that is not the one `encapsulate` answered gives a key that opens nothing, so the module's page states that only an opened box proves the ciphertext, and that anyone with the public key encapsulates, so key encapsulation authenticates no sender.

`publicKeyFromBytes` answers `None` for a public key that libsodium refuses to encapsulate to, so `encapsulate` never fails. It answers `None` too where the key's last 32 bytes, its X25519 part, are a key that `Box.publicKeyFromBytes` refuses, so a public key has one encoding. `secretKeyFromBytes` checks the length alone. Key encapsulation binds no deterministic encapsulation, and ML-KEM768 alone is §28's.

## 13. Encrypted streams

`Libsodium.SecretStream` binds libsodium's encrypted streams, `crypto_secretstream_xchacha20poly1305`: a sequence of messages under one key, which a reader opens only in order, whole and unchanged. Its types are `Key`, `Sealer`, `Opener` and `Tag`. Its sizes are `keySize`, 32, `headerSize`, 24, and `overheadSize`, 17.

`randomKey()` answers a key drawn at random. A key serves encrypted streams alone, which the module's page states and nothing checks. `startSealing(key)` answers a sealer and the stream's header, which the reader needs and which need not be secret, and another header at each call, so one key seals many streams. A header and its ciphertexts open again, and at the sealer's own end too. So each direction has a key of its own, and a reader takes a header once, which the module's page states and nothing checks. `seal(sealer, message, additionalData, tag)` answers the sealer of the next message and the ciphertext, `overheadSize` bytes longer than the message. A sealer seals one message, since a sealer sealed twice repeats its keystream, which the module's page states and nothing checks. `seal` faults for a message longer than 274877906816 bytes, past which libsodium aborts the node.

`startOpening(header, key)` answers an opener, and `None` for a header that is not `headerSize` bytes. `open(opener, ciphertext, additionalData)` answers the opener of the next ciphertext, the message and its tag. It answers `None` for a ciphertext that does not open there, whatever its length, and for one whose tag is none of the four. No function changes the opener it takes.

`Tag` is `Message`, `Push`, `Rekey` or `Final`, and has equality. A `Final` tag ends the stream, and the functions go on past it as libsodium's do. `rekeySealer` and `rekeyOpener` derive a new key without a tag, which a program does at the same place at both ends. A `Sealer` and an `Opener` are bound to their node and have no equality, and `Io.show` writes each as `<abstract>`. `keyFromBytes` checks the length alone.

## 14. AEAD

Six modules bind libsodium's AEAD constructions, a page each, all of one shape. Each has the types `Key` and `Nonce` and the sizes `keySize`, `nonceSize` and `macSize`, and refuses a message longer than its limit:

| Module | `keySize` | `nonceSize` | `macSize` | Longest message, in bytes |
|---|---|---|---|---|
| `Libsodium.XChaCha20Poly1305` | 32 | 24 | 16 | 18446744073709551599 |
| `Libsodium.Aegis256` | 32 | 32 | 32 | 2305843009213693951 |
| `Libsodium.Aegis128L` | 16 | 16 | 32 | 2305843009213693951 |
| `Libsodium.Aes256Gcm` | 32 | 12 | 16 | 68719476688 |
| `Libsodium.ChaCha20Poly1305Ietf` | 32 | 12 | 16 | 274877906880 |
| `Libsodium.ChaCha20Poly1305` | 32 | 8 | 16 | 18446744073709551599 |

`randomKey()` answers a key drawn at random. `XChaCha20Poly1305`, `Aegis256` and `Aegis128L`, whose nonces libsodium calls safe to draw at random, have `randomNonce()`. The other three take a nonce through `nonceFromBytes`, a counter or what a protocol gives, which their pages state. A nonce seals at most one message under a key, and a key serves its construction alone, which each page states and nothing checks. Each page states how many messages or bytes libsodium lets one key seal.

`seal(message, additionalData, nonce, key)` answers the message sealed under the key and the nonce, `macSize` bytes longer than the message, and authenticated with the additional data. `open(ciphertext, additionalData, nonce, key)` answers the message, and `None` for a ciphertext that does not open under that key, that nonce and that additional data, whatever its length. `sealDetached` answers the ciphertext, as long as the message, and the MAC apart. `openDetached(ciphertext, mac, additionalData, nonce, key)` takes them apart, and answers `None` for a MAC that is not `macSize` bytes too. `seal` answers the MAC that `sealDetached` answers after its ciphertext.

`seal` and `sealDetached` fault for a message longer than the module's limit, and `open` answers `None` for a ciphertext longer than the limit and `macSize`, and `openDetached` for one longer than the limit. `Aes256Gcm.isAvailable()` answers whether the processor has the AES instructions that AES256-GCM needs, and `Aes256Gcm`'s seals and opens fault where it has none, whatever their arguments. `keyFromBytes` and `nonceFromBytes` check the length alone. AEAD binds neither the precomputed key of AES256-GCM nor the forms without additional data.

## 15. Authentication

`Libsodium.Authentication` binds libsodium's secret-key authentication, `crypto_auth`, over HMAC-SHA-512-256. Its type is `Key`. Its sizes are `keySize`, 32, and `macSize`, 32.

`randomKey()` answers a key drawn at random. `authenticate(message, key)` answers the message's MAC under the key, the same at every call. `verifies(mac, message, key)` answers whether the MAC is the message's under the key, in constant time, and `false` for a MAC that is not `macSize` bytes. A key serves authentication alone, which the module's page states and nothing checks. `keyFromBytes` checks the length alone.

`Libsodium.HmacSha256`, `Libsodium.HmacSha512` and `Libsodium.HmacSha512256` bind the page of HMAC-SHA-2, a module for each function. Each has the types `Key` and `Parts` and the size `macSize`, 32, 64 and 32, and `Authentication`'s `randomKey`, `authenticate` and `verifies`. `HmacSha512256`'s MAC is HMAC-SHA-512's first 32 bytes, as libsodium's is, and not HMAC over SHA-512/256. A key is bytes of any length but none: `keyFromBytes` answers `None` for no bytes, since a MAC under an empty key is one anyone makes, and `randomKey()` draws 32.

HMAC fills a key with zeros to its block, 64 bytes for SHA-256 and 128 for the others, so zeros added at a key's end up to the block change no MAC. It hashes a longer key first, so that key and its hash give the same MACs. Each page states both.

`startParts(key)` answers a message of no parts under the key, and `addPart(parts, part)` the message with one more part. No function changes the parts it takes. `authenticateParts` and `verifiesParts(mac, parts)` authenticate and verify the whole, wherever it was split, as `authenticate` and `verifies` do. A `Parts` is bound to its node (report §3.11) and has no equality, and `Io.show` writes it as `<abstract>`.

## 16. IP address encryption

`Libsodium.IpCrypt.Deterministic`, `Libsodium.IpCrypt.NonDeterministic`, `Libsodium.IpCrypt.ExtendedNonDeterministic` and `Libsodium.IpCrypt.PrefixPreserving` bind libsodium's IP address encryption, `crypto_ipcrypt`, a module for each variant. Each has the type `Key` and the size `keySize`, 16, 16, 32 and 32. `NonDeterministic` and `ExtendedNonDeterministic` have `ciphertextSize` too, 24 and 32.

An address is a text that `Tcp.ipAddress` reads, an IPv4 address standing for its IPv4-mapped IPv6 address. `encrypt(address, key)` answers `None` for a text that is no address. `Deterministic` encrypts an address to an address, the same at every call, an IPv4 address among them to an IPv6 address. `PrefixPreserving` encrypts an IPv4 address to an IPv4 address and an IPv6 address to an IPv6 address, the same at every call, and two addresses of one family to two that share as long a prefix as they do. `NonDeterministic` and `ExtendedNonDeterministic` encrypt an address to `ciphertextSize` bytes under a tweak libsodium draws, another at each call.

`decrypt` answers the address as libsodium writes one, an IPv4-mapped address in dotted IPv4 and an IPv6 address as RFC 5952 writes it, and `None` for a text that is no address or bytes that are not `ciphertextSize` long. A decryption under another key answers another address, which nothing detects. `randomKey()` answers a key drawn at random, and `keyFromBytes` checks the length alone.

## 17. Generic hashing

`Libsodium.GenericHash` binds libsodium's generic hashing, `crypto_generichash`, over BLAKE2b. Its types are `Key` and `Parts`. Its sizes are `hashSize`, 32, `minimumHashSize`, 16, `maximumHashSize`, 64, `keySize`, 32, `minimumKeySize`, 16, and `maximumKeySize`, 64.

`hash(message, size)` answers the message's hash of `size` bytes, the same at every call, and `hashWithKey(message, key, size)` its hash under a key, which only the key's holders compute. A hash of one size is no prefix of a hash of another. `startParts(size)` and `startPartsWithKey(key, size)` answer a message of no parts, and `addPart(parts, part)` the message with one more part. No function changes the parts it takes. `hashParts` answers what `hash` or `hashWithKey` answers for the whole, of the size its parts were started with, wherever it was split. Each function that takes a size answers `None` for one outside `minimumHashSize` to `maximumHashSize`. A `Parts` is bound to its node (report §3.11) and has no equality, and `Io.show` writes it as `<abstract>`.

`randomKey()` answers a key of `keySize` bytes drawn at random. `keyFromBytes` answers `None` for bytes outside `minimumKeySize` to `maximumKeySize`. The module verifies no keyed hash, and its page sends a program that verifies one to `Authentication`. Generic hashing binds neither BLAKE2b's salt nor its personalization.

## 18. Key derivation

`Libsodium.KeyDerivation` binds libsodium's key derivation, `crypto_kdf`, over BLAKE2b. Its type is `Key`. Its sizes are `keySize`, 32, and `contextSize`, 8.

`randomKey()` answers a key drawn at random. `deriveKey(key, id, context, size)` answers the subkey of `size` bytes that the key gives for an id and a context, the same at every call, and another for another key, id or context. It answers `None` for an id outside 0 to 2^64 − 1, a context whose UTF-8 is not `contextSize` bytes, and a size outside 16 to 64. A subkey is bytes, which another module's `keyFromBytes` takes. `keyFromBytes` checks the length alone.

`Libsodium.HkdfSha256` and `Libsodium.HkdfSha512` bind HKDF, RFC 5869, over SHA-256 and SHA-512, a module for each. Each has the types `Key`, HKDF's pseudorandom key, and `Parts`, and the sizes `keySize`, 32 and 64, and `maximumSize`, 8160 and 16320. `extract(salt, material)` answers the key that a salt and input keying material give, a salt of any length, an empty salt standing for none. The salt is HMAC's key, so two salts that give the same MACs as keys, as §15 says, give one key, which each page states. A uniform key of `keySize` bytes needs no extraction, and `keyFromBytes` takes it.

`startParts(salt)` answers material of no parts, `addPart(parts, part)` the material with one more part, and `extractParts` what `extract` answers for the whole. No function changes the parts it takes. `expand(key, context, size)` answers `size` bytes of output keying material for a context of any length, the same at every call and the start of every longer output, no bytes for a size below 1, and `None` for a size above `maximumSize`. `randomKey()` answers a key drawn at random, and `keyFromBytes` checks the length alone. A `Parts` is bound to its node (report §3.11) and has no equality, and `Io.show` writes it as `<abstract>`.

## 19. Short-input hashing

`Libsodium.ShortHash` binds libsodium's short-input hashing, `crypto_shorthash`, over SipHash-2-4. Its type is `Key`. Its sizes are `keySize`, 16, `hashSize`, 8, and `wideHashSize`, 16.

`hash(message, key)` answers the message's fingerprint of `hashSize` bytes under the key, the same at every call, and `wideHash(message, key)` its fingerprint of `wideHashSize` bytes under SipHash-2-4's 128-bit form, which does not begin with the other. A fingerprint picks a list in a hash table against crafted keys only while the key is secret, and resists no search for collisions, which the module's page states. `randomKey()` answers a key drawn at random, and `keyFromBytes` checks the length alone.

## 20. Extendable output

`Libsodium.TurboShake128`, `Libsodium.TurboShake256`, `Libsodium.Shake128` and `Libsodium.Shake256` bind libsodium's extendable output functions, `crypto_xof`, a module for each. Each has the type `Parts`.

`hash(message, size)` answers `size` bytes of the message's output, the same at every call, the first bytes of every longer output, and no bytes for a size below 1. `startParts()` answers a message of no parts, `startPartsInDomain(domain)` one under a domain separator from 1 to 127, and `None` for another, and `addPart(parts, part)` the message with one more part. No function changes the parts it takes. `hashParts(parts, size)` answers what `hash` answers for the whole, wherever it was split, and asked again with a larger size answers more. A message of no domain is a message of the standard domain, 31. Each page names the domains that other standards take. `hash` and `hashParts` fault where the host refuses the memory for the size. A `Parts` is bound to its node (report §3.11) and has no equality, and `Io.show` writes it as `<abstract>`.

## 21. Helpers and padding

`Libsodium.Helpers` binds libsodium's helpers. Its type is `Base64`, which is `Original`, `OriginalNoPadding`, `UrlSafe` or `UrlSafeNoPadding` and has equality.

`areEqual(first, second)` answers whether two byte strings are equal, in a time that depends on their length alone, and `false` for two lengths. `toHex(bytes)` answers the bytes in lower-case hexadecimal, and `fromHex(text, ignore)` the bytes a text writes in either case, reading a hexadecimal digit as a digit where `ignore` holds it too, and skipping each other character of `ignore` that does not split a pair of digits, and `None` for any other character or an odd count of digits. `toHex` runs in constant time for a given size, and `fromHex` for a text of digits alone of a given size.

`toBase64(bytes, variant)` answers the bytes in a variant of Base64, and `fromBase64(text, variant, ignore)` the bytes that a text of that variant writes, reading a character of the variant's alphabet as Base64 where `ignore` holds it too, and skipping each other character of `ignore`, and `None` for a text that is no Base64 of the variant. `fromHex` and `fromBase64` answer `None` for a text that holds a NUL, and for an `ignore` that holds one or a character outside ASCII.

`increment`, `add`, `subtract`, `compareNumbers` and `isZero` read bytes as an unsigned number of their length, little-endian, and run in constant time for a given length. `increment(number)` answers the number plus one, and `add(first, second)` and `subtract(first, second)` the sum and the difference, each modulo 2^(8 × length), so each wraps. `compareNumbers(first, second)` answers the two numbers' `Ordering`. `add`, `subtract` and `compareNumbers` answer `None` for two lengths. `isZero(number)` answers whether every byte is zero, `true` for no bytes.

`Libsodium.Padding` binds libsodium's padding, ISO/IEC 7816-4. `pad(message, blockSize)` answers the message padded to a multiple of the block size, at least one byte longer, and `unpad(padded, blockSize)` the message back, and `None` for bytes not padded to that block size, a length that is no multiple of it among them. Both answer `None` for a block size below 1 or of 2^64 or more, and `pad` faults where the host refuses the memory the block size asks. Helpers bind neither secure memory nor an address's conversion to bytes.

## 22. X25519

`Libsodium.X25519` binds libsodium's point multiplication over Curve25519, `crypto_scalarmult`. Its size is `sharedSize`, 32. `multiply(secretKey, publicKey)` answers the X25519 product of a `Box.SecretKey` and a `Box.PublicKey`, the same at both ends of two key pairs, and never fails, since `Box` refuses a public key of low order. The product is no key until hashed with both public keys, which the module's page states and `KeyExchange` does. The base point's multiplication is `Box.publicKey`.

## 23. Ed25519

`Libsodium.Ed25519` binds libsodium's arithmetic over edwards25519, `crypto_core_ed25519` and `crypto_scalarmult_ed25519`. Its types are `Point` and `Scalar`. Its sizes are `pointSize`, 32, `scalarSize`, 32, `uniformSize`, 32, and `wideScalarSize`, 64.

A point is one that libsodium's `is_valid_point` takes: on the curve, canonical, on the main subgroup and not of small order, so never the identity. A scalar is below L, the main subgroup's order. `pointFromBytes` and `scalarFromBytes` answer `None` for any other bytes. A point has equality and a scalar has none, and `Io.show` writes each as `<abstract>`. No scalar is wiped, as §4 has it for a key.

`randomPoint()` answers a point drawn at random, and `pointFromUniform(bytes)` the point that Elligator 2 maps `uniformSize` bytes to, and `None` for another length or a point that is no point of the module's. `add(first, second)` and `subtract(first, second)` answer the sum and the difference, and `None` where it is the identity. `multiply(scalar, point)` answers the point multiplied by the scalar, and `multiplyBase(scalar)` the base point multiplied by it, each `None` for a scalar of zero. `multiplyClamped(scalar, point)` and `multiplyBaseClamped(scalar)` take any `scalarSize` bytes, which libsodium clamps, and answer `None` for another length and for 32 zero bytes, which libsodium refuses as given.

`randomScalar()` answers a scalar drawn at random, never zero. `reduce(bytes)` answers `wideScalarSize` bytes modulo L, and `None` for another length. `invert(scalar)` answers the scalar's inverse, and `None` for zero. `negate`, `complement`, `addScalars`, `subtractScalars` and `multiplyScalars` answer −s, 1 − s, the sum, the difference and the product, modulo L.

## 24. Ristretto255

`Libsodium.Ristretto255` binds libsodium's ristretto255 group, `crypto_core_ristretto255` and `crypto_scalarmult_ristretto255`. Its types are `Point` and `Scalar`. Its sizes are `pointSize`, 32, `scalarSize`, 32, `hashSize`, 64, and `wideScalarSize`, 64.

A point is the canonical encoding of an element of the group, the identity among them. A scalar is below L, the group's order. `pointFromBytes` and `scalarFromBytes` answer `None` for any other bytes, and a point and a scalar are as `Ed25519`'s are. `randomPoint()` answers a point drawn at random, and `pointFromHash(bytes)` the point that `hashSize` bytes map to, and `None` for another length. `add` and `subtract` answer the sum and the difference. `multiply(scalar, point)` and `multiplyBase(scalar)` answer as `Ed25519`'s do, and `None` where the product is the identity, for a scalar of zero or the identity multiplied. Its scalar functions are named and answer as `Ed25519`'s, over the same L.

## 25. Scrypt

`Libsodium.Scrypt` binds libsodium's scrypt, `crypto_pwhash_scryptsalsa208sha256`, as `PasswordHash` binds Argon2id. Its types are `Salt` and `Limits`. Its size is `saltSize`, 32.

`interactive` and `sensitive` are libsodium's two levels of limits: 524288 operations over 16 MiB, and 33554432 over 1 GiB. `limits(operations, memory)` answers the limits of that many operations over that many bytes, and `None` for a count outside libsodium's range, 32768 to 2^32 − 1 operations and 16 MiB to 64 GiB. `operations` and `memory` answer the two counts back. A `Limits` has no equality, and `Io.show` writes it as `<abstract>`.

`hash(password, limits)` answers the text that verifies the password, ASCII and beginning `$7$`, under a salt libsodium draws, another at each call.

`matches(hash, password)` answers whether the text verifies the password, and `false` for a text that is no hash or whose memory the host refuses. The text chooses the N, r and p `matches` spends, so a program matches a text another party could write only after `needsRehash(hash, limits)` answers `false`, which the module's page states. A program that raises its limits accepts a text that any limits it has used answer `false` for, and hashes the password again under the new ones once it matches. `needsRehash(hash, limits)` answers whether the text was hashed under other limits, and `true` for a text that is no hash. A text is a hash where it has the length, the prefix and the characters of `hash`'s answer. libsodium turns limits into scrypt's N, r and p, so limits that give the same three are the same limits to every function.

`randomSalt()` answers a salt drawn at random, and `saltFromBytes` checks the length alone. `deriveKey(password, salt, limits, size)` answers the key of `size` bytes that the password and the salt give under the limits, the same at every call, and `None` for a size outside 16 to 137438953440. `deriveKeyWithParameters(password, salt, cost, blockSize, parallelism, size)` answers the key that RFC 7914's scrypt gives under its N, r and p and a salt of any length, and no bytes for a size below 1. It answers `None`, whatever the size, for an N that is no power of 2 from 2 to 2^31, an r or a p below 1, r × p of 2^30 or more, and a size past (2^32 − 1) × 32.

`hash`, `deriveKey` and `deriveKeyWithParameters` fault where the host refuses the memory the limits, the parameters or the size ask. A password of 65 bytes or more is hashed as its SHA-256, and zeros added at the end of a shorter one, up to 64 bytes, change nothing. The module's page states both.

## 26. SHA-2 and SHA-3

`Libsodium.Sha256`, `Libsodium.Sha512`, `Libsodium.Sha3256` and `Libsodium.Sha3512` bind libsodium's SHA-2 and SHA-3 hashes, a module for each. Each has the type `Parts` and the size `hashSize`, 32, 64, 32 and 64.

`hash(message)` answers the message's digest, the same at every call, and `Sha256.hash` the digest that Ernest's `Crypto.sha256` answers. `startParts()` answers a message of no parts, and `addPart(parts, part)` the message with one more part. No function changes the parts it takes. `hashParts` answers what `hash` answers for the whole, wherever it was split. A `Parts` is bound to its node (report §3.11) and has no equality, and `Io.show` writes it as `<abstract>`. The pages of SHA-256 and SHA-512 state that a digest of a secret followed by a message is open to length extension, where `HmacSha256` and `HmacSha512` serve.

## 27. One-time authentication

`Libsodium.OneTimeAuthentication` binds libsodium's one-time authentication, `crypto_onetimeauth`, over Poly1305. Its types are `Key` and `Parts`. Its sizes are `keySize`, 32, and `macSize`, 16.

A key authenticates one message, since two MACs under one key give the key away. So of the `Parts` made from one key, one alone is authenticated. The module's page states both, and nothing checks them. `randomKey()` answers a key drawn at random. `authenticate`, `verifies`, `startParts`, `addPart`, `authenticateParts` and `verifiesParts` are `HmacSha256`'s, and `verifies` and `verifiesParts` answer `false` for a MAC that is not `macSize` bytes. `keyFromBytes` checks the length alone.

## 28. ML-KEM768

`Libsodium.MlKem768` binds libsodium's ML-KEM768, `crypto_kem_mlkem768`, as `KeyEncapsulation` binds X-Wing. Its types are `PublicKey` and `SecretKey`. Its sizes are `publicKeySize`, 1184, `secretKeySize`, 64, `ciphertextSize`, 1088, and `seedSize`, 64.

`keyPair()` answers a key pair drawn at random, and `keyPairFromSeed(seed)` the key pair of a seed of `seedSize` bytes, and `None` for any other seed. A secret key is its seed, FIPS 203's d followed by z, and the expanded key libsodium makes of it never leaves the module.

`encapsulate(publicKey)` answers a ciphertext and the `SecretBox.Key` it encapsulates, another pair at each call. `decapsulate(ciphertext, secretKey)` answers the key, and `None` for a ciphertext that is not `ciphertextSize` bytes. A ciphertext of the right size that is not the one `encapsulate` answered gives a key that opens nothing, so the module's page states that only an opened box proves the ciphertext, and that ML-KEM768 authenticates no sender.

`publicKeyFromBytes` answers `None` for a public key that libsodium refuses to encapsulate to, so `encapsulate` never fails. It takes any key whose numbers are below FIPS 203's modulus, 3329, the all-zero key among them, which the module's page states. `secretKeyFromBytes` takes any seed of `secretKeySize` bytes. ML-KEM768 binds no deterministic encapsulation.

## 29. Stream ciphers

`Libsodium.XSalsa20`, `Libsodium.XChaCha20`, `Libsodium.ChaCha20`, `Libsodium.ChaCha20Ietf`, `Libsodium.Salsa20` and `Libsodium.Salsa2012` bind libsodium's stream ciphers, a module for each: `crypto_stream`, which is XSalsa20, then the others by their names. Each has the types `Key` and `Nonce` and the sizes `keySize`, 32, and `nonceSize`, 24, 24, 8, 12, 8 and 8. A stream cipher authenticates nothing, which each module's page states.

`keystream(size, nonce, key)` answers the first `size` bytes of the cipher's output under the nonce and the key, the same at every call, and no bytes for a size below 1. It faults where the host refuses the memory the size asks. `xor(message, nonce, key)` answers the message combined with that output, so the same call encrypts and decrypts. `xorFromBlock(message, nonce, block, key)`, in each module but `XSalsa20` and `Salsa2012`, answers what `xor` answers for a message that begins `block` blocks of 64 bytes into the output. It answers `None` for a block below 0, and where the block and the message's blocks pass the counter's room, 2^32 blocks for `ChaCha20Ietf` and 2^64 for the others. `ChaCha20Ietf`'s `keystream` and `xor` fault for a size or a message past 274877906944 bytes, which passes the counter's room, where `xorFromBlock` answers `None`.

`randomKey()` answers a key drawn at random. `XSalsa20` and `XChaCha20` have `randomNonce()`, a nonce drawn at random, and the others take a nonce through `nonceFromBytes`, a counter or what a protocol gives. A nonce serves one message under a key, which each page states and nothing checks. `keyFromBytes` and `nonceFromBytes` check the length alone.

## 30. HChaCha20 and Keccak-f[1600]

`Libsodium.HChaCha20` binds libsodium's `crypto_core_hchacha20`, the pseudorandom function its key derivation page names for extending a nonce. Its type is `Key`. Its sizes are `keySize`, 32, `inputSize`, 16, `constantSize`, 16, and `outputSize`, 32. `derive(input, key)` answers the function's `outputSize` bytes for an input under the key, with libsodium's default constant, and `deriveWithConstant(input, constant, key)` with a constant of the program's, each the same at every call. Each answers `None` for an input or a constant of another size. A key is secret and uniformly random, which the module's page states and nothing checks. `randomKey()` answers a key drawn at random, and `keyFromBytes` checks the length alone.

`Libsodium.Keccak1600` binds libsodium's Keccak-f[1600] permutation, `crypto_core_keccak1600`. Its type is `State`, and its size `stateSize`, 200. `start()` answers the state of zeros. `absorb(state, bytes, offset)` answers the state with the bytes combined into it from the offset, and `extract(state, offset, size)` the state's `size` bytes from the offset, each `None` where the bytes would fall outside the state's 200, and `extract` for a size below 0. `permute(state)` answers the state after the 24 rounds of Keccak-f[1600], and `permuteReduced(state)` after the 12 of Keccak-p[1600, 12]. No function changes the state it takes. A `State` is bound to its node (report §3.11) and has no equality, and `Io.show` writes it as `<abstract>`.

## Glossary

The names that recur across modules, one for each concept, in every module. A name the report states takes the report's; the names of the glossary of Ernest's `guide/style.md` hold here too.

- **seal, open**: what a box's module does to a message and to a ciphertext, in every section that seals.
- **MAC**: the bytes that authenticate a message under a key, `macSize` of them. Not `tag`, which is a secret stream's.
- **fingerprint, digest**: what `ShortHash` answers, keyed and short, and what an unkeyed SHA-2 or SHA-3 module answers. `GenericHash` answers a hash.
- **ciphertext**: what `seal` and `encapsulate` answer, and `open` and `decapsulate` take. Not `box`, which is a module.
- **recipient, sender, peer**: the party whose key a parameter takes, by its role.
- **size**: a constant's count of bytes, `nonceSize`. Not `bytes`, which is a conversion's result.
- **parts, part**: a message given a piece at a time, and one of its pieces.
- **additional data**: `additionalData`, the bytes a sealed message is authenticated with and not encrypted with, `<<>>` where there are none.
- **context**: what a derived key is for, which another context keeps apart: `KeyDerivation`'s text of `contextSize` bytes in UTF-8, and HKDF's bytes of any length, RFC 5869's `info`.
