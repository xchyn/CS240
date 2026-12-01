# Input: quantity in 1..10, then unitPrice in 1..50, one per line.
# Output: discounted item cost plus conditional shipping, then newline.
# MARS: pseudo-instructions enabled; delayed branching OFF.
.text
.globl main
main:
    li $v0,5
    syscall
    move $s0,$v0           # retain quantity while reading price
    li $v0,5
    syscall
    move $a1,$v0           # unitPrice
    move $a0,$s0           # quantity
    jal orderTotal
    move $a0,$v0          # keep the result before selecting a service
    li $v0,1
    syscall
    li $a0,10
    li $v0,11
    syscall
    li $v0,10
    syscall

orderTotal:
    addiu $sp,$sp,-8
    sw $ra,4($sp)
    sw $a0,0($sp)          # quantity is needed after netCost
    jal netCost
    lw $t0,0($sp)
    slti $t1,$t0,5
    beq $t1,$zero,shipping_done
    addiu $v0,$v0,6
shipping_done:
    lw $ra,4($sp)
    addiu $sp,$sp,8
    jr $ra

netCost:
    addiu $sp,$sp,-8
    sw $ra,4($sp)
    mul $t0,$a0,$a1
    sw $t0,0($sp)          # subtotal survives discountFor
    move $a0,$t0
    jal discountFor
    lw $t0,0($sp)
    subu $v0,$t0,$v0
    lw $ra,4($sp)
    addiu $sp,$sp,8
    jr $ra

discountFor:
    slti $t0,$a0,100
    beq $t0,$zero,discount_yes
    move $v0,$zero
    jr $ra
discount_yes:
    li $v0,10
    jr $ra
