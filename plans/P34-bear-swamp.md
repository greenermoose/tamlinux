# P34: Bear Swamp — Smooth installation on older Mac hardware and container targets

- **Phase:** PH04
- **Status:** Active (`0.8.0` M1 done; `0.8.1` M2 next on `dev`). Northern Torch released at `0.7.27`.
- **Versions:** 0.8.0 to 0.8.7 (or the final accepted 0.8.x candidate).

## Goal

Establish a smooth, repeatable way to install Tamlinux on older Mac hardware from an idol host over SSH, covering clean, bare-rootstock, and in-place Arch installs across a four-Mac 2012–2013 Intel laptop fleet (`MacBookPro9,2` ×2, `MacBookAir6,1`, `MacBookPro11,3`), plus isolated macOS and Windows container targets that leave their host operating systems untouched.

Booting a target (`idolator`) from a stock installation image to a compatible Arch rootstock belongs to the rootstock tooling. Bear Swamp starts once the idolator reaches a compatible rootstock and connects to the idol host over SSH (Ethernet normally, USB-Ethernet or USB-cable fallback where Ethernet is absent).

## Versions and milestones

| Version | Milestone | Summary | Status |
| --- | --- | --- | --- |
| **0.8.0** | **M1 — Bear Swamp baseline & four-Mac inventory** | Land D294 cultivar metadata (`tam-stem`, `rootstocks.json`, `dependencies.json`), flip `VERSION`/`CULTIVAR` to `0.8.0 Bear Swamp` after `0.7.27` Release, prove `0.8.0` builds and verifies on the idol host, and inventory all four 2012–2013 Intel Macs (CPU, GPU, RAM, storage, Wi-Fi/Ethernet, display, condition; no serial numbers). | Done (2026-12-13, Run) |
| **0.8.1** | **M2 — Idol-to-idolator SSH transport (Ethernet & USB)** | Standardize key-only SSH and offline mirror/Git reverse tunnels (`127.0.0.1:8079` HTTP, `127.0.0.1:9418` Git) over built-in Ethernet (`MacBookPro9,2`) and USB-Ethernet / USB-cable transport for Ethernet-less Macs (`MacBookAir6,1`, `MacBookPro11,3`). | Planned |
| **0.8.2** | **M3 — `MacBookPro9,2` pilot Grow & Mac hardware enablement** | Grow Bear Swamp onto the pilot 13" Mid-2012 MacBook Pro (`MacBookPro9,2`) over SSH, prove `tam-pane` on Intel HD 4000 (`crocus`), and verify `hid_apple` function keys, `libinput` trackpad, display/keyboard backlight, Cirrus audio (`snd_hda_intel`), `mbpfan` thermals, and suspend/resume (`ACPI wakeup`). | Planned |
| **0.8.3** | **M4 — Stump-cut safety & repeatable idol-side scripts** | Ensure `tam chop` and idol-side scripts preserve critical Mac connectivity packages/firmware (e.g. `b43-firmware` / Ethernet+SSH), iterate with stump cuts and full wipes on expendable hosts to reduce script size and install time, and record lessons. | Planned |
| **0.8.4** | **M5 — Multi-Mac breadth (`MacBookAir6,1` & `MacBookPro11,3`)** | Extend idol-side scripts and hardware profiles to the 11" Mid-2013 MacBook Air (USB transport, 1366×768 `tam-twig` layout, `BCM4360` Wi-Fi) and 15" Late-2013 Retina MacBook Pro (2880×1800 HiDPI scaling in `tam-pane`, dual-GPU Intel Iris Pro 5200 + NVIDIA GT 750M mux/power handling, `BCM4360` Wi-Fi), covering clean, bare-rootstock, and in-place installs. | Planned |
| **0.8.5** | **M6 — Mac install diagnostics & offline Guide** | Add Apple hardware detection and actionable preflight hints to `tam look` and `tam grow preflight` (Broadcom Wi-Fi/firmware, `applesmc`/`mbpfan`, `hid_apple`, dual-GPU state) and publish concise Mac installation guides in `tam-alot`. | Planned |
| **0.8.6** | **M7 — Isolated macOS & Windows container targets** | Develop isolated container installs for one macOS target and one Windows target (referencing Omarchy only for design comparison, zero Omarchy packages or servers), verifying neither disturbs its host OS. | Planned |
| **0.8.7** | **M8 — Bear Swamp fleet acceptance & Release** | Pass all pinned suites, `tam grow verify`, `tam-desktop-test`, and physical checks across the approved bare-metal and container targets, then promote through Fred's separate Test, Run, and Release words. | Planned |

## Acceptance gates

Each milestone is gated by explicit **Measured** (command/test output), **Observed** (recorded physical trial with journal boot IDs), and **Fred** (explicit approval) checks:

- **0.8.0 (M1):** `tam-stem` product-install tests pass for `0.8.0 Bear Swamp`; `tam-bud` Grow preflight accepts `Bear Swamp` from `rootstocks.json` and `dependencies.json`; `0.8.0` builds and passes `tam grow verify` and `tam-desktop-test` on the idol host; all four Macs are inventoried with zero serial numbers recorded; Fred approves target hosts and install cases.
- **0.8.1 (M2):** Key-only SSH succeeds over Ethernet (`MacBookPro9,2`) and USB transport (`MacBookAir6,1` or `MacBookPro11,3`); `curl http://127.0.0.1:8079/pkg/core.db` and `git ls-remote git://127.0.0.1:9418/tamlinux` pass through `ssh -R` with `ExitOnForwardFailure=yes`; transient systemd user units start and stop cleanly.
- **0.8.2 (M3):** `/usr/bin/tam --version` reports `Tamlinux cultivar Bear Swamp 0.8.x`, `tam grow verify` and `tam-desktop-test` pass 7/7 on the pilot `MacBookPro9,2`; physical login proves `tam-pane` on Intel HD 4000 (`crocus`), `hid_apple`, `libinput` trackpad, backlight, PipeWire audio, `mbpfan` thermals, and suspend/resume.
- **0.8.3 (M4):** `tam chop` preserves Mac connectivity packages and re-grows Bear Swamp cleanly over SSH; at least one stump-cut cycle and one clean-install cycle pass on expendable hosts with rollback points recorded and script size/install time measured; Fred approves each destructive target before execution.
- **0.8.4 (M5):** `tam grow verify` and `tam-desktop-test` pass on `MacBookAir6,1` and `MacBookPro11,3`, with physical verification of USB transport, `BCM4360` Wi-Fi, 1366×768 dock layout, 2880×1800 HiDPI scaling, dual-GPU handling, audio, backlight, `mbpfan`, and suspend/resume.
- **0.8.5 (M6):** `tam look` and `tam grow preflight` Apple-hardware probes pass unit tests and match real Mac hardware; `tam-alot` corpus builds and lints cleanly with the new Mac installation guides.
- **0.8.6 (M7):** Bear Swamp builds and runs inside isolated macOS and Windows containers with `/usr/bin/tam --version` and core CLI checks passing, and zero host OS files, boot settings, or services disturbed.
- **0.8.7 (M8):** All pinned component suites, installed verification, and physical workflows pass across the approved fleet; Fred issues separate Test, Run, and Release words for the exact final candidate.

## Dependencies

Bear Swamp targets the `arch-systemd` (`x86_64`) rootstock only (`rootstocks.json` and `dependencies.json`). Optional Mac hardware support (`b43-firmware`, `broadcom-wl-dkms`, `mbpfan`) is host-specific rootstock configuration, not a mandatory dependency for non-Mac hosts.

## Risks

- **Stump cuts stranding Broadcom Wi-Fi:** `b43-firmware` and `broadcom-wl-dkms` come from the AUR. Mitigation: preserve declared connectivity packages in `tam chop` and keep Ethernet/USB-Ethernet as the primary idol-to-idolator link.
- **Dual-GPU power and KMS selection on `MacBookPro11,3`:** Intel Iris Pro 5200 + NVIDIA GT 750M muxing can cause black screens or high idle power. Mitigation: capture KMS/DRM device inventory before desktop launch and verify `tam-pane` output selection explicitly.
- **Thermal throttling during source builds:** Older MacBooks run hot under `make` without fan control. Mitigation: enable `applesmc` + `mbpfan` before heavy builds.

## Open points

- USB-Ethernet / Thunderbolt-Ethernet adapter details for the Ethernet-less Mac targets (`MacBookAir6,1` and `MacBookPro11,3`) in M2.
- Container runtime and isolation mechanism for the macOS and Windows targets in M7.
