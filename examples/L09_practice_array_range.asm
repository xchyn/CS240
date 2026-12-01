# Input: five integers, one per line, each -100..100.
# Output: maximum minus minimum, followed by a newline.
# MARS: pseudo-instructions enabled; delayed branching OFF.
.data
.align 2
values: .space 20
.text
.globl main
main:
    li $t0,0
    la $t1,values
input_loop:
    slti $t2,$t0,5
    beq $t2,$zero,input_done
    li $v0,5
    syscall
    sw $v0,0($t1)
    addiu $t1,$t1,4
    addiu $t0,$t0,1
    j input_loop
input_done:
    la $a0,values
    li $a1,5
    jal arrayRange
    move $a0,$v0          # keep the result before selecting a service
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

arrayRange:
    addiu $sp,$sp,-16
    sw $ra,12($sp)
    sw $a0,8($sp)          # original base
    sw $a1,4($sp)          # original length
    jal findMin
    sw $v0,0($sp)          # smallest
    lw $a0,8($sp)
    lw $a1,4($sp)
    jal findMax
    lw $t0,0($sp)
    subu $v0,$v0,$t0
    lw $ra,12($sp)
    addiu $sp,$sp,16
    jr $ra

findMin:
    lw $v0,0($a0)
    addiu $a0,$a0,4
    addiu $a1,$a1,-1
min_loop:
    beq $a1,$zero,min_done
    lw $t0,0($a0)
    slt $t1,$t0,$v0
    beq $t1,$zero,min_next
    move $v0,$t0
min_next:
    addiu $a0,$a0,4
    addiu $a1,$a1,-1
    j min_loop
min_done:
    jr $ra

findMax:
    lw $v0,0($a0)
    addiu $a0,$a0,4
    addiu $a1,$a1,-1
max_loop:
    beq $a1,$zero,max_done
    lw $t0,0($a0)
    slt $t1,$v0,$t0
    beq $t1,$zero,max_next
    move $v0,$t0
max_next:
    addiu $a0,$a0,4
    addiu $a1,$a1,-1
    j max_loop
max_done:
    jr $ra
