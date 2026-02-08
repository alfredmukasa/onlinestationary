@echo off
setlocal

:: Define the protocol and the path to the executable
set "PROTOCOL=io.supabase.flutter"
:: This assumes the standard x64 debug build output location from the windows folder
set "EXE_PATH=%~dp0..\build\windows\x64\runner\Debug\onlinescanner.exe"

if not exist "%EXE_PATH%" (
    echo Executable not found at expected path: "%EXE_PATH%"
    echo Checking alternate path...
    set "EXE_PATH=%~dp0..\build\windows\runner\Debug\onlinescanner.exe"
)

if not exist "%EXE_PATH%" (
    echo Error: Could not find onlinescanner.exe in standard build directories.
    echo Please build the app first using 'flutter run -d windows' or 'flutter build windows'.
    pause
    exit /b 1
)

echo Registering %PROTOCOL% to point to %EXE_PATH%

:: Add registry keys
reg add "HKCU\Software\Classes\%PROTOCOL%" /v "URL Protocol" /d "" /f
if %errorlevel% neq 0 goto :error

reg add "HKCU\Software\Classes\%PROTOCOL%" /ve /d "URL:Online Scanner Auth Protocol" /f
if %errorlevel% neq 0 goto :error

reg add "HKCU\Software\Classes\%PROTOCOL%\shell\open\command" /ve /d "\"%EXE_PATH%\" \"%%1\"" /f
if %errorlevel% neq 0 goto :error

echo.
echo Success! The protocol %PROTOCOL% is registered.
echo Browser redirects to %PROTOCOL%://... will now open your app.
goto :eof

:error
echo.
echo Failed to add registry keys.
pause
exit /b 1
