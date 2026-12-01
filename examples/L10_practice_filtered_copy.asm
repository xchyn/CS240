# MARS: pseudo-instructions enabled; delayed branching OFF.
.data
.align 2
source: .word -3,4,0,-1,7
.text
.globl main
main:
    li $a0,20              # room for at most five selected words
    li $v0,9
    syscall
    move $s1,$v0           # heap base
    la $s0,source
    li $s2,0               # selected count
    li $t0,0               # source index
    move $t1,$s0           # source cursor
    move $t2,$s1           # destination cursor
filter_loop:
    slti $t3,$t0,5
    beq $t3,$zero,filter_done
    lw $t4,0($t1)
    slt $t3,$t4,$zero
    bne $t3,$zero,skip_value
    sw $t4,0($t2)
    addiu $t2,$t2,4
    addiu $s2,$s2,1
skip_value:
    addiu $t1,$t1,4
    addiu $t0,$t0,1
    j filter_loop
filter_done:
    move $a0,$s2
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $t0,0
    move $t1,$s1
selected_loop:
    slt $t2,$t0,$s2
    beq $t2,$zero,selected_done
    lw $a0,0($t1)
    li $v0,1
    syscall
    li $a0,32
    li $v0,11
    syscall
    addiu $t1,$t1,4
    addiu $t0,$t0,1
    j selected_loop
selected_done:
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall
