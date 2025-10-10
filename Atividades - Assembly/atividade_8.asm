.data
    array: .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
    result: .asciiz "Soma: "

.text
main:
    la $t0, array
    li $t1, 0               # Soma
    li $t2, 0               # Contador

loop:
    bge $t2, 10, end

    lw $t3, ($t0)
    add $t1, $t1, $t3

    addi $t0, $t0, 4
    addi $t2, $t2, 1
    j loop

end:
    li $v0, 4
    la $a0, result
    syscall

    li $v0, 1
    move $a0, $t1
    syscall

    li $v0, 10
    syscall