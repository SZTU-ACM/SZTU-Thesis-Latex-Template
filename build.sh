#!/usr/bin/env bash
# ============================================================================
# 深圳技术大学本科毕业论文（设计）LaTeX 模板编译脚本
# 用法：
#   bash build.sh                    # 增量编译生成 sztuthesis_main.pdf（优先使用 latexmk）
#   bash build.sh --clean            # 先清理辅助文件再全量重编译
#   bash build.sh --coverimg         # 编译后将第 1 页导出为 images/cover.jpg
#   bash build.sh --clean --coverimg # 组合执行全量重编译并更新封面预览图
# ============================================================================

set -euo pipefail

export MKTEXTFM=0
export MKTEXMF=0

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
cd "$ROOT"

MAIN_TEX="sztuthesis_main.tex"
MAIN_BASE="sztuthesis_main"

need_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    printf 'build.sh: 未检测到命令 "%s"。请先安装 TeX Live / MacTeX 并将其加入 PATH。\n' "$1" >&2
    exit 1
  fi
}

run_xelatex() {
  xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error "$MAIN_TEX"
}

export_cover_jpg() {
  local pdf="./${MAIN_BASE}.pdf"
  local out="./images/cover.jpg"
  local body_out="./images/preview_body.jpg"
  if [[ ! -f "$pdf" ]]; then
    printf 'build.sh: 未找到 %s，跳过预览图导出。\n' "$pdf" >&2
    return 1
  fi
  mkdir -p "./images"
  if command -v pdftoppm >/dev/null 2>&1; then
    pdftoppm -jpeg -jpegopt quality=92 -singlefile -r 220 -f 1 -l 1 "$pdf" "./images/cover"
    pdftoppm -jpeg -jpegopt quality=92 -singlefile -r 220 -f 6 -l 6 "$pdf" "./images/preview_body"
  elif command -v gs >/dev/null 2>&1; then
    gs -q -dSAFER -dBATCH -dNOPAUSE -sDEVICE=jpeg -r220 -dJPEGQ=92 \
      -dFirstPage=1 -dLastPage=1 -sOutputFile="$out" "$pdf"
    gs -q -dSAFER -dBATCH -dNOPAUSE -sDEVICE=jpeg -r220 -dJPEGQ=92 \
      -dFirstPage=6 -dLastPage=6 -sOutputFile="$body_out" "$pdf"
  else
    printf 'build.sh: 导出预览图需安装 pdftoppm（poppler-utils）或 gs（ghostscript）。\n' >&2
    return 1
  fi
  printf 'build.sh: 已更新预览图 → %s, %s\n' "$out" "$body_out"
}

DO_CLEAN=0
DO_COVERIMG=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --clean|-c)
      DO_CLEAN=1
      ;;
    --coverimg)
      DO_COVERIMG=1
      ;;
    --help|-h)
      sed -n '2,9p' "$0"
      exit 0
      ;;
    *)
      printf '未知参数: %s\n用法: bash build.sh [--clean] [--coverimg]\n' "$1" >&2
      exit 2
      ;;
  esac
  shift
done

if [[ "$DO_CLEAN" -eq 1 ]]; then
  bash "$ROOT/texclear.sh"
fi

if command -v latexmk >/dev/null 2>&1; then
  latexmk -xelatex "$MAIN_TEX"
else
  need_cmd xelatex
  need_cmd bibtex
  run_xelatex
  bibtex "$MAIN_BASE"
  run_xelatex
  run_xelatex
  if grep -q 'Rerun to get' "${MAIN_BASE}.log" 2>/dev/null; then
    run_xelatex
  fi
fi

printf 'build.sh: 编译完成 → %s/%s.pdf\n' "$ROOT" "$MAIN_BASE"

if [[ "$DO_COVERIMG" -eq 1 ]]; then
  export_cover_jpg
fi
