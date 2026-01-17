.model small
.stack 100h
.data
    msg1 db '=== FINGERPRINT ACCESS SYSTEM ===$'
    msg2 db 0dh,0ah,'Masukkan Fingerprint ID (1-3): $'
    benar db 0dh,0ah,'AKSES DITERIMA$'
    salah db 0dh,0ah,'AKSES DITOLAK$'
    lock  db 0dh,0ah,'SISTEM TERKUNCI$'

    db_fingerprint db '2'      ; fingerprint valid
    input db ?

    kesempatan db 3

.code
main proc
    mov ax, @data
    mov ds, ax

ulang:
    mov ah, 09h
    lea dx, msg1
    int 21h

    mov ah, 09h
    lea dx, msg2
    int 21h

    mov ah, 01h      ; input 1 karakter
    int 21h
    mov input, al

    mov al, input
    cmp al, db_fingerprint
    je akses_benar

    dec kesempatan
    cmp kesempatan, 0
    je sistem_lock

    mov ah, 09h
    lea dx, salah
    int 21h
    jmp ulang

akses_benar:
    mov ah, 09h
    lea dx, benar
    int 21h
    jmp selesai

sistem_lock:
    mov ah, 09h
    lea dx, lock
    int 21h

selesai:
    mov ah, 4Ch
    int 21h
main endp
end main
