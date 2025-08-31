.model small
.stack 100
.data
     so1 db 'nhap vao so thu nhat: $'
     so2 db 13,10, 'nhap vao so thu hai: $'
     so3 db 13,10, 'nhap vao so thu ba: $'
     solonnhat db 13,10, 'so lon nhat la: $'
.code
main proc
     mov ax, @data
     mov ds, ax
     
     lea dx, so1
     mov ah, 9
     int 21h
     
     mov ah, 1
     int 21h
     mov bl, al
     
     lea dx, so2
     mov ah, 9
     int 21h
     
     mov ah, 1
     int 21h
     mov bh, al
     
     lea dx, so3
     mov ah, 9
     int 21h
     
     mov ah, 1
     int 21h
     mov cl, al
     
     lea dx, solonnhat
     mov ah, 9
     int 21h
     
     mov al, bl
     cmp bh, al
     ja ktra_bh
     cmp cl, al
     ja ktra_cl
     jmp print_kq
     
ktra_bh:
     mov al, bh
     cmp cl, al
     ja ktra_cl
     jmp print_kq
     
ktra_cl:
     mov al, cl
     
print_kq:
     mov dl, al
     mov ah, 2
     int 21h
     
main endp
end main
