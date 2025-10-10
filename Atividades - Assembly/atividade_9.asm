.data
    array: .word 23, 45, 12, 67, 89, 34, 56, 78
    result: .asciiz "Maior: "

.text
main:
    la $t0, array
    lw $t1, ($t0)           # Maior valor
    li $t2, 1               # Contador

loop:
    bge $t2, 8, end

    lw $t3, ($t0)
    bgt $t3, $t1, update
    j next

update:
    move $t1, $t3

next:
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