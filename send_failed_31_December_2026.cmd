@echo off
rem PART THREE, 31 December 2026: redo_28, 47 pictures whose transcription failed and which were never sent again
rem (some pages of text, most of them plates). Under $1. It is checked first (nothing is sent), then waits for a key.
rem Archivault asks for its password. Written by Claude, on HOME.
cd /d "%~dp0"
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"
set BUCKET=vubp-image-mls-825428742173-us-east-1-an
set INSTR=Transcribe the long s as s. Before each article, put its heading on its own line as [[ARTICLE: heading exactly as printed]]. Mark only printed headings that begin a distinct item. Transcribe the running head and page number as printed, unmarked. If the page opens mid-item with no heading, begin with [[CONTINUED]]. If the page is blank, write only [[BLANK PAGE]]. If it is a plate or illustration, write [[ILLUSTRATION]], then any printed caption. Leave the text otherwise unchanged.
set COMMON=--source-bucket %BUCKET% --profile s3upload --email mark.schoenfield@vanderbilt.edu

echo === 1. Sign in to AWS: a browser page opens; approve the sign-in there ===
aws sso login --profile s3upload
if errorlevel 1 goto :stopped
echo === 2. Checking; nothing is sent ===
if exist submitted_jobs_redo28.jsonl echo redo_28 has been sent already.
if exist submitted_jobs_redo28.jsonl goto :done
if not exist submitted_jobs_redo28.jsonl %PY% submit_key_list.py --keys-file redo_28_keys.txt --title redo_28 %COMMON% --ledger submitted_jobs_redo28.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND them, or close this window to stop.
pause >nul
if not exist submitted_jobs_redo28.jsonl %PY% submit_key_list.py --keys-file redo_28_keys.txt --title redo_28 %COMMON% --ledger submitted_jobs_redo28.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped
echo Sent. Tell Claude.
:done
pause
goto :eof

:stopped
echo Stopped at the step above (see its message). Nothing after it was done. Tell Claude.
pause
