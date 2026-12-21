    .section .rodata
    .globl gmmsg
gmmsg:
    .asciz "hello\n"
    .section .text,"ax",@progbits
    .globl gmgetptr
    .type gmgetptr,@function
gmgetptr:
    lis %r3, gmmsg@ha
    addi %r3, %r3, gmmsg@l
    blr
