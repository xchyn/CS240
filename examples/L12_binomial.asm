# MARS: pseudo-instructions enabled; delayed branching OFF.
# Standalone teaching example; no external includes.
# Binomial row C(N,k), k=0..N. Domain N=0..12.
# N=4 -> 1 4 6 4 1. Pascal updates run right-to-left.
.data
row: .space 52             # 13 words, initialized below.
prompt: .asciiz "Binomial row N (0..12): "
space: .asciiz " "
newline: .asciiz "\n"
invalid: .asciiz "N must be 0..12.\n"
.text
.globl main
main:
    la $a0, prompt
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    move $s0, $v0
    bltz $s0, bad
    nop
    slti $t0, $s0, 13
    beq $t0, $zero, bad
    nop
    la $s1, row
    move $t0, $zero
clear_loop:
    li $t1, 13
    beq $t0, $t1, start_rows
    nop
    sll $t1, $t0, 2
    addu $t1, $s1, $t1
    sw $zero, 0($t1)
    addiu $t0, $t0, 1
    j clear_loop
    nop
start_rows:
    li $t0, 1
    sw $t0, 0($s1)         # Row zero is [1].
    li $s2, 1              # r.
next_row:
    slt $t0, $s0, $s2
    bne $t0, $zero, print_setup
    nop
    move $t2, $s2          # k = r.
update:
    beq $t2, $zero, end_update
    nop
    sll $t3, $t2, 2
    addu $t3, $s1, $t3
    lw $t4, 0($t3)
    lw $t5, -4($t3)
    addu $t4, $t4, $t5
    sw $t4, 0($t3)
    addiu $t2, $t2, -1
    j update
    nop
end_update:
    addiu $s2, $s2, 1
    j next_row
    nop
print_setup:
    move $t2, $zero
print_loop:
    slt $t0, $s0, $t2
    bne $t0, $zero, print_done
    nop
    sll $t3, $t2, 2
    addu $t3, $s1, $t3
    lw $a0, 0($t3)
    li $v0, 1
    syscall
    la $a0, space
    li $v0, 4
    syscall
    addiu $t2, $t2, 1
    j print_loop
    nop
print_done:
    la $a0, newline
    li $v0, 4
    syscall
    j done
    nop
bad:
    la $a0, invalid
    li $v0, 4
    syscall
done:
    li $v0, 10
    syscall
