.model small
.stack 100
.data
     string db 100, ?, 100 dup('$')
     loiin db 13,10, 'hien thi la: $'
.code
main proc
     Mov ax, @data
     Mov ds, ax
     
     Lea dx, string
     Mov ah, 10
     Int 21h
     
     Lea dx, loiin
     Mov ah, 9
     Int 21h
     
     Lea dx, string + 2; bit 0 = 100(max), bit 1 = so phan tu nhap tu ban phim, in tu bit 2
     Mov ah, 9
     Int 21h
main endp
end main