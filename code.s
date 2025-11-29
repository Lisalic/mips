.data
prompt:     .asciiz "Enter an integer N (N >= 22): "
errmsg:     .asciiz "Illegal Number!\n"
newline:    .asciiz "\n"
.text
input_loop: # Display prompt for user input
    li $v0, 4
    la $a0, prompt
    syscall