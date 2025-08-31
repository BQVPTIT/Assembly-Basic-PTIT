.model small                                                           
.stack 100
.data
    tb1 db 'nhap so n (0-9): $'
    tb2 db 13, 10, 'tong s(n) = $'
    ket db 2 dup(?)       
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
    mov bl, al ; bl = n        

    mov al, bl ; al = n         
    add al, 1; al = al + 1 = n + 1          
    mul bl   ;(al + 1) * al          
    mov bl, 2
    div bl   ; al(al + 1) / 2          

    mov ah, 0         
    mov bl, 10
    div bl             

    add al, '0'
    mov ket[0], al     
    add ah, '0'
    mov ket[1], ah     

    lea dx, tb2
    mov ah, 9
    int 21h

    mov ah, 2
    mov dl, ket[0]
    int 21h
    
    mov ah, 2
    mov dl, ket[1]
    int 21h

main endp
end main
