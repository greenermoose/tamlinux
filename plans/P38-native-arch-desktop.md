# P38 — A clean Arch desktop without GTK or Qt

**Status** — Active in Develop, updated 2026-12-23. Supporting plan for
Bear Swamp. Clean GTK/Qt-free Chromium images now build across all four
0.8.11 rootstocks (D341, D345); the wider Arch input-engine and
distribution trials remain open. No distribution channel is assigned.

## Goal and scope

Run Chromium under tam-pane on a fresh x86_64 Arch install with no GTK
or Qt packages, bundled copies or runtime calls, including helper
processes. Keep Chromium's sandbox, print preview and Save as PDF.
Preserve existing workstations, other rootstocks and tam-zest.

Fred chose this scope on 2026-12-19. Provide native alternatives and
clear errors for unavailable actions. Support both IBus and Fcitx5
without GTK or Qt. The first native engine covers Compose and accents
without a new language library.

## Versions and evidence

| Develop baseline | What has been checked |
| --- | --- |
| tamlinux `4ab1816` / `a9c6b1c` | Arch `chromium-tamlinux` recipe no longer requires `oo7`; Alpine and Void GTK-free Chromium, IBus, and `pwrite` sandbox recipes live in `packaging/`. Clean GTK/Qt-free Arch, Alpine, Void and Gentoo images passed 0.8.11 VM checks with renderer sandboxing enabled (unsandboxed graphics process on Mesa accepted for 0.8.11, D345). |
| tamlinux `c3b4dc2` | Repacked signed Arch Chromium 159.0.8154.58-1 and .112-1 locally. The first reached about:blank in an isolated library tree with sandboxing enabled. |
| ibus-tamlinux 1.5.35-1.1 | Built the subset with Hangul and inspected direct library dependencies. Live input is pending. |
| tam-pane 0.8.44 and tam-twig 0.4.28 | Tested a composed character and ordinary key forwarding across processes. The picker built. Portal tests used a substitute picker. |
| tam-bud 0.92.0 | Targeted Grow preflight and verification tests passed. |

Use the [local recipes and validation notes](../packaging/arch/README.md).
Only the launcher needs compiling for the Chromium package. The upstream
binary retains toolkit integration code. A successful launch alone
cannot establish that every operation avoids it.

## Work order and acceptance

Run these checks in order. Record the exact Arch inputs, component pins
and results for each trial. Any failure keeps the profile experimental.

1. **Prove the package set.** Start with a disposable minimal Arch root.
   Verify input signatures and reject altered archives. Compare the
   browser and sandbox helper with Arch byte for byte. Check root ownership
   and the helper's setuid bit. Install the local packages before Grow
   preflight. Verify the profile marker, launcher and portal selection.
   Audit the full installed dependency tree and bundled shared objects
   after Grow and after each engine install. Reject any GTK or Qt copy.
   Confirm an unmarked root still selects the normal prerequisites.
2. **Prove browser isolation.** Use a new profile and start through the
   menu, a URL and the installed command. Verify native Wayland, fallback
   UI, text-input-v3 and the active sandbox. Test conflicting user flags.
   Trace library opens from startup through shutdown, including separately
   activated portal services. Inspect process maps during each operation.
   Fail on toolkit probes, loads, toolkit helpers or silent fallback.
   Keep tracing active through the next three steps.
3. **Exercise the real portal.** Complete [P35 step 12](P35-dependency-shrink.md)
   for this profile with the Ta picker. Upload one and multiple files,
   select a directory, check filters and escaped names, cancel, download,
   overwrite and deny overwrite. Check dark and light changes, screenshot
   and screen sharing. Open print preview, save a PDF and reopen it to
   verify its contents. System printing and plural SaveFiles currently
   lack implementations. Require an understandable error with no hang,
   crash, silent loss or fallback. Investigate any shortcut that bypasses
   preview before accepting the browser.
4. **Exercise three engines separately.** Select native, IBus and Fcitx5
   in successive sessions. Verify exactly one active engine, ordinary
   keys, shortcuts, focus changes, lock and sensitive fields. For native,
   check Compose and dead accents. For each external engine, enter real
   text with a language engine, choose a candidate, cancel preedit and
   switch back. Supply missing native configuration or candidate handling
   before passing. Test the off setting and a missing engine as well.
   [P37](P37-keyboard-composition.md) may proceed independently.
5. **Test the desktop on old hardware.** Check screen reader access,
   moving and restoring windows across three outputs, window sets,
   suspend and resume. Compare the complete installed dependency size
   against stock on the same root. Record median summed browser PSS over
   three fresh runs at idle and with the same five tabs. Report portal
   and engine costs separately. Publish no savings estimate before this.
6. **Rehearse an update.** Repeat with the next signed Arch release.
   Check older, matching and newer sync database versions. Confirm a
   newer release triggers review and an older database cannot prompt a
   downgrade. Rebuild and rerun the checks, including a failed signature
   and rollback to the previous disposable image. Record elapsed time.

## Dependencies and risks

The marked profile substitutes chromium-tamlinux for chromium and the
tam-twig portal for xdg-desktop-portal-gtk. Keep xdg-desktop-portal.
Review the resolved dependencies against `dependencies.json` before
changing product defaults. The IBus subset needs a matching libibus.
Audit Fcitx5 engine, panel and configuration packages independently.

The pacman hook only compares versions. Assign responsibility for tracking
Arch security updates, rebuilding, testing, signing and publishing before
offering packages to testers. Review API key redistribution rights,
licenses and any codec or DRM requirements first. Keep builds local
until those questions are resolved. Retire each custom recipe when
upstream meets its acceptance checks.

If the stock binary unconditionally calls a toolkit, capture the exact
operation and check for a supported native path. If none exists, keep
the profile out of distribution and cost a source build separately.
Discard a failed trial root. Leave the installed desktop untouched.

## Open points

Fred still needs to choose a release slot and whether to distribute local
packages. Identify an update owner and acceptable security update delay.
Decide which sites, accessibility workflows and media features must
pass before recommending this as the default browser.
