#!/usr/bin/env python3
"""Restore binary assets (logo, favicon, Font Awesome webfonts) after cloning.

The repository stores these files as base64 text because the publishing tool
only supports text files. Run this once from the project root:

    python scripts/restore_assets.py
"""
from pathlib import Path
import base64

root = Path(__file__).resolve().parent.parent
parts = sorted((root / "scripts").glob("assets_part*.b64"))
if not parts:
    raise SystemExit("No asset payload files found in scripts/.")

count = 0
for part in parts:
    for line in part.read_text(encoding="ascii").splitlines():
        if not line.strip():
            continue
        rel, encoded = line.split("\t", 1)
        target = root / rel
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(base64.b64decode(encoded))
        count += 1

print(f"Restored {count} binary assets.")
