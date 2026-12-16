#!/usr/bin/env bash
# 从官方 unsigned IPA 生成 Apple ID 自签兼容版（去扩展、去 App Group 配置）
# 用法: bash make-id-sign-compat.sh <官方-ios-unsigned.ipa> <输出.ipa>
set -euo pipefail
SRC="${1:?input ipa}"; OUT="${2:?output ipa}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
unzip -q "$SRC" -d "$WORK"
APP="$WORK/Payload/Runner.app"
rm -rf "$APP/PlugIns"
find "$WORK/Payload" -type d -name _CodeSignature -prune -exec rm -rf {} +
python3 - "$APP/Info.plist" <<'PY'
import plistlib, sys
p = sys.argv[1]
with open(p, 'rb') as f:
    head = f.read(8)
    fmt = plistlib.FMT_BINARY if head == b'bplist00' else plistlib.FMT_XML
with open(p, 'rb') as f:
    d = plistlib.load(f)
d.pop('DSHCompanionAccessGroup', None)
with open(p, 'wb') as f:
    plistlib.dump(d, f, fmt=fmt)
PY
( cd "$WORK" && zip -qry - . ) > "$OUT"
echo "wrote $OUT"
