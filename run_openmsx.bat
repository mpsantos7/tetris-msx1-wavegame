@echo off
setlocal
set "ROM=%~dp0emul\rom\tetris1.rom"
if not exist "%ROM%" (
  echo ROM nao encontrada: %ROM%
  echo Rode build.bat antes.
  exit /b 1
)
set "OMSX="
if exist "%MSXGL_PATH%\tools\openMSX\openmsx.exe" set "OMSX=%MSXGL_PATH%\tools\openMSX\openmsx.exe"
if not defined OMSX if exist "C:\Program Files\openMSX\openmsx.exe" set "OMSX=C:\Program Files\openMSX\openmsx.exe"
if not defined OMSX if exist "%ProgramFiles(x86)%\openMSX\openmsx.exe" set "OMSX=%ProgramFiles(x86)%\openMSX\openmsx.exe"
if not defined OMSX (
  where openmsx.exe >nul 2>&1 && set "OMSX=openmsx.exe"
)
if not defined OMSX (
  echo openMSX nao encontrado.
  exit /b 1
)
echo Usando: %OMSX%
echo ROM:    %ROM%
"%OMSX%" -machine C-BIOS_MSX1 -cart "%ROM%"
endlocal
