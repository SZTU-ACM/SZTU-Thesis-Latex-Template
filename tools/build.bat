@echo off
setlocal EnableDelayedExpansion
chcp 65001 >nul

rem ==========================================================================
rem SZTU-Thesis Windows Build Script (CMD / PowerShell)
rem Usage:
rem   tools\build.bat                Compile all undergraduate documents (01-14)
rem   tools\build.bat 05             Compile matching document folder (e.g. 05)
rem   tools\build.bat --clean 05     Clean auxiliary files then compile
rem ==========================================================================

set "MKTEXTFM=0"
set "MKTEXMF=0"

for %%I in ("%~dp0..") do set "ROOT=%%~fI"
set "TEXINPUTS=%ROOT%\template//;%TEXINPUTS%"
set "BSTINPUTS=%ROOT%\template//;%BSTINPUTS%"

set "DO_CLEAN=0"
set "FILTER="

:parse_args
if "%~1"=="" goto after_args
if /I "%~1"=="--clean" (
  set "DO_CLEAN=1"
  shift
  goto parse_args
)
if /I "%~1"=="-c" (
  set "DO_CLEAN=1"
  shift
  goto parse_args
)
set "FILTER=%~1"
shift
goto parse_args

:after_args
if "%DO_CLEAN%"=="1" call "%~dp0clean.bat"

where xelatex >nul 2>nul
if errorlevel 1 (
  echo [ERROR] 未检测到 xelatex，请先安装 TeX Live 并将其加入系统 PATH。
  exit /b 1
)

set "HAS_LATEXMK=0"
where latexmk >nul 2>nul
if not errorlevel 1 (
  where perl >nul 2>nul
  if not errorlevel 1 set "HAS_LATEXMK=1"
)

set /a MATCHED=0
for /d %%D in ("%ROOT%\本科\*") do (
  if exist "%%~fD\main.tex" (
    set "NAME=%%~nxD"
    set "DO_THIS=0"
    if "%FILTER%"=="" (
      set "DO_THIS=1"
    ) else (
      echo !NAME! | findstr /I /C:"%FILTER%" >nul && set "DO_THIS=1"
    )
    if "!DO_THIS!"=="1" (
      set /a MATCHED+=1
      echo ^>^>^> 编译 本科\!NAME! ...
      pushd "%%~fD"
      if "!HAS_LATEXMK!"=="1" (
        latexmk -xelatex -silent main.tex
        if errorlevel 1 ( popd & exit /b 1 )
      ) else (
        xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error main.tex >nul
        if errorlevel 1 ( popd & exit /b 1 )
        if exist "references.bib" (
          bibtex main >nul
          if errorlevel 1 ( popd & exit /b 1 )
          xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error main.tex >nul
          if errorlevel 1 ( popd & exit /b 1 )
        )
        xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error main.tex >nul
        if errorlevel 1 ( popd & exit /b 1 )
      )
      popd
    )
  )
)

if !MATCHED! EQU 0 (
  echo build.bat: 未找到匹配 "%FILTER%" 的文档目录。
  exit /b 2
)

echo build.bat: 全部 !MATCHED! 份文档编译完成。
endlocal
