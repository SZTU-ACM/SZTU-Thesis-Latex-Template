#!/usr/bin/env bash
# ============================================================================
# 清理全仓库 LaTeX / BibTeX 编译中间文件（保留已生成的 PDF 文档）
# 用法（在仓库根目录执行）：
#   bash tools/clean.sh
# ============================================================================

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")/.." && pwd)"

find "$ROOT" -type f \
  ! -path "$ROOT/.git/*" \
  ! -path "$ROOT/.vscode/*" \
  \( \
    -name '*.aux' \
    -o -name '*.bbl' \
    -o -name '*.bcf' \
    -o -name '*.blg' \
    -o -name '*.dvi' \
    -o -name '*.fdb_latexmk' \
    -o -name '*.fls' \
    -o -name '*.hd' \
    -o -name '*.idx' \
    -o -name '*.ilg' \
    -o -name '*.ind' \
    -o -name '*.loa' \
    -o -name '*.lof' \
    -o -name '*.log' \
    -o -name '*.lot' \
    -o -name '*.nav' \
    -o -name '*.out' \
    -o -name '*.run.xml' \
    -o -name '*.snm' \
    -o -name '*.spl' \
    -o -name '*.synctex' \
    -o -name '*.synctex(busy)' \
    -o -name '*.synctex.gz' \
    -o -name '*.thm' \
    -o -name '*.tmp' \
    -o -name '*.toc' \
    -o -name '*.vrb' \
    -o -name '*.xdv' \
    -o -name '*-blx.bib' \
    -o -name 'missfont.log' \
  \) -delete

printf 'clean.sh: 已清理全部编译中间文件。\n'
