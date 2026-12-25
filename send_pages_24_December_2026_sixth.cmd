@echo off
rem PART THREE, 24 December 2026: pdf_17. Written by Claude for the owner to run on HOME.
rem   pdf_17  Flash: 811 pages (about 9 to 12 dollars)
rem           Every page of the 305 ProQuest PDFs the owner downloaded on 24 December,
rem           for articles shown with a page of something else, or whose page was
rem           broken or missing.
rem It is checked first (a dry run: nothing is sent); then it waits for a key before
rem sending. Archivault asks for its password at the sending.
rem Close the window at any pause to stop; nothing after that point is done.
cd /d "%~dp0"
rem Python 3.10, which has boto3 (on 21 December the plain "python" was 3.12, without it).
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"

set BUCKET=vubp-image-mls-825428742173-us-east-1-an
set WORK=C:\Users\schoenml\Documents\pages_to_send_24_December_2026_sixth
set INSTR=Transcribe the long s as s. Before each article, put its heading on its own line as [[ARTICLE: heading exactly as printed]]. Mark only printed headings that begin a distinct item. Transcribe the running head and page number as printed, unmarked. If the page opens mid-item with no heading, begin with [[CONTINUED]]. If the page is blank, write only [[BLANK PAGE]]. If it is a plate or illustration, write [[ILLUSTRATION]], then any printed caption. Leave the text otherwise unchanged.
set COMMON=--source-bucket %BUCKET% --profile s3upload --email mark.schoenfield@vanderbilt.edu

echo.
echo === 1. Sign in to AWS: a browser page opens; approve the sign-in there ===
aws sso login --profile s3upload
if errorlevel 1 goto :stopped

echo.
echo === 2. Upload the pages (pdf_17) ===
aws s3 cp "%WORK%\upload pdf_17" s3://%BUCKET%/FromPDF/pdf_17/ --recursive --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
echo Uploaded.

echo.
echo === 3. pdf_17: Flash (checking; nothing is sent) ===
%PY% submit_key_list.py --keys-file pdf_17_keys.txt --title pdf_17 %COMMON% --ledger submitted_jobs_pdf17.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND pdf_17, or close this window to stop.
pause >nul
%PY% submit_key_list.py --keys-file pdf_17_keys.txt --title pdf_17 %COMMON% --ledger submitted_jobs_pdf17.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped

echo.
echo Sent. Tell Claude: it follows it, collects it, and commits the ledger.
pause
goto :eof

:stopped
echo.
echo Stopped at the step above (see its message). Nothing after it was done. Tell Claude.
pause
