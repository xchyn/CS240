# MARS: pseudo-instructions enabled; delayed branching OFF.
# Input: N in 0..100. Result is returned in $v1.
.text
.globl main
main:
    li $v0,5
    syscall
    move $a0,$v0
    jal sumToN
    move $a0,$v1
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

# Eight bytes per call: saved n at 0($sp), saved $ra at 4($sp).
sumToN:
    addiu $sp,$sp,-8
    sw $a0,0($sp)
    sw $ra,4($sp)
    beq $a0,$zero,sum_base
    addiu $a0,$a0,-1
    jal sumToN
    lw $t0,0($sp)
    addu $v1,$t0,$v1
    j sum_finish
sum_base:
    li $v1,0
sum_finish:
    lw $ra,4($sp)
    addiu $sp,$sp,8
    jr $ra
