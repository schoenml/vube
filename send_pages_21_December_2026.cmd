@echo off
rem PART THREE, 21 December 2026: pdf_11. Written by Claude for the owner to run on HOME.
rem   pdf_11  Flash: 936 pages
rem           894 the rest of the 242 ProQuest PDFs that hold pdf_06's and pdf_08's articles,
rem               sent whole (the owner, 15 December: "redo the entire pdfs for these"),
rem               the 224 downloaded 15-21 December among them
rem            40 the 23 articles whose own drive PDF reads cleanly, sent whole (the owner,
rem               21 December: "redo the entire pdf, rather than just the missing page")
rem             2 the London Review pp. 331 and 337 of 3698107, drawn again
rem It is checked first (a dry run: nothing is sent); then it waits for a key before
rem sending. Archivault asks for its password at the sending.
rem Close the window at any pause to stop; nothing after that point is done.
cd /d "%~dp0"
rem Python 3.10, which has boto3 (on 21 December the plain "python" was 3.12, without it).
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"

set BUCKET=vubp-image-mls-825428742173-us-east-1-an
set WORK=C:\Users\schoenml\Documents\pages_to_send_21_December_2026
set INSTR=Transcribe the long s as s. Before each article, put its heading on its own line as [[ARTICLE: heading exactly as printed]]. Mark only printed headings that begin a distinct item. Transcribe the running head and page number as printed, unmarked. If the page opens mid-item with no heading, begin with [[CONTINUED]]. If the page is blank, write only [[BLANK PAGE]]. If it is a plate or illustration, write [[ILLUSTRATION]], then any printed caption. Leave the text otherwise unchanged.
set COMMON=--source-bucket %BUCKET% --profile s3upload --email mark.schoenfield@vanderbilt.edu

echo.
echo === 1. Sign in to AWS: a browser page opens; approve the sign-in there ===
aws sso login --profile s3upload
if errorlevel 1 goto :stopped

echo.
echo === 2. Upload the pages (pdf_11) ===
aws s3 cp "%WORK%\upload pdf_11" s3://%BUCKET%/FromPDF/pdf_11/ --recursive --profile s3upload --only-show-errors
if errorlevel 1 goto :stopped
echo Uploaded.

echo.
echo === 3. pdf_11: Flash (checking; nothing is sent) ===
%PY% submit_key_list.py --keys-file pdf_11_keys.txt --title pdf_11 %COMMON% --ledger submitted_jobs_pdf11.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%" --dry-run
if errorlevel 1 goto :stopped
echo Press a key to SEND pdf_11, or close this window to stop.
pause >nul
%PY% submit_key_list.py --keys-file pdf_11_keys.txt --title pdf_11 %COMMON% --ledger submitted_jobs_pdf11.jsonl --transcription-model gemini-3.8-flash --transcription-instructions "%INSTR%"
if errorlevel 1 goto :stopped

echo.
echo Sent. Tell Claude: it follows it, collects it, and commits the ledger.
pause
goto :eof

:stopped
echo.
echo Stopped at the step above (see its message). Nothing after it was done. Tell Claude.
pause
