.model small
.stack 100
.data
     loichao db 'xin moi nhap: $'
     kytu db ?, '$'
     daudongxuongdong db 13, 10, '$'
     loiin db 'hien thi la: $'
.code
main proc
     Mov ax, @data
     Mov ds, ax
     
     Lea dx, loichao
     Mov ah, 9
     Int 21h
     
     Mov ah, 1
     Int 21h
     Add al, -32    
     Mov kytu, al
     
     Lea dx, daudongxuongdong
     Mov ah, 9
     Int 21h
     
     Lea dx, loiin
     Mov ah, 9
     Int 21h
     
     Mov ah, 2
     Mov dl, kytu
     Int 21h
              
main endp
end main
