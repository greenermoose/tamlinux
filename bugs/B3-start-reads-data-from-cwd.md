# B3: start reads VERSION and menu.json from the current directory

- **Status:** Confirmed
- **Severity:** low. The wrong version is shown, and a `menu.json` in the
  current directory replaces the Start menu. The menu change has a
  security side; see "What happens".
- **Affected versions:** start 0.2.x to 0.3.4 (every build since the
  data-file lookup landed; present at `669a081` and on `dev` at
  `be3790e`)
- **Fixed in:**
- **Reported:** 2026-11-30, Claude Opus 5.5
- **Found by:** checking the installed versions during the libtam 0.20.7
  consumer upgrade (libtam work/W36). Not caused by libtam.

## What happens

`start --version` gives the version of whatever `VERSION` file is in the
current directory:

    $ cd ~/Code/tamlinux/tam && start --version
    start 0.67.8                 # tam's VERSION file
    $ cd "$(mktemp -d)" && start --version
    start 0.3.4                  # the installed share/start/VERSION

The packaged `/usr/bin/tamlinux/start` does the same.

The same lookup loads the activity menu, so `start` run from a directory
that contains a `menu.json` shows that file's entries. Each entry's `argv`
runs when it is picked. A `menu.json` left in `$HOME`, in a downloaded
tree, or in the start source directory therefore replaces the Start menu
with commands nobody reviewed. It takes the file and a pick from the
person, so the risk is low, but a launcher should not take its commands
from the working directory.

## What should happen

`start` finds its data in this order:

1. `START_MENU` / `START_VERSION`, for tests and trials.
2. `<prefix>/share/start/` beside its own binary.
3. The source-tree locations, but only for a build run from its own
   `build/` directory.

The current directory is never used.

## Steps to reproduce

1. `d=$(mktemp -d); cd "$d"; echo 9.9.9 > VERSION; start --version`
   prints `start 9.9.9`.
2. Copy `src/commands/start/menu.json` into `$d`, change one entry's
   `label` and `argv`, and run `start` from `$d`. The changed entry
   appears, and picking it runs the changed `argv`.

## Cause

`src/commands/start/src/util.c`, `start_find_data_file`. It tries these
before `/proc/self/exe`:

- `tam_path_join(".", name)`, the "Development: file beside sources / cwd
  share layout" case;
- `tam_path_join("share/start", name)`.

Both are relative to the current directory. `start_version` (`util.c:82`)
and `load_menu` (`main.c:299`) both use this lookup.

## Proposed fix

- Remove the two cwd-relative candidates.
- Keep the exe-relative ones: `<exe>/../share/start/<name>`, then
  `<exe>/<name>` and `<exe>/../<name>`. These already cover a
  development build run as `build/start`, since `<exe>/..` is the command
  directory that holds `menu.json` and `VERSION`.
- Tests already set `START_MENU` and `START_VERSION`. The Makefile `check`
  target runs `./build/start` from the command directory, so it still
  passes.
- Add a check that runs `build/start --version` from an empty temporary
  directory and expects the VERSION file's value.
- Bump start's patch version.

Alternative: keep a cwd lookup only behind an explicit `START_DEV=1`.
This is more code for no current user, so it is not recommended.

## Fix and verification
