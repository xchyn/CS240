# MARS: pseudo-instructions enabled; delayed branching OFF.
# Standalone teaching example; no external includes.
# Includes the line for zero. Accepts 1..100.
# N=2 prints lines beginning 2,1,0.
.data
prompt: .asciiz "Starting bottle count (1..100): "
line: .asciiz " bottles of beer on the wall\n"
invalid: .asciiz "Input must be 1..100.\n"
.text
.globl main
main:
    la $a0, prompt
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    move $s0, $v0
    blez $s0, bad
    nop
    slti $t0, $s0, 101
    beq $t0, $zero, bad
    nop
loop:
    move $a0, $s0
    li $v0, 1
    syscall
    la $a0, line
    li $v0, 4
    syscall
    beq $s0, $zero, done
    nop
    addiu $s0, $s0, -1
    j loop
    nop
bad:
    la $a0, invalid
    li $v0, 4
    syscall
done:
    li $v0, 10
    syscall
