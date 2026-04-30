; post2b.asm - Ayala
ORG 100h

section .data
    bcd1 db 47h         ; "47"
    bcd2 db 38h         ; "38"
    msgS db "BCD suma (47+38): $"
    msgR db "BCD resta (73-28): $"
    crlf db 0Dh, 0Ah, "$"

section .text
start:
    ; --- SUMA BCD ---
    mov al, [bcd1]
    add al, [bcd2]      ; AL = 7Fh
    daa                 ; AL = 85h
    mov bl, al          ; Guardar resultado
    
    mov ah, 09h
    mov dx, msgS
    int 21h
    call imprimirBCD    ; Imprime "85"

    ; --- RESTA BCD ---
    mov al, 73h
    sub al, 28h
    das                 ; Ajuste tras resta
    mov bl, al
    
    mov ah, 09h
    mov dx, msgR
    int 21h
    call imprimirBCD    ; Imprime "45"

    mov ah, 4Ch
    int 21h

imprimirBCD:
    mov al, bl
    shr al, 4           ; Decenas
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h
    mov al, bl
    and al, 0Fh         ; Unidades
    add al, 30h
    mov dl, al
    int 21h
    mov ah, 09h
    mov dx, crlf
    int 21h
    ret