.model small
.stack 100
.data 
    tb db 13,10, 'Ket qua la: $'
.code 
main proc
        mov ax, @data
        mov ds, ax 
        
        mov si, 150
        xor bx, bx
    lap:
        add bx, si 
        dec si
        cmp si, 0
        jne lap
          
        lea dx, tb  
        mov ah, 9
        int 21h
        
        mov ax, bx  
        mov bx, 10
        xor si,si
        
    lap1: 
        xor dx, dx
        div bx
        push dx
        inc si
        cmp ax, 0
        jne lap1
    lap2:
        pop dx 
        add dx, '0'
        mov ah, 2
        int 21h
        dec si
        cmp si, 0
        jne lap2:   

main endp
end main