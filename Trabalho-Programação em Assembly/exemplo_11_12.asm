.data
    fnte: .asciiz "abcdefgh"    # variável global
    dest: .space 20             # espaço para cópia
    num:  .word 0

.text
.globl main

main:
    # num = strcopy(fnte, dest)
    la $a0, dest        # primeiro argumento: destino
    la $a1, fnte        # segundo argumento: fonte
    jal strcopy         # chama strcopy
    sw $v0, num         # armazena resultado
    
    # Exibe resultados
    li $v0, 4
    la $a0, dest
    syscall
    
    li $v0, 1
    lw $a0, num
    syscall
    
    # Termina programa
    li $v0, 10
    syscall

# Função strcopy
strcopy:
    move $a2, $zero          # i = 0
    lbu $v0, 0($a1)          # carrega y[i]
    beq $v0, $zero, fim_strcopy  # se for zero, termina
    sb $v0, 0($a0)           # x[i] = y[i]

loop_strcopy:
    addiu $a2, $a2, 1        # i = i + 1
    addu $v0, $a0, $a2       # calcula endereço de x[i]
    addu $v1, $a1, $a2       # calcula endereço de y[i]
    lbu $v1, 0($v1)          # carrega y[i]
    sb $v1, 0($v0)           # x[i] = y[i]
    bne $v1, $zero, loop_strcopy  # se não for zero, continua

fim_strcopy:
    jr $ra                   # retorna
    move $v0, $a2            # move i para registrador de retorno (delay slot)