@echo off
rem PART THREE, 31 December 2026: 133 feet of pages whose printer's notice was left out (foot_01), and twelve whole
rem pages sent twice, with the present instruction (redo_25) and the owner's on columns (redo_26);
rem and ten pages whose transcription is one line over and over (redo_27). 167 pictures, about $2.
rem It is checked first (nothing is sent), then waits for a key. Archivault asks for its password. Written by Claude, on HOME.
rem Run again after a stop, it sends only what has not been sent.
cd /d "%~dp0"
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"
set BUCKET=vubp-image-mls-825428742173-us-east-1-an
set WORK2=C:\Users\schoenml\Documents\pages_to_send_31_December_2026
set INSTR=Transcribe the long s as s. Before each article, put its heading on its own line as [[ARTICLE: heading exactly as printed]]. Mark only printed headings that begin a distinct item. Transcribe the running head and page number as printed, unmarked. If the page opens mid-item with no heading, begin with [[CONTINUED]]. If the page is blank, write only [[BLANK PAGE]]. If it is a plate or illustration, write [[ILLUSTRATION]], then any printed caption. Leave the text otherwise unchanged.
set COLUMNS=Read each column to its foot, left to right; never join columns. Before each article, put its heading on its own line as [[ARTICLE: heading exactly as printed]]. Mark only printed headings that begin a distinct item. Keep the running head and page number, unmarked. If the page opens mid-item with no heading, begin with [[CONTINUED]]. If the page is blank, write only [[BLANK PAGE]]. If it is a plate or illustration, write [[ILLUSTRATION]], then any printed caption. Leave other text unchanged.
set COMMON=--source-bucket %BUCKET% --profile s3upload --email mark.schoenfield@vanderbilt.edu

echo === 1. Sign in to AWS: a browser page opens; approve the sign-in there ===
aws sso login --profile s3upload
if errorlevel 1 goto :stopped
echo === 2. Upload the pictures ===
aws s3 sync "%WORK2%\feet" s3://%BUCKET%/FromPDF/foot_01/ --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
echo === 3. Checking; nothing is sent ===
if exist submitted_jobs_foot01.jsonl echo foot_01 has been sent already.
if not exist submitted_jobs_foot01.jsonl %PY% submit_key_list.py --keys-file foot_01_keys.txt --title foot_01 %COMMON% --ledger submitted_jobs_foot01.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
if exist submitted_jobs_redo25.jsonl echo redo_25 has been sent already.
if not exist submitted_jobs_redo25.jsonl %PY% submit_key_list.py --keys-file redo_25_keys.txt --title redo_25 %COMMON% --ledger submitted_jobs_redo25.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
if exist submitted_jobs_redo26.jsonl echo redo_26 has been sent already.
if not exist submitted_jobs_redo26.jsonl %PY% submit_key_list.py --keys-file redo_26_keys.txt --title redo_26 %COMMON% --ledger submitted_jobs_redo26.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%COLUMNS%" --dry-run
if errorlevel 1 goto :stopped
if exist submitted_jobs_redo27.jsonl echo redo_27 has been sent already.
if not exist submitted_jobs_redo27.jsonl %PY% submit_key_list.py --keys-file redo_27_keys.txt --title redo_27 %COMMON% --ledger submitted_jobs_redo27.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND them, or close this window to stop.
pause >nul
if not exist submitted_jobs_foot01.jsonl %PY% submit_key_list.py --keys-file foot_01_keys.txt --title foot_01 %COMMON% --ledger submitted_jobs_foot01.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped
if not exist submitted_jobs_redo25.jsonl %PY% submit_key_list.py --keys-file redo_25_keys.txt --title redo_25 %COMMON% --ledger submitted_jobs_redo25.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped
if not exist submitted_jobs_redo26.jsonl %PY% submit_key_list.py --keys-file redo_26_keys.txt --title redo_26 %COMMON% --ledger submitted_jobs_redo26.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%COLUMNS%"
if errorlevel 1 goto :stopped
if not exist submitted_jobs_redo27.jsonl %PY% submit_key_list.py --keys-file redo_27_keys.txt --title redo_27 %COMMON% --ledger submitted_jobs_redo27.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped
echo Sent. Tell Claude.
pause
goto :eof

:stopped
echo Stopped at the step above (see its message). Nothing after it was done. Tell Claude.
pause
