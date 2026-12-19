# NAME

*The Importance of Being Ernest, a Trivial Comedy for Serious People*

> This is `ernest-template`, the repository an Ernest application is begun from. *Beginning from the template*, the last section, says how, and its last step removes this line.

What the program is, in a sentence a stranger can read, and what it does. Then one showing, before *Building*: a picture, a session, or a few lines quoted from the program's own source. Then where to begin. Nothing here argues what the program's documents argue. This repository was begun from [`ernest-template`](https://github.com/joagre/ernest-template), whose last section says how.

## Building

It needs [Ernest](https://ernest-lang.org) on your `PATH`: the release this repository's `package.conf` names, or a later one. In a checkout, `make test`, `make install` and `make release` need git too, and `make release` needs `sha256sum`. Before Ernest's 1.0 a later release may refuse the program, and the program is then brought to that release. An older `ern` stops `make` with a line that names both releases. One before 0.11.0 stops it with `ern: no job unpack`. `ERN=path/to/ern make` names another `ern`, and its directory stands first on `PATH` for everything the build starts.

Where only root may write, as under `/usr/local`, `make` runs first as yourself, and `sudo env PATH="$PATH" make install` after it, so that nothing in the checkout is compiled again and its files stay yours. `make uninstall` runs as `sudo env PATH="$PATH" make uninstall`. `env PATH="$PATH"` gives root your `ern` and `erl`, which its own `PATH` may lack. Where you built with `ERN=path/to/ern`, each `sudo` line ends with the same `ERN=path/to/ern`.

```
make            # builds: lib/ filled, each package and then the program compiled
make test       # in a checkout: every module's tests, test/ and the examples where they exist,
                # a dependent's build of the program, and the check of the documents
make examples   # each program of examples/ built and run, what it writes under build/examples/
make run        # runs the program through its launcher with the arguments RUN_ARGS names
make doc        # the module pages under build/doc/, and the manual pages under build/man/man3/
make release    # make test, then the archive, build/<name>-<version>.tar.gz, and its checksum beside it;
                # needs a released ern, and every file it carries committed
make install    # builds, then installs under PREFIX, /usr/local by default, from a
                # checkout or an unpacked archive: make install PREFIX=/home/me/opt/local
make uninstall  # removes from PREFIX what make install put there, then share/doc, share,
                # lib and bin under it, each where it is empty, and nothing else
```

A package the program loads is an entry of `package.conf`, its name, version, URL and digest, as the report's §11.9 says. `make lib` runs `ern unpack`, which unpacks each package from its archive under `lib/`, `lib/<package>-<version>.tar.gz`, and says which archive to download where one is not there. It then builds each Erlang application `ERL_DEPS` names, a git submodule under `erl/`, by its own `make`. `make` builds each package before the program.

Everything the program loads beyond the standard library and Ernest's own libraries is a package under `lib/` or an Erlang application under `erl/`. `--libs-dir erl` puts each application's `ebin` on the load path of the tests and of the launcher, where there is one. A repository with an `erl/` is cloned with `--recursive`. `make examples` runs each program of `examples/` with one argument, the path it writes. That path is `build/examples/<program>` followed by the Makefile's `EXAMPLE_SUFFIX`. `make doc` writes the module pages, CommonMark, under `build/doc/`, and the manual pages, roff, under `build/man/`; a library's archive carries the module pages under `docs/modules/` and the manual pages under `docs/man/man3/`, which `man -M` reads. `make format` lays the modules out. `make clean` removes what the build wrote, and each package `ern unpack` wrote beside its archive. It leaves the archives, a package linked under `lib/` by hand, and what each Erlang application built.

## Running

`bin/<name> [--config-dir dir] [argument]...` runs the program from the checkout and from an unpacked release alike, with the packages its `package.conf` names on the load path, and its Erlang. It runs the `ern` on `PATH`, or the one `ERN` names, and an `ern` before 0.11.0 answers that `--package-dir` is not an option of `ern run`. Once `make install` has put it under a prefix, the installed `<name>` runs the same way, by its path or by a link to it, with the packages under its own `lib/`. An installed program runs under the `ern` that built it, and once that `ern` changes, `make install` from the program's archive builds it again. `--config-dir dir` makes the run a node, as *Running Ernest*, the deployment guide of the installation, says; everything else goes to the program.

## The documents

`src/<name>.ern` is the entry module, or a library's root module, and [`docs/design.md`](docs/design.md) the program's design; in the repository, `docs/README.md` says what each other document is.

The tests live in the modules they test, which `make test` runs. `test/`, where it exists, holds tests run end to end, modules of tests that run the program with the checkout as their working directory, and `make test` runs them too. `tools/` holds the checker of the documents, which `make test` runs last.

## License

NAME is released under the Zero-Clause BSD license, 0BSD, the terms in [`LICENSE`](LICENSE). Third-party code, where there is any, is listed with its licenses in `THIRD_PARTY_LICENSES`.

## Beginning from the template

`template/design.md` says why the template is as it is, and `template/log.md` how it came to be. Make a repository from the template, *Use this template* on GitHub, or a clone with its `.git` removed and `git init` run in it, and then:

1. Set the Makefile's `NAME` to the program's name, one lowercase word or words joined by `_`. Replace `NAME` and `<name>` with it in `CLAUDE.md`, and `<name>` in this file, and rename `bin/name` and `src/name.ern` to it. This file's `NAME`, its title and its license's line, is the name a user writes, and its first sentence writes it so: a library's namespace, `Http`, and a program's command, its name. A library has no launcher, and removes `bin/name`, *Running* and the `make run` line. It writes its `make install` and `make uninstall` lines so:

   ```
   make install    # builds, then enters the library and its manual pages into the installation of the ern that runs, by ern install
   make uninstall  # takes the library and its pages out of that installation, by ern uninstall
   ```

2. Write `src/<name>.ern`, the module `Name`, with its first test: a program's `main` is its entry point, and a library's module exports what it offers. Every module stands at `src/<name>.ern` or under `src/<name>/`, so that the archive can be a dependency, as `docs/build.md` says. A test cites the design's section it holds in the comment above it, `// design §1: …`, and every section is cited.
3. Say what the program does above and in `docs/design.md`, and begin `docs/plan.md`. `docs/log.md`'s first entry names the template's tag, the newest under *Tags* on its GitHub page, which the files `CLAUDE.md` calls the template's are refreshed from.
4. Set `LICENSE`, 0BSD as the template has it, with its year and holder, or another, with the README's sentence to match. Set the entries of `package.conf` and the Makefile's `ERL_DEPS` and `ERL_PRIV` as the program needs them. `VERSION` stays `0.0.0` until the first release sets it.

   An Erlang application the program stands on is a submodule under `erl/` of the application's name, read-only and pinned, never a copy. The program's own Erlang, a module its `foreign fn`s name, is the application of the program's name, `erl/<name>/`, tracked with the program. It holds its modules under `src/`, and a `Makefile` whose default target compiles them into its `ebin/`, which `.gitignore` names. `ERL_DEPS` names it as it names any other. Only the application of the program's name, a submodule or the program's own, carries a `priv/`: another is a package of its own. The archive carries what `ERL_PRIV` names of that `priv/`, `.` for all of it. `THIRD_PARTY_LICENSES` appears with the first borrowed file, and `ACKNOWLEDGMENTS.md` with the first name.
5. Turn on private vulnerability reporting in the repository's settings, where `SECURITY.md` sends a reporter, and name the repository in `.github/ISSUE_TEMPLATE/config.yml`, which sends a security hole there.
6. Remove what is the template's own:

   - this section, and the quoted line under the epigraph;
   - `template/`, the template's design note, log and tag steps;
   - its issue form, `.github/ISSUE_TEMPLATE/rule.yml`;
   - its `findings.md` and `language_feedback.md` under `docs/`, where they stand;
   - its own lines of `docs/known_issues.md`, and a heading they leave empty.

   Replace the two pictures under `assets/` with the program's own, and upload its social preview in the repository's settings. Then `git add -A` and `make test`, which reads the files git tracks; until this section and `template/` are gone, it names the paths the first step renamed.
