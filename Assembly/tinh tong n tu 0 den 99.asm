.model small
.stack 100
.data
    tb1 db 'nhap so n (1-99): $'
    tb2 db 13, 10, 'tong s(n) = $'
    ket  db 4 dup(?)

.code
main proc
    mov ax, @data
    mov ds, ax

    lea dx, tb1
    mov ah, 9
    int 21h

    mov ah, 1
    int 21h
    sub al, '0'
    mov bl, al

    mov ah, 1
    int 21h
    sub al, '0'
    mov bh, al

    mov al, bl
    mov ah, 0
    mov cl, 10
    mul cl
    add al, bh
    mov ah, 0
    mov bx, ax

    mov ax, bx
    inc ax
    mul bx
    mov cx, ax
    mov ax, cx
    mov dx, 0
    mov bx, 2
    div bx

    mov cx, ax

    mov ax, cx
    xor dx, dx
    mov bx, 1000
    div bx
    add al, '0'
    mov ket[0], al

    mov ax, dx
    xor dx, dx
    mov bx, 100
    div bx
    add al, '0'
    mov ket[1], al

    mov ax, dx
    xor dx, dx
    mov bx, 10
    div bx
    add al, '0'
    mov ket[2], al

    add ah, '0'
    mov ket[3], ah

    lea dx, tb2
    mov ah, 9
    int 21h

    mov cx, 4
    lea si, ket
print_digits:
    mov dl, [si]
    cmp dl, '0'
    jne start_printing
    inc si
    loop print_digits

start_printing:
    mov cx, 4
print_loop:
    mov dl, [si]
    mov ah, 2
    int 21h
    inc si
    loop print_loop

    mov ah, 4ch
    int 21h

main endp
end main
