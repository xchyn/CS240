# Byte-stack reversal, with captured newline removed.
# No function calls/word stack accesses while sp is temporarily byte-aligned.
# This is a local byte-stack exercise, not an ABI-conforming call frame.
# Every pushed byte (including sentinel) is popped; sp is restored exactly.
.data
prompt: .asciiz "Text (at most 126 ASCII characters recommended): "
label: .asciiz "Stack reversed: "
buffer: .space 128
nl: .asciiz "\n"
.text
.globl main
main:
    li $v0,4
    la $a0,prompt
    syscall
    li $v0,8
    la $a0,buffer
    li $a1,128
    syscall
    la $t1,buffer
trim:
    lbu $t0,0($t1)
    beq $t0,$zero,begin_push
    nop
    beq $t0,10,trim_done
    nop
    addiu $t1,$t1,1
    j trim
    nop
trim_done:
    sb $zero,0($t1)
begin_push:
    addiu $sp,$sp,-1
    sb $zero,0($sp)        # sentinel is pushed first
    la $t1,buffer
push_loop:
    lbu $t0,0($t1)
    beq $t0,$zero,begin_pop
    nop
    addiu $sp,$sp,-1
    sb $t0,0($sp)
    addiu $t1,$t1,1
    j push_loop
    nop
begin_pop:
    la $t1,buffer
pop_loop:
    lbu $t0,0($sp)
    addiu $sp,$sp,1
    beq $t0,$zero,done
    nop
    sb $t0,0($t1)
    addiu $t1,$t1,1
    j pop_loop
    nop
done:
    sb $zero,0($t1)
    li $v0,4
    la $a0,label
    syscall
    la $a0,buffer
    syscall
    la $a0,nl
    syscall
    li $v0,10
    syscall
