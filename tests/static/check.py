#!/usr/bin/env python3
"""Offline repository validation. Does NOT establish AOSP build correctness."""
from pathlib import Path
import json
import subprocess
import sys
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
errors = []

def check(condition, message):
    if not condition:
        errors.append(message)

products = {
    'cf_arm64': 'atlas_cf_arm64_only_phone',
    'cf_x86_64': 'atlas_cf_x86_64_only_phone',
    'gsi_arm64': 'atlas_gsi_arm64',
}
for short, product in products.items():
    p = ROOT / f'atlas/products/{product}.mk'
    r = ROOT / f'device/atlas/{short}/AndroidProducts.mk'
    check(p.is_file(), f'Missing product: {p}')
    check(r.is_file(), f'Missing registration: {r}')
    if p.is_file():
        check(f'PRODUCT_NAME := {product}' in p.read_text(), f'Product name mismatch: {p}')
    if r.is_file():
        check(product in r.read_text(), f'Product not registered: {r}')

core = ROOT / 'atlas/products/atlas_core.mk'
check(core.is_file(), 'Missing shared product layer')
if core.is_file():
    # Strip comments before enforcing policy: warnings in comments are not violations.
    statements = '\n'.join(x.split('#', 1)[0] for x in core.read_text().splitlines())
    for forbidden in ('TARGET_COPY_OUT_VENDOR','PRODUCT_VENDOR_PROPERTIES','BOARD_',
                      'device/google/cuttlefish','TARGET_ARCH','TARGET_BOARD_PLATFORM'):
        check(forbidden not in statements, f'Hardware-specific token in shared core: {forbidden}')

for p in (ROOT / 'atlas/products').glob('atlas_*.mk'):
    if p.name.startswith('atlas_gsi'):
        statements = '\n'.join(x.split('#', 1)[0] for x in p.read_text().splitlines())
        check('device/google/cuttlefish' not in statements, 'GSI inherits Cuttlefish')

for p in (ROOT / 'tools').glob('*.sh'):
    result = subprocess.run(['bash', '-n', str(p)], capture_output=True, text=True)
    check(result.returncode == 0, f'Shell syntax: {p.name}: {result.stderr.strip()}')

for p in ROOT.rglob('*.json'):
    if '.git' not in p.parts:
        try: json.loads(p.read_text())
        except Exception as exc: errors.append(f'Invalid JSON {p}: {exc}')
for p in ROOT.rglob('*.xml'):
    try: ET.parse(p)
    except Exception as exc: errors.append(f'Invalid XML {p}: {exc}')

for p in ROOT.rglob('*'):
    if p.is_file() and '.git' not in p.parts:
        if p.suffix.lower() in {'.md','.mk','.json','.xml','.sh','.py','.yml','.yaml','.txt'}:
            text = p.read_text(errors='ignore').lower()
            check('device/google/' not in text or p.suffix != '.mk' or 'gsi' not in p.name, f'GSI contains hardware dependency: {p}')

if errors:
    for error in errors: print(f'FAIL: {error}')
    sys.exit(1)
print(f'Offline checks PASS ({len(products)} product definitions).')
print('AOSP build graph, image compilation, virtual boot, and physical device compatibility: NOT VERIFIED.')
