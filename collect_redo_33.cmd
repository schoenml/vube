@echo off
rem Collects redo_33, every part, into vube\output. Safe to run as often as wanted. Archivault asks for its password.
cd /d "%~dp0"
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"
%PY% collect_jobs.py --ledger submitted_jobs_redo33.jsonl --out-dir output --email mark.schoenfield@vanderbilt.edu
echo Tell Claude what this says.
pause
