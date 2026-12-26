# Libsodium

*The Importance of Being Ernest, a Trivial Comedy for Serious People*

This library is [libsodium](https://libsodium.org), the cryptography library, for [Ernest](https://ernest-lang.org). It stands over the Erlang binding [`libsodium`](https://github.com/potatosalad/erlang-libsodium), which compiles libsodium 1.0.22 into a NIF. `Libsodium.version()` answers the version of libsodium that the binding compiles in, and the library has a module for each of these pages of libsodium's documentation:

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
- HChaCha20, which libsodium's page of key derivation describes for extending a nonce, `Libsodium.HChaCha20`;
- the Keccak-f[1600] permutation, `Libsodium.Keccak1600`.

The module pages stand at [ernest-lang.org/packages/ernest-libsodium/](https://ernest-lang.org/packages/ernest-libsodium/). Each page there names its release, and `make doc` writes this checkout's under `build/doc/`.

`docs/plan.md`, in the repository, says what comes next. This repository was begun from [`ernest-template`](https://github.com/ernest-language/ernest-template).

## Building

It needs [Ernest](https://ernest-lang.org) on your `PATH`: the release this repository's `package.conf` names, or a later one. Before Ernest's 1.0 a later release may refuse the library: use the release `package.conf` names until a release of the library names the later one. `ERN=path/to/ern make` names another `ern`, and its directory stands first on `PATH` for everything the build starts. In a checkout, `make test`, `make install` and `make release` need git too, and `make release` needs `sha256sum` and `strip`.

Clone with `--recursive`: the binding is a git submodule under `erl/`. `make lib` builds it there with the binding's own `make`, which compiles its NIF too, and lays its `ebin` and `priv` out at the top, `ebin/` and `priv/`, as the archive holds them. The tests take the binding's own `ebin` and `priv` under `erl/` by `--libs-dir erl`, in place of the top ones. `lib/` holds the packages `package.conf` names, and it names none.

The binding's build needs a C compiler, make, autoconf, automake and libtool, on Debian and Ubuntu the packages `gcc`, `make`, `autoconf`, `automake` and `libtool`. The binding's checkout holds libsodium's source without its `configure` script, which the binding's build makes with autoconf, automake and libtool. The binding's own README names a C compiler, make and Erlang/OTP 27, and not the autotools. The build prints warnings from libsodium's `configure` and from libtool, which are expected.

Where only root may write, as under `/usr/local`, run `make` as yourself first, then `sudo env PATH="$PATH" make install`, so that nothing in the checkout is compiled again and its files stay yours. Run `make uninstall` as `sudo env PATH="$PATH" make uninstall`. `env PATH="$PATH"` gives root your `ern` and `erl`, which its own `PATH` may lack. Where you built with `ERN=path/to/ern`, each `sudo` line ends with the same `ERN=path/to/ern`.

```
make            # builds: the binding under erl/ by its own make, then the library compiled
make lib        # lib/ filled by ern unpack, and the binding under erl/ built by its own make
make test       # in a checkout: the check of the layout, every module's tests, the examples,
                # a build and a run of a program that depends on this one, and the check
                # of the documents
make examples   # each program of examples/ built and run, what it writes under build/examples/
make doc        # the module pages under build/doc/, and the manual pages under build/man/man3/
make format     # lays every module out, as make test checks
make release    # in a checkout: make test, then the archive, build/libsodium-<version>.tar.gz,
                # and its checksum beside it; needs an ern from a release, not a development
                # build, and every file it carries committed
make install    # builds, then enters the library, its manual pages and its license notices
                # into the installation of the ern that runs, by ern install
make uninstall  # takes the library and its pages out of that installation, by ern uninstall
make clean      # removes what the build wrote, and leaves what the binding's own make built under erl/
```

Each target that builds the library stops under an `ern` older than the release `package.conf` names, with a line that names both releases. An `ern` before 0.11.0 stops with `ern: no job unpack`.

`make format` does not stop under an `ern` before 0.16.0. It lays out each module it can parse in that `ern`'s layout, and `make test` then fails its check of the layout. `make format` under the release `package.conf` names lays the modules out again in that release's layout, and `make test` then passes. An `ern` before 0.16.0 leaves a module it cannot parse, such as one that writes a `use`, as it stands, writes the error, and `make format` fails.

In a checkout between releases, `VERSION` still names the last release. `make release` there writes an archive under that release's name with other code, and `make install` enters the build under that release's number.

`make doc` writes the module pages, CommonMark, under `build/doc/`, and the manual pages, roff, under `build/man/`, where `man -M build/man Ernest.Libsodium.Box` shows a module's page. The library's archive carries the module pages under `docs/modules/` and the manual pages under `docs/man/man3/`, which `man -M docs/man` reads in the unpacked archive. `make clean` also removes the `ebin/` and `priv/` that `make lib` lays out at the top.

## Using it

A program outside this repository puts the library's build on its load path when it is compiled and when it is run. When it is run, the binding's `ebin` stands there too: `--libs-dir` names the directory that holds the binding. Below, `<repo>` stands for this repository's path once `make` has built it:

```
ern build --load-path <repo>/build main.ern
ern run --load-path <repo>/build --libs-dir <repo>/erl main.erc
ern test --load-path <repo>/build --libs-dir <repo>/erl main.erc
ern shell --load-path <repo>/build --libs-dir <repo>/erl
```

A program that uses the library has no module `Crypto` of its own. Eight of the library's modules name Ernest's `Crypto`, which such a module would hide. A program that names one of the eight is then refused, by its build or only by its run, in words that differ with how it reaches the library. The remedy is to give the program's `Crypto` another name.

`examples/secret_box.ern` is a whole program over the library. Its heart seals a message under a secret key, opens it, and shows that a changed ciphertext does not open; the file holds the rest, which prints the lines and checks each:

```ernest
use Libsodium.SecretBox

fn sealAndOpen() : List(String) = {
    let key = SecretBox.randomKey();
    let nonce = SecretBox.randomNonce();
    let text = "meet me at noon";
    let message = String.toUtf8(text);
    let ciphertext = SecretBox.seal(message, nonce, key);
    let opened = SecretBox.open(ciphertext, nonce, key);
    let changed = flipFirstBit(ciphertext);
    let messageSize = Bytes.size(message);
    let ciphertextSize = Bytes.size(ciphertext);
    ["sealed a message of \{messageSize} bytes into a ciphertext of \{ciphertextSize}",
     checked("opened under the same key and nonce: \{text}", opened == Some(message)),
     checked("a ciphertext changed in one bit does not open",
             SecretBox.open(changed, nonce, key) == None)]
}
```

Beside it, `examples/box.ern` seals a message from one key pair to another, and `examples/sealed_box.ern` seals one to a public key from a sender with no key pair. `examples/signature.ern` signs a message and verifies it, and `examples/password.ern` hashes a password for storage and checks a login against it. `examples/secret_stream.ern` seals a message in parts as a stream and refuses one cut short, and `examples/generic_hash.ern` hashes bytes, with a key and without. `make test` builds and runs each.

The library's own page, `build/doc/libsodium.md` once `make doc` has run, or `man Ernest.Libsodium` once it is installed, lists every module and is the page to start from. A page's *Since* line gives this library's version, not the C library's.

`make install` builds the library and enters it and its manual pages into the installation of the `ern` that runs, by `ern install`. A program with no `package.conf` of its own then loads it with no option, `ern build main.ern` and `ern run main.erc`. While the library is installed, the four commands at this section's start are refused, since `--load-path` and `--libs-dir` would load it a second time. `man Ernest.Libsodium.Box` reads a module's page where `man` reads Ernest's own, and `make uninstall` takes the library and its pages out. Without a checkout, `ern install libsodium-0.2.0.tar.gz` enters the release's archive, below, into the installation as `make install` does, and `ern uninstall libsodium` takes it out.

A program that names the library in its `package.conf` takes it from the release's archive, which stands with its checksum on the repository's [releases page](https://github.com/joagre/ernest-libsodium/releases), its `sha256` in the `.sha256` file beside it. The program's whole `package.conf`:

```json
{
  "ernest": "0.16.0",
  "packages": [
    {
      "name": "libsodium",
      "version": "0.2.0",
      "url": "https://github.com/joagre/ernest-libsodium/releases/download/v0.2.0/libsodium-0.2.0.tar.gz",
      "sha256": "<the 64 hexadecimal digits of libsodium-0.2.0.tar.gz.sha256>"
    }
  ]
}
```

`ern unpack` downloads nothing. Run first, it names the file under `lib/` to download the archive to, and stops. Run again once the archive stands there, it checks the archive's digest and unpacks it. The archive's NIF loads on Linux on x86-64, with glibc 2.33 or later. Neither `ern unpack` nor `ern install` checks the machine. On any other machine, `ern unpack`, `ern build` and `ern install` succeed without a word. When the program runs, the host warns that the NIF did not load, and the first call that reaches the C faults. Where the C builds, a checkout of the release's tag serves that machine. There `make install` enters the library into the installation, or `make release` writes an archive for that machine, which a program names in its `package.conf` by that archive's own digest.

## The documents

`src/libsodium.ern` is the library's root module, and [`docs/design.md`](docs/design.md) its design. [`CHANGES.md`](CHANGES.md) says what each release changes, and what a user of the release before must change. In the repository, `docs/README.md` says what each other document is, and `SECURITY.md` where a security hole is reported.

The tests live in the modules they test, which `make test` runs. `tools/` holds the checker of the documents, which `make test` runs last.

## License

This library is released under the Zero-Clause BSD license, 0BSD, the terms in [`LICENSE`](LICENSE). The C library libsodium is under the ISC license, some of its parts under the two-clause BSD license or dedicated to the public domain. The binding is under the MIT license. All are carried with their notices in [`THIRD_PARTY_LICENSES`](THIRD_PARTY_LICENSES). [`ACKNOWLEDGMENTS.md`](ACKNOWLEDGMENTS.md) names the people the library stands on.
