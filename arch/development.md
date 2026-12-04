# Develop and package Tamlinux

## Build entry points

Tamlinux is assembled from separate component repositories. There is no
single top-level `make` in this repository.

- `tam-stem/` builds the workstation commands, desktop stem, themes,
  assets, menus, and user units.
- `tam-twig/` builds the dock (`tam-dock`) against `libtam` and `tam-atom`.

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
`tam-sleep-watch`, `tam-vt-screenshot`.

## Build tam-twig

```sh
cd tam-twig
make                       # build tam-dock
make test
make install PREFIX=$HOME/.local
```

Requires `libtam` and `tam-atom` (set `LIBTAM_PREFIX`/`ATOM_PREFIX` or
use sibling checkouts).

## Try one component

Use `tam-dev` from a checkout before it is delivered.

```sh
tam-dev try command:tam-hardware
tam-dev try app:keybindings
tam-dev try plugin:fred.keyboard
tam-dev try shell
tam-dev try shell --live
tam-dev status
tam-dev stop shell
```

## Run the test suite

```sh
desktop/check-all
```

Runs every test in `desktop/tests`, `make check` in every command, and
the headless `check-panels` and `check-theme`. A candidate must pass this
at its frozen revision before Test.
