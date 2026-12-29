@echo off
setlocal
cd /d "%~dp0" || exit /b 1
set "CSC=%SystemRoot%\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
if not exist "%CSC%" set "CSC=%SystemRoot%\Microsoft.NET\Framework\v4.0.30319\csc.exe"
if not exist "%CSC%" exit /b 1
if not exist "dist\windows" mkdir "dist\windows"
node -p "process.execPath" > "dist\windows\node-path" || exit /b 1
copy /y browser.cjs "dist\windows\" >nul || exit /b 1
copy /y LICENSE "dist\windows\" >nul || exit /b 1
xcopy "node_modules\playwright-core" "dist\windows\node_modules\playwright-core\" /E /I /Y /Q || exit /b 1
"%CSC%" /nologo /target:winexe /reference:System.Windows.Forms.dll /out:"dist\windows\Independent Chrome.exe" Launcher.cs || exit /b 1
echo Built dist\windows\Independent Chrome.exe
