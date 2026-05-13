.data
	msg1: .asciiz "\nInforme o primeiro ano: "
	msg2: .asciiz "\nInforme o segundo ano: "
	msg3: .asciiz "\n"
	msg4: .asciiz "\nAnos nao bissextos:\n"
.text
main:
	li $t0, 1001 # Variavel diferenca entre os anos
	
	# Estrutura de repeticao para garantir que a diferenca entre anos seja menor que 1000
	while:
	ble $t0, 1000, exit
	
	# Leitura do primeiro ano:
	li $v0, 4
	la $a0, msg1
	syscall
	li $v0, 5
	syscall
	add $t1, $v0, $zero # t1 = primeiro ano
	
	# Leitura do segundo ano:
	li $v0, 4
	la $a0, msg2
	syscall
	li $v0, 5
	syscall
	add $t2, $v0, $zero # t2 = segundo ano
	
	# Estrutura condicional para calcular (maior - menor), garantindo que $s0 sera o menor ano e $s1 o maior
	bgt $t1, $t2, se
	move $s0, $t1
	move $s1, $t2
	sub $t0, $s1, $s0
	j while
		
	se: # Caso $t1 seja maior que $t2
	move $s0, $t2
	move $s1, $t1
	sub $t0, $s1, $s0
	j while
	
	# Caso a diferenca entre os anos seja menor ou igual a 1000:
	exit: 
	addi $t3, $s0, 1 # Menor ano alocado a $t3 para servir de indice comecando a partir do (ano + 1)
	li $v0, 4
	la $a0, msg4
	syscall
	
	# Loop chama a funcao verificaBissexto, enquanto o valor do indice for menor ou igual a $s1
	for:
	blt  $t3, $s1, seMenorOuIgual
	li $v0, 10
	syscall
	
	seMenorOuIgual:
	move $a0, $t3
	jal verificaBissexto
	beq $v0, 0, printAno
	j continua
	
	printAno:
	li $v0, 1
	move $a0, $t3
	syscall
	li $v0, 4
	la $a0, msg3
	syscall
	
	continua:
	addi $t3, $t3, 1
	j for
			
verificaBissexto:
	# ano % 400
	li $t0, 400
	div $a0, $t0
	mfhi $t4
	
	beq $t4, $zero, bissexto
	
	# ano % 4
	li $t0, 4
	div $a0, $t0
	mfhi $t5
	
	bne $t5, $zero, naoBissexto
	
	# ano % 100
	li $t0, 100
	div $a0, $t0
	mfhi $t6
	
	beq $t6, $zero, naoBissexto
	
	# Se for bissexto ele retorna 1
	bissexto:
	li $v0, 1
	jr $ra
	
	# Se nao for bissexto ele retorna 0
	naoBissexto:
	li $v0, 0
	jr $ra
