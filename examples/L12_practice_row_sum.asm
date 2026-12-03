# MARS: pseudo-instructions enabled; delayed branching OFF.
# Input: row index in 0..2. Matrix rows are consecutive groups of three words.
.data
.align 2
matrix: .word 2,-1,4, 0,5,5, -3,-2,1
.text
.globl main
main:
    li $v0,5
    syscall
    move $a1,$v0
    la $a0,matrix
    jal rowSum
    move $a0,$v0
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

rowSum:
    li $t0,12
    mul $t0,$a1,$t0
    addu $t0,$a0,$t0
    li $t1,0
    li $v0,0
row_loop:
    slti $t2,$t1,3
    beq $t2,$zero,row_done
    lw $t2,0($t0)
    addu $v0,$v0,$t2
    addiu $t0,$t0,4
    addiu $t1,$t1,1
    j row_loop
row_done:
    jr $ra
