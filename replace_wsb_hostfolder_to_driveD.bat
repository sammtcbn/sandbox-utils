@echo off
setlocal

REM ============================================================
REM  replace_wsb_hostfolder.bat
REM  Replace <HostFolder>C:\...</HostFolder> with D:\... in all
REM  .wsb files of a folder, for these 4 folders only:
REM    sandbox-utils, win-app-installer, win-app-archives, wsb-share
REM
REM  Usage:
REM    replace_wsb_hostfolder.bat              (folder of this .bat)
REM    replace_wsb_hostfolder.bat "D:\my\wsb"  (specified folder)
REM
REM  Works with both single "\" and double "\\" backslash paths.
REM ============================================================

set "TARGET=%~1"
if "%TARGET%"=="" set "TARGET=%~dp0"
if not exist "%TARGET%\" (
    echo [ERROR] Folder not found: %TARGET%
    pause
    exit /b 1
)

echo Target folder: %TARGET%
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command "$dir = $env:TARGET; $pat = '(?i)(<HostFolder>\s*)C:(\\{1,2})(sandbox-utils|win-app-installer|win-app-archives|wsb-share)(\s*</HostFolder>)'; $enc = New-Object System.Text.UTF8Encoding($false); $n = 0; $files = @(Get-ChildItem -LiteralPath $dir -Filter '*.wsb' -File); if ($files.Count -eq 0) { Write-Host 'No .wsb files found.' }; foreach ($f in $files) { $t = [IO.File]::ReadAllText($f.FullName); $r = [regex]::Replace($t, $pat, '${1}D:${2}${3}${4}'); if ($r -ne $t) { [IO.File]::WriteAllText($f.FullName, $r, $enc); Write-Host ('[UPDATED]   ' + $f.Name); $n++ } else { Write-Host ('[NO CHANGE] ' + $f.Name) } }; Write-Host ''; Write-Host ('Done. ' + $n + ' file(s) updated.')"

echo.
pause
endlocal
