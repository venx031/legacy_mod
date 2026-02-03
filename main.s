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
	.file	"main.c"
	.text
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	movs	r3, #2
	sub	sp, sp, #44
	movs	r2, #1
	strd	r2, [sp]
	ldr	r4, .L5
	movs	r3, #0
	strd	r3, r3, [sp, #12]
	strd	r3, r3, [sp, #20]
	strd	r3, r3, [sp, #28]
	str	r3, [sp, #36]
	movs	r3, #3
	str	r3, [sp, #8]
	adds	r5, r4, #4
.L2:
	ldr	r1, [r4, #8]
	subs	r1, r1, #0
	it	ne
	movne	r1, #1
	movs	r0, #120
	bl	check_safety
	mov	r0, r4
	movs	r1, #1
	bl	check_filter
	movs	r1, #3
	mov	r0, sp
	bl	modbus
	movs	r1, #1
	mov	r0, r5
	bl	update_state
	b	.L2
.L6:
	.align	2
.L5:
	.word	.LANCHOR0
	.size	main, .-main
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	my_device, %object
	.size	my_device, 12
my_device:
	.space	12
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
