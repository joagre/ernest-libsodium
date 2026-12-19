# The binding's defects

What the Erlang binding `libsodium` does wrong, as `erl/libsodium` holds it at 3.0.1, from [potatosalad/erlang-libsodium](https://github.com/potatosalad/erlang-libsodium), a line each. Each was found while this library bound it, read in the binding's C and libsodium's, and is kept here to be carried to the binding's maintainer when the user says. The library's own modules refuse each input before the binding, so no program of this library's meets one.

- **Lengths past libsodium's limits end the node.** libsodium calls `sodium_misuse`, which aborts the process, for a length past a function's limit, and the binding passes these unchecked:
  - `libsodium_randombytes:buf_deterministic/2` for a size past 2^38 bytes, where the host grants the binding's allocation of that size. The binding checks the size against `SIZE_MAX` alone, so an integer is enough.
  - `libsodium_crypto_secretstream_xchacha20poly1305:push/4` for a message past 274877906816 bytes, and `pull/3` for a ciphertext past that and 17.
  - `libsodium_crypto_aead_chacha20poly1305:ietf_encrypt` and `ietf_encrypt_detached`, with additional data and without, for a message past 274877906880 bytes.

  The binding already makes this check elsewhere: `libsodium_crypto_stream_chacha20:ietf_xor_ic/4` answers `badarg` for a message past its limit and for a counter that would wrap. The fix is the same check, a `badarg`, in each function above.
- **AES256-GCM's functions end the node on a processor without AES instructions.** libsodium built with AES-NI, as the binding builds it, runs the instructions with no check of the processor, so a call on such a processor dies of an illegal instruction. The binding's module page asks the caller to check `is_available/0` first, as libsodium's documentation does, and its NIFs do not check it. This one is weaker, since the binding states the rule, but an Erlang caller expects a NIF to raise and not to end the node. The fix is to answer `badarg`, or an error, where `is_available` answers 0.
