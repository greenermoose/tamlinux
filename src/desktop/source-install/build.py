"""Stage a workstation from committed, local Git objects with per-component caching."""
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import stat
import subprocess
import tarfile
import tempfile
import textwrap

from preflight import build_problems
from transaction import PAYLOAD_CURRENT, _clone_or_copy, inventory, write_json

PRODUCT = Path(__file__).resolve().parents[3]
COMPONENTS = ("libtam", "tam-bud", "tam-alot", "tamlinux-tools", "tam-edit", "tam-grid", "tam-last", "tam-clam", "tam-pane",
              "tam-view", "tam-knox", "tam-hide", "tam-keys", "tam-atom", "tam-clif", "tam-dock",
              "tam-dump", "tam-file", "tam-ring", "tam-math")
CACHE_SCHEMA = "v2"
CACHE_KEEP = 2
BUILD_ENV = {
    "PATH": "/usr/bin:/bin",
    "LC_ALL": "C.UTF-8",
    "PKG_CONFIG_LIBDIR": "/usr/lib/pkgconfig:/usr/share/pkgconfig",
    "GIT_NO_LAZY_FETCH": "1",
}


def git(repo, *args):
    return subprocess.check_output(["/usr/bin/git", "-C", repo, *args], env=BUILD_ENV)


def revisions(repos):
    product = git(PRODUCT, "rev-parse", "HEAD").decode().strip()
    lock = git(PRODUCT, "show", f"{product}:components.lock").decode()
    pins = {}
    for line in lock.splitlines():
        name, revision = line.split()
        if name not in COMPONENTS or name in pins or not re.fullmatch("[a-f0-9]{40}", revision):
            raise ValueError(f"invalid component pin: {line}")
        pins[name] = revision
    for name in COMPONENTS:
        if name not in pins or not (repos / name / ".git").exists():
            raise ValueError(f"{name}: local clone and locked commit required in {repos}")
        try:
            git(repos / name, "cat-file", "-e", f"{pins[name]}^{{commit}}")
        except subprocess.CalledProcessError as error:
            raise ValueError(f"{name}: fetch locked commit {pins[name]} into the local clone") from error
    bud_manifest = json.loads(git(repos / "tam-bud", "show",
                                  f"{pins['tam-bud']}:source-build.json"))
    if bud_manifest.get("tam_alot_revision") != pins["tam-alot"]:
        raise ValueError("tam-alot lock must match tam-bud/source-build.json")
    return {"tamlinux": product, **pins}


def snapshot(repo, revision, target):
    target.mkdir()
    with tempfile.TemporaryFile() as archive:
        subprocess.run(["/usr/bin/git", "-C", repo, "archive", revision],
                       stdout=archive, env=BUILD_ENV, check=True)
        archive.seek(0)
        with tarfile.open(fileobj=archive) as tree:
            tree.extractall(target, filter="data")


def wrap_version_notes(body, width=72):
    wrapped = []
    for raw_line in body.splitlines():
        line = raw_line.rstrip()
        if not line:
            wrapped.append("")
        elif line.startswith("- "):
            wrapped.append(textwrap.fill(line, width=width, subsequent_indent="  ",
                                         break_long_words=False, break_on_hyphens=False))
        else:
            wrapped.append(textwrap.fill(line, width=width,
                                         break_long_words=False, break_on_hyphens=False))
    return "\n".join(wrapped)


def render_version_notes(changelog, version):
    notes = changelog.split("\n## ")[1:]
    release = next((body for heading, _, body in (note.partition("\n") for note in notes)
                    if heading.split(" ", 1)[0].strip("[]") == version), None)
    if release is None:
        raise ValueError(f"CHANGELOG.md has no '## [{version}]' section")
    body = release.strip()
    if not body:
        raise ValueError(f"CHANGELOG.md section '## [{version}]' is empty")
    return f"Tamlinux {version} version notes\n\n{wrap_version_notes(body)}\n"


def cache_key(*parts):
    return hashlib.sha256("\0".join(parts).encode()).hexdigest()[:16]


def prune_cache(comp_dir, keep=CACHE_KEEP):
    entries = []
    for entry in comp_dir.iterdir():
        if not entry.name.startswith(".") and entry.is_dir() and not entry.is_symlink():
            entries.append((entry.stat().st_mtime_ns, entry))
    entries.sort(key=lambda item: item[0], reverse=True)
    for _, stale in entries[keep:]:
        shutil.rmtree(stale, ignore_errors=True)


def ensure_cached(cache_root, component, key, builder):
    comp_dir = cache_root / component
    comp_dir.mkdir(parents=True, exist_ok=True)
    target = comp_dir / key
    if target.is_dir() and not target.is_symlink():
        os.utime(target, None)
        prune_cache(comp_dir)
        return target, True
    tmp_dir = Path(tempfile.mkdtemp(prefix=".tmp-", dir=comp_dir))
    try:
        output = builder(tmp_dir, target)
        try:
            output.rename(target)
        except OSError:
            if not target.is_dir():
                raise
    finally:
        if tmp_dir.exists():
            shutil.rmtree(tmp_dir, ignore_errors=True)
    os.utime(target, None)
    prune_cache(comp_dir)
    return target, False


def clone_tree(source, destination):
    for root, dirs, files in os.walk(source):
        rel_root = Path(root).relative_to(source)
        target_dir = destination / rel_root
        target_dir.mkdir(mode=0o755, parents=True, exist_ok=True)
        for name in dirs:
            d = target_dir / name
            d.mkdir(mode=0o755, exist_ok=True)
            os.chmod(d, 0o755)
        for name in files:
            src_file = Path(root) / name
            dst_file = target_dir / name
            if dst_file.exists() or dst_file.is_symlink():
                raise ValueError(f"component staging collision at {rel_root / name}")
            info = src_file.lstat()
            if not stat.S_ISREG(info.st_mode):
                raise ValueError(f"unexpected non-regular file in cache: {src_file}")
            mode = stat.S_IMODE(info.st_mode)
            fd = os.open(dst_file, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW, 0o600)
            try:
                with src_file.open("rb") as incoming, os.fdopen(fd, "wb") as outgoing:
                    _clone_or_copy(incoming, outgoing)
                    os.fchmod(outgoing.fileno(), mode)
            except BaseException:
                dst_file.unlink(missing_ok=True)
                raise


def build(repos, work):
    if os.geteuid() == 0:
        raise ValueError("run make as your regular user")
    problems = build_problems(BUILD_ENV)
    if problems:
        raise ValueError("missing build prerequisites:\n  " + "\n  ".join(problems))
    pins = revisions(repos)
    arch = os.uname().machine
    work.mkdir(parents=True, exist_ok=True)
    cache_root = work / "cache"
    cache_root.mkdir(exist_ok=True)
    jobs = f"-j{os.cpu_count() or 2}"
    hits = []
    built = []

    def record(name, hit):
        (hits if hit else built).append(name)

    def make_env(build_root, library=None):
        home = build_root / "home"
        home.mkdir(exist_ok=True)
        env = BUILD_ENV | {
            "HOME": str(home),
            "GIT_CEILING_DIRECTORIES": str(build_root),
        }
        if library is not None:
            env["PKG_CONFIG_PATH"] = str(library / "lib/pkgconfig")
        return env

    def run_make(src_dir, env, *args):
        subprocess.run(["/usr/bin/make", "-C", src_dir, jobs, *args], env=env, check=True)

    # 1. Build or reuse libtam (prefix pinned to its final cache directory so pkg-config paths stay valid).
    libtam_key = cache_key(CACHE_SCHEMA, "libtam", pins["libtam"], arch)

    def build_libtam(tmp_dir, target):
        src_dir = tmp_dir / "src"
        dest_root = tmp_dir / "dest"
        snapshot(repos / "libtam", pins["libtam"], src_dir)
        run_make(src_dir, make_env(tmp_dir), "install", "install-display", "install-session",
                 f"PREFIX={target}", f"DESTDIR={dest_root}")
        return dest_root / str(target).lstrip("/")

    library, hit = ensure_cached(cache_root, "libtam", libtam_key, build_libtam)
    record("libtam", hit)

    link = f"LIBTAM_PREFIX={library}"
    private = "/" + PAYLOAD_CURRENT
    component_trees = []

    # 2. Build or reuse tamlinux product + layout + identity/notes.
    tamlinux_key = cache_key(CACHE_SCHEMA, "tamlinux", pins["tamlinux"], libtam_key, arch, PAYLOAD_CURRENT)

    def build_tamlinux(tmp_dir, _target):
        src_dir = tmp_dir / "src"
        dest = tmp_dir / "dest"
        dest.mkdir()
        snapshot(PRODUCT, pins["tamlinux"], src_dir)
        env = make_env(tmp_dir, library)
        run_make(src_dir, env, "install-product", f"PREFIX={private}", f"DESTDIR={dest}",
                 link, "TAM_SOURCE_INSTALL=1")
        subprocess.run(["/usr/bin/python3", "-I", src_dir / "src/desktop/install-cultivar-layout.py",
                        "--prefix", private, "--destdir", dest], env=env, check=True)
        version = (src_dir / "VERSION").read_text().strip()
        (dest / PAYLOAD_CURRENT / "VERSION").write_text(f"{version}\n")
        (dest / PAYLOAD_CURRENT / "share/tamlinux/version-notes.txt").write_text(
            render_version_notes((src_dir / "CHANGELOG.md").read_text(), version)
        )
        return dest

    tamlinux_tree, hit = ensure_cached(cache_root, "tamlinux", tamlinux_key, build_tamlinux)
    record("tamlinux", hit)
    component_trees.append(tamlinux_tree)

    # 3. Build or reuse sibling components into their own cached DESTDIRs.
    atom_key = cache_key(CACHE_SCHEMA, "tam-atom", pins["tam-atom"], libtam_key, arch, PAYLOAD_CURRENT)

    def build_atom(tmp_dir, _target):
        src_dir = tmp_dir / "src"
        dest = tmp_dir / "dest"
        snapshot(repos / "tam-atom", pins["tam-atom"], src_dir)
        run_make(src_dir, make_env(tmp_dir, library), "install",
                 f"PREFIX={private}", f"DESTDIR={dest}", link)
        return dest

    atom_tree, hit = ensure_cached(cache_root, "tam-atom", atom_key, build_atom)
    record("tam-atom", hit)
    component_trees.append(atom_tree)

    def install_command(src, dest, env):
        run_make(src, env, "install", f"PREFIX={private}", f"DESTDIR={dest}")

    def install_tam_edit(src, dest, env):
        run_make(src, env, "install", f"PREFIX={private}", f"DESTDIR={dest}",
                 f"PKG_CONFIG_PATH={library}/lib/pkgconfig")
        desktop_src = dest / PAYLOAD_CURRENT / "share/applications/tam-edit.desktop"
        if desktop_src.is_file():
            desktop_dst = dest / "usr/share/applications/tamlinux/tam-edit.desktop"
            desktop_dst.parent.mkdir(parents=True, exist_ok=True)
            content = desktop_src.read_text().replace("Exec=tam-edit", "Exec=/usr/bin/tamlinux/tam-edit")
            desktop_dst.write_text(content)
            desktop_dst.chmod(0o644)
            desktop_src.unlink()

    def install_tam_last(src, dest, env):
        run_make(src, env, "install", f"PREFIX={private}", f"DESTDIR={dest}",
                 "TERMINFODIR=/usr/share/terminfo", link)
        # The cultivar inventory accepts regular files. Keep the upstream
        # client entry point with the same behavior as its symlink.
        client = dest / PAYLOAD_CURRENT / "bin/tam-last-client"
        client.unlink()
        client.write_text('#!/bin/sh\nexec "$(dirname "$0")/tam-last" --client "$@"\n')
        client.chmod(0o755)

    def install_tam_math(src, dest, env):
        run_make(src, env, "install", f"PREFIX={private}", f"DESTDIR={dest}", link,
                 f"ATOM_PREFIX={atom_tree / PAYLOAD_CURRENT}")
        desktop_src = dest / PAYLOAD_CURRENT / "share/applications/tam-math.desktop"
        if desktop_src.is_file():
            desktop_dst = dest / "usr/share/applications/tamlinux/tam-math.desktop"
            desktop_dst.parent.mkdir(parents=True, exist_ok=True)
            content = desktop_src.read_text().replace("Exec=tam-math", "Exec=/usr/bin/tamlinux/tam-math")
            desktop_dst.write_text(content)
            desktop_dst.chmod(0o644)
            desktop_src.unlink()

    def install_tam_bud(src, dest, env):
        alot = src.parent / "tam-alot"
        snapshot(repos / "tam-alot", pins["tam-alot"], alot)
        run_make(src, env, "install-full", f"PREFIX={private}", f"DESTDIR={dest}", link,
                 f"TAM_ALOT_SRC={alot}", f"CULTIVAR_ROOT={private}",
                 f"DATADIR={private}/share/tamlinux/knowledge", f"DOCDIR={private}/share/doc")

    sibling_specs = (
        ("tam-bud", install_tam_bud),
        ("tamlinux-tools", lambda src, dest, env: run_make(
            src, env, "install-file-select", "install-journal", f"PREFIX={private}", f"DESTDIR={dest}", link,
        )),
        ("tam-edit", install_tam_edit),
        ("tam-last", install_tam_last),
        ("tam-clam", lambda src, dest, env: run_make(
            src, env, "install", f"PREFIX={private}", f"DESTDIR={dest}", link,
        )),
        ("tam-pane", lambda src, dest, env: run_make(
            src, env, "install", f"PREFIX={private}", f"DESTDIR={dest}", link, "XWAYLAND=0",
        )),
        ("tam-grid", lambda src, dest, env: run_make(
            src, env, "install", f"PREFIX={private}", f"DESTDIR={dest}", link,
            f"TD_BUILD_ID={pins['tam-grid'][:12]}",
        )),
        ("tam-view", lambda src, dest, env: run_make(
            src, env, "install", f"PREFIX={private}", f"DESTDIR={dest}", link,
        )),
        ("tam-knox", lambda src, dest, env: run_make(
            src, env, "install", f"PREFIX={private}", f"DESTDIR={dest}", link,
        )),
        # tam-hide finds libtam through pkg-config (PKG_CONFIG_PATH above).
        # Its install is the locker alone: the tam-hided seat daemon and its
        # service are not installed.
        ("tam-hide", lambda src, dest, env: run_make(
            src, env, "install", f"PREFIX={private}", f"DESTDIR={dest}",
        )),
        ("tam-keys", lambda src, dest, env: run_make(
            src, env, "install", f"PREFIX={private}", f"DESTDIR={dest}", link,
            f"ATOM_PREFIX={atom_tree / PAYLOAD_CURRENT}",
        )),
        ("tam-clif", install_command),
        ("tam-dock", lambda src, dest, env: run_make(
            src, env, "install", f"PREFIX={private}", f"DESTDIR={dest}", link,
            f"ATOM_PREFIX={atom_tree / PAYLOAD_CURRENT}",
        )),
        ("tam-dump", install_command),
        ("tam-file", install_command),
        ("tam-ring", install_command),
        ("tam-math", install_tam_math),
    )

    for comp, runner in sibling_specs:
        dependencies = (libtam_key, atom_key) if comp in ("tam-dock", "tam-keys", "tam-math") else (libtam_key,)
        if comp == "tam-bud":
            dependencies += (pins["tam-alot"],)
        comp_key = cache_key(CACHE_SCHEMA, comp, pins[comp], *dependencies, arch, PAYLOAD_CURRENT)

        def build_sibling(tmp_dir, _target, _comp=comp, _runner=runner):
            src_dir = tmp_dir / "src"
            dest = tmp_dir / "dest"
            dest.mkdir()
            snapshot(repos / _comp, pins[_comp], src_dir)
            _runner(src_dir, dest, make_env(tmp_dir, library))
            return dest

        comp_tree, hit = ensure_cached(cache_root, comp, comp_key, build_sibling)
        record(comp, hit)
        component_trees.append(comp_tree)

    hit_text = ", ".join(hits) if hits else "none"
    built_text = ", ".join(built) if built else "none"
    print(f"Build cache: hit [{hit_text}]; built [{built_text}]", flush=True)

    version = (tamlinux_tree / PAYLOAD_CURRENT / "VERSION").read_text().strip()
    with tempfile.TemporaryDirectory(prefix="build-", dir=work) as name:
        build_root = Path(name)
        stage = build_root / "payload"
        stage.mkdir()
        for tree in component_trees:
            clone_tree(tree, stage)
        staged_man = stage / PAYLOAD_CURRENT / "share/man"
        if staged_man.is_dir():
            clone_tree(staged_man, stage / "usr/share/man")
            clone_tree(staged_man, stage / PAYLOAD_CURRENT / "share/doc/man")
        receipt = {"version": version, "components": pins, "files": inventory(stage)}
        ready = build_root / "ready"
        ready.mkdir()
        write_json(ready / "manifest.json", receipt)
        digest = hashlib.sha256((ready / "manifest.json").read_bytes()).hexdigest()
        stage.rename(ready / "payload")
        stages = work / "stages"
        stages.mkdir(exist_ok=True)
        destination = stages / digest
        if destination.exists():
            if inventory(destination / "payload") != receipt["files"]:
                raise ValueError("an existing stage differs from its manifest")
        else:
            ready.rename(destination)
        link_path = build_root / "selected"
        link_path.symlink_to(destination.relative_to(work))
        link_path.replace(work / "build")
        print(f"Staged Tamlinux {version} in {destination}")
