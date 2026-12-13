@echo off
setlocal
set "CLAUDE_DESKTOP_CLI="
for /f "delims=" %%I in ('%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "%LOCALAPPDATA%\Claude-Modal\Find-ClaudeCode.ps1"') do set "CLAUDE_DESKTOP_CLI=%%I"
if not defined CLAUDE_DESKTOP_CLI exit /b 1
"%CLAUDE_DESKTOP_CLI%" --settings "%LOCALAPPDATA%\Claude-Modal\Code.Modal.json" %*
exit /b %errorlevel%