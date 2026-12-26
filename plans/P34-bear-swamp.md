# P34 — Guided installation across computers

- **Phase:** PH04
- **Status:** Active. 0.8.7 is in Run and [0.8.11](../deliveries/tamlinux-0.8.11.json) is in Test on Arch. M11 is done: Gentoo is a supported rootstock (accepted 2026-12-24). M12 images for Gentoo, Arch, Alpine and Void are built, joined on one USB drive and tried on the older MacBook. Fred chose Alpine as the recommended rootstock on 2026-12-24, ahead of the final measurements. The faults found in 0.8.11 are being fixed for 0.8.12.
- **Versions:** 0.8.0 to 0.8.12 (final accepted candidate: 0.8.12; D317, D351).

## Goal approved 2026-12-14

Start with a bootable Linux rootstock. Obtain the small `tam-bud` checkout
and its build prerequisites. From that directory run `make`, then
`make install`. The bud should inspect the computer, explain what it found,
guide the user through installation and verify the result. Ask for explicit
confirmation before changing the system. This is the 0.8.x goal.

The first three installations were on computers that previously ran Windows.
Four older Intel Macs followed in 0.8.2 to 0.8.4. Stock media
and initial Linux setup belong to the distribution. Help must still cover
problems that prevent the bud from starting.

Bear Swamp starts on Arch Linux on x86_64, then proves Alpine with OpenRC at
0.8.8, Void with runit at 0.8.9 and Gentoo with OpenRC at 0.8.10. Keep
package installation and service management specific to the rootstock.

## Six rootstocks and the preferred one (D317, 2026-12-19)

Bear Swamp develops and tests Tamlinux on six rootstocks. Four are Linux
rootstocks that grow Tamlinux directly: Arch, Alpine, Void and Gentoo. The
other two are Windows and macOS, where `tam-zest` runs Tamlinux in a web
browser for people trying it. The browser demo replaced the WSL and virtual
machine routes on 2026-12-23 (D347).

At 0.8.11 Fred chooses one of the four Linux rootstocks as the preferred
rootstock. He chose Alpine on 2026-12-24 (D350), and the measurements below
are still to be made. Install all four on one drive in each of `slowhp` and
`macpeggy`, the two weakest machines, with the same Tamlinux delivery and a
Limine menu to choose. The drives are written from images built on
`bosgame`, and each holds one Btrfs file system for all four. On `macpeggy`
it is not encrypted (D340). On `slowhp` it is: one passphrase at each start
opens it, and its boot partition is not encrypted (D352). Compare times
between the two with that in mind. Then measure:

| Measure | Method | Report |
| --- | --- | --- |
| Cold start to login prompt | Five automatic restarts, timed by the computer from the start of the kernel to the text login prompt. Then one filmed cold start from the power button (machine fully off, on AC power), which also shows the firmware and Limine (D340). | Median and spread of the five, and the filmed time, in seconds |
| RAM while running Tamlinux | `free -m` "used" after logging in to the Tamlinux desktop and idling 5 minutes with no applications open, plus the peak while `tam-desktop-test` runs. | MiB at idle and at peak |
| Faults | Distinct problems found while building the images, during installation and in a fixed trial session (desktop test, terminal, Go menu, network, audio, suspend and shutdown), each with a bug or blocker entry. Accepted hardware limits are listed but not counted. | Count, with links |

Keep firmware settings the same, record a boot ID for each run, and put the
results in one comparison report. Save unpublished work before each erase,
which needs Fred's approval.

## Installing Gentoo

Gentoo starts from a USB drive written with Gentoo's official minimal
installation CD (`install-amd64-minimal`), unmodified, after checking its
signature and digest. From the live USB environment install base Gentoo
following the Handbook: the OpenRC stage3, Portage using the official
binary package host, the binary distribution kernel (`gentoo-kernel-bin`),
a bootloader, networking, a user with passwords, and SSH. The result is a
bare rootstock. Then obtain `tam-bud` and run `make` and `make install` as
on the other rootstocks. 0.8.10 proves the Internet route; carrying the
stage3 and binary packages on removable media comes later.

## Obtaining the installation materials

A person installing alone can fetch public repositories and native
packages over the Internet. At an install fest a nearby computer can
supply the same material over a direct link or on removable media.
The latter must work with every target network interface unavailable.
Include the bud itself, build tools, pinned public Git sources, package
metadata, dependencies, required firmware and offline instructions.
Check availability and integrity before installation. Explain missing
items and how to retry without silently going online. No private checkout,
personal credentials, AI assistant or running Tamlinux desktop is required.

Choose the source independently of the installation type. Exercise clean,
bare-rootstock and in-place installs across the hardware trials. SSH with
a local mirror is one useful direct-link option.

Use the public rootstock registry and dependency lists here, the selected
delivery and component pins. The [bud plan](https://github.com/greenermoose/tam-bud/blob/dev/docs/plans/bear-swamp.md)
owns the user workflow and [offline help](https://github.com/greenermoose/tam-bud/blob/dev/docs/install-help.txt).

Record each new installation blocker when encountered. Give the visible
symptoms, affected hardware and stage, checks possible with the supplied
materials, known facts and remaining uncertainty. Explain tested remedies,
untested options, when to stop and how to retry. Say when no workaround
is known. Keep equivalent help in the essential Guide and plain text
readable on a nearby computer before the target boots.

A reproducible hardware stop can close an individual assessment after
Fred reviews and accepts the evidence. Keep the machine unsupported until
it passes installation and operational checks. Missing materials, software
defects and untested routes remain open. Each route needs a successful
installation on working hardware.

## Versions and milestones

| Version | Milestone | Summary | Status |
| --- | --- | --- | --- |
| **0.8.0** | **M1 — Bear Swamp baseline & four-Mac inventory** | Land cultivar metadata (`tam-stem`, `rootstocks.json`, `dependencies.json`), flip `VERSION`/`CULTIVAR` to `0.8.0 Bear Swamp` after `0.7.27` Release, prove `0.8.0` builds and verifies on the idol host, and inventory all four 2012–2013 Intel Macs (CPU, GPU, RAM, storage, Wi-Fi/Ethernet, display, condition; no serial numbers). | Done (2026-12-13, Run) |
| **0.8.1** | M2 — Source access | Verify Internet downloads, local Ethernet SSH networking, and fully disconnected removable media (USB networking deferred to 0.8.4 / M5). | Proved on `dev` (2026-12-14) |
| **0.8.2** | M3 — Guided installation | Prove the confirmed Make workflow on the MacBookPro9,2 pilot and verify graphics, input, power, sound and suspend. | Proved on `dev` (2026-12-14) |
| **0.8.3** | M4 — Repeatable installation | Protect connectivity during stump cuts. Measure manual steps and time across clean, bare-rootstock and in-place installs. | Proved on `dev` (2026-12-14) |
| **0.8.4** | M5 — Pin refresh & hardware breadth | Refresh `components.lock` to the post-P35/D308 bug-fixed `dev` heads (`libtam 0.30.2`, `tam-stem 0.3.5`, `tam-twig 0.4.21`, `tam-pane 0.8.40`, `tam-bud 0.85.0` / `e7b845d`, `tam-hide 0.3.6`, `tam-last 0.3.13`), verify `tam-pane 0.8.40` on real displays (B51/B52), and exercise existing PCs, `MacBookAir6,1`, and `MacBookPro11,3` independently. | Done (2026-12-15, 6 hosts; was in Run until 0.8.5; USB-Ethernet adapter carried to 0.8.11) |
| **0.8.5** | M6 — Diagnostics and offline help | Match probes to hardware and cover every blocker in Volume 0 and plain text. `tam-pane` picks the GPU with the connected display when a computer has two. | Done (2026-12-16; was in Run 2026-12-18 to 12-19) |
| **0.8.6** | M7 — Try Tamlinux apps | Inside WSL on Windows, build the [tam-zest](https://github.com/greenermoose/tam-zest) app and see the desktop, as easily as possible. The Mac app follows. | Done (Windows feasibility accepted 2026-12-17; M1 trial accepted at 0.8.7; delivery `e976326` tested 2026-12-18, superseded) |
| **0.8.7** | M8 — Arch and Try Tamlinux integration | Complete the Arch and Try Tamlinux trials; final acceptance moved to 0.8.11 (D309, D317). | In Run since 2026-12-19. Closed 2026-12-23 (D344): unproved Arch source trials carried to 0.8.11, remaining Mac items past 0.8. |
| **0.8.8** | M9 — Alpine rootstock | Prove a clean Alpine Linux install with OpenRC, `apk` ecosystem packages and offline help. | Done. Accepted 2026-12-19 on a clean HP 15 laptop from the Internet source ([W106](../work/W106-alpine-accepted)); delivery tested 2026-12-19, superseded. |
| **0.8.9** | M10 — Void rootstock | Prove a clean Void Linux install with runit and `xbps`, and review the existing WSLg trial. | Done. Void accepted 2026-12-21 and Windows WSLg accepted 2026-12-20 (D320); [delivery 3689682](../deliveries/tamlinux-0.8.9.json) tested 2026-12-21 (desktop battery 7/7 on packaged `tam-pane 0.8.47`). |
| **0.8.10** | M11 — Gentoo rootstock | Prove a clean Gentoo Linux install with OpenRC and binary packages, from a USB drive written with the minimal installation CD. | [In Test on Arch](../deliveries/tamlinux-0.8.10.json). Done: accepted 2026-12-24. |
| **0.8.11** | M12 — Preferred rootstock and acceptance | Measure the four Linux rootstocks on both comparison machines, let Fred choose the preferred one, then complete fleet acceptance and Release. | [Active](#m12-implementation): Gentoo, Arch, Alpine and Void images built, joined and tried on the older MacBook. In Test on Arch since 2026-12-25. |
| **0.8.12** | M12 — Fixes and acceptance | Fix the faults found in 0.8.11, then make the final images, measure them, and Release (D351). The last Bear Swamp version: the source-path installs and the fleet check move to 0.9 (D353). | [In Run](../deliveries/tamlinux-0.8.12.json) on Arch since 2026-12-26; not released. |

## M10 implementation (Done)

Completed in 0.8.9: Void with runit and XBPS passed the booted VM rehearsal, removal back to plain Void, and encrypted hardware installation (accepted 2026-12-21). Windows WSLg passed at `tam-zest 0.3.5` with disclosed limits (Windows intercepts `Meta+number`; fresh setup unmeasured; accepted 2026-12-20, D320). Native `xbps-src` packaging remains part of the later [base pilot](P03-base-operating-system.md).

## M11 implementation (Done)

Completed 2026-12-24: the OpenRC and Portage rehearsal, the `MacBook5,1` USB Grow, sound, Wi-Fi and icons on the new USB drive, and a repeated VM removal proof passed. Fred accepted it, and `gentoo-openrc` is `supported` in `rootstocks.json`.

## M12 implementation

**Fred approved this plan on 2026-12-23**, and its order and cuts later that
day. Building once on a fast computer
should save hours of small writes on older machines. Keep the independent
Internet install working. Time the build, transfer, write, verification
and first login separately for a local USB write and an install from that
USB to an internal drive.
Time a long write to the comparison USB drive early, because the plan
depends on it. Reuse images and passed checks while their inputs match. Discovery and concurrent
installs can wait.

1. **Sources.** Give `tam-bud` separate package and Git locations, including
   bootstrap. Resolve the pinned product and every component from empty
   caches with upstream access blocked. Reject missing or damaged inputs
   before writing. Keep package verification on. Test the public defaults
   independently.
2. **Build.** Use a disposable target and the existing Grow build and
   install steps. Make one compressed, checksummed image at a time for
   Gentoo (plain OpenRC, glibc), Arch (systemd, glibc), Alpine (OpenRC,
   musl) and Void (runit, musl). Use native package managers. Keep boot
   files separate from each root's contents. Preserve file metadata and
   package ownership. Exclude credentials, identity, caches and user data.
   Check room before building and before writing.
3. **Restore.** Preview the target and refuse an in-use or changed drive.
   On explicit confirmation create a FAT boot partition with Limine and
   separate kernel directories, then one Btrfs file system with four root
   subvolumes and separate shared swap. Encrypt it when asked to; `slowhp`
   is encrypted and `macpeggy` is not (D352). Assign fresh disk
   identifiers and configure each installed system before enabling access.
   Match its root subvolume in the menu and mount table. Keep the installer
   usable after failure. Rehearse an interrupted transfer and retry.
4. **Prove each root.** Boot it alone with 2 GiB and test Core 2
   compatibility. Check networking, logins, SSH, swap, services, installed
   verification and the desktop battery. Test Chromium with its renderer
   sandbox enabled (an unsandboxed graphics process on Mesa is accepted as a
   known limit for 0.8.11, D345) and no installed, bundled or loaded GTK,
   including the portal.
   Exercise open, upload, download and Save as PDF. Reopen the result.
   Require all four in VMs and on the HP laptop. Try each on the older
   MacBook and document any reproduced graphics limit from M6.
   Investigate the musl Void graphics crash in a visible window. Use the
   [Arch experiment](P38-native-arch-desktop.md) as a starting point.
   Its full input-engine and distribution programme remains separate.
   Start one table of faults per rootstock with the first image.
5. **Combine.** Boot each menu entry in a VM. Check the actual mounted
   root and boot paths. Update one kernel at a time and boot all four
   again. Exercise two distinct restores and reject duplicate identities.
   Cover the offline path in the Guide and plain bootstrap help. Preparing
   disks from the Arch, Alpine and Void ISOs, and offering encryption
   there, are outside M12. Restoring an image can encrypt the drive (D352).
6. **Compare and accept.** Start all four images on the older MacBook
   from the new USB and close M11 before freezing the candidate, so that
   hardware faults are found while they are cheap to fix. Then rebuild
   what changed and write the final images. Each install receipt records
   the product and component commits; compare the four directly. A
   mismatch blocks comparison. Copy the final image files onto the
   MacBook's USB drive and measure the MacBook first. Then start the HP
   laptop from that drive and install the images to its internal drive,
   with no network. Its own system cannot do this, because it runs from
   the drive being erased. A network install is the fallback. Separate the eight physical results
   from the installation route and fleet checks below. Record exceptions
   explicitly and leave the preferred rootstock to Fred.

## Acceptance gates

Each milestone is gated by explicit **Measured** (command/test output), **Observed** (recorded physical trial with journal boot IDs), and **Fred** (explicit approval) checks:

- **0.8.0 (M1):** `tam-stem` product-install tests pass for `0.8.0 Bear Swamp`; `tam-bud` Grow preflight accepts `Bear Swamp` from `rootstocks.json` and `dependencies.json`; `0.8.0` builds and passes `tam grow verify` and `tam-desktop-test` on the idol host; all four Macs are inventoried with zero serial numbers recorded; Fred approves target hosts and install cases.
- **0.8.1 (M2):** From empty caches verify all pins, native packages and bootstrap inputs over the Internet and again from removable media with networking disabled. Interrupt a transfer and reject a missing or damaged input with retry guidance. Key-only SSH succeeds over Ethernet (`MacBookPro9,2`); `curl http://127.0.0.1:8079/pkg/core.db` and `git ls-remote git://127.0.0.1:9418/tamlinux` pass through `ssh -R` with `ExitOnForwardFailure=yes`; transient systemd user units start and stop cleanly. (USB-Ethernet transport for `MacBookAir6,1` and `MacBookPro11,3` deferred to 0.8.4 / M5 pending dongle delivery.)
- **0.8.2 (M3):** Using only public instructions, demonstrate preflight, change preview, cancellation without system changes, confirmed installation and recovery guidance. `/usr/bin/tam --version` reports `Tamlinux cultivar Bear Swamp 0.8.x`, `tam grow verify` and `tam-desktop-test` pass 7/7 on the pilot `MacBookPro9,2`; physical login proves `tam-pane` on Intel HD 4000 (`crocus`), `hid_apple`, `libinput` trackpad, backlight, PipeWire audio, `mbpfan` thermals, and suspend/resume.
- **0.8.3 (M4):** `tam chop` preserves Mac connectivity packages and re-grows Bear Swamp cleanly over SSH; at least one stump-cut cycle and one clean-install cycle pass on expendable hosts with rollback points recorded and script size/install time measured; Fred approves each destructive target before execution.
- **0.8.4 (M5):** `components.lock` pins the verified post-P35/D308 `dev` heads (`libtam 0.30.2`, `tam-stem 0.3.5`, `tam-twig 0.4.21`, `tam-pane 0.8.40`, `tam-bud` `f4969bf` pinning `libtam 0.30.2`, `tam-hide 0.3.6`, `tam-last 0.3.13`) with `tam-twig` `tests/smoke.lua` passing, and `tam-pane 0.8.40` passes physical display checks (cross-monitor Go focus B51; display disable with pointer on bar B52). Recheck the three existing PC installations. `tam grow verify` and `tam-desktop-test` pass on `MacBookAir6,1` and `MacBookPro11,3`, with physical verification of USB transport, `BCM4360` Wi-Fi, 1366×768 dock layout, 2880×1800 HiDPI scaling, dual-GPU handling, audio, backlight, `mbpfan`, and suspend/resume.
- **0.8.5 (M6):** Fixture tests and physical checks agree for networking, storage, Broadcom firmware, Apple input, cooling and dual GPUs. A user can explain each stop and next action offline with Volume 0 alone or the plain-text copy before boot. Begin entries at discovery, including the observed SATA stall and missing BCM4360 interface.
  **Result (2026-12-16):** passed on `bosgame`, `MacBookPro11,3`, `MacBookAir6,1` and `MacBook5,1`; the `MacBook5,1` run covered installation, probes and offline help, with no 0.8.5 desktop test recorded. Fred accepted two hardware limits on the `MacBook5,1`: a failed internal SATA drive or cable, and a GeForce 9400M that needs software rendering. Known defect: the `nouveau` warning is skipped without root ([B9](https://github.com/greenermoose/tam-bud/blob/dev/bugs/B9-nouveau-warning-skipped.md)).
- **0.8.6 (M7):** Fred accepted Windows feasibility on Arch WSLg. The existing-installation retest belongs to M10.
- **0.8.7 (M8):** Complete the Arch trials by each source path and the Try Tamlinux trials, using only the provided instructions. Review any unsupported hardware separately. All pinned component suites, installed verification, and physical workflows pass across the approved fleet's Arch hosts. Final acceptance moves to 0.8.11 (D309, D317).
- **0.8.8 (M9):** A clean Alpine Linux target obtains the bud and inputs by Internet, local link or removable media, and `tam grow verify` and `tam-desktop-test` pass with `apk` ecosystem packages and OpenRC service ownership. Offline help explains the Alpine blockers found. Fred approves each destructive step and its rollback point (D309).
- **0.8.9 (M10):** A clean Void Linux target proves one of the same source routes with `xbps` and runit, comparing musl and glibc where available and checking return to plain Void. Review the existing WSLg trial and its limits.
- **0.8.10 (M11):** A clean Gentoo Linux target, installed from a USB drive written with the official minimal installation CD (signature and digest checked), with the OpenRC stage3, the official binary package host and `gentoo-kernel-bin`, fetches public Git sources over the Internet and uses verified distribution files from the configured mirror. `tam grow verify` and `tam-desktop-test` pass with Portage ecosystem packages and OpenRC service ownership. Build time is recorded, return to plain Gentoo is checked in a booted VM at the same pins, and offline help explains the Gentoo blockers found, from the live USB to the bud. Fred approves each destructive step and its rollback point (D317).
- **0.8.11 (M12):** Arch, Alpine, Void and Gentoo are installed together on one drive per comparison machine with the same delivery (D340), and measured as described [above](#six-rootstocks-and-the-preferred-one-d317-2026-12-19). One comparison report records the results, and Fred chooses the preferred rootstock. Prove each source path once on suitable hardware using only supplied instructions. Pass all pinned suites and verify the same delivery and physical workflows on every supported fleet member. Fred issues separate Test, Run, and Release words for the exact final candidate, which is 0.8.12 (D317, D351).
  **Changed 2026-12-26:** the Arch installs by each source path and the check of every other supported fleet member are proved once, on the final 0.9 delivery, because 0.9 is expected to change the installer. The 0.8.12 Release notes say they were not repeated on 0.8.12 (D353).

## Blockers to cover in 0.8.5

Found during the installs through 0.8.4. All have Volume 0 and plain-text
entries from 0.8.5.

| Hardware or stage | Blocker | What worked |
| --- | --- | --- |
| `MacBook5,1` (Late 2008) | Boot stalls on `ata1: reset failed` | Remove the failing drive; install to USB |
| `MacBookAir6,1`, `MacBookPro11,3` | No `BCM4360` Wi-Fi on stock media | `broadcom-wl-dkms` from offline media, `linux` and `linux-headers` at one version |
| `MacBookPro11,3` | `tam-pane` refuses two GPUs | From 0.8.5 `tam-pane` picks the GPU with the connected display; before that, a one-shot boot entry with `modprobe.blacklist=i915` |
| Kepler and older NVIDIA | `nouveau` has atomic modesetting off | `nouveau.atomic=1`, the default from 0.8.5; run `mkinitcpio -P` if `nouveau` loads in the initramfs |
| GeForce 9400M | 3D faults give a blank screen | Mesa software rendering; Chromium stays unusable |
| NVIDIA MCP79 Ethernet | `forcedeth` hangs the machine | `forcedeth.msi=0 forcedeth.msix=0` |
| `BCM4322` Wi-Fi | No firmware | `b43-fwcutter` and `b43-firmware` |
| 2 GiB of memory | Runs short during install | Swap partition on the target before `pacstrap` |
| Offline media | `pacman` 7 cannot read a local repository | `DisableSandbox` under `[options]` |
| Offline media | `pacstrap` hides files under `/mnt/tmp` | Extract to `/mnt/var/` |
| Clean install | No passwords set, so no login | Set root and user passwords before removing bootstrap root SSH |

## Dependencies

Bear Swamp starts on `arch-systemd` (`x86_64`) and adds `alpine-openrc` at
0.8.8, `void-runit` at 0.8.9 and `gentoo-openrc` at 0.8.10 (`rootstocks.json`
and `dependencies.json`).
Keep ecosystem package ownership per rootstock (`pacman`, `apk`, `xbps`,
Portage with `emerge`).
Optional Mac hardware support (`b43-firmware`, `broadcom-wl-dkms`, `mbpfan`)
is host-specific rootstock configuration, not a mandatory dependency for
non-Mac hosts.

## Risks

- **Stump cuts stranding Broadcom Wi-Fi:** `b43-firmware` and `broadcom-wl-dkms` come from the AUR. Mitigation: preserve declared connectivity packages in `tam chop` and keep Ethernet/USB-Ethernet as the primary idol-to-idolator link.
- **Dual-GPU power and KMS selection on `MacBookPro11,3`:** Intel Iris Pro 5200 + NVIDIA GT 750M muxing can cause black screens or high idle power. Mitigation: capture KMS/DRM device inventory before desktop launch and verify `tam-pane` output selection explicitly.
- **Thermal throttling during source builds:** Older MacBooks run hot under `make` without fan control. Mitigation: enable `applesmc` + `mbpfan` before heavy builds.
- **Gentoo build time on weak hardware:** a Celeron N3060 and a 2 GiB Core 2 Duo compile slowly. Mitigation: the binary package host and `gentoo-kernel-bin` first; build any remaining heavy packages on the idol host.
- **Networking from the Gentoo minimal CD:** `macpeggy` needs `forcedeth.msi=0 forcedeth.msix=0` for Ethernet and firmware for its Broadcom Wi-Fi. Mitigation: wired Ethernet with the known kernel options, and a help entry as soon as a blocker is found.
- **An unfair rootstock comparison:** a different drive, firmware setting or Tamlinux delivery would skew the results. Mitigation: all four share one drive and one file system on each machine, with the same delivery and recorded boot IDs (D340).

## Open points

- None. The USB-Ethernet adapter has arrived and its direct-link trial runs on `MacBookAir6,1` in 0.8.11 (D344). Remaining Mac app items move past 0.8 in [tam-zest](https://github.com/greenermoose/tam-zest) (D344); the [bud plan](https://github.com/greenermoose/tam-bud/blob/dev/docs/plans/bear-swamp.md) keeps the Podman instructions for command-line use.
