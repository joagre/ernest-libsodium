# The program's build and tests: one Makefile, the targets of every
# application begun from ernest-template, beside any a copy adds of its own.
# The variables an application edits stand first, below this list, and say
# what make run and make examples take. The rest is the same everywhere but
# for the targets a copy adds. Where a target works otherwise for a library,
# a line that begins `a library:` says how.
#
#   make          builds: lib/ filled, and the program compiled after each
#                 package package.conf names
#   make test     in a checkout: the layout, the tests of every module, test/
#                 where it exists, make examples where there is a program to
#                 build, a dependent's build of the program, run too where
#                 ERL_DEPS names an application, and then the documents, the
#                 design's citations, and the project's history kept out of
#                 the comments and what a user reads
#   make examples each program of examples/ built and run, what it writes
#                 under build/examples/; where examples/ holds no program, it
#                 says so and succeeds
#   make run      runs the program through its launcher with the arguments
#                 RUN_ARGS names, after the targets RUN_NEEDS names
#                 a library: has nothing to run, and says so
#   make lib      fills lib/: each package package.conf names unpacked there
#                 from its archive by ern unpack, and then, in a checkout and
#                 wherever erl/ stands, each Erlang application ERL_DEPS names
#                 built under erl/ by its own make, the C it builds naming no
#                 path of the checkout; it then lays the program's Erlang out
#                 at the top, ebin/ and priv/, as a package holds it
#   make doc      the module pages, CommonMark under build/doc/, and the
#                 manual pages, roff in one directory, build/man/man3/
#   make format   lays every module out
#   make release  in a checkout: the archive, build/NAME-VERSION.tar.gz, staged
#                 in stage/NAME-VERSION/, and its checksum beside it: its
#                 refusals first, then make test, then those that need erl/
#                 built; where ERL_DEPS names an application, each .beam of
#                 its ebin/ stripped to what the loader reads and the
#                 module's attributes; each .so of its priv/ stripped of its
#                 debug information; and a file of its ebin/ or priv/ that
#                 names the checkout's path refused; and last the archive
#                 tried by ern unpack, and removed where that refuses it
#                 a library: the archive also carries the module pages under
#                 docs/modules/ and the manual pages under docs/man/man3/
#   make install  builds, then installs under PREFIX, /usr/local by default,
#                 from a checkout or an unpacked archive alike: the launcher
#                 in bin/, build/'s modules, package.conf, VERSION, lib/'s
#                 packages and the program's Erlang in lib/NAME/, of its
#                 priv/ what ERL_PRIV names, and the documents in
#                 share/doc/NAME/; a DESTDIR given stands before PREFIX, as
#                 where a package is staged
#                 a library: builds, then enters the package, its manual
#                 pages and its license notices into the installation of the
#                 ern that runs, by ern install, and takes no PREFIX and no
#                 DESTDIR
#   make uninstall  removes from PREFIX what make install put there, and then
#                 share/doc, share, lib and bin under it, each where it is
#                 empty; it takes the DESTDIR the install was given
#                 a library: takes the package and its pages out of the
#                 installation of the ern that runs, by ern uninstall
#   make clean    removes what the build wrote, stage/ among it, ebin/ and
#                 priv/ at the top where erl/ stands, and each package ern
#                 unpack wrote under lib/ beside its archive; it leaves the
#                 archives, the links under lib/, and what each Erlang
#                 application under erl/ built

NAME        = libsodium
# The Erlang applications under erl/, each of its own name, in build order:
# a submodule for each the program stands on, and the application of the
# program's name, a submodule or the program's own Erlang, tracked.
ERL_DEPS    = libsodium
# What of erl/NAME/priv/ the archive and the installation carry, and nothing
# else of it: files or directories under it, each at its own path there, or
# . for the whole.
ERL_PRIV    = libsodium_nif.so
# What each program of examples/ writes, named by make examples: the suffix of
# the one path it is given.
EXAMPLE_SUFFIX =
# What the build writes under examples/, each directory: examples/build and
# any the program's own targets write, which git ignores, make clean removes
# and the documents leave out.
EXAMPLES_MADE = examples/build
# The arguments make run gives the launcher, and the targets it builds first.
RUN_ARGS    =
RUN_NEEDS   =

# The ern on PATH, or ERN=path/to/ern, whose directory then stands first on
# PATH for every target, so that whatever names ern by its name, a test or an
# example's shell, runs that one too; a file not called ern is not reached so.
# A ~ at its start, which a shell such as zsh leaves in make ERN=~/bin/ern, is
# expanded once here, by make's shell, since abspath and the launcher read none.
ERN        ?= ern
override ERN := $(if $(filter ~%,$(ERN)),$(shell echo $(ERN)),$(ERN))
export PATH := $(if $(findstring /,$(ERN)),$(abspath $(dir $(ERN))):)$(PATH)
# Where an application's make install puts the program and make uninstall
# removes it from; a library's refuses one given.
PREFIX     ?= /usr/local
# The directory a packager stages an application's installation in, nothing by
# default; a library's make install and make uninstall refuse one given.
DESTDIR    ?=

# Ernest's own libraries stand on every job's load path, and so does each
# package package.conf names, under lib/, for every job started here (report
# §11.9). Under ern test and ern run the root package's own ebin/ stands
# there by itself too, the program's Erlang as make lib lays it out and an
# unpacked archive holds it. The host finds the priv/ beside it by the root's
# name up to its first -, which in a checkout such as ernest-NAME is not the
# program's. So where erl/ stands, each application under it stands before
# that ebin/, through --libs-dir erl, as the launcher has it. ern build and
# ern doc read no application.
RUN_LIBS      = $(if $(wildcard erl/.),--libs-dir erl)
# The programs of examples/. An .ern file in a directory under it is a module,
# built and laid out with them and not run, and any other file is data.
EXAMPLES      = $(wildcard examples/*.ern)
VERSION       = $(shell cat VERSION)
# The paths ERL_PRIV names, each quoted, so that the shell expands none.
PRIV_PATHS    = $(patsubst %,'%',$(ERL_PRIV))
# Git on the checkout, read as whoever runs make, whose checkout it need not
# be, which git refuses unless told it is safe.
GIT           = git -c safe.directory='$(CURDIR)'
# The documents make release and make install take, the user's alone:
# README.md, LICENSE, THIRD_PARTY_LICENSES, ACKNOWLEDGMENTS.md, CHANGES.md and
# docs/design.md, each where it exists, and the files under examples/,
# deploy/ and assets/, whose pictures the documents may show. Of those three,
# a checkout gives the files git tracks, so that no untracked file goes in.
# An unpacked archive gives every file there but those under each directory
# EXAMPLES_MADE names. Neither gives assets/social.png, the social preview,
# which GitHub takes from the repository's settings.
DOCS          = $(strip \
                $(wildcard README.md LICENSE THIRD_PARTY_LICENSES ACKNOWLEDGMENTS.md \
                    CHANGES.md docs/design.md) \
                $(filter-out assets/social.png,$(if $(wildcard .git),\
                    $(shell $(GIT) ls-files examples deploy assets 2>/dev/null),\
                    $(shell find examples deploy assets -type f \
                        $(foreach dir,$(EXAMPLES_MADE),! -path '$(dir)/*') 2>/dev/null))))
# The sources make release takes: the files git tracks under src/, since a
# release is made in a checkout alone, where make test runs. Elsewhere git
# is not asked, since make expands the recipe before make release refuses.
SOURCES       = $(if $(wildcard .git),$(shell $(GIT) ls-files src 2>/dev/null))
# Where make install writes and make uninstall removes: PREFIX, and where a
# DESTDIR is given, PREFIX under it, one / between them, whether PREFIX begins
# with one or not. Below, "under PREFIX" means under this directory.
DEST          = $(if $(DESTDIR),$(DESTDIR:%/=%)/$(PREFIX:/%=%),$(PREFIX))
# An installation's own directories under PREFIX, beside its launcher.
TREE          = $(DEST)/lib/$(NAME)
DOC_DIR       = $(DEST)/share/doc/$(NAME)
# Whether the program is a library, with no launcher at bin/NAME: yes, or
# nothing. A launcher that is not executable, as where a checkout dropped its
# mode, is refused before any target runs.
LIBRARY      := $(shell test -e bin/$(NAME) || echo yes)
$(if $(shell test ! -e bin/$(NAME) || test -x bin/$(NAME) || echo no),\
    $(error bin/$(NAME) is not executable: chmod +x bin/$(NAME)))
# A PREFIX or a DESTDIR given to a library, on make's command line or in the
# environment, which make install and make uninstall refuse; the default PREFIX
# is not given, and neither is an empty DESTDIR.
PLACE_GIVEN   = $(and $(LIBRARY),$(filter command line environment%,$(origin PREFIX))$(DESTDIR))

.PHONY: all lib build test examples run doc format release install uninstall clean

all: lib build

# The release package.conf names, the least the program builds with.
FLOOR = $$(sed -n 's/.*"ernest" *: *"\([^"]*\)".*/\1/p' package.conf)
# ERN as a job started in another directory names it.
ERN_THERE = $(if $(findstring /,$(ERN)),$(abspath $(ERN)),$(ERN))

# An ern that cannot be run refused by a target, before that target runs one:
# the file ERN names where it holds a /, and otherwise the one on PATH. Its line
# names the release package.conf names and the remedy, as the launcher's does.
found = $(if $(findstring /,$(ERN)),test -f $(ERN) && test -x $(ERN),command -v "$(ERN)" >/dev/null) || \
	{ echo "cannot run $(ERN): make needs Ernest $(FLOOR), or a later release with the same major" \
	    "number, from https://ernest-lang.org; put ern on PATH, or name it with ERN=path/to/ern"; exit 1; }

# An ern that cannot be run is refused first, for every target that builds.
# ern unpack refuses an ern earlier than the release package.conf names, from
# 0.14.0 on, and names each archive that is not under lib/, and the URL to
# download it from where package.conf gives one. It makes lib/ where
# package.conf names a package and lib/ is not there (report §11.9). The
# Erlang applications are built in a checkout, where .git stands, and wherever
# erl/ stands; an unpacked archive has neither, and holds their modules in its
# own ebin/. Each is built with CC in its make's environment, make's compiler
# with -ffile-prefix-map=CURDIR=., so that the C it builds names no path of
# the checkout. An application whose own make sets CC keeps its own. An
# application with no Makefile is refused, naming git submodule update --init
# in a checkout, and elsewhere, as in GitHub's download of a tag, which leaves
# a submodule empty, git clone --recursive. Where ERL_DEPS names an
# application and erl/ stands, the applications are then laid out at the top
# by erlang, as a package holds them, so that a checkout linked under another
# program's lib/ loads them (report §11.9). Before anything there is written,
# privs and carried refuse another application's priv/ and ERL_PRIV as make
# release does. erlang then lays them out in a directory of mktemp's, removed
# however the step ends, and the top is written only where it would change:
# ebin/ and priv/ are each replaced whole by the layout's where same finds
# them apart, and removed where the layout has none, so that no module gone
# from an application's ebin/ stays, and a make run after make, as make
# install under sudo, writes nothing there. Elsewhere, as in an unpacked
# archive, nothing at the top is removed or written.
lib:
	@$(found)
	$(ERN) unpack
	@test ! -e .git && test ! -d erl || for app in $(ERL_DEPS); do \
	    test -f erl/$$app/Makefile || { \
	        if test -e .git; then echo "erl/$$app is empty: git submodule update --init"; \
	        else echo "erl/$$app is empty, and this directory has no .git:" \
	            "clone the repository with git clone --recursive"; fi; \
	        exit 1; }; \
	    CC="$(CC) -ffile-prefix-map=$(CURDIR)=." $(MAKE) -C erl/$$app || exit 1; \
	done
	@if test -n "$(ERL_DEPS)" && test -d erl; then \
	    $(privs); \
	    $(carried); \
	    laid=$$(mktemp -d) || exit 1; \
	    trap 'rm -rf "$$laid"' EXIT; trap 'exit 1' HUP INT TERM; \
	    $(call erlang,"$$laid") || exit 1; \
	    for dir in ebin priv; do \
	        if test ! -e "$$laid/$$dir"; then rm -rf $$dir || exit 1; \
	        elif ! $(call same,"$$laid/$$dir",$$dir); then \
	            rm -rf $$dir && mv "$$laid/$$dir" $$dir || exit 1; \
	        fi; \
	    done; \
	fi

# ern build refuses an ern earlier than the release package.conf names, as
# every job that reads it does, and builds each package it names, in their
# order, before the program (report §11.9). It comes after lib, under make
# -j too, so that the packages stand under lib/ when it starts.
build: lib
	$(ERN) build src

# A directory that is no checkout refused by make $(1) in its own words,
# before anything of its own runs. It is refused where tools/ does not
# stand, which an archive does not carry, and then where .git does not stand,
# as in a tree of git archive. tools/ is asked first, so that an unpacked
# archive, which has neither, is told of tools/.
checkout = test -d tools || \
	{ echo "make $(1) runs in a checkout of the repository; this directory has no tools/"; exit 1; }; \
	test -e .git || \
	{ echo "make $(1) runs in a checkout of the repository; this directory has no .git"; exit 1; }

# It runs in a checkout alone, since the checker of the documents stands under
# tools/, which an archive does not carry, and reads what git tracks; it
# refuses where tools/ or .git does not stand, and what listed refuses, before
# its build, which then runs as a make of its own, so that the refusals come
# first under make -j too. ern format --check names a module not in the
# layout, in its own words, with the command that lays it out. The documents
# come last, since a library's doc blocks are read from its compiled modules.
#
# A dependent of the program is built too, in a directory of mktemp's removed
# however the step ends: a package.conf that names the program and the
# release the program's own names, lib/NAME linked to the checkout, and one
# module, so that a module of the program that a dependent's ern build
# refuses, one outside src/NAME.ern and src/NAME/, fails make test in ern's
# words (report §11.9). Since a dependent names every package the program
# does, its package.conf names too each directory under lib/ that holds a
# package.conf, a link put there by hand among them, by its name and its
# VERSION, after the program's entry, and its lib/ links each to the
# checkout's; an archive and the lock are passed over. An entry leaves out
# the -dev that a VERSION between releases ends in, which no entry holds
# (report §11.9). Each ern job of the step runs in the dependent, which
# takes ERN by its absolute path.
#
# Where ERL_DEPS names an application, ern run runs the dependent too. Its
# module holds, for each .beam of each application's ebin, the modules lib
# lays out in the top ebin/, a foreign fn that calls the module's
# module_info/0, and a main that calls each. So a module that a dependent
# cannot load through lib/NAME fails make test in the words of the run's
# fault (report §12.3): one absent from the top ebin/, or a NIF's module
# whose library is not laid out in the top priv/. Each foreign fn names its
# module between single quotes, as Erlang writes any atom, so that one Erlang
# quotes, Elixir.Foo, is named too: \ and ' escaped as Erlang escapes them,
# and then \ and " as an Ernest string's (report §8.4, §2.5). The run takes no
# --libs-dir, since the ebin of each application under erl/ would then stand
# before lib/NAME/ebin and load in its place (report §11.2). Where one has
# the name of a package the dependent names, ern run refuses the run instead
# (report §11.9). Elsewhere the module is empty, and the dependent is only
# built.
test:
	@$(call checkout,test)
	@$(call listed,test)
	@$(MAKE) --no-print-directory all
	$(strip $(ERN) format --check src tools $(wildcard test) $(if $(EXAMPLES),examples))
	$(strip $(ERN) test $(RUN_LIBS) build)
	$(ERN) build --source-root tools --build-root tools/build tools
	$(ERN) test tools/build
	@if test -d test; then \
	    $(ERN) build --source-root test --build-root test/build --load-path build test && \
	    $(ERN) test --load-path build $(RUN_LIBS) test/build; \
	fi
	@if test -n "$(EXAMPLES)"; then $(MAKE) --no-print-directory examples; fi
	@echo "a dependent's build$(if $(strip $(ERL_DEPS)), and run) of $(NAME)"
	@dependent=$$(mktemp -d) || exit 1; \
	trap 'rm -rf "$$dependent"' EXIT; trap 'exit 1' HUP INT TERM; \
	mkdir "$$dependent/src" "$$dependent/lib" && \
	ln -s "$(CURDIR)" "$$dependent/lib/$(NAME)" || exit 1; \
	entries='{"name": "$(NAME)", "version": "$(patsubst %-dev,%,$(VERSION))"}'; \
	for dir in lib/*/; do \
	    dir=$${dir%/}; \
	    test -f "$$dir/package.conf" || continue; \
	    version=$$(tr -d '[:space:]' < "$$dir/VERSION") && \
	    ln -s "$(CURDIR)/$$dir" "$$dependent/$$dir" || exit 1; \
	    entries="$$entries, {\"name\": \"$${dir#lib/}\", \"version\": \"$${version%-dev}\"}"; \
	done; \
	printf '{"ernest": "%s", "packages": [%s]}\n' \
	    "$(FLOOR)" "$$entries" \
	    > "$$dependent/package.conf" && \
	{ calls=; count=0; \
	for beam in $(patsubst %,erl/%/ebin/*.beam,$(ERL_DEPS)); do \
	    test -f "$$beam" || continue; \
	    count=$$((count + 1)); calls="$$calls let _ = load$$count();"; \
	    printf 'foreign fn load%s() : Foreign.Term = "\047%s\047:module_info/0"\n' \
	        $$count "$$(basename "$$beam" .beam | \
	            sed -e 's/[\\'\'']/\\&/g' -e 's/[\\"]/\\&/g')"; \
	done; \
	$(if $(strip $(ERL_DEPS)),printf 'export fn main() : Unit = {%s Unit }\n' "$$calls";) \
	} > "$$dependent/src/$(NAME)_dependent.ern" && \
	cd "$$dependent" && $(ERN_THERE) build src \
	    $(if $(strip $(ERL_DEPS)),&& $(ERN_THERE) run build/$(NAME)_dependent.erc)
	$(ERN) run tools/build/docs.erc
	@echo "make test passed"

# Each program of examples/ built with the program on its load path, then run
# with one argument, build/examples/NAME followed by EXAMPLE_SUFFIX, which it
# writes; a program that ends with a status other than 0 fails the target.
# Where examples/ holds no program, it says so and succeeds.
examples: all
ifeq ($(EXAMPLES),)
	@echo "no program under examples/: nothing to build"
else
	$(ERN) build --source-root examples --build-root examples/build --load-path build examples
	@mkdir -p build/examples
	@for program in examples/build/*.erc; do \
	    name=$$(basename $$program .erc); \
	    $(ERN) run --load-path build $(RUN_LIBS) $$program \
	        build/examples/$$name$(EXAMPLE_SUFFIX) || exit 1; \
	    echo "examples/$$name.ern wrote build/examples/$$name$(EXAMPLE_SUFFIX)"; \
	done
endif

# The targets RUN_NEEDS names are made by a make of their own once the program
# is built, under make -j too.
run: all
	@test -x bin/$(NAME) || { echo "$(NAME) is a library: nothing to run"; exit 1; }
	$(if $(strip $(RUN_NEEDS)),@$(MAKE) --no-print-directory $(RUN_NEEDS))
	$(strip bin/$(NAME) $(RUN_ARGS))

# The module pages, a CommonMark document for each module under build/doc/
# at its module's path and their listing, build/doc/_index.md, and then the
# manual pages, each in roff in one directory, build/man/man3/, as
# build/man/man3/Ernest.Name.3ern for the module Name, where man -M build/man
# finds them (report §11.4).
doc: all
	$(ERN) doc --doc-root build/doc src
	$(ERN) doc --man --doc-root build/man src

# The modules laid out in place, in a checkout once listed has passed, since
# ern format writes a module through a link.
format:
	@$(call listed,format)
	@$(found)
	$(strip $(ERN) format src $(wildcard tools test) $(if $(EXAMPLES),examples))

# What find selects under the directory $(1) copied into the directory $(2)
# at its path under $(1): a directory made, or merged with one that stands
# there, and a file copied by cp -fL, its link copied through, into its
# directory, made where it is not, replacing a file that stands there, one
# that cannot be written among them. The copy belongs to whoever runs make,
# as cp makes it. A path that does not copy fails find, and with it the step.
copy = -exec sh -c 'from=$$1 to=$$2; shift 2; for path; do \
	    rel=./$${path\#"$$from"/}; \
	    if test -d "$$path"; then mkdir -p "$$to/$$rel"; \
	    else mkdir -p "$$to/$${rel%/*}" && cp -fL "$$path" "$$to/$$rel"; fi || exit 1; \
	done' sh $(1) $(2) {} +

# The compiled modules of the package $(1), each .erc of its build/, where
# the pages and what the examples wrote stand too, copied into $(2)/build at
# their paths, links copied through. A name that begins with a dot is passed
# over at any depth, with all under it, as ern build passes it over. Every
# copy of the compiled modules is made so, the program's and each package's,
# into the archive and into the installation.
ercs = if test -d $(1)/build; then \
	    mkdir -p $(2)/build && \
	    find $(1)/build -name '.?*' -prune -o -name '*.erc' $(call copy,$(1),$(2)) || exit 1; \
	fi

# The packages under lib/ copied into $(1)/lib, each as report §11.9 has a
# package: its package.conf, VERSION, src/, ebin/ and priv/, each where it
# stands, and the compiled modules of its build/, links copied through and
# empty directories kept, with its LICENSE and THIRD_PARTY_LICENSES, whose
# terms go with its code. A name that begins with a dot is passed over at any
# depth, with all under it, as ern install passes it over. Nothing else of the
# package is copied: no archive and no lib/ of its own.
packages = for dir in lib/*/; do \
	    test -d "$$dir" || continue; \
	    dir=$${dir%/}; \
	    mkdir -p $(1)/$$dir || exit 1; \
	    for part in package.conf VERSION LICENSE THIRD_PARTY_LICENSES src ebin priv; do \
	        test ! -e $$dir/$$part || \
	            find -L $$dir/$$part -name '.?*' -prune -o $(call copy,$$dir,$(1)/$$dir) || \
	            exit 1; \
	    done; \
	    $(call ercs,$$dir,$(1)/$$dir); \
	done

# Whether ERL_PRIV is read: in a checkout, and wherever erl/ stands and
# ERL_DEPS names an application. An unpacked archive has neither, and its
# priv/ is carried as it stands.
narrowed = { test -e .git || { test -n "$(ERL_DEPS)" && test -d erl; }; }

# Another application's priv/ under erl/ refused, before anything is written,
# since the host finds a package's priv/ only for the application named NAME,
# and, where ERL_PRIV is read, a path it names that leaves priv/, absolute or
# through a .. component, and one with a component that begins with a dot,
# since a package carries no such name. A component that is . alone is no
# name: . names the whole, and ./ adds nothing to a path.
privs = for app in $(ERL_DEPS); do \
	    test ! -e erl/$$app/priv || test $$app = $(NAME) || \
	        { echo "erl/$$app has a priv/, which the host finds here only for the" \
	            "application $(NAME): make $$app a package"; exit 1; }; \
	done; \
	! $(narrowed) || for path in $(PRIV_PATHS); do \
	    case /$$path/ in \
	    //*|*/../*) \
	        echo "ERL_PRIV names $$path, which is not under erl/$(NAME)/priv/"; exit 1 ;; \
	    */.[!/]*) \
	        echo "ERL_PRIV names $$path, which holds a name that begins with a dot," \
	            "and a package carries no such name"; exit 1 ;; \
	    esac; \
	done

# What ERL_PRIV names refused, where it is read, once the build has made
# erl/NAME/priv/ and before anything is written: nothing, where erl/NAME has
# a priv/; anything, where it has none or ERL_DEPS names no application NAME,
# a checkout with ERL_DEPS empty among them; and a path the build did not
# make.
carried = ! $(narrowed) || \
	if test -n "$(filter $(NAME),$(ERL_DEPS))" && test -e erl/$(NAME)/priv; then \
	    test -n "$(ERL_PRIV)" || \
	        { echo "erl/$(NAME) has a priv/, and ERL_PRIV names nothing of it;" \
	            "name what the archive carries, or . for all of it"; exit 1; }; \
	    for path in $(PRIV_PATHS); do \
	        test -e "erl/$(NAME)/priv/$$path" || \
	            { echo "erl/$(NAME)/priv/$$path is not there, which ERL_PRIV names"; exit 1; }; \
	    done; \
	else \
	    test -z "$(ERL_PRIV)" || \
	        { echo "ERL_PRIV names $(strip $(ERL_PRIV)), and erl/$(NAME) has no priv/"; exit 1; }; \
	fi

# The program's Erlang copied into $(1) as a package holds it (report
# §11.9). Into one ebin/ go the .beam files and the .app file at the top of
# each ebin, links copied through, and nothing else of it, no name that
# begins with a dot among them. Where erl/ stands and ERL_DEPS names an
# application, the ebin is every application's, and into priv/ beside it
# goes each path ERL_PRIV names of erl/NAME/priv/, at its own path, where
# the host finds it by the directory's name; privs and carried have refused
# the rest. Each path is copied by copy to its own path under priv/, a
# directory merged with what stands there and a file replaced, so that a
# path beside . or under another one named is copied again over itself.
# Elsewhere, an unpacked archive or a checkout with ERL_DEPS empty, the ebin
# is its ebin/, and its priv/ is copied whole by copy. Under either priv/,
# links are copied through, and a name that begins with a dot is passed over
# at any depth, with all under it, as a package's is; . alone is no such
# name, so that the . ERL_PRIV names copies the whole.
erlang = { if test -n "$(ERL_DEPS)" && test -d erl; then \
	    ebins="$(patsubst %,erl/%/ebin,$(ERL_DEPS))"; \
	    for path in $(PRIV_PATHS); do \
	        find -L "erl/$(NAME)/priv/$$path" -name '.?*' -prune -o \
	            $(call copy,erl/$(NAME)/priv,$(1)/priv) || exit 1; \
	    done; \
	else \
	    ebins=; test ! -d ebin || ebins=ebin; \
	    test ! -d priv || \
	        find -L ./priv -name '.?*' -prune -o $(call copy,.,$(1)) || exit 1; \
	fi; \
	for dir in $$ebins; do \
	    mkdir -p $(1)/ebin && cp -L $$dir/*.beam $(1)/ebin/ || exit 1; \
	    for file in $$dir/*.app; do \
	        test ! -f "$$file" || cp -L "$$file" $(1)/ebin/ || exit 1; \
	    done; \
	done; }

# Whether the directories $(1) and $(2) hold the same, as make lib compares
# its layout with the top: the same names at the same paths, the same content
# in each file, and the same files executable by their owner, since priv/ may
# hold a program. Nothing else of a mode is compared, so that a tree that
# cannot be written, as one root wrote, is the same as one that can.
same = { diff -r $(1) $(2) >/dev/null 2>&1 && \
	test "$$(cd $(1) && find . -type f -perm -100 | sort)" = \
	    "$$(cd $(2) && find . -type f -perm -100 | sort)"; }

# The .beam files given after it stripped in place by beam_lib to the chunks
# the loader reads and the module's attributes, so that no compile
# information or debug information names the checkout. A file it cannot
# strip fails the step, in beam_lib's words and with no crash dump.
stripped = erl -noshell -eval \
	'case beam_lib:strip_files(init:get_plain_arguments(), ["Attr"]) of \
	    {ok, _} -> halt(); \
	    {error, beam_lib, Reason} -> \
	        io:format(standard_error, "~ts", [beam_lib:format_error(Reason)]), halt(1); \
	    Other -> io:format(standard_error, "~p~n", [Other]), halt(1) \
	end' -extra

# The files and directories given after it, with all under them, made readable
# by every user and writable by their owner alone, whatever mask the checkout
# was made under, a file one may execute executable by all.
readable = chmod -R u+rwX,go+rX,go-w

# The archive unpacks to NAME-VERSION/, a package as report §11.9 has one, so
# that ern unpack takes it: package.conf and VERSION, the launcher where
# there is one, the sources of SOURCES and the compiled modules, the program's
# Erlang at its top, the packages under lib/, the documents of DOCS, and
# the Makefile, so that make, make run and make install run in it; every
# member a directory or a regular file. One shape for an application and a
# library, so that any archive can be a dependency. Every member is root's, by
# number, and as readable leaves it, so that a tree root unpacks with tar is no
# other user's to change, and names nobody. Its checksum stands beside it, for
# `sha256sum -c`. Its tree is staged in stage/NAME-VERSION/,
# outside every build root, so that a release cut short leaves nothing make
# test runs: emptied first, and removed once the archive is written, with
# stage/ where nothing else stands in it.
#
# Its refusals come first, before make test runs, under make -j too: outside a
# checkout, where tools/ or .git does not stand, before anything else; a
# VERSION that ends in -dev, a version between releases, whose archive no
# package.conf can name (report §11.9); an ern that cannot be run, and a
# development build of ern, whose version text has -dev or +commit after the
# version (report §11.7); a PATH that finds no sha256sum, which writes the
# archive's checksum, and then, where ERL_PRIV names anything, one that finds
# no strip; a checkout where git does not list the files it tracks, and what
# else listed refuses; a tracked file changed and not committed, or a file the
# archive would carry that git does not track, ignored or not: one under src/,
# whose module ern build would compile, a document of DOCS, package.conf,
# VERSION, the Makefile, the launcher, and the ebin/ and priv/ at the top
# where ERL_DEPS is empty; another application's priv/ under erl/; and a path
# ERL_PRIV names that leaves priv/, absolute or through a .. component, or
# that holds a name that begins with a dot. Once make test has built erl/, and
# before the stage is written, it refuses an empty ERL_PRIV where erl/NAME has
# a priv/, one that names a path where it has none or where ERL_DEPS names no
# application NAME, ERL_DEPS empty among them, and a path it names that the
# build did not make.
#
# Where ERL_DEPS names an application, stripped strips each .beam of the
# stage's ebin/ to what the loader reads and the module's attributes, by
# beam_lib:strip_files. Where ERL_PRIV names anything, strip -S strips the
# debug information from each .so of the stage's priv/. The checkout's build
# stays as it was. Before the archive is written, it refuses a file of the
# stage's ebin/ or priv/ that names the checkout's path, each file by its path
# in the stage, and leaves the stage as it is. It reads each file through
# gzip, since beam_lib compresses the .beam it strips.
#
# Once the archive and its checksum are written, ern unpack takes the archive
# in a directory of mktemp's, removed however the step ends, whose
# package.conf names it with the digest, so that an archive that breaks a rule
# of Ernest's (report §11.9) is found here and not by its first user. Where
# ern unpack refuses it, the archive and its checksum are removed, so that
# neither is published, and the stage is left as it is.
#
# A library's archive carries its pages too, which ern doc writes from the
# committed sources into the stage, so that no page an earlier ern left under
# build/ is carried: the module pages under docs/modules/ at their paths, with
# the listing, _index.md, as its README, and the manual pages under
# docs/man/man3/, one directory, where man -M docs/man finds them. An
# application's archive carries neither.
release:
	@$(call checkout,release)
	@case "$(VERSION)" in *-dev) \
	    echo "a release is not made of a version between releases," \
	        "and VERSION holds $(VERSION)"; \
	    exit 1 ;; \
	esac
	@$(found)
	@version=$$($(ERN) --version) || exit 1; \
	case $$version in *-dev|*+*) \
	    echo "a release is not made with a development build of ern," \
	        "and this is ern $${version#ern }"; \
	    exit 1 ;; \
	esac
	@command -v sha256sum >/dev/null || \
	    { echo "make release writes the archive's checksum with sha256sum, which is not on PATH"; exit 1; }
	@test -z "$(strip $(ERL_PRIV))" || command -v strip >/dev/null || \
	    { echo "make release strips the debug information from each .so of priv/ with strip," \
	        "which is not on PATH"; exit 1; }
	@$(call listed,release)
	@changed=$$($(GIT) status --porcelain --untracked-files=no) && \
	untracked=$$($(GIT) ls-files --others -- src $(DOCS) Makefile VERSION package.conf \
	    bin/$(NAME) $(if $(ERL_DEPS),,ebin priv)) || exit 1; \
	if test -n "$$changed$$untracked"; then \
	    echo "a release is made from committed files alone, and these are not:"; \
	    test -z "$$changed" || printf '%s\n' "$$changed" | cut -c4-; \
	    test -z "$$untracked" || printf '%s\n' "$$untracked"; \
	    exit 1; \
	fi
	@$(privs)
	@$(MAKE) --no-print-directory test
	@$(carried)
	rm -rf stage/$(NAME)-$(VERSION) && mkdir -p stage/$(NAME)-$(VERSION)
	@$(call ercs,.,stage/$(NAME)-$(VERSION))
	@$(call packages,stage/$(NAME)-$(VERSION))
	@$(call erlang,stage/$(NAME)-$(VERSION))
	$(if $(strip $(ERL_DEPS)),find stage/$(NAME)-$(VERSION)/ebin -type f -name '*.beam' -exec $(stripped) {} +)
	$(if $(strip $(ERL_PRIV)),find stage/$(NAME)-$(VERSION)/priv -type f -name '*.so' -exec strip -S {} +)
	if test -x bin/$(NAME); then mkdir -p stage/$(NAME)-$(VERSION)/bin && \
	    cp bin/$(NAME) stage/$(NAME)-$(VERSION)/bin/; fi
	@find $(SOURCES) $(DOCS) Makefile VERSION package.conf $(call copy,.,stage/$(NAME)-$(VERSION))
	@if test ! -x bin/$(NAME); then \
	    pages=stage/$(NAME)-$(VERSION)/docs; \
	    mkdir -p $$pages/modules $$pages/man/man3 && \
	    $(ERN) doc --doc-root $$pages/modules src && \
	    $(ERN) doc --man --doc-root $$pages/man src && \
	    mv $$pages/modules/_index.md $$pages/modules/README.md || exit 1; \
	fi
	@named=$$(cd stage/$(NAME)-$(VERSION) && for dir in ebin priv; do \
	    test ! -d $$dir || find $$dir -type f -exec sh -c 'for file; do \
	        gzip -dcf < "$$file" | grep -qF -e "$$0"; \
	        case $$? in 0) echo "$$file" ;; 1) ;; *) exit 1 ;; esac; \
	    done' '$(CURDIR)' {} + || exit 1; \
	done) || exit 1; \
	if test -n "$$named"; then \
	    echo "the archive would carry this checkout's path, $(CURDIR), in these files:"; \
	    printf '%s\n' "$$named" | sort; \
	    echo "what erl/ built before make lib mapped its paths keeps them:" \
	        "make release in a fresh clone at another, longer path"; \
	    exit 1; \
	fi
	@$(readable) stage/$(NAME)-$(VERSION)
	tar --owner=0 --group=0 --numeric-owner -czf build/$(NAME)-$(VERSION).tar.gz \
	    -C stage $(NAME)-$(VERSION)
	cd build && sha256sum $(NAME)-$(VERSION).tar.gz > $(NAME)-$(VERSION).tar.gz.sha256
	@echo "$(ERN) unpack of build/$(NAME)-$(VERSION).tar.gz, in a directory of its own"
	@dependent=$$(mktemp -d) || exit 1; \
	trap 'rm -rf "$$dependent"' EXIT; trap 'exit 1' HUP INT TERM; \
	mkdir "$$dependent/lib" && cp build/$(NAME)-$(VERSION).tar.gz "$$dependent/lib/" && \
	printf '{"ernest": "%s", "packages": [{"name": "%s", "version": "%s", "sha256": "%s"}]}\n' \
	    "$(FLOOR)" "$(NAME)" "$(VERSION)" \
	    "$$(cut -d ' ' -f 1 build/$(NAME)-$(VERSION).tar.gz.sha256)" \
	    > "$$dependent/package.conf" || exit 1; \
	(cd "$$dependent" && $(ERN_THERE) unpack) || \
	    { rm -f build/$(NAME)-$(VERSION).tar.gz build/$(NAME)-$(VERSION).tar.gz.sha256; \
	    echo "the archive is removed, since a program could not take it;" \
	        "its tree stands in stage/$(NAME)-$(VERSION)/"; exit 1; }
	rm -rf stage/$(NAME)-$(VERSION)
	@rmdir stage 2>/dev/null || true

# Whether $(TREE) is an installation of the program: a directory that is
# empty, or one that holds package.conf, or build/NAME.erc, which an install
# of a release before package.conf came holds.
installation = { test -d $(TREE) && test -z "$$(ls -A $(TREE))" || \
	test -f $(TREE)/package.conf || test -f $(TREE)/build/$(NAME).erc; }

# Into a $(TREE) that holds build/NAME.erc and no package.conf, package.conf
# copied, before anything there is removed, so that emptied keeps it to the
# last there too. A link is passed over, as emptied passes it over.
adopted = test -L $(TREE) || test -f $(TREE)/package.conf || \
	test ! -f $(TREE)/build/$(NAME).erc || \
	{ echo "cp package.conf $(TREE)/package.conf"; cp package.conf $(TREE)/package.conf; }

# What $(TREE) holds but its package.conf removed, which adopted has copied
# into one that held none, so that the rm -rf after it removes package.conf
# last and $(TREE) is an installation at every step.
emptied = test ! -d $(TREE) || test -L $(TREE) || \
	find $(TREE) -mindepth 1 -maxdepth 1 ! -name package.conf -exec rm -rf {} +

# A PREFIX or a DESTDIR given to a library refused, before anything is built
# or written: a package goes into the tree of the ern that installs it (report
# §11.9).
placed = test -z "$(PLACE_GIVEN)" || \
	{ echo "$(NAME) is a library, which ern install enters into the installation" \
	    "of the ern that runs: it takes no PREFIX and no DESTDIR"; exit 1; }

# Where .git stands, git asked for the files it tracks, which DOCS and
# SOURCES read, and make $(1) refused where git does not answer or tracks
# none, before anything is tested, staged, laid out or written, the shell's or
# git's words standing above its line. Refused too are what could lead make
# $(1) out of the checkout, a symbolic link git tracks and a submodule outside
# erl/, whose own links git does not list here, and a file make release or
# make install takes whose name holds a character that the shell may read as
# its own, since make writes each name into the recipe as it stands. sed ends
# each pipe, so that a PATH without it is refused and not read as no finding.
listed = test ! -e .git || { \
	tracked=$$($(GIT) ls-files -s) || \
	    { echo "make $(1) in a checkout asks git which files it tracks, and git did not answer"; \
	    exit 1; }; \
	test -n "$$tracked" || \
	    { echo "git tracks no file here; git add the repository's files first"; exit 1; }; \
	links=$$(printf '%s\n' "$$tracked" | \
	    sed -n 's|^120000 [0-9a-f]* [0-3][[:space:]]||p') || exit 1; \
	test -z "$$links" || \
	    { echo "git tracks these symbolic links, which could lead make $(1) out of the checkout;" \
	        "track the files themselves:"; \
	    printf '%s\n' "$$links"; exit 1; }; \
	modules=$$(printf '%s\n' "$$tracked" | \
	    sed -n -e '\|^160000 [0-9a-f]* [0-3][[:space:]]erl/|d' \
	        -e 's|^160000 [0-9a-f]* [0-3][[:space:]]||p') || exit 1; \
	test -z "$$modules" || \
	    { echo "git tracks these submodules outside erl/, whose links could lead make $(1) out of" \
	        "the checkout; a submodule stands under erl/:"; \
	    printf '%s\n' "$$modules"; exit 1; }; \
	names=$$($(GIT) ls-files src examples deploy assets | \
	    LC_ALL=C sed -n '\|[^A-Za-z0-9._/+@=,-]|p') || exit 1; \
	test -z "$$names" || \
	    { echo "a file under src/, examples/, deploy/ or assets/ is named with ASCII letters, digits" \
	        "and . _ - + @ = , alone; rename these:"; \
	    printf '%s\n' "$$names"; exit 1; }; }

# What make builds, installed: an installation already there replaced
# whole, so that no module of an older one is left. Before anything under
# PREFIX is removed or written, it refuses what listed refuses, a program
# whose own src/NAME.ern the build has not compiled, another application's
# priv/ and ERL_PRIV as make release does, a lib/NAME there that is not an
# installation, empty or holding package.conf or build/NAME.erc, and, where
# there is no lib/NAME, a launcher or a share/doc/NAME of another program's.
# Into one that holds build/NAME.erc and no package.conf, it copies
# package.conf before anything there is removed. It removes the launcher
# first, then what lib/NAME holds but package.conf, then share/doc/NAME, and
# package.conf last, and copies package.conf first, so that lib/NAME is an
# installation at every step and an install cut short leaves one the next
# install replaces. What it wrote it makes readable,
# whatever mask it runs under. The installation is a package, as the archive
# is, which the launcher names its root package. It depends on
# all: under the ern that built the modules, ern build compiles nothing again,
# so that an archive installs as it was compiled, and under another ern it
# builds them again from the sources the archive carries.
#
# A library's install builds it too, then enters it into the installation of
# the ern that runs, by ern install (report §11.9). It refuses a PREFIX or a
# DESTDIR given first, then what listed refuses, and then another
# application's priv/ and ERL_PRIV as make release does. From a checkout and
# from an unpacked archive it gives ern install a tree staged in
# stage/NAME-VERSION/ as make release stages one: package.conf, VERSION, the
# sources of SOURCES, or an archive's whole src/, and the program's Erlang,
# with LICENSE and THIRD_PARTY_LICENSES where each exists, which ern install
# copies with the package (report §11.9). The tree is made readable, since ern
# install refuses a file under src/, ebin/ or priv/ that not every user may
# read, and leaves out a license for that. It is emptied first and removed
# however the step ends, with stage/ where nothing else stands in it.
install: $(if $(PLACE_GIVEN),,all)
ifeq ($(LIBRARY),yes)
	@$(placed)
	@$(call listed,install)
	@$(privs)
	@$(carried)
	@trap 'rm -rf stage/$(NAME)-$(VERSION); rmdir stage 2>/dev/null' EXIT; \
	trap 'exit 1' HUP INT TERM; \
	rm -rf stage/$(NAME)-$(VERSION) && mkdir -p stage/$(NAME)-$(VERSION) && \
	find $(if $(wildcard .git),$(SOURCES),src) VERSION package.conf $(wildcard LICENSE THIRD_PARTY_LICENSES) \
	    $(call copy,.,stage/$(NAME)-$(VERSION)) && \
	$(call erlang,stage/$(NAME)-$(VERSION)) && \
	$(readable) stage/$(NAME)-$(VERSION) && \
	echo "$(ERN) install stage/$(NAME)-$(VERSION)" && \
	$(ERN) install stage/$(NAME)-$(VERSION)
else
	@$(call listed,install)
	@test -f build/$(NAME).erc || \
	    { echo "build/$(NAME).erc is not there: make builds it from src/$(NAME).ern"; exit 1; }
	@$(privs)
	@$(carried)
	@if test -e $(TREE) || test -L $(TREE); then \
	    $(installation) || \
	        { echo "$(TREE) is there already and holds no installation of $(NAME)"; exit 1; }; \
	else \
	    for path in $(DEST)/bin/$(NAME) $(DOC_DIR); do \
	        test ! -e $$path || \
	            { echo "$$path is there already and is not this program's"; exit 1; }; \
	    done; \
	fi
	@$(adopted)
	rm -f $(DEST)/bin/$(NAME)
	@$(emptied)
	rm -rf $(DOC_DIR) $(TREE)
	umask 022 && mkdir -p $(DEST)/bin $(TREE) $(DOC_DIR)
	cp package.conf $(TREE)/package.conf
	cp VERSION $(TREE)/VERSION
	cp bin/$(NAME) $(DEST)/bin/$(NAME)
	@$(call ercs,.,$(TREE))
	@$(call packages,$(TREE))
	@$(call erlang,$(TREE))
	@$(if $(DOCS),find -L $(DOCS) $(call copy,.,$(DOC_DIR)))
	@$(readable) $(DEST)/bin/$(NAME) $(TREE) $(DOC_DIR)
endif

# What make install put under PREFIX removed: the launcher, lib/NAME and
# share/doc/NAME, once lib/NAME is found an installation, empty or holding
# package.conf or build/NAME.erc, and nothing of a lib/NAME that is not one.
# Into one that holds build/NAME.erc and no package.conf, package.conf is
# copied first, as make install copies it. They go in make install's order,
# package.conf last. Then share/doc, share, lib and bin under PREFIX go,
# deepest first, each where it is empty, whoever made it; PREFIX itself
# stays.
#
# A library's uninstall refuses a PREFIX or a DESTDIR given, and an ern that
# cannot be run, and then takes the package out of the installation of the ern
# that runs, by ern uninstall NAME.
uninstall:
ifeq ($(LIBRARY),yes)
	@$(placed)
	@$(found)
	$(ERN) uninstall $(NAME)
else
	@test -e $(TREE) || test -L $(TREE) || \
	    { echo "no installation of $(NAME) under $(DEST)"; exit 1; }
	@$(installation) || \
	    { echo "$(TREE) holds no installation of $(NAME)"; exit 1; }
	@$(adopted)
	rm -f $(DEST)/bin/$(NAME)
	@$(emptied)
	rm -rf $(DOC_DIR) $(TREE)
	@for dir in $(DEST)/share/doc $(DEST)/share $(DEST)/lib $(DEST)/bin; do \
	    rmdir $$dir 2>/dev/null || true; \
	done
endif

# What the build, make doc, make examples and make release wrote goes, stage/
# among it, and so does each package ern unpack wrote under lib/, a directory
# beside its archive, as lib/leaf beside lib/leaf-1.2.0.tar.gz, and the lock
# lib/.unpack. Where ERL_DEPS names an application and erl/ stands, the ebin/
# and priv/ that make lib laid out at the top go too; an unpacked archive's
# are its own, and stay. The archives stay, and so do a link under lib/ and a
# directory there with no archive beside it, as an unpacked archive's
# packages are. What each Erlang application under erl/ built stays too, for
# its own make clean to remove.
clean:
	rm -rf build stage tools/build test/build $(EXAMPLES_MADE)
	@if test -n "$(ERL_DEPS)" && test -d erl; then \
	    echo "rm -rf ebin priv"; rm -rf ebin priv; \
	fi
	@for dir in lib/*/; do \
	    dir=$${dir%/}; \
	    test -d "$$dir" && test ! -L "$$dir" || continue; \
	    for archive in "$$dir"-*.tar.gz; do \
	        test -f "$$archive" || continue; \
	        echo "rm -rf $$dir"; rm -rf "$$dir"; break; \
	    done; \
	done
	rm -f lib/.unpack
