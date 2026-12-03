# MARS: pseudo-instructions enabled; delayed branching OFF.
# Input: N in 0..12; 12! fits in a signed 32-bit integer.
.text
.globl main
main:
    li $v0,5
    syscall
    move $a0,$v0
    jal factorial
    move $a0,$v1
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

# Eight bytes per call: saved n at 0($sp), saved $ra at 4($sp).
factorial:
    addiu $sp,$sp,-8
    sw $a0,0($sp)
    sw $ra,4($sp)
    beq $a0,$zero,factorial_base
    addiu $a0,$a0,-1
    jal factorial
    lw $t0,0($sp)
    mul $v1,$t0,$v1
    j factorial_finish
factorial_base:
    li $v1,1
factorial_finish:
    lw $ra,4($sp)
    addiu $sp,$sp,8
    jr $ra
