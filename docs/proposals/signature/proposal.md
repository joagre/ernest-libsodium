# Public-key signatures

Status: drafted on 2026-12-19, and its seven decisions taken as recommended with the user the same day, for milestone 3's first item. With its decisions taken, the module enters `design.md` as its own section, with its tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, a key is an abstract type of its module, a public key's type derives equality, a constant is a size, and a combined mode and a detached mode are both bound, the combined one under the plain name.

## What libsodium documents

Two pages, read on 2026-12-19.

*Public-key signatures*, `crypto_sign`, over Ed25519:

- `keypair` and `seed_keypair`, from a seed of `SEEDBYTES`.
- The combined mode, `crypto_sign` and `crypto_sign_open`: the signature followed by the message, and the message back where the signature verifies.
- The detached mode, `crypto_sign_detached` and `crypto_sign_verify_detached`.
- Multi-part messages, `init`, `update`, `final_create` and `final_verify`, for a message that does not fit in memory. They sign under Ed25519ph, which signs a hash of the message, so a signature made in parts verifies only in parts. "If the message *can* fit in memory … the single-part API should be preferred."
- `sk_to_seed` and `sk_to_pk`: a secret key holds its seed and its public key.
- Signatures are deterministic.

*Ed25519 to X25519 keys conversion*, `pk_to_curve25519` and `sk_to_curve25519`, "so that the same key pair can be used both for authenticated encryption (`crypto_box`) and for signatures". The page recommends distinct keys where a program can afford them.

## What the binding does

Probed on 2026-12-19, binding 3.0.1, `libsodium_crypto_sign` and `libsodium_crypto_sign_ed25519`:

- A public key is 32 bytes, a secret key 64, a signature 64 and a seed 32. The combined form is the signature followed by the message.
- `verify_detached` answers `-1` for a forged message, and raises `badarg` for a signature that is not 64 bytes. `open` answers `-1` for a forged message and for a signed message shorter than 64 bytes.
- Verifying under the all-zero key, the point 1 or 32 bytes of 0xff answers `-1`, and `pk_to_curve25519` answers `-1` for each of them.
- A secret key whose second half is not its seed's public key still signs, and nothing verifies what it signs.
- The multi-part state is a resource of the NIF. `update` answers a new state and leaves the one it took as it was, and `final_create` and `final_verify` leave theirs as they were too. A signature in parts does not verify as a single part, and `libsodium_crypto_sign_ed25519ph` answers the same signatures.
- `sk_to_curve25519` and `pk_to_curve25519` answer a key pair that X25519 agrees on.
- `libsodium_crypto_core_ed25519:is_valid_point` answers 1 for a public key the key pair answers, and 0 for the all-zero key and the point 1.

## The module

Signatures only, with the names the decisions below recommend.

```ernest
// src/libsodium/signature.ern, the namespace Libsodium.Signature
export abstract type PublicKey = PublicKey(Bytes) derives equality
export abstract type SecretKey = SecretKey(Bytes)
export abstract type Parts = Parts(State)   // a message given in parts
foreign type State                          // the NIF's state, private

export let publicKeySize : Int       // 32
export let secretKeySize : Int       // 64
export let signatureSize : Int       // 64
export let seedSize : Int            // 32

export fn keyPair() : #(PublicKey, SecretKey)
export fn keyPairFromSeed(seed : Bytes) : Option(#(PublicKey, SecretKey))
export fn publicKey(secretKey : SecretKey) : PublicKey
export fn seed(secretKey : SecretKey) : Bytes

export fn sign(message : Bytes, secretKey : SecretKey) : Bytes
export fn open(signedMessage : Bytes, publicKey : PublicKey) : Option(Bytes)
export fn signDetached(message : Bytes, secretKey : SecretKey) : Bytes
export fn verifies(signature : Bytes, message : Bytes, publicKey : PublicKey) : Bool

export fn startParts() : Parts
export fn addPart(parts : Parts, part : Bytes) : Parts
export fn signParts(parts : Parts, secretKey : SecretKey) : Bytes
export fn verifiesParts(signature : Bytes, parts : Parts, publicKey : PublicKey) : Bool

export fn publicKeyFromBytes(bytes : Bytes) : Option(PublicKey)
export fn publicKeyToBytes(publicKey : PublicKey) : Bytes
export fn secretKeyFromBytes(bytes : Bytes) : Option(SecretKey)
export fn secretKeyToBytes(secretKey : SecretKey) : Bytes

// src/libsodium/box.ern gains
export fn publicKeyFromSignature(publicKey : Signature.PublicKey) : PublicKey
export fn secretKeyFromSignature(secretKey : Signature.SecretKey) : SecretKey
```

`open` answers `None` for a signed message that does not verify, whatever its length, and `verifies` answers `false` for a signature that is not `signatureSize` bytes, which the shim answers before the binding. A `Parts` is bound to its node, as report §3.11 has every foreign value, so the compiler refuses to send one to a peer.

## The decisions

1. **The module is `Libsodium.Signature`**, for `crypto_sign` and its page *Public-key signatures*, in `src/libsodium/signature.ern`. Recommended: the library's modules are nouns, as Ernest's are, and `Libsodium.Sign.sign` would stutter. The alternative is `Libsodium.Sign`, the prefix as it stands.
2. **The names `sign`, `open`, `signDetached` and `verifies`.** Recommended: `sign` and `open` are libsodium's own words, and the combined mode takes the plain name, as `Box.seal` does. A yes-or-no reads as the question, as `PasswordHash.matches` does, so the detached check is `verifies(signature, message, publicKey)`. The alternatives are `verify`, which reads as an action, and `verifyDetached`, libsodium's name for the C function.
3. **A signature is `Bytes`**, as a box's MAC is. Recommended: a signature plays one role and is never confused with another value the module takes, so a type would only wrap its bytes. The alternative is an abstract `Signature`, which style rule 7 would not let take its module's name.
4. **A key that libsodium refuses is refused where it is made.** `publicKeyFromBytes` answers `None` for bytes that are no Ed25519 point of the main subgroup, or that are of small order, by libsodium's `crypto_core_ed25519_is_valid_point`, since no signature verifies under such a key. `secretKeyFromBytes` answers `None` for 64 bytes whose second half is not the public key of the first, since such a key signs what nothing verifies. Recommended, as box refuses a public key of low order (principle 1). The alternative checks the length alone.
5. **Multi-part messages are bound, as `Parts`.** `startParts()` answers no parts yet, `addPart` answers the parts with one more, and `signParts` and `verifiesParts` sign and verify the whole. The type is abstract and wraps the NIF's state, which `addPart` copies, so a `Parts` is a value like any other: a program that keeps an earlier one can sign it too. The module's page says that a signature made in parts verifies only in parts, and that a message held whole is signed whole. Recommended, since a program that signs a file larger than its memory meets it, and the page documents it. The alternatives are libsodium's words, `State`, `init`, `update` and `finalCreate`, or leaving multi-part messages.
6. **The conversion to X25519 is in `Box`**: `Box.publicKeyFromSignature` and `Box.secretKeyFromSignature`, which answer `Box`'s key types. Recommended: the conversion makes a box's key, only `Box` makes one, and the name reads as `publicKeyFromBytes` does. Every Ed25519 public key that `publicKeyFromBytes` accepts converts to a key of prime order, so neither conversion fails. The module's page says, as libsodium's does, that distinct keys are better where a program can afford them. Design §1 gains that this page, which binds two functions, is bound in the module of the keys it makes. The alternative is `Signature.publicKeyToBox` and its kin, which would need `Box` to make its key from bytes again.
7. **What the module binds**: the key pairs, the seed and the public key of a secret key, both modes, multi-part messages and the conversion. Left: `messagebytes_max`, which no message reaches, `primitive` and `statebytes`, which name the C interface, and the modules `libsodium_crypto_sign_ed25519` and `libsodium_crypto_sign_ed25519ph`, which repeat `crypto_sign`'s functions under Ed25519's name. Recommended, as the package's scope says.
