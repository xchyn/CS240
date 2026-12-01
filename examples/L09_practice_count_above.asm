# Input: one integer limit in 0..20; the five-element array is fixed.
# Output: count above the limit, a space, preserved marker 77, and newline.
# MARS: pseudo-instructions enabled; delayed branching OFF.
.data
.align 2
values: .word 5,12,8,20,12
.text
.globl main
main:
    li $v0,5
    syscall
    move $a2,$v0           # limit
    la $a0,values
    li $a1,5
    li $s0,77              # caller's marker must survive
    jal countAbove
    move $a0,$v0
    li $v0,1
    syscall
    li $a0,32
    li $v0,11
    syscall
    move $a0,$s0
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

countAbove:
    addiu $sp,$sp,-16
    sw $s0,0($sp)
    sw $s1,4($sp)
    sw $s2,8($sp)
    sw $s3,12($sp)
    move $s0,$a0           # cursor
    move $s1,$a1           # remaining
    move $s2,$a2           # limit
    move $s3,$zero         # count
count_loop:
    beq $s1,$zero,count_done
    lw $t0,0($s0)
    slt $t1,$s2,$t0
    addu $s3,$s3,$t1
    addiu $s0,$s0,4
    addiu $s1,$s1,-1
    j count_loop
count_done:
    move $v0,$s3           # copy result before restoring old $s3
    lw $s0,0($sp)
    lw $s1,4($sp)
    lw $s2,8($sp)
    lw $s3,12($sp)
    addiu $sp,$sp,16
    jr $ra
