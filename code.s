.data
prompt:     .asciiz "Enter an integer N (N >= 22): "
errmsg:     .asciiz "Illegal Number!\n"
newline:    .asciiz "\n"
.text
.globl main
main:
input_loop: # Display prompt for user input
    li $v0, 4
    la $a0, prompt
    syscall
    #read and store integer N
    li $v0, 5
    syscall
    move $t0, $v0        
    li $t5, 22 #load integer 22
    slt $t6, $t0, $t5  #check if N < 22 
    bne $t6, $zero, illegal # go to output error message if N<22
    j fib_start  #go to start fibonacci computation
illegal:
    li $v0, 4
    la $a0, errmsg #output error message
    syscall
    j input_loop #go back to input_loop 
fib_start:
    move $t3, $t0        # $t3 = counter = N
    li $t1, 0            # $t1 = F0
    li $t2, 1            # $t2 = F1
fib_loop:
    li $v0, 1 #print integer
    move $a0, $t1
    syscall #print current fibonacci number 
    li $v0, 4
    la $a0, newline
    syscall #print newline character
    add $t4, $t1, $t2 #compute new fibonacci number
    move $t1, $t2 #move next fibonacci number to print in next loop
    move $t2, $t4 #move new fibonacci number to next position
    addi $t3, $t3, -1
    bgtz $t3, fib_loop

    li $v0, 10
    syscall #exit program