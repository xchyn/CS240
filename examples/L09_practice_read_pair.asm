# Input: two integers, one per line, each -1000..1000.
# Output: their sum and a newline; readPairSum calls readInt twice.
# MARS: pseudo-instructions enabled; delayed branching OFF.
.text
.globl main
main:
    jal readPairSum
    move $a0,$v0          # keep the result before selecting a service
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

readPairSum:
    addiu $sp,$sp,-8
    sw $ra,4($sp)
    jal readInt
    sw $v0,0($sp)          # first input must survive the second call
    jal readInt
    lw $t0,0($sp)
    addu $v0,$t0,$v0
    lw $ra,4($sp)
    addiu $sp,$sp,8
    jr $ra

readInt:
    li $v0,5
    syscall
    jr $ra
