# Five-word static-to-heap copy. MARS delayed branching OFF.
# Output: one "heap source" pair per line, 1 1 through 5 5.
.data
.align 2
source: .word 1,2,3,4,5
heapPtr: .word 0
.text
.globl main
main:
li $a0,20
li $v0,9
syscall
sw $v0,heapPtr
lw $s0,heapPtr
la $t1,source
move $t2,$s0
li $t0,0
copy_loop: bge $t0,5,finished
nop
lw $t5,0($t1)
sw $t5,0($t2)
lw $a0,0($t2)
li $v0,1
syscall
li $a0,32
li $v0,11
syscall
lw $a0,0($t1)
li $v0,1
syscall
li $a0,10
li $v0,11
syscall
addiu $t1,$t1,4
addiu $t2,$t2,4
addiu $t0,$t0,1
j copy_loop
nop
finished: li $v0,10
syscall
