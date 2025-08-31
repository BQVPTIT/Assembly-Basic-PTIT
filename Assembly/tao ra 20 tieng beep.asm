.model small
.stack 100
.data

.code
main proc
    
    Mov ax, @data
    Mov ds, ax

    Mov CX, 20
    
BEEP_LOOP:
    Mov ah, 2        
    Mov al, 7         
    Int 21h          
    Loop BEEP_LOOP    

main endp
end main