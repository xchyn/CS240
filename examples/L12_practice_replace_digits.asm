# MARS: pseudo-instructions enabled; delayed branching OFF.
# Input: one line of 0..30 printable ASCII characters, then newline.
.data
text: .space 32
.text
.globl main
main:
    la $a0,text
    li $a1,32
    li $v0,8
    syscall
    la $a0,text
    jal replaceDigits
    move $s0,$v0
    la $a0,text
    li $v0,4
    syscall
    li $a0,10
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

replaceDigits:
    move $t0,$a0
    li $v0,0
digit_loop:
    lbu $t1,0($t0)
    beq $t1,$zero,digit_done
    li $t2,10
    beq $t1,$t2,trim_line
    slti $t2,$t1,48
    bne $t2,$zero,digit_next
    slti $t2,$t1,58
    beq $t2,$zero,digit_next
    li $t3,35
    sb $t3,0($t0)
    addiu $v0,$v0,1
digit_next:
    addiu $t0,$t0,1
    j digit_loop
trim_line:
    sb $zero,0($t0)
digit_done:
    jr $ra
