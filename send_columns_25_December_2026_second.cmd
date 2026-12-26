@echo off
rem PART THREE, 25 December 2026: three lists in columns. Written by Claude for the owner, on HOME.
rem   col_02  the 80 pictures of col_01 a second time (about $1), to see if two readings agree.
rem           They are at Amazon already, so there is nothing to upload.
rem   col_03  241 pictures (about $3): forty pages of other journals and years, five each.
rem   col_04  all the rest of the Caledonian Mercury of 1798-99, 10,168 pictures ($110-150).
rem Each list is checked first (a dry run: nothing is sent); then it waits for a key before
rem sending. Archivault asks for its password at each sending.
rem The upload for col_04 is large (9 GB) and may take an hour or more. Run again after
rem a stop, it uploads only what is not there yet, and refuses anything already sent.
rem Close the window at any pause to stop; nothing after that point is done.
cd /d "%~dp0"
rem Python 3.10, which has boto3 (on 21 December the plain "python" was 3.12, without it).
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"

set BUCKET=vubp-image-mls-825428742173-us-east-1-an
set WORK=C:\Users\schoenml\Documents\pages_to_send_25_December_2026_columns
set INSTR=Transcribe the long s as s. Before each article, put its heading on its own line as [[ARTICLE: heading exactly as printed]]. Mark only printed headings that begin a distinct item. Transcribe the running head and page number as printed, unmarked. If the page opens mid-item with no heading, begin with [[CONTINUED]]. If the page is blank, write only [[BLANK PAGE]]. If it is a plate or illustration, write [[ILLUSTRATION]], then any printed caption. Leave the text otherwise unchanged.
set COMMON=--source-bucket %BUCKET% --profile s3upload --email mark.schoenfield@vanderbilt.edu

echo.
echo === 1. Sign in to AWS: a browser page opens; approve the sign-in there ===
aws sso login --profile s3upload
if errorlevel 1 goto :stopped

if exist submitted_jobs_col02.jsonl echo col_02 has been sent already: passed over.
if exist submitted_jobs_col02.jsonl goto :after_col02
echo.
echo === 2. col_02: the ten pages a second time (checking; nothing is sent) ===
%PY% submit_key_list.py --keys-file col_02_keys.txt --title col_02 %COMMON% --ledger submitted_jobs_col02.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND col_02, or close this window to stop.
pause >nul
%PY% submit_key_list.py --keys-file col_02_keys.txt --title col_02 %COMMON% --ledger submitted_jobs_col02.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped

:after_col02
if exist submitted_jobs_col03.jsonl echo col_03 has been sent already: passed over.
if exist submitted_jobs_col03.jsonl goto :after_col03
echo.
echo === 3. Upload the pictures (col_03) ===
aws s3 sync "%WORK%\upload col_03" s3://%BUCKET%/FromPDF/col_03/ --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
echo Uploaded.

echo.
echo === 4. col_03: other journals, a test (checking; nothing is sent) ===
%PY% submit_key_list.py --keys-file col_03_keys.txt --title col_03 %COMMON% --ledger submitted_jobs_col03.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND col_03, or close this window to stop.
pause >nul
%PY% submit_key_list.py --keys-file col_03_keys.txt --title col_03 %COMMON% --ledger submitted_jobs_col03.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped

:after_col03
echo.
echo === 5. Upload the pictures (col_04) ===
aws s3 sync "%WORK%\upload col_04" s3://%BUCKET%/FromPDF/col_04/ --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
echo Uploaded.

echo.
echo === 6. col_04: the Caledonian Mercury of 1798-99 (checking; nothing is sent) ===
%PY% submit_key_list.py --keys-file col_04_keys.txt --title col_04 %COMMON% --ledger submitted_jobs_col04.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND col_04, or close this window to stop.
pause >nul
%PY% submit_key_list.py --keys-file col_04_keys.txt --title col_04 %COMMON% --ledger submitted_jobs_col04.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped

echo.
echo All sent. Tell Claude.
pause
goto :eof

:stopped
echo.
echo Stopped at the step above (see its message). Nothing after it was done. Tell Claude.
pause
