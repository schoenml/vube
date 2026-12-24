@echo off
rem PART THREE, 24 December 2026: redo_24. Written by Claude for the owner to run on HOME.
rem   redo_24  Flash: 59 pages (about 80 cents)
rem            Pages whose transcription lost whole columns (the Examiner of 1838-39, the
rem            Calcutta Journal, the Caledonian Mercury and others), read again from our
rem            own pictures, already in the storage: nothing to upload.
rem It is checked first (a dry run: nothing is sent); then it waits for a key before
rem sending. Archivault asks for its password at the sending.
rem Close the window at any pause to stop; nothing after that point is done.
cd /d "%~dp0"
rem Python 3.10, which has boto3 (on 21 December the plain "python" was 3.12, without it).
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"

set BUCKET=vubp-image-mls-825428742173-us-east-1-an
set INSTR=Transcribe the long s as s. Before each article, put its heading on its own line as [[ARTICLE: heading exactly as printed]]. Mark only printed headings that begin a distinct item. Transcribe the running head and page number as printed, unmarked. If the page opens mid-item with no heading, begin with [[CONTINUED]]. If the page is blank, write only [[BLANK PAGE]]. If it is a plate or illustration, write [[ILLUSTRATION]], then any printed caption. Leave the text otherwise unchanged.
set COMMON=--source-bucket %BUCKET% --profile s3upload --email mark.schoenfield@vanderbilt.edu

echo.
echo === 1. Sign in to AWS: a browser page opens; approve the sign-in there ===
aws sso login --profile s3upload
if errorlevel 1 goto :stopped

echo.
echo === 2. redo_24: Flash (checking; nothing is sent) ===
%PY% submit_key_list.py --keys-file redo_24_keys.txt --title redo_24 %COMMON% --ledger submitted_jobs_redo24.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND redo_24, or close this window to stop.
pause >nul
%PY% submit_key_list.py --keys-file redo_24_keys.txt --title redo_24 %COMMON% --ledger submitted_jobs_redo24.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped

echo.
echo Sent. Tell Claude: it follows it, collects it, and commits the ledger.
pause
goto :eof

:stopped
echo.
echo Stopped at the step above (see its message). Nothing after it was done. Tell Claude.
pause
