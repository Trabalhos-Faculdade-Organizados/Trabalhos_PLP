.data
    prompt: .asciiz "Digite 10 numeros:\n"
    even: .asciiz "Pares: "
    odd: .asciiz "\nImpares: "

.text
main:
    li $t0, 0               # Contador pares
    li $t1, 0               # Contador ímpares
    li $t2, 0               # Contador geral

    li $v0, 4
    la $a0, prompt
    syscall

loop:
    bge $t2, 10, end

    li $v0, 5
    syscall

    andi $t3, $v0, 1        # Verificar bit menos significativo
    beqz $t3, even_num
    addi $t1, $t1, 1        # Incrementar ímpar
    j next

even_num:
    addi $t0, $t0, 1        # Incrementar par

next:
    addi $t2, $t2, 1
    j loop

end:
    li $v0, 4
    la $a0, even
    syscall

    li $v0, 1
    move $a0, $t0
    syscall

    li $v0, 4
    la $a0, odd
    syscall

    li $v0, 1
    move $a0, $t1
    syscall

    li $v0, 10
    syscall