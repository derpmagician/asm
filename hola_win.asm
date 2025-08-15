section .data
    msg db "Hola desde Assembly en Windows!", 0
    error_msg db "Error: No se pudo obtener el handle de la consola", 13, 10, 0
    write_error_msg db "Error: No se pudo escribir en la consola", 13, 10, 0

section .text
    extern GetStdHandle, WriteConsoleA, ExitProcess
    global main

main:
    ; Obtener handle de salida estándar
    mov rcx, -11                ; STD_OUTPUT_HANDLE
    call GetStdHandle

    ; Verificar si GetStdHandle falló
    cmp rax, -1                 ; INVALID_HANDLE_VALUE
    je handle_error

    ; Verificar si el handle es nulo
    test rax, rax
    jz handle_error

    ; Guardar handle
    mov rbx, rax

    ; Preparar parámetros de WriteConsoleA
    mov rcx, rbx                ; handle
    lea rdx, [rel msg]          ; dirección del mensaje
    mov r8, 31                  ; longitud del mensaje (corregida)
    sub rsp, 32                 ; shadow space para llamadas WinAPI
    lea r9, [rsp+8]             ; espacio para número de caracteres escritos
    xor rax, rax
    call WriteConsoleA
    add rsp, 32

    ; Verificar si WriteConsoleA falló
    test rax, rax
    jz write_error

    ; Salir exitosamente
    xor rcx, rcx
    call ExitProcess

handle_error:
    ; Mostrar mensaje de error para GetStdHandle
    mov rcx, -12                ; STD_ERROR_HANDLE
    call GetStdHandle
    test rax, rax
    jz exit_with_error          ; Si no podemos obtener stderr, salir directamente
    
    mov rcx, rax                ; handle de stderr
    lea rdx, [rel error_msg]    ; mensaje de error
    mov r8, 50                  ; longitud del mensaje de error
    sub rsp, 32
    lea r9, [rsp+8]
    xor rax, rax
    call WriteConsoleA
    add rsp, 32
    jmp exit_with_error

write_error:
    ; Mostrar mensaje de error para WriteConsoleA
    mov rcx, -12                ; STD_ERROR_HANDLE
    call GetStdHandle
    test rax, rax
    jz exit_with_error          ; Si no podemos obtener stderr, salir directamente
    
    mov rcx, rax                ; handle de stderr
    lea rdx, [rel write_error_msg] ; mensaje de error
    mov r8, 41                  ; longitud del mensaje de error
    sub rsp, 32
    lea r9, [rsp+8]
    xor rax, rax
    call WriteConsoleA
    add rsp, 32

exit_with_error:
    ; Salir con código de error
    mov rcx, 1                  ; código de error
    call ExitProcess
