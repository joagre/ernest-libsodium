# Curves

Status: drafted on 2026-12-20, and its six decisions taken as recommended with the user on 2026-12-20, for milestone 7's first two items, which its first decision makes the first three. With its decisions taken, each module enters `design.md` as its own section, with its tests.

What the earlier sections decided holds here unchanged: a page of libsodium's documentation is a module, named for the page; a key is an abstract type of its module; a constant is a size; and an argument outside a function's domain answers `None` where the result has room.

## What libsodium documents

Three pages under *Advanced*, read on 2026-12-20.

*Point\*scalar multiplication (X25519)*, `crypto_scalarmult`:

- `crypto_scalarmult_base(q, n)`, the X25519 public key of a secret key, and `crypto_scalarmult(q, n, p)`, "a shared secret `q` given a user's secret key and another user's public key". `-1` where `q` is all zeros.
- "Using the output of the multiplication `q` directly as a shared key is not recommended." Hash it with both public keys, which `crypto_kx` does. "Use this primitive when a protocol specifically requires X25519."

*Finite field arithmetic*, over edwards25519, "only useful to implement custom constructions":

- `crypto_core_ed25519_is_valid_point`: on the curve, canonical, on the main subgroup, and not of small order. `random`, and `from_uniform`, the Elligator 2 map of 32 bytes onto the main subgroup.
- `crypto_scalarmult_ed25519(q, n, p)` and `_base(q, n)`, which clamp the scalar, and the `noclamp` forms, which take it in ]0..L[. Each answers `-1` for a scalar of 0, a point that is not valid, or a result that is the identity.
- `crypto_core_ed25519_add` and `sub`, `-1` for a point not on the curve.
- Scalars in [0..L[: `scalar_random`, `scalar_reduce` of 64 bytes, `scalar_invert`, `scalar_negate`, `scalar_complement`, `scalar_add`, `scalar_sub` and `scalar_mul`. "Non-reduced inputs are expected to be within that interval."

*Ristretto255*, a prime-order group over Curve25519:

- `crypto_core_ristretto255_is_valid_point`, which checks the canonical encoding alone. `random`, and `from_hash`, which maps 64 bytes onto the group.
- `crypto_scalarmult_ristretto255(q, n, p)`, `-1` where `q` is the identity, and `_base(q, n)`, `-1` for a scalar of 0. Neither clamps.
- `add` and `sub`, `-1` for an encoding that is not valid, and the same scalar functions as Ed25519's, over the same L.

## What the binding does

Probed on 2026-12-20, binding 3.0.1:

- X25519: `base` of 32 zero bytes answers a point; `crypto_scalarmult` with a point of all zeros answers `-1`. A scalar of 31 bytes raises `badarg`.
- Ed25519: `base` and `base_noclamp` of zero answer `-1`; `noclamp` with L answers `-1`. The identity, `<<1, 0, …>>`, is not a valid point, and `p - p` answers it with `0`. Multiplying the identity answers `-1`. `scalar_reduce` of 32 bytes raises `badarg`, and of 32 bytes of 255 then 32 zeros answers another scalar, so a scalar's bytes are canonical exactly when reducing them answers them back. `scalar_invert` of zero answers `-1`. `add` of a point not on the curve answered bytes.
- Ristretto255: 32 zero bytes, the identity, is a valid point. Multiplying by zero, and the base by zero, answer `-1`.

## The modules

```ernest
// src/libsodium/x25519.ern, the namespace Libsodium.X25519
export let sharedSize : Int          // 32
export fn multiply(secretKey : Box.SecretKey, publicKey : Box.PublicKey) : Bytes

// src/libsodium/ed25519.ern, the namespace Libsodium.Ed25519
export abstract type Point = Point(Bytes) derives equality
export abstract type Scalar = Scalar(Bytes)
export let pointSize : Int           // 32
export let scalarSize : Int          // 32
export let uniformSize : Int         // 32
export let wideScalarSize : Int      // 64
export fn randomPoint() : Point
export fn pointFromUniform(bytes : Bytes) : Option(Point)
export fn add(first : Point, second : Point) : Option(Point)
export fn subtract(first : Point, second : Point) : Option(Point)
export fn multiply(scalar : Scalar, point : Point) : Option(Point)
export fn multiplyBase(scalar : Scalar) : Option(Point)
export fn multiplyClamped(scalar : Bytes, point : Point) : Option(Point)
export fn multiplyBaseClamped(scalar : Bytes) : Option(Point)
export fn randomScalar() : Scalar
export fn reduce(bytes : Bytes) : Option(Scalar)
export fn invert(scalar : Scalar) : Option(Scalar)
export fn negate(scalar : Scalar) : Scalar
export fn complement(scalar : Scalar) : Scalar
export fn addScalars(first : Scalar, second : Scalar) : Scalar
export fn subtractScalars(first : Scalar, second : Scalar) : Scalar
export fn multiplyScalars(first : Scalar, second : Scalar) : Scalar
export fn pointFromBytes(bytes : Bytes) : Option(Point)
export fn pointToBytes(point : Point) : Bytes
export fn scalarFromBytes(bytes : Bytes) : Option(Scalar)
export fn scalarToBytes(scalar : Scalar) : Bytes

// src/libsodium/ristretto255.ern, the namespace Libsodium.Ristretto255:
// Ed25519's, without pointFromUniform and the clamped forms, and with
export let hashSize : Int            // 64
export fn pointFromHash(bytes : Bytes) : Option(Point)
export fn add(first : Point, second : Point) : Point
export fn subtract(first : Point, second : Point) : Point
```

`multiply` and `multiplyBase` answer `None` for a scalar of zero and where the result is the identity. Ed25519's `add` and `subtract` answer `None` for the identity, which is no valid point. `invert` answers `None` for zero. `reduce` answers `None` for bytes that are not `wideScalarSize` long, `pointFromUniform`, `pointFromHash` and the clamped forms for bytes of another length than theirs.

## The decisions

1. **A module for each page: `X25519`, `Ed25519` and `Ristretto255`.** Recommended, as design §1 names a module for its page: a curve's scalar multiplication is on its curve's page, so the plan's first two items become three, one for each module. The alternative keeps the plan's cut, multiplication apart from arithmetic, which splits one page across two modules.
2. **`X25519.multiply` takes `Box`'s keys**, and the base multiplication is `Box.publicKey`. Recommended (principle 2): a `Box.SecretKey` and a `Box.PublicKey` are X25519's keys, and `Box` refuses a public key of low order, so `multiply` never fails. The page states that its answer is no key until hashed with both public keys, as `KeyExchange` does. The alternative gives `X25519` scalar and point types of its own, a second way to hold the same key.
3. **A point and a scalar are abstract types of their module.** A point derives equality, as a public key does, and a scalar does not, as a secret key does not (design §4). `pointFromBytes` answers `None` for a point the page's `is_valid_point` refuses, and `scalarFromBytes` for one not below L, which libsodium expects. Recommended (principle 1): every function that takes a point or a scalar takes one libsodium is defined on. The alternative is bytes throughout.
4. **What libsodium refuses is `None`, and every `Ed25519.Point` is valid.** Ed25519's `add` and `subtract` check the sum, and answer `None` for the identity, the one result of two valid points that is not valid. Recommended: a point that `add` answered then multiplies as any other. The alternative admits the identity as a point, and `multiply` fails on it.
5. **The names**: `add`, `subtract`, `multiply`, `multiplyBase`, `multiplyClamped`, `multiplyBaseClamped`, `randomPoint`, `pointFromUniform`, `pointFromHash`, `randomScalar`, `reduce`, `invert`, `negate`, `complement`, `addScalars`, `subtractScalars` and `multiplyScalars`. Recommended by the style guide: a point's operation is the plain verb, a scalar's names what it adds, and `multiply` is the page's unclamped form, so that scalar arithmetic and multiplication agree. The alternatives are libsodium's names, `scalar_add` and the like.
6. **What the modules bind**: each page whole. The clamped forms take any `scalarSize` bytes, as libsodium clamps them. Left: `crypto_core_ed25519_from_hash`, which no page documents, `primitive`, and the binding's `libsodium_crypto_scalarmult_curve25519`, which is `crypto_scalarmult` under Curve25519's name. Recommended, as the package's scope says.
