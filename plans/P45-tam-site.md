# P45 · The tamlinux.org website (`tam-site`)

- **Phase:** PH06
- **Status:** Planned for 0.10 Nash Pendula, as milestone 7 of
  [P02](P02-0.10-gitlab-cutover.md). Nothing is built yet.

`tam-site` is a new repository in <https://gitlab.com/tamlinux>. It holds
the website, and GitLab Pages builds and hosts it at tamlinux.org.

## Decisions

- **2026-12-31: The website has its own repository (D373).** Site edits
  stay out of the version pins, and people who install Tamlinux do not
  download the site's images.
- **2026-12-31: The site explains how to wipe a computer and install a
  rootstock on it, and how to try Tamlinux with `tam-zest` (D373).**
- **`tam-zest` runs on the visitor's own computer (D347).** The site shows
  how to clone and start it. It does not host the demo.

## What the site holds

- **Front page:** what Tamlinux is, with pictures, and two ways forward:
  try it or install it.
- **Try it:** clone and run `tam-zest`.
- **Install it:** choose a rootstock (Alpine is preferred), save your files,
  wipe the computer, install the rootstock, then the four commands or the
  release's binaries.
- **Guide:** every page from `tam-alot`.
- **Source and help:** links to the repositories and how to report a bug.

The install and wipe steps are Guide pages in `tam-alot`. The site takes
them from there and never keeps its own copy.

## How it is built

- `make` builds the whole site into `public/`, the folder GitLab Pages
  publishes. `make serve` shows it locally. Scripts are in Lua.
- The build takes the Guide from `tam-alot` at the commit named by the
  released `tamlinux/components.lock`, so the site matches the version
  people install.
- `.gitlab-ci.yml` runs the same `make`. Only `main` publishes, and only
  Fred's word moves `main`.
- Pages are plain HTML and CSS that work without JavaScript, trackers or
  files from other sites.
- GitLab.com allows 1 GB for a Pages site. The Guide's source is about
  11 MB.

## Slices

1. **SI01: Build.** The repository, `make`, `make serve` and the front page.
2. **SI02: Guide.** Every `tam-alot` page, with links checked.
3. **SI03: Install and try.** Follow the steps from the site alone, on a
   computer that can be erased, and with `tam-zest` on another one.
4. **SI04: GitLab Pages.** Publish to a private address for Fred to review.
5. **SI05: Domain.** On Fred's word: verify tamlinux.org with the TXT record
   GitLab gives, point the domain at Pages and turn on its automatic Let's
   Encrypt certificate. GitLab's guide allows one A or CNAME record for the
   domain and no AAAA record.
6. **SI06: Store link.** In 1.0, after Fred chooses a store.

SI01 to SI03 can be built locally before the repositories move.

## Open points

- Which swag store to use in 1.0. GitLab Pages only serves files, so orders and
  payments need an outside service.
- Where tamlinux.org is registered, and who changes its DNS records.
- What the front page says and shows.
