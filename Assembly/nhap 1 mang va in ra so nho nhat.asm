.model small
.stack 100
.data                  
    no1 db 'so phan tu mang:$'                 
    no2 db 13,10,'nhap mang:$'
    no3 db ' '
    no4 db 13,10,'so be nhat la: $'
    min_val db '9'
    n db ?   
.code
    main proc
        mov ax,@data
        mov ds,ax
        
        lea dx, no1
        mov ah, 9
        int 21h
        
        mov ah, 1
        int 21h
        mov n, al 
        
        lea dx, no2
        mov ah, 9
        int 21h  
        
        input:
        mov ah, 2
        mov dl, no3
        int 21h
        
        mov ah, 1
        int 21h
        cmp min_val, al
        jle continue
        mov min_val, al
        
        continue:
        dec n
        cmp n, '0'     
        je print
        jmp input
        
        print:
        lea dx, no4
        mov ah, 9
        int 21h
        
        mov dl, min_val
        mov ah, 2
        int 21h
             
main endp
end main
