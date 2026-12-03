@echo off
setlocal DisableDelayedExpansion
set "VISIO_DOTNET="

if defined DOTNET_ROOT call :find_sdk "%DOTNET_ROOT%\dotnet.exe"
if defined VISIO_DOTNET goto launch

for %%I in (
    "%LOCALAPPDATA%\Microsoft\dotnet\dotnet.exe"
    "%USERPROFILE%\.dotnet\dotnet.exe"
    "%ProgramFiles%\dotnet\dotnet.exe"
) do (
    call :find_sdk "%%~I"
    if defined VISIO_DOTNET goto launch
)

for /f "delims=" %%I in ('where.exe $PATH:dotnet.exe 2^>nul') do (
    call :find_sdk "%%I"
    if defined VISIO_DOTNET goto launch
)

>&2 echo [visio] No .NET SDK with dotnet tool exec was found. Install the .NET 10 SDK or set DOTNET_ROOT to the SDK installation directory.
exit /b 1

:launch
"%VISIO_DOTNET%" tool exec %*
exit /b %errorlevel%

:find_sdk
if not exist "%~1" exit /b 1
"%~1" tool exec --help >nul 2>&1
if "%errorlevel%"=="0" set "VISIO_DOTNET=%~1"
exit /b
