@echo off
rem Collects what has finished of pdf_23, pdf_24 and col_05 (27 December 2026) into vube\output.
rem Safe to run as often as wanted: a job still being read is left for the next time.
rem Archivault asks for its password.
cd /d "%~dp0"
rem Python 3.10, which has boto3 (on 21 December the plain "python" was 3.12, without it).
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"
set COMMON=--out-dir output --email mark.schoenfield@vanderbilt.edu

%PY% collect_jobs.py --ledger submitted_jobs_pdf23.jsonl %COMMON%
%PY% collect_jobs.py --ledger submitted_jobs_pdf24.jsonl %COMMON%
%PY% collect_jobs.py --ledger submitted_jobs_col05.jsonl %COMMON%
echo.
echo Tell Claude what this says. This window stays open until you press a key.
pause >nul
