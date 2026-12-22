echo off

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"

echo on

nasm -f win64 FibonacciASM.asm -o FibonacciASM.obj
link FibonacciASM.obj /subsystem:console /entry:main kernel32.lib

echo Build complete
pause