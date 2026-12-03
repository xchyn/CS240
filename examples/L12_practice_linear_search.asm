# MARS: pseudo-instructions enabled; delayed branching OFF.
# Input: target in -10..10. Return the first index or -1.
.data
.align 2
values: .word 4,-2,7,4,0
.text
.globl main
main:
    li $v0,5
    syscall
    move $a2,$v0
    la $a0,values
    li $a1,5
    jal findFirst
    move $a0,$v0
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

findFirst:
    li $v0,-1
    li $t0,0
search_loop:
    slt $t1,$t0,$a1
    beq $t1,$zero,search_done
    sll $t1,$t0,2
    addu $t1,$a0,$t1
    lw $t2,0($t1)
    beq $t2,$a2,search_found
    addiu $t0,$t0,1
    j search_loop
search_found:
    move $v0,$t0
search_done:
    jr $ra
