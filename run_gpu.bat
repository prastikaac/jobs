@echo off
REM ==============================================================================
REM run_gpu.bat — Quick runner for scraper and pipeline with venv313 (GPU support)
REM Usage:
REM   .\run_gpu.bat
REM   .\run_gpu.bat --site "Työmarkkinatori" --limit 2
REM ==============================================================================

cd /d "%~dp0"

set "PYTHON_EXE=%~dp0venv313\Scripts\python.exe"
if not exist "%PYTHON_EXE%" (
    echo [ERROR] Virtual environment not found at: %PYTHON_EXE%
    echo Falling back to system python...
    set "PYTHON_EXE=python"
)

echo [1/1] Running 5-Step Batched Job Workflow (25 fresh jobs/batch, verified + unified AI)...
"%PYTHON_EXE%" scraper\run_pipeline.py --full-workflow --batch-size 25 --max-batches 1 %*
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Pipeline failed!
    exit /b %ERRORLEVEL%
)

echo.
echo [DONE] 5-Step Workflow completed successfully.
exit 0
