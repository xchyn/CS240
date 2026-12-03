# MARS: pseudo-instructions enabled; delayed branching OFF.
# Input: unsigned value in 0..255.
.text
.globl main
main:
    li $v0,5
    syscall
    move $a0,$v0
    jal countBits
    move $a0,$v0
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

countBits:
    li $v0,0
bit_loop:
    beq $a0,$zero,bit_done
    andi $t0,$a0,1
    addu $v0,$v0,$t0
    srl $a0,$a0,1
    j bit_loop
bit_done:
    jr $ra
