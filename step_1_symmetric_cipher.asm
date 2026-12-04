SECTION     .data
    message:  db "HELLO", 10
    msgLen:   equ $-message

SECTION    .text
    GLOBAL    _start

_start:
    mov       rax, 1                  ; system call for write
    mov       rdi, 1                  ; file handle 1 is stdout
    mov       rsi, message            ; address of string to output
    mov       rdx, msgLen             ; number of bytes
    syscall                           ; invoke operating system to do the write

    mov       rax, 60
    mov       rdi, 0
    syscall