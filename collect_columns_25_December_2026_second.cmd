@echo off
rem Collects what has finished of col_02, col_03 and col_04 (25 December 2026) into vube\output.
rem Safe to run as often as wanted: a job still being read is left for the next time.
rem Archivault asks for its password.
cd /d "%~dp0"
rem Python 3.10, which has boto3 (on 21 December the plain "python" was 3.12, without it).
set PY="C:\Users\schoenml\AppData\Local\Programs\Python\Python310\python.exe"
set COMMON=--out-dir output --email mark.schoenfield@vanderbilt.edu

echo === col_02 ===
%PY% collect_jobs.py --ledger submitted_jobs_col02.jsonl %COMMON%
echo.
echo === col_03 ===
%PY% collect_jobs.py --ledger submitted_jobs_col03.jsonl %COMMON%
echo.
echo === col_04 ===
%PY% collect_jobs.py --ledger submitted_jobs_col04.jsonl %COMMON%
echo.
echo === Where the jobs stand ===
for %%L in (col02 col03 col04) do %PY% -c "import json,os; f='submitted_jobs_%%L.jsonl'; [print('  ', r['job_title'], r['status'], r['page_count'], 'pages') for r in map(json.loads, open(f, encoding='utf-8'))] if os.path.exists(f) else print('  %%L not sent yet')"
echo.
echo Tell Claude what this says. This window stays open until you press a key.
pause >nul
