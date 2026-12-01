# Evaluate ab - 12a + 18b - 7 using only t0,t1 of the t/s group.
# Three four-byte pushes are matched by three pops; the stack is restored.
# Each input may be -100..100. a=0,b=1 ->11; a=2,b=3 ->29.
# MARS: delayed branching off, pseudo-instructions enabled.
.data
.align 2
aa: .word 0
bb: .word 1
nl: .asciiz "\n"
.text
.globl main
main:
    lw $t0,aa
    lw $t1,bb
    mul $t0,$t0,$t1          # ab
    addiu $sp,$sp,-4
    sw $t0,0($sp)
    lw $t0,aa
    li $t1,-12
    mul $t0,$t0,$t1         # -12a
    addiu $sp,$sp,-4
    sw $t0,0($sp)
    lw $t0,bb
    li $t1,18
    mul $t0,$t0,$t1         # 18b
    addiu $sp,$sp,-4
    sw $t0,0($sp)
    li $t1,-7
    lw $t0,0($sp)
    addiu $sp,$sp,4
    addu $t1,$t1,$t0
    lw $t0,0($sp)
    addiu $sp,$sp,4
    addu $t1,$t1,$t0
    lw $t0,0($sp)
    addiu $sp,$sp,4
    addu $t1,$t1,$t0
    move $a0,$t1
    li $v0,1
    syscall
    la $a0,nl
    li $v0,4
    syscall
    li $v0,10
    syscall
