# Diagram format for tamlinux `arch/`

Proposal, 2026-12-21. No decision recorded. Based on the public repo
`greenermoose/tamlinux`, branch `main`, as seen that day: `arch/` holds
`README-arch` (plain text) plus `botanical-system-architecture.md`,
`cultivar-pinning-and-delivery.md`, and `development.md`. The botanical
document already contains Unicode box diagrams; there are no Mermaid,
SVG, PNG, DOT, D2, or PlantUML files. Root `components.lock` is 21 lines
of `name<space>40-hex-hash` and nothing else: no repo, role, status, or
relationship fields.

## Recommendation in one line

Keep relationships as data in `arch/components.json`, show them to humans
as Mermaid flowcharts inside Markdown in `arch/`, keep a small Unicode
box diagram for the terminal overview, and generate SVG only when the
website needs a polished picture. Never hand-maintain a picture file as
the source of truth.

## Why this stack, for this repo

1. **Mermaid in Markdown is the only format that renders where the repo
   lives, now and after the move.** GitHub and GitLab both draw a fenced
   `mermaid` block in Markdown files with no setup, so the same file
   survives the planned GitLab migration unchanged. It is plain text:
   diffable, greppable, and easy for AI agents to edit correctly.
2. **No local toolchain needed.** Rendering is done by the host. That
   matters: on Arch, `mermaid-cli` is about 360 MB installed and `d2`
   about 64 MB, which is a lot of bloat to draw a box diagram for a
   project whose point is leanness. Do not install either just for this.
3. **Subgraphs match the question.** A Mermaid `subgraph` is a labelled
   box around nodes, which is exactly "these components live in this
   repo" or "these run on this rootstock". Dotted arrows (`-.->`) and a
   dashed `classDef` mark future/planned repos and components, so
   existing vs future is visible at a glance.
4. **Data first prevents the stale-doc problem `README-arch` already
   warns about.** `components.lock` pins revisions but says nothing
   about relationships, so a hand-drawn diagram will drift. One JSON
   record per component (matching the existing `dependencies.json` and
   `rootstocks.json`) lets an agent regenerate the Mermaid, the table
   under it, and a consistency check against `components.lock` (every
   locked name present, every diagram node accounted for). The
   generator itself does not belong in this repo, which states it holds
   zero executable code; run it from an agent session or a tools repo
   and check in the generated Markdown.
5. **Unicode box diagrams stay, but only for the overview.** They fit
   the terminal-first, text-browser ethos and already exist in
   `botanical-system-architecture.md`. They do not scale to a
   21-component relationship graph: every added component means
   re-flowing fixed-width art by hand.

## Formats not recommended as canonical source

- **PNG/JPEG**: binary, undiffable, goes stale silently, no text for
  search or screen readers. Fine as a screenshot, wrong as architecture.
- **Hand-edited SVG**: text in principle, but coordinates make diffs
  meaningless and agents corrupt it. SVG is an output, not a source.
- **draw.io / Excalidraw files**: tool lock-in, noisy JSON diffs, and a
  GUI editor in a terminal-first project.
- **PlantUML**: strong UML, but a Java toolchain and no native GitHub
  rendering; the diagrams would be code blocks nobody sees drawn.
- **D2**: the prettiest architecture diagrams and real nested
  containers, but no native GitHub/GitLab.com rendering, so every
  change needs a render step and a checked-in SVG that can drift from
  its `.d2` source. Reconsider only for website artwork.
- **Graphviz DOT**: excellent if a script generates the graph (fast,
  clusters group nodes by repo), but output is plain and it also does
  not render natively in the repo. Good generator target, poor
  hand-authored format here.

## Split the question into three small diagrams

One diagram with every component, repo, rootstock, and delivery step
will tangle. Mermaid layout control is limited, so keep each diagram
under roughly 25 nodes and give each one question:

1. `arch/runtime-map.md` — what runs on what: rootstock (Arch now,
   Void pilot later) -> boot/login -> tam-stem -> tam-twig session ->
   tam-pane -> tam-dock, tam-last, tam-clam, tam-edit, with Ta/tam-atom
   and libtam as libraries underneath.
2. `arch/repo-map.md` — where code lives: one subgraph per repo
   (existing solid, future dashed), components inside, arrows only for
   "developed in", "pinned by components.lock", and "assembled by
   tam-bud/Grow". This is the diagram asked for.
3. `arch/delivery-map.md` — how a cultivar is made: components.lock +
   dependencies.json + rootstocks.json -> Grow -> installed workstation,
   plus the future GitLab/tamlinux.org publishing path dotted.

Under each diagram, put a plain Markdown table of the same facts
(component, repo, status, role). The table is what text browsers,
screen readers, and agents read; the diagram is for human eyes. Do not
rely on clickable Mermaid nodes for repo links, since hosts may disable
click handling; links belong in the table.

## Example: repo map fragment

Illustrative only, using components named in the repo README; the full
version should be generated from `arch/components.json` covering all 21
`components.lock` entries plus planned repos.

```mermaid
flowchart LR
    classDef future stroke-dasharray: 5 5;

    subgraph tamlinux["repo: tamlinux (explainer, pins only)"]
        lock["components.lock"]
        archdocs["arch/ diagrams"]
    end

    subgraph pane["repo: tam-pane"]
        tampane["tam-pane<br/>Wayland compositor"]
    end

    subgraph twig["repo: tam-twig"]
        tamdock["tam-dock"]
        session["graphical session"]
    end

    subgraph stem["repo: tam-stem"]
        commands["workstation commands"]
    end

    subgraph bud["repo: tam-bud"]
        grow["Grow: assemble + install"]
    end

    subgraph future["future repos"]
        zest["tam-zest<br/>try-it apps"]:::future
    end

    lock -->|pins revision| tampane
    lock -->|pins revision| tamdock
    grow -->|installs pinned| tampane
    session -->|starts| tampane
    session -->|starts| tamdock
    commands -->|console entry| session
    zest -.->|planned: packages| grow
```

Conventions worth writing into `README-arch` once adopted:

- Solid box/arrow = exists today; dashed = planned/future.
- Arrow label names the relationship (`pins`, `starts`, `links`,
  `talks Wayland to`, `developed in`); unlabelled arrows are banned,
  because "related somehow" is how architecture diagrams lie.
- One subgraph meaning per diagram: repos in the repo map, machines/
  layers in the runtime map. Never mix both groupings in one picture.
- Every node name matches `components.lock` or is marked planned.
- Regenerate, do not hand-edit, the Mermaid block and table from
  `arch/components.json`; a check that fails when they disagree is the
  success test.

## Suggested `arch/components.json` shape

```json
{
  "components": [
    {
      "name": "tam-pane",
      "role": "Wayland compositor and window manager",
      "repo": "tam-pane",
      "repo_status": "existing",
      "status": "running",
      "depends_on": ["libtam"],
      "talks_to": ["tam-dock", "tam-last"],
      "notes": "Pinned in components.lock"
    }
  ],
  "repos": [
    { "name": "tam-zest", "status": "planned",
      "purpose": "Windows/macOS try-it apps" }
  ]
}
```

JSON has no comments, so use `notes` fields. If hand-editing JSON
annoys, TOML is the friendlier alternative, but JSON matches the two
data files already at repo root and every agent parses it reliably.

## Open decisions for Fred

1. Adopt Mermaid-in-Markdown plus `components.json`, or keep diagrams
   purely hand-written Markdown?
2. Generate-and-check-in (above) vs hand-maintain three small diagrams
   and accept drift?
3. Does the website (tamlinux.org via GitLab Pages) need generated SVG
   versions, or is repo rendering enough for now?
