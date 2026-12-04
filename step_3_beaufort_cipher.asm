SECTION     .data
    message:      db "HELLO WORLD!", 10
    msgLen:       equ $-message
    keyString:    db "DIANA"
    ksLen:        equ $-keyString

SECTION    .text
    GLOBAL    _start

_start:
    mov       r8, 0
    mov       r9, 0
    
boucle:
    cmp       byte [message+r8], 'A'
    jl        pas_un_char
    cmp       byte [message+r8], 'Z'
    jg        pas_un_char
    mov       al, byte [keyString+r9]
    cmp       r9, ksLen-1
    jne       key_signe_ok
    mov       r9, -1
key_signe_ok:
    inc       r9
    sub       al, [message+r8]
    cmp       al, 0
    jge       signe_ok
    add       al, 26
signe_ok:
    add       al, 'A'
    mov       [message+r8], al
pas_un_char:
    inc       r8
    cmp       r8, msgLen
    jl        boucle

    mov       rax, 1
    mov       rdi, 1
    mov       rsi, message
    mov       rdx, msgLen
    syscall

    mov       rax, 60
    mov       rdi, 0
    syscall