# P36 — Try Tamlinux on Windows and macOS

- **Status:** In progress; Windows feasibility accepted 2026-12-17, first Mac window passed on M1 (tam-zest 0.3.0).
- **Kind:** Supporting plan for PH04 ([P34](P34-bear-swamp.md)).
- **Version:** 0.8.6 (M7).
- **Owner repository:** [tam-zest](https://github.com/greenermoose/tam-zest)
  holds the design, work slices and code. Start at its
  [WHATNOW](https://github.com/greenermoose/tam-zest/blob/dev/work/WHATNOW).

## Goal

Make it as easy as possible to see what Tamlinux looks like on the computer
you already have: "Get a zest for Tamlinux." After WSL setup on Windows, or with the native Mac toolchain on macOS, clone `tam-zest`, run `make` and `make install`, open the
app and see the Tamlinux desktop in a window.

## Decided by Fred, 2026-12-16

- Ease of trying Tamlinux comes first. The
  [key criteria](https://github.com/greenermoose/tam-zest/blob/dev/arch/key-criteria.md)
  say what that means.
- Tamlinux is a source-code-only-installs project. We distribute no binaries,
  disk images or app store versions.
- GitLab will distribute the source, after the move in 0.10. It should be well
  written so that it compiles and runs on many computers and rootstocks.
- Windows users install WSL and build in its Linux distribution. macOS users build a native app with the Apple toolchain.
- Windows comes first. 0.8.6 does not wait for the Mac app.
- The size and speed numbers stay open until we see what is possible. Shrink
  the demo by examining dependencies and dropping bloated ones.

## Work slices

The Linux guest proof is recorded in [P01](https://github.com/greenermoose/tam-zest/blob/dev/plans/P01-guest-image.md).
Fred accepted the Windows WSL desktop, terminal and Chromium as feasibility
evidence on 2026-12-17. Remaining [P02](https://github.com/greenermoose/tam-zest/blob/dev/plans/P02-windows-app.md) checks are deferred.

[P03](https://github.com/greenermoose/tam-zest/blob/dev/plans/P03-mac-app.md)
slice 7 supplies the first native Mac window. The M1 Mac build, local signing, installation tests and Fedora boot passed.
Fred verified input, Retina, move/resize, and close/relaunch. Slice 7 is
complete (tam-zest 0.3.0); slice 8 builds the actual Tamlinux desktop. Full ARM64
support is tracked separately in [P04](https://github.com/greenermoose/tam-zest/blob/dev/plans/P04-arm64.md).

## Acceptance

For 0.8.6, the
[Windows acceptance](https://github.com/greenermoose/tam-zest/blob/dev/plans/P02-windows-app.md#acceptance)
in `tam-zest` remains the full trial goal. Fred accepted feasibility and deferred the remaining checks. The Mac app follows; Fred has
not yet assigned it a Tamlinux version.

## Dependencies

None for an ordinary Tamlinux install.

## Risks

They are listed with each phase in `tam-zest`.

## Open points

Which Tamlinux version carries the Mac app.
