#!/usr/bin/env python3
"""Static validator for Polardivers DLC (root Minecraft 1.21.11 datapack)."""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA_DIR = os.path.join(ROOT, "data")
PD_DIR = os.path.join(DATA_DIR, "djzc444_pd")

errors = []
mc_count = 0
json_count = 0

# 1. Root pack.mcmeta check
pack_meta = os.path.join(ROOT, "pack.mcmeta")
if not os.path.isfile(pack_meta):
    errors.append("MISSING_PACK_MCMETA: pack.mcmeta not found at repository root")
else:
    raw = open(pack_meta, "rb").read()
    if raw.startswith(b"\xef\xbb\xbf"):
        errors.append("UTF8_BOM: pack.mcmeta")
    try:
        json.loads(raw.decode("utf-8"))
        json_count += 1
    except Exception as e:
        errors.append(f"BAD_JSON: pack.mcmeta: {e}")

# 2. Index all existing functions, predicates, tags, item_modifiers
funcs = set()
preds = set()
tags = set()
mods = set()

for ns in os.listdir(DATA_DIR):
    ns_dir = os.path.join(DATA_DIR, ns)
    if not os.path.isdir(ns_dir):
        continue
    for kind, bucket, ext in [
        ("function", funcs, ".mcfunction"),
        ("predicate", preds, ".json"),
        ("item_modifier", mods, ".json"),
    ]:
        base = os.path.join(ns_dir, kind)
        if not os.path.isdir(base):
            continue
        for r, _, files in os.walk(base):
            for f in files:
                if f.endswith(ext):
                    rel = os.path.relpath(os.path.join(r, f), base).replace("\\", "/")[:-len(ext)]
                    bucket.add(f"{ns}:{rel}")
    tbase = os.path.join(ns_dir, "tags")
    if os.path.isdir(tbase):
        for r, _, files in os.walk(tbase):
            for f in files:
                if f.endswith(".json"):
                    rel_full = os.path.relpath(os.path.join(r, f), tbase).replace("\\", "/")[:-5]
                    parts = rel_full.split("/", 1)
                    if len(parts) == 2:
                        tags.add(f"#{ns}:{parts[1]}")

# 3. Validate JSON files & BOM
for r, _, files in os.walk(DATA_DIR):
    for f in files:
        if not f.endswith(".json"):
            continue
        p = os.path.join(r, f)
        rel = os.path.relpath(p, ROOT).replace("\\", "/")
        raw = open(p, "rb").read()
        if raw.startswith(b"\xef\xbb\xbf"):
            errors.append(f"UTF8_BOM: {rel}")
        try:
            obj = json.loads(raw.decode("utf-8"))
            json_count += 1
            if rel == "data/djzc555/tags/entity_type/tall_target.json":
                if obj.get("replace") is not False:
                    errors.append(f"HOST_TAG_OVERRIDE: {rel} must set replace=false")
        except Exception as e:
            errors.append(f"BAD_JSON: {rel}: {e}")

# 4. Validate .mcfunction files (BOM, macro $, function/predicate/tag refs)
fn_re = re.compile(r"\bfunction\s+(#?djzc444_pd:[a-z0-9_/-]+)")
pred_re = re.compile(r"\bpredicate(?:=|\s+)(djzc444_pd:[a-z0-9_/-]+)")
tag_re = re.compile(r"(#djzc444_pd:[a-z0-9_/-]+)")

for r, _, files in os.walk(DATA_DIR):
    for f in files:
        if not f.endswith(".mcfunction"):
            continue
        p = os.path.join(r, f)
        rel = os.path.relpath(p, ROOT).replace("\\", "/")
        raw = open(p, "rb").read()
        if raw.startswith(b"\xef\xbb\xbf"):
            errors.append(f"UTF8_BOM: {rel}")
        text = raw.decode("utf-8")
        mc_count += 1
        # Join backslash-continued lines (MC 1.21.11 multi-line command syntax)
        logical_lines = []
        buf = ""
        start_ln = 1
        for i, line in enumerate(text.splitlines(), 1):
            stripped = line.rstrip()
            if not buf:
                start_ln = i
            if stripped.endswith("\\"):
                buf += stripped[:-1]
            else:
                buf += line
                logical_lines.append((start_ln, buf))
                buf = ""
        if buf:
            logical_lines.append((start_ln, buf))
        for i, line in logical_lines:
            s = line.strip()
            if not s or s.startswith("#"):
                continue
            if s.startswith("$") and "$(" not in s:
                errors.append(f"BAD_MACRO_PREFIX: {rel}:{i}")
            for m in fn_re.findall(s):
                if "$(" in s and f"{m}$(" in s:
                    continue
                if m.startswith("#"):
                    if m not in tags:
                        errors.append(f"MISSING_FUNC_TAG: {rel}:{i}: {m}")
                elif m not in funcs:
                    errors.append(f"MISSING_FUNC: {rel}:{i}: {m}")
            for m in pred_re.findall(s):
                if m not in preds:
                    errors.append(f"MISSING_PRED: {rel}:{i}: {m}")
            for m in tag_re.findall(s):
                if m not in tags:
                    errors.append(f"MISSING_TAG: {rel}:{i}: {m}")

# 5. Verify 12 unique stratagem codes in registry
reg_path = os.path.join(PD_DIR, "function", "stratagem", "registry", "load.mcfunction")
codes = re.findall(r"code:(\d+)", open(reg_path, encoding="utf-8").read())
if len(codes) != 12 or len(set(codes)) != 12:
    errors.append(f"STRATAGEM_CODES_ERROR: {codes}")

# 6. Verify key host-compatibility entrypoints exist
required_funcs = [
    "djzc444_pd:dlc/menu",
    "djzc444_pd:drop/launch",
    "djzc444_pd:stratagem/entries/gas_mines/cloud_burn_mine",
    "djzc444_pd:stratagem/entries/tank_bastion/fire_sam",
    "djzc444_pd:stratagem/api/check_heavy",
]
for rf in required_funcs:
    if rf not in funcs:
        errors.append(f"MISSING_REQUIRED_ENTRYPOINT: {rf}")

print(f"Checked {mc_count} mcfunction files, {json_count} json files, {len(codes)} stratagem codes: {codes}")
print(f"ERRORS: {len(errors)}")
for e in errors[:30]:
    print("  ERROR:", e)
sys.exit(1 if errors else 0)
