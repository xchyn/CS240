# Input: four integers, one per line, each -100..100.
# Output: their absolute-value sum, followed by a newline.
# MARS: pseudo-instructions enabled; delayed branching OFF.
.data
.align 2
values: .space 16
.text
.globl main
main:
    li $t0,0
    la $t1,values
read_loop:
    slti $t2,$t0,4
    beq $t2,$zero,read_done
    li $v0,5
    syscall
    sw $v0,0($t1)
    addiu $t1,$t1,4
    addiu $t0,$t0,1
    j read_loop
read_done:
    la $a0,values
    li $a1,4
    jal sumAbs
    move $a0,$v0          # keep the result before selecting a service
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

sumAbs:
    addiu $sp,$sp,-16
    sw $ra,12($sp)
    move $t0,$a0           # cursor
    move $t1,$a1           # remaining count
    move $t2,$zero         # total
sum_loop:
    beq $t1,$zero,sum_done
    sw $t0,8($sp)
    sw $t1,4($sp)
    sw $t2,0($sp)
    lw $a0,0($t0)
    jal magnitude
    lw $t0,8($sp)
    lw $t1,4($sp)
    lw $t2,0($sp)
    addu $t2,$t2,$v0
    addiu $t0,$t0,4
    addiu $t1,$t1,-1
    j sum_loop
sum_done:
    move $v0,$t2
    lw $ra,12($sp)
    addiu $sp,$sp,16
    jr $ra

magnitude:
    move $t0,$a0
    slt $t1,$t0,$zero
    beq $t1,$zero,nonnegative
    subu $t2,$zero,$t0
    move $v0,$t2
    jr $ra
nonnegative:
    move $t2,$t0
    move $v0,$t2
    jr $ra
