# MARS: pseudo-instructions enabled; delayed branching OFF.
.text
.globl main
main:
    li $a0,12
    li $v0,9
    syscall
    move $s0,$v0           # record base
    li $v0,5
    syscall
    sw $v0,0($s0)          # quantity word
    li $v0,5
    syscall
    sw $v0,4($s0)          # unitPrice word
    li $t0,83              # ASCII S
    sb $t0,8($s0)          # code byte
    lw $t0,0($s0)
    lw $t1,4($s0)
    mul $s1,$t0,$t1        # total stock value
    lbu $a0,8($s0)
    li $v0,11
    syscall
    li $a0,32
    syscall
    move $a0,$s1
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall
