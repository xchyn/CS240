# MARS: pseudo-instructions enabled; delayed branching OFF.
# Standalone teaching example; no external includes.
# One-based indices i,j=1..N; entry i+j.
# N=3 -> rows 2 3 4; 3 4 5; 4 5 6. Input 1..10.
.data
prompt: .asciiz "N (1..10): "
space: .asciiz " "
newline: .asciiz "\n"
invalid: .asciiz "N must be 1..10.\n"
.text
.globl main
main:
    la $a0, prompt
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    move $s0, $v0
    slti $t0, $s0, 1
    bne $t0, $zero, bad
    nop
    slti $t0, $s0, 11
    beq $t0, $zero, bad
    nop
    li $s1, 1               # i.
row_loop:
    slt $t0, $s0, $s1
    bne $t0, $zero, done
    nop
    li $s2, 1               # Reset j for every row.
column_loop:
    slt $t0, $s0, $s2
    bne $t0, $zero, end_row
    nop
    addu $a0, $s1, $s2
    li $v0, 1
    syscall
    la $a0, space
    li $v0, 4
    syscall
    addiu $s2, $s2, 1
    j column_loop
    nop
end_row:
    la $a0, newline
    li $v0, 4
    syscall
    addiu $s1, $s1, 1
    j row_loop
    nop
bad:
    la $a0, invalid
    li $v0, 4
    syscall
done:
    li $v0, 10
    syscall
