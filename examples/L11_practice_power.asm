# MARS: pseudo-instructions enabled; delayed branching OFF.
# Input: base in -5..5, exponent in 0..8; one integer per line.
.text
.globl main
main:
    li $v0,5
    syscall
    move $s0,$v0
    li $v0,5
    syscall
    move $a1,$v0
    move $a0,$s0
    jal power
    move $a0,$v1
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

# Four bytes per call: saved $ra at 0($sp).
# This implementation never writes $a0, so base survives every recursive call.
power:
    addiu $sp,$sp,-4
    sw $ra,0($sp)
    beq $a1,$zero,power_base
    addiu $a1,$a1,-1
    jal power
    mul $v1,$a0,$v1
    j power_finish
power_base:
    li $v1,1
power_finish:
    lw $ra,0($sp)
    addiu $sp,$sp,4
    jr $ra
