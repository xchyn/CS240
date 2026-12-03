# MARS: pseudo-instructions enabled; delayed branching OFF.
# Input: low, then high, one per line; -10 <= low <= high <= 20.
.data
.align 2
values: .word -3,0,4,7,11
.text
.globl main
main:
    li $v0,5
    syscall
    move $s0,$v0
    li $v0,5
    syscall
    move $a3,$v0
    move $a2,$s0
    la $a0,values
    li $a1,5
    jal countInRange
    move $a0,$v0
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

countInRange:
    li $v0,0
    li $t0,0
range_loop:
    slt $t3,$t0,$a1
    beq $t3,$zero,range_done
    sll $t1,$t0,2
    addu $t1,$a0,$t1
    lw $t2,0($t1)
    slt $t3,$t2,$a2
    bne $t3,$zero,range_next
    slt $t3,$a3,$t2
    bne $t3,$zero,range_next
    addiu $v0,$v0,1
range_next:
    addiu $t0,$t0,1
    j range_loop
range_done:
    jr $ra
