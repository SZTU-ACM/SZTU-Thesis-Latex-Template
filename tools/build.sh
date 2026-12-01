#!/usr/bin/env bash
# ============================================================================
# 深圳技术大学学位论文与毕业设计全流程模板编译脚本（macOS / Linux / Git Bash）
# 用法（在仓库根目录执行）：
#   bash tools/build.sh                # 依次编译 本科/01 至 13 全部文档
#   bash tools/build.sh 05             # 仅编译匹配序号或名称的文档（如 01、05、开题、论文）
#   bash tools/build.sh --clean        # 先清理中间文件，再编译全部文档
#   bash tools/build.sh --clean 05     # 清理并仅重编译指定文档
# ============================================================================

set -euo pipefail

export MKTEXTFM=0
export MKTEXMF=0

TOOLS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
ROOT="$(cd "$TOOLS_DIR/.." && pwd)"
export TEXINPUTS="$ROOT/template//:${TEXINPUTS:-}"
export BSTINPUTS="$ROOT/template//:${BSTINPUTS:-}"
cd "$ROOT"

DO_CLEAN=0
FILTERS=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --clean|-c)
      DO_CLEAN=1
      ;;
    --help|-h)
      sed -n '2,8p' "$0"
      exit 0
      ;;
    *)
      FILTERS+=("$1")
      ;;
  esac
  shift
done

if [[ "$DO_CLEAN" -eq 1 ]]; then
  bash "$TOOLS_DIR/clean.sh"
fi

build_one_dir() {
  local dir="$1"
  local rel="${dir#"$ROOT/"}"
  printf '>>> 编译 %s ...\n' "$rel"
  (
    cd "$dir"
    if command -v latexmk >/dev/null 2>&1; then
      latexmk -xelatex -silent main.tex
    else
      xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error main.tex >/dev/null
      if [[ -f references.bib ]]; then
        bibtex main >/dev/null
        xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error main.tex >/dev/null
      fi
      xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error main.tex >/dev/null
    fi
  )
}

MATCHED=0
for dir in "$ROOT"/本科/[0-9][0-9]-*; do
  [[ -d "$dir" && -f "$dir/main.tex" ]] || continue
  base="$(basename "$dir")"
  if [[ "${#FILTERS[@]}" -gt 0 ]]; then
    hit=0
    for f in "${FILTERS[@]}"; do
      if [[ "$base" == *"$f"* ]]; then
        hit=1
        break
      fi
    done
    [[ "$hit" -eq 1 ]] || continue
  fi
  MATCHED=$((MATCHED + 1))
  build_one_dir "$dir"
done

if [[ "$MATCHED" -eq 0 ]]; then
  printf 'build.sh: 未找到匹配 "%s" 的文档目录。\n' "${FILTERS[*]}" >&2
  exit 2
fi

printf 'build.sh: 全部 %d 份文档编译完成。\n' "$MATCHED"
