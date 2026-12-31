@echo off
rem PART THREE, 31 December 2026: redo_29, one batch of 919 pictures in parts of up to 400: pages whose transcription stops
rem partway or may, whole, and their feet; twelve of them a column at a time. About $14. Written by Claude, on HOME.
rem Checked first (nothing is sent), then waits for a key. Archivault asks for its password. If it stops
rem after a part has gone, do not run it again: tell Claude.
cd /d "%~dp0"
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"
set BUCKET=vubp-image-mls-825428742173-us-east-1-an
set WORK2=C:\Users\schoenml\Documents\pages_to_send_31_December_2026\redo_29
set INSTR=Transcribe the long s as s. Before each article, put its heading on its own line as [[ARTICLE: heading exactly as printed]]. Mark only printed headings that begin a distinct item. Transcribe the running head and page number as printed, unmarked. If the page opens mid-item with no heading, begin with [[CONTINUED]]. If the page is blank, write only [[BLANK PAGE]]. If it is a plate or illustration, write [[ILLUSTRATION]], then any printed caption. Leave the text otherwise unchanged.
set COMMON=--source-bucket %BUCKET% --profile s3upload --email mark.schoenfield@vanderbilt.edu
echo === 1. Sign in to AWS: a browser page opens; approve the sign-in there ===
aws sso login --profile s3upload
if errorlevel 1 goto :stopped
echo === 2. Upload the pictures ===
aws s3 sync "%WORK2%\feet" s3://%BUCKET%/FromPDF/redo_29/ --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
aws s3 sync "%WORK2%\columns" s3://%BUCKET%/FromPDF/redo_29/ --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
echo === 3. Checking; nothing is sent ===
%PY% submit_key_list.py --keys-file redo_29_keys.txt --title redo_29 %COMMON% --ledger submitted_jobs_redo29.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND them, or close this window to stop.
pause >nul
%PY% submit_key_list.py --keys-file redo_29_keys.txt --title redo_29 %COMMON% --ledger submitted_jobs_redo29.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped
echo Sent. Tell Claude.
pause
goto :eof

:stopped
echo Stopped at the step above (see its message). Nothing after it was done. Tell Claude.
pause
