default rel
bits 64

extern GetStdHandle
extern WriteFile
extern ExitProcess

STD_OUTPUT_HANDLE equ -11       ;Get output console screen buffer

section .data
    numbuf      times 20 db 0
    numbuf_end  db 13, 10 

section .bss
    ecrits  resd 1
    hStdout resq 1

section .text
global main
main:
    sub rsp, 40  ;Init stack

    ; HANDLE h = GetStdHandle(STD_OUTPUT_HANDLE);
    mov ecx, STD_OUTPUT_HANDLE
    call GetStdHandle   ;Get terminal handle
    mov  [hStdout], rax

    mov  ecx, 10
    call fib

    lea  r8, [numbuf_end]
    call u64_to_dec

    ; WriteFile(h, msg, msg_len, &ecrits, NULL);
    mov  rdx, r8 ; lpBuffer (avant d'écraser r8 !)
    lea  r8, [rax + 2]              ; chiffres + "\r\n"
    mov  rcx, [hStdout]
    lea  r9, [ecrits]
    mov  qword [rsp+32], 0
    call WriteFile

    ; ExitProcess(0);
    xor ecx, ecx
    call ExitProcess


; int64 fib(int64 n)
; Result in RAX
fib:
    xor rax, rax	;a
    mov rdx, 1  	;b
    .fib_loop:
        lea r8, [rax + rdx]
        mov rax, rdx
        mov rdx, r8
        dec rcx
        jne .fib_loop
    .done:
        ret

;Convert int64 to ASCII
;   Entry : RAX decimal value & R8 ending adress of letter area
;   Result : R8 first letter adress & RAX number of letters
u64_to_dec:
    mov  r9, r8
    mov  r10d, 10
    .loop:
        xor  edx, edx   ;Conversion to ASCII
        div  r10
        add  dl, '0'
        dec  r8         ;Write from right to left
        mov  [r8], dl
        test rax, rax
        jnz  .loop
        mov  rax, r9    ;Get number of letters (end - start)
        sub  rax, r8
        ret