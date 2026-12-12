@echo off
rem PART THREE's route of 12 December 2026: the pages to transcribe again, and the
rem pages cropped from the drives' PDFs. Written by Claude for the owner to run on HOME.
rem   redo_22  route a, Flash: images on the drive never sent again
rem   redo_23  route a, Pro: images sent again before and still unread
rem   pdf_08   route b, Flash: pages cropped from the drives' PDFs (uploaded first)
rem Each list is checked first (a dry run: nothing is sent); then it waits for a key
rem before sending. Archivault asks for its password at each sending.
rem Close the window at any pause to stop; nothing after that point is done.
cd /d "%~dp0"

set BUCKET=vubp-image-mls-825428742173-us-east-1-an
set UPLOAD=C:\Users\schoenml\Dropbox\British Periodicals OCR article assembly\reports\Across all sets\Pages to get, 12 December 2026\upload
set INSTR=Transcribe the long s as s. Before each article, put its heading on its own line as [[ARTICLE: heading exactly as printed]]. Mark only printed headings that begin a distinct item. Transcribe the running head and page number as printed, unmarked. If the page opens mid-item with no heading, begin with [[CONTINUED]]. If the page is blank, write only [[BLANK PAGE]]. If it is a plate or illustration, write [[ILLUSTRATION]], then any printed caption. Leave the text otherwise unchanged.
set COMMON=--source-bucket %BUCKET% --profile s3upload --email mark.schoenfield@vanderbilt.edu

echo.
echo === 1. Sign in to AWS: a browser page opens; approve the sign-in there ===
aws sso login --profile s3upload
if errorlevel 1 goto :stopped

echo.
echo === 2. Upload the pages cropped from the drives' PDFs (pdf_08) ===
aws s3 cp "%UPLOAD%" s3://%BUCKET%/FromPDF/pages_to_get_12_December_2026/ --recursive --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
echo Uploaded.

echo.
echo === 3. redo_22: route a, Flash (checking; nothing is sent) ===
python submit_key_list.py --keys-file redo_22_keys.txt --title redo_22 %COMMON% --ledger submitted_jobs_redo22.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND redo_22, or close this window to stop.
pause >nul
python submit_key_list.py --keys-file redo_22_keys.txt --title redo_22 %COMMON% --ledger submitted_jobs_redo22.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped

echo.
echo === 4. redo_23: route a, Pro (checking; nothing is sent) ===
python submit_key_list.py --keys-file redo_23_keys.txt --title redo_23 %COMMON% --ledger submitted_jobs_redo23.jsonl --transcription-model gemini-3.1-pro-preview --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND redo_23, or close this window to stop.
pause >nul
python submit_key_list.py --keys-file redo_23_keys.txt --title redo_23 %COMMON% --ledger submitted_jobs_redo23.jsonl --transcription-model gemini-3.1-pro-preview --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped

echo.
echo === 5. pdf_08: route b, Flash (checking; nothing is sent) ===
python submit_key_list.py --keys-file pdf_08_keys.txt --title pdf_08 %COMMON% --ledger submitted_jobs_pdf08.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND pdf_08, or close this window to stop.
pause >nul
python submit_key_list.py --keys-file pdf_08_keys.txt --title pdf_08 %COMMON% --ledger submitted_jobs_pdf08.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped

echo.
echo All three sent. Tell Claude: it follows them, collects them, and commits the ledgers.
pause
goto :eof

:stopped
echo.
echo Stopped at the step above (see its message). Nothing after it was done. Tell Claude.
pause
