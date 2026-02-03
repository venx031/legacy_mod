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
	.file	"input_filter.c"
	.text
	.align	1
	.p2align 2,,3
	.global	check_filter
	.syntax unified
	.thumb
	.thumb_func
	.type	check_filter, %function
check_filter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L6
	cbz	r0, .L2
	ldr	r2, [r3]
	cmp	r2, #49
	bhi	.L3
	ldr	r2, [r3]
	adds	r2, r2, #1
	str	r2, [r3]
	bx	lr
.L2:
	str	r0, [r3]
	strb	r0, [r3, #4]
	bx	lr
.L3:
	movs	r2, #1
	strb	r2, [r3, #4]
	bx	lr
.L7:
	.align	2
.L6:
	.word	.LANCHOR0
	.size	check_filter, .-check_filter
	.global	shield_closed
	.global	count
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	count, %object
	.size	count, 4
count:
	.space	4
	.type	shield_closed, %object
	.size	shield_closed, 1
shield_closed:
	.space	1
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
