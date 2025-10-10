.data
    # Definindo valores para rx, ry, rz
    rx: .word 10
    ry: .word 20
    rz: .word 30
    rw: .word 0

.text
.globl main

main:
    # Chamada da função g(w = g(x, y, z))
    lw $a0, rx        # Prepara 1º argumento (x) em $a0
    lw $a1, ry        # Prepara 2º argumento (y) em $a1  
    lw $a2, rz        # Prepara 3º argumento (z) em $a2
    jal g              # Salta para g e armazena endereço de retorno em $ra
    sw $v0, rw        # Armazena valor de retorno em rw
    
    # Exibe resultado
    li $v0, 1
    lw $a0, rw
    syscall
    
    # Termina programa
    li $v0, 10
    syscall

# Definição da função g
g:
    addiu $sp, $sp, -32   # Aloca 32 bytes na pilha (8 palavras)
    sw $ra, 12($sp)       # Salva endereço de retorno
    sw $a0, 16($sp)       # Salva argumento x
    sw $a1, 20($sp)       # Salva argumento y
    sw $a2, 24($sp)       # Salva argumento z
    
    # CORPO DA FUNÇÃO g - exemplo: soma os três parâmetros
    # Variáveis locais nos espaços 0($sp), 4($sp), 8($sp)
    add $t0, $a0, $a1     # t0 = x + y
    add $t0, $t0, $a2     # t0 = x + y + z
    sw $t0, 0($sp)        # Armazena em variável local 1
    
    # Outras operações...
    addi $t1, $zero, 100
    sw $t1, 4($sp)        # Variável local 2
    addi $t2, $zero, 200
    sw $t2, 8($sp)        # Variável local 3
    
    # Resultado final (exemplo: soma tudo)
    lw $t0, 0($sp)
    lw $t1, 4($sp)
    lw $t2, 8($sp)
    add $t3, $t0, $t1
    add $t3, $t3, $t2
    
    move $v0, $t3         # Move resultado para registrador de retorno $v0
    
    lw $ra, 12($sp)       # Restaura endereço de retorno
    lw $a0, 16($sp)       # Restaura $a0
    lw $a1, 20($sp)       # Restaura $a1  
    lw $a2, 24($sp)       # Restaura $a2
    addiu $sp, $sp, 32    # Desaloca espaço na pilha
    jr $ra               # Retorna para o caller