.model small
.stack 100h
.data
    tb1 db 'Nhap so thu nhat: $'
    tb2 db 13, 10, 'Nhap so thu hai: $'
    res db 13, 10, 'So lon hon la: $'

.code
main proc
    mov ax, @data
    mov ds, ax

    lea dx, tb1
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h
    mov bl, al

    lea dx, tb2
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h
    mov bh, al

    lea dx, res
    mov ah, 09h
    int 21h

    mov al, bh
    cmp bl, bh
    ja  print_bl
    jmp print_result

print_bl:
    mov al, bl

print_result:
    mov dl, al
    mov ah, 02h
    int 21h
    sub al, '0'
main endp
end main      