#!/usr/bin/env bash
# ============================================================================
# 一键生成本地 VS Code（LaTeX Workshop）工作区配置
# 说明：
#   生成的 .vscode/ 目录已在 .gitignore 中忽略，不会污染 Git 工作区状态。
#   若本地已存在 .vscode/settings.json，将自动备份为 settings.json.bak。
# 用法：
#   bash tools/setup-vscode.sh
# ============================================================================

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")/.." && pwd)"
VSCODE_DIR="$ROOT/.vscode"
mkdir -p "$VSCODE_DIR"

if [[ -f "$VSCODE_DIR/settings.json" ]]; then
  cp "$VSCODE_DIR/settings.json" "$VSCODE_DIR/settings.json.bak"
  printf '已将原有配置备份至 .vscode/settings.json.bak\n'
fi

cat >"$VSCODE_DIR/extensions.json" <<'EOF'
{
  "recommendations": [
    "James-Yu.latex-workshop"
  ]
}
EOF

cat >"$VSCODE_DIR/settings.json" <<'EOF'
{
  "latex-workshop.latex.autoBuild.run": "onSave",
  "latex-workshop.latex.recipe.default": "latexmk (xelatex)",
  "latex-workshop.latex.recipes": [
    {
      "name": "latexmk (xelatex)",
      "tools": ["latexmk-xelatex"]
    },
    {
      "name": "xelatex -> bibtex -> xelatex*2",
      "tools": ["xelatex", "bibtex", "xelatex", "xelatex"]
    }
  ],
  "latex-workshop.latex.tools": [
    {
      "name": "latexmk-xelatex",
      "command": "latexmk",
      "args": [
        "-xelatex",
        "-synctex=1",
        "-interaction=nonstopmode",
        "-file-line-error",
        "%DOC%"
      ],
      "env": {
        "MKTEXTFM": "0",
        "MKTEXMF": "0",
        "TEXINPUTS": "../../template//:../template//:./template//:",
        "BSTINPUTS": "../../template//:../template//:./template//:"
      }
    },
    {
      "name": "xelatex",
      "command": "xelatex",
      "args": [
        "-synctex=1",
        "-interaction=nonstopmode",
        "-file-line-error",
        "%DOC%"
      ],
      "env": {
        "MKTEXTFM": "0",
        "MKTEXMF": "0",
        "TEXINPUTS": "../../template//:../template//:./template//:",
        "BSTINPUTS": "../../template//:../template//:./template//:"
      }
    },
    {
      "name": "bibtex",
      "command": "bibtex",
      "args": ["%DOCFILE%"],
      "env": {
        "BSTINPUTS": "../../template//:../template//:./template//:"
      }
    }
  ],
  "latex-workshop.view.pdf.viewer": "tab"
}
EOF

printf 'setup-vscode.sh: 已在本地生成 .vscode/settings.json 与 .vscode/extensions.json。\n'
