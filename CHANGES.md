# Changes

Each release's note, newest first, from the first release on. Between releases the next release's section stands first, headed `## x.y.z, unreleased`, and each change writes its lines there in its commit; the release step dates the heading before its tag and copies the section to the release on GitHub, so that the note is written once (`docs/release.md`). In the repository, `docs/release.md` says what a section holds.

## 0.1.0, unreleased

- `Libsodium.version` answers the version of the libsodium that the binding compiles in, 1.0.22, over the Erlang binding `libsodium` 3.0.1, whose build needs a C compiler, make, autoconf, automake and libtool: §1, §2, §3, and README, *Building*.
