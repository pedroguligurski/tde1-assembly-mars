.data
ano_nascimento: .word 2003
ano_atual:      .word 2025
resultado:      .word 0
msg: .asciiz "Soma dos anos = "

.text
main:
    lw $t0, ano_nascimento
    lw $t1, ano_atual
    add $t2, $t0, $t1
    sw $t2, resultado
    li $v0, 4
    la $a0, msg
    syscall
    li $v0, 1
    lw $a0, resultado
    syscall
    li $v0, 10
    syscall
