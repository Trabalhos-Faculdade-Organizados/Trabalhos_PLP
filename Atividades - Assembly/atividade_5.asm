.data
    prompt: .asciiz "Digite um numero: "
    space: .asciiz " "

.text
main:
    li $v0, 4
    la $a0, prompt
    syscall

    li $v0, 5
    syscall
    move $t0, $v0           # Número base

    li $t1, 1               # Contador

loop:
    bgt $t1, 10, end

    mul $t2, $t0, $t1       # Calcular múltiplo

    li $v0, 1
    move $a0, $t2
    syscall

    li $v0, 4
    la $a0, space
    syscall

    addi $t1, $t1, 1
    j loop

end:
    li $v0, 10
    syscall