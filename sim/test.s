.option norvc
.section .text
.globl _start

_start:
	addi x1, x0, 10
	addi x2, x0, 76

	add x3, x1, x2		# x3 = x1 + x2 = 86
	sub x4, x2, x1		# x4 = x2 - x1 = 66

	addi x5, x0, 66
	beq x4, x5, skip
	addi x5, x0, 11

skip:
	sw x2, 0(x0)		# mem[0] = 76
	sw x3, 4(x0)		# mem[4] = 86
	lw x7, 0(x0)		# x7 = mem[0]
	lw x8, 4(x0)		# x8 = mem[4]

loop:
	jal x0, loop				
