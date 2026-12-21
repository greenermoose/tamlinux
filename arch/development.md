# Develop and package Tamlinux

## Build entry points

Tamlinux is assembled from separate component repositories. There is no
single top-level `make` in this repository.

- `tam-stem/` builds the workstation commands, themes, assets, user
  defaults and the console entry.
- `tam-twig/` builds the graphical session (D303): `tam-dock` against
  `libtam` and `tam-atom`, the session launcher, menus, capture portal,
  session user units and session commands.

Build `libtam` and `tam-atom` first when developing locally.

## Build tam-stem

```sh
cd tam-stem
make                       # build the native C commands
make test                  # command, tool, install, and desktop tests
make install PREFIX=$HOME/.local
make clean
```

Native commands: `tam-boot`, `tam-file-select`, `tam-journal`,
`tam-launch-journal`, `tam-meter`, `tam-monitor`, `tam-open`,
`tam-vt-screenshot`.

## Build tam-twig

```sh
cd tam-twig
make                       # build tam-dock and the clipboard tools
make test
make install PREFIX=$HOME/.local
```

Requires `libtam` and `tam-atom` (set `LIBTAM_PREFIX`/`ATOM_PREFIX` or
use sibling checkouts).
`make install` also builds and installs the session helpers: the
capture portal, the native input method and `tam-sleep-watch`.

## Try one component

Install a development build to `~/.local` (`make install
PREFIX=$HOME/.local`). `~/.local/bin` comes before `/usr/bin` in `PATH`, so
the development build runs in place of the installed one until you remove
it. Never install development builds to `/usr` or `/usr/local`.

## Run the test suite

```sh
cd tam-stem
tests/check-all            # committed tests in a clean checkout
tests/check-all --proofs   # also start real programs under headless compositors
```

`check-all` tests the committed revision, not the working copy, so commit
before running it. A candidate must pass at its frozen revision before Test.
Proofs bind Wayland sockets and must run outside an agent sandbox.
