#!/usr/bin/env python3
"""Checks the Hospital Easy Guide site before it goes live."""
import glob
import json
import os
import re
import subprocess
import sys
import tempfile

errors = []
warnings = []

REQUIRED = ["index.html", "medicine.html", "beds.html", "voice-check.html", "sign-in.html"]
BANNED = [
    "Priya", "Metformin", "Meera", "Amlodipine", "Amoxicillin",   # sample names and doses
    "500 mg", "../",                                              # old sample data, broken links
    "unpkg.com/lucide@latest",                                    # unpinned library
    "localhost",
]

# 1. Required pages exist
for name in REQUIRED:
    if not os.path.isfile(name):
        errors.append(f"Missing page: {name}")

# 2. Read every HTML, JS, CSS, JSON and text file once
files = [f for f in glob.glob("**/*", recursive=True)
         if os.path.isfile(f) and f.endswith((".html", ".js", ".css", ".json", ".txt", ".md"))]
contents = {}
for f in files:
    with open(f, encoding="utf-8", errors="ignore") as fh:
        contents[f] = fh.read()

# 3. Banned text (this script itself is skipped)
for f, text in contents.items():
    if f.startswith("scripts/"):
        continue
    for word in BANNED:
        if word in text:
            errors.append(f"{f}: contains '{word}'")

# 4. Secret keys must never appear in the repository
secret = os.environ.get("SUPABASE_SERVICE_KEY", "").strip()
if secret:
    for f, text in contents.items():
        if secret in text:
            errors.append(f"{f}: contains the Supabase service key. Remove it and rotate the key.")
for f, text in contents.items():
    if "service_role" in text.lower() and not f.startswith("scripts/") and f != "supabase/schema.sql":
        warnings.append(f"{f}: mentions 'service_role'. Make sure no key value is in it.")

# 5. JSON files must parse
for f in glob.glob("data/*.json"):
    try:
        json.loads(contents[f])
    except json.JSONDecodeError as e:
        errors.append(f"{f}: invalid JSON ({e})")

# 6. JavaScript inside HTML pages must parse
for f in [p for p in contents if p.endswith(".html")]:
    scripts = re.findall(r"<script(?![^>]*\ssrc)[^>]*>(.*?)</script>", contents[f], flags=re.S)
    for i, js in enumerate(scripts):
        if not js.strip():
            continue
        with tempfile.NamedTemporaryFile("w", suffix=".js", delete=False, encoding="utf-8") as tmp:
            tmp.write(js)
        result = subprocess.run(["node", "--check", tmp.name], capture_output=True, text=True)
        os.unlink(tmp.name)
        if result.returncode != 0:
            errors.append(f"{f}: JavaScript error in script {i + 1}: {result.stderr.strip()[:200]}")

# 7. Report
for w in warnings:
    print("WARNING:", w)
if errors:
    print("\nChecks FAILED:")
    for e in errors:
        print(" -", e)
    sys.exit(1)
print(f"All checks passed for {len(contents)} files.")
