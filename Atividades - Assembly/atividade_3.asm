.data
    promptN: .asciiz "Digite N: "
    promptNum: .asciiz "Digite um numero: "
    result: .asciiz "Soma: "

.text
main:
    # Ler N
    li $v0, 4
    la $a0, promptN
    syscall

    li $v0, 5
    syscall
    move $t0, $v0           # $t0 = N

    li $t1, 0               # Inicializar soma
    li $t2, 0               # Contador

loop:
    bge $t2, $t0, end_loop

    # Ler número
    li $v0, 4
    la $a0, promptNum
    syscall

    li $v0, 5
    syscall
    add $t1, $t1, $v0       # Adicionar à soma

    addi $t2, $t2, 1
    j loop

end_loop:
    # Imprimir resultado
    li $v0, 4
    la $a0, result
    syscall

    li $v0, 1
    move $a0, $t1
    syscall

    li $v0, 10
    syscall