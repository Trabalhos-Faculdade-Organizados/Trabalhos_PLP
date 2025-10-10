.data
    prompt: .asciiz "Digite 6 numeros:\n"
    even: .asciiz "Pares: "
    odd: .asciiz "\nImpares: "

.text
main:
    # Alocar espaço para array
    addi $sp, $sp, -24

    # Ler 6 números
    li $v0, 4
    la $a0, prompt
    syscall

    move $t0, $sp
    li $t1, 0

read_loop:
    bge $t1, 6, process

    li $v0, 5
    syscall
    sw $v0, ($t0)

    addi $t0, $t0, 4
    addi $t1, $t1, 1
    j read_loop

process:
    move $t0, $sp
    li $t1, 0               # Pares
    li $t2, 0               # Ímpares
    li $t3, 0               # Contador

count_loop:
    bge $t3, 6, print

    lw $t4, ($t0)
    andi $t5, $t4, 1
    beqz $t5, even_count
    addi $t2, $t2, 1
    j next_count

even_count:
    addi $t1, $t1, 1

next_count:
    addi $t0, $t0, 4
    addi $t3, $t3, 1
    j count_loop

print:
    li $v0, 4
    la $a0, even
    syscall

    li $v0, 1
    move $a0, $t1
    syscall

    li $v0, 4
    la $a0, odd
    syscall

    li $v0, 1
    move $a0, $t2
    syscall

    # Liberar espaço
    addi $sp, $sp, 24

    # Terminar programa (linhas corrigidas)
    li $v0, 10
    syscall