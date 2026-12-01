# Input: one line of 0..30 printable ASCII characters; comparison is exact.
# Output: 1 for a palindrome or 0 otherwise, followed by a newline.
# MARS: pseudo-instructions enabled; delayed branching OFF.
.data
buffer: .space 32
.text
.globl main
main:
    la $a0,buffer
    li $a1,32
    li $v0,8
    syscall
    la $t0,buffer
    li $t2,10
trim_loop:
    lbu $t1,0($t0)
    beq $t1,$zero,trim_done
    beq $t1,$t2,trim_newline
    addiu $t0,$t0,1
    j trim_loop
trim_newline:
    sb $zero,0($t0)
trim_done:
    la $a0,buffer
    jal isPalindrome
    move $a0,$v0          # keep the result before selecting a service
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

isPalindrome:
    li $v0,1
    addiu $sp,$sp,-1
    sb $zero,0($sp)        # bottom sentinel
    move $t0,$a0
push_loop:
    lbu $t1,0($t0)
    beq $t1,$zero,begin_compare
    addiu $sp,$sp,-1
    sb $t1,0($sp)
    addiu $t0,$t0,1
    j push_loop
begin_compare:
    move $t0,$a0
compare_loop:
    lbu $t1,0($sp)
    addiu $sp,$sp,1
    beq $t1,$zero,palindrome_done
    lbu $t2,0($t0)
    beq $t1,$t2,compare_next
    move $v0,$zero        # remember failure but keep draining the stack
compare_next:
    addiu $t0,$t0,1
    j compare_loop
palindrome_done:
    jr $ra
