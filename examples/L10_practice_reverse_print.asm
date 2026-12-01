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
    addiu $t2,$s0,-1
    sll $t2,$t2,2
    addu $t1,$s1,$t2       # address of last element
    move $t0,$s0           # number still to print
reverse_loop:
    beq $t0,$zero,reverse_done
    lw $a0,0($t1)
    li $v0,1
    syscall
    li $a0,32
    li $v0,11
    syscall
    addiu $t1,$t1,-4
    addiu $t0,$t0,-1
    j reverse_loop
reverse_done:
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall
