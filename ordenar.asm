.data
array: .word 4, 3, 9, 5, 2, 1
size:  .word 6
space: .asciiz " "

.text
main:
    la $t0, array
    lw $t1, size
    addi $t1, $t1, -1

outer_loop:
    li $t2, 0
    la $t3, array

inner_loop:
    lw $t4, 0($t3)
    lw $t5, 4($t3)
    ble $t4, $t5, no_swap
    sw $t5, 0($t3)
    sw $t4, 4($t3)

no_swap:
    addi $t3, $t3, 4
    addi $t2, $t2, 1
    blt $t2, $t1, inner_loop
    addi $t1, $t1, -1
    bgtz $t1, outer_loop

    la $t6, array
    li $t7, 6

print_loop:
    lw $a0, 0($t6)
    li $v0, 1
    syscall
    li $v0, 4
    la $a0, space
    syscall
    addi $t6, $t6, 4
    addi $t7, $t7, -1
    bgtz $t7, print_loop

    li $v0, 10
    syscall
