# MARS: pseudo-instructions enabled; delayed branching OFF.
# Expected output: 270 followed by a newline.
# Save the two arguments and return address in a 16-byte teaching frame.
.text
.globl main
main:
    li $a0,200
    li $a1,50
    jal calculateBill
    move $a0,$v0
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

calculateBill:
    addiu $sp,$sp,-16
    sw $ra,12($sp)
    sw $a0,8($sp)
    sw $a1,4($sp)
    jal calculateTax
    lw $t0,8($sp)
    lw $t1,4($sp)
    addu $v0,$v0,$t0
    addu $v0,$v0,$t1
    lw $ra,12($sp)
    addiu $sp,$sp,16
    jr $ra

calculateTax:
    li $t0,10
    div $a0,$t0
    mflo $v0
    jr $ra
