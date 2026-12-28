@echo off
rem PART THREE, 28 December 2026: pdf_29, 116 pages of 32 articles (about $1 to $2). Written by Claude for the owner, on HOME.
rem   The pages left of 32 ProQuest PDFs in hand, of which only some were sent in pdf_26 to pdf_28.
rem It is checked first (nothing is sent), then waits for a key. Archivault asks for its password.
cd /d "%~dp0"
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"
set BUCKET=vubp-image-mls-825428742173-us-east-1-an
set WORK2=C:\Users\schoenml\Documents\pages_to_send_28_December_2026
set INSTR=Transcribe the long s as s. Before each article, put its heading on its own line as [[ARTICLE: heading exactly as printed]]. Mark only printed headings that begin a distinct item. Transcribe the running head and page number as printed, unmarked. If the page opens mid-item with no heading, begin with [[CONTINUED]]. If the page is blank, write only [[BLANK PAGE]]. If it is a plate or illustration, write [[ILLUSTRATION]], then any printed caption. Leave the text otherwise unchanged.
set COMMON=--source-bucket %BUCKET% --profile s3upload --email mark.schoenfield@vanderbilt.edu

if exist submitted_jobs_pdf29.jsonl echo pdf_29 has been sent already.
if exist submitted_jobs_pdf29.jsonl goto :done
echo === 1. Sign in to AWS: a browser page opens; approve the sign-in there ===
aws sso login --profile s3upload
if errorlevel 1 goto :stopped
echo === 2. Upload the pictures ===
aws s3 sync "%WORK2%\upload pdf_29" s3://%BUCKET%/FromPDF/pdf_29/ --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
echo === 3. Checking; nothing is sent ===
%PY% submit_key_list.py --keys-file pdf_29_keys.txt --title pdf_29 %COMMON% --ledger submitted_jobs_pdf29.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND pdf_29, or close this window to stop.
pause >nul
%PY% submit_key_list.py --keys-file pdf_29_keys.txt --title pdf_29 %COMMON% --ledger submitted_jobs_pdf29.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped
echo Sent. Tell Claude.
:done
pause
goto :eof

:stopped
echo Stopped at the step above (see its message). Nothing after it was done. Tell Claude.
pause
