@echo off
cl /nologo /O2 /std:c17 /W4 /WX /c abba_bench.c /Fo:abba_bench.obj
if errorlevel 1 exit /b 1
link /nologo abba_bench.obj /OUT:abba_bench.exe
if errorlevel 1 exit /b 1
dumpbin /disasm abba_bench.obj > abba_bench_msvc.asm
if errorlevel 1 exit /b 1
abba_bench.exe
