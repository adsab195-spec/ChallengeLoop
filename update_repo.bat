@echo off
setlocal
 title Update GitHub repo - ChallengeLoop
set "REPO_URL="
set "SRC=%~dp0"
set "WORK=%TEMP%\challengeloop_%RANDOM%_%RANDOM%"
where git >nul 2>nul
if errorlevel 1 set "PATH=%ProgramFiles%\Git\cmd;%PATH%"
where git >nul 2>nul
if errorlevel 1 goto fail
if not exist "%SRC%pubspec.yaml" goto fail
if not exist "%SRC%lib\main.dart" goto fail
if not exist "%SRC%.github\workflows\build.yml" goto fail
if not defined REPO_URL set /p "REPO_URL=Enter your ChallengeLoop GitHub repository URL: "
if not defined REPO_URL goto fail
git clone "%REPO_URL%" "%WORK%" || goto fail
for %%D in (lib scripts .github) do (
 robocopy "%SRC%%%D" "%WORK%\%%D" /E /XD __pycache__ /NFL /NDL /NJH /NJS /NP
 if errorlevel 8 goto fail
)
for %%F in (pubspec.yaml README.md update_repo.bat .gitignore) do (
 copy /Y "%SRC%%%F" "%WORK%\%%F" >nul || goto fail
)
pushd "%WORK%" || goto fail
git add -- lib scripts .github pubspec.yaml README.md update_repo.bat .gitignore || goto fail
git diff --cached --quiet
if errorlevel 1 (
 git commit -m "Update ChallengeLoop source" || goto fail
 git push origin HEAD || goto fail
) else (
 echo No changes to push.
)
popd
rmdir /s /q "%WORK%"
echo Success. Open GitHub Actions to see your APK build.
pause
exit /b 0
:fail
echo Update failed. Check Git installation, repository URL and sign-in.
echo Temporary working folder, if created: %WORK%
pause
exit /b 1
