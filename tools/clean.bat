@echo off
setlocal
chcp 65001 >nul

rem ==========================================================================
rem Clean all LaTeX / BibTeX auxiliary files across the repository (keep PDFs)
rem Usage: tools\clean.bat
rem ==========================================================================

for %%I in ("%~dp0..") do set "ROOT=%%~fI"
pushd "%ROOT%"

for %%E in (aux bbl bcf blg dvi fdb_latexmk fls hd idx ilg ind loa lof log lot nav out snm spl synctex thm tmp toc vrb xdv) do (
  del /s /q "*.%%E" >nul 2>nul
)
del /s /q "*.run.xml" "*.synctex.gz" "*-blx.bib" "missfont.log" >nul 2>nul

popd
echo clean.bat: 已清理全部编译中间文件。
endlocal
