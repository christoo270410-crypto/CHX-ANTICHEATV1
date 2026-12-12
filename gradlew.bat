@echo off
setlocal
set "GRADLE_VERSION=8.9"
set "GRADLE_HOME=%USERPROFILE%\.gradle\chx-gradle\gradle-%GRADLE_VERSION%"
set "GRADLE_ZIP=%USERPROFILE%\.gradle\chx-gradle\gradle-%GRADLE_VERSION%-bin.zip"
if not exist "%GRADLE_HOME%\bin\gradle.bat" (
  echo [CHX] Gradle %GRADLE_VERSION% belum tersedia. Mengunduh Gradle resmi...
  if not exist "%USERPROFILE%\.gradle\chx-gradle" mkdir "%USERPROFILE%\.gradle\chx-gradle"
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue'; Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip' -OutFile '%GRADLE_ZIP%'"
  if errorlevel 1 (
    echo GAGAL: Tidak dapat mengunduh Gradle. Periksa koneksi internet.
    exit /b 1
  )
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '%GRADLE_ZIP%' -DestinationPath '%USERPROFILE%\.gradle\chx-gradle' -Force"
  if errorlevel 1 (
    echo GAGAL: Tidak dapat mengekstrak Gradle.
    exit /b 1
  )
)
call "%GRADLE_HOME%\bin\gradle.bat" %*
exit /b %ERRORLEVEL%
