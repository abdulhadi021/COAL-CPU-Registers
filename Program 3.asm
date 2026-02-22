.model small
.stack 100h
.data
msg1 db 'Enter first number: $'
msg2 db 10,13,'Enter second number: $'
msg3 db 10,13,'Sum is: $'

.code
main proc
    mov ax, @data
    mov ds, ax

    ; First input
    mov ah, 09h
    mov dx, offset msg1
    int 21h

    mov ah, 01h
    int 21h
    sub al, 30h
    mov bl, al

    ; Second input
    mov ah, 09h
    mov dx, offset msg2
    int 21h

    mov ah, 01h
    int 21h
    sub al, 30h
    mov bh, al

    ; Addition
    mov al, bl
    add al, bh
    add al, 30h

    ; Display result
    mov ah, 09h
    mov dx, offset msg3
    int 21h

    mov dl, al
    mov ah, 02h
    int 21h

    mov ah, 4ch
    int 21h

main endp
end main