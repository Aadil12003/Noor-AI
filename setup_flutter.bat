@echo off
echo ============================================
echo  Noor AI - Flutter Setup
echo  This will install Flutter automatically
echo ============================================
echo.

:: 1. Download Flutter SDK (using PowerShell which comes built-in on Windows 10/11)
echo [1/3] Downloading Flutter SDK...
powershell -Command "Invoke-WebRequest -Uri 'https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.24.0-stable.zip' -OutFile '%TEMP%\flutter_windows.zip'"

:: 2. Extract to C:\src\flutter
echo [2/3] Extracting to C:\src\flutter...
powershell -Command "Expand-Archive -Path '%TEMP%\flutter_windows.zip' -DestinationPath 'C:\src\'"

:: 3. Add to PATH (current session only)
set PATH=C:\src\flutter\bin;%PATH%

echo [3/3] Verifying Flutter installation...
flutter doctor

echo.
echo ============================================
echo  Done! Flutter is now installed.
echo  Run: cd C:\Users\arath\OneDrive\Project\noor_ai
echo       flutter run
echo ============================================
pause
