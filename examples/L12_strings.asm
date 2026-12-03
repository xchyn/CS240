# MARS: pseudo-instructions enabled; delayed branching OFF.
# Standalone string practice: length, case, and vowel selection.
# ASCII input, at most 126 characters per line. Ties choose first string.
# Each operation uses the ORIGINAL first string; uppercase goes to outbuf.
# Input first JakE@123a, second World:
# Longer: JakE@123a / Length: 9 / Uppercase: JAKE@123A
# Vowels: aEa / Unique vowels: ae
.data
first: .space 128
second: .space 128
outbuf: .space 128
p1: .asciiz "First ASCII string (at most 126 characters): "
p2: .asciiz "Second ASCII string (at most 126 characters): "
longer: .asciiz "Longer: "
length_label: .asciiz "Length: "
upper_label: .asciiz "Uppercase: "
vowel_label: .asciiz "Vowels: "
unique_label: .asciiz "Unique vowels: "
newline: .asciiz "\n"
too_long: .asciiz "Input is too long; restart with at most 126 characters per line.\n"
.text
.globl main
main:
    la $a0, p1
    li $v0, 4
    syscall
    la $a0, first
    li $a1, 128
    li $v0, 8
    syscall
    la $a0, first
    jal trim_length
    nop
    move $s0, $v0          # First length, excluding newline and NUL.
    la $a0, p2
    li $v0, 4
    syscall
    la $a0, second
    li $a1, 128
    li $v0, 8
    syscall
    la $a0, second
    jal trim_length
    nop
    move $s1, $v0
    la $s2, first
    move $s3, $s0
    slt $t0, $s0, $s1
    beq $t0, $zero, print_longer
    nop
    la $s2, second
    move $s3, $s1
print_longer:
    la $a0, longer
    li $v0, 4
    syscall
    move $a0, $s2
    li $v0, 4
    syscall
    la $a0, newline
    li $v0, 4
    syscall
    la $a0, length_label
    li $v0, 4
    syscall
    move $a0, $s3
    li $v0, 1
    syscall
    la $a0, newline
    li $v0, 4
    syscall
    la $t0, first
    la $t1, outbuf
upper_loop:
    lbu $t2, 0($t0)
    beq $t2, $zero, upper_done
    nop
    slti $t3, $t2, 97     # Below 'a'?
    bne $t3, $zero, store_upper
    nop
    slti $t3, $t2, 123    # At or below 'z'?
    beq $t3, $zero, store_upper
    nop
    addiu $t2, $t2, -32
store_upper:
    sb $t2, 0($t1)
    addiu $t0, $t0, 1
    addiu $t1, $t1, 1
    j upper_loop
    nop
upper_done:
    sb $zero, 0($t1)
    la $a0, upper_label
    li $v0, 4
    syscall
    la $a0, outbuf
    li $v0, 4
    syscall
    la $a0, newline
    li $v0, 4
    syscall
    la $a0, vowel_label
    li $v0, 4
    syscall
    la $s2, first
all_vowels_loop:
    lbu $s3, 0($s2)
    beq $s3, $zero, all_vowels_done
    nop
    move $a0, $s3
    jal vowel_bit           # v0 = membership bit or zero; v1 = lowercase byte.
    nop
    beq $v0, $zero, all_vowels_next
    nop
    move $a0, $s3           # Preserve original case in this output.
    li $v0, 11
    syscall
all_vowels_next:
    addiu $s2, $s2, 1
    j all_vowels_loop
    nop
all_vowels_done:
    la $a0, newline
    li $v0, 4
    syscall
    la $a0, unique_label
    li $v0, 4
    syscall
    la $s2, first
    move $s4, $zero         # Seen bit mask: a=1,e=2,i=4,o=8,u=16.
unique_loop:
    lbu $a0, 0($s2)
    beq $a0, $zero, done
    nop
    jal vowel_bit
    nop
    beq $v0, $zero, unique_next
    nop
    and $t0, $s4, $v0
    bne $t0, $zero, unique_next
    nop
    or $s4, $s4, $v0
    move $a0, $v1
    li $v0, 11
    syscall
unique_next:
    addiu $s2, $s2, 1
    j unique_loop
    nop
done:
    la $a0, newline
    li $v0, 4
    syscall
    li $v0, 10
    syscall
# a0 points to input. Remove newline; return length in v0.
trim_length:
    move $t0, $a0
    move $v0, $zero
trim_loop:
    lbu $t1, 0($t0)
    beq $t1, $zero, trim_return
    nop
    li $t2, 10
    beq $t1, $t2, trim_newline
    nop
    addiu $t0, $t0, 1
    addiu $v0, $v0, 1
    j trim_loop
    nop
trim_newline:
    sb $zero, 0($t0)
trim_return:
    slti $t2, $v0, 127
    beq $t2, $zero, input_too_long
    nop
    jr $ra
    nop
input_too_long:
    la $a0, too_long
    li $v0, 4
    syscall
    li $v0, 10
    syscall
# Leaf helper, a0=ASCII byte. v0=0 or vowel bit; v1=lowercase form.
# OR 32 may alter punctuation, but cannot turn ASCII punctuation into a vowel.
vowel_bit:
    ori $v1, $a0, 32
    move $v0, $zero
    li $t0, 97
    beq $v1, $t0, vowel_a
    nop
    li $t0, 101
    beq $v1, $t0, vowel_e
    nop
    li $t0, 105
    beq $v1, $t0, vowel_i
    nop
    li $t0, 111
    beq $v1, $t0, vowel_o
    nop
    li $t0, 117
    beq $v1, $t0, vowel_u
    nop
    jr $ra
    nop
vowel_a:
    li $v0, 1
    jr $ra
    nop
vowel_e:
    li $v0, 2
    jr $ra
    nop
vowel_i:
    li $v0, 4
    jr $ra
    nop
vowel_o:
    li $v0, 8
    jr $ra
    nop
vowel_u:
    li $v0, 16
    jr $ra
    nop
