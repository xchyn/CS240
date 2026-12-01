# Preserve live caller temporaries across jal.
# Expected outputs 44, then 85 after x and a are incremented.
# Educational 16-byte frame; not a complete platform ABI example.
.data
label1: .asciiz "First polynomial = "
label2: .asciiz "Second polynomial = "
nl: .asciiz "\n"
.text
.globl main
main:
    li $t0,3
    li $t1,3
    li $t2,4
    li $t3,5
    move $a0,$t0
    move $a1,$t1
    move $a2,$t2
    move $a3,$t3
    addiu $sp,$sp,-16
    sw $t0,0($sp)
    sw $t1,4($sp)
    sw $t2,8($sp)
    sw $t3,12($sp)
    jal polyval
    nop
    move $t4,$v0
    lw $t0,0($sp)
    lw $t1,4($sp)
    lw $t2,8($sp)
    lw $t3,12($sp)
    addiu $sp,$sp,16
    li $v0,4
    la $a0,label1
    syscall
    li $v0,1
    move $a0,$t4
    syscall
    li $v0,4
    la $a0,nl
    syscall
    addiu $t0,$t0,1         # x=4, original x was restored
    addiu $t1,$t1,1         # a=4, original a was restored
    move $a0,$t0
    move $a1,$t1
    move $a2,$t2
    move $a3,$t3
    jal polyval            # originals are not used after this call
    nop
    move $t4,$v0
    li $v0,4
    la $a0,label2
    syscall
    li $v0,1
    move $a0,$t4
    syscall
    li $v0,4
    la $a0,nl
    syscall
    li $v0,10
    syscall
polyval:
    mul $t0,$a0,$a0
    mul $t0,$t0,$a1
    mul $t1,$a0,$a2
    addu $t1,$t1,$a3
    addu $v0,$t0,$t1
    jr $ra
    nop
