@echo off
rem Collects what has finished of redo_24 (24 December 2026) into vube\output.
rem Safe to run as often as wanted: a job still being read is left for the next time.
rem Archivault asks for its password.
cd /d "%~dp0"
rem Python 3.10, which has boto3 (on 21 December the plain "python" was 3.12, without it).
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"
set COMMON=--out-dir output --email mark.schoenfield@vanderbilt.edu

echo === redo_24 (Flash) ===
%PY% collect_jobs.py --ledger submitted_jobs_redo24.jsonl %COMMON%
echo.
echo === Where the jobs stand ===
%PY% -c "import json; [print('  ', r['job_title'], r['status'], r['page_count'], 'pages') for r in map(json.loads, open('submitted_jobs_redo24.jsonl', encoding='utf-8'))]"
echo.
echo Tell Claude what this says. This window stays open until you press a key.
pause >nul
