@echo off
rem Collects what has finished of pdf_09 and pdf_10 (15 December 2026) into vube\output.
rem Safe to run as often as wanted: a job still being read is left for the next time.
rem Archivault asks for its password twice.
cd /d "%~dp0"
set COMMON=--out-dir output --email mark.schoenfield@vanderbilt.edu

echo === pdf_09 (Flash) ===
python collect_jobs.py --ledger submitted_jobs_pdf09.jsonl %COMMON%
echo.
echo === pdf_10 (Flash) ===
python collect_jobs.py --ledger submitted_jobs_pdf10.jsonl %COMMON%
echo.
echo === Where the jobs stand ===
python -c "import json; [print('  ', r['job_title'], r['status'], r['page_count'], 'pages') for f in ('submitted_jobs_pdf09.jsonl','submitted_jobs_pdf10.jsonl') for r in map(json.loads, open(f, encoding='utf-8'))]"
echo.
echo Tell Claude what this says. This window stays open until you press a key.
pause >nul
