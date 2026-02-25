@echo off
setlocal EnableDelayedExpansion

set USER_FILE=.user
set USER_ID=

REM ---- 1. Read userId from .user file if it exists ----
IF EXIST %USER_FILE% (
    for /f "tokens=1,2 delims==" %%A in (%USER_FILE%) do (
        if "%%A"=="userId" (
            set USER_ID=%%B
        )
    )
)

REM ---- 2. If argument is passed, override ----
IF NOT "%1"=="" (
    set USER_ID=%1
)

REM ---- 3. If still empty, ask user ----
IF "%USER_ID%"=="" (
    set /p USER_ID=Enter your email/userId:
)

REM ---- 4. Validate ----
IF "%USER_ID%"=="" (
    echo userId cannot be empty.
    exit /b 1
)

REM ---- 5. Save in key=value format ----
echo userId=%USER_ID% > %USER_FILE%

echo.
echo Running lab for user: %USER_ID%
echo --------------------------------

REM ---- 6. Run Maven Wrapper ----
.\mvnw.cmd -q test -DuserId=%USER_ID%

IF %ERRORLEVEL% EQU 0 (
    echo --------------------------------
    echo Maven finished successfully
) ELSE (
    echo --------------------------------
    echo Maven failed
)

echo.
pause
