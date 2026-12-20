    .section .rodata
mensagem:
    .ascii "Ola, RISC-V!\n"
    .equ tamanho, . - mensagem

    .section .text
    .align 2
    .globl _start
    .type _start, @function

_start:
    # write(1, mensagem, tamanho)
    li a0, 1
    la a1, mensagem
    li a2, tamanho
    li a7, 64
    ecall

    # exit(0)
    li a0, 0
    li a7, 93
    ecall

    .size _start, . - _start
