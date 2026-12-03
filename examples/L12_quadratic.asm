# MARS: pseudo-instructions enabled; delayed branching OFF.
# Standalone teaching example; no external includes.
# X,a,b,c each in -100..100; |result| <= 1010100.
# Input X=2,a=5,b=2,c=3 -> 27. Computes a*X*X+b*X+c directly.
.data
px: .asciiz "X (-100..100): "
pa: .asciiz "a (-100..100): "
pb: .asciiz "b (-100..100): "
pc: .asciiz "c (-100..100): "
invalid: .asciiz "Every input must be -100..100.\n"
answer: .asciiz "Polynomial = "
newline: .asciiz "\n"
.text
.globl main
main:
    la $a0, px
    jal read_bounded
    nop
    move $s0, $v0
    la $a0, pa
    jal read_bounded
    nop
    move $s1, $v0
    la $a0, pb
    jal read_bounded
    nop
    move $s2, $v0
    la $a0, pc
    jal read_bounded
    nop
    move $s3, $v0
    mul $t0, $s0, $s0      # X*X
    mul $t1, $s1, $t0      # a*X*X
    mul $t2, $s2, $s0      # b*X
    addu $t3, $t1, $t2
    addu $s4, $t3, $s3
    la $a0, answer
    li $v0, 4
    syscall
    move $a0, $s4
    li $v0, 1
    syscall
    la $a0, newline
    li $v0, 4
    syscall
    li $v0, 10
    syscall
read_bounded:              # Leaf helper; a0 prompt, v0 validated integer.
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    slti $t0, $v0, -100
    bne $t0, $zero, bad
    nop
    slti $t0, $v0, 101
    beq $t0, $zero, bad
    nop
    jr $ra
    nop
bad:
    la $a0, invalid
    li $v0, 4
    syscall
    li $v0, 10
    syscall
