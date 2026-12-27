@echo off
rem PART THREE, 27 December 2026: pdf_23 (four pages), pdf_24 (327 pages, about $4) and col_05 (nine pictures). Written by Claude for the owner, on HOME.
rem   One page of the Examiner, 30 June 1839, p. 411, in six pieces, read only in part before;
rem   and the three pieces of col_04 (Caledonian Mercury) whose reading broke off partway.
rem It is checked first (nothing is sent), then waits for a key. Archivault asks for its password.
cd /d "%~dp0"
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"
set BUCKET=vubp-image-mls-825428742173-us-east-1-an
set WORK=C:\Users\schoenml\Documents\pages_to_send_26_December_2026_columns
set WORK2=C:\Users\schoenml\Documents\pages_to_send_27_December_2026
set INSTR=Transcribe the long s as s. Before each article, put its heading on its own line as [[ARTICLE: heading exactly as printed]]. Mark only printed headings that begin a distinct item. Transcribe the running head and page number as printed, unmarked. If the page opens mid-item with no heading, begin with [[CONTINUED]]. If the page is blank, write only [[BLANK PAGE]]. If it is a plate or illustration, write [[ILLUSTRATION]], then any printed caption. Leave the text otherwise unchanged.
set COMMON=--source-bucket %BUCKET% --profile s3upload --email mark.schoenfield@vanderbilt.edu

if exist submitted_jobs_pdf23.jsonl echo pdf_23 has been sent already.
if exist submitted_jobs_pdf23.jsonl goto :done
echo === 1. Sign in to AWS: a browser page opens; approve the sign-in there ===
aws sso login --profile s3upload
if errorlevel 1 goto :stopped
echo === 2. Upload the pictures ===
aws s3 sync "%WORK2%\upload pdf_23" s3://%BUCKET%/FromPDF/pdf_23/ --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
echo === 3. Checking; nothing is sent ===
%PY% submit_key_list.py --keys-file pdf_23_keys.txt --title pdf_23 %COMMON% --ledger submitted_jobs_pdf23.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND pdf_23, or close this window to stop.
pause >nul
%PY% submit_key_list.py --keys-file pdf_23_keys.txt --title pdf_23 %COMMON% --ledger submitted_jobs_pdf23.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped
if exist submitted_jobs_pdf24.jsonl echo pdf_24 has been sent already.
if exist submitted_jobs_pdf24.jsonl goto :col05
echo === 2. Upload the pictures ===
aws s3 sync "%WORK2%\upload pdf_24" s3://%BUCKET%/FromPDF/pdf_24/ --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
echo === 3. Checking; nothing is sent ===
%PY% submit_key_list.py --keys-file pdf_24_keys.txt --title pdf_24 %COMMON% --ledger submitted_jobs_pdf24.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND pdf_24, or close this window to stop.
pause >nul
%PY% submit_key_list.py --keys-file pdf_24_keys.txt --title pdf_24 %COMMON% --ledger submitted_jobs_pdf24.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped
:col05
if exist submitted_jobs_col05.jsonl echo col_05 has been sent already.
if exist submitted_jobs_col05.jsonl goto :sent
echo === 2. Upload the pictures ===
aws s3 sync "%WORK%\upload col_05" s3://%BUCKET%/FromPDF/col_05/ --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
echo === 3. Checking; nothing is sent ===
%PY% submit_key_list.py --keys-file col_05_keys.txt --title col_05 %COMMON% --ledger submitted_jobs_col05.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND col_05, or close this window to stop.
pause >nul
%PY% submit_key_list.py --keys-file col_05_keys.txt --title col_05 %COMMON% --ledger submitted_jobs_col05.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped
:sent
echo Sent. Tell Claude.
:done
pause
goto :eof

:stopped
echo Stopped at the step above (see its message). Nothing after it was done. Tell Claude.
pause
