; repite_mensaje.asm
; Compilar con: nasm -f win32 repite_mensaje.asm && gcc repite_mensaje.obj -o repite_mensaje.exe

section .data
    mensaje db 'Uso: repite_mensaje <mensaje>', 0Ah, 0

section .text
    global main
    extern GetStdHandle, WriteFile, ExitProcess

STD_OUTPUT_HANDLE equ -11

main:
    ; argc está en rcx, argv en rdx (Windows x64 ABI)
    cmp rcx, 2
    jl mostrar_uso

    ; argv[1] = [rdx+8]
    mov r8, [rdx+8]

    ; Calcular longitud del mensaje
    mov rax, r8
    call strlen
    mov r9, rax ; longitud

    ; Obtener handle de salida estándar
    mov ecx, STD_OUTPUT_HANDLE
    call GetStdHandle
    mov rbx, rax ; handle

    ; Escribir mensaje
    mov rcx, rbx        ; HANDLE
    mov rdx, r8         ; LPCVOID buffer
    mov r8, r9          ; DWORD nBytes
    lea r9, [rsp-8]     ; LPDWORD lpWritten
    mov qword [rsp-8], 0
    mov qword [rsp-16], 0 ; LPOVERLAPPED
    call WriteFile

    ; Salir
    mov ecx, 0
    call ExitProcess

mostrar_uso:
    ; Mostrar mensaje de uso
    mov rcx, STD_OUTPUT_HANDLE
    call GetStdHandle
    mov rbx, rax
    mov rcx, rbx
    mov rdx, mensaje
    mov r8d, 29
    lea r9, [rsp-8]
    mov qword [rsp-8], 0
    mov qword [rsp-16], 0
    call WriteFile
    mov ecx, 0
    call ExitProcess

; strlen: calcula la longitud de una cadena terminada en cero
strlen:
    mov rax, 0
.strlen_loop:
    cmp byte [r8+rax], 0
    je .strlen_fin
    inc rax
    jmp .strlen_loop
.strlen_fin:
    ret
