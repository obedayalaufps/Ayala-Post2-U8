; post2.asm - Ayala
ORG 100h

section .data
    ; A = 0001FFFFh (131071), B = 00010001h (65537)
    aLo dw 0FFFFh
    aHi dw 0001h
    bLo dw 0001h
    bHi dw 0001h
    msgSuma  db "Suma OK: 0003:0000", 0Dh, 0Ah, "$"
    msgResta db "Resta OK: 0001:FFFF", 0Dh, 0Ah, "$"

section .text
start:
    ; --- SUMA 32 BITS ---
    mov ax, [aLo]
    mov dx, [aHi]
    add ax, [bLo]       ; FFFF + 0001 = 0000 (CF=1)
    adc dx, [bHi]       ; 0001 + 0001 + 1 = 0003
    
    ; Verificar Suma
    cmp ax, 0000h
    jne .resta
    cmp dx, 0003h
    jne .resta
    mov ah, 09h
    mov dx, msgSuma
    int 21h

.resta:
    ; --- RESTA 32 BITS ---
    ; Restamos B (00010001h) del resultado previo (00030000h)
    mov ax, 0000h       ; Parte baja resultado suma
    mov dx, 0003h       ; Parte alta resultado suma
    sub ax, [bLo]       ; 0000 - 0001 = FFFF (CF=1/Borrow)
    sbb dx, [bHi]       ; 0003 - 0001 - 1 = 0001
    
    ; Verificar Resta
    cmp ax, 0FFFFh
    jne .fin
    cmp dx, 0001h
    jne .fin
    mov ah, 09h
    mov dx, msgResta
    int 21h

.fin:
    mov ah, 4Ch
    int 21h