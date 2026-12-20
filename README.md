# Libsodium

*The Importance of Being Ernest, a Trivial Comedy for Serious People*

This library is [libsodium](https://libsodium.org), the cryptography library, for [Ernest](https://ernest-lang.org). It stands over the Erlang binding [`libsodium`](https://github.com/potatosalad/erlang-libsodium), which compiles libsodium 1.0.22 into a NIF. It answers libsodium's version, `Libsodium.version()`, and binds these pages of libsodium's documentation, a module each:

- public-key authenticated encryption, `Libsodium.Box`;
- sealed boxes, `Libsodium.SealedBox`;
- secret-key authenticated encryption, `Libsodium.SecretBox`;
- password hashing, `Libsodium.PasswordHash`;
- random data, `Libsodium.RandomBytes`;
- public-key signatures, `Libsodium.Signature`;
- key exchange, `Libsodium.KeyExchange`;
- key encapsulation, `Libsodium.KeyEncapsulation`;
- encrypted streams, `Libsodium.SecretStream`;
- authenticated encryption with additional data, a module for each construction: `Libsodium.XChaCha20Poly1305`, `Libsodium.Aegis256`, `Libsodium.Aegis128L`, `Libsodium.Aes256Gcm`, `Libsodium.ChaCha20Poly1305Ietf` and `Libsodium.ChaCha20Poly1305`;
- secret-key authentication, `Libsodium.Authentication`;
- HMAC-SHA-2, a module for each function: `Libsodium.HmacSha256`, `Libsodium.HmacSha512` and `Libsodium.HmacSha512256`;
- IP address encryption, a module for each variant: `Libsodium.IpCrypt.Deterministic`, `Libsodium.IpCrypt.NonDeterministic`, `Libsodium.IpCrypt.ExtendedNonDeterministic` and `Libsodium.IpCrypt.PrefixPreserving`;
- generic hashing, `Libsodium.GenericHash`;
- key derivation, `Libsodium.KeyDerivation`;
- HKDF, a module for each hash function: `Libsodium.HkdfSha256` and `Libsodium.HkdfSha512`;
- short-input hashing, `Libsodium.ShortHash`;
- extendable output functions, a module for each function: `Libsodium.TurboShake128`, `Libsodium.TurboShake256`, `Libsodium.Shake128` and `Libsodium.Shake256`;
- helpers, `Libsodium.Helpers`;
- padding, `Libsodium.Padding`;
- point multiplication over Curve25519, `Libsodium.X25519`;
- arithmetic over edwards25519, `Libsodium.Ed25519`;
- the ristretto255 group, `Libsodium.Ristretto255`;
- the scrypt memory-hard function, `Libsodium.Scrypt`;
- the SHA-2 and SHA-3 hashes, a module for each function: `Libsodium.Sha256`, `Libsodium.Sha512`, `Libsodium.Sha3256` and `Libsodium.Sha3512`;
- single-message authentication, `Libsodium.OneTimeAuthentication`;
- key encapsulation by ML-KEM768 alone, `Libsodium.MlKem768`;
- stream ciphers, a module for each cipher: `Libsodium.XSalsa20`, `Libsodium.XChaCha20`, `Libsodium.ChaCha20`, `Libsodium.ChaCha20Ietf`, `Libsodium.Salsa20` and `Libsodium.Salsa2012`;
- HChaCha20, which the page of key derivation gives to extend a nonce, `Libsodium.HChaCha20`;
- the Keccak-f[1600] permutation, `Libsodium.Keccak1600`.

`docs/plan.md`, in the repository, says what comes next. This repository was begun from [`ernest-template`](https://github.com/joagre/ernest-template).

## Building

It needs [Ernest](https://ernest-lang.org) on your `PATH`: the release this repository's `package.conf` names, or a later one. In a checkout, `make test`, `make install` and `make release` need git too, and `make release` needs `sha256sum`, and `strip` where `ERL_PRIV` names anything. Before Ernest's 1.0 a later release may refuse the library, and the library is then brought to that release. An older `ern` stops `make` with a line that names both releases: from 0.14.0 at its first step, and from 0.11.0 to 0.13.0 only once the Erlang applications under `erl/` are built. One before 0.11.0 stops it with `ern: no job unpack`. `ERN=path/to/ern make` names another `ern`, and its directory stands first on `PATH` for everything the build starts.

Where only root may write, as under `/usr/local`, `make` runs first as yourself, and `sudo env PATH="$PATH" make install` after it, so that nothing in the checkout is compiled again and its files stay yours. `make uninstall` runs as `sudo env PATH="$PATH" make uninstall`. `env PATH="$PATH"` gives root your `ern` and `erl`, which its own `PATH` may lack. Where you built with `ERN=path/to/ern`, each `sudo` line ends with the same `ERN=path/to/ern`.

```
make            # builds: the binding under erl/ by its own make, then the library compiled
make test       # in a checkout: every module's tests, test/ and the examples where they exist,
                # a dependent's build of the library, and the check of the documents
make doc        # the module pages under build/doc/, and the manual pages under build/man/man3/
make release    # make test, then the archive, build/libsodium-<version>.tar.gz, and its checksum beside it;
                # needs a released ern, and every file it carries committed
make install    # builds, then enters the library and its manual pages into the installation of the ern that runs, by ern install
make uninstall  # takes the library and its pages out of that installation, by ern uninstall
```

Clone with `--recursive`: the binding is a git submodule under `erl/`, which `make lib` builds there by its own `make`, its NIF among it. The tests take its `ebin` and `priv` by `--libs-dir erl`. `lib/` holds the packages `package.conf` names, and it names none.

The binding's build needs a C compiler, make, autoconf, automake and libtool, on Debian and Ubuntu the packages `gcc`, `make`, `autoconf`, `automake` and `libtool`. The binding's checkout holds libsodium's source without its `configure` script, which the binding's build makes with autoconf, automake and libtool. The binding's own README names a C compiler, make and Erlang/OTP 27, and not the autotools. The build prints warnings from libsodium's `configure` and from libtool, which are expected.

`make doc` writes the module pages, CommonMark, under `build/doc/`, and the manual pages, roff, under `build/man/man3/`. The library's archive carries the module pages under `docs/modules/` and the manual pages under `docs/man/man3/`, which `man -M` reads. `make format` lays the modules out. `make clean` removes what `ern` built, the archive `make release` wrote among it, and the `ebin/` and `priv/` that `make lib` lays out at the top from `erl/`. It leaves what the binding's own `make` built under `erl/`.

## Using it

A program outside this repository puts the library's build on its load path when it is compiled and when it is run. When it is run, the binding's `ebin` stands there too: `--libs-dir` names the directory that holds the binding. Below, `<repo>` stands for this repository's path once `make` has built it:

```
ern build --load-path <repo>/build main.ern
ern run --load-path <repo>/build --libs-dir <repo>/erl main.erc
```

The library's own page, `build/doc/libsodium.md` once `make doc` has run, or `man Ernest.Libsodium` once it is installed, lists every module and is the page to start from. `Libsodium.SecretBox`'s page opens with a program that seals a message under a secret key and opens it.

`make install` builds the library and enters it and its manual pages into the installation of the `ern` that runs, by `ern install`. A program with no `package.conf` of its own then loads it with no option, `ern build main.ern` and `ern run main.erc`. `man Ernest.Libsodium.Box` reads a module's page where `man` reads Ernest's own, and `make uninstall` takes the library and its pages out.

A program that names the library in its `package.conf` takes it from the release's archive. The archive's NIF loads on Linux on x86-64, with glibc 2.33 or later, and Ernest does not check it. Elsewhere the archive unpacks and builds without a word, and the first call that reaches the NIF's module faults. Where the C builds, `make install` in a checkout enters the library into the installation, or `make release` there writes an archive for that machine, which a program names by its own digest.

## The documents

`src/libsodium.ern` is the library's root module, and [`docs/design.md`](docs/design.md) its design; in the repository, `docs/README.md` says what each other document is.

The tests live in the modules they test, which `make test` runs. `test/`, where it exists, holds tests run end to end, modules of tests that run the library with the checkout as their working directory, and `make test` runs them too. `tools/` holds the checker of the documents, which `make test` runs last.

## License

This library is released under the Zero-Clause BSD license, 0BSD, the terms in [`LICENSE`](LICENSE). The C library libsodium is under the ISC license, some of its parts under the two-clause BSD license or dedicated to the public domain. The binding is under the MIT license. All are carried with their notices in [`THIRD_PARTY_LICENSES`](THIRD_PARTY_LICENSES). [`ACKNOWLEDGMENTS.md`](ACKNOWLEDGMENTS.md) names the people the library stands on.
