# MARS: pseudo-instructions enabled; delayed branching OFF.
# Input: a nonnegative integer in 0..99999.
.text
.globl main
main:
    li $v0,5
    syscall
    move $a0,$v0
    jal digitSum
    move $a0,$v1
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

# Eight bytes per call: saved last digit at 0($sp), saved $ra at 4($sp).
digitSum:
    addiu $sp,$sp,-8
    sw $ra,4($sp)
    beq $a0,$zero,digit_base
    li $t0,10
    div $a0,$t0
    mfhi $t1
    sw $t1,0($sp)
    mflo $a0
    jal digitSum
    lw $t1,0($sp)
    addu $v1,$t1,$v1
    j digit_finish
digit_base:
    li $v1,0
digit_finish:
    lw $ra,4($sp)
    addiu $sp,$sp,8
    jr $ra
