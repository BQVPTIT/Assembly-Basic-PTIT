.model small 
.stack 100 
.data 
    muoi dw 10 
    TB db 13,10,'KET QUA LA: $'  
.code 
main proc 
    mov ax,@data 
    mov ds,ax   
     
    mov ah,1 
    int 21h   
    sub al,'0'  
    mov cx,0   
    mov cl,al  
     
    lea dx,TB 
    mov ah,9 
    int 21h       
                 ;5!=120
    mov ax,1 
    mov bx,1
       
    giaithua:  
    Mul bx  
    inc bx  
    cmp bx,cx   
    jle giaithua 
    mov cx,0
     
    push_char:  
    mov dx,0 
    div muoi   
    add dx,'0'  
    push dx
    inc cx 
    cmp ax,0 
    jne push_char
     
    Hienthi:  
    pop dx  
    mov ah,2 
    int 21h 
    Loop HienThi               
      
main endp 
end main