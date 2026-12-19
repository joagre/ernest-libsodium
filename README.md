# Libsodium

*The Importance of Being Ernest, a Trivial Comedy for Serious People*

Libsodium is [libsodium](https://libsodium.org), the cryptography library, for [Ernest](https://ernest-lang.org): its boxes, signatures, password hashing and the rest of its API, with Ernest's types. It stands over the Erlang binding [`libsodium`](https://github.com/potatosalad/erlang-libsodium), which compiles libsodium into a NIF. Nothing is built yet, and [`docs/plan.md`](docs/plan.md) says what comes first. This repository was begun from [`ernest-template`](https://github.com/joagre/ernest-template).

## Building

It needs [Ernest](https://ernest-lang.org) on your `PATH`: the release this repository's `package.conf` names, or a later one. In a checkout, `make test`, `make install` and `make release` need git too, and `make release` needs `sha256sum`. Before Ernest's 1.0 a later release may refuse the library, and the library is then brought to that release. An older `ern` stops `make` with a line that names both releases. One before 0.11.0 stops it with `ern: no job unpack`. `ERN=path/to/ern make` names another `ern`, and its directory stands first on `PATH` for everything the build starts.

Where only root may write, as under `/usr/local`, `make` runs first as yourself, and `sudo env PATH="$PATH" make install` after it, so that nothing in the checkout is compiled again and its files stay yours. `make uninstall` runs as `sudo env PATH="$PATH" make uninstall`. `env PATH="$PATH"` gives root your `ern` and `erl`, which its own `PATH` may lack. Where you built with `ERN=path/to/ern`, each `sudo` line ends with the same `ERN=path/to/ern`.

```
make            # builds: lib/ filled, each package and then the library compiled
make test       # in a checkout: every module's tests, test/ and the examples where they exist,
                # a dependent's build of the library, and the check of the documents
make examples   # each program of examples/ built and run, what it writes under build/examples/
make doc        # the module pages under build/doc/, and the manual pages under build/man/man3/
make release    # make test, then the archive, build/libsodium-<version>.tar.gz, and its checksum beside it;
                # needs a released ern, and every file it carries committed
make install    # builds, then enters the library and its manual pages into the installation of the ern that runs, by ern install
make uninstall  # takes the library and its pages out of that installation, by ern uninstall
```

A package the library loads is an entry of `package.conf`, its name, version, URL and digest, as the report's §11.9 says. `make lib` runs `ern unpack`, which unpacks each package from its archive under `lib/`, `lib/<package>-<version>.tar.gz`, and says which archive to download where one is not there. It then builds each Erlang application `ERL_DEPS` names, a git submodule under `erl/`, by its own `make`. `make` builds each package before the library.

Everything the library loads beyond the standard library and Ernest's own libraries is a package under `lib/` or an Erlang application under `erl/`. `--libs-dir erl` puts each application's `ebin` on the load path of the tests. A repository with an `erl/` is cloned with `--recursive`. `make examples` runs each program of `examples/` with one argument, the path it writes. That path is `build/examples/<program>` followed by the Makefile's `EXAMPLE_SUFFIX`. `make doc` writes the module pages, CommonMark, under `build/doc/`, and the manual pages, roff, under `build/man/`. The library's archive carries the module pages under `docs/modules/` and the manual pages under `docs/man/man3/`, which `man -M` reads. `make format` lays the modules out. `make clean` removes what the build wrote, and each package `ern unpack` wrote beside its archive. It leaves the archives, a package linked under `lib/` by hand, and what each Erlang application built.

## The documents

`src/libsodium.ern` is the library's root module, and [`docs/design.md`](docs/design.md) its design; in the repository, `docs/README.md` says what each other document is.

The tests live in the modules they test, which `make test` runs. `test/`, where it exists, holds tests run end to end, modules of tests that run the library with the checkout as their working directory, and `make test` runs them too. `tools/` holds the checker of the documents, which `make test` runs last.

## License

Libsodium is released under the Zero-Clause BSD license, 0BSD, the terms in [`LICENSE`](LICENSE). Third-party code, where there is any, is listed with its licenses in `THIRD_PARTY_LICENSES`.
