#!/usr/bin/env bash
# ============================================================================
# 打包上传 Overleaf 在线平台所需的精简源码压缩包（强制启用 ZIP UTF-8 文件名标志位）
# 用法：
#   bash tools/pack-overleaf.sh
# 输出：
#   仓库根目录下的 SZTU-Thesis-Overleaf.zip
# ============================================================================

set -euo pipefail

TOOLS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
ROOT="$(cd "$TOOLS_DIR/.." && pwd)"
OUT_ZIP="$ROOT/SZTU-Thesis-Overleaf.zip"

bash "$TOOLS_DIR/clean.sh" >/dev/null
rm -f "$OUT_ZIP"

cd "$ROOT"
if command -v python3 >/dev/null 2>&1; then
  python3 - "$OUT_ZIP" <<'PY'
import sys, zipfile
from pathlib import Path

out = Path(sys.argv[1])
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as zf:
    for item in ["README.md", "LICENSE", "template", "本科", "研究生"]:
        p = Path(item)
        files = [p] if p.is_file() else sorted(x for x in p.rglob("*") if x.is_file())
        for f in files:
            rel = f.as_posix()
            if rel.endswith("/main.pdf") or rel.startswith("template/official_documents/") or "/preview_" in rel:
                continue
            zf.write(f, rel)
PY
elif command -v zip >/dev/null 2>&1; then
  zip -qr -UN=UTF8 "$OUT_ZIP" README.md LICENSE template 本科 研究生 \
    -x '*/main.pdf' 'template/official_documents/*' 'template/assets/preview_*.jpg'
else
  printf 'pack-overleaf.sh: 未找到 python3 或 zip，无法生成压缩包。\n' >&2
  exit 1
fi

printf 'pack-overleaf.sh: 已生成精简上传包 %s\n' "$OUT_ZIP"
