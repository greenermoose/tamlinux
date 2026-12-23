# Delivery map: how a cultivar is made and installed

The path from the pins in this repository to an installed, verifiable
Tamlinux scion, and back. Drawn on 2026-12-21 from
[cultivar-pinning-and-delivery.md](cultivar-pinning-and-delivery.md),
`rootstocks.json`, `deliveries/` and tam-bud's `Makefile` and `grow/`.
That document is the procedure; this map is its picture. Stage moves
(Test, Run, Release) still need Fred's word for the exact candidate.

```mermaid
flowchart LR
    classDef future stroke-dasharray: 5 5;

    subgraph pins["tamlinux repo: records only"]
        lock["components.lock<br/>21 revisions"]
        deps["dependencies.json<br/>per-rootstock packages"]
        roots["rootstocks.json<br/>Arch, Alpine, Void, Gentoo (planned)"]
        delivery["deliveries/tamlinux-V.json<br/>format-1 source-install"]
        notes["VERSION, CHANGELOG.md,<br/>notes/tamlinux-V.txt"]
    end

    clones["21 Git clones<br/>at the pinned commits"]
    rootpm["rootstock package manager<br/>pacman, apk, xbps or emerge"]

    subgraph grow["tam-bud: Grow"]
        preflight["grow-preflight<br/>check prerequisites"]
        build["grow-build<br/>make in each clone"]
        stage["staged manifest<br/>named by SHA-256 digest"]
    end

    subgraph host["Installed host"]
        snap["Snapper snapshot<br/>rollback point"]
        versions["/usr/lib/tamlinux/versions/digest"]
        current["/usr/lib/tamlinux/current"]
        active["/var/lib/tamlinux/active.json<br/>current and previous"]
        verify["tam grow verify<br/>tam-desktop-test"]
    end

    mirror["LAN package mirror<br/>on the idol host"]
    gitlab["GitLab and tamlinux.org"]:::future

    lock -->|recorded by| delivery
    notes -->|written in the same commit as| lock
    delivery -->|names the revisions Grow checks out| clones
    deps -->|lists packages for| preflight
    roots -->|names the rootstock for| preflight
    rootpm -->|supplies ecosystem packages to| preflight
    mirror -->|serves offline hosts as| rootpm
    preflight -->|then| build
    clones -->|sources for| build
    build -->|make install into| stage
    snap -->|taken before| versions
    stage -->|installed as| versions
    versions -->|linked as| current
    current -->|recorded in| active
    current -->|checked by| verify
    active -->|undo switches back to previous| current
    lock -.->|repos move, PH06| gitlab
```

## Steps in order

| Step | Input | Output | Who |
|---|---|---|---|
| Pin | `dev` heads plus recorded inclusions | `components.lock`, `VERSION`, `CHANGELOG.md`, version notes in one commit | agent, on Fred's Package request |
| Record | the pin commit | `deliveries/tamlinux-V.json` (rootstock `arch-systemd` so far) | agent |
| Preflight | `dependencies.json`, `rootstocks.json` | missing-package report | tam-bud `make grow-preflight` |
| Build | pinned clones | staged manifest under its SHA-256 digest | tam-bud `make grow-build` |
| Snapshot | running system | Snapper rollback point | Fred, short script |
| Install | staged manifest | `/usr/lib/tamlinux/versions/<digest>/`, `current` link, `active.json` | Fred, short script |
| Verify | installed version | `tam grow verify` result, desktop test battery | agent, then Fred plays |
| Roll back | `active.json` | `current` points at the previous manifest; 0.7.27 anchor by digest | Fred, undo script |

Arch, Alpine and Void are `supported` for Bear Swamp in `rootstocks.json`,
and Gentoo is `planned` pending M11 acceptance; every recorded delivery
through 0.8.10 names `arch-systemd`. Future publishing (GitLab,
tamlinux.org, AUR at 1.0) is dashed because it does not exist yet.
