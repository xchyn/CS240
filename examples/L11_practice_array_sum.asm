# MARS: pseudo-instructions enabled; delayed branching OFF.
# Input: prefix length N in 0..5. The declared array is not modified.
.data
.align 2
values: .word 4,-2,7,0,-3
.text
.globl main
main:
    li $v0,5
    syscall
    move $a1,$v0
    la $a0,values
    jal sumArray
    move $a0,$v1
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

# Eight bytes per call: current element at 0($sp), saved $ra at 4($sp).
# $a0 and $a1 are caller-saved and are advanced/reduced by this function.
sumArray:
    addiu $sp,$sp,-8
    sw $ra,4($sp)
    beq $a1,$zero,array_base
    lw $t0,0($a0)
    sw $t0,0($sp)
    addiu $a0,$a0,4
    addiu $a1,$a1,-1
    jal sumArray
    lw $t0,0($sp)
    addu $v1,$t0,$v1
    j array_finish
array_base:
    li $v1,0
array_finish:
    lw $ra,4($sp)
    addiu $sp,$sp,8
    jr $ra
