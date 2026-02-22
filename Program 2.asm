.model small
.stack 100h
.data
msg1 db 'Enter a number: $'
msg2 db 10,13,'You entered: $'

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Display first message
    mov ah, 09h
    mov dx, offset msg1
    int 21h

    ; Take input from user
    mov ah, 01h
    int 21h
    mov bl, al

    ; Display second message
    mov ah, 09h
    mov dx, offset msg2
    int 21h

    ; Display the entered character
    mov dl, bl
    mov ah, 02h
    int 21h

    mov ah, 4ch
    int 21h

main endp
end main