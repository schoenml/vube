@echo off
rem Collects foot_01, redo_25, redo_26 and redo_27 (31 December 2026) into vube\output. Safe to run as often as wanted.
rem Archivault asks for its password.
cd /d "%~dp0"
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"
set COMMON=--out-dir output --email mark.schoenfield@vanderbilt.edu
%PY% collect_jobs.py --ledger submitted_jobs_foot01.jsonl %COMMON%
%PY% collect_jobs.py --ledger submitted_jobs_redo25.jsonl %COMMON%
%PY% collect_jobs.py --ledger submitted_jobs_redo26.jsonl %COMMON%
%PY% collect_jobs.py --ledger submitted_jobs_redo27.jsonl %COMMON%
if exist submitted_jobs_redo28.jsonl %PY% collect_jobs.py --ledger submitted_jobs_redo28.jsonl %COMMON%
echo Tell Claude what this says.
pause
