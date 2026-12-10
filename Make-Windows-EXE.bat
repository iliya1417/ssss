@echo off
chcp 65001 >nul
cd /d "%~dp0"

set CSC=
if exist "%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe" set CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe
if exist "%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe" set CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe

if "%CSC%"=="" (
  echo [ERROR] C# compiler (csc.exe) not found. .NET Framework 4.x is required.
  pause
  exit /b 1
)

echo Building PayrollApp.exe ...
"%CSC%" /nologo /target:winexe /out:PayrollApp.exe /r:System.Windows.Forms.dll PayrollAppLauncher.cs
if errorlevel 1 (
  echo [ERROR] Build failed.
  pause
  exit /b 1
)

echo.
echo Done. PayrollApp.exe was created.
echo Keep PayrollApp.exe next to PayrollApp-Offline.html
pause
