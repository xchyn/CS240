# Eight-byte source-style record: age=23, gender=M, classCode=J.
.data
age_label: .asciiz "Age = "
gender_label: .asciiz "\nGender = "
class_label: .asciiz "\nClass = "
.text
.globl main
main:
li $a0,8
li $v0,9
syscall
move $s1,$v0
li $t0,23
sw $t0,0($s1)
li $t0,77            # ASCII M
sb $t0,4($s1)
li $t0,74            # ASCII J
sb $t0,5($s1)
la $a0,age_label
li $v0,4
syscall
lw $a0,0($s1)
li $v0,1
syscall
la $a0,gender_label
li $v0,4
syscall
lbu $a0,4($s1)
li $v0,11
syscall
la $a0,class_label
li $v0,4
syscall
lbu $a0,5($s1)
li $v0,11
syscall
li $a0,10
syscall
li $v0,10
syscall
