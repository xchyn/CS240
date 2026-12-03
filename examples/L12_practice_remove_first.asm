# MARS: pseudo-instructions enabled; delayed branching OFF.
# Input: prefix length N in 0..5. Print the remaining prefix with trailing spaces.
.data
.align 2
values: .word 9,-2,7,4,0
.text
.globl main
main:
    li $v0,5
    syscall
    move $a1,$v0
    la $s1,values
    move $a0,$s1
    jal removeFirst
    move $s0,$v0
    li $t0,0
print_loop:
    slt $t1,$t0,$s0
    beq $t1,$zero,print_done
    sll $t1,$t0,2
    addu $t1,$s1,$t1
    lw $a0,0($t1)
    li $v0,1
    syscall
    li $a0,32
    li $v0,11
    syscall
    addiu $t0,$t0,1
    j print_loop
print_done:
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

removeFirst:
    move $v0,$a1
    beq $a1,$zero,remove_done
    li $t0,1
remove_loop:
    slt $t1,$t0,$a1
    beq $t1,$zero,remove_finish
    sll $t1,$t0,2
    addu $t1,$a0,$t1
    lw $t2,0($t1)
    sw $t2,-4($t1)
    addiu $t0,$t0,1
    j remove_loop
remove_finish:
    addiu $v0,$a1,-1
remove_done:
    jr $ra
