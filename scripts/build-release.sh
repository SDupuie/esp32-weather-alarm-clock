#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"
require_idf
cd "$PROJECT_DIR"

for rev in 1 3; do
  idf.py -B "build-rev$rev" -D IDF_TARGET=esp32p4 -D CLOCK_P4_REV="$rev" build
done

# Package exactly the images and offsets ESP-IDF uses for a wired install.
python - <<'PY'
import hashlib
import json
from pathlib import Path
import shutil

destination = Path("docs/firmware")
files = {}
variants = []
versions = set()
for major in (1, 3):
    build = Path(f"build-rev{major}")
    versions.add(json.loads((build / "project_description.json").read_text())["project_version"])
    flash = json.loads((build / "flasher_args.json").read_text())
    parts = []
    for key in ("bootloader", "partition-table", "app", "storage"):
        source = build / flash[key]["file"]
        offset = int(flash[key]["offset"], 0)
        name = f"{key}.bin"
        if key in ("bootloader", "app"):
            with source.open("rb") as image:
                header = image.read(19)
            # ESP-IDF image header: magic, P4 chip ID, minimum and maximum revision.
            if (header[0] != 0xE9 or int.from_bytes(header[12:14], "little") != 18
                    or int.from_bytes(header[15:17], "little") != major * 100
                    or int.from_bytes(header[17:19], "little") != major * 100 + 99):
                raise SystemExit(f"Unexpected ESP32-P4 revision range in {source}")
            if major == 3:
                name = f"{key}-rev3.bin"
        digest = hashlib.sha256(source.read_bytes()).hexdigest()
        part = {"path": name, "offset": offset, "sha256": digest}
        if name in files and files[name][1] != part:
            raise SystemExit(f"The two builds disagree on shared image {name}")
        files[name] = (source, part)
        parts.append(part)
    variants.append({"chipFamily": "ESP32-P4", "revisionMajor": major, "parts": parts})

if len(versions) != 1:
    raise SystemExit("The two builds have different firmware versions")
manifest = {"name": "ESP32 Weather Alarm Clock", "version": versions.pop(), "variants": variants}
destination.mkdir(exist_ok=True)
for name, (source, _) in files.items():
    shutil.copyfile(source, destination / name)
(destination / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
print(f"Prepared both firmware variants in {destination}. Nothing was published or flashed.")
PY
