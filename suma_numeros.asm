; Programa en ensamblador x86-64 para Windows
; Recibe dos números por consola, los suma y llama a función externa para imprimir

section .data
    prompt1 db 'Ingrese el primer numero: ', 0
    prompt2 db 'Ingrese el segundo numero: ', 0
    formato_input db '%d', 0
    
section .bss
    num1 resd 1
    num2 resd 1

section .text
    global main
    extern printf
    extern scanf
    extern exit
    extern imprimir_suma

main:
    ; Alinear la pila a 16 bytes
    push rbp
    mov rbp, rsp
    sub rsp, 48  ; Reservar espacio en la pila (shadow space + alineación a 16 bytes)
    
    ; Imprimir primer prompt
    lea rcx, [rel prompt1]      ; RCX = primer argumento (formato) - usando RIP-relative
    call printf
    
    ; Leer primer número
    lea rcx, [rel formato_input] ; RCX = formato "%d"
    lea rdx, [rel num1]         ; RDX = dirección donde guardar el número
    call scanf
    
    ; Imprimir segundo prompt
    lea rcx, [rel prompt2]      ; RCX = primer argumento (formato)
    call printf
    
    ; Leer segundo número
    lea rcx, [rel formato_input] ; RCX = formato "%d"
    lea rdx, [rel num2]         ; RDX = dirección donde guardar el número
    call scanf
    
    ; Preparar argumentos para la función externa
    mov ecx, [rel num1]         ; RCX = primer número (primer parámetro)
    mov edx, [rel num2]         ; RDX = segundo número (segundo parámetro)
    
    ; Llamar a la función externa que imprime la suma
    call imprimir_suma
    
    ; Salir del programa
    mov rcx, 0              ; Código de salida 0
    call exit

    ; Restaurar la pila y retornar (aunque nunca llegará aquí)
    add rsp, 48
    pop rbp
    ret
