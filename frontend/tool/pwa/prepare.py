"""Prepare a compiled Flutter web directory for an offline-capable release."""

import argparse
import hashlib
import json
import shutil
import subprocess
from pathlib import Path
from urllib.parse import quote


WORKER = "studyflow-sw.js"
MARKER = "<!-- STUDYFLOW_PWA -->"
LEGAL_MARKER = "<!-- STUDYFLOW_LEGAL_LINKS -->"
LEGAL_LINKS = """<nav aria-label="StudyFlow">
      <a href="impressum.html" lang="de">Impressum</a>
      <a href="datenschutz.html" lang="de">Datenschutzerkl&auml;rung</a>
    </nav>"""

REGISTER = """<script>
    if ("serviceWorker" in navigator) {
      window.addEventListener("load", () => {
        navigator.serviceWorker.register(new URL("studyflow-sw.js", document.baseURI))
          .catch((error) => console.warn("StudyFlow offline setup failed:", error));
      });
    }
  </script>"""


def prepare(build: Path) -> None:
    required = ("index.html", "manifest.json", "main.dart.js", "flutter_bootstrap.js")
    for name in required:
        if not (build / name).is_file():
            raise SystemExit(f"Missing build asset: {name}")

    index = build / "index.html"
    html = index.read_text(encoding="utf-8")
    if MARKER not in html:
        raise SystemExit("Build must be fresh and include the StudyFlow PWA marker.")
    if not any((build / "canvaskit").glob("**/*.wasm")):
        raise SystemExit("Build with --no-web-resources-cdn to bundle CanvasKit.")
    dart = shutil.which("dart")
    if dart is None:
        raise SystemExit("Dart is required to generate the StudyFlow legal pages.")
    generator = Path(__file__).with_name("build_legal_pages.dart").resolve()
    subprocess.run(
        [dart, "run", str(generator), str(build.resolve())],
        cwd=generator.parents[2],
        check=True,
    )
    index.write_text(
        html.replace(LEGAL_MARKER, LEGAL_LINKS).replace(MARKER, REGISTER),
        encoding="utf-8",
    )

    template = Path(__file__).with_name("service_worker.js").read_text(encoding="utf-8")
    version = hashlib.sha256(template.encode())
    paths = []
    for file in sorted(build.rglob("*")):
        relative = file.relative_to(build)
        if not file.is_file() or any(part.startswith(".") for part in relative.parts):
            continue
        if file.name in (WORKER, "flutter_service_worker.js") or file.suffix in (
            ".map", ".symbols"
        ):
            continue
        if relative.parts[:3] == ("assets", "assets", "content"):
            continue
        path = quote(relative.as_posix())
        paths.append(path)
        version.update(path.encode())
        version.update(hashlib.sha256(file.read_bytes()).digest())

    worker = template.replace('/* BUILD_VERSION */ ""', json.dumps(version.hexdigest()))
    worker = worker.replace("/* BUILD_ASSETS */ []", json.dumps(paths))
    (build / WORKER).write_text(worker, encoding="utf-8")
    print(f"Prepared StudyFlow PWA with {len(paths)} offline assets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build", type=Path)
    prepare(parser.parse_args().build)
