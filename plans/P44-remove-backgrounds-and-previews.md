# Remove theme backgrounds and preview images

Accepted (2026-12-28). Target: Tamlinux 0.9.3. Not started.

Fred: "include background and preview removal in 0.9.3". A request to
"Remove background and preview" means: do this plan.

Decisions: D364 (backdrops never show images; a blank one shows the
ASCII-art tree) and D365 (themes are only font and border colors).

## Result

- The payload ships no theme backgrounds and no theme preview or unlock
  images.
- No command, menu row or guide page offers to set, switch or install a
  background.
- The theme list (`style.theme`) shows names, and theme switching works.

## Keep

- The tree wallpaper in `tam-pane` and `tam-balm`.
- Files a user keeps in `~/.config/tamlinux/backgrounds` or in their own
  themes. Stop reading them; do not delete them.
- "Preview" that means something else: `tam-monitor`'s `native-preview`,
  screen recording previews and clipboard thumbnails.
- `gdk-pixbuf2` and `libpng`: notifications, clipboard, icons and
  screenshots still need them. No declared dependency goes away.
- CSS and `shell.toml` `background` colors. They are fills, not images.

## Out of scope

The rest of D365 (icon themes, editor files, keyboard lighting, per-theme
overrides) and D366/D367 (dark base, contrast, light themes). Fred has not
put those in this work.

## Work

This list was read from `dev` on 2026-12-28. Search again before and after;
it may be incomplete.

### tam-stem

- Delete `src/desktop/assets/themes/*/backgrounds/` (68 files) and every
  `preview.png`, `preview-unlock.png` and `unlock.png` (22 of each).
- Delete the commands `tam-theme-bg-install`, `tam-theme-bg-next` and
  `tam-theme-bg-set` under `src/commands/`, and whatever builds, lists or
  completes them.
- `src/desktop/theme/engine.lua`: remove background selection, preservation
  and retirement, the generated `tamarack.png` (and `solid_png` if nothing
  else calls it), and both pickers that run `tam-menu-images`, including
  their preview fallbacks.
- Delete `src/desktop/assets/retired-backgrounds.json` and drop the removed
  files from `src/desktop/assets/origins.json`.
- Update `tests/test_theme_ownership.lua`, `tests/lua/theme_fixture.lua` as
  needed, `src/share/console/README` and the `tamlinux` skill under
  `src/desktop/skills/`.

### tam-twig

- `src/desktop/menu/default.jsonc`: remove the `style.background` and
  `install.style.background` rows.
- `src/menu-runtime.c`: remove the `backgrounds` provider.
- `tam-menu-images` serves only the two pickers. Confirm it has no other
  caller, then delete it, `tests/test_menu_images.lua`, and the
  `imagepicker` and `background` targets in `tam-shell`, its README, its
  tests and `tests/check-live`.

### tam-alot

- Rewrite the background parts of `knowledge/desktop/appearance/`
  (`theming.html`, `themes.html`, `index.html`), the `wallpaper` and
  `backdrop` glossary pages, and any other page that offers an image
  background.

### tam-bud and tamlinux

- `tam-bud/tools/component-coverage-exemptions.tsv`: drop entries for the
  removed commands.
- Check that Grow and the cultivar files name nothing that was removed.

## Rules

- Claim paths with `tam-work` in each repository. Work on `dev`.
- Bump the version of every repository whose code or corpus changes.
- No compatibility code for older versions, and no replacement picker.
- A development install may go in `~/.local`. Pinning, packaging, Test and
  Run need Fred's word.

## Done when

1. The `tam-stem` and `tam-twig` tests pass, and `tam-alot`'s corpus checks.
2. A search of the repositories finds no caller of a removed command or
   file.
3. `tam grow size` reports the new payload. The estimate was about 66 MB,
   against 210 MB for 0.9.2; report what you measure.
4. Switching themes works from a clean staged install, with the tree
   wallpaper still on the backdrop. Say what was not tried by hand.
5. The changes are committed, and the 0.9.3 record names them (below).

## Record in 0.9.3

`system/candidate-inclusions/0.9.3.json` in `tamlinux-private` holds a
pending item, `background-preview-removal`, which stops packaging until it
is replaced. After the commits:

1. `fred-stage include 0.9.3 tam-stem --summary "Remove backgrounds and previews (P44)"`,
   then the same for `tam-twig` and `tam-alot`.
2. Delete the `background-preview-removal` item from the JSON file.
3. Check with `fred-stage contents 0.9.3`.

Each include pins that repository's current `dev` commit, which carries
any other commits made before it. List those for Fred.
