# The build

How the Makefile, the launcher, the archive and the installation are arranged, the same in every application begun from `ernest-template`. It is the template's, and changes there; the report's sections cited are Ernest's.

## The Makefile

One Makefile at the top. The variables an application edits stand first, and the rest is the same in every application, its targets among it, which the Makefile's head lists, beside any a copy adds of its own. There is no light run and no full run, since an application's whole suite runs in seconds, and where one day it does not, that is a defect of the tests to measure.

**The load path.** The libraries of Ernest's own stand on every job's load path by the toolchain's own rule (§11.1, §11.2). The packages `package.conf` names stand under `lib/`, which is the manifest's alone, and every job started in the package, or given it by `--package-dir`, puts them on the load path (§11.9). The Makefile writes no package's path.

In a checkout the program's Erlang applications stand under `erl/`, each built there by its own `make` with its `ebin` and its `priv`. `lib` lays them out at the top, in `ebin/` and `priv/`, as a package holds them, so that a checkout linked under another program's `lib/` loads them. The root package's own `ebin/` stands on the load path of `ern test` and `ern run` by itself (§11.9). In a checkout `--libs-dir erl` stands before it, as in the launcher, since the host finds the top `priv/` by the checkout's name up to its first `-`, which need not be the program's. A module gone from an application's `ebin` is gone from the top at the next `make lib`; the `.beam` of a source that was deleted stays in that `ebin` until the application's own `make` or a person removes it.

`lib` lays the applications out in a temporary directory and writes the top only where it would change, so a `make` after `make`, as `make install` under `sudo`, writes nothing there.

`ERL_DEPS` is in build order. `ern build` orders the packages itself, each after those its manifest names.

**The build.** `all` fills `lib/` by `ern unpack` and builds each Erlang application `ERL_DEPS` names by its own `make`, in a checkout and wherever `erl/` stands, with `CC` in that make's environment, the compiler make names with `-ffile-prefix-map=<checkout>=.`, so that the C it builds names no path of the checkout. An application whose own make sets `CC` keeps its own. One with no `Makefile` is refused, naming `git submodule update --init` in a checkout, and elsewhere, as in GitHub's download of a tag, which leaves a submodule empty, `git clone --recursive`. `all` then lays the applications out at the top, refusing first another application's `priv/` and `ERL_PRIV` as `release` does, and then runs `ern build src`. That builds each package's `src/` into its own `build/` with the consumer's own `ern`, and then the program's `src/`. `build` follows `lib`, under `make -j` too.

**The least release.** `package.conf`'s `ernest` is the least release the program is written for. An `ern` that cannot be run, as where none is on `PATH`, is refused in a line that names that release, where Ernest is found, and `ERN=`. `lib` refuses it first, and so does every target that builds, and `format`, `release` and a library's `uninstall` refuse it too. An earlier `ern` is refused in its own words: from 0.14.0 by every job that reads `package.conf`, `ern unpack` first under `make`, and before it by `ern build` alone (§11.9). A development build passes where its three numbers do, since the applications are written against Ernest's unreleased builds to drive the language.

**The pages.** `doc` writes the module pages, CommonMark, under `build/doc/` with their listing, `build/doc/_index.md`, and then the manual pages, roff, in one directory, `build/man/man3/`, where `man -M build/man` finds them, by `ern doc`'s `--doc-root` (§11.4).

**Test.** What `test`'s check of the documents holds is the opening comment of `tools/docs.ern`, and the check names each break. `test` runs in a checkout alone, since the checker of the documents stands under `tools/`, which an archive does not carry, and reads what git tracks; where `tools/` or `.git` does not stand, and for each case of *The tracked files*, it refuses before its build, under `make -j` too. Where a module is not in the layout, `ern format --check` names it, with the command that lays it out (§11.6). A run that passes ends with the line `make test passed`, since the check of the documents writes nothing where it finds nothing.

`test` builds a dependent too, in a temporary directory it removes: a `package.conf` that names the program, `lib/<name>` linked to the checkout, and one module, so that a module of the program that a dependent's `ern build` refuses fails the program's own `test` (§11.9). It names each package under the checkout's `lib/` too, by its directory and its `VERSION`, linked there, since a dependent names every package the program does. No entry holds the `-dev` that a `VERSION` between releases ends in, so each leaves it out (§11.9).

Where `ERL_DEPS` names an application, the dependent's module calls `module_info/0` of each module of each application's `ebin`, the modules `lib` lays out in the top `ebin/`, and `test` runs the dependent by `ern run`. So a module that a dependent cannot load through `lib/<name>` fails `test` in the words of the run's fault (§12.3): one missing from the top `ebin/`, or a NIF's module whose library is not laid out in the top `priv/`. The run takes no `--libs-dir`, since the applications under `erl/` would then stand before `lib/<name>` on the load path and load in its place (§11.2). Where one has the name of a package the dependent names, `ern run` refuses the run instead (§11.9). Elsewhere the module is empty, and the dependent is only built.

**The tracked files.** In a checkout, `test`, `release`, `install` and `format` ask git which files it tracks. `test`, `release` and `format` refuse each case below before they build or write, and `install` before it stages or writes anything under `PREFIX`:

- where git does not answer, or tracks no file;
- a symbolic link git tracks, since a recipe that copies it could follow it out of the checkout;
- a submodule outside `erl/`, whose own links git does not list;
- a file under `src/`, `examples/`, `deploy/` or `assets/` whose name holds anything but ASCII letters, digits and `/ . _ - + @ = ,`, since `make` writes each name into its recipes.

**The examples.** A program of `examples/` is an `.ern` file at its top. An `.ern` file in a directory under it is a module, built and laid out with the programs and not run, and any other file is data. An `.ern` file that is data stands in a directory whose name begins with a dot, which `ern` passes over.

`examples` builds each program into `examples/build/` with the program on its load path, and runs it with one argument, `build/examples/<program>` followed by `EXAMPLE_SUFFIX`, the path it writes; a status other than 0 fails it. Where `examples/` holds no program, or does not stand, `examples` says so and succeeds. `test` runs `examples`, where there is a program, before its check of the documents. `EXAMPLES_MADE`, among the variables an application edits, names each directory the build writes under `examples/`, `examples/build/` and any a copy adds; `clean` removes each, and the documents an unpacked archive carries leave each out.

An example a person also runs by hand, a server to visit or a client of a real service, keeps that way beside the one argument, as its opening comment says; with the argument, it needs nothing beyond the machine and its own data. By hand in a checkout, it runs as `examples` runs it: `ern run --load-path build examples/build/<program>.erc` and its arguments, with `--libs-dir erl` where `erl/` stands.

**Run.** `run` builds the program and then each target `RUN_NEEDS` names, and runs the launcher with the arguments `RUN_ARGS` names; both are among the variables an application edits, and empty by default. A library has nothing to run, and `run` says so. A program is a library where nothing stands at `bin/<name>`; a launcher there that is not executable is refused by every target.

**Clean.** `clean` removes what the build wrote, `stage/` among it, and each package `ern unpack` wrote under `lib/` where its archive stands beside it, with `ern unpack`'s lock. Where `ERL_DEPS` names an application and `erl/` stands, it removes the top `ebin/` and `priv/` too; an unpacked archive keeps its own. It leaves the archives, a link or a directory put under `lib/` by hand, and what each Erlang application under `erl/` built.

## The launcher

`bin/<name>` runs `ern run` on the module its own name names, with its root as the run's root package, `--package-dir`, and the program's Erlang on the load path. It first follows the path it is run by through its links, by `realpath`, so that a link to it runs it as the file itself does, under the file's name. Its root is `../lib/<name>/` where the module's compiled form stands there, beside an installed launcher, and `..` otherwise, a checkout or an unpacked archive: one file for the three. The program's Erlang stands in the root's `ebin/`, the root package's own (§11.9), and before it in each application under the root's `erl/`, by `--libs-dir`, where `erl/` stands.

It forwards a leading `--config-dir dir`, the one option an operator gives, and refuses, with status 2, a `--config-dir` with nothing after it or with an empty argument; everything after them goes to the program. It runs the `ern` on `PATH`, or the one `ERN` names, and before the run refuses, with status 127, one it cannot find or that is not an executable file, saying to put `ern` on `PATH` or name it with `ERN=`, and then, with status 1, a program that is not built, naming the `make` that builds it. Each refusal of its own is said under the program's name. The working directory stays the caller's.

## The archive

`release` refuses first, before it runs `test`, under `make -j` too. It refuses, in this order:

1. a directory that is no checkout, where `tools/` or `.git` does not stand;
2. a `VERSION` that ends in `-dev`, a version between releases, whose archive no `package.conf` can name (§11.9);
3. an `ern` that cannot be run, and a development build of `ern`, whose version text has `-dev` or `+<commit>` after the version (§11.7);
4. a `PATH` that finds no `sha256sum`, which writes the archive's checksum, and one that finds no `strip`, where `ERL_PRIV` names anything;
5. each case of *The tracked files*;
6. a tracked file not committed, and a file git does not track, ignored or not, under `src/` or among `package.conf`, `VERSION`, the `Makefile`, the launcher and the documents at the top and `docs/design.md`, or in the top `ebin/` and `priv/` where `ERL_DEPS` is empty;
7. another application's `priv/`;
8. a path `ERL_PRIV` names that leaves `priv/`, absolute or through `..`, or that holds a name that begins with a dot.

An untracked file under `examples/`, `deploy/` or `assets/` is left out. `lib/` and what is built under `erl/` are carried as they stand: `release` finds neither a package there that no entry names, nor one whose files were changed at its entry's version, nor Erlang whose source git does not hold. In a fresh clone they hold what `package.conf` and the commit name, and an archive to publish is made there (`docs/release.md`).

Once `test` has built `erl/`, and before it stages, `release` refuses an empty `ERL_PRIV` where the application of the program's name has a `priv/`, one that names a path where it has none, and a path it names that the build did not make.

It then stages the archive's tree in `stage/<name>-<version>/`, outside every build root, so that a release cut short leaves nothing `test` runs, and writes `build/<name>-<version>.tar.gz`, a package as §11.9 has one: `package.conf` and `VERSION`, the launcher where there is one, the files git tracks under `src/`, the compiled modules, the program's Erlang, each package under `lib/`, the user's documents, and the `Makefile`, so that `make`, `make run` and `make install` run in the unpacked archive. One shape for an application and a library, so that any archive can be a dependency, and `ern unpack` takes it: one directory named as the archive, each member a directory or a regular file, and a link inside a package or an application copied as the file it leads to. Whatever user and mask made it, each member is owned by root, by number, readable by every user and writable by its owner alone.

Every module stands at `src/<name>.ern` or under `src/<name>/`, so that the archive can be a dependency: under a dependent's `lib/` the package is named, and the dependent's `ern build` refuses a module of it at any other namespace (§11.9). The program's own build holds no such rule, so `test` builds a dependent to hold it.

A package under `lib/` travels as §11.9 has one: its `package.conf`, `VERSION`, `src/`, `ebin/` and `priv/`, and the compiled modules of its `build/`, with its `LICENSE` and `THIRD_PARTY_LICENSES`, and nothing else of it. `ern unpack`, and `ern install` of an archive, unpack nothing under an archive's `build/` and build a package from its `src/` (§11.9), so the compiled modules serve an application's operator, who unpacks the archive and runs `make install`. The copy passes over each name that begins with a dot, at any depth, as `ern install`'s does (§11.9).

The program's Erlang stands at the archive's top, as a package's does: every application's `.beam` files and `.app` file in one `ebin/`, and nothing else of its `ebin/`, and beside it, of the `priv/` of the application of the program's name, what `ERL_PRIV` names and nothing else, each at its path there, where the host finds it by the name of the directory that holds it. Where `ERL_DEPS` names an application, `release` strips each `.beam` of the stage's `ebin/` to what the loader reads and the module's attributes, by `beam_lib:strip_files`. Where `ERL_PRIV` names anything, it strips the debug information from each `.so` of the stage's `priv/`, by `strip -S`. It leaves the checkout's build as it was. Before it writes the archive, it refuses a file of the stage's `ebin/` or `priv/` that names the checkout's path.

`ERL_PRIV`, among the variables an application edits, names files or directories under that `priv/`, and `.` names the whole. It is read in a checkout and wherever `erl/` stands, and an unpacked archive's `priv/` is carried as it stands. A name under either `priv/` that begins with a dot is passed over at any depth, as a package's is, and `release` and `install` refuse a path `ERL_PRIV` names that holds one. `release` and `install` refuse another application's `priv/`, which no one would find there; such an application is a package of its own.

An archive carries the user's documents alone, each where it exists: `README.md`, `LICENSE`, `THIRD_PARTY_LICENSES`, `ACKNOWLEDGMENTS.md`, `CHANGES.md`, `docs/design.md`, `examples/`, `deploy/`, what an operator of the program reads and uses, and `assets/`, whose pictures the documents may show. Of `assets/` it leaves out `social.png`, the social preview, which GitHub takes from the repository's settings. Every other document stays in the repository. `release` writes the archive's checksum beside it, `build/<name>-<version>.tar.gz.sha256`, and the two are published together.

Last, `release` has `ern unpack` take the archive, in a temporary directory whose `package.conf` names it with its digest, so that an archive that breaks a rule of Ernest's is found before it is published (§11.9). Where `ern unpack` refuses it, `release` removes the archive and its checksum and leaves the stage as it is.

A library's archive also carries its pages, which `ern doc` writes from the committed sources into the stage, so that no page an earlier `ern` left under `build/` is carried: the module pages under `docs/modules/` at their paths, their listing as the README, and the manual pages under `docs/man/man3/`, one directory, where `man -M` finds them. A dependent's `lib/` then holds the pages of the release it stands on. An application's archive carries neither.

## The installation

An application's `install`, from a checkout or an unpacked archive, builds and then puts what stands built under `PREFIX`, `/usr/local` by default, as Ernest's own `make install` does: the launcher in `bin/`; the compiled modules, `package.conf` and `VERSION`, the packages under `lib/` and the program's Erlang under `lib/<name>/`, laid out as the archive lays them; and the documents under `share/doc/<name>/`, each at its path in the archive, so that the README's links resolve there. It puts no manual page. Each file it writes belongs to whoever runs it, root under `sudo`, whoever owns the tree it copies from, and is readable by every user and writable by its owner alone, whatever the mask.

Where `DESTDIR` is given, `install` writes under `PREFIX` inside that directory, and `uninstall` removes from there: `make install DESTDIR=stage` puts the launcher at `stage/usr/local/bin/<name>`. A packager stages a package so. No installed file names the prefix, so the staged tree runs from wherever it is moved. Below, "under `PREFIX`" means inside `DESTDIR` where one is given.

Under the `ern` that built the modules, `install`'s build compiles nothing again, so that an archive installs as it was compiled; under another, it builds them again from the sources the archive carries (§11.1). Before anything under `PREFIX` is removed or written, it refuses:

- in a checkout, each case of *The tracked files*;
- a program with no `build/<name>.erc`, as where no `src/<name>.ern` stands;
- another application's `priv/` and `ERL_PRIV`, as `release` does;
- a `lib/<name>` there that is no installation, one that is not empty and holds neither `package.conf` nor `build/<name>.erc`; an install of a release before `package.conf` came holds the second alone;
- where there is no `lib/<name>`, a launcher or a `share/doc/<name>` of another program's.

It replaces an installation already there whole. Into one that holds `build/<name>.erc` and no `package.conf`, it copies `package.conf` before anything there is removed. It removes the launcher first, then what `lib/<name>` holds but `package.conf`, then the documents, and `package.conf` last, and copies `package.conf` first, so that an install cut short leaves an installation the next one replaces.

`uninstall` refuses the same `lib/<name>`, copies `package.conf` into one that holds none as `install` does, removes exactly what `install` put there, then `share/doc`, `share`, `lib` and `bin` under `PREFIX`, each where it is empty, and never `PREFIX` itself.

A library's `install` builds it, then enters it into the installation of the `ern` that runs, by `ern install` (§11.9). It gives `ern install` a tree staged under `stage/` as `release` stages one, removed once installed: `package.conf`, `VERSION`, `src/`, in a checkout the files git tracks there, and the Erlang's `ebin/` and `priv/`, with `LICENSE` and `THIRD_PARTY_LICENSES` where each exists, which `ern install` copies with the package (§11.9). The tree is made readable by every user, as `ern install` wants it (§11.9).

From a checkout, a library's `install` refuses each case of *The tracked files* before anything is staged or installed. `ern install` writes the manual page of each of its modules into the installation's `share/man/man3`, where `man` finds it. Its `uninstall` takes it out, by `ern uninstall <name>`, which removes the pages too (§11.9). Neither takes `PREFIX` or `DESTDIR`, and each refuses one given: a package goes into the tree of the `ern` that installs it.

An installed program runs under the `ern` that built it, and §11.2 refuses it under another. The source travels so that a consumer, and `install` under another `ern`, builds the modules again, and the compiled modules so that an operator of the same release runs the application as it is. The `lib/` that travels serves the operator, for whom the archive is whole; a consumer names every package in its own `package.conf`.
