@echo off
rem Collects col_05 (26 December 2026) into vube\output. Safe to run as often as wanted.
rem Archivault asks for its password.
cd /d "%~dp0"
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"
set COMMON=--out-dir output --email mark.schoenfield@vanderbilt.edu
%PY% collect_jobs.py --ledger submitted_jobs_col05.jsonl %COMMON%
echo Tell Claude what this says.
pause
