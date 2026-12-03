# MARS: pseudo-instructions enabled; delayed branching OFF.
# Source convention: a0=m, a1=n, t0=1, result in v1.
# Each invocation saves ra in a four-byte pedagogical frame, not full o32 ABI.
# Multiply preserves a0 and t0 by leaving them unchanged; a1 finishes as 1.
# Domain: -1000000 <= m <= 1000000, 1 <= n <= 100.
# Change only the two initial constants to try another input.
# Default 9*6 prints 54 followed by a newline.
.data
invalid_message: .asciiz "Input outside the documented range.\n"
.text
.globl main
main:
    li $s0, 9
    li $s1, 6
    blt $s0, -1000000, invalid_input
    bgt $s0, 1000000, invalid_input
    blt $s1, 1, invalid_input
    bgt $s1, 100, invalid_input
    move $a0, $s0
    move $a1, $s1
    li $t0, 1
    li $v1, 0
    jal Multiply
    move $a0, $v1
    li $v0, 1
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
invalid_input:
    la $a0, invalid_message
    li $v0, 4
    syscall
    li $v0, 10
    syscall
Multiply: addiu $sp, $sp, -4
    sw $ra, 0($sp)
    bne $a1, $t0, recursive
    move $v1, $a0
    j finish
recursive: addiu $a1, $a1, -1
    jal Multiply
    addu $v1, $a0, $v1
finish: lw $ra, 0($sp)
    addiu $sp, $sp, 4
    jr $ra
