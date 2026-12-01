@echo off
setlocal
chcp 65001 >nul

rem ==========================================================================
rem Create clean source zip for Overleaf upload (SZTU-Thesis-Overleaf.zip)
rem Usage: tools\pack-overleaf.bat
rem ==========================================================================

for %%I in ("%~dp0..") do set "ROOT=%%~fI"
set "OUT_ZIP=%ROOT%\SZTU-Thesis-Overleaf.zip"

call "%~dp0clean.bat" >nul
if exist "%OUT_ZIP%" del /q "%OUT_ZIP%"

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$root = '%ROOT%'; $out = '%OUT_ZIP%';" ^
  "Add-Type -AssemblyName System.IO.Compression.FileSystem;" ^
  "$za = [System.IO.Compression.ZipFile]::Open($out, 'Create');" ^
  "foreach ($item in @('README.md','LICENSE','template','本科','研究生')) {" ^
  "  $full = Join-Path $root $item;" ^
  "  if (Test-Path $full -PathType Leaf) { $files = @(Get-Item $full) }" ^
  "  else { $files = Get-ChildItem -Path $full -Recurse -File }" ^
  "  foreach ($f in $files) {" ^
  "    $rel = $f.FullName.Substring($root.Length + 1).Replace('\','/');" ^
  "    if ($rel.EndsWith('/main.pdf') -or $rel.StartsWith('template/official_documents/') -or $rel.Contains('/preview_')) { continue }" ^
  "    [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($za, $f.FullName, $rel) | Out-Null" ^
  "  }" ^
  "};" ^
  "$za.Dispose()"

if errorlevel 1 (
  echo [ERROR] 生成压缩包失败。
  exit /b 1
)

echo pack-overleaf.bat: 已生成精简上传包 %OUT_ZIP%
endlocal
