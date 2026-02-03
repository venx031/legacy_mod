	.cpu cortex-m4
	.arch armv7e-m
	.fpu softvfp
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 2
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"check_safety.c"
	.text
	.align	1
	.p2align 2,,3
	.global	check_safety
	.syntax unified
	.thumb
	.thumb_func
	.type	check_safety, %function
check_safety:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #99
	ldr	r3, .L8
	bls	.L2
	cbz	r1, .L2
	movs	r2, #1
	str	r2, [r3]
	bx	lr
.L2:
	movs	r2, #0
	str	r2, [r3]
	bx	lr
.L9:
	.align	2
.L8:
	.word	.LANCHOR0
	.size	check_safety, .-check_safety
	.global	state
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	state, %object
	.size	state, 4
state:
	.space	4
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
