# Known issues

What is known to be wrong or missing and not planned, written down so that nothing known goes unsaid: each line a corner a program must be built on purpose to meet, or a fact of the repository's own tests and tools. What a first user meets is not here, since it is fixed when found, or planned.

The lines stand under headings by what meets them, and a new line goes in its family; lines that say one thing are one. A line leaves by its kind. Where the design is silent or promises more than the code does, a sentence of the design states what the code does, the lines of that kind taken in one item. A misleading help or error text is mended, those lines in one item. A defect of the code is taken by the next item that changes that code, whose brief carries its family's lines, as [`agents.md`](agents.md)'s *The brief* says. A defect of Ernest's or of OTP's goes when it is mended there, and a line decided not built stays as the decision. A release reads the lines against the code, as [`release.md`](release.md)'s *The readers* says.

## The repository's own tests and tools

- **No test holds that `PasswordHash.matches` and `Scrypt.matches` answer `false`, and that `PasswordHash.hash`, `PasswordHash.deriveKey`, `RandomBytes.draw`, `RandomBytes.bytesFromSeed`, the extendable output modules' `hash` and `hashParts`, `Scrypt.hash`, `deriveKey` and `deriveKeyWithParameters`, the stream ciphers' `keystream` and `Padding.pad` fault, where the host refuses the memory.** Only a request past the host's memory makes the host refuse, and a host that always overcommits would grant it and fill the memory. So design §8's and §9's faults were checked once by hand, §8's and the two `matches` under 4 TiB and 128 GiB on a host with Linux's default overcommit, and §9's, §20's, §21's, §25's and §29's under `ulimit -v`, which must leave the host's BEAM room to start its dirty schedulers, about 8 GB on a host of 24 cores.
- **A broken check in `RandomBytes.bytesFromSeed` would abort the test run on a host that grants 256 GiB.** The test of a count past 2^38 asks the shim, which answers `None` before the binding, and a shim that let the count through would have libsodium abort the node where the host grants the memory, and fault where it refuses.
- **No test holds that `SecretStream.seal`, an AEAD module's `seal` and `sealDetached`, and `ChaCha20Ietf.xor` check a message's length before the binding, nor that `ChaCha20Ietf.xorFromBlock` answers `None` for one past its counter's room.** Each check faults, or for `xorFromBlock` answers `None`, past its module's limit, where libsodium would abort the node or refuse, or the binding raise, and a test holds the check itself through a private function of a length; a test of the wiring would build a message of 64 GB or more.
- **AES256-GCM with precomputation is not bound.** libsodium's `crypto_aead_aes256gcm_beforenm` expands a key once for many messages; `Aes256Gcm` expands it at each call, which changes the speed and nothing a program sees.
- **An IPv6 address that `IpCrypt.PrefixPreserving` encrypts to an IPv4-mapped address decrypts to another address.** libsodium's prefix-preserving decryption reads an IPv4-mapped address as IPv4, and the chance that an IPv6 address encrypts to one is 2^-96.

## What `make release` carries

- **A port program or any other executable under `priv/` is carried with its debug information.** `release` strips each `.so` alone, so a NIF loses its debug information and such a file keeps it. A path of the checkout that such a file names is refused as a NIF's is.
- **A `CC` given on make's command line reaches each Erlang application's make without the map.** Make passes it down over the environment's, so what the application builds may name the checkout's paths, and `release` refuses a path that is left once it has stripped the file.
- **A checkout at a short path, such as `/src` or `/code` in a container, may be refused for a path it does not carry.** `release` refuses a file of the stage's `ebin/` or `priv/` that holds the path's bytes anywhere, and a short path can stand in a file's code or data: `/src` stands in a NIF that names its source `libsodium/src/libsodium/sodium/codecs.c`. A clone at a longer path does not meet it.

## A checkout's path

- **A checkout does not build where its path holds a space, a `'`, a `"`, a backtick or a `$`.** The binding's own `make` takes the path apart at a space or reads a character of it as the shell's, and the Makefile's recipes write the path between quotes. `make` stops at the binding with an error of the shell's or of make's.
- **`make install` in an unpacked archive fails where the archive's path holds a `'`, a `"` or a backtick.** The recipes write the path between quotes, so the shell stops with a syntax error. `ern install` of the archive's file takes such a path.

## A run by hand

- **`make format` under an `ern` before 0.16.0 does not stop, and may lay the modules out in that `ern`'s own layout.** Where the two layouts differ, `make test` under the release `package.conf` names refuses the modules, with the command that lays them out again.
