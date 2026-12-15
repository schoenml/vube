@echo off
rem PART THREE, 15 December 2026: the pages from the PDFs downloaded since 12 December,
rem and from the Internet Archive and HathiTrust. Written by Claude for the owner to run on HOME.
rem   pdf_09  Flash: 1,688 pages cropped from the owner's ProQuest PDFs: 1,370 the pages wanted,
rem           and 318 the rest of the 153 PDFs that hold pdf_06's articles (sound where pdf_06 was not)
rem   pdf_10  Flash: 33 pages, 28 of the London Review (Internet Archive), 5 of the
rem           Westminster Review, June 1840 (HathiTrust)
rem Each list is checked first (a dry run: nothing is sent); then it waits for a key
rem before sending. Archivault asks for its password at each sending.
rem Close the window at any pause to stop; nothing after that point is done.
cd /d "%~dp0"

set BUCKET=vubp-image-mls-825428742173-us-east-1-an
set WORK=C:\Users\schoenml\Documents\pages_to_send_15_December_2026
set INSTR=Transcribe the long s as s. Before each article, put its heading on its own line as [[ARTICLE: heading exactly as printed]]. Mark only printed headings that begin a distinct item. Transcribe the running head and page number as printed, unmarked. If the page opens mid-item with no heading, begin with [[CONTINUED]]. If the page is blank, write only [[BLANK PAGE]]. If it is a plate or illustration, write [[ILLUSTRATION]], then any printed caption. Leave the text otherwise unchanged.
set COMMON=--source-bucket %BUCKET% --profile s3upload --email mark.schoenfield@vanderbilt.edu

echo.
echo === 1. Sign in to AWS: a browser page opens; approve the sign-in there ===
aws sso login --profile s3upload
if errorlevel 1 goto :stopped

echo.
echo === 2. Upload the pages (pdf_09, then pdf_10) ===
aws s3 cp "%WORK%\upload pdf_09" s3://%BUCKET%/FromPDF/pdf_09/ --recursive --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
aws s3 cp "%WORK%\upload pdf_10" s3://%BUCKET%/FromPDF/pdf_10/ --recursive --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
echo Uploaded.

echo.
echo === 3. pdf_09: Flash (checking; nothing is sent) ===
python submit_key_list.py --keys-file pdf_09_keys.txt --title pdf_09 %COMMON% --ledger submitted_jobs_pdf09.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND pdf_09, or close this window to stop.
pause >nul
python submit_key_list.py --keys-file pdf_09_keys.txt --title pdf_09 %COMMON% --ledger submitted_jobs_pdf09.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped

echo.
echo === 4. pdf_10: Flash (checking; nothing is sent) ===
python submit_key_list.py --keys-file pdf_10_keys.txt --title pdf_10 %COMMON% --ledger submitted_jobs_pdf10.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND pdf_10, or close this window to stop.
pause >nul
python submit_key_list.py --keys-file pdf_10_keys.txt --title pdf_10 %COMMON% --ledger submitted_jobs_pdf10.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped

echo.
echo Both sent. Tell Claude: it follows them, collects them, and commits the ledgers.
pause
goto :eof

:stopped
echo.
echo Stopped at the step above (see its message). Nothing after it was done. Tell Claude.
pause
