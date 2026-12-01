@echo off
rem Minimal Maven Wrapper: downloads Maven on first run, then delegates to it.
setlocal
set "MAVEN_VERSION=3.9.11"
set "DIST_DIR=%USERPROFILE%\.m2\wrapper\dists\apache-maven-%MAVEN_VERSION%"
set "MVN_HOME=%DIST_DIR%\apache-maven-%MAVEN_VERSION%"
set "URL=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/%MAVEN_VERSION%/apache-maven-%MAVEN_VERSION%-bin.zip"

if not exist "%MVN_HOME%\bin\mvn.cmd" (
  echo Downloading Maven %MAVEN_VERSION%...
  if not exist "%DIST_DIR%" mkdir "%DIST_DIR%"
  powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%URL%' -OutFile '%DIST_DIR%\maven.zip'; Expand-Archive -Path '%DIST_DIR%\maven.zip' -DestinationPath '%DIST_DIR%' -Force; Remove-Item '%DIST_DIR%\maven.zip'"
  if errorlevel 1 exit /b 1
)

call "%MVN_HOME%\bin\mvn.cmd" %*
exit /b %ERRORLEVEL%
