@echo off
rem Collects what has finished of redo_22, redo_23 and pdf_08 (PART THREE's route of
rem 12 December 2026) into vube\output. Safe to run as often as wanted: a job still
rem being read is left for the next time. Archivault asks for its password three times.
cd /d "%~dp0"
set COMMON=--out-dir output --email mark.schoenfield@vanderbilt.edu

echo === redo_22 (5 jobs, Flash) ===
python collect_jobs.py --ledger submitted_jobs_redo22.jsonl %COMMON%
echo.
echo === redo_23 (1 job, Pro) ===
python collect_jobs.py --ledger submitted_jobs_redo23.jsonl %COMMON%
echo.
echo === pdf_08 (2 jobs, Flash) ===
python collect_jobs.py --ledger submitted_jobs_pdf08.jsonl %COMMON%
echo.
echo === Where the eight jobs stand ===
python -c "import json; [print('  ', r['job_title'], r['status'], r['page_count'], 'pages') for f in ('submitted_jobs_redo22.jsonl','submitted_jobs_redo23.jsonl','submitted_jobs_pdf08.jsonl') for r in map(json.loads, open(f, encoding='utf-8'))]"
echo.
echo Tell Claude what this says. This window stays open until you press a key.
pause >nul
