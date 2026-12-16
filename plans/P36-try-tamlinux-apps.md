# P36 — Try Tamlinux on Windows and macOS

- **Status:** In progress; planned 2026-12-16, no code yet.
- **Kind:** Supporting plan for PH04 ([P34](P34-bear-swamp.md)).
- **Version:** 0.8.6 (M7).
- **Owner repository:** [tam-zest](https://github.com/greenermoose/tam-zest)
  holds the design, work slices and code. Start at its
  [WHATNOW](https://github.com/greenermoose/tam-zest/blob/dev/work/WHATNOW).

## Goal

Make it as easy as possible to see what Tamlinux looks like on the computer
you already have: "Get a zest for Tamlinux." With nothing but a C build chain
on Windows or macOS, clone `tam-zest`, run `make` and `make install`, open the
app and see the Tamlinux desktop in a window.

## Decided by Fred, 2026-12-16

- Ease of trying Tamlinux comes first. The
  [key criteria](https://github.com/greenermoose/tam-zest/blob/dev/arch/key-criteria.md)
  say what that means.
- Tamlinux is a source-code-only-installs project. We distribute no binaries,
  disk images or app store versions.
- GitLab will distribute the source, after the move in 0.10. It should be well
  written so that it compiles and runs on many computers and rootstocks.
- The user needs only a build chain that can compile and run C programs.
- Windows comes first. 0.8.6 does not wait for the Mac app.
- The size and speed numbers stay open until we see what is possible. Shrink
  the demo by examining dependencies and dropping bloated ones.

## Work slices

They moved to `tam-zest`. Slice 1 is in its
[P01](https://github.com/greenermoose/tam-zest/blob/dev/plans/P01-guest-image.md):
see the desktop in a virtual machine on Linux.

## Acceptance

For 0.8.6, the
[Windows acceptance](https://github.com/greenermoose/tam-zest/blob/dev/plans/P02-windows-app.md#acceptance)
in `tam-zest` passes and Fred accepts any miss. The Mac app follows; Fred has
not yet assigned it a Tamlinux version.

## Dependencies

None for an ordinary Tamlinux install.

## Risks

They are listed with each phase in `tam-zest`.

## Open points

Which Tamlinux version carries the Mac app.
