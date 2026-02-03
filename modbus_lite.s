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
	.file	"modbus_lite.c"
	.text
	.align	1
	.p2align 2,,3
	.global	modbus
	.syntax unified
	.thumb
	.thumb_func
	.type	modbus, %function
modbus:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r1, .L4
	add	r1, r1, r0
	movs	r3, #0
.L3:
	ldrb	r2, [r0], #1	@ zero_extendqisi2
	cmp	r0, r1
	add	r3, r3, r2
	bne	.L3
	rsbs	r0, r3, #0
	bx	lr
.L4:
	mov	r0, r1
	bx	lr
	.size	modbus, .-modbus
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
