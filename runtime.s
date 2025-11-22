# runtime.s criado com o Gemini, já que não foi fornecido

.section .data
newline: .ascii "\n"

.section .text

imprime_num:
    push %rbp
    mov %rsp, %rbp
    
    # Se o número for 0, trata separadamente
    cmp $0, %rax
    jne .Lprocess_digits
    mov $0x30, %rdi      # caractere '0'
    call print_char
    jmp .Lend_print

.Lprocess_digits:
    # Buffer local na pilha para converter numero em string
    mov %rax, %rdi       # número a imprimir
    mov $10, %rbx        # divisor
    xor %rcx, %rcx       # contador de dígitos

.Lloop_div:
    cmp $0, %rdi
    je .Lprint_stack
    xor %rdx, %rdx
    mov %rdi, %rax
    div %rbx             # rax = rax / 10, rdx = rax % 10
    mov %rax, %rdi
    add $0x30, %rdx      # converter para ASCII
    push %rdx            # salvar dígito na pilha
    inc %rcx
    jmp .Lloop_div

.Lprint_stack:
    cmp $0, %rcx
    je .Lend_print
    pop %rdi             # recuperar dígito
    call print_char      # imprimir dígito
    dec %rcx
    jmp .Lprint_stack

.Lend_print:
    # Imprimir nova linha
    mov $1, %rax        # sys_write
    mov $1, %rdi        # stdout
    mov $newline, %rsi  # buffer
    mov $1, %rdx        # tamanho
    syscall

    leave
    ret

# Função auxiliar para imprimir um único char em RDI
print_char:
    # Salvar registradores
    push %rax
    push %rdi
    push %rsi
    push %rdx
    push %rcx  
    
    # Coloca o char (que está em RDI) na pilha para termos um endereço de memória
    push %rdi
    mov %rsp, %rsi      # RSI aponta para o char na pilha

    mov $1, %rax        # sys_write
    mov $1, %rdi        # stdout
    mov $1, %rdx        # tamanho 1 byte
    syscall
    
    pop %rdi            # Remove o char da pilha temporária

    # Restaurar registradores
    pop %rcx
    pop %rdx
    pop %rsi
    pop %rdi
    pop %rax
    ret

sair:
    mov $60, %rax       # sys_exit
    xor %rdi, %rdi      # código de saída 0
    syscall

