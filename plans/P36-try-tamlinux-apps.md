# P36 — Try Tamlinux: apps for Windows and macOS

- **Status:** Not started (planned 2026-12-16). Start with the first open
  slice below.
- **Kind:** Supporting plan for PH04 ([P34](P34-bear-swamp.md)).
- **Version:** 0.8.6 (M7).

## Goal

Make it as easy as possible to see what Tamlinux looks like on the computer
you already have. Someone on Windows or macOS downloads an app, opens it and
gets the Tamlinux desktop in a window.

Fred, 2026-12-16: "I don't want it to be a major hassle just to see what
Tamlinux looks like on your computer."

**Ease is the whole point.** When ease conflicts with speed, features or
elegance, choose ease. The user never needs to know what a virtual machine,
container, WSL or Arch is.

## Key criteria

Fred set the goal. The numbers are proposed targets: measure against them
and report a miss. Only Fred relaxes one.

1. **One download, then open it.** No other program to find or install.
2. **No terminal and no typed commands,** from download to desktop.
3. **No technical questions:** no account, disk, memory, package or graphics
   choices. The app picks safe settings.
4. **At most five clicks** from opening the app to the desktop, not counting
   prompts from the operating system.
5. **macOS: no administrator password and no restart. Windows: at most one
   administrator prompt and one restart,** explained first. After a restart
   the app carries on where it stopped.
6. **Ten minutes or less** from opening the app to the desktop on a 50 Mbit/s
   connection, with visible progress. Later starts take 30 seconds or less.
7. **No more than 1.5 GB downloaded.** An interrupted download resumes.
8. **Works on an ordinary computer:** 8 GB of memory and integrated graphics.
9. **Worth looking at.** The first screen is the real desktop, with a short
   tour, readable text, and a working keyboard and pointer.
10. **Safe.** No change to partitions, boot settings or personal files. No
    folder sharing and no port open to the network by default.
11. **Easy to leave.** Closing the window stops it. One action removes the
    app, its image and its data, and says what it leaves behind.
12. **Failures explain themselves** in plain words, with the next thing to
    do. Never a raw error code alone.

Accept the work when a newcomer on each system, given only the download
link, reaches the desktop and removes the app without help.

## Approach

Each app runs Tamlinux in a small Linux virtual machine (VM). There are two
parts: a **guest image** (a ready-made disk holding Arch and Tamlinux) and a
**launcher** (the app itself).

Containers were considered first. The
[Podman instructions](https://github.com/greenermoose/tam-bud/blob/dev/docs/install-help.txt)
remain for people who want the command-line programs. They need a separate
runtime, a terminal and WSL 2, and they do not show the desktop, so they
fail criteria 1, 2 and 9.

**Windows (x86_64).** Bundle QEMU with the Windows Hypervisor Platform
accelerator ([QEMU documentation](https://www.qemu.org/docs/master/system/whpx.html)).
That Windows feature must be turned on, which takes the administrator prompt
and restart. Confirm it on Windows 11 Home. Bundle QEMU's licence and source
offer.

**macOS (Apple silicon and Intel).** Try Apple's
[Virtualization framework](https://developer.apple.com/documentation/virtualization)
before QEMU. It is part of macOS, runs Linux on both kinds of Mac, and Apple
publishes a
[sample app that shows a Linux desktop](https://developer.apple.com/documentation/virtualization/running-gui-linux-in-a-virtual-machine-on-a-mac)
from macOS 13. That would avoid shipping a patched QEMU. Unproved: how fast
tam-pane feels without 3D acceleration there.

**One Mac app or two?** Open. Try one universal app that picks the right
guest image. Make two only if one cannot meet the criteria. Intel Macs can
use the same x86_64 image as Windows. Apple silicon needs an ARM64 image,
which does not exist: Tamlinux supports only x86_64 today
(`rootstocks.json`), and Arch Linux has no official ARM64 release. Arch Linux
ARM is a separate project.

**Graphics.** Start with software drawing. It already works on one 2008 Mac.
Add acceleration only if the desktop misses the criteria without it.

**Other projects.** Try Omarchy for
[Mac](https://github.com/omacom/try-omarchy) and
[Windows](https://github.com/omacom/try-omarchy-windows) show that this
approach works. Their launchers are MIT licensed. Study them, and credit
anything reused. Use no Omarchy images, packages or servers.

## Work slices

Do the first slice not marked done. One slice is one session's work; split a
slice that proves larger and record the split here. Slices 1 to 3 need no
Mac or Windows computer. Update the marker, `work/WHATNOW` and a work record
when a slice ends.

### Slice 1 — See the desktop in a VM (open)

Prove that Tamlinux starts in a plain VM on the Linux development computer.
Software only; no root, package installs or Fred needed.

1. Check that the Podman instructions are finished: `work/WHATNOW` in
   `tam-bud` no longer lists their rehearsal under NEXT. If it does and no
   other session holds that work, finish it first. Fred wants it done before
   this trial.
2. In a scratch folder, download the official Arch `basic` image
   (`Arch-Linux-x86_64-basic.qcow2`) from
   `https://geo.mirror.pkgbuild.com/images/latest/`. Check its SHA256 and
   signature. Record the dated file name. Work on a copy-on-write overlay
   and enlarge it as needed.
3. Start it with `qemu-system-x86_64`, KVM, 4 GB of memory, 4 processors,
   user networking and `-device VGA`. On 2026-12-16 the development computer
   had QEMU 11.1.4 with no window display and no virtio graphics device, so
   use `-display none` or VNC on `127.0.0.1`, and take pictures with the QEMU
   monitor's `screendump`. Forward SSH on `127.0.0.1` only if needed.
4. Install the published 0.8.5 delivery by following the normal
   [install help](https://github.com/greenermoose/tam-bud/blob/dev/docs/install-help.txt).
   Use public sources only.
5. Log in on the VM's text console and start `tam-desktop`. If graphics
   fail, try the software-drawing settings under "GeForce 9400M" in that
   help. Never start or stop the desktop of the computer you are working on.
6. Send keys through the QEMU monitor: open tam-last, type a command, open a
   second window and switch tags. Keep one screenshot as evidence.
7. Measure startup time, memory, idle processor use, and disk size before and
   after clearing the package cache and build files.

**Done when** a screenshot shows the dock and a typed command in tam-last,
and a short result is written here: what worked, the measurements, and every
change the guest needed. If it fails, name the failing step and cause. Ask
Fred to look at the running VM if he is available; do not wait for him.

### Slice 2 — Guest image recipe, x86_64 (open)

Turn slice 1 into a script that builds the image from pinned public sources.
Put it in a new `try/` folder in `tam-bud` unless Fred has named another
repository. The image signs in by itself, starts the desktop, opens a short
tour and shuts down cleanly. Leave out compilers and caches. Create machine
identity, such as `/etc/machine-id` and SSH host keys, on first start, and
run no SSH server. Write a manifest with versions, size and checksum.
**Done when** two clean builds both reach the desktop unattended and the
compressed size is compared with criterion 7.

### Slice 3 — Launcher design and Windows build (open)

Write one page covering the screens, the wording of every prompt and error,
files, updates and removal, checked against each criterion. Choose the
language and say why. Prefer one that builds from Linux and needs no runtime
on the user's computer. Then build a Windows launcher that checks the
computer, turns on the Windows feature, resumes after the restart, downloads
and verifies the image, starts the VM, and removes everything.
**Done when** the program builds from Linux by script, and its checks,
resumed download, damaged-file and removal paths pass automated tests.

### Slice 4 — Windows trial (open; needs Fred)

Fred runs it on the Windows 11 Home laptop (Core i3-1215U, 8 GB of memory).
Windows must keep starting normally. Fred approves turning on the Windows
feature and the restart, with the undo written down first. Record clicks,
prompts, times, memory and responsiveness against the criteria. Fix and
repeat.

### Slice 5 — Mac app, first window (open; needs Fred's Mac)

Build the app with the Virtualization framework on the M1 MacBook Pro
(16 GB of memory, macOS 27). Any stock ARM64 Linux image will do to prove
the window, keyboard, pointer and scaling. Settle the one-app-or-two
question. Until an Intel Mac running macOS 13 or later is found, call Intel
untested. An agent can write the code and build script without the Mac, but
must not claim it works.

### Slice 6 — ARM64 Tamlinux and its image (open)

Can start any time after slice 2. Choose an ARM64 base and record why. Build
every component in `components.lock` there, starting with `libtam` and
`tam-pane`, and list each failure. Teach Grow to accept the new
architecture, add it to `rootstocks.json`, and build the ARM64 image from
the slice 2 recipe. Split this slice by component group. Emulation is fine
for compiling, but judge speed only on the Mac.

### Slice 7 — Mac trial (open; needs Fred)

Run the finished app on the M1 MacBook Pro and record it as in slice 4.

### Slice 8 — Newcomer trials and release readiness (open; needs Fred)

Signing, hosting and licence notices, then one newcomer per system. Fred
gives separate Package, Test, Run and Release words. Nothing is published
before his Release word.

## Acceptance

- Every key criterion is measured on Windows 11 and on an Apple silicon Mac.
  Any miss is listed and accepted by Fred.
- The newcomer test above passes on each system.
- Removal leaves only what the app said it would leave.
- Intel Mac support is either tested or stated as untested.

## Dependencies

QEMU for the Windows app; Apple's own framework for the Mac app, if it
passes. Nothing here becomes a dependency of an ordinary Tamlinux install.

## Risks

- **Warnings on unsigned apps.** Windows and macOS warn about apps they do
  not recognize, which breaks the ease goal. Signing needs developer
  accounts that cost money and that only Fred can open.
- **ARM64 is a port.** It may outlast the rest of 0.8.6. Do not let it hold
  up the Windows slices.
- **Software drawing may feel slow** on an 8 GB laptop. Slice 4 decides.
- **Published images age.** Each needs security updates and a way to replace
  it without losing the user's files.
- **Hosting.** GitHub limits the size of a release file. Check the current
  limit against the image size before choosing a host.
- **Licences.** An image redistributes Arch packages, so it must meet their
  source and notice terms.

## Open points for Fred

None blocks slices 1 to 3.

1. Must 0.8.6 wait for both systems, or may Windows come first?
2. Will he open Apple and Windows signing accounts? Needed by slice 8.
3. Should the apps have their own repository and a public name? `try/` in
   `tam-bud` is the working default, and "Try Tamlinux" the working name.
4. Are the Podman instructions still to be tried on the Mac and the Windows
   laptop, now that the apps are the main route?
5. Are the proposed numbers in the key criteria right?
