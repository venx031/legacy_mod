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
	.file	"state_machine.c"
	.text
	.align	1
	.p2align 2,,3
	.global	update_state
	.syntax unified
	.thumb
	.thumb_func
	.type	update_state, %function
update_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	cbnz	r3, .L2
	lsls	r1, r1, #31
	bpl	.L1
	movs	r3, #1
	str	r3, [r0]
	bx	lr
.L2:
	lsls	r2, r3, #31
	itt	mi
	bicmi	r3, r3, #1
	strmi	r3, [r0]
.L1:
	bx	lr
	.size	update_state, .-update_state
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
