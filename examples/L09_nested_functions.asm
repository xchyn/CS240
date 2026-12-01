# h(x)=5x; g(x)=x*x+x*x*x+h(x*x-x*x*x); f(x)=x*x+g(x*x).
# Input x=2 gives f(2)=-156. Safe demonstration domain: -10<=x<=10.
# f saves u and ra in 8 bytes; g saves v,u,ra in 12 bytes.
# These are classroom frames, not a complete platform ABI.
# MARS: delayed branching off, pseudo-instructions enabled.
.data
label: .asciiz "f(2) = "
nl: .asciiz "\n"
.text
.globl main
main:
    li $a0,2
    jal f
    nop
    move $t4,$v0
    la $a0,label
    li $v0,4
    syscall
    move $a0,$t4
    li $v0,1
    syscall
    la $a0,nl
    li $v0,4
    syscall
    li $v0,10
    syscall
f:
    addiu $sp,$sp,-8
    sw $ra,4($sp)
    mul $t0,$a0,$a0       # u = x*x
    sw $t0,0($sp)
    move $a0,$t0
    jal g
    nop
    lw $t0,0($sp)        # recover u after g
    addu $v0,$t0,$v0
    lw $ra,4($sp)
    addiu $sp,$sp,8
    jr $ra
    nop
g:
    addiu $sp,$sp,-12
    sw $ra,8($sp)
    mul $t0,$a0,$a0       # u = x*x
    mul $t1,$t0,$a0       # v = x*x*x
    sw $t0,4($sp)
    sw $t1,0($sp)
    subu $a0,$t0,$t1      # argument u-v
    jal h
    nop
    lw $t0,4($sp)
    lw $t1,0($sp)
    addu $v0,$v0,$t0
    addu $v0,$v0,$t1      # w+u+v
    lw $ra,8($sp)
    addiu $sp,$sp,12
    jr $ra
    nop
h:
    mul $v0,$a0,5
    jr $ra
    nop
