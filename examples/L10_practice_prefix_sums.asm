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
    li $s2,0               # running total
    li $t0,0
    move $t1,$s1
prefix_loop:
    slt $t2,$t0,$s0
    beq $t2,$zero,prefix_done
    lw $t3,0($t1)
    addu $s2,$s2,$t3
    sw $s2,0($t1)
    addiu $t1,$t1,4
    addiu $t0,$t0,1
    j prefix_loop
prefix_done:
    li $t0,0
    move $t1,$s1
print_loop:
    slt $t2,$t0,$s0
    beq $t2,$zero,print_done
    lw $a0,0($t1)
    li $v0,1
    syscall
    li $a0,32
    li $v0,11
    syscall
    addiu $t1,$t1,4
    addiu $t0,$t0,1
    j print_loop
print_done:
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall
