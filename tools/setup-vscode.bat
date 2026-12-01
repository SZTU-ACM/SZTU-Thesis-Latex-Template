@echo off
setlocal
chcp 65001 >nul

rem ==========================================================================
rem Generate local .vscode configuration for VS Code + LaTeX Workshop
rem Note: .vscode/ is listed in .gitignore so local edits never dirty Git.
rem Usage: tools\setup-vscode.bat
rem ==========================================================================

for %%I in ("%~dp0..") do set "ROOT=%%~fI"
set "VSCODE_DIR=%ROOT%\.vscode"
if not exist "%VSCODE_DIR%" mkdir "%VSCODE_DIR%"

if exist "%VSCODE_DIR%\settings.json" (
  copy /y "%VSCODE_DIR%\settings.json" "%VSCODE_DIR%\settings.json.bak" >nul
  echo 已将原有配置备份至 .vscode\settings.json.bak
)

(
  echo {
  echo   "recommendations": [
  echo     "James-Yu.latex-workshop"
  echo   ]
  echo }
) > "%VSCODE_DIR%\extensions.json"

(
  echo {
  echo   "latex-workshop.latex.autoBuild.run": "onSave",
  echo   "latex-workshop.latex.recipe.default": "latexmk (xelatex)",
  echo   "latex-workshop.latex.recipes": [
  echo     {
  echo       "name": "latexmk (xelatex)",
  echo       "tools": ["latexmk-xelatex"]
  echo     },
  echo     {
  echo       "name": "xelatex -> bibtex -> xelatex*2",
  echo       "tools": ["xelatex", "bibtex", "xelatex", "xelatex"]
  echo     }
  echo   ],
  echo   "latex-workshop.latex.tools": [
  echo     {
  echo       "name": "latexmk-xelatex",
  echo       "command": "latexmk",
  echo       "args": [
  echo         "-xelatex",
  echo         "-synctex=1",
  echo         "-interaction=nonstopmode",
  echo         "-file-line-error",
  echo         "%%DOC%%"
  echo       ],
  echo       "env": {
  echo         "MKTEXTFM": "0",
  echo         "MKTEXMF": "0",
  echo         "TEXINPUTS": "../../template//;../template//;./template//;",
  echo         "BSTINPUTS": "../../template//;../template//;./template//;"
  echo       }
  echo     },
  echo     {
  echo       "name": "xelatex",
  echo       "command": "xelatex",
  echo       "args": [
  echo         "-synctex=1",
  echo         "-interaction=nonstopmode",
  echo         "-file-line-error",
  echo         "%%DOC%%"
  echo       ],
  echo       "env": {
  echo         "MKTEXTFM": "0",
  echo         "MKTEXMF": "0",
  echo         "TEXINPUTS": "../../template//;../template//;./template//;",
  echo         "BSTINPUTS": "../../template//;../template//;./template//;"
  echo       }
  echo     },
  echo     {
  echo       "name": "bibtex",
  echo       "command": "bibtex",
  echo       "args": ["%%DOCFILE%%"],
  echo       "env": {
  echo         "BSTINPUTS": "../../template//;../template//;./template//;"
  echo       }
  echo     }
  echo   ],
  echo   "latex-workshop.view.pdf.viewer": "tab"
  echo }
) > "%VSCODE_DIR%\settings.json"

echo setup-vscode.bat: 已在本地生成 .vscode\settings.json 与 .vscode\extensions.json。
endlocal
