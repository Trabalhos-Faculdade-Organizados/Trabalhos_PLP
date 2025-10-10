.data
    prompt: .asciiz "Digite 4 notas:\n"
    media: .asciiz "Media: "
    aprov: .asciiz "Aprovado"
    reprov: .asciiz "Reprovado"
    quatro: .float 4.0
    seis: .float 6.0

.text
main:
    # Exibir prompt
    li $v0, 4
    la $a0, prompt
    syscall

    # Inicializar acumulador de notas
    mtc1 $zero, $f0        # $f0 = 0.0 (soma das notas)
    cvt.s.w $f0, $f0       # Converte inteiro para float
    
    li $t1, 4              # Contador para 4 notas

loop:
    # Ler nota (float)
    li $v0, 6
    syscall                # Valor lido fica em $f0
    
    # Acumular nota (corrigido - usar $f2 para acumular)
    add.s $f2, $f2, $f0    # Soma nota ao acumulador
    
    addi $t1, $t1, -1
    bgtz $t1, loop

    # Carregar constante 4.0
    lwc1 $f4, quatro       # $f4 = 4.0
    
    # Calcular média: soma / 4.0
    div.s $f12, $f2, $f4   # $f12 = média

    # Imprimir "Media: "
    li $v0, 4
    la $a0, media
    syscall

    # Imprimir valor da média
    li $v0, 2
    syscall

    # Imprimir nova linha
    li $v0, 11
    li $a0, 10
    syscall

    # Verificar situação
    lwc1 $f6, seis         # $f6 = 6.0
    c.lt.s $f12, $f6       # Compara média < 6.0
    bc1t reprovado         # Se verdadeiro, vai para reprovado

    # Aprovado
    li $v0, 4
    la $a0, aprov
    syscall
    j fim

reprovado:
    # Reprovado
    li $v0, 4
    la $a0, reprov
    syscall

fim:
    # Terminar programa
    li $v0, 10
    syscall