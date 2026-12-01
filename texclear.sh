#!/usr/bin/env bash
# ============================================================================
# 清理 LaTeX / BibTeX 编译中间文件（安全模式：仅清理明确的 TeX 辅助扩展名，保留 PDF 与用户数据）
# ============================================================================

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
cd "$ROOT"

AUX_PATTERNS=(
  "*.aux"
  "*.bbl"
  "*.bcf"
  "*.blg"
  "*.dvi"
  "*.fdb_latexmk"
  "*.fls"
  "*.hd"
  "*.idx"
  "*.ilg"
  "*.ind"
  "*.loa"
  "*.lof"
  "*.log"
  "*.lot"
  "*.nav"
  "*.out"
  "*.run.xml"
  "*.snm"
  "*.spl"
  "*.synctex"
  "*.synctex(busy)"
  "*.synctex.gz"
  "*.thm"
  "*.toc"
  "*.vrb"
  "*.xdv"
  "*-blx.bib"
  "missfont.log"
)

for pat in "${AUX_PATTERNS[@]}"; do
  find "$ROOT" -maxdepth 2 -type f -name "$pat" -delete 2>/dev/null || true
done

printf 'texclear.sh: 已清理 LaTeX 编译辅助文件。\n'
