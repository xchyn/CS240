# MARS: pseudo-instructions enabled; delayed branching OFF.
.text
.globl main
main:
    li $v0,5
    syscall
    move $s0,$v0           # n, assumed valid
    sll $a0,$s0,2          # 4*n bytes
    li $v0,9
    syscall
    move $s1,$v0           # keep heap base
    li $t0,0
    move $t1,$s1
read_loop:
    slt $t2,$t0,$s0
    beq $t2,$zero,read_done
    li $v0,5
    syscall
    sw $v0,0($t1)
    addiu $t1,$t1,4
    addiu $t0,$t0,1
    j read_loop
read_done:
    li $s2,0               # number of negative elements
    li $t0,0
    move $t1,$s1
count_loop:
    slt $t2,$t0,$s0
    beq $t2,$zero,count_done
    lw $t2,0($t1)
    slt $t3,$t2,$zero
    addu $s2,$s2,$t3
    addiu $t1,$t1,4
    addiu $t0,$t0,1
    j count_loop
count_done:
    move $a0,$s2
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall
