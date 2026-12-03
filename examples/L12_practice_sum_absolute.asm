# MARS: pseudo-instructions enabled; delayed branching OFF.
# Input: x, then y, each in -1000..1000; one integer per line.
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
    jal sumAbsolute
    move $a0,$v0
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

# Frame: y at 0($sp), first result at 4($sp), unused word at 8($sp), $ra at 12($sp).
sumAbsolute:
    addiu $sp,$sp,-16
    sw $a1,0($sp)
    sw $ra,12($sp)
    jal absValue
    sw $v0,4($sp)
    lw $a0,0($sp)
    jal absValue
    lw $t0,4($sp)
    addu $v0,$t0,$v0
    lw $ra,12($sp)
    addiu $sp,$sp,16
    jr $ra

absValue:
    move $v0,$a0
    slt $t0,$a0,$zero
    beq $t0,$zero,abs_done
    subu $v0,$zero,$a0
abs_done:
    jr $ra
