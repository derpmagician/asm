; Archivo separado para imprimir resultados
; imprimir_resultado.asm

section .data
    resultado_suma_msg db 'La suma es: %d', 13, 10, 0
    resultado_resta_msg db 'La resta es: %d', 13, 10, 0

section .text
    global imprimir_suma
    global imprimir_resta
    extern printf

; Función: imprimir_suma
; Parámetros: RCX = primer número, RDX = segundo número
; Calcula la suma e imprime el resultado
imprimir_suma:
    push rbp
    mov rbp, rsp
    sub rsp, 32          ; Shadow space para llamadas a funciones
    
    ; Calcular la suma
    add rcx, rdx         ; RCX = primer número + segundo número
    
    ; Preparar argumentos para printf
    lea rdx, [rel resultado_suma_msg] ; RDX = formato del mensaje (usando RIP-relative)
    mov r8, rcx          ; R8 = valor de la suma (tercer parámetro)
    mov rcx, rdx         ; RCX = formato (primer parámetro)
    mov rdx, r8          ; RDX = suma (segundo parámetro)
    
    ; Llamar a printf
    call printf
    
    ; Restaurar la pila y retornar
    add rsp, 32
    pop rbp
    ret

; Función: imprimir_resta
; Parámetros: RCX = primer número, RDX = segundo número
; Calcula la resta (primer - segundo) e imprime el resultado
imprimir_resta:
    push rbp
    mov rbp, rsp
    sub rsp, 32          ; Shadow space para llamadas a funciones
    
    ; Calcular la resta
    sub rcx, rdx         ; RCX = primer número - segundo número
    
    ; Preparar argumentos para printf
    lea rdx, [rel resultado_resta_msg] ; RDX = formato del mensaje (usando RIP-relative)
    mov r8, rcx          ; R8 = valor de la resta (tercer parámetro)
    mov rcx, rdx         ; RCX = formato (primer parámetro)
    mov rdx, r8          ; RDX = resta (segundo parámetro)
    
    ; Llamar a printf
    call printf
    
    ; Restaurar la pila y retornar
    add rsp, 32
    pop rbp
    ret
