@echo off
cl /nologo /O2 /std:c17 /W4 abba_bench.c /Fe:abba_bench.exe
if errorlevel 1 exit /b 1
abba_bench.exe
