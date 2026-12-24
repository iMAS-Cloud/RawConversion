@echo off
rem ============================================================================
rem  iMAS - convert instrument raw files to mzXML for SMART 1 (Basic)
rem  Version 2026-12-17_01
rem
rem  How to use:
rem   1. Install ProteoWizard on your own computer (https://www.proteowizard.org/download.html).
rem   2. Copy this file into the folder that holds your raw files.
rem   3. Double-click this file. The mzXML files are written to the "mzXML" subfolder.
rem   4. Upload the .mzXML files to iMAS and choose "mzXML / mzML format" in Data Import.
rem
rem  Settings: msconvert --32 --mzXML --filter "sortByScanTime" (the same as the conversion built into SMART 1).
rem  Files: Thermo .raw, SCIEX .wiff/.wiff2, Shimadzu .lcd (files);
rem         Agilent/Bruker .d, Waters .raw (folders).
rem ============================================================================
setlocal EnableExtensions EnableDelayedExpansion
set "OPTS=--32 --mzXML --filter "sortByScanTime""
cd /d "%~dp0"

set "MSC="
if exist "%LOCALAPPDATA%\Programs\ProteoWizard\msconvert.exe" set "MSC=%LOCALAPPDATA%\Programs\ProteoWizard\msconvert.exe"
if not defined MSC for /d %%D in ("%ProgramFiles%\ProteoWizard\ProteoWizard*") do if exist "%%~D\msconvert.exe" set "MSC=%%~D\msconvert.exe"
if not defined MSC for /f "delims=" %%P in ('where msconvert.exe 2^>nul') do if not defined MSC set "MSC=%%P"
if not defined MSC (
  echo msconvert.exe was not found.
  echo Please install ProteoWizard first: https://www.proteowizard.org/download.html
  echo.
  pause
  exit /b 1
)

set "OUT=%~dp0mzXML"
set "LOG=%~dp0convert_log.txt"
if not exist "%OUT%" mkdir "%OUT%"
echo msconvert: "%MSC%"
echo Output folder: "%OUT%"
echo.
echo Conversion log %DATE% %TIME% > "%LOG%"
echo msconvert: "%MSC%" >> "%LOG%"
echo options: %OPTS% >> "%LOG%"

set /a N=0, OK=0, FAIL=0
for %%F in (*.raw *.wiff *.wiff2 *.lcd) do if exist "%%~F" if not exist "%%~F\" call :convert "%%~F"
for /d %%F in (*.d *.raw) do call :convert "%%~F"

echo.
if %N%==0 (
  echo No raw files were found in this folder.
  echo No raw files found. >> "%LOG%"
) else (
  echo Finished: %OK% converted, %FAIL% failed. See convert_log.txt for details.
  echo Finished: %OK% converted, %FAIL% failed. >> "%LOG%"
)
echo.
pause
exit /b 0

:convert
set /a N+=1
echo [%N%] %~1
echo. >> "%LOG%"
echo ===== %~1 ===== >> "%LOG%"
"%MSC%" "%~1" %OPTS% -o "%OUT%" >> "%LOG%" 2>&1
if errorlevel 1 (
  set /a FAIL+=1
  echo     FAILED
  echo FAILED >> "%LOG%"
) else (
  set /a OK+=1
  echo     done
)
exit /b 0
