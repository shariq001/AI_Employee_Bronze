@echo off
REM AI Employee Bronze Tier - Test Runner (Windows)
REM Automated test execution with detailed reporting

setlocal enabledelayedexpansion

REM Configuration
set VAULT_PATH=AI_Employee_Vault
set TEST_DIR=tests
set TIMESTAMP=%date:~-4%%date:~-10,2%%date:~-7,2%_%time:~0,2%%time:~3,2%%time:~6,2%
set RESULTS_FILE=%VAULT_PATH%\Logs\test_run_%TIMESTAMP%.json

REM Display banner
cls
echo.
echo ======================================================
echo   AI EMPLOYEE BRONZE TIER - TEST RUNNER (Windows)
echo ======================================================
echo.
echo Starting at: %date% %time%
echo.

REM Check Python
echo Checking prerequisites...
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python not found
    echo Please install Python from https://www.python.org/downloads/
    pause
    exit /b 1
)
echo ✓ Python found

REM Check vault directory
if not exist "%VAULT_PATH%" (
    echo ERROR: Vault directory not found: %VAULT_PATH%
    pause
    exit /b 1
)
echo ✓ Vault directory found

REM Check test file
if not exist "%TEST_DIR%\test_bronze_tier.py" (
    echo ERROR: Test file not found: %TEST_DIR%\test_bronze_tier.py
    pause
    exit /b 1
)
echo ✓ Test file found

echo.
echo Running automated tests...
echo.

REM Run automated tests
python "%TEST_DIR%\test_bronze_tier.py" --vault "%VAULT_PATH%"

if errorlevel 1 (
    echo.
    echo ERROR: Tests failed
    pause
    exit /b 1
)

REM Verify vault structure
echo.
echo Verifying vault structure...

for %%F in (Drop Inbox Needs_Action Plans Pending_Approval Approved Rejected Done Logs) do (
    if not exist "%VAULT_PATH%\%%F" (
        echo Creating missing folder: %%F
        mkdir "%VAULT_PATH%\%%F"
    ) else (
        echo ✓ Found: %VAULT_PATH%\%%F
    )
)

REM Count items in folders
echo.
echo Vault contents:
echo.
for %%F in (%VAULT_PATH%\*) do (
    if exist "%%F\*" (
        for /f %%A in ('dir /b "%%F" 2^>nul ^| find /c /v ""') do (
            echo   %%~nF: %%A items
        )
    )
)

REM Create logs directory if needed
if not exist "%VAULT_PATH%\Logs" mkdir "%VAULT_PATH%\Logs"

REM Test file write
echo.
echo Testing file operations...
echo Test content > "%VAULT_PATH%\Drop\test_write.tmp"
if exist "%VAULT_PATH%\Drop\test_write.tmp" (
    echo ✓ Can write to Drop folder
    del "%VAULT_PATH%\Drop\test_write.tmp"
    echo ✓ Can delete from Drop folder
) else (
    echo ERROR: Cannot write to Drop folder
    pause
    exit /b 1
)

REM Summary
echo.
echo ======================================================
echo                  TEST SUMMARY
echo ======================================================
echo.
echo Test run completed at: %date% %time%
echo Vault path: %VAULT_PATH%
echo Test directory: %TEST_DIR%
echo.
echo Results saved to: %VAULT_PATH%\Logs\
echo.
echo Next Steps:
echo   1. Review output above
echo   2. Check vault: dir %VAULT_PATH%\
echo   3. Run system: startup.bat
echo   4. More info: see TESTING_GUIDE.md
echo.

pause
exit /b 0
