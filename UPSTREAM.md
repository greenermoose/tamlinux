# Upstream sources and field surveys

Tamlinux 0.x began on [Omarchy](https://github.com/omacom/omarchy). Gate A
closed with released **0.4.8** (2026-10-22): the workstation no longer depends
on Omarchy packages or servers. Northern Torch 0.7 runs on Arch Linux with
Tamlinux's own compositor and desktop (tam-pane and tam-dock); Hyprland and
Quickshell are retired. The public
[README](README) credits Arch rolling updates, AntiX's hardware
longevity focus, Nix atomic rollbacks, and modern desktop ideas from Wayland,
River, Hyprland, Quickshell, and Omarchy as technical inspirations. These are
distinct kinds of influence: historical base, system building blocks, and
ideas for the future. Neither an inspiration nor a survey finding commits
Tamlinux to adopting a project's code or design without deliberate review.

Next rootstocks after Arch: **Alpine** with OpenRC (0.8.8) and **Void Linux
with runit and Btrfs** (0.8.9), then **Gentoo** with OpenRC (0.8.10), proved
inside Bear Swamp; 0.8.11 measures them on the weakest machines and Fred
chooses the preferred rootstock (D317). If Void presents a
showstopper, try **antiX Linux Core with runit**. See the
[base operating system plan](plans/P03-base-operating-system.md). Historical
surveys describe the target in scope when they were conducted.

For a Fred-requested survey that spans the distribution, start here and in
the relevant component repos' `UPSTREAM.md` files. Compare current upstream,
forks, and independent projects; save dated evidence in
[upstream/](https://github.com/greenermoose/tamlinux/tree/c345ddfbe2c1df31a7ae57ccd215683cd6520d2e/upstream) and link it here. Chosen product work belongs in a
reviewed plan under [plans/](plans/). Record exact code ancestry,
license, and attribution if a later implementation adapts source code.

## Survey records

Current compositor development and research live in the
[tam-pane repository](https://github.com/greenermoose/tam-pane).
