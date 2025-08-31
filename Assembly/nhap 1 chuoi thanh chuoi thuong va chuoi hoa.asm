.model small
.stack 100
.data
    string db 100, ?, 100 dup('$')
    tb1 db 13, 10, 'chuyen sang chuoi in thuong: $'
    tb2 db 13, 10, 'chuyen sang chuoi in hoa: $'
.code
main proc
    mov ax, @data
    mov ds, ax

    lea dx, string
    mov ah, 10
    int 21h

    lea dx, tb1
    mov ah, 9
    int 21h
    call inthuong

    lea dx, tb2
    mov ah, 9
    int 21h
    call inhoa

main endp

inthuong proc
    lea si, string + 2
lap1:
    mov dl, [si]
    cmp dl, 'A'
    jl in1
    cmp dl, 'Z'
    jg in1
    add dl, 32
in1:
    mov ah, 2
    int 21h
    inc si
    cmp byte ptr [si], '$'
    jne lap1
    ret
inthuong endp

inhoa proc
    lea si, string + 2
lap2:
    mov dl, [si]
    cmp dl, 'a'
    jl in2
    cmp dl, 'z'
    jg in2
    sub dl, 32
in2:
    mov ah, 2
    int 21h
    inc si
    cmp byte ptr [si], '$'
    jne lap2
    ret
inhoa endp

end main
