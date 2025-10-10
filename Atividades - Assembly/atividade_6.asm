.data
    buffer: .space 21
    prompt: .asciiz "Digite uma string: "

.text
main:
    # Ler string
    li $v0, 4
    la $a0, prompt
    syscall

    li $v0, 8
    la $a0, buffer
    li $a1, 21
    syscall

    # Encontrar final da string
    la $t0, buffer
    li $t1, 0               # Comprimento

find_end:
    lb $t2, ($t0)
    beqz $t2, reverse
    addi $t0, $t0, 1
    addi $t1, $t1, 1
    j find_end

reverse:
    # Imprimir reverso
    li $t3, 0

print_loop:
    beqz $t1, exit
    subi $t0, $t0, 1
    lb $a0, ($t0)
    li $v0, 11
    syscall
    subi $t1, $t1, 1
    j print_loop

exit:
    li $v0, 10
    syscall