#!/usr/bin/env python3
"""
Ensure all curated wallpapers declared in CuratedCatalog.swift are present in
Resources/Wallpapers/ before packaging Mac Wallspace.app.
Existing valid files are skipped immediately.
"""

import concurrent.futures
import os
import re
import subprocess
import sys


def parse_catalog(catalog_path):
    with open(catalog_path, "r", encoding="utf-8") as f:
        src = f.read()

    constants = {}
    for name, val in re.findall(r'private static let (\w+)\s*=\s*"([^"]+)"', src):
        constants[name] = val

    ids = re.findall(r'id:\s*UUID\(uuidString:\s*"([^"]+)"\)!', src)
    urls = re.findall(r'videoUrl:\s*"([^"]+)"', src)
    if len(ids) != len(urls):
        raise RuntimeError(f"Catalog parse mismatch: {len(ids)} ids vs {len(urls)} urls")

    resolved = []
    for uid, raw_url in zip(ids, urls):
        url = raw_url
        for k, v in constants.items():
            url = url.replace(f"\\({k})", v)
        ext = os.path.splitext(url.split("?")[0])[1].lstrip(".") or "mp4"
        resolved.append((uid, f"{uid}.{ext}", url))
    return resolved


def fetch_one(entry, dest_dir):
    _, fname, url = entry
    dest = os.path.join(dest_dir, fname)
    if os.path.exists(dest) and os.path.getsize(dest) > 256:
        return ("skip", fname)

    tmp = dest + ".part"
    res = subprocess.run(
        ["curl", "-sSL", "--fail", "--retry", "3", "--connect-timeout", "15", "--max-time", "120", "-o", tmp, url],
        capture_output=True,
        text=True,
    )
    if res.returncode == 0 and os.path.exists(tmp) and os.path.getsize(tmp) > 256:
        os.replace(tmp, dest)
        return ("ok", fname)
    if os.path.exists(tmp):
        os.remove(tmp)
    return ("fail", f"{fname}: {res.stderr.strip()}")


def main():
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    catalog_path = os.path.join(root, "Sources", "MacWallspace", "Catalog", "CuratedCatalog.swift")
    dest_dir = os.path.join(root, "Resources", "Wallpapers")
    os.makedirs(dest_dir, exist_ok=True)

    entries = parse_catalog(catalog_path)
    missing = [e for e in entries if not (os.path.exists(os.path.join(dest_dir, e[1])) and os.path.getsize(os.path.join(dest_dir, e[1])) > 256)]
    if not missing:
        print(f"✓ All {len(entries)} bundled wallpapers already present in Resources/Wallpapers.")
        return 0

    print(f"==> Fetching {len(missing)} missing bundled wallpapers into Resources/Wallpapers...")
    failures = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=8) as ex:
        for status, info in ex.map(lambda e: fetch_one(e, dest_dir), missing):
            if status == "fail":
                failures.append(info)
            elif status == "ok":
                print(f"  + {info}")

    if failures:
        print("ERROR: Failed to fetch some wallpapers:", failures, file=sys.stderr)
        return 1

    print(f"✓ Successfully fetched {len(missing)} wallpapers ({len(entries)} total).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
