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
    sw $v0,0($s0)          # quantity
    li $v0,5
    syscall
    sw $v0,4($s0)          # unitPrice
    lw $t0,0($s0)
    lw $t1,4($s0)
    beq $t0,$zero,out_of_stock
    mul $t2,$t0,$t1
    slti $t3,$t2,100
    bne $t3,$zero,low_value
    li $t2,72              # ASCII H
    j store_status
low_value:
    li $t2,76              # ASCII L
    j store_status
out_of_stock:
    li $t2,79              # ASCII O
store_status:
    sb $t2,8($s0)
    lw $a0,0($s0)
    li $v0,1
    syscall
    li $a0,32
    li $v0,11
    syscall
    lw $a0,4($s0)
    li $v0,1
    syscall
    li $a0,32
    li $v0,11
    syscall
    lbu $a0,8($s0)
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall
