
kernel.elf:     file format elf32-littlearm


Disassembly of section .start_sec:

00010000 <_start>:
   10000:	e59f1030 	ldr	r1, [pc, #48]	@ 10038 <jump_stack+0x10>
   10004:	e59f2030 	ldr	r2, [pc, #48]	@ 1003c <jump_stack+0x14>
   10008:	e3a03000 	mov	r3, #0
   1000c:	e1510002 	cmp	r1, r2
   10010:	b8a10008 	stmialt	r1!, {r3}
   10014:	bafffffc 	blt	1000c <_start+0xc>
   10018:	e32ff0d3 	msr	CPSR_fsxc, #211	@ 0xd3
   1001c:	e59fd01c 	ldr	sp, [pc, #28]	@ 10040 <jump_stack+0x18>
   10020:	eb0000f9 	bl	1040c <start>
   10024:	eafffffe 	b	10024 <_start+0x24>

00010028 <jump_stack>:
   10028:	e1a0000d 	mov	r0, sp
   1002c:	e2800102 	add	r0, r0, #-2147483648	@ 0x80000000
   10030:	e1a0d000 	mov	sp, r0
   10034:	e1a0f00e 	mov	pc, lr
   10038:	00010570 	.word	0x00010570
   1003c:	00019000 	.word	0x00019000
   10040:	00012000 	.word	0x00012000

00010044 <_uart_putc>:
   10044:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
   10048:	e28db000 	add	fp, sp, #0
   1004c:	e24dd014 	sub	sp, sp, #20
   10050:	e50b0010 	str	r0, [fp, #-16]
   10054:	e59f3020 	ldr	r3, [pc, #32]	@ 1007c <_uart_putc+0x38>
   10058:	e50b3008 	str	r3, [fp, #-8]
   1005c:	e51b3010 	ldr	r3, [fp, #-16]
   10060:	e6ef2073 	uxtb	r2, r3
   10064:	e51b3008 	ldr	r3, [fp, #-8]
   10068:	e5c32000 	strb	r2, [r3]
   1006c:	e1a00000 	nop			@ (mov r0, r0)
   10070:	e28bd000 	add	sp, fp, #0
   10074:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
   10078:	e12fff1e 	bx	lr
   1007c:	101f1000 	.word	0x101f1000

00010080 <_puts>:
   10080:	e92d4800 	push	{fp, lr}
   10084:	e28db004 	add	fp, sp, #4
   10088:	e24dd008 	sub	sp, sp, #8
   1008c:	e50b0008 	str	r0, [fp, #-8]
   10090:	ea000006 	b	100b0 <_puts+0x30>
   10094:	e51b3008 	ldr	r3, [fp, #-8]
   10098:	e5d33000 	ldrb	r3, [r3]
   1009c:	e1a00003 	mov	r0, r3
   100a0:	ebffffe7 	bl	10044 <_uart_putc>
   100a4:	e51b3008 	ldr	r3, [fp, #-8]
   100a8:	e2833001 	add	r3, r3, #1
   100ac:	e50b3008 	str	r3, [fp, #-8]
   100b0:	e51b3008 	ldr	r3, [fp, #-8]
   100b4:	e5d33000 	ldrb	r3, [r3]
   100b8:	e3530000 	cmp	r3, #0
   100bc:	1afffff4 	bne	10094 <_puts+0x14>
   100c0:	e1a00000 	nop			@ (mov r0, r0)
   100c4:	e1a00000 	nop			@ (mov r0, r0)
   100c8:	e24bd004 	sub	sp, fp, #4
   100cc:	e8bd8800 	pop	{fp, pc}

000100d0 <_putint>:
   100d0:	e92d4800 	push	{fp, lr}
   100d4:	e28db004 	add	fp, sp, #4
   100d8:	e24dd018 	sub	sp, sp, #24
   100dc:	e50b0010 	str	r0, [fp, #-16]
   100e0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
   100e4:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
   100e8:	e59f307c 	ldr	r3, [pc, #124]	@ 1016c <_putint+0x9c>
   100ec:	e50b300c 	str	r3, [fp, #-12]
   100f0:	e51b3010 	ldr	r3, [fp, #-16]
   100f4:	e3530000 	cmp	r3, #0
   100f8:	0a000001 	beq	10104 <_putint+0x34>
   100fc:	e51b0010 	ldr	r0, [fp, #-16]
   10100:	ebffffde 	bl	10080 <_puts>
   10104:	e3a0301c 	mov	r3, #28
   10108:	e50b3008 	str	r3, [fp, #-8]
   1010c:	ea00000b 	b	10140 <_putint+0x70>
   10110:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
   10114:	e51b3008 	ldr	r3, [fp, #-8]
   10118:	e1a03332 	lsr	r3, r2, r3
   1011c:	e203300f 	and	r3, r3, #15
   10120:	e51b200c 	ldr	r2, [fp, #-12]
   10124:	e0823003 	add	r3, r2, r3
   10128:	e5d33000 	ldrb	r3, [r3]
   1012c:	e1a00003 	mov	r0, r3
   10130:	ebffffc3 	bl	10044 <_uart_putc>
   10134:	e51b3008 	ldr	r3, [fp, #-8]
   10138:	e2433004 	sub	r3, r3, #4
   1013c:	e50b3008 	str	r3, [fp, #-8]
   10140:	e51b3008 	ldr	r3, [fp, #-8]
   10144:	e3530000 	cmp	r3, #0
   10148:	aafffff0 	bge	10110 <_putint+0x40>
   1014c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
   10150:	e3530000 	cmp	r3, #0
   10154:	0a000001 	beq	10160 <_putint+0x90>
   10158:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
   1015c:	ebffffc7 	bl	10080 <_puts>
   10160:	e1a00000 	nop			@ (mov r0, r0)
   10164:	e24bd004 	sub	sp, fp, #4
   10168:	e8bd8800 	pop	{fp, pc}
   1016c:	000104f8 	.word	0x000104f8

00010170 <get_pde>:
   10170:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
   10174:	e28db000 	add	fp, sp, #0
   10178:	e24dd00c 	sub	sp, sp, #12
   1017c:	e50b0008 	str	r0, [fp, #-8]
   10180:	e51b3008 	ldr	r3, [fp, #-8]
   10184:	e1a03a23 	lsr	r3, r3, #20
   10188:	e50b3008 	str	r3, [fp, #-8]
   1018c:	e59f3020 	ldr	r3, [pc, #32]	@ 101b4 <get_pde+0x44>
   10190:	e5932000 	ldr	r2, [r3]
   10194:	e51b3008 	ldr	r3, [fp, #-8]
   10198:	e1a03103 	lsl	r3, r3, #2
   1019c:	e0823003 	add	r3, r2, r3
   101a0:	e5933000 	ldr	r3, [r3]
   101a4:	e1a00003 	mov	r0, r3
   101a8:	e28bd000 	add	sp, fp, #0
   101ac:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
   101b0:	e12fff1e 	bx	lr
   101b4:	00010568 	.word	0x00010568

000101b8 <set_bootpgtbl>:
   101b8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
   101bc:	e28db000 	add	fp, sp, #0
   101c0:	e24dd01c 	sub	sp, sp, #28
   101c4:	e50b0010 	str	r0, [fp, #-16]
   101c8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
   101cc:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
   101d0:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
   101d4:	e51b3010 	ldr	r3, [fp, #-16]
   101d8:	e1a03a23 	lsr	r3, r3, #20
   101dc:	e50b3010 	str	r3, [fp, #-16]
   101e0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
   101e4:	e1a03a23 	lsr	r3, r3, #20
   101e8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
   101ec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
   101f0:	e1a03a23 	lsr	r3, r3, #20
   101f4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
   101f8:	e3a03000 	mov	r3, #0
   101fc:	e50b300c 	str	r3, [fp, #-12]
   10200:	ea000029 	b	102ac <set_bootpgtbl+0xf4>
   10204:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
   10208:	e1a03a03 	lsl	r3, r3, #20
   1020c:	e50b3008 	str	r3, [fp, #-8]
   10210:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
   10214:	e3530000 	cmp	r3, #0
   10218:	1a000004 	bne	10230 <set_bootpgtbl+0x78>
   1021c:	e51b3008 	ldr	r3, [fp, #-8]
   10220:	e3833b01 	orr	r3, r3, #1024	@ 0x400
   10224:	e383300e 	orr	r3, r3, #14
   10228:	e50b3008 	str	r3, [fp, #-8]
   1022c:	ea000003 	b	10240 <set_bootpgtbl+0x88>
   10230:	e51b3008 	ldr	r3, [fp, #-8]
   10234:	e3833b01 	orr	r3, r3, #1024	@ 0x400
   10238:	e3833002 	orr	r3, r3, #2
   1023c:	e50b3008 	str	r3, [fp, #-8]
   10240:	e51b3010 	ldr	r3, [fp, #-16]
   10244:	e35300ff 	cmp	r3, #255	@ 0xff
   10248:	8a000007 	bhi	1026c <set_bootpgtbl+0xb4>
   1024c:	e59f307c 	ldr	r3, [pc, #124]	@ 102d0 <set_bootpgtbl+0x118>
   10250:	e5932000 	ldr	r2, [r3]
   10254:	e51b3010 	ldr	r3, [fp, #-16]
   10258:	e1a03103 	lsl	r3, r3, #2
   1025c:	e0823003 	add	r3, r2, r3
   10260:	e51b2008 	ldr	r2, [fp, #-8]
   10264:	e5832000 	str	r2, [r3]
   10268:	ea000006 	b	10288 <set_bootpgtbl+0xd0>
   1026c:	e59f3060 	ldr	r3, [pc, #96]	@ 102d4 <set_bootpgtbl+0x11c>
   10270:	e5932000 	ldr	r2, [r3]
   10274:	e51b3010 	ldr	r3, [fp, #-16]
   10278:	e1a03103 	lsl	r3, r3, #2
   1027c:	e0823003 	add	r3, r2, r3
   10280:	e51b2008 	ldr	r2, [fp, #-8]
   10284:	e5832000 	str	r2, [r3]
   10288:	e51b3010 	ldr	r3, [fp, #-16]
   1028c:	e2833001 	add	r3, r3, #1
   10290:	e50b3010 	str	r3, [fp, #-16]
   10294:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
   10298:	e2833001 	add	r3, r3, #1
   1029c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
   102a0:	e51b300c 	ldr	r3, [fp, #-12]
   102a4:	e2833001 	add	r3, r3, #1
   102a8:	e50b300c 	str	r3, [fp, #-12]
   102ac:	e51b300c 	ldr	r3, [fp, #-12]
   102b0:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
   102b4:	e1520003 	cmp	r2, r3
   102b8:	8affffd1 	bhi	10204 <set_bootpgtbl+0x4c>
   102bc:	e1a00000 	nop			@ (mov r0, r0)
   102c0:	e1a00000 	nop			@ (mov r0, r0)
   102c4:	e28bd000 	add	sp, fp, #0
   102c8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
   102cc:	e12fff1e 	bx	lr
   102d0:	0001056c 	.word	0x0001056c
   102d4:	00010568 	.word	0x00010568

000102d8 <_flush_all>:
   102d8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
   102dc:	e28db000 	add	fp, sp, #0
   102e0:	e24dd00c 	sub	sp, sp, #12
   102e4:	e3a03000 	mov	r3, #0
   102e8:	e50b3008 	str	r3, [fp, #-8]
   102ec:	e51b3008 	ldr	r3, [fp, #-8]
   102f0:	ee083f17 	mcr	15, 0, r3, cr8, cr7, {0}
   102f4:	e1a00000 	nop			@ (mov r0, r0)
   102f8:	e28bd000 	add	sp, fp, #0
   102fc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
   10300:	e12fff1e 	bx	lr

00010304 <load_pgtlb>:
   10304:	e92d4800 	push	{fp, lr}
   10308:	e28db004 	add	fp, sp, #4
   1030c:	e24dd018 	sub	sp, sp, #24
   10310:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
   10314:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
   10318:	ee103f10 	mrc	15, 0, r3, cr0, cr0, {0}
   1031c:	e50b3008 	str	r3, [fp, #-8]
   10320:	e51b3008 	ldr	r3, [fp, #-8]
   10324:	e1a03823 	lsr	r3, r3, #16
   10328:	e6ef3073 	uxtb	r3, r3
   1032c:	e203300f 	and	r3, r3, #15
   10330:	e54b3009 	strb	r3, [fp, #-9]
   10334:	e55b3009 	ldrb	r3, [fp, #-9]
   10338:	e3530007 	cmp	r3, #7
   1033c:	0a000004 	beq	10354 <load_pgtlb+0x50>
   10340:	e55b3009 	ldrb	r3, [fp, #-9]
   10344:	e353000f 	cmp	r3, #15
   10348:	0a000001 	beq	10354 <load_pgtlb+0x50>
   1034c:	e59f0074 	ldr	r0, [pc, #116]	@ 103c8 <load_pgtlb+0xc4>
   10350:	ebffff4a 	bl	10080 <_puts>
   10354:	e59f3070 	ldr	r3, [pc, #112]	@ 103cc <load_pgtlb+0xc8>
   10358:	e50b3010 	str	r3, [fp, #-16]
   1035c:	e51b3010 	ldr	r3, [fp, #-16]
   10360:	ee033f10 	mcr	15, 0, r3, cr3, cr0, {0}
   10364:	e3a03004 	mov	r3, #4
   10368:	e50b3010 	str	r3, [fp, #-16]
   1036c:	e51b3010 	ldr	r3, [fp, #-16]
   10370:	ee023f50 	mcr	15, 0, r3, cr2, cr0, {2}
   10374:	e59f3054 	ldr	r3, [pc, #84]	@ 103d0 <load_pgtlb+0xcc>
   10378:	e5933000 	ldr	r3, [r3]
   1037c:	e50b3010 	str	r3, [fp, #-16]
   10380:	e51b3010 	ldr	r3, [fp, #-16]
   10384:	ee023f30 	mcr	15, 0, r3, cr2, cr0, {1}
   10388:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
   1038c:	e50b3010 	str	r3, [fp, #-16]
   10390:	e51b3010 	ldr	r3, [fp, #-16]
   10394:	ee023f10 	mcr	15, 0, r3, cr2, cr0, {0}
   10398:	ee113f10 	mrc	15, 0, r3, cr1, cr0, {0}
   1039c:	e50b3010 	str	r3, [fp, #-16]
   103a0:	e51b2010 	ldr	r2, [fp, #-16]
   103a4:	e59f3028 	ldr	r3, [pc, #40]	@ 103d4 <load_pgtlb+0xd0>
   103a8:	e1823003 	orr	r3, r2, r3
   103ac:	e50b3010 	str	r3, [fp, #-16]
   103b0:	e51b3010 	ldr	r3, [fp, #-16]
   103b4:	ee013f10 	mcr	15, 0, r3, cr1, cr0, {0}
   103b8:	ebffffc6 	bl	102d8 <_flush_all>
   103bc:	e1a00000 	nop			@ (mov r0, r0)
   103c0:	e24bd004 	sub	sp, fp, #4
   103c4:	e8bd8800 	pop	{fp, pc}
   103c8:	0001050c 	.word	0x0001050c
   103cc:	55555555 	.word	0x55555555
   103d0:	00010568 	.word	0x00010568
   103d4:	0080300d 	.word	0x0080300d

000103d8 <clear_bss>:
   103d8:	e92d4800 	push	{fp, lr}
   103dc:	e28db004 	add	fp, sp, #4
   103e0:	e59f201c 	ldr	r2, [pc, #28]	@ 10404 <clear_bss+0x2c>
   103e4:	e59f301c 	ldr	r3, [pc, #28]	@ 10408 <clear_bss+0x30>
   103e8:	e0423003 	sub	r3, r2, r3
   103ec:	e1a02003 	mov	r2, r3
   103f0:	e3a01000 	mov	r1, #0
   103f4:	e59f000c 	ldr	r0, [pc, #12]	@ 10408 <clear_bss+0x30>
   103f8:	eb000038 	bl	104e0 <__memset_veneer>
   103fc:	e1a00000 	nop			@ (mov r0, r0)
   10400:	e8bd8800 	pop	{fp, pc}
   10404:	800b1000 	.word	0x800b1000
   10408:	800aa0c0 	.word	0x800aa0c0

0001040c <start>:
   1040c:	e92d4800 	push	{fp, lr}
   10410:	e28db004 	add	fp, sp, #4
   10414:	e24dd008 	sub	sp, sp, #8
   10418:	e59f00a4 	ldr	r0, [pc, #164]	@ 104c4 <start+0xb8>
   1041c:	ebffff17 	bl	10080 <_puts>
   10420:	e3a03000 	mov	r3, #0
   10424:	e3a02601 	mov	r2, #1048576	@ 0x100000
   10428:	e3a01000 	mov	r1, #0
   1042c:	e3a00000 	mov	r0, #0
   10430:	ebffff60 	bl	101b8 <set_bootpgtbl>
   10434:	e3a03000 	mov	r3, #0
   10438:	e3a02601 	mov	r2, #1048576	@ 0x100000
   1043c:	e3a01000 	mov	r1, #0
   10440:	e3a00102 	mov	r0, #-2147483648	@ 0x80000000
   10444:	ebffff5b 	bl	101b8 <set_bootpgtbl>
   10448:	e59f3078 	ldr	r3, [pc, #120]	@ 104c8 <start+0xbc>
   1044c:	e50b3008 	str	r3, [fp, #-8]
   10450:	e59f2074 	ldr	r2, [pc, #116]	@ 104cc <start+0xc0>
   10454:	e51b3008 	ldr	r3, [fp, #-8]
   10458:	e1530002 	cmp	r3, r2
   1045c:	8a000001 	bhi	10468 <start+0x5c>
   10460:	e59f0068 	ldr	r0, [pc, #104]	@ 104d0 <start+0xc4>
   10464:	eb00001f 	bl	104e8 <__cprintf_veneer>
   10468:	e3a03000 	mov	r3, #0
   1046c:	e3a02601 	mov	r2, #1048576	@ 0x100000
   10470:	e3a01000 	mov	r1, #0
   10474:	e59f0058 	ldr	r0, [pc, #88]	@ 104d4 <start+0xc8>
   10478:	ebffff4e 	bl	101b8 <set_bootpgtbl>
   1047c:	e3a03001 	mov	r3, #1
   10480:	e3a02302 	mov	r2, #134217728	@ 0x8000000
   10484:	e3a01201 	mov	r1, #268435456	@ 0x10000000
   10488:	e3a00209 	mov	r0, #-1879048192	@ 0x90000000
   1048c:	ebffff49 	bl	101b8 <set_bootpgtbl>
   10490:	e59f3040 	ldr	r3, [pc, #64]	@ 104d8 <start+0xcc>
   10494:	e5933000 	ldr	r3, [r3]
   10498:	e59f203c 	ldr	r2, [pc, #60]	@ 104dc <start+0xd0>
   1049c:	e5922000 	ldr	r2, [r2]
   104a0:	e1a01002 	mov	r1, r2
   104a4:	e1a00003 	mov	r0, r3
   104a8:	ebffff95 	bl	10304 <load_pgtlb>
   104ac:	ebfffedd 	bl	10028 <jump_stack>
   104b0:	ebffffc8 	bl	103d8 <clear_bss>
   104b4:	eb00000d 	bl	104f0 <__kmain_veneer>
   104b8:	e1a00000 	nop			@ (mov r0, r0)
   104bc:	e24bd004 	sub	sp, fp, #4
   104c0:	e8bd8800 	pop	{fp, pc}
   104c4:	00010524 	.word	0x00010524
   104c8:	800f0000 	.word	0x800f0000
   104cc:	800b1000 	.word	0x800b1000
   104d0:	00010540 	.word	0x00010540
   104d4:	ffff0000 	.word	0xffff0000
   104d8:	00010568 	.word	0x00010568
   104dc:	0001056c 	.word	0x0001056c

000104e0 <__memset_veneer>:
   104e0:	e51ff004 	ldr	pc, [pc, #-4]	@ 104e4 <__memset_veneer+0x4>
   104e4:	80020000 	.word	0x80020000

000104e8 <__cprintf_veneer>:
   104e8:	e51ff004 	ldr	pc, [pc, #-4]	@ 104ec <__cprintf_veneer+0x4>
   104ec:	80021894 	.word	0x80021894

000104f0 <__kmain_veneer>:
   104f0:	e51ff004 	ldr	pc, [pc, #-4]	@ 104f4 <__kmain_veneer+0x4>
   104f4:	800245ec 	.word	0x800245ec
   104f8:	33323130 	.word	0x33323130
   104fc:	37363534 	.word	0x37363534
   10500:	42413938 	.word	0x42413938
   10504:	46454443 	.word	0x46454443
   10508:	00000000 	.word	0x00000000
   1050c:	6465656e 	.word	0x6465656e
   10510:	52414120 	.word	0x52414120
   10514:	3676204d 	.word	0x3676204d
   10518:	20726f20 	.word	0x20726f20
   1051c:	68676968 	.word	0x68676968
   10520:	000a7265 	.word	0x000a7265
   10524:	72617473 	.word	0x72617473
   10528:	676e6974 	.word	0x676e6974
   1052c:	36767820 	.word	0x36767820
   10530:	726f6620 	.word	0x726f6620
   10534:	4d524120 	.word	0x4d524120
   10538:	0a2e2e2e 	.word	0x0a2e2e2e
   1053c:	00000000 	.word	0x00000000
   10540:	6f727265 	.word	0x6f727265
   10544:	76203a72 	.word	0x76203a72
   10548:	6f746365 	.word	0x6f746365
   1054c:	61742072 	.word	0x61742072
   10550:	20656c62 	.word	0x20656c62
   10554:	7265766f 	.word	0x7265766f
   10558:	7370616c 	.word	0x7370616c
   1055c:	72656b20 	.word	0x72656b20
   10560:	0a6c656e 	.word	0x0a6c656e
   10564:	00000000 	.word	0x00000000

00010568 <kernel_pgtbl>:
   10568:	00014000                                .@..

0001056c <user_pgtbl>:
   1056c:	00018000                                ....

00010570 <edata_entry>:
	...

00012000 <svc_stktop>:
	...

00014000 <_kernel_pgtbl>:
	...

00018000 <_user_pgtbl>:
	...

Disassembly of section .text:

80020000 <memset>:
80020000:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020004:	e28db000 	add	fp, sp, #0
80020008:	e24dd024 	sub	sp, sp, #36	@ 0x24
8002000c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80020010:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80020014:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80020018:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002001c:	e50b3008 	str	r3, [fp, #-8]
80020020:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80020024:	e54b300d 	strb	r3, [fp, #-13]
80020028:	e55b200d 	ldrb	r2, [fp, #-13]
8002002c:	e1a03002 	mov	r3, r2
80020030:	e1a03403 	lsl	r3, r3, #8
80020034:	e0833002 	add	r3, r3, r2
80020038:	e1a03803 	lsl	r3, r3, #16
8002003c:	e1a02003 	mov	r2, r3
80020040:	e55b300d 	ldrb	r3, [fp, #-13]
80020044:	e1a03403 	lsl	r3, r3, #8
80020048:	e1822003 	orr	r2, r2, r3
8002004c:	e55b300d 	ldrb	r3, [fp, #-13]
80020050:	e1823003 	orr	r3, r2, r3
80020054:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80020058:	ea000008 	b	80020080 <memset+0x80>
8002005c:	e51b3008 	ldr	r3, [fp, #-8]
80020060:	e55b200d 	ldrb	r2, [fp, #-13]
80020064:	e5c32000 	strb	r2, [r3]
80020068:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002006c:	e2433001 	sub	r3, r3, #1
80020070:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
80020074:	e51b3008 	ldr	r3, [fp, #-8]
80020078:	e2833001 	add	r3, r3, #1
8002007c:	e50b3008 	str	r3, [fp, #-8]
80020080:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80020084:	e3530000 	cmp	r3, #0
80020088:	da000003 	ble	8002009c <memset+0x9c>
8002008c:	e51b3008 	ldr	r3, [fp, #-8]
80020090:	e2033003 	and	r3, r3, #3
80020094:	e3530000 	cmp	r3, #0
80020098:	1affffef 	bne	8002005c <memset+0x5c>
8002009c:	e51b3008 	ldr	r3, [fp, #-8]
800200a0:	e50b300c 	str	r3, [fp, #-12]
800200a4:	ea000008 	b	800200cc <memset+0xcc>
800200a8:	e51b300c 	ldr	r3, [fp, #-12]
800200ac:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800200b0:	e5832000 	str	r2, [r3]
800200b4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800200b8:	e2433004 	sub	r3, r3, #4
800200bc:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
800200c0:	e51b300c 	ldr	r3, [fp, #-12]
800200c4:	e2833004 	add	r3, r3, #4
800200c8:	e50b300c 	str	r3, [fp, #-12]
800200cc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800200d0:	e3530003 	cmp	r3, #3
800200d4:	cafffff3 	bgt	800200a8 <memset+0xa8>
800200d8:	e51b300c 	ldr	r3, [fp, #-12]
800200dc:	e50b3008 	str	r3, [fp, #-8]
800200e0:	ea000008 	b	80020108 <memset+0x108>
800200e4:	e51b3008 	ldr	r3, [fp, #-8]
800200e8:	e55b200d 	ldrb	r2, [fp, #-13]
800200ec:	e5c32000 	strb	r2, [r3]
800200f0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800200f4:	e2433001 	sub	r3, r3, #1
800200f8:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
800200fc:	e51b3008 	ldr	r3, [fp, #-8]
80020100:	e2833001 	add	r3, r3, #1
80020104:	e50b3008 	str	r3, [fp, #-8]
80020108:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002010c:	e3530000 	cmp	r3, #0
80020110:	cafffff3 	bgt	800200e4 <memset+0xe4>
80020114:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020118:	e1a00003 	mov	r0, r3
8002011c:	e28bd000 	add	sp, fp, #0
80020120:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020124:	e12fff1e 	bx	lr

80020128 <memcmp>:
80020128:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
8002012c:	e28db000 	add	fp, sp, #0
80020130:	e24dd01c 	sub	sp, sp, #28
80020134:	e50b0010 	str	r0, [fp, #-16]
80020138:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
8002013c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80020140:	e51b3010 	ldr	r3, [fp, #-16]
80020144:	e50b3008 	str	r3, [fp, #-8]
80020148:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002014c:	e50b300c 	str	r3, [fp, #-12]
80020150:	ea000012 	b	800201a0 <memcmp+0x78>
80020154:	e51b3008 	ldr	r3, [fp, #-8]
80020158:	e5d32000 	ldrb	r2, [r3]
8002015c:	e51b300c 	ldr	r3, [fp, #-12]
80020160:	e5d33000 	ldrb	r3, [r3]
80020164:	e1520003 	cmp	r2, r3
80020168:	0a000006 	beq	80020188 <memcmp+0x60>
8002016c:	e51b3008 	ldr	r3, [fp, #-8]
80020170:	e5d33000 	ldrb	r3, [r3]
80020174:	e1a02003 	mov	r2, r3
80020178:	e51b300c 	ldr	r3, [fp, #-12]
8002017c:	e5d33000 	ldrb	r3, [r3]
80020180:	e0423003 	sub	r3, r2, r3
80020184:	ea00000b 	b	800201b8 <memcmp+0x90>
80020188:	e51b3008 	ldr	r3, [fp, #-8]
8002018c:	e2833001 	add	r3, r3, #1
80020190:	e50b3008 	str	r3, [fp, #-8]
80020194:	e51b300c 	ldr	r3, [fp, #-12]
80020198:	e2833001 	add	r3, r3, #1
8002019c:	e50b300c 	str	r3, [fp, #-12]
800201a0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800201a4:	e2432001 	sub	r2, r3, #1
800201a8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
800201ac:	e3530000 	cmp	r3, #0
800201b0:	1affffe7 	bne	80020154 <memcmp+0x2c>
800201b4:	e3a03000 	mov	r3, #0
800201b8:	e1a00003 	mov	r0, r3
800201bc:	e28bd000 	add	sp, fp, #0
800201c0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800201c4:	e12fff1e 	bx	lr

800201c8 <memmove>:
800201c8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800201cc:	e28db000 	add	fp, sp, #0
800201d0:	e24dd01c 	sub	sp, sp, #28
800201d4:	e50b0010 	str	r0, [fp, #-16]
800201d8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800201dc:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
800201e0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800201e4:	e50b3008 	str	r3, [fp, #-8]
800201e8:	e51b3010 	ldr	r3, [fp, #-16]
800201ec:	e50b300c 	str	r3, [fp, #-12]
800201f0:	e51b2008 	ldr	r2, [fp, #-8]
800201f4:	e51b300c 	ldr	r3, [fp, #-12]
800201f8:	e1520003 	cmp	r2, r3
800201fc:	2a000026 	bcs	8002029c <memmove+0xd4>
80020200:	e51b2008 	ldr	r2, [fp, #-8]
80020204:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020208:	e0823003 	add	r3, r2, r3
8002020c:	e51b200c 	ldr	r2, [fp, #-12]
80020210:	e1520003 	cmp	r2, r3
80020214:	2a000020 	bcs	8002029c <memmove+0xd4>
80020218:	e51b2008 	ldr	r2, [fp, #-8]
8002021c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020220:	e0823003 	add	r3, r2, r3
80020224:	e50b3008 	str	r3, [fp, #-8]
80020228:	e51b200c 	ldr	r2, [fp, #-12]
8002022c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020230:	e0823003 	add	r3, r2, r3
80020234:	e50b300c 	str	r3, [fp, #-12]
80020238:	ea000009 	b	80020264 <memmove+0x9c>
8002023c:	e51b3008 	ldr	r3, [fp, #-8]
80020240:	e2433001 	sub	r3, r3, #1
80020244:	e50b3008 	str	r3, [fp, #-8]
80020248:	e51b300c 	ldr	r3, [fp, #-12]
8002024c:	e2433001 	sub	r3, r3, #1
80020250:	e50b300c 	str	r3, [fp, #-12]
80020254:	e51b3008 	ldr	r3, [fp, #-8]
80020258:	e5d32000 	ldrb	r2, [r3]
8002025c:	e51b300c 	ldr	r3, [fp, #-12]
80020260:	e5c32000 	strb	r2, [r3]
80020264:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020268:	e2432001 	sub	r2, r3, #1
8002026c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80020270:	e3530000 	cmp	r3, #0
80020274:	1afffff0 	bne	8002023c <memmove+0x74>
80020278:	ea00000c 	b	800202b0 <memmove+0xe8>
8002027c:	e51b2008 	ldr	r2, [fp, #-8]
80020280:	e2823001 	add	r3, r2, #1
80020284:	e50b3008 	str	r3, [fp, #-8]
80020288:	e51b300c 	ldr	r3, [fp, #-12]
8002028c:	e2831001 	add	r1, r3, #1
80020290:	e50b100c 	str	r1, [fp, #-12]
80020294:	e5d22000 	ldrb	r2, [r2]
80020298:	e5c32000 	strb	r2, [r3]
8002029c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800202a0:	e2432001 	sub	r2, r3, #1
800202a4:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
800202a8:	e3530000 	cmp	r3, #0
800202ac:	1afffff2 	bne	8002027c <memmove+0xb4>
800202b0:	e51b3010 	ldr	r3, [fp, #-16]
800202b4:	e1a00003 	mov	r0, r3
800202b8:	e28bd000 	add	sp, fp, #0
800202bc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800202c0:	e12fff1e 	bx	lr

800202c4 <memcpy>:
800202c4:	e92d4800 	push	{fp, lr}
800202c8:	e28db004 	add	fp, sp, #4
800202cc:	e24dd010 	sub	sp, sp, #16
800202d0:	e50b0008 	str	r0, [fp, #-8]
800202d4:	e50b100c 	str	r1, [fp, #-12]
800202d8:	e50b2010 	str	r2, [fp, #-16]
800202dc:	e51b2010 	ldr	r2, [fp, #-16]
800202e0:	e51b100c 	ldr	r1, [fp, #-12]
800202e4:	e51b0008 	ldr	r0, [fp, #-8]
800202e8:	ebffffb6 	bl	800201c8 <memmove>
800202ec:	e1a03000 	mov	r3, r0
800202f0:	e1a00003 	mov	r0, r3
800202f4:	e24bd004 	sub	sp, fp, #4
800202f8:	e8bd8800 	pop	{fp, pc}

800202fc <strncmp>:
800202fc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020300:	e28db000 	add	fp, sp, #0
80020304:	e24dd014 	sub	sp, sp, #20
80020308:	e50b0008 	str	r0, [fp, #-8]
8002030c:	e50b100c 	str	r1, [fp, #-12]
80020310:	e50b2010 	str	r2, [fp, #-16]
80020314:	ea000008 	b	8002033c <strncmp+0x40>
80020318:	e51b3010 	ldr	r3, [fp, #-16]
8002031c:	e2433001 	sub	r3, r3, #1
80020320:	e50b3010 	str	r3, [fp, #-16]
80020324:	e51b3008 	ldr	r3, [fp, #-8]
80020328:	e2833001 	add	r3, r3, #1
8002032c:	e50b3008 	str	r3, [fp, #-8]
80020330:	e51b300c 	ldr	r3, [fp, #-12]
80020334:	e2833001 	add	r3, r3, #1
80020338:	e50b300c 	str	r3, [fp, #-12]
8002033c:	e51b3010 	ldr	r3, [fp, #-16]
80020340:	e3530000 	cmp	r3, #0
80020344:	0a000009 	beq	80020370 <strncmp+0x74>
80020348:	e51b3008 	ldr	r3, [fp, #-8]
8002034c:	e5d33000 	ldrb	r3, [r3]
80020350:	e3530000 	cmp	r3, #0
80020354:	0a000005 	beq	80020370 <strncmp+0x74>
80020358:	e51b3008 	ldr	r3, [fp, #-8]
8002035c:	e5d32000 	ldrb	r2, [r3]
80020360:	e51b300c 	ldr	r3, [fp, #-12]
80020364:	e5d33000 	ldrb	r3, [r3]
80020368:	e1520003 	cmp	r2, r3
8002036c:	0affffe9 	beq	80020318 <strncmp+0x1c>
80020370:	e51b3010 	ldr	r3, [fp, #-16]
80020374:	e3530000 	cmp	r3, #0
80020378:	1a000001 	bne	80020384 <strncmp+0x88>
8002037c:	e3a03000 	mov	r3, #0
80020380:	ea000005 	b	8002039c <strncmp+0xa0>
80020384:	e51b3008 	ldr	r3, [fp, #-8]
80020388:	e5d33000 	ldrb	r3, [r3]
8002038c:	e1a02003 	mov	r2, r3
80020390:	e51b300c 	ldr	r3, [fp, #-12]
80020394:	e5d33000 	ldrb	r3, [r3]
80020398:	e0423003 	sub	r3, r2, r3
8002039c:	e1a00003 	mov	r0, r3
800203a0:	e28bd000 	add	sp, fp, #0
800203a4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800203a8:	e12fff1e 	bx	lr

800203ac <strncpy>:
800203ac:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800203b0:	e28db000 	add	fp, sp, #0
800203b4:	e24dd01c 	sub	sp, sp, #28
800203b8:	e50b0010 	str	r0, [fp, #-16]
800203bc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800203c0:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
800203c4:	e51b3010 	ldr	r3, [fp, #-16]
800203c8:	e50b3008 	str	r3, [fp, #-8]
800203cc:	e1a00000 	nop			@ (mov r0, r0)
800203d0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800203d4:	e2432001 	sub	r2, r3, #1
800203d8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
800203dc:	e3530000 	cmp	r3, #0
800203e0:	da000010 	ble	80020428 <strncpy+0x7c>
800203e4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800203e8:	e2823001 	add	r3, r2, #1
800203ec:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800203f0:	e51b3010 	ldr	r3, [fp, #-16]
800203f4:	e2831001 	add	r1, r3, #1
800203f8:	e50b1010 	str	r1, [fp, #-16]
800203fc:	e5d22000 	ldrb	r2, [r2]
80020400:	e5c32000 	strb	r2, [r3]
80020404:	e5d33000 	ldrb	r3, [r3]
80020408:	e3530000 	cmp	r3, #0
8002040c:	1affffef 	bne	800203d0 <strncpy+0x24>
80020410:	ea000004 	b	80020428 <strncpy+0x7c>
80020414:	e51b3010 	ldr	r3, [fp, #-16]
80020418:	e2832001 	add	r2, r3, #1
8002041c:	e50b2010 	str	r2, [fp, #-16]
80020420:	e3a02000 	mov	r2, #0
80020424:	e5c32000 	strb	r2, [r3]
80020428:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002042c:	e2432001 	sub	r2, r3, #1
80020430:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80020434:	e3530000 	cmp	r3, #0
80020438:	cafffff5 	bgt	80020414 <strncpy+0x68>
8002043c:	e51b3008 	ldr	r3, [fp, #-8]
80020440:	e1a00003 	mov	r0, r3
80020444:	e28bd000 	add	sp, fp, #0
80020448:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
8002044c:	e12fff1e 	bx	lr

80020450 <safestrcpy>:
80020450:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020454:	e28db000 	add	fp, sp, #0
80020458:	e24dd01c 	sub	sp, sp, #28
8002045c:	e50b0010 	str	r0, [fp, #-16]
80020460:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80020464:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80020468:	e51b3010 	ldr	r3, [fp, #-16]
8002046c:	e50b3008 	str	r3, [fp, #-8]
80020470:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020474:	e3530000 	cmp	r3, #0
80020478:	ca000001 	bgt	80020484 <safestrcpy+0x34>
8002047c:	e51b3008 	ldr	r3, [fp, #-8]
80020480:	ea000015 	b	800204dc <safestrcpy+0x8c>
80020484:	e1a00000 	nop			@ (mov r0, r0)
80020488:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002048c:	e2433001 	sub	r3, r3, #1
80020490:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80020494:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020498:	e3530000 	cmp	r3, #0
8002049c:	da00000a 	ble	800204cc <safestrcpy+0x7c>
800204a0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800204a4:	e2823001 	add	r3, r2, #1
800204a8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800204ac:	e51b3010 	ldr	r3, [fp, #-16]
800204b0:	e2831001 	add	r1, r3, #1
800204b4:	e50b1010 	str	r1, [fp, #-16]
800204b8:	e5d22000 	ldrb	r2, [r2]
800204bc:	e5c32000 	strb	r2, [r3]
800204c0:	e5d33000 	ldrb	r3, [r3]
800204c4:	e3530000 	cmp	r3, #0
800204c8:	1affffee 	bne	80020488 <safestrcpy+0x38>
800204cc:	e51b3010 	ldr	r3, [fp, #-16]
800204d0:	e3a02000 	mov	r2, #0
800204d4:	e5c32000 	strb	r2, [r3]
800204d8:	e51b3008 	ldr	r3, [fp, #-8]
800204dc:	e1a00003 	mov	r0, r3
800204e0:	e28bd000 	add	sp, fp, #0
800204e4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800204e8:	e12fff1e 	bx	lr

800204ec <strlen>:
800204ec:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800204f0:	e28db000 	add	fp, sp, #0
800204f4:	e24dd014 	sub	sp, sp, #20
800204f8:	e50b0010 	str	r0, [fp, #-16]
800204fc:	e3a03000 	mov	r3, #0
80020500:	e50b3008 	str	r3, [fp, #-8]
80020504:	ea000002 	b	80020514 <strlen+0x28>
80020508:	e51b3008 	ldr	r3, [fp, #-8]
8002050c:	e2833001 	add	r3, r3, #1
80020510:	e50b3008 	str	r3, [fp, #-8]
80020514:	e51b3008 	ldr	r3, [fp, #-8]
80020518:	e51b2010 	ldr	r2, [fp, #-16]
8002051c:	e0823003 	add	r3, r2, r3
80020520:	e5d33000 	ldrb	r3, [r3]
80020524:	e3530000 	cmp	r3, #0
80020528:	1afffff6 	bne	80020508 <strlen+0x1c>
8002052c:	e51b3008 	ldr	r3, [fp, #-8]
80020530:	e1a00003 	mov	r0, r3
80020534:	e28bd000 	add	sp, fp, #0
80020538:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
8002053c:	e12fff1e 	bx	lr

80020540 <cli>:
80020540:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020544:	e28db000 	add	fp, sp, #0
80020548:	e24dd00c 	sub	sp, sp, #12
8002054c:	e10f3000 	mrs	r3, CPSR
80020550:	e50b3008 	str	r3, [fp, #-8]
80020554:	e51b3008 	ldr	r3, [fp, #-8]
80020558:	e3833080 	orr	r3, r3, #128	@ 0x80
8002055c:	e50b3008 	str	r3, [fp, #-8]
80020560:	e51b3008 	ldr	r3, [fp, #-8]
80020564:	e12ff003 	msr	CPSR_fsxc, r3
80020568:	e1a00000 	nop			@ (mov r0, r0)
8002056c:	e28bd000 	add	sp, fp, #0
80020570:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020574:	e12fff1e 	bx	lr

80020578 <sti>:
80020578:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
8002057c:	e28db000 	add	fp, sp, #0
80020580:	e24dd00c 	sub	sp, sp, #12
80020584:	e10f3000 	mrs	r3, CPSR
80020588:	e50b3008 	str	r3, [fp, #-8]
8002058c:	e51b3008 	ldr	r3, [fp, #-8]
80020590:	e3c33080 	bic	r3, r3, #128	@ 0x80
80020594:	e50b3008 	str	r3, [fp, #-8]
80020598:	e51b3008 	ldr	r3, [fp, #-8]
8002059c:	e12ff003 	msr	CPSR_fsxc, r3
800205a0:	e1a00000 	nop			@ (mov r0, r0)
800205a4:	e28bd000 	add	sp, fp, #0
800205a8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800205ac:	e12fff1e 	bx	lr

800205b0 <spsr_usr>:
800205b0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800205b4:	e28db000 	add	fp, sp, #0
800205b8:	e24dd00c 	sub	sp, sp, #12
800205bc:	e10f3000 	mrs	r3, CPSR
800205c0:	e50b3008 	str	r3, [fp, #-8]
800205c4:	e51b3008 	ldr	r3, [fp, #-8]
800205c8:	e3c3301f 	bic	r3, r3, #31
800205cc:	e50b3008 	str	r3, [fp, #-8]
800205d0:	e51b3008 	ldr	r3, [fp, #-8]
800205d4:	e3833010 	orr	r3, r3, #16
800205d8:	e50b3008 	str	r3, [fp, #-8]
800205dc:	e51b3008 	ldr	r3, [fp, #-8]
800205e0:	e1a00003 	mov	r0, r3
800205e4:	e28bd000 	add	sp, fp, #0
800205e8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800205ec:	e12fff1e 	bx	lr

800205f0 <int_enabled>:
800205f0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800205f4:	e28db000 	add	fp, sp, #0
800205f8:	e24dd00c 	sub	sp, sp, #12
800205fc:	e10f3000 	mrs	r3, CPSR
80020600:	e50b3008 	str	r3, [fp, #-8]
80020604:	e51b3008 	ldr	r3, [fp, #-8]
80020608:	e2033080 	and	r3, r3, #128	@ 0x80
8002060c:	e1a033a3 	lsr	r3, r3, #7
80020610:	e2033001 	and	r3, r3, #1
80020614:	e2233001 	eor	r3, r3, #1
80020618:	e6ef3073 	uxtb	r3, r3
8002061c:	e1a00003 	mov	r0, r3
80020620:	e28bd000 	add	sp, fp, #0
80020624:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020628:	e12fff1e 	bx	lr

8002062c <pushcli>:
8002062c:	e92d4800 	push	{fp, lr}
80020630:	e28db004 	add	fp, sp, #4
80020634:	e24dd008 	sub	sp, sp, #8
80020638:	ebffffec 	bl	800205f0 <int_enabled>
8002063c:	e50b0008 	str	r0, [fp, #-8]
80020640:	ebffffbe 	bl	80020540 <cli>
80020644:	e59f3030 	ldr	r3, [pc, #48]	@ 8002067c <pushcli+0x50>
80020648:	e5932000 	ldr	r2, [r3]
8002064c:	e592300c 	ldr	r3, [r2, #12]
80020650:	e2831001 	add	r1, r3, #1
80020654:	e582100c 	str	r1, [r2, #12]
80020658:	e3530000 	cmp	r3, #0
8002065c:	1a000003 	bne	80020670 <pushcli+0x44>
80020660:	e59f3014 	ldr	r3, [pc, #20]	@ 8002067c <pushcli+0x50>
80020664:	e5933000 	ldr	r3, [r3]
80020668:	e51b2008 	ldr	r2, [fp, #-8]
8002066c:	e5832010 	str	r2, [r3, #16]
80020670:	e1a00000 	nop			@ (mov r0, r0)
80020674:	e24bd004 	sub	sp, fp, #4
80020678:	e8bd8800 	pop	{fp, pc}
8002067c:	800ad5f8 	.word	0x800ad5f8

80020680 <popcli>:
80020680:	e92d4800 	push	{fp, lr}
80020684:	e28db004 	add	fp, sp, #4
80020688:	ebffffd8 	bl	800205f0 <int_enabled>
8002068c:	e1a03000 	mov	r3, r0
80020690:	e3530000 	cmp	r3, #0
80020694:	0a000001 	beq	800206a0 <popcli+0x20>
80020698:	e59f007c 	ldr	r0, [pc, #124]	@ 8002071c <popcli+0x9c>
8002069c:	eb000506 	bl	80021abc <panic>
800206a0:	e59f3078 	ldr	r3, [pc, #120]	@ 80020720 <popcli+0xa0>
800206a4:	e5933000 	ldr	r3, [r3]
800206a8:	e593200c 	ldr	r2, [r3, #12]
800206ac:	e2422001 	sub	r2, r2, #1
800206b0:	e583200c 	str	r2, [r3, #12]
800206b4:	e593300c 	ldr	r3, [r3, #12]
800206b8:	e3530000 	cmp	r3, #0
800206bc:	aa000009 	bge	800206e8 <popcli+0x68>
800206c0:	e59f3058 	ldr	r3, [pc, #88]	@ 80020720 <popcli+0xa0>
800206c4:	e5931000 	ldr	r1, [r3]
800206c8:	e59f3050 	ldr	r3, [pc, #80]	@ 80020720 <popcli+0xa0>
800206cc:	e5933000 	ldr	r3, [r3]
800206d0:	e593300c 	ldr	r3, [r3, #12]
800206d4:	e1a02003 	mov	r2, r3
800206d8:	e59f0044 	ldr	r0, [pc, #68]	@ 80020724 <popcli+0xa4>
800206dc:	eb00046c 	bl	80021894 <cprintf>
800206e0:	e59f0040 	ldr	r0, [pc, #64]	@ 80020728 <popcli+0xa8>
800206e4:	eb0004f4 	bl	80021abc <panic>
800206e8:	e59f3030 	ldr	r3, [pc, #48]	@ 80020720 <popcli+0xa0>
800206ec:	e5933000 	ldr	r3, [r3]
800206f0:	e593300c 	ldr	r3, [r3, #12]
800206f4:	e3530000 	cmp	r3, #0
800206f8:	1a000005 	bne	80020714 <popcli+0x94>
800206fc:	e59f301c 	ldr	r3, [pc, #28]	@ 80020720 <popcli+0xa0>
80020700:	e5933000 	ldr	r3, [r3]
80020704:	e5933010 	ldr	r3, [r3, #16]
80020708:	e3530000 	cmp	r3, #0
8002070c:	0a000000 	beq	80020714 <popcli+0x94>
80020710:	ebffff98 	bl	80020578 <sti>
80020714:	e1a00000 	nop			@ (mov r0, r0)
80020718:	e8bd8800 	pop	{fp, pc}
8002071c:	80029388 	.word	0x80029388
80020720:	800ad5f8 	.word	0x800ad5f8
80020724:	800293a0 	.word	0x800293a0
80020728:	800293b4 	.word	0x800293b4

8002072c <getcallerpcs>:
8002072c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020730:	e28db000 	add	fp, sp, #0
80020734:	e24dd014 	sub	sp, sp, #20
80020738:	e50b0010 	str	r0, [fp, #-16]
8002073c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80020740:	e51b3010 	ldr	r3, [fp, #-16]
80020744:	e50b3008 	str	r3, [fp, #-8]
80020748:	e3a03000 	mov	r3, #0
8002074c:	e50b300c 	str	r3, [fp, #-12]
80020750:	ea000018 	b	800207b8 <getcallerpcs+0x8c>
80020754:	e51b3008 	ldr	r3, [fp, #-8]
80020758:	e3530000 	cmp	r3, #0
8002075c:	0a000022 	beq	800207ec <getcallerpcs+0xc0>
80020760:	e51b3008 	ldr	r3, [fp, #-8]
80020764:	e3730106 	cmn	r3, #-2147483647	@ 0x80000001
80020768:	9a00001f 	bls	800207ec <getcallerpcs+0xc0>
8002076c:	e51b3008 	ldr	r3, [fp, #-8]
80020770:	e3730001 	cmn	r3, #1
80020774:	0a00001c 	beq	800207ec <getcallerpcs+0xc0>
80020778:	e51b3008 	ldr	r3, [fp, #-8]
8002077c:	e2433004 	sub	r3, r3, #4
80020780:	e50b3008 	str	r3, [fp, #-8]
80020784:	e51b300c 	ldr	r3, [fp, #-12]
80020788:	e1a03103 	lsl	r3, r3, #2
8002078c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80020790:	e0823003 	add	r3, r2, r3
80020794:	e51b2008 	ldr	r2, [fp, #-8]
80020798:	e5922004 	ldr	r2, [r2, #4]
8002079c:	e5832000 	str	r2, [r3]
800207a0:	e51b3008 	ldr	r3, [fp, #-8]
800207a4:	e5933000 	ldr	r3, [r3]
800207a8:	e50b3008 	str	r3, [fp, #-8]
800207ac:	e51b300c 	ldr	r3, [fp, #-12]
800207b0:	e2833001 	add	r3, r3, #1
800207b4:	e50b300c 	str	r3, [fp, #-12]
800207b8:	e51b300c 	ldr	r3, [fp, #-12]
800207bc:	e353000e 	cmp	r3, #14
800207c0:	daffffe3 	ble	80020754 <getcallerpcs+0x28>
800207c4:	ea000008 	b	800207ec <getcallerpcs+0xc0>
800207c8:	e51b300c 	ldr	r3, [fp, #-12]
800207cc:	e1a03103 	lsl	r3, r3, #2
800207d0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800207d4:	e0823003 	add	r3, r2, r3
800207d8:	e3a02000 	mov	r2, #0
800207dc:	e5832000 	str	r2, [r3]
800207e0:	e51b300c 	ldr	r3, [fp, #-12]
800207e4:	e2833001 	add	r3, r3, #1
800207e8:	e50b300c 	str	r3, [fp, #-12]
800207ec:	e51b300c 	ldr	r3, [fp, #-12]
800207f0:	e353000e 	cmp	r3, #14
800207f4:	dafffff3 	ble	800207c8 <getcallerpcs+0x9c>
800207f8:	e1a00000 	nop			@ (mov r0, r0)
800207fc:	e1a00000 	nop			@ (mov r0, r0)
80020800:	e28bd000 	add	sp, fp, #0
80020804:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020808:	e12fff1e 	bx	lr

8002080c <show_callstk>:
8002080c:	e92d4800 	push	{fp, lr}
80020810:	e28db004 	add	fp, sp, #4
80020814:	e24dd048 	sub	sp, sp, #72	@ 0x48
80020818:	e50b0048 	str	r0, [fp, #-72]	@ 0xffffffb8
8002081c:	e51b1048 	ldr	r1, [fp, #-72]	@ 0xffffffb8
80020820:	e59f0074 	ldr	r0, [pc, #116]	@ 8002089c <show_callstk+0x90>
80020824:	eb00041a 	bl	80021894 <cprintf>
80020828:	eb000026 	bl	800208c8 <get_fp>
8002082c:	e1a02000 	mov	r2, r0
80020830:	e24b3044 	sub	r3, fp, #68	@ 0x44
80020834:	e1a01003 	mov	r1, r3
80020838:	e1a00002 	mov	r0, r2
8002083c:	ebffffba 	bl	8002072c <getcallerpcs>
80020840:	e3a0300e 	mov	r3, #14
80020844:	e50b3008 	str	r3, [fp, #-8]
80020848:	ea00000c 	b	80020880 <show_callstk+0x74>
8002084c:	e51b3008 	ldr	r3, [fp, #-8]
80020850:	e2831001 	add	r1, r3, #1
80020854:	e51b3008 	ldr	r3, [fp, #-8]
80020858:	e1a03103 	lsl	r3, r3, #2
8002085c:	e2433004 	sub	r3, r3, #4
80020860:	e083300b 	add	r3, r3, fp
80020864:	e5133040 	ldr	r3, [r3, #-64]	@ 0xffffffc0
80020868:	e1a02003 	mov	r2, r3
8002086c:	e59f002c 	ldr	r0, [pc, #44]	@ 800208a0 <show_callstk+0x94>
80020870:	eb000407 	bl	80021894 <cprintf>
80020874:	e51b3008 	ldr	r3, [fp, #-8]
80020878:	e2433001 	sub	r3, r3, #1
8002087c:	e50b3008 	str	r3, [fp, #-8]
80020880:	e51b3008 	ldr	r3, [fp, #-8]
80020884:	e3530000 	cmp	r3, #0
80020888:	aaffffef 	bge	8002084c <show_callstk+0x40>
8002088c:	e1a00000 	nop			@ (mov r0, r0)
80020890:	e1a00000 	nop			@ (mov r0, r0)
80020894:	e24bd004 	sub	sp, fp, #4
80020898:	e8bd8800 	pop	{fp, pc}
8002089c:	800293c8 	.word	0x800293c8
800208a0:	800293cc 	.word	0x800293cc

800208a4 <set_stk>:
800208a4:	e10f2000 	mrs	r2, CPSR
800208a8:	e3c2201f 	bic	r2, r2, #31
800208ac:	e1822000 	orr	r2, r2, r0
800208b0:	e12ff002 	msr	CPSR_fsxc, r2
800208b4:	e1a0d001 	mov	sp, r1
800208b8:	e3c2201f 	bic	r2, r2, #31
800208bc:	e3822013 	orr	r2, r2, #19
800208c0:	e12ff002 	msr	CPSR_fsxc, r2
800208c4:	e12fff1e 	bx	lr

800208c8 <get_fp>:
800208c8:	e1a0000b 	mov	r0, fp
800208cc:	e12fff1e 	bx	lr

800208d0 <binit>:
800208d0:	e92d4800 	push	{fp, lr}
800208d4:	e28db004 	add	fp, sp, #4
800208d8:	e24dd008 	sub	sp, sp, #8
800208dc:	e59f10b8 	ldr	r1, [pc, #184]	@ 8002099c <binit+0xcc>
800208e0:	e59f00b8 	ldr	r0, [pc, #184]	@ 800209a0 <binit+0xd0>
800208e4:	eb0015c7 	bl	80026008 <initlock>
800208e8:	e59f30b0 	ldr	r3, [pc, #176]	@ 800209a0 <binit+0xd0>
800208ec:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800208f0:	e1a02003 	mov	r2, r3
800208f4:	e59f30a8 	ldr	r3, [pc, #168]	@ 800209a4 <binit+0xd4>
800208f8:	e5823530 	str	r3, [r2, #1328]	@ 0x530
800208fc:	e59f309c 	ldr	r3, [pc, #156]	@ 800209a0 <binit+0xd0>
80020900:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020904:	e1a02003 	mov	r2, r3
80020908:	e59f3094 	ldr	r3, [pc, #148]	@ 800209a4 <binit+0xd4>
8002090c:	e5823534 	str	r3, [r2, #1332]	@ 0x534
80020910:	e59f3090 	ldr	r3, [pc, #144]	@ 800209a8 <binit+0xd8>
80020914:	e50b3008 	str	r3, [fp, #-8]
80020918:	ea000017 	b	8002097c <binit+0xac>
8002091c:	e59f307c 	ldr	r3, [pc, #124]	@ 800209a0 <binit+0xd0>
80020920:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020924:	e5932534 	ldr	r2, [r3, #1332]	@ 0x534
80020928:	e51b3008 	ldr	r3, [fp, #-8]
8002092c:	e5832010 	str	r2, [r3, #16]
80020930:	e51b3008 	ldr	r3, [fp, #-8]
80020934:	e59f2068 	ldr	r2, [pc, #104]	@ 800209a4 <binit+0xd4>
80020938:	e583200c 	str	r2, [r3, #12]
8002093c:	e51b3008 	ldr	r3, [fp, #-8]
80020940:	e3e02000 	mvn	r2, #0
80020944:	e5832004 	str	r2, [r3, #4]
80020948:	e59f3050 	ldr	r3, [pc, #80]	@ 800209a0 <binit+0xd0>
8002094c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020950:	e5933534 	ldr	r3, [r3, #1332]	@ 0x534
80020954:	e51b2008 	ldr	r2, [fp, #-8]
80020958:	e583200c 	str	r2, [r3, #12]
8002095c:	e59f303c 	ldr	r3, [pc, #60]	@ 800209a0 <binit+0xd0>
80020960:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020964:	e1a02003 	mov	r2, r3
80020968:	e51b3008 	ldr	r3, [fp, #-8]
8002096c:	e5823534 	str	r3, [r2, #1332]	@ 0x534
80020970:	e51b3008 	ldr	r3, [fp, #-8]
80020974:	e2833f86 	add	r3, r3, #536	@ 0x218
80020978:	e50b3008 	str	r3, [fp, #-8]
8002097c:	e59f2020 	ldr	r2, [pc, #32]	@ 800209a4 <binit+0xd4>
80020980:	e51b3008 	ldr	r3, [fp, #-8]
80020984:	e1530002 	cmp	r3, r2
80020988:	3affffe3 	bcc	8002091c <binit+0x4c>
8002098c:	e1a00000 	nop			@ (mov r0, r0)
80020990:	e1a00000 	nop			@ (mov r0, r0)
80020994:	e24bd004 	sub	sp, fp, #4
80020998:	e8bd8800 	pop	{fp, pc}
8002099c:	800293d8 	.word	0x800293d8
800209a0:	800aa0c0 	.word	0x800aa0c0
800209a4:	800ab5e4 	.word	0x800ab5e4
800209a8:	800aa0f4 	.word	0x800aa0f4

800209ac <bget>:
800209ac:	e92d4800 	push	{fp, lr}
800209b0:	e28db004 	add	fp, sp, #4
800209b4:	e24dd010 	sub	sp, sp, #16
800209b8:	e50b0010 	str	r0, [fp, #-16]
800209bc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800209c0:	e59f0140 	ldr	r0, [pc, #320]	@ 80020b08 <bget+0x15c>
800209c4:	eb0015a1 	bl	80026050 <acquire>
800209c8:	e59f3138 	ldr	r3, [pc, #312]	@ 80020b08 <bget+0x15c>
800209cc:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800209d0:	e5933534 	ldr	r3, [r3, #1332]	@ 0x534
800209d4:	e50b3008 	str	r3, [fp, #-8]
800209d8:	ea00001e 	b	80020a58 <bget+0xac>
800209dc:	e51b3008 	ldr	r3, [fp, #-8]
800209e0:	e5933004 	ldr	r3, [r3, #4]
800209e4:	e51b2010 	ldr	r2, [fp, #-16]
800209e8:	e1520003 	cmp	r2, r3
800209ec:	1a000016 	bne	80020a4c <bget+0xa0>
800209f0:	e51b3008 	ldr	r3, [fp, #-8]
800209f4:	e5933008 	ldr	r3, [r3, #8]
800209f8:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800209fc:	e1520003 	cmp	r2, r3
80020a00:	1a000011 	bne	80020a4c <bget+0xa0>
80020a04:	e51b3008 	ldr	r3, [fp, #-8]
80020a08:	e5933000 	ldr	r3, [r3]
80020a0c:	e2033001 	and	r3, r3, #1
80020a10:	e3530000 	cmp	r3, #0
80020a14:	1a000008 	bne	80020a3c <bget+0x90>
80020a18:	e51b3008 	ldr	r3, [fp, #-8]
80020a1c:	e5933000 	ldr	r3, [r3]
80020a20:	e3832001 	orr	r2, r3, #1
80020a24:	e51b3008 	ldr	r3, [fp, #-8]
80020a28:	e5832000 	str	r2, [r3]
80020a2c:	e59f00d4 	ldr	r0, [pc, #212]	@ 80020b08 <bget+0x15c>
80020a30:	eb001591 	bl	8002607c <release>
80020a34:	e51b3008 	ldr	r3, [fp, #-8]
80020a38:	ea00002f 	b	80020afc <bget+0x150>
80020a3c:	e59f10c4 	ldr	r1, [pc, #196]	@ 80020b08 <bget+0x15c>
80020a40:	e51b0008 	ldr	r0, [fp, #-8]
80020a44:	eb00141e 	bl	80025ac4 <sleep>
80020a48:	eaffffde 	b	800209c8 <bget+0x1c>
80020a4c:	e51b3008 	ldr	r3, [fp, #-8]
80020a50:	e5933010 	ldr	r3, [r3, #16]
80020a54:	e50b3008 	str	r3, [fp, #-8]
80020a58:	e51b3008 	ldr	r3, [fp, #-8]
80020a5c:	e59f20a8 	ldr	r2, [pc, #168]	@ 80020b0c <bget+0x160>
80020a60:	e1530002 	cmp	r3, r2
80020a64:	1affffdc 	bne	800209dc <bget+0x30>
80020a68:	e59f3098 	ldr	r3, [pc, #152]	@ 80020b08 <bget+0x15c>
80020a6c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020a70:	e5933530 	ldr	r3, [r3, #1328]	@ 0x530
80020a74:	e50b3008 	str	r3, [fp, #-8]
80020a78:	ea000019 	b	80020ae4 <bget+0x138>
80020a7c:	e51b3008 	ldr	r3, [fp, #-8]
80020a80:	e5933000 	ldr	r3, [r3]
80020a84:	e2033001 	and	r3, r3, #1
80020a88:	e3530000 	cmp	r3, #0
80020a8c:	1a000011 	bne	80020ad8 <bget+0x12c>
80020a90:	e51b3008 	ldr	r3, [fp, #-8]
80020a94:	e5933000 	ldr	r3, [r3]
80020a98:	e2033004 	and	r3, r3, #4
80020a9c:	e3530000 	cmp	r3, #0
80020aa0:	1a00000c 	bne	80020ad8 <bget+0x12c>
80020aa4:	e51b3008 	ldr	r3, [fp, #-8]
80020aa8:	e51b2010 	ldr	r2, [fp, #-16]
80020aac:	e5832004 	str	r2, [r3, #4]
80020ab0:	e51b3008 	ldr	r3, [fp, #-8]
80020ab4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80020ab8:	e5832008 	str	r2, [r3, #8]
80020abc:	e51b3008 	ldr	r3, [fp, #-8]
80020ac0:	e3a02001 	mov	r2, #1
80020ac4:	e5832000 	str	r2, [r3]
80020ac8:	e59f0038 	ldr	r0, [pc, #56]	@ 80020b08 <bget+0x15c>
80020acc:	eb00156a 	bl	8002607c <release>
80020ad0:	e51b3008 	ldr	r3, [fp, #-8]
80020ad4:	ea000008 	b	80020afc <bget+0x150>
80020ad8:	e51b3008 	ldr	r3, [fp, #-8]
80020adc:	e593300c 	ldr	r3, [r3, #12]
80020ae0:	e50b3008 	str	r3, [fp, #-8]
80020ae4:	e51b3008 	ldr	r3, [fp, #-8]
80020ae8:	e59f201c 	ldr	r2, [pc, #28]	@ 80020b0c <bget+0x160>
80020aec:	e1530002 	cmp	r3, r2
80020af0:	1affffe1 	bne	80020a7c <bget+0xd0>
80020af4:	e59f0014 	ldr	r0, [pc, #20]	@ 80020b10 <bget+0x164>
80020af8:	eb0003ef 	bl	80021abc <panic>
80020afc:	e1a00003 	mov	r0, r3
80020b00:	e24bd004 	sub	sp, fp, #4
80020b04:	e8bd8800 	pop	{fp, pc}
80020b08:	800aa0c0 	.word	0x800aa0c0
80020b0c:	800ab5e4 	.word	0x800ab5e4
80020b10:	800293e0 	.word	0x800293e0

80020b14 <bread>:
80020b14:	e92d4800 	push	{fp, lr}
80020b18:	e28db004 	add	fp, sp, #4
80020b1c:	e24dd010 	sub	sp, sp, #16
80020b20:	e50b0010 	str	r0, [fp, #-16]
80020b24:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80020b28:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80020b2c:	e51b0010 	ldr	r0, [fp, #-16]
80020b30:	ebffff9d 	bl	800209ac <bget>
80020b34:	e50b0008 	str	r0, [fp, #-8]
80020b38:	e51b3008 	ldr	r3, [fp, #-8]
80020b3c:	e5933000 	ldr	r3, [r3]
80020b40:	e2033002 	and	r3, r3, #2
80020b44:	e3530000 	cmp	r3, #0
80020b48:	1a000001 	bne	80020b54 <bread+0x40>
80020b4c:	e51b0008 	ldr	r0, [fp, #-8]
80020b50:	eb000ef2 	bl	80024720 <iderw>
80020b54:	e51b3008 	ldr	r3, [fp, #-8]
80020b58:	e1a00003 	mov	r0, r3
80020b5c:	e24bd004 	sub	sp, fp, #4
80020b60:	e8bd8800 	pop	{fp, pc}

80020b64 <bwrite>:
80020b64:	e92d4800 	push	{fp, lr}
80020b68:	e28db004 	add	fp, sp, #4
80020b6c:	e24dd008 	sub	sp, sp, #8
80020b70:	e50b0008 	str	r0, [fp, #-8]
80020b74:	e51b3008 	ldr	r3, [fp, #-8]
80020b78:	e5933000 	ldr	r3, [r3]
80020b7c:	e2033001 	and	r3, r3, #1
80020b80:	e3530000 	cmp	r3, #0
80020b84:	1a000001 	bne	80020b90 <bwrite+0x2c>
80020b88:	e59f0028 	ldr	r0, [pc, #40]	@ 80020bb8 <bwrite+0x54>
80020b8c:	eb0003ca 	bl	80021abc <panic>
80020b90:	e51b3008 	ldr	r3, [fp, #-8]
80020b94:	e5933000 	ldr	r3, [r3]
80020b98:	e3832004 	orr	r2, r3, #4
80020b9c:	e51b3008 	ldr	r3, [fp, #-8]
80020ba0:	e5832000 	str	r2, [r3]
80020ba4:	e51b0008 	ldr	r0, [fp, #-8]
80020ba8:	eb000edc 	bl	80024720 <iderw>
80020bac:	e1a00000 	nop			@ (mov r0, r0)
80020bb0:	e24bd004 	sub	sp, fp, #4
80020bb4:	e8bd8800 	pop	{fp, pc}
80020bb8:	800293f4 	.word	0x800293f4

80020bbc <brelse>:
80020bbc:	e92d4800 	push	{fp, lr}
80020bc0:	e28db004 	add	fp, sp, #4
80020bc4:	e24dd008 	sub	sp, sp, #8
80020bc8:	e50b0008 	str	r0, [fp, #-8]
80020bcc:	e51b3008 	ldr	r3, [fp, #-8]
80020bd0:	e5933000 	ldr	r3, [r3]
80020bd4:	e2033001 	and	r3, r3, #1
80020bd8:	e3530000 	cmp	r3, #0
80020bdc:	1a000001 	bne	80020be8 <brelse+0x2c>
80020be0:	e59f00a8 	ldr	r0, [pc, #168]	@ 80020c90 <brelse+0xd4>
80020be4:	eb0003b4 	bl	80021abc <panic>
80020be8:	e59f00a4 	ldr	r0, [pc, #164]	@ 80020c94 <brelse+0xd8>
80020bec:	eb001517 	bl	80026050 <acquire>
80020bf0:	e51b3008 	ldr	r3, [fp, #-8]
80020bf4:	e5933010 	ldr	r3, [r3, #16]
80020bf8:	e51b2008 	ldr	r2, [fp, #-8]
80020bfc:	e592200c 	ldr	r2, [r2, #12]
80020c00:	e583200c 	str	r2, [r3, #12]
80020c04:	e51b3008 	ldr	r3, [fp, #-8]
80020c08:	e593300c 	ldr	r3, [r3, #12]
80020c0c:	e51b2008 	ldr	r2, [fp, #-8]
80020c10:	e5922010 	ldr	r2, [r2, #16]
80020c14:	e5832010 	str	r2, [r3, #16]
80020c18:	e59f3074 	ldr	r3, [pc, #116]	@ 80020c94 <brelse+0xd8>
80020c1c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020c20:	e5932534 	ldr	r2, [r3, #1332]	@ 0x534
80020c24:	e51b3008 	ldr	r3, [fp, #-8]
80020c28:	e5832010 	str	r2, [r3, #16]
80020c2c:	e51b3008 	ldr	r3, [fp, #-8]
80020c30:	e59f2060 	ldr	r2, [pc, #96]	@ 80020c98 <brelse+0xdc>
80020c34:	e583200c 	str	r2, [r3, #12]
80020c38:	e59f3054 	ldr	r3, [pc, #84]	@ 80020c94 <brelse+0xd8>
80020c3c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020c40:	e5933534 	ldr	r3, [r3, #1332]	@ 0x534
80020c44:	e51b2008 	ldr	r2, [fp, #-8]
80020c48:	e583200c 	str	r2, [r3, #12]
80020c4c:	e59f3040 	ldr	r3, [pc, #64]	@ 80020c94 <brelse+0xd8>
80020c50:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020c54:	e1a02003 	mov	r2, r3
80020c58:	e51b3008 	ldr	r3, [fp, #-8]
80020c5c:	e5823534 	str	r3, [r2, #1332]	@ 0x534
80020c60:	e51b3008 	ldr	r3, [fp, #-8]
80020c64:	e5933000 	ldr	r3, [r3]
80020c68:	e3c32001 	bic	r2, r3, #1
80020c6c:	e51b3008 	ldr	r3, [fp, #-8]
80020c70:	e5832000 	str	r2, [r3]
80020c74:	e51b0008 	ldr	r0, [fp, #-8]
80020c78:	eb0013e6 	bl	80025c18 <wakeup>
80020c7c:	e59f0010 	ldr	r0, [pc, #16]	@ 80020c94 <brelse+0xd8>
80020c80:	eb0014fd 	bl	8002607c <release>
80020c84:	e1a00000 	nop			@ (mov r0, r0)
80020c88:	e24bd004 	sub	sp, fp, #4
80020c8c:	e8bd8800 	pop	{fp, pc}
80020c90:	800293fc 	.word	0x800293fc
80020c94:	800aa0c0 	.word	0x800aa0c0
80020c98:	800ab5e4 	.word	0x800ab5e4

80020c9c <get_mark>:
80020c9c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020ca0:	e28db000 	add	fp, sp, #0
80020ca4:	e24dd00c 	sub	sp, sp, #12
80020ca8:	e50b0008 	str	r0, [fp, #-8]
80020cac:	e50b100c 	str	r1, [fp, #-12]
80020cb0:	e51b3008 	ldr	r3, [fp, #-8]
80020cb4:	e2433006 	sub	r3, r3, #6
80020cb8:	e59f2034 	ldr	r2, [pc, #52]	@ 80020cf4 <get_mark+0x58>
80020cbc:	e2833008 	add	r3, r3, #8
80020cc0:	e1a03183 	lsl	r3, r3, #3
80020cc4:	e0823003 	add	r3, r2, r3
80020cc8:	e5932004 	ldr	r2, [r3, #4]
80020ccc:	e51b300c 	ldr	r3, [fp, #-12]
80020cd0:	e0823003 	add	r3, r2, r3
80020cd4:	e1a02183 	lsl	r2, r3, #3
80020cd8:	e59f3014 	ldr	r3, [pc, #20]	@ 80020cf4 <get_mark+0x58>
80020cdc:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80020ce0:	e0823003 	add	r3, r2, r3
80020ce4:	e1a00003 	mov	r0, r3
80020ce8:	e28bd000 	add	sp, fp, #0
80020cec:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020cf0:	e12fff1e 	bx	lr
80020cf4:	800ab7fc 	.word	0x800ab7fc

80020cf8 <blkid2mem>:
80020cf8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020cfc:	e28db000 	add	fp, sp, #0
80020d00:	e24dd00c 	sub	sp, sp, #12
80020d04:	e50b0008 	str	r0, [fp, #-8]
80020d08:	e50b100c 	str	r1, [fp, #-12]
80020d0c:	e59f3020 	ldr	r3, [pc, #32]	@ 80020d34 <blkid2mem+0x3c>
80020d10:	e5933038 	ldr	r3, [r3, #56]	@ 0x38
80020d14:	e51b100c 	ldr	r1, [fp, #-12]
80020d18:	e51b2008 	ldr	r2, [fp, #-8]
80020d1c:	e1a02211 	lsl	r2, r1, r2
80020d20:	e0833002 	add	r3, r3, r2
80020d24:	e1a00003 	mov	r0, r3
80020d28:	e28bd000 	add	sp, fp, #0
80020d2c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020d30:	e12fff1e 	bx	lr
80020d34:	800ab7fc 	.word	0x800ab7fc

80020d38 <mem2blkid>:
80020d38:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020d3c:	e28db000 	add	fp, sp, #0
80020d40:	e24dd00c 	sub	sp, sp, #12
80020d44:	e50b0008 	str	r0, [fp, #-8]
80020d48:	e50b100c 	str	r1, [fp, #-12]
80020d4c:	e51b200c 	ldr	r2, [fp, #-12]
80020d50:	e59f301c 	ldr	r3, [pc, #28]	@ 80020d74 <mem2blkid+0x3c>
80020d54:	e5933038 	ldr	r3, [r3, #56]	@ 0x38
80020d58:	e0422003 	sub	r2, r2, r3
80020d5c:	e51b3008 	ldr	r3, [fp, #-8]
80020d60:	e1a03332 	lsr	r3, r2, r3
80020d64:	e1a00003 	mov	r0, r3
80020d68:	e28bd000 	add	sp, fp, #0
80020d6c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020d70:	e12fff1e 	bx	lr
80020d74:	800ab7fc 	.word	0x800ab7fc

80020d78 <available>:
80020d78:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80020d7c:	e28db000 	add	fp, sp, #0
80020d80:	e24dd00c 	sub	sp, sp, #12
80020d84:	e50b0008 	str	r0, [fp, #-8]
80020d88:	e50b100c 	str	r1, [fp, #-12]
80020d8c:	e51b300c 	ldr	r3, [fp, #-12]
80020d90:	e203301f 	and	r3, r3, #31
80020d94:	e3a02001 	mov	r2, #1
80020d98:	e1a03312 	lsl	r3, r2, r3
80020d9c:	e1a02003 	mov	r2, r3
80020da0:	e51b3008 	ldr	r3, [fp, #-8]
80020da4:	e0033002 	and	r3, r3, r2
80020da8:	e1a00003 	mov	r0, r3
80020dac:	e28bd000 	add	sp, fp, #0
80020db0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80020db4:	e12fff1e 	bx	lr

80020db8 <kmem_init>:
80020db8:	e92d4800 	push	{fp, lr}
80020dbc:	e28db004 	add	fp, sp, #4
80020dc0:	e59f100c 	ldr	r1, [pc, #12]	@ 80020dd4 <kmem_init+0x1c>
80020dc4:	e59f000c 	ldr	r0, [pc, #12]	@ 80020dd8 <kmem_init+0x20>
80020dc8:	eb00148e 	bl	80026008 <initlock>
80020dcc:	e1a00000 	nop			@ (mov r0, r0)
80020dd0:	e8bd8800 	pop	{fp, pc}
80020dd4:	80029404 	.word	0x80029404
80020dd8:	800ab7fc 	.word	0x800ab7fc

80020ddc <kmem_init2>:
80020ddc:	e92d4800 	push	{fp, lr}
80020de0:	e28db004 	add	fp, sp, #4
80020de4:	e24dd028 	sub	sp, sp, #40	@ 0x28
80020de8:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80020dec:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
80020df0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80020df4:	e59f217c 	ldr	r2, [pc, #380]	@ 80020f78 <kmem_init2+0x19c>
80020df8:	e5823034 	str	r3, [r2, #52]	@ 0x34
80020dfc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80020e00:	e59f2170 	ldr	r2, [pc, #368]	@ 80020f78 <kmem_init2+0x19c>
80020e04:	e582303c 	str	r3, [r2, #60]	@ 0x3c
80020e08:	e59f3168 	ldr	r3, [pc, #360]	@ 80020f78 <kmem_init2+0x19c>
80020e0c:	e593203c 	ldr	r2, [r3, #60]	@ 0x3c
80020e10:	e59f3160 	ldr	r3, [pc, #352]	@ 80020f78 <kmem_init2+0x19c>
80020e14:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80020e18:	e0423003 	sub	r3, r2, r3
80020e1c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80020e20:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80020e24:	e1a038a3 	lsr	r3, r3, #17
80020e28:	e2833001 	add	r3, r3, #1
80020e2c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80020e30:	e3a03000 	mov	r3, #0
80020e34:	e50b3010 	str	r3, [fp, #-16]
80020e38:	e3a03006 	mov	r3, #6
80020e3c:	e50b3008 	str	r3, [fp, #-8]
80020e40:	ea00002a 	b	80020ef0 <kmem_init2+0x114>
80020e44:	e51b3008 	ldr	r3, [fp, #-8]
80020e48:	e1a03183 	lsl	r3, r3, #3
80020e4c:	e59f2128 	ldr	r2, [pc, #296]	@ 80020f7c <kmem_init2+0x1a0>
80020e50:	e0833002 	add	r3, r3, r2
80020e54:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
80020e58:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80020e5c:	e51b2010 	ldr	r2, [fp, #-16]
80020e60:	e5832004 	str	r2, [r3, #4]
80020e64:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80020e68:	e59f2110 	ldr	r2, [pc, #272]	@ 80020f80 <kmem_init2+0x1a4>
80020e6c:	e5832000 	str	r2, [r3]
80020e70:	e3a03000 	mov	r3, #0
80020e74:	e50b300c 	str	r3, [fp, #-12]
80020e78:	ea00000e 	b	80020eb8 <kmem_init2+0xdc>
80020e7c:	e51b3008 	ldr	r3, [fp, #-8]
80020e80:	e2833006 	add	r3, r3, #6
80020e84:	e51b100c 	ldr	r1, [fp, #-12]
80020e88:	e1a00003 	mov	r0, r3
80020e8c:	ebffff82 	bl	80020c9c <get_mark>
80020e90:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80020e94:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80020e98:	e3e02000 	mvn	r2, #0
80020e9c:	e5832000 	str	r2, [r3]
80020ea0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80020ea4:	e3a02000 	mov	r2, #0
80020ea8:	e5832004 	str	r2, [r3, #4]
80020eac:	e51b300c 	ldr	r3, [fp, #-12]
80020eb0:	e2833001 	add	r3, r3, #1
80020eb4:	e50b300c 	str	r3, [fp, #-12]
80020eb8:	e51b300c 	ldr	r3, [fp, #-12]
80020ebc:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80020ec0:	e1520003 	cmp	r2, r3
80020ec4:	8affffec 	bhi	80020e7c <kmem_init2+0xa0>
80020ec8:	e51b2010 	ldr	r2, [fp, #-16]
80020ecc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80020ed0:	e0823003 	add	r3, r2, r3
80020ed4:	e50b3010 	str	r3, [fp, #-16]
80020ed8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80020edc:	e1a03083 	lsl	r3, r3, #1
80020ee0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80020ee4:	e51b3008 	ldr	r3, [fp, #-8]
80020ee8:	e2433001 	sub	r3, r3, #1
80020eec:	e50b3008 	str	r3, [fp, #-8]
80020ef0:	e51b3008 	ldr	r3, [fp, #-8]
80020ef4:	e3530000 	cmp	r3, #0
80020ef8:	aaffffd1 	bge	80020e44 <kmem_init2+0x68>
80020efc:	e59f3074 	ldr	r3, [pc, #116]	@ 80020f78 <kmem_init2+0x19c>
80020f00:	e5932034 	ldr	r2, [r3, #52]	@ 0x34
80020f04:	e51b3010 	ldr	r3, [fp, #-16]
80020f08:	e1a03183 	lsl	r3, r3, #3
80020f0c:	e0823003 	add	r3, r2, r3
80020f10:	e2833eff 	add	r3, r3, #4080	@ 0xff0
80020f14:	e283300f 	add	r3, r3, #15
80020f18:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80020f1c:	e3c3300f 	bic	r3, r3, #15
80020f20:	e59f2050 	ldr	r2, [pc, #80]	@ 80020f78 <kmem_init2+0x19c>
80020f24:	e5823038 	str	r3, [r2, #56]	@ 0x38
80020f28:	e59f3048 	ldr	r3, [pc, #72]	@ 80020f78 <kmem_init2+0x19c>
80020f2c:	e5933038 	ldr	r3, [r3, #56]	@ 0x38
80020f30:	e50b3008 	str	r3, [fp, #-8]
80020f34:	ea000006 	b	80020f54 <kmem_init2+0x178>
80020f38:	e51b3008 	ldr	r3, [fp, #-8]
80020f3c:	e3a0100c 	mov	r1, #12
80020f40:	e1a00003 	mov	r0, r3
80020f44:	eb00018d 	bl	80021580 <kfree>
80020f48:	e51b3008 	ldr	r3, [fp, #-8]
80020f4c:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80020f50:	e50b3008 	str	r3, [fp, #-8]
80020f54:	e59f301c 	ldr	r3, [pc, #28]	@ 80020f78 <kmem_init2+0x19c>
80020f58:	e593203c 	ldr	r2, [r3, #60]	@ 0x3c
80020f5c:	e51b3008 	ldr	r3, [fp, #-8]
80020f60:	e1520003 	cmp	r2, r3
80020f64:	8afffff3 	bhi	80020f38 <kmem_init2+0x15c>
80020f68:	e1a00000 	nop			@ (mov r0, r0)
80020f6c:	e1a00000 	nop			@ (mov r0, r0)
80020f70:	e24bd004 	sub	sp, fp, #4
80020f74:	e8bd8800 	pop	{fp, pc}
80020f78:	800ab7fc 	.word	0x800ab7fc
80020f7c:	800ab83c 	.word	0x800ab83c
80020f80:	0000ffff 	.word	0x0000ffff

80020f84 <unmark_blk>:
80020f84:	e92d4800 	push	{fp, lr}
80020f88:	e28db004 	add	fp, sp, #4
80020f8c:	e24dd020 	sub	sp, sp, #32
80020f90:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80020f94:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
80020f98:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80020f9c:	e2433006 	sub	r3, r3, #6
80020fa0:	e2833008 	add	r3, r3, #8
80020fa4:	e1a03183 	lsl	r3, r3, #3
80020fa8:	e59f2168 	ldr	r2, [pc, #360]	@ 80021118 <unmark_blk+0x194>
80020fac:	e0833002 	add	r3, r3, r2
80020fb0:	e50b3008 	str	r3, [fp, #-8]
80020fb4:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80020fb8:	e1a032c3 	asr	r3, r3, #5
80020fbc:	e1a01003 	mov	r1, r3
80020fc0:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80020fc4:	ebffff34 	bl	80020c9c <get_mark>
80020fc8:	e50b000c 	str	r0, [fp, #-12]
80020fcc:	e51b300c 	ldr	r3, [fp, #-12]
80020fd0:	e5933004 	ldr	r3, [r3, #4]
80020fd4:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80020fd8:	e1a00003 	mov	r0, r3
80020fdc:	ebffff65 	bl	80020d78 <available>
80020fe0:	e1a03000 	mov	r3, r0
80020fe4:	e3530000 	cmp	r3, #0
80020fe8:	1a000001 	bne	80020ff4 <unmark_blk+0x70>
80020fec:	e59f0128 	ldr	r0, [pc, #296]	@ 8002111c <unmark_blk+0x198>
80020ff0:	eb0002b1 	bl	80021abc <panic>
80020ff4:	e51b300c 	ldr	r3, [fp, #-12]
80020ff8:	e5933004 	ldr	r3, [r3, #4]
80020ffc:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80021000:	e202201f 	and	r2, r2, #31
80021004:	e3a01001 	mov	r1, #1
80021008:	e1a02211 	lsl	r2, r1, r2
8002100c:	e1e02002 	mvn	r2, r2
80021010:	e0022003 	and	r2, r2, r3
80021014:	e51b300c 	ldr	r3, [fp, #-12]
80021018:	e5832004 	str	r2, [r3, #4]
8002101c:	e51b300c 	ldr	r3, [fp, #-12]
80021020:	e5933004 	ldr	r3, [r3, #4]
80021024:	e3530000 	cmp	r3, #0
80021028:	1a000037 	bne	8002110c <unmark_blk+0x188>
8002102c:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80021030:	e1a032c3 	asr	r3, r3, #5
80021034:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80021038:	e51b300c 	ldr	r3, [fp, #-12]
8002103c:	e5933000 	ldr	r3, [r3]
80021040:	e1a03823 	lsr	r3, r3, #16
80021044:	e50b3010 	str	r3, [fp, #-16]
80021048:	e51b300c 	ldr	r3, [fp, #-12]
8002104c:	e5933000 	ldr	r3, [r3]
80021050:	e6ff3073 	uxth	r3, r3
80021054:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80021058:	e51b3010 	ldr	r3, [fp, #-16]
8002105c:	e59f20bc 	ldr	r2, [pc, #188]	@ 80021120 <unmark_blk+0x19c>
80021060:	e1530002 	cmp	r3, r2
80021064:	0a00000d 	beq	800210a0 <unmark_blk+0x11c>
80021068:	e51b1010 	ldr	r1, [fp, #-16]
8002106c:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80021070:	ebffff09 	bl	80020c9c <get_mark>
80021074:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80021078:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002107c:	e5933000 	ldr	r3, [r3]
80021080:	e1a03823 	lsr	r3, r3, #16
80021084:	e1a03803 	lsl	r3, r3, #16
80021088:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
8002108c:	e6ff2072 	uxth	r2, r2
80021090:	e1832002 	orr	r2, r3, r2
80021094:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021098:	e5832000 	str	r2, [r3]
8002109c:	ea000007 	b	800210c0 <unmark_blk+0x13c>
800210a0:	e51b3008 	ldr	r3, [fp, #-8]
800210a4:	e5932000 	ldr	r2, [r3]
800210a8:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
800210ac:	e1520003 	cmp	r2, r3
800210b0:	1a000002 	bne	800210c0 <unmark_blk+0x13c>
800210b4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800210b8:	e51b3008 	ldr	r3, [fp, #-8]
800210bc:	e5832000 	str	r2, [r3]
800210c0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800210c4:	e59f2054 	ldr	r2, [pc, #84]	@ 80021120 <unmark_blk+0x19c>
800210c8:	e1530002 	cmp	r3, r2
800210cc:	0a00000b 	beq	80021100 <unmark_blk+0x17c>
800210d0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800210d4:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
800210d8:	ebfffeef 	bl	80020c9c <get_mark>
800210dc:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
800210e0:	e51b3010 	ldr	r3, [fp, #-16]
800210e4:	e1a02803 	lsl	r2, r3, #16
800210e8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800210ec:	e5933000 	ldr	r3, [r3]
800210f0:	e6ff3073 	uxth	r3, r3
800210f4:	e1822003 	orr	r2, r2, r3
800210f8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800210fc:	e5832000 	str	r2, [r3]
80021100:	e51b300c 	ldr	r3, [fp, #-12]
80021104:	e3e02000 	mvn	r2, #0
80021108:	e5832000 	str	r2, [r3]
8002110c:	e1a00000 	nop			@ (mov r0, r0)
80021110:	e24bd004 	sub	sp, fp, #4
80021114:	e8bd8800 	pop	{fp, pc}
80021118:	800ab7fc 	.word	0x800ab7fc
8002111c:	8002940c 	.word	0x8002940c
80021120:	0000ffff 	.word	0x0000ffff

80021124 <mark_blk>:
80021124:	e92d4800 	push	{fp, lr}
80021128:	e28db004 	add	fp, sp, #4
8002112c:	e24dd018 	sub	sp, sp, #24
80021130:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80021134:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80021138:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002113c:	e2433006 	sub	r3, r3, #6
80021140:	e2833008 	add	r3, r3, #8
80021144:	e1a03183 	lsl	r3, r3, #3
80021148:	e59f2118 	ldr	r2, [pc, #280]	@ 80021268 <mark_blk+0x144>
8002114c:	e0833002 	add	r3, r3, r2
80021150:	e50b3008 	str	r3, [fp, #-8]
80021154:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80021158:	e1a032c3 	asr	r3, r3, #5
8002115c:	e1a01003 	mov	r1, r3
80021160:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80021164:	ebfffecc 	bl	80020c9c <get_mark>
80021168:	e50b000c 	str	r0, [fp, #-12]
8002116c:	e51b300c 	ldr	r3, [fp, #-12]
80021170:	e5933004 	ldr	r3, [r3, #4]
80021174:	e3530000 	cmp	r3, #0
80021178:	03a03001 	moveq	r3, #1
8002117c:	13a03000 	movne	r3, #0
80021180:	e6ef3073 	uxtb	r3, r3
80021184:	e50b3010 	str	r3, [fp, #-16]
80021188:	e51b300c 	ldr	r3, [fp, #-12]
8002118c:	e5933004 	ldr	r3, [r3, #4]
80021190:	e51b101c 	ldr	r1, [fp, #-28]	@ 0xffffffe4
80021194:	e1a00003 	mov	r0, r3
80021198:	ebfffef6 	bl	80020d78 <available>
8002119c:	e1a03000 	mov	r3, r0
800211a0:	e3530000 	cmp	r3, #0
800211a4:	0a000001 	beq	800211b0 <mark_blk+0x8c>
800211a8:	e59f00bc 	ldr	r0, [pc, #188]	@ 8002126c <mark_blk+0x148>
800211ac:	eb000242 	bl	80021abc <panic>
800211b0:	e51b300c 	ldr	r3, [fp, #-12]
800211b4:	e5933004 	ldr	r3, [r3, #4]
800211b8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
800211bc:	e202201f 	and	r2, r2, #31
800211c0:	e3a01001 	mov	r1, #1
800211c4:	e1a02211 	lsl	r2, r1, r2
800211c8:	e1832002 	orr	r2, r3, r2
800211cc:	e51b300c 	ldr	r3, [fp, #-12]
800211d0:	e5832004 	str	r2, [r3, #4]
800211d4:	e51b3010 	ldr	r3, [fp, #-16]
800211d8:	e3530000 	cmp	r3, #0
800211dc:	0a00001e 	beq	8002125c <mark_blk+0x138>
800211e0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800211e4:	e1a032c3 	asr	r3, r3, #5
800211e8:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
800211ec:	e51b3008 	ldr	r3, [fp, #-8]
800211f0:	e5933000 	ldr	r3, [r3]
800211f4:	e1e03803 	mvn	r3, r3, lsl #16
800211f8:	e1e03823 	mvn	r3, r3, lsr #16
800211fc:	e51b200c 	ldr	r2, [fp, #-12]
80021200:	e5823000 	str	r3, [r2]
80021204:	e51b3008 	ldr	r3, [fp, #-8]
80021208:	e5933000 	ldr	r3, [r3]
8002120c:	e59f205c 	ldr	r2, [pc, #92]	@ 80021270 <mark_blk+0x14c>
80021210:	e1530002 	cmp	r3, r2
80021214:	0a00000d 	beq	80021250 <mark_blk+0x12c>
80021218:	e51b3008 	ldr	r3, [fp, #-8]
8002121c:	e5933000 	ldr	r3, [r3]
80021220:	e1a01003 	mov	r1, r3
80021224:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80021228:	ebfffe9b 	bl	80020c9c <get_mark>
8002122c:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80021230:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80021234:	e1a02803 	lsl	r2, r3, #16
80021238:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002123c:	e5933000 	ldr	r3, [r3]
80021240:	e6ff3073 	uxth	r3, r3
80021244:	e1822003 	orr	r2, r2, r3
80021248:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002124c:	e5832000 	str	r2, [r3]
80021250:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
80021254:	e51b3008 	ldr	r3, [fp, #-8]
80021258:	e5832000 	str	r2, [r3]
8002125c:	e1a00000 	nop			@ (mov r0, r0)
80021260:	e24bd004 	sub	sp, fp, #4
80021264:	e8bd8800 	pop	{fp, pc}
80021268:	800ab7fc 	.word	0x800ab7fc
8002126c:	8002941c 	.word	0x8002941c
80021270:	0000ffff 	.word	0x0000ffff

80021274 <get_blk>:
80021274:	e92d4800 	push	{fp, lr}
80021278:	e28db004 	add	fp, sp, #4
8002127c:	e24dd018 	sub	sp, sp, #24
80021280:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80021284:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021288:	e2433006 	sub	r3, r3, #6
8002128c:	e2833008 	add	r3, r3, #8
80021290:	e1a03183 	lsl	r3, r3, #3
80021294:	e59f20c0 	ldr	r2, [pc, #192]	@ 8002135c <get_blk+0xe8>
80021298:	e0833002 	add	r3, r3, r2
8002129c:	e50b300c 	str	r3, [fp, #-12]
800212a0:	e51b300c 	ldr	r3, [fp, #-12]
800212a4:	e5933000 	ldr	r3, [r3]
800212a8:	e1a01003 	mov	r1, r3
800212ac:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
800212b0:	ebfffe79 	bl	80020c9c <get_mark>
800212b4:	e50b0010 	str	r0, [fp, #-16]
800212b8:	e51b3010 	ldr	r3, [fp, #-16]
800212bc:	e5933004 	ldr	r3, [r3, #4]
800212c0:	e3530000 	cmp	r3, #0
800212c4:	1a000001 	bne	800212d0 <get_blk+0x5c>
800212c8:	e59f0090 	ldr	r0, [pc, #144]	@ 80021360 <get_blk+0xec>
800212cc:	eb0001fa 	bl	80021abc <panic>
800212d0:	e3a03000 	mov	r3, #0
800212d4:	e50b3008 	str	r3, [fp, #-8]
800212d8:	ea000018 	b	80021340 <get_blk+0xcc>
800212dc:	e51b3010 	ldr	r3, [fp, #-16]
800212e0:	e5933004 	ldr	r3, [r3, #4]
800212e4:	e3a01001 	mov	r1, #1
800212e8:	e51b2008 	ldr	r2, [fp, #-8]
800212ec:	e1a02211 	lsl	r2, r1, r2
800212f0:	e0033002 	and	r3, r3, r2
800212f4:	e3530000 	cmp	r3, #0
800212f8:	0a00000d 	beq	80021334 <get_blk+0xc0>
800212fc:	e51b300c 	ldr	r3, [fp, #-12]
80021300:	e5933000 	ldr	r3, [r3]
80021304:	e1a02283 	lsl	r2, r3, #5
80021308:	e51b3008 	ldr	r3, [fp, #-8]
8002130c:	e0823003 	add	r3, r2, r3
80021310:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80021314:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80021318:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
8002131c:	ebffff18 	bl	80020f84 <unmark_blk>
80021320:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80021324:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80021328:	ebfffe72 	bl	80020cf8 <blkid2mem>
8002132c:	e1a03000 	mov	r3, r0
80021330:	ea000006 	b	80021350 <get_blk+0xdc>
80021334:	e51b3008 	ldr	r3, [fp, #-8]
80021338:	e2833001 	add	r3, r3, #1
8002133c:	e50b3008 	str	r3, [fp, #-8]
80021340:	e51b3008 	ldr	r3, [fp, #-8]
80021344:	e353001f 	cmp	r3, #31
80021348:	daffffe3 	ble	800212dc <get_blk+0x68>
8002134c:	e3a03000 	mov	r3, #0
80021350:	e1a00003 	mov	r0, r3
80021354:	e24bd004 	sub	sp, fp, #4
80021358:	e8bd8800 	pop	{fp, pc}
8002135c:	800ab7fc 	.word	0x800ab7fc
80021360:	8002942c 	.word	0x8002942c

80021364 <_kmalloc>:
80021364:	e92d4800 	push	{fp, lr}
80021368:	e28db004 	add	fp, sp, #4
8002136c:	e24dd010 	sub	sp, sp, #16
80021370:	e50b0010 	str	r0, [fp, #-16]
80021374:	e51b3010 	ldr	r3, [fp, #-16]
80021378:	e2433006 	sub	r3, r3, #6
8002137c:	e2833008 	add	r3, r3, #8
80021380:	e1a03183 	lsl	r3, r3, #3
80021384:	e59f2090 	ldr	r2, [pc, #144]	@ 8002141c <_kmalloc+0xb8>
80021388:	e0833002 	add	r3, r3, r2
8002138c:	e50b300c 	str	r3, [fp, #-12]
80021390:	e3a03000 	mov	r3, #0
80021394:	e50b3008 	str	r3, [fp, #-8]
80021398:	e51b300c 	ldr	r3, [fp, #-12]
8002139c:	e5933000 	ldr	r3, [r3]
800213a0:	e59f2078 	ldr	r2, [pc, #120]	@ 80021420 <_kmalloc+0xbc>
800213a4:	e1530002 	cmp	r3, r2
800213a8:	0a000003 	beq	800213bc <_kmalloc+0x58>
800213ac:	e51b0010 	ldr	r0, [fp, #-16]
800213b0:	ebffffaf 	bl	80021274 <get_blk>
800213b4:	e50b0008 	str	r0, [fp, #-8]
800213b8:	ea000013 	b	8002140c <_kmalloc+0xa8>
800213bc:	e51b3010 	ldr	r3, [fp, #-16]
800213c0:	e353000b 	cmp	r3, #11
800213c4:	ca000010 	bgt	8002140c <_kmalloc+0xa8>
800213c8:	e51b3010 	ldr	r3, [fp, #-16]
800213cc:	e2833001 	add	r3, r3, #1
800213d0:	e1a00003 	mov	r0, r3
800213d4:	ebffffe2 	bl	80021364 <_kmalloc>
800213d8:	e50b0008 	str	r0, [fp, #-8]
800213dc:	e51b3008 	ldr	r3, [fp, #-8]
800213e0:	e3530000 	cmp	r3, #0
800213e4:	0a000008 	beq	8002140c <_kmalloc+0xa8>
800213e8:	e3a02001 	mov	r2, #1
800213ec:	e51b3010 	ldr	r3, [fp, #-16]
800213f0:	e1a03312 	lsl	r3, r2, r3
800213f4:	e1a02003 	mov	r2, r3
800213f8:	e51b3008 	ldr	r3, [fp, #-8]
800213fc:	e0833002 	add	r3, r3, r2
80021400:	e51b1010 	ldr	r1, [fp, #-16]
80021404:	e1a00003 	mov	r0, r3
80021408:	eb00001e 	bl	80021488 <_kfree>
8002140c:	e51b3008 	ldr	r3, [fp, #-8]
80021410:	e1a00003 	mov	r0, r3
80021414:	e24bd004 	sub	sp, fp, #4
80021418:	e8bd8800 	pop	{fp, pc}
8002141c:	800ab7fc 	.word	0x800ab7fc
80021420:	0000ffff 	.word	0x0000ffff

80021424 <kmalloc>:
80021424:	e92d4800 	push	{fp, lr}
80021428:	e28db004 	add	fp, sp, #4
8002142c:	e24dd010 	sub	sp, sp, #16
80021430:	e50b0010 	str	r0, [fp, #-16]
80021434:	e51b3010 	ldr	r3, [fp, #-16]
80021438:	e353000c 	cmp	r3, #12
8002143c:	ca000002 	bgt	8002144c <kmalloc+0x28>
80021440:	e51b3010 	ldr	r3, [fp, #-16]
80021444:	e3530005 	cmp	r3, #5
80021448:	ca000001 	bgt	80021454 <kmalloc+0x30>
8002144c:	e59f002c 	ldr	r0, [pc, #44]	@ 80021480 <kmalloc+0x5c>
80021450:	eb000199 	bl	80021abc <panic>
80021454:	e59f0028 	ldr	r0, [pc, #40]	@ 80021484 <kmalloc+0x60>
80021458:	eb0012fc 	bl	80026050 <acquire>
8002145c:	e51b0010 	ldr	r0, [fp, #-16]
80021460:	ebffffbf 	bl	80021364 <_kmalloc>
80021464:	e50b0008 	str	r0, [fp, #-8]
80021468:	e59f0014 	ldr	r0, [pc, #20]	@ 80021484 <kmalloc+0x60>
8002146c:	eb001302 	bl	8002607c <release>
80021470:	e51b3008 	ldr	r3, [fp, #-8]
80021474:	e1a00003 	mov	r0, r3
80021478:	e24bd004 	sub	sp, fp, #4
8002147c:	e8bd8800 	pop	{fp, pc}
80021480:	80029444 	.word	0x80029444
80021484:	800ab7fc 	.word	0x800ab7fc

80021488 <_kfree>:
80021488:	e92d4800 	push	{fp, lr}
8002148c:	e28db004 	add	fp, sp, #4
80021490:	e24dd018 	sub	sp, sp, #24
80021494:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80021498:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
8002149c:	e51b1018 	ldr	r1, [fp, #-24]	@ 0xffffffe8
800214a0:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
800214a4:	ebfffe23 	bl	80020d38 <mem2blkid>
800214a8:	e50b0008 	str	r0, [fp, #-8]
800214ac:	e51b3008 	ldr	r3, [fp, #-8]
800214b0:	e1a032c3 	asr	r3, r3, #5
800214b4:	e1a01003 	mov	r1, r3
800214b8:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
800214bc:	ebfffdf6 	bl	80020c9c <get_mark>
800214c0:	e50b000c 	str	r0, [fp, #-12]
800214c4:	e51b300c 	ldr	r3, [fp, #-12]
800214c8:	e5933004 	ldr	r3, [r3, #4]
800214cc:	e51b1008 	ldr	r1, [fp, #-8]
800214d0:	e1a00003 	mov	r0, r3
800214d4:	ebfffe27 	bl	80020d78 <available>
800214d8:	e1a03000 	mov	r3, r0
800214dc:	e3530000 	cmp	r3, #0
800214e0:	0a000001 	beq	800214ec <_kfree+0x64>
800214e4:	e59f0090 	ldr	r0, [pc, #144]	@ 8002157c <_kfree+0xf4>
800214e8:	eb000173 	bl	80021abc <panic>
800214ec:	e51b3008 	ldr	r3, [fp, #-8]
800214f0:	e2233001 	eor	r3, r3, #1
800214f4:	e50b3010 	str	r3, [fp, #-16]
800214f8:	e51b300c 	ldr	r3, [fp, #-12]
800214fc:	e5933004 	ldr	r3, [r3, #4]
80021500:	e51b1010 	ldr	r1, [fp, #-16]
80021504:	e1a00003 	mov	r0, r3
80021508:	ebfffe1a 	bl	80020d78 <available>
8002150c:	e1a03000 	mov	r3, r0
80021510:	e3530000 	cmp	r3, #0
80021514:	0a000002 	beq	80021524 <_kfree+0x9c>
80021518:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002151c:	e353000c 	cmp	r3, #12
80021520:	1a000003 	bne	80021534 <_kfree+0xac>
80021524:	e51b1008 	ldr	r1, [fp, #-8]
80021528:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
8002152c:	ebfffefc 	bl	80021124 <mark_blk>
80021530:	ea00000e 	b	80021570 <_kfree+0xe8>
80021534:	e51b1010 	ldr	r1, [fp, #-16]
80021538:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
8002153c:	ebfffe90 	bl	80020f84 <unmark_blk>
80021540:	e51b3008 	ldr	r3, [fp, #-8]
80021544:	e3c33001 	bic	r3, r3, #1
80021548:	e1a01003 	mov	r1, r3
8002154c:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
80021550:	ebfffde8 	bl	80020cf8 <blkid2mem>
80021554:	e1a02000 	mov	r2, r0
80021558:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002155c:	e2833001 	add	r3, r3, #1
80021560:	e1a01003 	mov	r1, r3
80021564:	e1a00002 	mov	r0, r2
80021568:	ebffffc6 	bl	80021488 <_kfree>
8002156c:	e1a00000 	nop			@ (mov r0, r0)
80021570:	e1a00000 	nop			@ (mov r0, r0)
80021574:	e24bd004 	sub	sp, fp, #4
80021578:	e8bd8800 	pop	{fp, pc}
8002157c:	80029464 	.word	0x80029464

80021580 <kfree>:
80021580:	e92d4800 	push	{fp, lr}
80021584:	e28db004 	add	fp, sp, #4
80021588:	e24dd008 	sub	sp, sp, #8
8002158c:	e50b0008 	str	r0, [fp, #-8]
80021590:	e50b100c 	str	r1, [fp, #-12]
80021594:	e51b300c 	ldr	r3, [fp, #-12]
80021598:	e353000c 	cmp	r3, #12
8002159c:	ca00000b 	bgt	800215d0 <kfree+0x50>
800215a0:	e51b300c 	ldr	r3, [fp, #-12]
800215a4:	e3530005 	cmp	r3, #5
800215a8:	da000008 	ble	800215d0 <kfree+0x50>
800215ac:	e3a02001 	mov	r2, #1
800215b0:	e51b300c 	ldr	r3, [fp, #-12]
800215b4:	e1a03312 	lsl	r3, r2, r3
800215b8:	e2433001 	sub	r3, r3, #1
800215bc:	e1a02003 	mov	r2, r3
800215c0:	e51b3008 	ldr	r3, [fp, #-8]
800215c4:	e0033002 	and	r3, r3, r2
800215c8:	e3530000 	cmp	r3, #0
800215cc:	0a000001 	beq	800215d8 <kfree+0x58>
800215d0:	e59f0028 	ldr	r0, [pc, #40]	@ 80021600 <kfree+0x80>
800215d4:	eb000138 	bl	80021abc <panic>
800215d8:	e59f0024 	ldr	r0, [pc, #36]	@ 80021604 <kfree+0x84>
800215dc:	eb00129b 	bl	80026050 <acquire>
800215e0:	e51b100c 	ldr	r1, [fp, #-12]
800215e4:	e51b0008 	ldr	r0, [fp, #-8]
800215e8:	ebffffa6 	bl	80021488 <_kfree>
800215ec:	e59f0010 	ldr	r0, [pc, #16]	@ 80021604 <kfree+0x84>
800215f0:	eb0012a1 	bl	8002607c <release>
800215f4:	e1a00000 	nop			@ (mov r0, r0)
800215f8:	e24bd004 	sub	sp, fp, #4
800215fc:	e8bd8800 	pop	{fp, pc}
80021600:	80029478 	.word	0x80029478
80021604:	800ab7fc 	.word	0x800ab7fc

80021608 <free_page>:
80021608:	e92d4800 	push	{fp, lr}
8002160c:	e28db004 	add	fp, sp, #4
80021610:	e24dd008 	sub	sp, sp, #8
80021614:	e50b0008 	str	r0, [fp, #-8]
80021618:	e3a0100c 	mov	r1, #12
8002161c:	e51b0008 	ldr	r0, [fp, #-8]
80021620:	ebffffd6 	bl	80021580 <kfree>
80021624:	e1a00000 	nop			@ (mov r0, r0)
80021628:	e24bd004 	sub	sp, fp, #4
8002162c:	e8bd8800 	pop	{fp, pc}

80021630 <alloc_page>:
80021630:	e92d4800 	push	{fp, lr}
80021634:	e28db004 	add	fp, sp, #4
80021638:	e3a0000c 	mov	r0, #12
8002163c:	ebffff78 	bl	80021424 <kmalloc>
80021640:	e1a03000 	mov	r3, r0
80021644:	e1a00003 	mov	r0, r3
80021648:	e8bd8800 	pop	{fp, pc}

8002164c <get_order>:
8002164c:	e92d4800 	push	{fp, lr}
80021650:	e28db004 	add	fp, sp, #4
80021654:	e24dd010 	sub	sp, sp, #16
80021658:	e50b0010 	str	r0, [fp, #-16]
8002165c:	e51b3010 	ldr	r3, [fp, #-16]
80021660:	e2433001 	sub	r3, r3, #1
80021664:	e50b3010 	str	r3, [fp, #-16]
80021668:	e51b3010 	ldr	r3, [fp, #-16]
8002166c:	e1a030a3 	lsr	r3, r3, #1
80021670:	e51b2010 	ldr	r2, [fp, #-16]
80021674:	e1823003 	orr	r3, r2, r3
80021678:	e50b3010 	str	r3, [fp, #-16]
8002167c:	e51b3010 	ldr	r3, [fp, #-16]
80021680:	e1a03123 	lsr	r3, r3, #2
80021684:	e51b2010 	ldr	r2, [fp, #-16]
80021688:	e1823003 	orr	r3, r2, r3
8002168c:	e50b3010 	str	r3, [fp, #-16]
80021690:	e51b3010 	ldr	r3, [fp, #-16]
80021694:	e1a03223 	lsr	r3, r3, #4
80021698:	e51b2010 	ldr	r2, [fp, #-16]
8002169c:	e1823003 	orr	r3, r2, r3
800216a0:	e50b3010 	str	r3, [fp, #-16]
800216a4:	e51b3010 	ldr	r3, [fp, #-16]
800216a8:	e1a03423 	lsr	r3, r3, #8
800216ac:	e51b2010 	ldr	r2, [fp, #-16]
800216b0:	e1823003 	orr	r3, r2, r3
800216b4:	e50b3010 	str	r3, [fp, #-16]
800216b8:	e51b3010 	ldr	r3, [fp, #-16]
800216bc:	e1a03823 	lsr	r3, r3, #16
800216c0:	e51b2010 	ldr	r2, [fp, #-16]
800216c4:	e1823003 	orr	r3, r2, r3
800216c8:	e50b3010 	str	r3, [fp, #-16]
800216cc:	e51b3010 	ldr	r3, [fp, #-16]
800216d0:	e2833001 	add	r3, r3, #1
800216d4:	e50b3010 	str	r3, [fp, #-16]
800216d8:	e3a03000 	mov	r3, #0
800216dc:	e50b3008 	str	r3, [fp, #-8]
800216e0:	ea00000a 	b	80021710 <get_order+0xc4>
800216e4:	e3a02001 	mov	r2, #1
800216e8:	e51b3008 	ldr	r3, [fp, #-8]
800216ec:	e1a03312 	lsl	r3, r2, r3
800216f0:	e1a02003 	mov	r2, r3
800216f4:	e51b3010 	ldr	r3, [fp, #-16]
800216f8:	e0033002 	and	r3, r3, r2
800216fc:	e3530000 	cmp	r3, #0
80021700:	1a000006 	bne	80021720 <get_order+0xd4>
80021704:	e51b3008 	ldr	r3, [fp, #-8]
80021708:	e2833001 	add	r3, r3, #1
8002170c:	e50b3008 	str	r3, [fp, #-8]
80021710:	e51b3008 	ldr	r3, [fp, #-8]
80021714:	e353001f 	cmp	r3, #31
80021718:	9afffff1 	bls	800216e4 <get_order+0x98>
8002171c:	ea000000 	b	80021724 <get_order+0xd8>
80021720:	e1a00000 	nop			@ (mov r0, r0)
80021724:	e51b3008 	ldr	r3, [fp, #-8]
80021728:	e3530005 	cmp	r3, #5
8002172c:	8a000002 	bhi	8002173c <get_order+0xf0>
80021730:	e3a03006 	mov	r3, #6
80021734:	e50b3008 	str	r3, [fp, #-8]
80021738:	ea000004 	b	80021750 <get_order+0x104>
8002173c:	e51b3008 	ldr	r3, [fp, #-8]
80021740:	e353000c 	cmp	r3, #12
80021744:	9a000001 	bls	80021750 <get_order+0x104>
80021748:	e59f0010 	ldr	r0, [pc, #16]	@ 80021760 <get_order+0x114>
8002174c:	eb0000da 	bl	80021abc <panic>
80021750:	e51b3008 	ldr	r3, [fp, #-8]
80021754:	e1a00003 	mov	r0, r3
80021758:	e24bd004 	sub	sp, fp, #4
8002175c:	e8bd8800 	pop	{fp, pc}
80021760:	800294a8 	.word	0x800294a8

80021764 <printint>:
80021764:	e92d4800 	push	{fp, lr}
80021768:	e28db004 	add	fp, sp, #4
8002176c:	e24dd028 	sub	sp, sp, #40	@ 0x28
80021770:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80021774:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
80021778:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
8002177c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80021780:	e3530000 	cmp	r3, #0
80021784:	0a00000a 	beq	800217b4 <printint+0x50>
80021788:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002178c:	e1a03fa3 	lsr	r3, r3, #31
80021790:	e6ef3073 	uxtb	r3, r3
80021794:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
80021798:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
8002179c:	e3530000 	cmp	r3, #0
800217a0:	0a000003 	beq	800217b4 <printint+0x50>
800217a4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800217a8:	e2633000 	rsb	r3, r3, #0
800217ac:	e50b300c 	str	r3, [fp, #-12]
800217b0:	ea000001 	b	800217bc <printint+0x58>
800217b4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800217b8:	e50b300c 	str	r3, [fp, #-12]
800217bc:	e3a03000 	mov	r3, #0
800217c0:	e50b3008 	str	r3, [fp, #-8]
800217c4:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
800217c8:	e51b300c 	ldr	r3, [fp, #-12]
800217cc:	e1a01002 	mov	r1, r2
800217d0:	e1a00003 	mov	r0, r3
800217d4:	eb001e90 	bl	8002921c <__aeabi_uidivmod>
800217d8:	e1a03001 	mov	r3, r1
800217dc:	e1a01003 	mov	r1, r3
800217e0:	e51b3008 	ldr	r3, [fp, #-8]
800217e4:	e2832001 	add	r2, r3, #1
800217e8:	e50b2008 	str	r2, [fp, #-8]
800217ec:	e59f209c 	ldr	r2, [pc, #156]	@ 80021890 <printint+0x12c>
800217f0:	e7d22001 	ldrb	r2, [r2, r1]
800217f4:	e2433004 	sub	r3, r3, #4
800217f8:	e083300b 	add	r3, r3, fp
800217fc:	e5432018 	strb	r2, [r3, #-24]	@ 0xffffffe8
80021800:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80021804:	e1a01003 	mov	r1, r3
80021808:	e51b000c 	ldr	r0, [fp, #-12]
8002180c:	eb001e45 	bl	80029128 <__udivsi3>
80021810:	e1a03000 	mov	r3, r0
80021814:	e50b300c 	str	r3, [fp, #-12]
80021818:	e51b300c 	ldr	r3, [fp, #-12]
8002181c:	e3530000 	cmp	r3, #0
80021820:	1affffe7 	bne	800217c4 <printint+0x60>
80021824:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80021828:	e3530000 	cmp	r3, #0
8002182c:	0a00000d 	beq	80021868 <printint+0x104>
80021830:	e51b3008 	ldr	r3, [fp, #-8]
80021834:	e2832001 	add	r2, r3, #1
80021838:	e50b2008 	str	r2, [fp, #-8]
8002183c:	e2433004 	sub	r3, r3, #4
80021840:	e083300b 	add	r3, r3, fp
80021844:	e3a0202d 	mov	r2, #45	@ 0x2d
80021848:	e5432018 	strb	r2, [r3, #-24]	@ 0xffffffe8
8002184c:	ea000005 	b	80021868 <printint+0x104>
80021850:	e24b201c 	sub	r2, fp, #28
80021854:	e51b3008 	ldr	r3, [fp, #-8]
80021858:	e0823003 	add	r3, r2, r3
8002185c:	e5d33000 	ldrb	r3, [r3]
80021860:	e1a00003 	mov	r0, r3
80021864:	eb0000ad 	bl	80021b20 <consputc>
80021868:	e51b3008 	ldr	r3, [fp, #-8]
8002186c:	e2433001 	sub	r3, r3, #1
80021870:	e50b3008 	str	r3, [fp, #-8]
80021874:	e51b3008 	ldr	r3, [fp, #-8]
80021878:	e3530000 	cmp	r3, #0
8002187c:	aafffff3 	bge	80021850 <printint+0xec>
80021880:	e1a00000 	nop			@ (mov r0, r0)
80021884:	e1a00000 	nop			@ (mov r0, r0)
80021888:	e24bd004 	sub	sp, fp, #4
8002188c:	e8bd8800 	pop	{fp, pc}
80021890:	8002a000 	.word	0x8002a000

80021894 <cprintf>:
80021894:	e92d000f 	push	{r0, r1, r2, r3}
80021898:	e92d4800 	push	{fp, lr}
8002189c:	e28db004 	add	fp, sp, #4
800218a0:	e24dd018 	sub	sp, sp, #24
800218a4:	e59f3204 	ldr	r3, [pc, #516]	@ 80021ab0 <cprintf+0x21c>
800218a8:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
800218ac:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
800218b0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800218b4:	e3530000 	cmp	r3, #0
800218b8:	0a000001 	beq	800218c4 <cprintf+0x30>
800218bc:	e59f01ec 	ldr	r0, [pc, #492]	@ 80021ab0 <cprintf+0x21c>
800218c0:	eb0011e2 	bl	80026050 <acquire>
800218c4:	e59b3004 	ldr	r3, [fp, #4]
800218c8:	e3530000 	cmp	r3, #0
800218cc:	1a000001 	bne	800218d8 <cprintf+0x44>
800218d0:	e59f01dc 	ldr	r0, [pc, #476]	@ 80021ab4 <cprintf+0x220>
800218d4:	eb000078 	bl	80021abc <panic>
800218d8:	e28b3008 	add	r3, fp, #8
800218dc:	e50b300c 	str	r3, [fp, #-12]
800218e0:	e3a03000 	mov	r3, #0
800218e4:	e50b3008 	str	r3, [fp, #-8]
800218e8:	ea00005c 	b	80021a60 <cprintf+0x1cc>
800218ec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800218f0:	e3530025 	cmp	r3, #37	@ 0x25
800218f4:	0a000002 	beq	80021904 <cprintf+0x70>
800218f8:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
800218fc:	eb000087 	bl	80021b20 <consputc>
80021900:	ea000053 	b	80021a54 <cprintf+0x1c0>
80021904:	e59b2004 	ldr	r2, [fp, #4]
80021908:	e51b3008 	ldr	r3, [fp, #-8]
8002190c:	e2833001 	add	r3, r3, #1
80021910:	e50b3008 	str	r3, [fp, #-8]
80021914:	e51b3008 	ldr	r3, [fp, #-8]
80021918:	e0823003 	add	r3, r2, r3
8002191c:	e5d33000 	ldrb	r3, [r3]
80021920:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80021924:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021928:	e3530000 	cmp	r3, #0
8002192c:	0a000054 	beq	80021a84 <cprintf+0x1f0>
80021930:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021934:	e3530078 	cmp	r3, #120	@ 0x78
80021938:	0a00001d 	beq	800219b4 <cprintf+0x120>
8002193c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021940:	e3530078 	cmp	r3, #120	@ 0x78
80021944:	ca00003d 	bgt	80021a40 <cprintf+0x1ac>
80021948:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002194c:	e3530073 	cmp	r3, #115	@ 0x73
80021950:	0a000020 	beq	800219d8 <cprintf+0x144>
80021954:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021958:	e3530073 	cmp	r3, #115	@ 0x73
8002195c:	ca000037 	bgt	80021a40 <cprintf+0x1ac>
80021960:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021964:	e3530070 	cmp	r3, #112	@ 0x70
80021968:	0a000011 	beq	800219b4 <cprintf+0x120>
8002196c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021970:	e3530070 	cmp	r3, #112	@ 0x70
80021974:	ca000031 	bgt	80021a40 <cprintf+0x1ac>
80021978:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002197c:	e3530025 	cmp	r3, #37	@ 0x25
80021980:	0a00002b 	beq	80021a34 <cprintf+0x1a0>
80021984:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021988:	e3530064 	cmp	r3, #100	@ 0x64
8002198c:	1a00002b 	bne	80021a40 <cprintf+0x1ac>
80021990:	e51b300c 	ldr	r3, [fp, #-12]
80021994:	e2832004 	add	r2, r3, #4
80021998:	e50b200c 	str	r2, [fp, #-12]
8002199c:	e5933000 	ldr	r3, [r3]
800219a0:	e3a02001 	mov	r2, #1
800219a4:	e3a0100a 	mov	r1, #10
800219a8:	e1a00003 	mov	r0, r3
800219ac:	ebffff6c 	bl	80021764 <printint>
800219b0:	ea000027 	b	80021a54 <cprintf+0x1c0>
800219b4:	e51b300c 	ldr	r3, [fp, #-12]
800219b8:	e2832004 	add	r2, r3, #4
800219bc:	e50b200c 	str	r2, [fp, #-12]
800219c0:	e5933000 	ldr	r3, [r3]
800219c4:	e3a02000 	mov	r2, #0
800219c8:	e3a01010 	mov	r1, #16
800219cc:	e1a00003 	mov	r0, r3
800219d0:	ebffff63 	bl	80021764 <printint>
800219d4:	ea00001e 	b	80021a54 <cprintf+0x1c0>
800219d8:	e51b300c 	ldr	r3, [fp, #-12]
800219dc:	e2832004 	add	r2, r3, #4
800219e0:	e50b200c 	str	r2, [fp, #-12]
800219e4:	e5933000 	ldr	r3, [r3]
800219e8:	e50b3010 	str	r3, [fp, #-16]
800219ec:	e51b3010 	ldr	r3, [fp, #-16]
800219f0:	e3530000 	cmp	r3, #0
800219f4:	1a000009 	bne	80021a20 <cprintf+0x18c>
800219f8:	e59f30b8 	ldr	r3, [pc, #184]	@ 80021ab8 <cprintf+0x224>
800219fc:	e50b3010 	str	r3, [fp, #-16]
80021a00:	ea000006 	b	80021a20 <cprintf+0x18c>
80021a04:	e51b3010 	ldr	r3, [fp, #-16]
80021a08:	e5d33000 	ldrb	r3, [r3]
80021a0c:	e1a00003 	mov	r0, r3
80021a10:	eb000042 	bl	80021b20 <consputc>
80021a14:	e51b3010 	ldr	r3, [fp, #-16]
80021a18:	e2833001 	add	r3, r3, #1
80021a1c:	e50b3010 	str	r3, [fp, #-16]
80021a20:	e51b3010 	ldr	r3, [fp, #-16]
80021a24:	e5d33000 	ldrb	r3, [r3]
80021a28:	e3530000 	cmp	r3, #0
80021a2c:	1afffff4 	bne	80021a04 <cprintf+0x170>
80021a30:	ea000007 	b	80021a54 <cprintf+0x1c0>
80021a34:	e3a00025 	mov	r0, #37	@ 0x25
80021a38:	eb000038 	bl	80021b20 <consputc>
80021a3c:	ea000004 	b	80021a54 <cprintf+0x1c0>
80021a40:	e3a00025 	mov	r0, #37	@ 0x25
80021a44:	eb000035 	bl	80021b20 <consputc>
80021a48:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80021a4c:	eb000033 	bl	80021b20 <consputc>
80021a50:	e1a00000 	nop			@ (mov r0, r0)
80021a54:	e51b3008 	ldr	r3, [fp, #-8]
80021a58:	e2833001 	add	r3, r3, #1
80021a5c:	e50b3008 	str	r3, [fp, #-8]
80021a60:	e59b2004 	ldr	r2, [fp, #4]
80021a64:	e51b3008 	ldr	r3, [fp, #-8]
80021a68:	e0823003 	add	r3, r2, r3
80021a6c:	e5d33000 	ldrb	r3, [r3]
80021a70:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80021a74:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021a78:	e3530000 	cmp	r3, #0
80021a7c:	1affff9a 	bne	800218ec <cprintf+0x58>
80021a80:	ea000000 	b	80021a88 <cprintf+0x1f4>
80021a84:	e1a00000 	nop			@ (mov r0, r0)
80021a88:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80021a8c:	e3530000 	cmp	r3, #0
80021a90:	0a000001 	beq	80021a9c <cprintf+0x208>
80021a94:	e59f0014 	ldr	r0, [pc, #20]	@ 80021ab0 <cprintf+0x21c>
80021a98:	eb001177 	bl	8002607c <release>
80021a9c:	e1a00000 	nop			@ (mov r0, r0)
80021aa0:	e24bd004 	sub	sp, fp, #4
80021aa4:	e8bd4800 	pop	{fp, lr}
80021aa8:	e28dd010 	add	sp, sp, #16
80021aac:	e12fff1e 	bx	lr
80021ab0:	800ab878 	.word	0x800ab878
80021ab4:	800294b8 	.word	0x800294b8
80021ab8:	800294c4 	.word	0x800294c4

80021abc <panic>:
80021abc:	e92d4800 	push	{fp, lr}
80021ac0:	e28db004 	add	fp, sp, #4
80021ac4:	e24dd008 	sub	sp, sp, #8
80021ac8:	e50b0008 	str	r0, [fp, #-8]
80021acc:	ebfffa9b 	bl	80020540 <cli>
80021ad0:	e59f3038 	ldr	r3, [pc, #56]	@ 80021b10 <panic+0x54>
80021ad4:	e3a02000 	mov	r2, #0
80021ad8:	e5832034 	str	r2, [r3, #52]	@ 0x34
80021adc:	e59f3030 	ldr	r3, [pc, #48]	@ 80021b14 <panic+0x58>
80021ae0:	e5933000 	ldr	r3, [r3]
80021ae4:	e5d33000 	ldrb	r3, [r3]
80021ae8:	e1a01003 	mov	r1, r3
80021aec:	e59f0024 	ldr	r0, [pc, #36]	@ 80021b18 <panic+0x5c>
80021af0:	ebffff67 	bl	80021894 <cprintf>
80021af4:	e51b0008 	ldr	r0, [fp, #-8]
80021af8:	ebfffb43 	bl	8002080c <show_callstk>
80021afc:	e59f3018 	ldr	r3, [pc, #24]	@ 80021b1c <panic+0x60>
80021b00:	e3a02001 	mov	r2, #1
80021b04:	e5832000 	str	r2, [r3]
80021b08:	e1a00000 	nop			@ (mov r0, r0)
80021b0c:	eafffffd 	b	80021b08 <panic+0x4c>
80021b10:	800ab878 	.word	0x800ab878
80021b14:	800ad5f8 	.word	0x800ad5f8
80021b18:	800294cc 	.word	0x800294cc
80021b1c:	800ab874 	.word	0x800ab874

80021b20 <consputc>:
80021b20:	e92d4800 	push	{fp, lr}
80021b24:	e28db004 	add	fp, sp, #4
80021b28:	e24dd008 	sub	sp, sp, #8
80021b2c:	e50b0008 	str	r0, [fp, #-8]
80021b30:	e59f3050 	ldr	r3, [pc, #80]	@ 80021b88 <consputc+0x68>
80021b34:	e5933000 	ldr	r3, [r3]
80021b38:	e3530000 	cmp	r3, #0
80021b3c:	0a000002 	beq	80021b4c <consputc+0x2c>
80021b40:	ebfffa7e 	bl	80020540 <cli>
80021b44:	e1a00000 	nop			@ (mov r0, r0)
80021b48:	eafffffd 	b	80021b44 <consputc+0x24>
80021b4c:	e51b3008 	ldr	r3, [fp, #-8]
80021b50:	e3530c01 	cmp	r3, #256	@ 0x100
80021b54:	1a000006 	bne	80021b74 <consputc+0x54>
80021b58:	e3a00008 	mov	r0, #8
80021b5c:	eb001d30 	bl	80029024 <uartputc>
80021b60:	e3a00020 	mov	r0, #32
80021b64:	eb001d2e 	bl	80029024 <uartputc>
80021b68:	e3a00008 	mov	r0, #8
80021b6c:	eb001d2c 	bl	80029024 <uartputc>
80021b70:	ea000001 	b	80021b7c <consputc+0x5c>
80021b74:	e51b0008 	ldr	r0, [fp, #-8]
80021b78:	eb001d29 	bl	80029024 <uartputc>
80021b7c:	e1a00000 	nop			@ (mov r0, r0)
80021b80:	e24bd004 	sub	sp, fp, #4
80021b84:	e8bd8800 	pop	{fp, pc}
80021b88:	800ab874 	.word	0x800ab874

80021b8c <consoleintr>:
80021b8c:	e92d4800 	push	{fp, lr}
80021b90:	e28db004 	add	fp, sp, #4
80021b94:	e24dd010 	sub	sp, sp, #16
80021b98:	e50b0010 	str	r0, [fp, #-16]
80021b9c:	e59f01f4 	ldr	r0, [pc, #500]	@ 80021d98 <consoleintr+0x20c>
80021ba0:	eb00112a 	bl	80026050 <acquire>
80021ba4:	ea000070 	b	80021d6c <consoleintr+0x1e0>
80021ba8:	e51b3008 	ldr	r3, [fp, #-8]
80021bac:	e353007f 	cmp	r3, #127	@ 0x7f
80021bb0:	0a000028 	beq	80021c58 <consoleintr+0xcc>
80021bb4:	e51b3008 	ldr	r3, [fp, #-8]
80021bb8:	e353007f 	cmp	r3, #127	@ 0x7f
80021bbc:	ca000033 	bgt	80021c90 <consoleintr+0x104>
80021bc0:	e51b3008 	ldr	r3, [fp, #-8]
80021bc4:	e3530015 	cmp	r3, #21
80021bc8:	0a000011 	beq	80021c14 <consoleintr+0x88>
80021bcc:	e51b3008 	ldr	r3, [fp, #-8]
80021bd0:	e3530015 	cmp	r3, #21
80021bd4:	ca00002d 	bgt	80021c90 <consoleintr+0x104>
80021bd8:	e51b3008 	ldr	r3, [fp, #-8]
80021bdc:	e3530008 	cmp	r3, #8
80021be0:	0a00001c 	beq	80021c58 <consoleintr+0xcc>
80021be4:	e51b3008 	ldr	r3, [fp, #-8]
80021be8:	e3530010 	cmp	r3, #16
80021bec:	1a000027 	bne	80021c90 <consoleintr+0x104>
80021bf0:	eb001078 	bl	80025dd8 <procdump>
80021bf4:	ea00005c 	b	80021d6c <consoleintr+0x1e0>
80021bf8:	e59f3198 	ldr	r3, [pc, #408]	@ 80021d98 <consoleintr+0x20c>
80021bfc:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80021c00:	e2433001 	sub	r3, r3, #1
80021c04:	e59f218c 	ldr	r2, [pc, #396]	@ 80021d98 <consoleintr+0x20c>
80021c08:	e582323c 	str	r3, [r2, #572]	@ 0x23c
80021c0c:	e3a00c01 	mov	r0, #256	@ 0x100
80021c10:	ebffffc2 	bl	80021b20 <consputc>
80021c14:	e59f317c 	ldr	r3, [pc, #380]	@ 80021d98 <consoleintr+0x20c>
80021c18:	e593223c 	ldr	r2, [r3, #572]	@ 0x23c
80021c1c:	e59f3174 	ldr	r3, [pc, #372]	@ 80021d98 <consoleintr+0x20c>
80021c20:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80021c24:	e1520003 	cmp	r2, r3
80021c28:	0a00004a 	beq	80021d58 <consoleintr+0x1cc>
80021c2c:	e59f3164 	ldr	r3, [pc, #356]	@ 80021d98 <consoleintr+0x20c>
80021c30:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80021c34:	e2433001 	sub	r3, r3, #1
80021c38:	e1a03b83 	lsl	r3, r3, #23
80021c3c:	e1a03ba3 	lsr	r3, r3, #23
80021c40:	e59f2150 	ldr	r2, [pc, #336]	@ 80021d98 <consoleintr+0x20c>
80021c44:	e0823003 	add	r3, r2, r3
80021c48:	e5d33034 	ldrb	r3, [r3, #52]	@ 0x34
80021c4c:	e353000a 	cmp	r3, #10
80021c50:	1affffe8 	bne	80021bf8 <consoleintr+0x6c>
80021c54:	ea00003f 	b	80021d58 <consoleintr+0x1cc>
80021c58:	e59f3138 	ldr	r3, [pc, #312]	@ 80021d98 <consoleintr+0x20c>
80021c5c:	e593223c 	ldr	r2, [r3, #572]	@ 0x23c
80021c60:	e59f3130 	ldr	r3, [pc, #304]	@ 80021d98 <consoleintr+0x20c>
80021c64:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80021c68:	e1520003 	cmp	r2, r3
80021c6c:	0a00003b 	beq	80021d60 <consoleintr+0x1d4>
80021c70:	e59f3120 	ldr	r3, [pc, #288]	@ 80021d98 <consoleintr+0x20c>
80021c74:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80021c78:	e2433001 	sub	r3, r3, #1
80021c7c:	e59f2114 	ldr	r2, [pc, #276]	@ 80021d98 <consoleintr+0x20c>
80021c80:	e582323c 	str	r3, [r2, #572]	@ 0x23c
80021c84:	e3a00c01 	mov	r0, #256	@ 0x100
80021c88:	ebffffa4 	bl	80021b20 <consputc>
80021c8c:	ea000033 	b	80021d60 <consoleintr+0x1d4>
80021c90:	e51b3008 	ldr	r3, [fp, #-8]
80021c94:	e3530000 	cmp	r3, #0
80021c98:	0a000032 	beq	80021d68 <consoleintr+0x1dc>
80021c9c:	e59f30f4 	ldr	r3, [pc, #244]	@ 80021d98 <consoleintr+0x20c>
80021ca0:	e593223c 	ldr	r2, [r3, #572]	@ 0x23c
80021ca4:	e59f30ec 	ldr	r3, [pc, #236]	@ 80021d98 <consoleintr+0x20c>
80021ca8:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021cac:	e0423003 	sub	r3, r2, r3
80021cb0:	e3530c02 	cmp	r3, #512	@ 0x200
80021cb4:	2a00002b 	bcs	80021d68 <consoleintr+0x1dc>
80021cb8:	e51b3008 	ldr	r3, [fp, #-8]
80021cbc:	e353000d 	cmp	r3, #13
80021cc0:	1a000001 	bne	80021ccc <consoleintr+0x140>
80021cc4:	e3a0300a 	mov	r3, #10
80021cc8:	e50b3008 	str	r3, [fp, #-8]
80021ccc:	e59f30c4 	ldr	r3, [pc, #196]	@ 80021d98 <consoleintr+0x20c>
80021cd0:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80021cd4:	e2832001 	add	r2, r3, #1
80021cd8:	e59f10b8 	ldr	r1, [pc, #184]	@ 80021d98 <consoleintr+0x20c>
80021cdc:	e581223c 	str	r2, [r1, #572]	@ 0x23c
80021ce0:	e1a03b83 	lsl	r3, r3, #23
80021ce4:	e1a03ba3 	lsr	r3, r3, #23
80021ce8:	e51b2008 	ldr	r2, [fp, #-8]
80021cec:	e6ef1072 	uxtb	r1, r2
80021cf0:	e59f20a0 	ldr	r2, [pc, #160]	@ 80021d98 <consoleintr+0x20c>
80021cf4:	e0823003 	add	r3, r2, r3
80021cf8:	e1a02001 	mov	r2, r1
80021cfc:	e5c32034 	strb	r2, [r3, #52]	@ 0x34
80021d00:	e51b0008 	ldr	r0, [fp, #-8]
80021d04:	ebffff85 	bl	80021b20 <consputc>
80021d08:	e51b3008 	ldr	r3, [fp, #-8]
80021d0c:	e353000a 	cmp	r3, #10
80021d10:	0a000009 	beq	80021d3c <consoleintr+0x1b0>
80021d14:	e51b3008 	ldr	r3, [fp, #-8]
80021d18:	e3530004 	cmp	r3, #4
80021d1c:	0a000006 	beq	80021d3c <consoleintr+0x1b0>
80021d20:	e59f3070 	ldr	r3, [pc, #112]	@ 80021d98 <consoleintr+0x20c>
80021d24:	e593223c 	ldr	r2, [r3, #572]	@ 0x23c
80021d28:	e59f3068 	ldr	r3, [pc, #104]	@ 80021d98 <consoleintr+0x20c>
80021d2c:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021d30:	e2833c02 	add	r3, r3, #512	@ 0x200
80021d34:	e1520003 	cmp	r2, r3
80021d38:	1a00000a 	bne	80021d68 <consoleintr+0x1dc>
80021d3c:	e59f3054 	ldr	r3, [pc, #84]	@ 80021d98 <consoleintr+0x20c>
80021d40:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80021d44:	e59f204c 	ldr	r2, [pc, #76]	@ 80021d98 <consoleintr+0x20c>
80021d48:	e5823238 	str	r3, [r2, #568]	@ 0x238
80021d4c:	e59f0048 	ldr	r0, [pc, #72]	@ 80021d9c <consoleintr+0x210>
80021d50:	eb000fb0 	bl	80025c18 <wakeup>
80021d54:	ea000003 	b	80021d68 <consoleintr+0x1dc>
80021d58:	e1a00000 	nop			@ (mov r0, r0)
80021d5c:	ea000002 	b	80021d6c <consoleintr+0x1e0>
80021d60:	e1a00000 	nop			@ (mov r0, r0)
80021d64:	ea000000 	b	80021d6c <consoleintr+0x1e0>
80021d68:	e1a00000 	nop			@ (mov r0, r0)
80021d6c:	e51b3010 	ldr	r3, [fp, #-16]
80021d70:	e12fff33 	blx	r3
80021d74:	e50b0008 	str	r0, [fp, #-8]
80021d78:	e51b3008 	ldr	r3, [fp, #-8]
80021d7c:	e3530000 	cmp	r3, #0
80021d80:	aaffff88 	bge	80021ba8 <consoleintr+0x1c>
80021d84:	e59f000c 	ldr	r0, [pc, #12]	@ 80021d98 <consoleintr+0x20c>
80021d88:	eb0010bb 	bl	8002607c <release>
80021d8c:	e1a00000 	nop			@ (mov r0, r0)
80021d90:	e24bd004 	sub	sp, fp, #4
80021d94:	e8bd8800 	pop	{fp, pc}
80021d98:	800ab8b0 	.word	0x800ab8b0
80021d9c:	800abae4 	.word	0x800abae4

80021da0 <consoleread>:
80021da0:	e92d4800 	push	{fp, lr}
80021da4:	e28db004 	add	fp, sp, #4
80021da8:	e24dd018 	sub	sp, sp, #24
80021dac:	e50b0010 	str	r0, [fp, #-16]
80021db0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80021db4:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80021db8:	e51b0010 	ldr	r0, [fp, #-16]
80021dbc:	eb000534 	bl	80023294 <iunlock>
80021dc0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021dc4:	e50b3008 	str	r3, [fp, #-8]
80021dc8:	e59f0128 	ldr	r0, [pc, #296]	@ 80021ef8 <consoleread+0x158>
80021dcc:	eb00109f 	bl	80026050 <acquire>
80021dd0:	ea000037 	b	80021eb4 <consoleread+0x114>
80021dd4:	e59f3120 	ldr	r3, [pc, #288]	@ 80021efc <consoleread+0x15c>
80021dd8:	e5933000 	ldr	r3, [r3]
80021ddc:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80021de0:	e3530000 	cmp	r3, #0
80021de4:	0a000005 	beq	80021e00 <consoleread+0x60>
80021de8:	e59f0108 	ldr	r0, [pc, #264]	@ 80021ef8 <consoleread+0x158>
80021dec:	eb0010a2 	bl	8002607c <release>
80021df0:	e51b0010 	ldr	r0, [fp, #-16]
80021df4:	eb0004c2 	bl	80023104 <ilock>
80021df8:	e3e03000 	mvn	r3, #0
80021dfc:	ea00003a 	b	80021eec <consoleread+0x14c>
80021e00:	e59f10f0 	ldr	r1, [pc, #240]	@ 80021ef8 <consoleread+0x158>
80021e04:	e59f00f4 	ldr	r0, [pc, #244]	@ 80021f00 <consoleread+0x160>
80021e08:	eb000f2d 	bl	80025ac4 <sleep>
80021e0c:	e59f30e4 	ldr	r3, [pc, #228]	@ 80021ef8 <consoleread+0x158>
80021e10:	e5932234 	ldr	r2, [r3, #564]	@ 0x234
80021e14:	e59f30dc 	ldr	r3, [pc, #220]	@ 80021ef8 <consoleread+0x158>
80021e18:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80021e1c:	e1520003 	cmp	r2, r3
80021e20:	0affffeb 	beq	80021dd4 <consoleread+0x34>
80021e24:	e59f30cc 	ldr	r3, [pc, #204]	@ 80021ef8 <consoleread+0x158>
80021e28:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021e2c:	e2832001 	add	r2, r3, #1
80021e30:	e59f10c0 	ldr	r1, [pc, #192]	@ 80021ef8 <consoleread+0x158>
80021e34:	e5812234 	str	r2, [r1, #564]	@ 0x234
80021e38:	e1a03b83 	lsl	r3, r3, #23
80021e3c:	e1a03ba3 	lsr	r3, r3, #23
80021e40:	e59f20b0 	ldr	r2, [pc, #176]	@ 80021ef8 <consoleread+0x158>
80021e44:	e0823003 	add	r3, r2, r3
80021e48:	e5d33034 	ldrb	r3, [r3, #52]	@ 0x34
80021e4c:	e50b300c 	str	r3, [fp, #-12]
80021e50:	e51b300c 	ldr	r3, [fp, #-12]
80021e54:	e3530004 	cmp	r3, #4
80021e58:	1a000009 	bne	80021e84 <consoleread+0xe4>
80021e5c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021e60:	e51b2008 	ldr	r2, [fp, #-8]
80021e64:	e1520003 	cmp	r2, r3
80021e68:	9a000015 	bls	80021ec4 <consoleread+0x124>
80021e6c:	e59f3084 	ldr	r3, [pc, #132]	@ 80021ef8 <consoleread+0x158>
80021e70:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80021e74:	e2433001 	sub	r3, r3, #1
80021e78:	e59f2078 	ldr	r2, [pc, #120]	@ 80021ef8 <consoleread+0x158>
80021e7c:	e5823234 	str	r3, [r2, #564]	@ 0x234
80021e80:	ea00000f 	b	80021ec4 <consoleread+0x124>
80021e84:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80021e88:	e2832001 	add	r2, r3, #1
80021e8c:	e50b2014 	str	r2, [fp, #-20]	@ 0xffffffec
80021e90:	e51b200c 	ldr	r2, [fp, #-12]
80021e94:	e6ef2072 	uxtb	r2, r2
80021e98:	e5c32000 	strb	r2, [r3]
80021e9c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021ea0:	e2433001 	sub	r3, r3, #1
80021ea4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80021ea8:	e51b300c 	ldr	r3, [fp, #-12]
80021eac:	e353000a 	cmp	r3, #10
80021eb0:	0a000005 	beq	80021ecc <consoleread+0x12c>
80021eb4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021eb8:	e3530000 	cmp	r3, #0
80021ebc:	caffffd2 	bgt	80021e0c <consoleread+0x6c>
80021ec0:	ea000002 	b	80021ed0 <consoleread+0x130>
80021ec4:	e1a00000 	nop			@ (mov r0, r0)
80021ec8:	ea000000 	b	80021ed0 <consoleread+0x130>
80021ecc:	e1a00000 	nop			@ (mov r0, r0)
80021ed0:	e59f0020 	ldr	r0, [pc, #32]	@ 80021ef8 <consoleread+0x158>
80021ed4:	eb001068 	bl	8002607c <release>
80021ed8:	e51b0010 	ldr	r0, [fp, #-16]
80021edc:	eb000488 	bl	80023104 <ilock>
80021ee0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021ee4:	e51b2008 	ldr	r2, [fp, #-8]
80021ee8:	e0423003 	sub	r3, r2, r3
80021eec:	e1a00003 	mov	r0, r3
80021ef0:	e24bd004 	sub	sp, fp, #4
80021ef4:	e8bd8800 	pop	{fp, pc}
80021ef8:	800ab8b0 	.word	0x800ab8b0
80021efc:	800b003c 	.word	0x800b003c
80021f00:	800abae4 	.word	0x800abae4

80021f04 <consolewrite>:
80021f04:	e92d4800 	push	{fp, lr}
80021f08:	e28db004 	add	fp, sp, #4
80021f0c:	e24dd018 	sub	sp, sp, #24
80021f10:	e50b0010 	str	r0, [fp, #-16]
80021f14:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80021f18:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80021f1c:	e51b0010 	ldr	r0, [fp, #-16]
80021f20:	eb0004db 	bl	80023294 <iunlock>
80021f24:	e59f0060 	ldr	r0, [pc, #96]	@ 80021f8c <consolewrite+0x88>
80021f28:	eb001048 	bl	80026050 <acquire>
80021f2c:	e3a03000 	mov	r3, #0
80021f30:	e50b3008 	str	r3, [fp, #-8]
80021f34:	ea000008 	b	80021f5c <consolewrite+0x58>
80021f38:	e51b3008 	ldr	r3, [fp, #-8]
80021f3c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80021f40:	e0823003 	add	r3, r2, r3
80021f44:	e5d33000 	ldrb	r3, [r3]
80021f48:	e1a00003 	mov	r0, r3
80021f4c:	ebfffef3 	bl	80021b20 <consputc>
80021f50:	e51b3008 	ldr	r3, [fp, #-8]
80021f54:	e2833001 	add	r3, r3, #1
80021f58:	e50b3008 	str	r3, [fp, #-8]
80021f5c:	e51b2008 	ldr	r2, [fp, #-8]
80021f60:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021f64:	e1520003 	cmp	r2, r3
80021f68:	bafffff2 	blt	80021f38 <consolewrite+0x34>
80021f6c:	e59f0018 	ldr	r0, [pc, #24]	@ 80021f8c <consolewrite+0x88>
80021f70:	eb001041 	bl	8002607c <release>
80021f74:	e51b0010 	ldr	r0, [fp, #-16]
80021f78:	eb000461 	bl	80023104 <ilock>
80021f7c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80021f80:	e1a00003 	mov	r0, r3
80021f84:	e24bd004 	sub	sp, fp, #4
80021f88:	e8bd8800 	pop	{fp, pc}
80021f8c:	800ab878 	.word	0x800ab878

80021f90 <consoleinit>:
80021f90:	e92d4800 	push	{fp, lr}
80021f94:	e28db004 	add	fp, sp, #4
80021f98:	e59f103c 	ldr	r1, [pc, #60]	@ 80021fdc <consoleinit+0x4c>
80021f9c:	e59f003c 	ldr	r0, [pc, #60]	@ 80021fe0 <consoleinit+0x50>
80021fa0:	eb001018 	bl	80026008 <initlock>
80021fa4:	e59f1038 	ldr	r1, [pc, #56]	@ 80021fe4 <consoleinit+0x54>
80021fa8:	e59f0038 	ldr	r0, [pc, #56]	@ 80021fe8 <consoleinit+0x58>
80021fac:	eb001015 	bl	80026008 <initlock>
80021fb0:	e59f3034 	ldr	r3, [pc, #52]	@ 80021fec <consoleinit+0x5c>
80021fb4:	e59f2034 	ldr	r2, [pc, #52]	@ 80021ff0 <consoleinit+0x60>
80021fb8:	e583200c 	str	r2, [r3, #12]
80021fbc:	e59f3028 	ldr	r3, [pc, #40]	@ 80021fec <consoleinit+0x5c>
80021fc0:	e59f202c 	ldr	r2, [pc, #44]	@ 80021ff4 <consoleinit+0x64>
80021fc4:	e5832008 	str	r2, [r3, #8]
80021fc8:	e59f3010 	ldr	r3, [pc, #16]	@ 80021fe0 <consoleinit+0x50>
80021fcc:	e3a02001 	mov	r2, #1
80021fd0:	e5832034 	str	r2, [r3, #52]	@ 0x34
80021fd4:	e1a00000 	nop			@ (mov r0, r0)
80021fd8:	e8bd8800 	pop	{fp, pc}
80021fdc:	800294dc 	.word	0x800294dc
80021fe0:	800ab878 	.word	0x800ab878
80021fe4:	800294e4 	.word	0x800294e4
80021fe8:	800ab8b0 	.word	0x800ab8b0
80021fec:	800abaf0 	.word	0x800abaf0
80021ff0:	80021f04 	.word	0x80021f04
80021ff4:	80021da0 	.word	0x80021da0

80021ff8 <exec>:
80021ff8:	e92d4810 	push	{r4, fp, lr}
80021ffc:	e28db008 	add	fp, sp, #8
80022000:	e24ddf49 	sub	sp, sp, #292	@ 0x124
80022004:	e50b0120 	str	r0, [fp, #-288]	@ 0xfffffee0
80022008:	e50b1124 	str	r1, [fp, #-292]	@ 0xfffffedc
8002200c:	e51b0120 	ldr	r0, [fp, #-288]	@ 0xfffffee0
80022010:	eb00080e 	bl	80024050 <namei>
80022014:	e50b0010 	str	r0, [fp, #-16]
80022018:	e51b3010 	ldr	r3, [fp, #-16]
8002201c:	e3530000 	cmp	r3, #0
80022020:	1a000001 	bne	8002202c <exec+0x34>
80022024:	e3e03000 	mvn	r3, #0
80022028:	ea000120 	b	800224b0 <exec+0x4b8>
8002202c:	e51b0010 	ldr	r0, [fp, #-16]
80022030:	eb000433 	bl	80023104 <ilock>
80022034:	e24b1068 	sub	r1, fp, #104	@ 0x68
80022038:	e3a03034 	mov	r3, #52	@ 0x34
8002203c:	e3a02000 	mov	r2, #0
80022040:	e51b0010 	ldr	r0, [fp, #-16]
80022044:	eb0005da 	bl	800237b4 <readi>
80022048:	e1a03000 	mov	r3, r0
8002204c:	e3530033 	cmp	r3, #51	@ 0x33
80022050:	9a0000f6 	bls	80022430 <exec+0x438>
80022054:	e51b3068 	ldr	r3, [fp, #-104]	@ 0xffffff98
80022058:	e59f245c 	ldr	r2, [pc, #1116]	@ 800224bc <exec+0x4c4>
8002205c:	e1530002 	cmp	r3, r2
80022060:	1a0000f4 	bne	80022438 <exec+0x440>
80022064:	e3a03000 	mov	r3, #0
80022068:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
8002206c:	eb0017f4 	bl	80028044 <kpt_alloc>
80022070:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80022074:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022078:	e3530000 	cmp	r3, #0
8002207c:	0a0000ef 	beq	80022440 <exec+0x448>
80022080:	e3a03000 	mov	r3, #0
80022084:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
80022088:	e3a03000 	mov	r3, #0
8002208c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
80022090:	e51b304c 	ldr	r3, [fp, #-76]	@ 0xffffffb4
80022094:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80022098:	ea00002e 	b	80022158 <exec+0x160>
8002209c:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
800220a0:	e24b1088 	sub	r1, fp, #136	@ 0x88
800220a4:	e3a03020 	mov	r3, #32
800220a8:	e51b0010 	ldr	r0, [fp, #-16]
800220ac:	eb0005c0 	bl	800237b4 <readi>
800220b0:	e1a03000 	mov	r3, r0
800220b4:	e3530020 	cmp	r3, #32
800220b8:	1a0000e2 	bne	80022448 <exec+0x450>
800220bc:	e51b3088 	ldr	r3, [fp, #-136]	@ 0xffffff78
800220c0:	e3530001 	cmp	r3, #1
800220c4:	1a00001c 	bne	8002213c <exec+0x144>
800220c8:	e51b2074 	ldr	r2, [fp, #-116]	@ 0xffffff8c
800220cc:	e51b3078 	ldr	r3, [fp, #-120]	@ 0xffffff88
800220d0:	e1520003 	cmp	r2, r3
800220d4:	3a0000dd 	bcc	80022450 <exec+0x458>
800220d8:	e51b2080 	ldr	r2, [fp, #-128]	@ 0xffffff80
800220dc:	e51b3074 	ldr	r3, [fp, #-116]	@ 0xffffff8c
800220e0:	e0823003 	add	r3, r2, r3
800220e4:	e1a02003 	mov	r2, r3
800220e8:	e51b102c 	ldr	r1, [fp, #-44]	@ 0xffffffd4
800220ec:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
800220f0:	eb0018ff 	bl	800284f4 <allocuvm>
800220f4:	e1a03000 	mov	r3, r0
800220f8:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800220fc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80022100:	e3530000 	cmp	r3, #0
80022104:	0a0000d3 	beq	80022458 <exec+0x460>
80022108:	e51b3080 	ldr	r3, [fp, #-128]	@ 0xffffff80
8002210c:	e1a01003 	mov	r1, r3
80022110:	e51b2084 	ldr	r2, [fp, #-132]	@ 0xffffff7c
80022114:	e51b3078 	ldr	r3, [fp, #-120]	@ 0xffffff88
80022118:	e58d3000 	str	r3, [sp]
8002211c:	e1a03002 	mov	r3, r2
80022120:	e51b2010 	ldr	r2, [fp, #-16]
80022124:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80022128:	eb0018a5 	bl	800283c4 <loaduvm>
8002212c:	e1a03000 	mov	r3, r0
80022130:	e3530000 	cmp	r3, #0
80022134:	ba0000c9 	blt	80022460 <exec+0x468>
80022138:	ea000000 	b	80022140 <exec+0x148>
8002213c:	e1a00000 	nop			@ (mov r0, r0)
80022140:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022144:	e2833001 	add	r3, r3, #1
80022148:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
8002214c:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80022150:	e2833020 	add	r3, r3, #32
80022154:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80022158:	e15b33bc 	ldrh	r3, [fp, #-60]	@ 0xffffffc4
8002215c:	e1a02003 	mov	r2, r3
80022160:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022164:	e1530002 	cmp	r3, r2
80022168:	baffffcb 	blt	8002209c <exec+0xa4>
8002216c:	e51b0010 	ldr	r0, [fp, #-16]
80022170:	eb0004a4 	bl	80023408 <iunlockput>
80022174:	e3a03000 	mov	r3, #0
80022178:	e50b3010 	str	r3, [fp, #-16]
8002217c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80022180:	e2833eff 	add	r3, r3, #4080	@ 0xff0
80022184:	e283300f 	add	r3, r3, #15
80022188:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
8002218c:	e3c3300f 	bic	r3, r3, #15
80022190:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
80022194:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80022198:	e2833a02 	add	r3, r3, #8192	@ 0x2000
8002219c:	e1a02003 	mov	r2, r3
800221a0:	e51b102c 	ldr	r1, [fp, #-44]	@ 0xffffffd4
800221a4:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
800221a8:	eb0018d1 	bl	800284f4 <allocuvm>
800221ac:	e1a03000 	mov	r3, r0
800221b0:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800221b4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
800221b8:	e3530000 	cmp	r3, #0
800221bc:	0a0000a9 	beq	80022468 <exec+0x470>
800221c0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
800221c4:	e2433a02 	sub	r3, r3, #8192	@ 0x2000
800221c8:	e1a01003 	mov	r1, r3
800221cc:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
800221d0:	eb00197c 	bl	800287c8 <clearpteu>
800221d4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
800221d8:	e50b3030 	str	r3, [fp, #-48]	@ 0xffffffd0
800221dc:	e3a03000 	mov	r3, #0
800221e0:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
800221e4:	ea00002e 	b	800222a4 <exec+0x2ac>
800221e8:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800221ec:	e353001f 	cmp	r3, #31
800221f0:	8a00009e 	bhi	80022470 <exec+0x478>
800221f4:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800221f8:	e1a03103 	lsl	r3, r3, #2
800221fc:	e51b2124 	ldr	r2, [fp, #-292]	@ 0xfffffedc
80022200:	e0823003 	add	r3, r2, r3
80022204:	e5933000 	ldr	r3, [r3]
80022208:	e1a00003 	mov	r0, r3
8002220c:	ebfff8b6 	bl	800204ec <strlen>
80022210:	e1a03000 	mov	r3, r0
80022214:	e1a02003 	mov	r2, r3
80022218:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
8002221c:	e0433002 	sub	r3, r3, r2
80022220:	e2433001 	sub	r3, r3, #1
80022224:	e3c33003 	bic	r3, r3, #3
80022228:	e50b3030 	str	r3, [fp, #-48]	@ 0xffffffd0
8002222c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022230:	e1a03103 	lsl	r3, r3, #2
80022234:	e51b2124 	ldr	r2, [fp, #-292]	@ 0xfffffedc
80022238:	e0823003 	add	r3, r2, r3
8002223c:	e5934000 	ldr	r4, [r3]
80022240:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022244:	e1a03103 	lsl	r3, r3, #2
80022248:	e51b2124 	ldr	r2, [fp, #-292]	@ 0xfffffedc
8002224c:	e0823003 	add	r3, r2, r3
80022250:	e5933000 	ldr	r3, [r3]
80022254:	e1a00003 	mov	r0, r3
80022258:	ebfff8a3 	bl	800204ec <strlen>
8002225c:	e1a03000 	mov	r3, r0
80022260:	e2833001 	add	r3, r3, #1
80022264:	e1a02004 	mov	r2, r4
80022268:	e51b1030 	ldr	r1, [fp, #-48]	@ 0xffffffd0
8002226c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80022270:	eb0019e9 	bl	80028a1c <copyout>
80022274:	e1a03000 	mov	r3, r0
80022278:	e3530000 	cmp	r3, #0
8002227c:	ba00007d 	blt	80022478 <exec+0x480>
80022280:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022284:	e1a03103 	lsl	r3, r3, #2
80022288:	e243300c 	sub	r3, r3, #12
8002228c:	e083300b 	add	r3, r3, fp
80022290:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
80022294:	e503210c 	str	r2, [r3, #-268]	@ 0xfffffef4
80022298:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
8002229c:	e2833001 	add	r3, r3, #1
800222a0:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
800222a4:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800222a8:	e1a03103 	lsl	r3, r3, #2
800222ac:	e51b2124 	ldr	r2, [fp, #-292]	@ 0xfffffedc
800222b0:	e0823003 	add	r3, r2, r3
800222b4:	e5933000 	ldr	r3, [r3]
800222b8:	e3530000 	cmp	r3, #0
800222bc:	1affffc9 	bne	800221e8 <exec+0x1f0>
800222c0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800222c4:	e1a03103 	lsl	r3, r3, #2
800222c8:	e243300c 	sub	r3, r3, #12
800222cc:	e083300b 	add	r3, r3, fp
800222d0:	e3a02000 	mov	r2, #0
800222d4:	e503210c 	str	r2, [r3, #-268]	@ 0xfffffef4
800222d8:	e59f31e0 	ldr	r3, [pc, #480]	@ 800224c0 <exec+0x4c8>
800222dc:	e5933000 	ldr	r3, [r3]
800222e0:	e5933018 	ldr	r3, [r3, #24]
800222e4:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
800222e8:	e5832010 	str	r2, [r3, #16]
800222ec:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800222f0:	e2833001 	add	r3, r3, #1
800222f4:	e1a02103 	lsl	r2, r3, #2
800222f8:	e59f31c0 	ldr	r3, [pc, #448]	@ 800224c0 <exec+0x4c8>
800222fc:	e5933000 	ldr	r3, [r3]
80022300:	e5933018 	ldr	r3, [r3, #24]
80022304:	e51b1030 	ldr	r1, [fp, #-48]	@ 0xffffffd0
80022308:	e0412002 	sub	r2, r1, r2
8002230c:	e5832014 	str	r2, [r3, #20]
80022310:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022314:	e2833001 	add	r3, r3, #1
80022318:	e1a03103 	lsl	r3, r3, #2
8002231c:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
80022320:	e0423003 	sub	r3, r2, r3
80022324:	e50b3030 	str	r3, [fp, #-48]	@ 0xffffffd0
80022328:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
8002232c:	e2833001 	add	r3, r3, #1
80022330:	e1a03103 	lsl	r3, r3, #2
80022334:	e24b2f46 	sub	r2, fp, #280	@ 0x118
80022338:	e51b1030 	ldr	r1, [fp, #-48]	@ 0xffffffd0
8002233c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80022340:	eb0019b5 	bl	80028a1c <copyout>
80022344:	e1a03000 	mov	r3, r0
80022348:	e3530000 	cmp	r3, #0
8002234c:	ba00004b 	blt	80022480 <exec+0x488>
80022350:	e51b3120 	ldr	r3, [fp, #-288]	@ 0xfffffee0
80022354:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80022358:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002235c:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
80022360:	ea000009 	b	8002238c <exec+0x394>
80022364:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022368:	e5d33000 	ldrb	r3, [r3]
8002236c:	e353002f 	cmp	r3, #47	@ 0x2f
80022370:	1a000002 	bne	80022380 <exec+0x388>
80022374:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022378:	e2833001 	add	r3, r3, #1
8002237c:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
80022380:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022384:	e2833001 	add	r3, r3, #1
80022388:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
8002238c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022390:	e5d33000 	ldrb	r3, [r3]
80022394:	e3530000 	cmp	r3, #0
80022398:	1afffff1 	bne	80022364 <exec+0x36c>
8002239c:	e59f311c 	ldr	r3, [pc, #284]	@ 800224c0 <exec+0x4c8>
800223a0:	e5933000 	ldr	r3, [r3]
800223a4:	e283306c 	add	r3, r3, #108	@ 0x6c
800223a8:	e3a02010 	mov	r2, #16
800223ac:	e51b101c 	ldr	r1, [fp, #-28]	@ 0xffffffe4
800223b0:	e1a00003 	mov	r0, r3
800223b4:	ebfff825 	bl	80020450 <safestrcpy>
800223b8:	e59f3100 	ldr	r3, [pc, #256]	@ 800224c0 <exec+0x4c8>
800223bc:	e5933000 	ldr	r3, [r3]
800223c0:	e5933004 	ldr	r3, [r3, #4]
800223c4:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
800223c8:	e59f30f0 	ldr	r3, [pc, #240]	@ 800224c0 <exec+0x4c8>
800223cc:	e5933000 	ldr	r3, [r3]
800223d0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800223d4:	e5832004 	str	r2, [r3, #4]
800223d8:	e59f30e0 	ldr	r3, [pc, #224]	@ 800224c0 <exec+0x4c8>
800223dc:	e5933000 	ldr	r3, [r3]
800223e0:	e51b202c 	ldr	r2, [fp, #-44]	@ 0xffffffd4
800223e4:	e5832000 	str	r2, [r3]
800223e8:	e59f30d0 	ldr	r3, [pc, #208]	@ 800224c0 <exec+0x4c8>
800223ec:	e5933000 	ldr	r3, [r3]
800223f0:	e5933018 	ldr	r3, [r3, #24]
800223f4:	e51b2050 	ldr	r2, [fp, #-80]	@ 0xffffffb0
800223f8:	e5832044 	str	r2, [r3, #68]	@ 0x44
800223fc:	e59f30bc 	ldr	r3, [pc, #188]	@ 800224c0 <exec+0x4c8>
80022400:	e5933000 	ldr	r3, [r3]
80022404:	e5933018 	ldr	r3, [r3, #24]
80022408:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
8002240c:	e5832000 	str	r2, [r3]
80022410:	e59f30a8 	ldr	r3, [pc, #168]	@ 800224c0 <exec+0x4c8>
80022414:	e5933000 	ldr	r3, [r3]
80022418:	e1a00003 	mov	r0, r3
8002241c:	eb0017af 	bl	800282e0 <switchuvm>
80022420:	e51b0034 	ldr	r0, [fp, #-52]	@ 0xffffffcc
80022424:	eb0018b7 	bl	80028708 <freevm>
80022428:	e3a03000 	mov	r3, #0
8002242c:	ea00001f 	b	800224b0 <exec+0x4b8>
80022430:	e1a00000 	nop			@ (mov r0, r0)
80022434:	ea000012 	b	80022484 <exec+0x48c>
80022438:	e1a00000 	nop			@ (mov r0, r0)
8002243c:	ea000010 	b	80022484 <exec+0x48c>
80022440:	e1a00000 	nop			@ (mov r0, r0)
80022444:	ea00000e 	b	80022484 <exec+0x48c>
80022448:	e1a00000 	nop			@ (mov r0, r0)
8002244c:	ea00000c 	b	80022484 <exec+0x48c>
80022450:	e1a00000 	nop			@ (mov r0, r0)
80022454:	ea00000a 	b	80022484 <exec+0x48c>
80022458:	e1a00000 	nop			@ (mov r0, r0)
8002245c:	ea000008 	b	80022484 <exec+0x48c>
80022460:	e1a00000 	nop			@ (mov r0, r0)
80022464:	ea000006 	b	80022484 <exec+0x48c>
80022468:	e1a00000 	nop			@ (mov r0, r0)
8002246c:	ea000004 	b	80022484 <exec+0x48c>
80022470:	e1a00000 	nop			@ (mov r0, r0)
80022474:	ea000002 	b	80022484 <exec+0x48c>
80022478:	e1a00000 	nop			@ (mov r0, r0)
8002247c:	ea000000 	b	80022484 <exec+0x48c>
80022480:	e1a00000 	nop			@ (mov r0, r0)
80022484:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022488:	e3530000 	cmp	r3, #0
8002248c:	0a000001 	beq	80022498 <exec+0x4a0>
80022490:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80022494:	eb00189b 	bl	80028708 <freevm>
80022498:	e51b3010 	ldr	r3, [fp, #-16]
8002249c:	e3530000 	cmp	r3, #0
800224a0:	0a000001 	beq	800224ac <exec+0x4b4>
800224a4:	e51b0010 	ldr	r0, [fp, #-16]
800224a8:	eb0003d6 	bl	80023408 <iunlockput>
800224ac:	e3e03000 	mvn	r3, #0
800224b0:	e1a00003 	mov	r0, r3
800224b4:	e24bd008 	sub	sp, fp, #8
800224b8:	e8bd8810 	pop	{r4, fp, pc}
800224bc:	464c457f 	.word	0x464c457f
800224c0:	800b003c 	.word	0x800b003c

800224c4 <fileinit>:
800224c4:	e92d4800 	push	{fp, lr}
800224c8:	e28db004 	add	fp, sp, #4
800224cc:	e59f100c 	ldr	r1, [pc, #12]	@ 800224e0 <fileinit+0x1c>
800224d0:	e59f000c 	ldr	r0, [pc, #12]	@ 800224e4 <fileinit+0x20>
800224d4:	eb000ecb 	bl	80026008 <initlock>
800224d8:	e1a00000 	nop			@ (mov r0, r0)
800224dc:	e8bd8800 	pop	{fp, pc}
800224e0:	800294ec 	.word	0x800294ec
800224e4:	800abb40 	.word	0x800abb40

800224e8 <filealloc>:
800224e8:	e92d4800 	push	{fp, lr}
800224ec:	e28db004 	add	fp, sp, #4
800224f0:	e24dd008 	sub	sp, sp, #8
800224f4:	e59f006c 	ldr	r0, [pc, #108]	@ 80022568 <filealloc+0x80>
800224f8:	eb000ed4 	bl	80026050 <acquire>
800224fc:	e59f3068 	ldr	r3, [pc, #104]	@ 8002256c <filealloc+0x84>
80022500:	e50b3008 	str	r3, [fp, #-8]
80022504:	ea00000d 	b	80022540 <filealloc+0x58>
80022508:	e51b3008 	ldr	r3, [fp, #-8]
8002250c:	e5933004 	ldr	r3, [r3, #4]
80022510:	e3530000 	cmp	r3, #0
80022514:	1a000006 	bne	80022534 <filealloc+0x4c>
80022518:	e51b3008 	ldr	r3, [fp, #-8]
8002251c:	e3a02001 	mov	r2, #1
80022520:	e5832004 	str	r2, [r3, #4]
80022524:	e59f003c 	ldr	r0, [pc, #60]	@ 80022568 <filealloc+0x80>
80022528:	eb000ed3 	bl	8002607c <release>
8002252c:	e51b3008 	ldr	r3, [fp, #-8]
80022530:	ea000009 	b	8002255c <filealloc+0x74>
80022534:	e51b3008 	ldr	r3, [fp, #-8]
80022538:	e2833018 	add	r3, r3, #24
8002253c:	e50b3008 	str	r3, [fp, #-8]
80022540:	e59f2028 	ldr	r2, [pc, #40]	@ 80022570 <filealloc+0x88>
80022544:	e51b3008 	ldr	r3, [fp, #-8]
80022548:	e1530002 	cmp	r3, r2
8002254c:	3affffed 	bcc	80022508 <filealloc+0x20>
80022550:	e59f0010 	ldr	r0, [pc, #16]	@ 80022568 <filealloc+0x80>
80022554:	eb000ec8 	bl	8002607c <release>
80022558:	e3a03000 	mov	r3, #0
8002255c:	e1a00003 	mov	r0, r3
80022560:	e24bd004 	sub	sp, fp, #4
80022564:	e8bd8800 	pop	{fp, pc}
80022568:	800abb40 	.word	0x800abb40
8002256c:	800abb74 	.word	0x800abb74
80022570:	800ac4d4 	.word	0x800ac4d4

80022574 <filedup>:
80022574:	e92d4800 	push	{fp, lr}
80022578:	e28db004 	add	fp, sp, #4
8002257c:	e24dd008 	sub	sp, sp, #8
80022580:	e50b0008 	str	r0, [fp, #-8]
80022584:	e59f0044 	ldr	r0, [pc, #68]	@ 800225d0 <filedup+0x5c>
80022588:	eb000eb0 	bl	80026050 <acquire>
8002258c:	e51b3008 	ldr	r3, [fp, #-8]
80022590:	e5933004 	ldr	r3, [r3, #4]
80022594:	e3530000 	cmp	r3, #0
80022598:	ca000001 	bgt	800225a4 <filedup+0x30>
8002259c:	e59f0030 	ldr	r0, [pc, #48]	@ 800225d4 <filedup+0x60>
800225a0:	ebfffd45 	bl	80021abc <panic>
800225a4:	e51b3008 	ldr	r3, [fp, #-8]
800225a8:	e5933004 	ldr	r3, [r3, #4]
800225ac:	e2832001 	add	r2, r3, #1
800225b0:	e51b3008 	ldr	r3, [fp, #-8]
800225b4:	e5832004 	str	r2, [r3, #4]
800225b8:	e59f0010 	ldr	r0, [pc, #16]	@ 800225d0 <filedup+0x5c>
800225bc:	eb000eae 	bl	8002607c <release>
800225c0:	e51b3008 	ldr	r3, [fp, #-8]
800225c4:	e1a00003 	mov	r0, r3
800225c8:	e24bd004 	sub	sp, fp, #4
800225cc:	e8bd8800 	pop	{fp, pc}
800225d0:	800abb40 	.word	0x800abb40
800225d4:	800294f4 	.word	0x800294f4

800225d8 <fileclose>:
800225d8:	e92d4800 	push	{fp, lr}
800225dc:	e28db004 	add	fp, sp, #4
800225e0:	e24dd020 	sub	sp, sp, #32
800225e4:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
800225e8:	e59f00d0 	ldr	r0, [pc, #208]	@ 800226c0 <fileclose+0xe8>
800225ec:	eb000e97 	bl	80026050 <acquire>
800225f0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800225f4:	e5933004 	ldr	r3, [r3, #4]
800225f8:	e3530000 	cmp	r3, #0
800225fc:	ca000001 	bgt	80022608 <fileclose+0x30>
80022600:	e59f00bc 	ldr	r0, [pc, #188]	@ 800226c4 <fileclose+0xec>
80022604:	ebfffd2c 	bl	80021abc <panic>
80022608:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002260c:	e5933004 	ldr	r3, [r3, #4]
80022610:	e2432001 	sub	r2, r3, #1
80022614:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022618:	e5832004 	str	r2, [r3, #4]
8002261c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022620:	e5933004 	ldr	r3, [r3, #4]
80022624:	e3530000 	cmp	r3, #0
80022628:	da000002 	ble	80022638 <fileclose+0x60>
8002262c:	e59f008c 	ldr	r0, [pc, #140]	@ 800226c0 <fileclose+0xe8>
80022630:	eb000e91 	bl	8002607c <release>
80022634:	ea00001f 	b	800226b8 <fileclose+0xe0>
80022638:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002263c:	e24bc01c 	sub	ip, fp, #28
80022640:	e1a0e003 	mov	lr, r3
80022644:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
80022648:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
8002264c:	e89e0003 	ldm	lr, {r0, r1}
80022650:	e88c0003 	stm	ip, {r0, r1}
80022654:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022658:	e3a02000 	mov	r2, #0
8002265c:	e5832004 	str	r2, [r3, #4]
80022660:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022664:	e3a02000 	mov	r2, #0
80022668:	e5c32000 	strb	r2, [r3]
8002266c:	e59f004c 	ldr	r0, [pc, #76]	@ 800226c0 <fileclose+0xe8>
80022670:	eb000e81 	bl	8002607c <release>
80022674:	e55b301c 	ldrb	r3, [fp, #-28]	@ 0xffffffe4
80022678:	e3530001 	cmp	r3, #1
8002267c:	1a000005 	bne	80022698 <fileclose+0xc0>
80022680:	e51b3010 	ldr	r3, [fp, #-16]
80022684:	e55b2013 	ldrb	r2, [fp, #-19]	@ 0xffffffed
80022688:	e1a01002 	mov	r1, r2
8002268c:	e1a00003 	mov	r0, r3
80022690:	eb0008e8 	bl	80024a38 <pipeclose>
80022694:	ea000007 	b	800226b8 <fileclose+0xe0>
80022698:	e55b301c 	ldrb	r3, [fp, #-28]	@ 0xffffffe4
8002269c:	e3530002 	cmp	r3, #2
800226a0:	1a000004 	bne	800226b8 <fileclose+0xe0>
800226a4:	eb000742 	bl	800243b4 <begin_trans>
800226a8:	e51b300c 	ldr	r3, [fp, #-12]
800226ac:	e1a00003 	mov	r0, r3
800226b0:	eb000319 	bl	8002331c <iput>
800226b4:	eb000752 	bl	80024404 <commit_trans>
800226b8:	e24bd004 	sub	sp, fp, #4
800226bc:	e8bd8800 	pop	{fp, pc}
800226c0:	800abb40 	.word	0x800abb40
800226c4:	800294fc 	.word	0x800294fc

800226c8 <filestat>:
800226c8:	e92d4800 	push	{fp, lr}
800226cc:	e28db004 	add	fp, sp, #4
800226d0:	e24dd008 	sub	sp, sp, #8
800226d4:	e50b0008 	str	r0, [fp, #-8]
800226d8:	e50b100c 	str	r1, [fp, #-12]
800226dc:	e51b3008 	ldr	r3, [fp, #-8]
800226e0:	e5d33000 	ldrb	r3, [r3]
800226e4:	e3530002 	cmp	r3, #2
800226e8:	1a00000e 	bne	80022728 <filestat+0x60>
800226ec:	e51b3008 	ldr	r3, [fp, #-8]
800226f0:	e5933010 	ldr	r3, [r3, #16]
800226f4:	e1a00003 	mov	r0, r3
800226f8:	eb000281 	bl	80023104 <ilock>
800226fc:	e51b3008 	ldr	r3, [fp, #-8]
80022700:	e5933010 	ldr	r3, [r3, #16]
80022704:	e51b100c 	ldr	r1, [fp, #-12]
80022708:	e1a00003 	mov	r0, r3
8002270c:	eb00040a 	bl	8002373c <stati>
80022710:	e51b3008 	ldr	r3, [fp, #-8]
80022714:	e5933010 	ldr	r3, [r3, #16]
80022718:	e1a00003 	mov	r0, r3
8002271c:	eb0002dc 	bl	80023294 <iunlock>
80022720:	e3a03000 	mov	r3, #0
80022724:	ea000000 	b	8002272c <filestat+0x64>
80022728:	e3e03000 	mvn	r3, #0
8002272c:	e1a00003 	mov	r0, r3
80022730:	e24bd004 	sub	sp, fp, #4
80022734:	e8bd8800 	pop	{fp, pc}

80022738 <fileread>:
80022738:	e92d4800 	push	{fp, lr}
8002273c:	e28db004 	add	fp, sp, #4
80022740:	e24dd018 	sub	sp, sp, #24
80022744:	e50b0010 	str	r0, [fp, #-16]
80022748:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
8002274c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80022750:	e51b3010 	ldr	r3, [fp, #-16]
80022754:	e5d33008 	ldrb	r3, [r3, #8]
80022758:	e3530000 	cmp	r3, #0
8002275c:	1a000001 	bne	80022768 <fileread+0x30>
80022760:	e3e03000 	mvn	r3, #0
80022764:	ea00002c 	b	8002281c <fileread+0xe4>
80022768:	e51b3010 	ldr	r3, [fp, #-16]
8002276c:	e5d33000 	ldrb	r3, [r3]
80022770:	e3530001 	cmp	r3, #1
80022774:	1a000007 	bne	80022798 <fileread+0x60>
80022778:	e51b3010 	ldr	r3, [fp, #-16]
8002277c:	e593300c 	ldr	r3, [r3, #12]
80022780:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80022784:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80022788:	e1a00003 	mov	r0, r3
8002278c:	eb000923 	bl	80024c20 <piperead>
80022790:	e1a03000 	mov	r3, r0
80022794:	ea000020 	b	8002281c <fileread+0xe4>
80022798:	e51b3010 	ldr	r3, [fp, #-16]
8002279c:	e5d33000 	ldrb	r3, [r3]
800227a0:	e3530002 	cmp	r3, #2
800227a4:	1a00001a 	bne	80022814 <fileread+0xdc>
800227a8:	e51b3010 	ldr	r3, [fp, #-16]
800227ac:	e5933010 	ldr	r3, [r3, #16]
800227b0:	e1a00003 	mov	r0, r3
800227b4:	eb000252 	bl	80023104 <ilock>
800227b8:	e51b3010 	ldr	r3, [fp, #-16]
800227bc:	e5930010 	ldr	r0, [r3, #16]
800227c0:	e51b3010 	ldr	r3, [fp, #-16]
800227c4:	e5932014 	ldr	r2, [r3, #20]
800227c8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800227cc:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800227d0:	eb0003f7 	bl	800237b4 <readi>
800227d4:	e50b0008 	str	r0, [fp, #-8]
800227d8:	e51b3008 	ldr	r3, [fp, #-8]
800227dc:	e3530000 	cmp	r3, #0
800227e0:	da000005 	ble	800227fc <fileread+0xc4>
800227e4:	e51b3010 	ldr	r3, [fp, #-16]
800227e8:	e5932014 	ldr	r2, [r3, #20]
800227ec:	e51b3008 	ldr	r3, [fp, #-8]
800227f0:	e0822003 	add	r2, r2, r3
800227f4:	e51b3010 	ldr	r3, [fp, #-16]
800227f8:	e5832014 	str	r2, [r3, #20]
800227fc:	e51b3010 	ldr	r3, [fp, #-16]
80022800:	e5933010 	ldr	r3, [r3, #16]
80022804:	e1a00003 	mov	r0, r3
80022808:	eb0002a1 	bl	80023294 <iunlock>
8002280c:	e51b3008 	ldr	r3, [fp, #-8]
80022810:	ea000001 	b	8002281c <fileread+0xe4>
80022814:	e59f000c 	ldr	r0, [pc, #12]	@ 80022828 <fileread+0xf0>
80022818:	ebfffca7 	bl	80021abc <panic>
8002281c:	e1a00003 	mov	r0, r3
80022820:	e24bd004 	sub	sp, fp, #4
80022824:	e8bd8800 	pop	{fp, pc}
80022828:	80029508 	.word	0x80029508

8002282c <filewrite>:
8002282c:	e92d4800 	push	{fp, lr}
80022830:	e28db004 	add	fp, sp, #4
80022834:	e24dd020 	sub	sp, sp, #32
80022838:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
8002283c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80022840:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80022844:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022848:	e5d33009 	ldrb	r3, [r3, #9]
8002284c:	e3530000 	cmp	r3, #0
80022850:	1a000001 	bne	8002285c <filewrite+0x30>
80022854:	e3e03000 	mvn	r3, #0
80022858:	ea000058 	b	800229c0 <filewrite+0x194>
8002285c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022860:	e5d33000 	ldrb	r3, [r3]
80022864:	e3530001 	cmp	r3, #1
80022868:	1a000007 	bne	8002288c <filewrite+0x60>
8002286c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022870:	e593300c 	ldr	r3, [r3, #12]
80022874:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
80022878:	e51b101c 	ldr	r1, [fp, #-28]	@ 0xffffffe4
8002287c:	e1a00003 	mov	r0, r3
80022880:	eb00089f 	bl	80024b04 <pipewrite>
80022884:	e1a03000 	mov	r3, r0
80022888:	ea00004c 	b	800229c0 <filewrite+0x194>
8002288c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022890:	e5d33000 	ldrb	r3, [r3]
80022894:	e3530002 	cmp	r3, #2
80022898:	1a000046 	bne	800229b8 <filewrite+0x18c>
8002289c:	e3a03c06 	mov	r3, #1536	@ 0x600
800228a0:	e50b3010 	str	r3, [fp, #-16]
800228a4:	e3a03000 	mov	r3, #0
800228a8:	e50b3008 	str	r3, [fp, #-8]
800228ac:	ea000033 	b	80022980 <filewrite+0x154>
800228b0:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
800228b4:	e51b3008 	ldr	r3, [fp, #-8]
800228b8:	e0423003 	sub	r3, r2, r3
800228bc:	e50b300c 	str	r3, [fp, #-12]
800228c0:	e51b200c 	ldr	r2, [fp, #-12]
800228c4:	e51b3010 	ldr	r3, [fp, #-16]
800228c8:	e1520003 	cmp	r2, r3
800228cc:	da000001 	ble	800228d8 <filewrite+0xac>
800228d0:	e51b3010 	ldr	r3, [fp, #-16]
800228d4:	e50b300c 	str	r3, [fp, #-12]
800228d8:	eb0006b5 	bl	800243b4 <begin_trans>
800228dc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800228e0:	e5933010 	ldr	r3, [r3, #16]
800228e4:	e1a00003 	mov	r0, r3
800228e8:	eb000205 	bl	80023104 <ilock>
800228ec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800228f0:	e5930010 	ldr	r0, [r3, #16]
800228f4:	e51b3008 	ldr	r3, [fp, #-8]
800228f8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
800228fc:	e0821003 	add	r1, r2, r3
80022900:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022904:	e5932014 	ldr	r2, [r3, #20]
80022908:	e51b300c 	ldr	r3, [fp, #-12]
8002290c:	eb000423 	bl	800239a0 <writei>
80022910:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80022914:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022918:	e3530000 	cmp	r3, #0
8002291c:	da000005 	ble	80022938 <filewrite+0x10c>
80022920:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022924:	e5932014 	ldr	r2, [r3, #20]
80022928:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002292c:	e0822003 	add	r2, r2, r3
80022930:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022934:	e5832014 	str	r2, [r3, #20]
80022938:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002293c:	e5933010 	ldr	r3, [r3, #16]
80022940:	e1a00003 	mov	r0, r3
80022944:	eb000252 	bl	80023294 <iunlock>
80022948:	eb0006ad 	bl	80024404 <commit_trans>
8002294c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022950:	e3530000 	cmp	r3, #0
80022954:	ba00000e 	blt	80022994 <filewrite+0x168>
80022958:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
8002295c:	e51b300c 	ldr	r3, [fp, #-12]
80022960:	e1520003 	cmp	r2, r3
80022964:	0a000001 	beq	80022970 <filewrite+0x144>
80022968:	e59f005c 	ldr	r0, [pc, #92]	@ 800229cc <filewrite+0x1a0>
8002296c:	ebfffc52 	bl	80021abc <panic>
80022970:	e51b2008 	ldr	r2, [fp, #-8]
80022974:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022978:	e0823003 	add	r3, r2, r3
8002297c:	e50b3008 	str	r3, [fp, #-8]
80022980:	e51b2008 	ldr	r2, [fp, #-8]
80022984:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80022988:	e1520003 	cmp	r2, r3
8002298c:	baffffc7 	blt	800228b0 <filewrite+0x84>
80022990:	ea000000 	b	80022998 <filewrite+0x16c>
80022994:	e1a00000 	nop			@ (mov r0, r0)
80022998:	e51b2008 	ldr	r2, [fp, #-8]
8002299c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800229a0:	e1520003 	cmp	r2, r3
800229a4:	1a000001 	bne	800229b0 <filewrite+0x184>
800229a8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800229ac:	ea000003 	b	800229c0 <filewrite+0x194>
800229b0:	e3e03000 	mvn	r3, #0
800229b4:	ea000001 	b	800229c0 <filewrite+0x194>
800229b8:	e59f0010 	ldr	r0, [pc, #16]	@ 800229d0 <filewrite+0x1a4>
800229bc:	ebfffc3e 	bl	80021abc <panic>
800229c0:	e1a00003 	mov	r0, r3
800229c4:	e24bd004 	sub	sp, fp, #4
800229c8:	e8bd8800 	pop	{fp, pc}
800229cc:	80029514 	.word	0x80029514
800229d0:	80029524 	.word	0x80029524

800229d4 <readsb>:
800229d4:	e92d4800 	push	{fp, lr}
800229d8:	e28db004 	add	fp, sp, #4
800229dc:	e24dd010 	sub	sp, sp, #16
800229e0:	e50b0010 	str	r0, [fp, #-16]
800229e4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800229e8:	e51b3010 	ldr	r3, [fp, #-16]
800229ec:	e3a01001 	mov	r1, #1
800229f0:	e1a00003 	mov	r0, r3
800229f4:	ebfff846 	bl	80020b14 <bread>
800229f8:	e50b0008 	str	r0, [fp, #-8]
800229fc:	e51b3008 	ldr	r3, [fp, #-8]
80022a00:	e2833018 	add	r3, r3, #24
80022a04:	e3a02010 	mov	r2, #16
80022a08:	e1a01003 	mov	r1, r3
80022a0c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80022a10:	ebfff5ec 	bl	800201c8 <memmove>
80022a14:	e51b0008 	ldr	r0, [fp, #-8]
80022a18:	ebfff867 	bl	80020bbc <brelse>
80022a1c:	e1a00000 	nop			@ (mov r0, r0)
80022a20:	e24bd004 	sub	sp, fp, #4
80022a24:	e8bd8800 	pop	{fp, pc}

80022a28 <bzero>:
80022a28:	e92d4800 	push	{fp, lr}
80022a2c:	e28db004 	add	fp, sp, #4
80022a30:	e24dd010 	sub	sp, sp, #16
80022a34:	e50b0010 	str	r0, [fp, #-16]
80022a38:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80022a3c:	e51b3010 	ldr	r3, [fp, #-16]
80022a40:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80022a44:	e1a01002 	mov	r1, r2
80022a48:	e1a00003 	mov	r0, r3
80022a4c:	ebfff830 	bl	80020b14 <bread>
80022a50:	e50b0008 	str	r0, [fp, #-8]
80022a54:	e51b3008 	ldr	r3, [fp, #-8]
80022a58:	e2833018 	add	r3, r3, #24
80022a5c:	e3a02c02 	mov	r2, #512	@ 0x200
80022a60:	e3a01000 	mov	r1, #0
80022a64:	e1a00003 	mov	r0, r3
80022a68:	ebfff564 	bl	80020000 <memset>
80022a6c:	e51b0008 	ldr	r0, [fp, #-8]
80022a70:	eb00067b 	bl	80024464 <log_write>
80022a74:	e51b0008 	ldr	r0, [fp, #-8]
80022a78:	ebfff84f 	bl	80020bbc <brelse>
80022a7c:	e1a00000 	nop			@ (mov r0, r0)
80022a80:	e24bd004 	sub	sp, fp, #4
80022a84:	e8bd8800 	pop	{fp, pc}

80022a88 <balloc>:
80022a88:	e92d4800 	push	{fp, lr}
80022a8c:	e28db004 	add	fp, sp, #4
80022a90:	e24dd028 	sub	sp, sp, #40	@ 0x28
80022a94:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80022a98:	e3a03000 	mov	r3, #0
80022a9c:	e50b3010 	str	r3, [fp, #-16]
80022aa0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022aa4:	e24b2024 	sub	r2, fp, #36	@ 0x24
80022aa8:	e1a01002 	mov	r1, r2
80022aac:	e1a00003 	mov	r0, r3
80022ab0:	ebffffc7 	bl	800229d4 <readsb>
80022ab4:	e3a03000 	mov	r3, #0
80022ab8:	e50b3008 	str	r3, [fp, #-8]
80022abc:	ea000059 	b	80022c28 <balloc+0x1a0>
80022ac0:	e51b3008 	ldr	r3, [fp, #-8]
80022ac4:	e2832eff 	add	r2, r3, #4080	@ 0xff0
80022ac8:	e282200f 	add	r2, r2, #15
80022acc:	e3530000 	cmp	r3, #0
80022ad0:	b1a03002 	movlt	r3, r2
80022ad4:	a1a03003 	movge	r3, r3
80022ad8:	e1a03643 	asr	r3, r3, #12
80022adc:	e1a02003 	mov	r2, r3
80022ae0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80022ae4:	e1a031a3 	lsr	r3, r3, #3
80022ae8:	e0823003 	add	r3, r2, r3
80022aec:	e2833003 	add	r3, r3, #3
80022af0:	e1a01003 	mov	r1, r3
80022af4:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022af8:	ebfff805 	bl	80020b14 <bread>
80022afc:	e50b0010 	str	r0, [fp, #-16]
80022b00:	e3a03000 	mov	r3, #0
80022b04:	e50b300c 	str	r3, [fp, #-12]
80022b08:	ea000037 	b	80022bec <balloc+0x164>
80022b0c:	e51b300c 	ldr	r3, [fp, #-12]
80022b10:	e2033007 	and	r3, r3, #7
80022b14:	e3a02001 	mov	r2, #1
80022b18:	e1a03312 	lsl	r3, r2, r3
80022b1c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80022b20:	e51b300c 	ldr	r3, [fp, #-12]
80022b24:	e2832007 	add	r2, r3, #7
80022b28:	e3530000 	cmp	r3, #0
80022b2c:	b1a03002 	movlt	r3, r2
80022b30:	a1a03003 	movge	r3, r3
80022b34:	e1a031c3 	asr	r3, r3, #3
80022b38:	e1a02003 	mov	r2, r3
80022b3c:	e51b3010 	ldr	r3, [fp, #-16]
80022b40:	e0833002 	add	r3, r3, r2
80022b44:	e5d33018 	ldrb	r3, [r3, #24]
80022b48:	e1a02003 	mov	r2, r3
80022b4c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80022b50:	e0033002 	and	r3, r3, r2
80022b54:	e3530000 	cmp	r3, #0
80022b58:	1a000020 	bne	80022be0 <balloc+0x158>
80022b5c:	e51b300c 	ldr	r3, [fp, #-12]
80022b60:	e2832007 	add	r2, r3, #7
80022b64:	e3530000 	cmp	r3, #0
80022b68:	b1a03002 	movlt	r3, r2
80022b6c:	a1a03003 	movge	r3, r3
80022b70:	e1a031c3 	asr	r3, r3, #3
80022b74:	e51b2010 	ldr	r2, [fp, #-16]
80022b78:	e0822003 	add	r2, r2, r3
80022b7c:	e5d22018 	ldrb	r2, [r2, #24]
80022b80:	e6af1072 	sxtb	r1, r2
80022b84:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80022b88:	e6af2072 	sxtb	r2, r2
80022b8c:	e1812002 	orr	r2, r1, r2
80022b90:	e6af2072 	sxtb	r2, r2
80022b94:	e6ef1072 	uxtb	r1, r2
80022b98:	e51b2010 	ldr	r2, [fp, #-16]
80022b9c:	e0823003 	add	r3, r2, r3
80022ba0:	e1a02001 	mov	r2, r1
80022ba4:	e5c32018 	strb	r2, [r3, #24]
80022ba8:	e51b0010 	ldr	r0, [fp, #-16]
80022bac:	eb00062c 	bl	80024464 <log_write>
80022bb0:	e51b0010 	ldr	r0, [fp, #-16]
80022bb4:	ebfff800 	bl	80020bbc <brelse>
80022bb8:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022bbc:	e51b2008 	ldr	r2, [fp, #-8]
80022bc0:	e51b300c 	ldr	r3, [fp, #-12]
80022bc4:	e0823003 	add	r3, r2, r3
80022bc8:	e1a01003 	mov	r1, r3
80022bcc:	ebffff95 	bl	80022a28 <bzero>
80022bd0:	e51b2008 	ldr	r2, [fp, #-8]
80022bd4:	e51b300c 	ldr	r3, [fp, #-12]
80022bd8:	e0823003 	add	r3, r2, r3
80022bdc:	ea000017 	b	80022c40 <balloc+0x1b8>
80022be0:	e51b300c 	ldr	r3, [fp, #-12]
80022be4:	e2833001 	add	r3, r3, #1
80022be8:	e50b300c 	str	r3, [fp, #-12]
80022bec:	e51b300c 	ldr	r3, [fp, #-12]
80022bf0:	e3530a01 	cmp	r3, #4096	@ 0x1000
80022bf4:	aa000006 	bge	80022c14 <balloc+0x18c>
80022bf8:	e51b2008 	ldr	r2, [fp, #-8]
80022bfc:	e51b300c 	ldr	r3, [fp, #-12]
80022c00:	e0823003 	add	r3, r2, r3
80022c04:	e1a02003 	mov	r2, r3
80022c08:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80022c0c:	e1520003 	cmp	r2, r3
80022c10:	3affffbd 	bcc	80022b0c <balloc+0x84>
80022c14:	e51b0010 	ldr	r0, [fp, #-16]
80022c18:	ebfff7e7 	bl	80020bbc <brelse>
80022c1c:	e51b3008 	ldr	r3, [fp, #-8]
80022c20:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80022c24:	e50b3008 	str	r3, [fp, #-8]
80022c28:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80022c2c:	e51b3008 	ldr	r3, [fp, #-8]
80022c30:	e1520003 	cmp	r2, r3
80022c34:	8affffa1 	bhi	80022ac0 <balloc+0x38>
80022c38:	e59f000c 	ldr	r0, [pc, #12]	@ 80022c4c <balloc+0x1c4>
80022c3c:	ebfffb9e 	bl	80021abc <panic>
80022c40:	e1a00003 	mov	r0, r3
80022c44:	e24bd004 	sub	sp, fp, #4
80022c48:	e8bd8800 	pop	{fp, pc}
80022c4c:	80029530 	.word	0x80029530

80022c50 <bfree>:
80022c50:	e92d4800 	push	{fp, lr}
80022c54:	e28db004 	add	fp, sp, #4
80022c58:	e24dd028 	sub	sp, sp, #40	@ 0x28
80022c5c:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80022c60:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
80022c64:	e24b3020 	sub	r3, fp, #32
80022c68:	e1a01003 	mov	r1, r3
80022c6c:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022c70:	ebffff57 	bl	800229d4 <readsb>
80022c74:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022c78:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80022c7c:	e1a02623 	lsr	r2, r3, #12
80022c80:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80022c84:	e1a031a3 	lsr	r3, r3, #3
80022c88:	e0823003 	add	r3, r2, r3
80022c8c:	e2833003 	add	r3, r3, #3
80022c90:	e1a01003 	mov	r1, r3
80022c94:	ebfff79e 	bl	80020b14 <bread>
80022c98:	e50b0008 	str	r0, [fp, #-8]
80022c9c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80022ca0:	e1a03a03 	lsl	r3, r3, #20
80022ca4:	e1a03a23 	lsr	r3, r3, #20
80022ca8:	e50b300c 	str	r3, [fp, #-12]
80022cac:	e51b300c 	ldr	r3, [fp, #-12]
80022cb0:	e2033007 	and	r3, r3, #7
80022cb4:	e3a02001 	mov	r2, #1
80022cb8:	e1a03312 	lsl	r3, r2, r3
80022cbc:	e50b3010 	str	r3, [fp, #-16]
80022cc0:	e51b300c 	ldr	r3, [fp, #-12]
80022cc4:	e2832007 	add	r2, r3, #7
80022cc8:	e3530000 	cmp	r3, #0
80022ccc:	b1a03002 	movlt	r3, r2
80022cd0:	a1a03003 	movge	r3, r3
80022cd4:	e1a031c3 	asr	r3, r3, #3
80022cd8:	e1a02003 	mov	r2, r3
80022cdc:	e51b3008 	ldr	r3, [fp, #-8]
80022ce0:	e0833002 	add	r3, r3, r2
80022ce4:	e5d33018 	ldrb	r3, [r3, #24]
80022ce8:	e1a02003 	mov	r2, r3
80022cec:	e51b3010 	ldr	r3, [fp, #-16]
80022cf0:	e0033002 	and	r3, r3, r2
80022cf4:	e3530000 	cmp	r3, #0
80022cf8:	1a000001 	bne	80022d04 <bfree+0xb4>
80022cfc:	e59f0070 	ldr	r0, [pc, #112]	@ 80022d74 <bfree+0x124>
80022d00:	ebfffb6d 	bl	80021abc <panic>
80022d04:	e51b300c 	ldr	r3, [fp, #-12]
80022d08:	e2832007 	add	r2, r3, #7
80022d0c:	e3530000 	cmp	r3, #0
80022d10:	b1a03002 	movlt	r3, r2
80022d14:	a1a03003 	movge	r3, r3
80022d18:	e1a031c3 	asr	r3, r3, #3
80022d1c:	e51b2008 	ldr	r2, [fp, #-8]
80022d20:	e0822003 	add	r2, r2, r3
80022d24:	e5d22018 	ldrb	r2, [r2, #24]
80022d28:	e6af1072 	sxtb	r1, r2
80022d2c:	e51b2010 	ldr	r2, [fp, #-16]
80022d30:	e6af2072 	sxtb	r2, r2
80022d34:	e1e02002 	mvn	r2, r2
80022d38:	e6af2072 	sxtb	r2, r2
80022d3c:	e0022001 	and	r2, r2, r1
80022d40:	e6af2072 	sxtb	r2, r2
80022d44:	e6ef1072 	uxtb	r1, r2
80022d48:	e51b2008 	ldr	r2, [fp, #-8]
80022d4c:	e0823003 	add	r3, r2, r3
80022d50:	e1a02001 	mov	r2, r1
80022d54:	e5c32018 	strb	r2, [r3, #24]
80022d58:	e51b0008 	ldr	r0, [fp, #-8]
80022d5c:	eb0005c0 	bl	80024464 <log_write>
80022d60:	e51b0008 	ldr	r0, [fp, #-8]
80022d64:	ebfff794 	bl	80020bbc <brelse>
80022d68:	e1a00000 	nop			@ (mov r0, r0)
80022d6c:	e24bd004 	sub	sp, fp, #4
80022d70:	e8bd8800 	pop	{fp, pc}
80022d74:	80029548 	.word	0x80029548

80022d78 <iinit>:
80022d78:	e92d4800 	push	{fp, lr}
80022d7c:	e28db004 	add	fp, sp, #4
80022d80:	e59f100c 	ldr	r1, [pc, #12]	@ 80022d94 <iinit+0x1c>
80022d84:	e59f000c 	ldr	r0, [pc, #12]	@ 80022d98 <iinit+0x20>
80022d88:	eb000c9e 	bl	80026008 <initlock>
80022d8c:	e1a00000 	nop			@ (mov r0, r0)
80022d90:	e8bd8800 	pop	{fp, pc}
80022d94:	8002955c 	.word	0x8002955c
80022d98:	800ac4d4 	.word	0x800ac4d4

80022d9c <ialloc>:
80022d9c:	e92d4800 	push	{fp, lr}
80022da0:	e28db004 	add	fp, sp, #4
80022da4:	e24dd028 	sub	sp, sp, #40	@ 0x28
80022da8:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80022dac:	e1a03001 	mov	r3, r1
80022db0:	e14b32ba 	strh	r3, [fp, #-42]	@ 0xffffffd6
80022db4:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80022db8:	e24b2020 	sub	r2, fp, #32
80022dbc:	e1a01002 	mov	r1, r2
80022dc0:	e1a00003 	mov	r0, r3
80022dc4:	ebffff02 	bl	800229d4 <readsb>
80022dc8:	e3a03001 	mov	r3, #1
80022dcc:	e50b3008 	str	r3, [fp, #-8]
80022dd0:	ea000027 	b	80022e74 <ialloc+0xd8>
80022dd4:	e51b3008 	ldr	r3, [fp, #-8]
80022dd8:	e1a031a3 	lsr	r3, r3, #3
80022ddc:	e2833002 	add	r3, r3, #2
80022de0:	e1a01003 	mov	r1, r3
80022de4:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022de8:	ebfff749 	bl	80020b14 <bread>
80022dec:	e50b000c 	str	r0, [fp, #-12]
80022df0:	e51b300c 	ldr	r3, [fp, #-12]
80022df4:	e2832018 	add	r2, r3, #24
80022df8:	e51b3008 	ldr	r3, [fp, #-8]
80022dfc:	e2033007 	and	r3, r3, #7
80022e00:	e1a03303 	lsl	r3, r3, #6
80022e04:	e0823003 	add	r3, r2, r3
80022e08:	e50b3010 	str	r3, [fp, #-16]
80022e0c:	e51b3010 	ldr	r3, [fp, #-16]
80022e10:	e1d330f0 	ldrsh	r3, [r3]
80022e14:	e3530000 	cmp	r3, #0
80022e18:	1a000010 	bne	80022e60 <ialloc+0xc4>
80022e1c:	e3a02040 	mov	r2, #64	@ 0x40
80022e20:	e3a01000 	mov	r1, #0
80022e24:	e51b0010 	ldr	r0, [fp, #-16]
80022e28:	ebfff474 	bl	80020000 <memset>
80022e2c:	e51b3010 	ldr	r3, [fp, #-16]
80022e30:	e15b22ba 	ldrh	r2, [fp, #-42]	@ 0xffffffd6
80022e34:	e1c320b0 	strh	r2, [r3]
80022e38:	e51b000c 	ldr	r0, [fp, #-12]
80022e3c:	eb000588 	bl	80024464 <log_write>
80022e40:	e51b000c 	ldr	r0, [fp, #-12]
80022e44:	ebfff75c 	bl	80020bbc <brelse>
80022e48:	e51b3008 	ldr	r3, [fp, #-8]
80022e4c:	e1a01003 	mov	r1, r3
80022e50:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80022e54:	eb000048 	bl	80022f7c <iget>
80022e58:	e1a03000 	mov	r3, r0
80022e5c:	ea00000a 	b	80022e8c <ialloc+0xf0>
80022e60:	e51b000c 	ldr	r0, [fp, #-12]
80022e64:	ebfff754 	bl	80020bbc <brelse>
80022e68:	e51b3008 	ldr	r3, [fp, #-8]
80022e6c:	e2833001 	add	r3, r3, #1
80022e70:	e50b3008 	str	r3, [fp, #-8]
80022e74:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80022e78:	e51b3008 	ldr	r3, [fp, #-8]
80022e7c:	e1520003 	cmp	r2, r3
80022e80:	8affffd3 	bhi	80022dd4 <ialloc+0x38>
80022e84:	e59f000c 	ldr	r0, [pc, #12]	@ 80022e98 <ialloc+0xfc>
80022e88:	ebfffb0b 	bl	80021abc <panic>
80022e8c:	e1a00003 	mov	r0, r3
80022e90:	e24bd004 	sub	sp, fp, #4
80022e94:	e8bd8800 	pop	{fp, pc}
80022e98:	80029564 	.word	0x80029564

80022e9c <iupdate>:
80022e9c:	e92d4800 	push	{fp, lr}
80022ea0:	e28db004 	add	fp, sp, #4
80022ea4:	e24dd010 	sub	sp, sp, #16
80022ea8:	e50b0010 	str	r0, [fp, #-16]
80022eac:	e51b3010 	ldr	r3, [fp, #-16]
80022eb0:	e5932000 	ldr	r2, [r3]
80022eb4:	e51b3010 	ldr	r3, [fp, #-16]
80022eb8:	e5933004 	ldr	r3, [r3, #4]
80022ebc:	e1a031a3 	lsr	r3, r3, #3
80022ec0:	e2833002 	add	r3, r3, #2
80022ec4:	e1a01003 	mov	r1, r3
80022ec8:	e1a00002 	mov	r0, r2
80022ecc:	ebfff710 	bl	80020b14 <bread>
80022ed0:	e50b0008 	str	r0, [fp, #-8]
80022ed4:	e51b3008 	ldr	r3, [fp, #-8]
80022ed8:	e2832018 	add	r2, r3, #24
80022edc:	e51b3010 	ldr	r3, [fp, #-16]
80022ee0:	e5933004 	ldr	r3, [r3, #4]
80022ee4:	e2033007 	and	r3, r3, #7
80022ee8:	e1a03303 	lsl	r3, r3, #6
80022eec:	e0823003 	add	r3, r2, r3
80022ef0:	e50b300c 	str	r3, [fp, #-12]
80022ef4:	e51b3010 	ldr	r3, [fp, #-16]
80022ef8:	e1d321f0 	ldrsh	r2, [r3, #16]
80022efc:	e51b300c 	ldr	r3, [fp, #-12]
80022f00:	e1c320b0 	strh	r2, [r3]
80022f04:	e51b3010 	ldr	r3, [fp, #-16]
80022f08:	e1d321f2 	ldrsh	r2, [r3, #18]
80022f0c:	e51b300c 	ldr	r3, [fp, #-12]
80022f10:	e1c320b2 	strh	r2, [r3, #2]
80022f14:	e51b3010 	ldr	r3, [fp, #-16]
80022f18:	e1d321f4 	ldrsh	r2, [r3, #20]
80022f1c:	e51b300c 	ldr	r3, [fp, #-12]
80022f20:	e1c320b4 	strh	r2, [r3, #4]
80022f24:	e51b3010 	ldr	r3, [fp, #-16]
80022f28:	e1d321f6 	ldrsh	r2, [r3, #22]
80022f2c:	e51b300c 	ldr	r3, [fp, #-12]
80022f30:	e1c320b6 	strh	r2, [r3, #6]
80022f34:	e51b3010 	ldr	r3, [fp, #-16]
80022f38:	e5932018 	ldr	r2, [r3, #24]
80022f3c:	e51b300c 	ldr	r3, [fp, #-12]
80022f40:	e5832008 	str	r2, [r3, #8]
80022f44:	e51b300c 	ldr	r3, [fp, #-12]
80022f48:	e283000c 	add	r0, r3, #12
80022f4c:	e51b3010 	ldr	r3, [fp, #-16]
80022f50:	e283301c 	add	r3, r3, #28
80022f54:	e3a02034 	mov	r2, #52	@ 0x34
80022f58:	e1a01003 	mov	r1, r3
80022f5c:	ebfff499 	bl	800201c8 <memmove>
80022f60:	e51b0008 	ldr	r0, [fp, #-8]
80022f64:	eb00053e 	bl	80024464 <log_write>
80022f68:	e51b0008 	ldr	r0, [fp, #-8]
80022f6c:	ebfff712 	bl	80020bbc <brelse>
80022f70:	e1a00000 	nop			@ (mov r0, r0)
80022f74:	e24bd004 	sub	sp, fp, #4
80022f78:	e8bd8800 	pop	{fp, pc}

80022f7c <iget>:
80022f7c:	e92d4800 	push	{fp, lr}
80022f80:	e28db004 	add	fp, sp, #4
80022f84:	e24dd010 	sub	sp, sp, #16
80022f88:	e50b0010 	str	r0, [fp, #-16]
80022f8c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80022f90:	e59f0114 	ldr	r0, [pc, #276]	@ 800230ac <iget+0x130>
80022f94:	eb000c2d 	bl	80026050 <acquire>
80022f98:	e3a03000 	mov	r3, #0
80022f9c:	e50b300c 	str	r3, [fp, #-12]
80022fa0:	e59f3108 	ldr	r3, [pc, #264]	@ 800230b0 <iget+0x134>
80022fa4:	e50b3008 	str	r3, [fp, #-8]
80022fa8:	ea000022 	b	80023038 <iget+0xbc>
80022fac:	e51b3008 	ldr	r3, [fp, #-8]
80022fb0:	e5933008 	ldr	r3, [r3, #8]
80022fb4:	e3530000 	cmp	r3, #0
80022fb8:	da000012 	ble	80023008 <iget+0x8c>
80022fbc:	e51b3008 	ldr	r3, [fp, #-8]
80022fc0:	e5933000 	ldr	r3, [r3]
80022fc4:	e51b2010 	ldr	r2, [fp, #-16]
80022fc8:	e1520003 	cmp	r2, r3
80022fcc:	1a00000d 	bne	80023008 <iget+0x8c>
80022fd0:	e51b3008 	ldr	r3, [fp, #-8]
80022fd4:	e5933004 	ldr	r3, [r3, #4]
80022fd8:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80022fdc:	e1520003 	cmp	r2, r3
80022fe0:	1a000008 	bne	80023008 <iget+0x8c>
80022fe4:	e51b3008 	ldr	r3, [fp, #-8]
80022fe8:	e5933008 	ldr	r3, [r3, #8]
80022fec:	e2832001 	add	r2, r3, #1
80022ff0:	e51b3008 	ldr	r3, [fp, #-8]
80022ff4:	e5832008 	str	r2, [r3, #8]
80022ff8:	e59f00ac 	ldr	r0, [pc, #172]	@ 800230ac <iget+0x130>
80022ffc:	eb000c1e 	bl	8002607c <release>
80023000:	e51b3008 	ldr	r3, [fp, #-8]
80023004:	ea000025 	b	800230a0 <iget+0x124>
80023008:	e51b300c 	ldr	r3, [fp, #-12]
8002300c:	e3530000 	cmp	r3, #0
80023010:	1a000005 	bne	8002302c <iget+0xb0>
80023014:	e51b3008 	ldr	r3, [fp, #-8]
80023018:	e5933008 	ldr	r3, [r3, #8]
8002301c:	e3530000 	cmp	r3, #0
80023020:	1a000001 	bne	8002302c <iget+0xb0>
80023024:	e51b3008 	ldr	r3, [fp, #-8]
80023028:	e50b300c 	str	r3, [fp, #-12]
8002302c:	e51b3008 	ldr	r3, [fp, #-8]
80023030:	e2833050 	add	r3, r3, #80	@ 0x50
80023034:	e50b3008 	str	r3, [fp, #-8]
80023038:	e51b3008 	ldr	r3, [fp, #-8]
8002303c:	e59f2070 	ldr	r2, [pc, #112]	@ 800230b4 <iget+0x138>
80023040:	e1530002 	cmp	r3, r2
80023044:	3affffd8 	bcc	80022fac <iget+0x30>
80023048:	e51b300c 	ldr	r3, [fp, #-12]
8002304c:	e3530000 	cmp	r3, #0
80023050:	1a000001 	bne	8002305c <iget+0xe0>
80023054:	e59f005c 	ldr	r0, [pc, #92]	@ 800230b8 <iget+0x13c>
80023058:	ebfffa97 	bl	80021abc <panic>
8002305c:	e51b300c 	ldr	r3, [fp, #-12]
80023060:	e50b3008 	str	r3, [fp, #-8]
80023064:	e51b3008 	ldr	r3, [fp, #-8]
80023068:	e51b2010 	ldr	r2, [fp, #-16]
8002306c:	e5832000 	str	r2, [r3]
80023070:	e51b3008 	ldr	r3, [fp, #-8]
80023074:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80023078:	e5832004 	str	r2, [r3, #4]
8002307c:	e51b3008 	ldr	r3, [fp, #-8]
80023080:	e3a02001 	mov	r2, #1
80023084:	e5832008 	str	r2, [r3, #8]
80023088:	e51b3008 	ldr	r3, [fp, #-8]
8002308c:	e3a02000 	mov	r2, #0
80023090:	e583200c 	str	r2, [r3, #12]
80023094:	e59f0010 	ldr	r0, [pc, #16]	@ 800230ac <iget+0x130>
80023098:	eb000bf7 	bl	8002607c <release>
8002309c:	e51b3008 	ldr	r3, [fp, #-8]
800230a0:	e1a00003 	mov	r0, r3
800230a4:	e24bd004 	sub	sp, fp, #4
800230a8:	e8bd8800 	pop	{fp, pc}
800230ac:	800ac4d4 	.word	0x800ac4d4
800230b0:	800ac508 	.word	0x800ac508
800230b4:	800ad4a8 	.word	0x800ad4a8
800230b8:	80029578 	.word	0x80029578

800230bc <idup>:
800230bc:	e92d4800 	push	{fp, lr}
800230c0:	e28db004 	add	fp, sp, #4
800230c4:	e24dd008 	sub	sp, sp, #8
800230c8:	e50b0008 	str	r0, [fp, #-8]
800230cc:	e59f002c 	ldr	r0, [pc, #44]	@ 80023100 <idup+0x44>
800230d0:	eb000bde 	bl	80026050 <acquire>
800230d4:	e51b3008 	ldr	r3, [fp, #-8]
800230d8:	e5933008 	ldr	r3, [r3, #8]
800230dc:	e2832001 	add	r2, r3, #1
800230e0:	e51b3008 	ldr	r3, [fp, #-8]
800230e4:	e5832008 	str	r2, [r3, #8]
800230e8:	e59f0010 	ldr	r0, [pc, #16]	@ 80023100 <idup+0x44>
800230ec:	eb000be2 	bl	8002607c <release>
800230f0:	e51b3008 	ldr	r3, [fp, #-8]
800230f4:	e1a00003 	mov	r0, r3
800230f8:	e24bd004 	sub	sp, fp, #4
800230fc:	e8bd8800 	pop	{fp, pc}
80023100:	800ac4d4 	.word	0x800ac4d4

80023104 <ilock>:
80023104:	e92d4800 	push	{fp, lr}
80023108:	e28db004 	add	fp, sp, #4
8002310c:	e24dd010 	sub	sp, sp, #16
80023110:	e50b0010 	str	r0, [fp, #-16]
80023114:	e51b3010 	ldr	r3, [fp, #-16]
80023118:	e3530000 	cmp	r3, #0
8002311c:	0a000003 	beq	80023130 <ilock+0x2c>
80023120:	e51b3010 	ldr	r3, [fp, #-16]
80023124:	e5933008 	ldr	r3, [r3, #8]
80023128:	e3530000 	cmp	r3, #0
8002312c:	ca000001 	bgt	80023138 <ilock+0x34>
80023130:	e59f0150 	ldr	r0, [pc, #336]	@ 80023288 <ilock+0x184>
80023134:	ebfffa60 	bl	80021abc <panic>
80023138:	e59f014c 	ldr	r0, [pc, #332]	@ 8002328c <ilock+0x188>
8002313c:	eb000bc3 	bl	80026050 <acquire>
80023140:	ea000002 	b	80023150 <ilock+0x4c>
80023144:	e59f1140 	ldr	r1, [pc, #320]	@ 8002328c <ilock+0x188>
80023148:	e51b0010 	ldr	r0, [fp, #-16]
8002314c:	eb000a5c 	bl	80025ac4 <sleep>
80023150:	e51b3010 	ldr	r3, [fp, #-16]
80023154:	e593300c 	ldr	r3, [r3, #12]
80023158:	e2033001 	and	r3, r3, #1
8002315c:	e3530000 	cmp	r3, #0
80023160:	1afffff7 	bne	80023144 <ilock+0x40>
80023164:	e51b3010 	ldr	r3, [fp, #-16]
80023168:	e593300c 	ldr	r3, [r3, #12]
8002316c:	e3832001 	orr	r2, r3, #1
80023170:	e51b3010 	ldr	r3, [fp, #-16]
80023174:	e583200c 	str	r2, [r3, #12]
80023178:	e59f010c 	ldr	r0, [pc, #268]	@ 8002328c <ilock+0x188>
8002317c:	eb000bbe 	bl	8002607c <release>
80023180:	e51b3010 	ldr	r3, [fp, #-16]
80023184:	e593300c 	ldr	r3, [r3, #12]
80023188:	e2033002 	and	r3, r3, #2
8002318c:	e3530000 	cmp	r3, #0
80023190:	1a000039 	bne	8002327c <ilock+0x178>
80023194:	e51b3010 	ldr	r3, [fp, #-16]
80023198:	e5932000 	ldr	r2, [r3]
8002319c:	e51b3010 	ldr	r3, [fp, #-16]
800231a0:	e5933004 	ldr	r3, [r3, #4]
800231a4:	e1a031a3 	lsr	r3, r3, #3
800231a8:	e2833002 	add	r3, r3, #2
800231ac:	e1a01003 	mov	r1, r3
800231b0:	e1a00002 	mov	r0, r2
800231b4:	ebfff656 	bl	80020b14 <bread>
800231b8:	e50b0008 	str	r0, [fp, #-8]
800231bc:	e51b3008 	ldr	r3, [fp, #-8]
800231c0:	e2832018 	add	r2, r3, #24
800231c4:	e51b3010 	ldr	r3, [fp, #-16]
800231c8:	e5933004 	ldr	r3, [r3, #4]
800231cc:	e2033007 	and	r3, r3, #7
800231d0:	e1a03303 	lsl	r3, r3, #6
800231d4:	e0823003 	add	r3, r2, r3
800231d8:	e50b300c 	str	r3, [fp, #-12]
800231dc:	e51b300c 	ldr	r3, [fp, #-12]
800231e0:	e1d320f0 	ldrsh	r2, [r3]
800231e4:	e51b3010 	ldr	r3, [fp, #-16]
800231e8:	e1c321b0 	strh	r2, [r3, #16]
800231ec:	e51b300c 	ldr	r3, [fp, #-12]
800231f0:	e1d320f2 	ldrsh	r2, [r3, #2]
800231f4:	e51b3010 	ldr	r3, [fp, #-16]
800231f8:	e1c321b2 	strh	r2, [r3, #18]
800231fc:	e51b300c 	ldr	r3, [fp, #-12]
80023200:	e1d320f4 	ldrsh	r2, [r3, #4]
80023204:	e51b3010 	ldr	r3, [fp, #-16]
80023208:	e1c321b4 	strh	r2, [r3, #20]
8002320c:	e51b300c 	ldr	r3, [fp, #-12]
80023210:	e1d320f6 	ldrsh	r2, [r3, #6]
80023214:	e51b3010 	ldr	r3, [fp, #-16]
80023218:	e1c321b6 	strh	r2, [r3, #22]
8002321c:	e51b300c 	ldr	r3, [fp, #-12]
80023220:	e5932008 	ldr	r2, [r3, #8]
80023224:	e51b3010 	ldr	r3, [fp, #-16]
80023228:	e5832018 	str	r2, [r3, #24]
8002322c:	e51b3010 	ldr	r3, [fp, #-16]
80023230:	e283001c 	add	r0, r3, #28
80023234:	e51b300c 	ldr	r3, [fp, #-12]
80023238:	e283300c 	add	r3, r3, #12
8002323c:	e3a02034 	mov	r2, #52	@ 0x34
80023240:	e1a01003 	mov	r1, r3
80023244:	ebfff3df 	bl	800201c8 <memmove>
80023248:	e51b0008 	ldr	r0, [fp, #-8]
8002324c:	ebfff65a 	bl	80020bbc <brelse>
80023250:	e51b3010 	ldr	r3, [fp, #-16]
80023254:	e593300c 	ldr	r3, [r3, #12]
80023258:	e3832002 	orr	r2, r3, #2
8002325c:	e51b3010 	ldr	r3, [fp, #-16]
80023260:	e583200c 	str	r2, [r3, #12]
80023264:	e51b3010 	ldr	r3, [fp, #-16]
80023268:	e1d331f0 	ldrsh	r3, [r3, #16]
8002326c:	e3530000 	cmp	r3, #0
80023270:	1a000001 	bne	8002327c <ilock+0x178>
80023274:	e59f0014 	ldr	r0, [pc, #20]	@ 80023290 <ilock+0x18c>
80023278:	ebfffa0f 	bl	80021abc <panic>
8002327c:	e1a00000 	nop			@ (mov r0, r0)
80023280:	e24bd004 	sub	sp, fp, #4
80023284:	e8bd8800 	pop	{fp, pc}
80023288:	80029588 	.word	0x80029588
8002328c:	800ac4d4 	.word	0x800ac4d4
80023290:	80029590 	.word	0x80029590

80023294 <iunlock>:
80023294:	e92d4800 	push	{fp, lr}
80023298:	e28db004 	add	fp, sp, #4
8002329c:	e24dd008 	sub	sp, sp, #8
800232a0:	e50b0008 	str	r0, [fp, #-8]
800232a4:	e51b3008 	ldr	r3, [fp, #-8]
800232a8:	e3530000 	cmp	r3, #0
800232ac:	0a000008 	beq	800232d4 <iunlock+0x40>
800232b0:	e51b3008 	ldr	r3, [fp, #-8]
800232b4:	e593300c 	ldr	r3, [r3, #12]
800232b8:	e2033001 	and	r3, r3, #1
800232bc:	e3530000 	cmp	r3, #0
800232c0:	0a000003 	beq	800232d4 <iunlock+0x40>
800232c4:	e51b3008 	ldr	r3, [fp, #-8]
800232c8:	e5933008 	ldr	r3, [r3, #8]
800232cc:	e3530000 	cmp	r3, #0
800232d0:	ca000001 	bgt	800232dc <iunlock+0x48>
800232d4:	e59f0038 	ldr	r0, [pc, #56]	@ 80023314 <iunlock+0x80>
800232d8:	ebfff9f7 	bl	80021abc <panic>
800232dc:	e59f0034 	ldr	r0, [pc, #52]	@ 80023318 <iunlock+0x84>
800232e0:	eb000b5a 	bl	80026050 <acquire>
800232e4:	e51b3008 	ldr	r3, [fp, #-8]
800232e8:	e593300c 	ldr	r3, [r3, #12]
800232ec:	e3c32001 	bic	r2, r3, #1
800232f0:	e51b3008 	ldr	r3, [fp, #-8]
800232f4:	e583200c 	str	r2, [r3, #12]
800232f8:	e51b0008 	ldr	r0, [fp, #-8]
800232fc:	eb000a45 	bl	80025c18 <wakeup>
80023300:	e59f0010 	ldr	r0, [pc, #16]	@ 80023318 <iunlock+0x84>
80023304:	eb000b5c 	bl	8002607c <release>
80023308:	e1a00000 	nop			@ (mov r0, r0)
8002330c:	e24bd004 	sub	sp, fp, #4
80023310:	e8bd8800 	pop	{fp, pc}
80023314:	800295a0 	.word	0x800295a0
80023318:	800ac4d4 	.word	0x800ac4d4

8002331c <iput>:
8002331c:	e92d4800 	push	{fp, lr}
80023320:	e28db004 	add	fp, sp, #4
80023324:	e24dd008 	sub	sp, sp, #8
80023328:	e50b0008 	str	r0, [fp, #-8]
8002332c:	e59f00cc 	ldr	r0, [pc, #204]	@ 80023400 <iput+0xe4>
80023330:	eb000b46 	bl	80026050 <acquire>
80023334:	e51b3008 	ldr	r3, [fp, #-8]
80023338:	e5933008 	ldr	r3, [r3, #8]
8002333c:	e3530001 	cmp	r3, #1
80023340:	1a000024 	bne	800233d8 <iput+0xbc>
80023344:	e51b3008 	ldr	r3, [fp, #-8]
80023348:	e593300c 	ldr	r3, [r3, #12]
8002334c:	e2033002 	and	r3, r3, #2
80023350:	e3530000 	cmp	r3, #0
80023354:	0a00001f 	beq	800233d8 <iput+0xbc>
80023358:	e51b3008 	ldr	r3, [fp, #-8]
8002335c:	e1d331f6 	ldrsh	r3, [r3, #22]
80023360:	e3530000 	cmp	r3, #0
80023364:	1a00001b 	bne	800233d8 <iput+0xbc>
80023368:	e51b3008 	ldr	r3, [fp, #-8]
8002336c:	e593300c 	ldr	r3, [r3, #12]
80023370:	e2033001 	and	r3, r3, #1
80023374:	e3530000 	cmp	r3, #0
80023378:	0a000001 	beq	80023384 <iput+0x68>
8002337c:	e59f0080 	ldr	r0, [pc, #128]	@ 80023404 <iput+0xe8>
80023380:	ebfff9cd 	bl	80021abc <panic>
80023384:	e51b3008 	ldr	r3, [fp, #-8]
80023388:	e593300c 	ldr	r3, [r3, #12]
8002338c:	e3832001 	orr	r2, r3, #1
80023390:	e51b3008 	ldr	r3, [fp, #-8]
80023394:	e583200c 	str	r2, [r3, #12]
80023398:	e59f0060 	ldr	r0, [pc, #96]	@ 80023400 <iput+0xe4>
8002339c:	eb000b36 	bl	8002607c <release>
800233a0:	e51b0008 	ldr	r0, [fp, #-8]
800233a4:	eb00007f 	bl	800235a8 <itrunc>
800233a8:	e51b3008 	ldr	r3, [fp, #-8]
800233ac:	e3a02000 	mov	r2, #0
800233b0:	e1c321b0 	strh	r2, [r3, #16]
800233b4:	e51b0008 	ldr	r0, [fp, #-8]
800233b8:	ebfffeb7 	bl	80022e9c <iupdate>
800233bc:	e59f003c 	ldr	r0, [pc, #60]	@ 80023400 <iput+0xe4>
800233c0:	eb000b22 	bl	80026050 <acquire>
800233c4:	e51b3008 	ldr	r3, [fp, #-8]
800233c8:	e3a02000 	mov	r2, #0
800233cc:	e583200c 	str	r2, [r3, #12]
800233d0:	e51b0008 	ldr	r0, [fp, #-8]
800233d4:	eb000a0f 	bl	80025c18 <wakeup>
800233d8:	e51b3008 	ldr	r3, [fp, #-8]
800233dc:	e5933008 	ldr	r3, [r3, #8]
800233e0:	e2432001 	sub	r2, r3, #1
800233e4:	e51b3008 	ldr	r3, [fp, #-8]
800233e8:	e5832008 	str	r2, [r3, #8]
800233ec:	e59f000c 	ldr	r0, [pc, #12]	@ 80023400 <iput+0xe4>
800233f0:	eb000b21 	bl	8002607c <release>
800233f4:	e1a00000 	nop			@ (mov r0, r0)
800233f8:	e24bd004 	sub	sp, fp, #4
800233fc:	e8bd8800 	pop	{fp, pc}
80023400:	800ac4d4 	.word	0x800ac4d4
80023404:	800295a8 	.word	0x800295a8

80023408 <iunlockput>:
80023408:	e92d4800 	push	{fp, lr}
8002340c:	e28db004 	add	fp, sp, #4
80023410:	e24dd008 	sub	sp, sp, #8
80023414:	e50b0008 	str	r0, [fp, #-8]
80023418:	e51b0008 	ldr	r0, [fp, #-8]
8002341c:	ebffff9c 	bl	80023294 <iunlock>
80023420:	e51b0008 	ldr	r0, [fp, #-8]
80023424:	ebffffbc 	bl	8002331c <iput>
80023428:	e1a00000 	nop			@ (mov r0, r0)
8002342c:	e24bd004 	sub	sp, fp, #4
80023430:	e8bd8800 	pop	{fp, pc}

80023434 <bmap>:
80023434:	e92d4800 	push	{fp, lr}
80023438:	e28db004 	add	fp, sp, #4
8002343c:	e24dd018 	sub	sp, sp, #24
80023440:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80023444:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80023448:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002344c:	e353000b 	cmp	r3, #11
80023450:	8a000017 	bhi	800234b4 <bmap+0x80>
80023454:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023458:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002345c:	e2833006 	add	r3, r3, #6
80023460:	e1a03103 	lsl	r3, r3, #2
80023464:	e0823003 	add	r3, r2, r3
80023468:	e5933004 	ldr	r3, [r3, #4]
8002346c:	e50b3008 	str	r3, [fp, #-8]
80023470:	e51b3008 	ldr	r3, [fp, #-8]
80023474:	e3530000 	cmp	r3, #0
80023478:	1a00000b 	bne	800234ac <bmap+0x78>
8002347c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023480:	e5933000 	ldr	r3, [r3]
80023484:	e1a00003 	mov	r0, r3
80023488:	ebfffd7e 	bl	80022a88 <balloc>
8002348c:	e50b0008 	str	r0, [fp, #-8]
80023490:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023494:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80023498:	e2833006 	add	r3, r3, #6
8002349c:	e1a03103 	lsl	r3, r3, #2
800234a0:	e0823003 	add	r3, r2, r3
800234a4:	e51b2008 	ldr	r2, [fp, #-8]
800234a8:	e5832004 	str	r2, [r3, #4]
800234ac:	e51b3008 	ldr	r3, [fp, #-8]
800234b0:	ea000038 	b	80023598 <bmap+0x164>
800234b4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800234b8:	e243300c 	sub	r3, r3, #12
800234bc:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
800234c0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800234c4:	e353007f 	cmp	r3, #127	@ 0x7f
800234c8:	8a000030 	bhi	80023590 <bmap+0x15c>
800234cc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800234d0:	e593304c 	ldr	r3, [r3, #76]	@ 0x4c
800234d4:	e50b3008 	str	r3, [fp, #-8]
800234d8:	e51b3008 	ldr	r3, [fp, #-8]
800234dc:	e3530000 	cmp	r3, #0
800234e0:	1a000007 	bne	80023504 <bmap+0xd0>
800234e4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800234e8:	e5933000 	ldr	r3, [r3]
800234ec:	e1a00003 	mov	r0, r3
800234f0:	ebfffd64 	bl	80022a88 <balloc>
800234f4:	e50b0008 	str	r0, [fp, #-8]
800234f8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800234fc:	e51b2008 	ldr	r2, [fp, #-8]
80023500:	e583204c 	str	r2, [r3, #76]	@ 0x4c
80023504:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023508:	e5933000 	ldr	r3, [r3]
8002350c:	e51b1008 	ldr	r1, [fp, #-8]
80023510:	e1a00003 	mov	r0, r3
80023514:	ebfff57e 	bl	80020b14 <bread>
80023518:	e50b000c 	str	r0, [fp, #-12]
8002351c:	e51b300c 	ldr	r3, [fp, #-12]
80023520:	e2833018 	add	r3, r3, #24
80023524:	e50b3010 	str	r3, [fp, #-16]
80023528:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002352c:	e1a03103 	lsl	r3, r3, #2
80023530:	e51b2010 	ldr	r2, [fp, #-16]
80023534:	e0823003 	add	r3, r2, r3
80023538:	e5933000 	ldr	r3, [r3]
8002353c:	e50b3008 	str	r3, [fp, #-8]
80023540:	e51b3008 	ldr	r3, [fp, #-8]
80023544:	e3530000 	cmp	r3, #0
80023548:	1a00000c 	bne	80023580 <bmap+0x14c>
8002354c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023550:	e5933000 	ldr	r3, [r3]
80023554:	e1a00003 	mov	r0, r3
80023558:	ebfffd4a 	bl	80022a88 <balloc>
8002355c:	e50b0008 	str	r0, [fp, #-8]
80023560:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80023564:	e1a03103 	lsl	r3, r3, #2
80023568:	e51b2010 	ldr	r2, [fp, #-16]
8002356c:	e0823003 	add	r3, r2, r3
80023570:	e51b2008 	ldr	r2, [fp, #-8]
80023574:	e5832000 	str	r2, [r3]
80023578:	e51b000c 	ldr	r0, [fp, #-12]
8002357c:	eb0003b8 	bl	80024464 <log_write>
80023580:	e51b000c 	ldr	r0, [fp, #-12]
80023584:	ebfff58c 	bl	80020bbc <brelse>
80023588:	e51b3008 	ldr	r3, [fp, #-8]
8002358c:	ea000001 	b	80023598 <bmap+0x164>
80023590:	e59f000c 	ldr	r0, [pc, #12]	@ 800235a4 <bmap+0x170>
80023594:	ebfff948 	bl	80021abc <panic>
80023598:	e1a00003 	mov	r0, r3
8002359c:	e24bd004 	sub	sp, fp, #4
800235a0:	e8bd8800 	pop	{fp, pc}
800235a4:	800295b4 	.word	0x800295b4

800235a8 <itrunc>:
800235a8:	e92d4800 	push	{fp, lr}
800235ac:	e28db004 	add	fp, sp, #4
800235b0:	e24dd018 	sub	sp, sp, #24
800235b4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
800235b8:	e3a03000 	mov	r3, #0
800235bc:	e50b3008 	str	r3, [fp, #-8]
800235c0:	ea00001c 	b	80023638 <itrunc+0x90>
800235c4:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
800235c8:	e51b3008 	ldr	r3, [fp, #-8]
800235cc:	e2833006 	add	r3, r3, #6
800235d0:	e1a03103 	lsl	r3, r3, #2
800235d4:	e0823003 	add	r3, r2, r3
800235d8:	e5933004 	ldr	r3, [r3, #4]
800235dc:	e3530000 	cmp	r3, #0
800235e0:	0a000011 	beq	8002362c <itrunc+0x84>
800235e4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800235e8:	e5933000 	ldr	r3, [r3]
800235ec:	e1a00003 	mov	r0, r3
800235f0:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
800235f4:	e51b3008 	ldr	r3, [fp, #-8]
800235f8:	e2833006 	add	r3, r3, #6
800235fc:	e1a03103 	lsl	r3, r3, #2
80023600:	e0823003 	add	r3, r2, r3
80023604:	e5933004 	ldr	r3, [r3, #4]
80023608:	e1a01003 	mov	r1, r3
8002360c:	ebfffd8f 	bl	80022c50 <bfree>
80023610:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023614:	e51b3008 	ldr	r3, [fp, #-8]
80023618:	e2833006 	add	r3, r3, #6
8002361c:	e1a03103 	lsl	r3, r3, #2
80023620:	e0823003 	add	r3, r2, r3
80023624:	e3a02000 	mov	r2, #0
80023628:	e5832004 	str	r2, [r3, #4]
8002362c:	e51b3008 	ldr	r3, [fp, #-8]
80023630:	e2833001 	add	r3, r3, #1
80023634:	e50b3008 	str	r3, [fp, #-8]
80023638:	e51b3008 	ldr	r3, [fp, #-8]
8002363c:	e353000b 	cmp	r3, #11
80023640:	daffffdf 	ble	800235c4 <itrunc+0x1c>
80023644:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023648:	e593304c 	ldr	r3, [r3, #76]	@ 0x4c
8002364c:	e3530000 	cmp	r3, #0
80023650:	0a000031 	beq	8002371c <itrunc+0x174>
80023654:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023658:	e5932000 	ldr	r2, [r3]
8002365c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023660:	e593304c 	ldr	r3, [r3, #76]	@ 0x4c
80023664:	e1a01003 	mov	r1, r3
80023668:	e1a00002 	mov	r0, r2
8002366c:	ebfff528 	bl	80020b14 <bread>
80023670:	e50b0010 	str	r0, [fp, #-16]
80023674:	e51b3010 	ldr	r3, [fp, #-16]
80023678:	e2833018 	add	r3, r3, #24
8002367c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80023680:	e3a03000 	mov	r3, #0
80023684:	e50b300c 	str	r3, [fp, #-12]
80023688:	ea000013 	b	800236dc <itrunc+0x134>
8002368c:	e51b300c 	ldr	r3, [fp, #-12]
80023690:	e1a03103 	lsl	r3, r3, #2
80023694:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80023698:	e0823003 	add	r3, r2, r3
8002369c:	e5933000 	ldr	r3, [r3]
800236a0:	e3530000 	cmp	r3, #0
800236a4:	0a000009 	beq	800236d0 <itrunc+0x128>
800236a8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800236ac:	e5933000 	ldr	r3, [r3]
800236b0:	e1a00003 	mov	r0, r3
800236b4:	e51b300c 	ldr	r3, [fp, #-12]
800236b8:	e1a03103 	lsl	r3, r3, #2
800236bc:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800236c0:	e0823003 	add	r3, r2, r3
800236c4:	e5933000 	ldr	r3, [r3]
800236c8:	e1a01003 	mov	r1, r3
800236cc:	ebfffd5f 	bl	80022c50 <bfree>
800236d0:	e51b300c 	ldr	r3, [fp, #-12]
800236d4:	e2833001 	add	r3, r3, #1
800236d8:	e50b300c 	str	r3, [fp, #-12]
800236dc:	e51b300c 	ldr	r3, [fp, #-12]
800236e0:	e353007f 	cmp	r3, #127	@ 0x7f
800236e4:	9affffe8 	bls	8002368c <itrunc+0xe4>
800236e8:	e51b0010 	ldr	r0, [fp, #-16]
800236ec:	ebfff532 	bl	80020bbc <brelse>
800236f0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800236f4:	e5933000 	ldr	r3, [r3]
800236f8:	e1a02003 	mov	r2, r3
800236fc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023700:	e593304c 	ldr	r3, [r3, #76]	@ 0x4c
80023704:	e1a01003 	mov	r1, r3
80023708:	e1a00002 	mov	r0, r2
8002370c:	ebfffd4f 	bl	80022c50 <bfree>
80023710:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023714:	e3a02000 	mov	r2, #0
80023718:	e583204c 	str	r2, [r3, #76]	@ 0x4c
8002371c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023720:	e3a02000 	mov	r2, #0
80023724:	e5832018 	str	r2, [r3, #24]
80023728:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
8002372c:	ebfffdda 	bl	80022e9c <iupdate>
80023730:	e1a00000 	nop			@ (mov r0, r0)
80023734:	e24bd004 	sub	sp, fp, #4
80023738:	e8bd8800 	pop	{fp, pc}

8002373c <stati>:
8002373c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80023740:	e28db000 	add	fp, sp, #0
80023744:	e24dd00c 	sub	sp, sp, #12
80023748:	e50b0008 	str	r0, [fp, #-8]
8002374c:	e50b100c 	str	r1, [fp, #-12]
80023750:	e51b3008 	ldr	r3, [fp, #-8]
80023754:	e5933000 	ldr	r3, [r3]
80023758:	e1a02003 	mov	r2, r3
8002375c:	e51b300c 	ldr	r3, [fp, #-12]
80023760:	e5832004 	str	r2, [r3, #4]
80023764:	e51b3008 	ldr	r3, [fp, #-8]
80023768:	e5932004 	ldr	r2, [r3, #4]
8002376c:	e51b300c 	ldr	r3, [fp, #-12]
80023770:	e5832008 	str	r2, [r3, #8]
80023774:	e51b3008 	ldr	r3, [fp, #-8]
80023778:	e1d321f0 	ldrsh	r2, [r3, #16]
8002377c:	e51b300c 	ldr	r3, [fp, #-12]
80023780:	e1c320b0 	strh	r2, [r3]
80023784:	e51b3008 	ldr	r3, [fp, #-8]
80023788:	e1d321f6 	ldrsh	r2, [r3, #22]
8002378c:	e51b300c 	ldr	r3, [fp, #-12]
80023790:	e1c320bc 	strh	r2, [r3, #12]
80023794:	e51b3008 	ldr	r3, [fp, #-8]
80023798:	e5932018 	ldr	r2, [r3, #24]
8002379c:	e51b300c 	ldr	r3, [fp, #-12]
800237a0:	e5832010 	str	r2, [r3, #16]
800237a4:	e1a00000 	nop			@ (mov r0, r0)
800237a8:	e28bd000 	add	sp, fp, #0
800237ac:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800237b0:	e12fff1e 	bx	lr

800237b4 <readi>:
800237b4:	e92d4810 	push	{r4, fp, lr}
800237b8:	e28db008 	add	fp, sp, #8
800237bc:	e24dd024 	sub	sp, sp, #36	@ 0x24
800237c0:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
800237c4:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
800237c8:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
800237cc:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800237d0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800237d4:	e1d331f0 	ldrsh	r3, [r3, #16]
800237d8:	e3530003 	cmp	r3, #3
800237dc:	1a00001b 	bne	80023850 <readi+0x9c>
800237e0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800237e4:	e1d331f2 	ldrsh	r3, [r3, #18]
800237e8:	e3530000 	cmp	r3, #0
800237ec:	ba00000a 	blt	8002381c <readi+0x68>
800237f0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800237f4:	e1d331f2 	ldrsh	r3, [r3, #18]
800237f8:	e3530009 	cmp	r3, #9
800237fc:	ca000006 	bgt	8002381c <readi+0x68>
80023800:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023804:	e1d331f2 	ldrsh	r3, [r3, #18]
80023808:	e1a02003 	mov	r2, r3
8002380c:	e59f3188 	ldr	r3, [pc, #392]	@ 8002399c <readi+0x1e8>
80023810:	e7933182 	ldr	r3, [r3, r2, lsl #3]
80023814:	e3530000 	cmp	r3, #0
80023818:	1a000001 	bne	80023824 <readi+0x70>
8002381c:	e3e03000 	mvn	r3, #0
80023820:	ea00005a 	b	80023990 <readi+0x1dc>
80023824:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023828:	e1d331f2 	ldrsh	r3, [r3, #18]
8002382c:	e1a02003 	mov	r2, r3
80023830:	e59f3164 	ldr	r3, [pc, #356]	@ 8002399c <readi+0x1e8>
80023834:	e7933182 	ldr	r3, [r3, r2, lsl #3]
80023838:	e51b202c 	ldr	r2, [fp, #-44]	@ 0xffffffd4
8002383c:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023840:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023844:	e12fff33 	blx	r3
80023848:	e1a03000 	mov	r3, r0
8002384c:	ea00004f 	b	80023990 <readi+0x1dc>
80023850:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023854:	e5933018 	ldr	r3, [r3, #24]
80023858:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
8002385c:	e1520003 	cmp	r2, r3
80023860:	8a000005 	bhi	8002387c <readi+0xc8>
80023864:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023868:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
8002386c:	e0823003 	add	r3, r2, r3
80023870:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023874:	e1520003 	cmp	r2, r3
80023878:	9a000001 	bls	80023884 <readi+0xd0>
8002387c:	e3e03000 	mvn	r3, #0
80023880:	ea000042 	b	80023990 <readi+0x1dc>
80023884:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023888:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
8002388c:	e0822003 	add	r2, r2, r3
80023890:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023894:	e5933018 	ldr	r3, [r3, #24]
80023898:	e1520003 	cmp	r2, r3
8002389c:	9a000004 	bls	800238b4 <readi+0x100>
800238a0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800238a4:	e5932018 	ldr	r2, [r3, #24]
800238a8:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800238ac:	e0423003 	sub	r3, r2, r3
800238b0:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800238b4:	e3a03000 	mov	r3, #0
800238b8:	e50b3010 	str	r3, [fp, #-16]
800238bc:	ea00002e 	b	8002397c <readi+0x1c8>
800238c0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800238c4:	e5934000 	ldr	r4, [r3]
800238c8:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800238cc:	e1a034a3 	lsr	r3, r3, #9
800238d0:	e1a01003 	mov	r1, r3
800238d4:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
800238d8:	ebfffed5 	bl	80023434 <bmap>
800238dc:	e1a03000 	mov	r3, r0
800238e0:	e1a01003 	mov	r1, r3
800238e4:	e1a00004 	mov	r0, r4
800238e8:	ebfff489 	bl	80020b14 <bread>
800238ec:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
800238f0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
800238f4:	e1a03b83 	lsl	r3, r3, #23
800238f8:	e1a03ba3 	lsr	r3, r3, #23
800238fc:	e2632c02 	rsb	r2, r3, #512	@ 0x200
80023900:	e51b102c 	ldr	r1, [fp, #-44]	@ 0xffffffd4
80023904:	e51b3010 	ldr	r3, [fp, #-16]
80023908:	e0413003 	sub	r3, r1, r3
8002390c:	e1520003 	cmp	r2, r3
80023910:	31a03002 	movcc	r3, r2
80023914:	21a03003 	movcs	r3, r3
80023918:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
8002391c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80023920:	e2832018 	add	r2, r3, #24
80023924:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023928:	e1a03b83 	lsl	r3, r3, #23
8002392c:	e1a03ba3 	lsr	r3, r3, #23
80023930:	e0823003 	add	r3, r2, r3
80023934:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023938:	e1a01003 	mov	r1, r3
8002393c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
80023940:	ebfff220 	bl	800201c8 <memmove>
80023944:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023948:	ebfff49b 	bl	80020bbc <brelse>
8002394c:	e51b2010 	ldr	r2, [fp, #-16]
80023950:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023954:	e0823003 	add	r3, r2, r3
80023958:	e50b3010 	str	r3, [fp, #-16]
8002395c:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023960:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023964:	e0823003 	add	r3, r2, r3
80023968:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
8002396c:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80023970:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023974:	e0823003 	add	r3, r2, r3
80023978:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
8002397c:	e51b2010 	ldr	r2, [fp, #-16]
80023980:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023984:	e1520003 	cmp	r2, r3
80023988:	3affffcc 	bcc	800238c0 <readi+0x10c>
8002398c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023990:	e1a00003 	mov	r0, r3
80023994:	e24bd008 	sub	sp, fp, #8
80023998:	e8bd8810 	pop	{r4, fp, pc}
8002399c:	800abaf0 	.word	0x800abaf0

800239a0 <writei>:
800239a0:	e92d4810 	push	{r4, fp, lr}
800239a4:	e28db008 	add	fp, sp, #8
800239a8:	e24dd024 	sub	sp, sp, #36	@ 0x24
800239ac:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
800239b0:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
800239b4:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
800239b8:	e50b302c 	str	r3, [fp, #-44]	@ 0xffffffd4
800239bc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800239c0:	e1d331f0 	ldrsh	r3, [r3, #16]
800239c4:	e3530003 	cmp	r3, #3
800239c8:	1a00001d 	bne	80023a44 <writei+0xa4>
800239cc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800239d0:	e1d331f2 	ldrsh	r3, [r3, #18]
800239d4:	e3530000 	cmp	r3, #0
800239d8:	ba00000b 	blt	80023a0c <writei+0x6c>
800239dc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800239e0:	e1d331f2 	ldrsh	r3, [r3, #18]
800239e4:	e3530009 	cmp	r3, #9
800239e8:	ca000007 	bgt	80023a0c <writei+0x6c>
800239ec:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800239f0:	e1d331f2 	ldrsh	r3, [r3, #18]
800239f4:	e59f21bc 	ldr	r2, [pc, #444]	@ 80023bb8 <writei+0x218>
800239f8:	e1a03183 	lsl	r3, r3, #3
800239fc:	e0823003 	add	r3, r2, r3
80023a00:	e5933004 	ldr	r3, [r3, #4]
80023a04:	e3530000 	cmp	r3, #0
80023a08:	1a000001 	bne	80023a14 <writei+0x74>
80023a0c:	e3e03000 	mvn	r3, #0
80023a10:	ea000065 	b	80023bac <writei+0x20c>
80023a14:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023a18:	e1d331f2 	ldrsh	r3, [r3, #18]
80023a1c:	e59f2194 	ldr	r2, [pc, #404]	@ 80023bb8 <writei+0x218>
80023a20:	e1a03183 	lsl	r3, r3, #3
80023a24:	e0823003 	add	r3, r2, r3
80023a28:	e5933004 	ldr	r3, [r3, #4]
80023a2c:	e51b202c 	ldr	r2, [fp, #-44]	@ 0xffffffd4
80023a30:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023a34:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023a38:	e12fff33 	blx	r3
80023a3c:	e1a03000 	mov	r3, r0
80023a40:	ea000059 	b	80023bac <writei+0x20c>
80023a44:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023a48:	e5933018 	ldr	r3, [r3, #24]
80023a4c:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023a50:	e1520003 	cmp	r2, r3
80023a54:	8a000005 	bhi	80023a70 <writei+0xd0>
80023a58:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023a5c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023a60:	e0823003 	add	r3, r2, r3
80023a64:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023a68:	e1520003 	cmp	r2, r3
80023a6c:	9a000001 	bls	80023a78 <writei+0xd8>
80023a70:	e3e03000 	mvn	r3, #0
80023a74:	ea00004c 	b	80023bac <writei+0x20c>
80023a78:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023a7c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023a80:	e0823003 	add	r3, r2, r3
80023a84:	e3530b46 	cmp	r3, #71680	@ 0x11800
80023a88:	9a000001 	bls	80023a94 <writei+0xf4>
80023a8c:	e3e03000 	mvn	r3, #0
80023a90:	ea000045 	b	80023bac <writei+0x20c>
80023a94:	e3a03000 	mov	r3, #0
80023a98:	e50b3010 	str	r3, [fp, #-16]
80023a9c:	ea000030 	b	80023b64 <writei+0x1c4>
80023aa0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023aa4:	e5934000 	ldr	r4, [r3]
80023aa8:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023aac:	e1a034a3 	lsr	r3, r3, #9
80023ab0:	e1a01003 	mov	r1, r3
80023ab4:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023ab8:	ebfffe5d 	bl	80023434 <bmap>
80023abc:	e1a03000 	mov	r3, r0
80023ac0:	e1a01003 	mov	r1, r3
80023ac4:	e1a00004 	mov	r0, r4
80023ac8:	ebfff411 	bl	80020b14 <bread>
80023acc:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80023ad0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023ad4:	e1a03b83 	lsl	r3, r3, #23
80023ad8:	e1a03ba3 	lsr	r3, r3, #23
80023adc:	e2632c02 	rsb	r2, r3, #512	@ 0x200
80023ae0:	e51b102c 	ldr	r1, [fp, #-44]	@ 0xffffffd4
80023ae4:	e51b3010 	ldr	r3, [fp, #-16]
80023ae8:	e0413003 	sub	r3, r1, r3
80023aec:	e1520003 	cmp	r2, r3
80023af0:	31a03002 	movcc	r3, r2
80023af4:	21a03003 	movcs	r3, r3
80023af8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
80023afc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80023b00:	e2832018 	add	r2, r3, #24
80023b04:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023b08:	e1a03b83 	lsl	r3, r3, #23
80023b0c:	e1a03ba3 	lsr	r3, r3, #23
80023b10:	e0823003 	add	r3, r2, r3
80023b14:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
80023b18:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023b1c:	e1a00003 	mov	r0, r3
80023b20:	ebfff1a8 	bl	800201c8 <memmove>
80023b24:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023b28:	eb00024d 	bl	80024464 <log_write>
80023b2c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023b30:	ebfff421 	bl	80020bbc <brelse>
80023b34:	e51b2010 	ldr	r2, [fp, #-16]
80023b38:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023b3c:	e0823003 	add	r3, r2, r3
80023b40:	e50b3010 	str	r3, [fp, #-16]
80023b44:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023b48:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023b4c:	e0823003 	add	r3, r2, r3
80023b50:	e50b3028 	str	r3, [fp, #-40]	@ 0xffffffd8
80023b54:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80023b58:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80023b5c:	e0823003 	add	r3, r2, r3
80023b60:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80023b64:	e51b2010 	ldr	r2, [fp, #-16]
80023b68:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023b6c:	e1520003 	cmp	r2, r3
80023b70:	3affffca 	bcc	80023aa0 <writei+0x100>
80023b74:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023b78:	e3530000 	cmp	r3, #0
80023b7c:	0a000009 	beq	80023ba8 <writei+0x208>
80023b80:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023b84:	e5933018 	ldr	r3, [r3, #24]
80023b88:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023b8c:	e1520003 	cmp	r2, r3
80023b90:	9a000004 	bls	80023ba8 <writei+0x208>
80023b94:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023b98:	e51b2028 	ldr	r2, [fp, #-40]	@ 0xffffffd8
80023b9c:	e5832018 	str	r2, [r3, #24]
80023ba0:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023ba4:	ebfffcbc 	bl	80022e9c <iupdate>
80023ba8:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80023bac:	e1a00003 	mov	r0, r3
80023bb0:	e24bd008 	sub	sp, fp, #8
80023bb4:	e8bd8810 	pop	{r4, fp, pc}
80023bb8:	800abaf0 	.word	0x800abaf0

80023bbc <namecmp>:
80023bbc:	e92d4800 	push	{fp, lr}
80023bc0:	e28db004 	add	fp, sp, #4
80023bc4:	e24dd008 	sub	sp, sp, #8
80023bc8:	e50b0008 	str	r0, [fp, #-8]
80023bcc:	e50b100c 	str	r1, [fp, #-12]
80023bd0:	e3a0200e 	mov	r2, #14
80023bd4:	e51b100c 	ldr	r1, [fp, #-12]
80023bd8:	e51b0008 	ldr	r0, [fp, #-8]
80023bdc:	ebfff1c6 	bl	800202fc <strncmp>
80023be0:	e1a03000 	mov	r3, r0
80023be4:	e1a00003 	mov	r0, r3
80023be8:	e24bd004 	sub	sp, fp, #4
80023bec:	e8bd8800 	pop	{fp, pc}

80023bf0 <dirlookup>:
80023bf0:	e92d4800 	push	{fp, lr}
80023bf4:	e28db004 	add	fp, sp, #4
80023bf8:	e24dd028 	sub	sp, sp, #40	@ 0x28
80023bfc:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80023c00:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
80023c04:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
80023c08:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023c0c:	e1d331f0 	ldrsh	r3, [r3, #16]
80023c10:	e3530001 	cmp	r3, #1
80023c14:	0a000001 	beq	80023c20 <dirlookup+0x30>
80023c18:	e59f00d0 	ldr	r0, [pc, #208]	@ 80023cf0 <dirlookup+0x100>
80023c1c:	ebfff7a6 	bl	80021abc <panic>
80023c20:	e3a03000 	mov	r3, #0
80023c24:	e50b3008 	str	r3, [fp, #-8]
80023c28:	ea000027 	b	80023ccc <dirlookup+0xdc>
80023c2c:	e24b101c 	sub	r1, fp, #28
80023c30:	e3a03010 	mov	r3, #16
80023c34:	e51b2008 	ldr	r2, [fp, #-8]
80023c38:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023c3c:	ebfffedc 	bl	800237b4 <readi>
80023c40:	e1a03000 	mov	r3, r0
80023c44:	e3530010 	cmp	r3, #16
80023c48:	0a000001 	beq	80023c54 <dirlookup+0x64>
80023c4c:	e59f00a0 	ldr	r0, [pc, #160]	@ 80023cf4 <dirlookup+0x104>
80023c50:	ebfff799 	bl	80021abc <panic>
80023c54:	e15b31bc 	ldrh	r3, [fp, #-28]	@ 0xffffffe4
80023c58:	e3530000 	cmp	r3, #0
80023c5c:	0a000016 	beq	80023cbc <dirlookup+0xcc>
80023c60:	e24b301c 	sub	r3, fp, #28
80023c64:	e2833002 	add	r3, r3, #2
80023c68:	e1a01003 	mov	r1, r3
80023c6c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
80023c70:	ebffffd1 	bl	80023bbc <namecmp>
80023c74:	e1a03000 	mov	r3, r0
80023c78:	e3530000 	cmp	r3, #0
80023c7c:	1a00000f 	bne	80023cc0 <dirlookup+0xd0>
80023c80:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023c84:	e3530000 	cmp	r3, #0
80023c88:	0a000002 	beq	80023c98 <dirlookup+0xa8>
80023c8c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023c90:	e51b2008 	ldr	r2, [fp, #-8]
80023c94:	e5832000 	str	r2, [r3]
80023c98:	e15b31bc 	ldrh	r3, [fp, #-28]	@ 0xffffffe4
80023c9c:	e50b300c 	str	r3, [fp, #-12]
80023ca0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023ca4:	e5933000 	ldr	r3, [r3]
80023ca8:	e51b100c 	ldr	r1, [fp, #-12]
80023cac:	e1a00003 	mov	r0, r3
80023cb0:	ebfffcb1 	bl	80022f7c <iget>
80023cb4:	e1a03000 	mov	r3, r0
80023cb8:	ea000009 	b	80023ce4 <dirlookup+0xf4>
80023cbc:	e1a00000 	nop			@ (mov r0, r0)
80023cc0:	e51b3008 	ldr	r3, [fp, #-8]
80023cc4:	e2833010 	add	r3, r3, #16
80023cc8:	e50b3008 	str	r3, [fp, #-8]
80023ccc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023cd0:	e5933018 	ldr	r3, [r3, #24]
80023cd4:	e51b2008 	ldr	r2, [fp, #-8]
80023cd8:	e1520003 	cmp	r2, r3
80023cdc:	3affffd2 	bcc	80023c2c <dirlookup+0x3c>
80023ce0:	e3a03000 	mov	r3, #0
80023ce4:	e1a00003 	mov	r0, r3
80023ce8:	e24bd004 	sub	sp, fp, #4
80023cec:	e8bd8800 	pop	{fp, pc}
80023cf0:	800295c8 	.word	0x800295c8
80023cf4:	800295dc 	.word	0x800295dc

80023cf8 <dirlink>:
80023cf8:	e92d4800 	push	{fp, lr}
80023cfc:	e28db004 	add	fp, sp, #4
80023d00:	e24dd028 	sub	sp, sp, #40	@ 0x28
80023d04:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
80023d08:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
80023d0c:	e50b2028 	str	r2, [fp, #-40]	@ 0xffffffd8
80023d10:	e3a02000 	mov	r2, #0
80023d14:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023d18:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023d1c:	ebffffb3 	bl	80023bf0 <dirlookup>
80023d20:	e50b000c 	str	r0, [fp, #-12]
80023d24:	e51b300c 	ldr	r3, [fp, #-12]
80023d28:	e3530000 	cmp	r3, #0
80023d2c:	0a000003 	beq	80023d40 <dirlink+0x48>
80023d30:	e51b000c 	ldr	r0, [fp, #-12]
80023d34:	ebfffd78 	bl	8002331c <iput>
80023d38:	e3e03000 	mvn	r3, #0
80023d3c:	ea00002d 	b	80023df8 <dirlink+0x100>
80023d40:	e3a03000 	mov	r3, #0
80023d44:	e50b3008 	str	r3, [fp, #-8]
80023d48:	ea00000f 	b	80023d8c <dirlink+0x94>
80023d4c:	e51b2008 	ldr	r2, [fp, #-8]
80023d50:	e24b101c 	sub	r1, fp, #28
80023d54:	e3a03010 	mov	r3, #16
80023d58:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023d5c:	ebfffe94 	bl	800237b4 <readi>
80023d60:	e1a03000 	mov	r3, r0
80023d64:	e3530010 	cmp	r3, #16
80023d68:	0a000001 	beq	80023d74 <dirlink+0x7c>
80023d6c:	e59f0090 	ldr	r0, [pc, #144]	@ 80023e04 <dirlink+0x10c>
80023d70:	ebfff751 	bl	80021abc <panic>
80023d74:	e15b31bc 	ldrh	r3, [fp, #-28]	@ 0xffffffe4
80023d78:	e3530000 	cmp	r3, #0
80023d7c:	0a000008 	beq	80023da4 <dirlink+0xac>
80023d80:	e51b3008 	ldr	r3, [fp, #-8]
80023d84:	e2833010 	add	r3, r3, #16
80023d88:	e50b3008 	str	r3, [fp, #-8]
80023d8c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80023d90:	e5932018 	ldr	r2, [r3, #24]
80023d94:	e51b3008 	ldr	r3, [fp, #-8]
80023d98:	e1520003 	cmp	r2, r3
80023d9c:	8affffea 	bhi	80023d4c <dirlink+0x54>
80023da0:	ea000000 	b	80023da8 <dirlink+0xb0>
80023da4:	e1a00000 	nop			@ (mov r0, r0)
80023da8:	e24b301c 	sub	r3, fp, #28
80023dac:	e2833002 	add	r3, r3, #2
80023db0:	e3a0200e 	mov	r2, #14
80023db4:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
80023db8:	e1a00003 	mov	r0, r3
80023dbc:	ebfff17a 	bl	800203ac <strncpy>
80023dc0:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
80023dc4:	e6ff3073 	uxth	r3, r3
80023dc8:	e14b31bc 	strh	r3, [fp, #-28]	@ 0xffffffe4
80023dcc:	e51b2008 	ldr	r2, [fp, #-8]
80023dd0:	e24b101c 	sub	r1, fp, #28
80023dd4:	e3a03010 	mov	r3, #16
80023dd8:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80023ddc:	ebfffeef 	bl	800239a0 <writei>
80023de0:	e1a03000 	mov	r3, r0
80023de4:	e3530010 	cmp	r3, #16
80023de8:	0a000001 	beq	80023df4 <dirlink+0xfc>
80023dec:	e59f0014 	ldr	r0, [pc, #20]	@ 80023e08 <dirlink+0x110>
80023df0:	ebfff731 	bl	80021abc <panic>
80023df4:	e3a03000 	mov	r3, #0
80023df8:	e1a00003 	mov	r0, r3
80023dfc:	e24bd004 	sub	sp, fp, #4
80023e00:	e8bd8800 	pop	{fp, pc}
80023e04:	800295dc 	.word	0x800295dc
80023e08:	800295ec 	.word	0x800295ec

80023e0c <skipelem>:
80023e0c:	e92d4800 	push	{fp, lr}
80023e10:	e28db004 	add	fp, sp, #4
80023e14:	e24dd010 	sub	sp, sp, #16
80023e18:	e50b0010 	str	r0, [fp, #-16]
80023e1c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80023e20:	ea000002 	b	80023e30 <skipelem+0x24>
80023e24:	e51b3010 	ldr	r3, [fp, #-16]
80023e28:	e2833001 	add	r3, r3, #1
80023e2c:	e50b3010 	str	r3, [fp, #-16]
80023e30:	e51b3010 	ldr	r3, [fp, #-16]
80023e34:	e5d33000 	ldrb	r3, [r3]
80023e38:	e353002f 	cmp	r3, #47	@ 0x2f
80023e3c:	0afffff8 	beq	80023e24 <skipelem+0x18>
80023e40:	e51b3010 	ldr	r3, [fp, #-16]
80023e44:	e5d33000 	ldrb	r3, [r3]
80023e48:	e3530000 	cmp	r3, #0
80023e4c:	1a000001 	bne	80023e58 <skipelem+0x4c>
80023e50:	e3a03000 	mov	r3, #0
80023e54:	ea00002c 	b	80023f0c <skipelem+0x100>
80023e58:	e51b3010 	ldr	r3, [fp, #-16]
80023e5c:	e50b3008 	str	r3, [fp, #-8]
80023e60:	ea000002 	b	80023e70 <skipelem+0x64>
80023e64:	e51b3010 	ldr	r3, [fp, #-16]
80023e68:	e2833001 	add	r3, r3, #1
80023e6c:	e50b3010 	str	r3, [fp, #-16]
80023e70:	e51b3010 	ldr	r3, [fp, #-16]
80023e74:	e5d33000 	ldrb	r3, [r3]
80023e78:	e353002f 	cmp	r3, #47	@ 0x2f
80023e7c:	0a000003 	beq	80023e90 <skipelem+0x84>
80023e80:	e51b3010 	ldr	r3, [fp, #-16]
80023e84:	e5d33000 	ldrb	r3, [r3]
80023e88:	e3530000 	cmp	r3, #0
80023e8c:	1afffff4 	bne	80023e64 <skipelem+0x58>
80023e90:	e51b2010 	ldr	r2, [fp, #-16]
80023e94:	e51b3008 	ldr	r3, [fp, #-8]
80023e98:	e0423003 	sub	r3, r2, r3
80023e9c:	e50b300c 	str	r3, [fp, #-12]
80023ea0:	e51b300c 	ldr	r3, [fp, #-12]
80023ea4:	e353000d 	cmp	r3, #13
80023ea8:	da000004 	ble	80023ec0 <skipelem+0xb4>
80023eac:	e3a0200e 	mov	r2, #14
80023eb0:	e51b1008 	ldr	r1, [fp, #-8]
80023eb4:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023eb8:	ebfff0c2 	bl	800201c8 <memmove>
80023ebc:	ea00000d 	b	80023ef8 <skipelem+0xec>
80023ec0:	e51b300c 	ldr	r3, [fp, #-12]
80023ec4:	e1a02003 	mov	r2, r3
80023ec8:	e51b1008 	ldr	r1, [fp, #-8]
80023ecc:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80023ed0:	ebfff0bc 	bl	800201c8 <memmove>
80023ed4:	e51b300c 	ldr	r3, [fp, #-12]
80023ed8:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80023edc:	e0823003 	add	r3, r2, r3
80023ee0:	e3a02000 	mov	r2, #0
80023ee4:	e5c32000 	strb	r2, [r3]
80023ee8:	ea000002 	b	80023ef8 <skipelem+0xec>
80023eec:	e51b3010 	ldr	r3, [fp, #-16]
80023ef0:	e2833001 	add	r3, r3, #1
80023ef4:	e50b3010 	str	r3, [fp, #-16]
80023ef8:	e51b3010 	ldr	r3, [fp, #-16]
80023efc:	e5d33000 	ldrb	r3, [r3]
80023f00:	e353002f 	cmp	r3, #47	@ 0x2f
80023f04:	0afffff8 	beq	80023eec <skipelem+0xe0>
80023f08:	e51b3010 	ldr	r3, [fp, #-16]
80023f0c:	e1a00003 	mov	r0, r3
80023f10:	e24bd004 	sub	sp, fp, #4
80023f14:	e8bd8800 	pop	{fp, pc}

80023f18 <namex>:
80023f18:	e92d4800 	push	{fp, lr}
80023f1c:	e28db004 	add	fp, sp, #4
80023f20:	e24dd018 	sub	sp, sp, #24
80023f24:	e50b0010 	str	r0, [fp, #-16]
80023f28:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80023f2c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80023f30:	e51b3010 	ldr	r3, [fp, #-16]
80023f34:	e5d33000 	ldrb	r3, [r3]
80023f38:	e353002f 	cmp	r3, #47	@ 0x2f
80023f3c:	1a000004 	bne	80023f54 <namex+0x3c>
80023f40:	e3a01001 	mov	r1, #1
80023f44:	e3a00001 	mov	r0, #1
80023f48:	ebfffc0b 	bl	80022f7c <iget>
80023f4c:	e50b0008 	str	r0, [fp, #-8]
80023f50:	ea00002b 	b	80024004 <namex+0xec>
80023f54:	e59f30f0 	ldr	r3, [pc, #240]	@ 8002404c <namex+0x134>
80023f58:	e5933000 	ldr	r3, [r3]
80023f5c:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
80023f60:	e1a00003 	mov	r0, r3
80023f64:	ebfffc54 	bl	800230bc <idup>
80023f68:	e50b0008 	str	r0, [fp, #-8]
80023f6c:	ea000024 	b	80024004 <namex+0xec>
80023f70:	e51b0008 	ldr	r0, [fp, #-8]
80023f74:	ebfffc62 	bl	80023104 <ilock>
80023f78:	e51b3008 	ldr	r3, [fp, #-8]
80023f7c:	e1d331f0 	ldrsh	r3, [r3, #16]
80023f80:	e3530001 	cmp	r3, #1
80023f84:	0a000003 	beq	80023f98 <namex+0x80>
80023f88:	e51b0008 	ldr	r0, [fp, #-8]
80023f8c:	ebfffd1d 	bl	80023408 <iunlockput>
80023f90:	e3a03000 	mov	r3, #0
80023f94:	ea000029 	b	80024040 <namex+0x128>
80023f98:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80023f9c:	e3530000 	cmp	r3, #0
80023fa0:	0a000007 	beq	80023fc4 <namex+0xac>
80023fa4:	e51b3010 	ldr	r3, [fp, #-16]
80023fa8:	e5d33000 	ldrb	r3, [r3]
80023fac:	e3530000 	cmp	r3, #0
80023fb0:	1a000003 	bne	80023fc4 <namex+0xac>
80023fb4:	e51b0008 	ldr	r0, [fp, #-8]
80023fb8:	ebfffcb5 	bl	80023294 <iunlock>
80023fbc:	e51b3008 	ldr	r3, [fp, #-8]
80023fc0:	ea00001e 	b	80024040 <namex+0x128>
80023fc4:	e3a02000 	mov	r2, #0
80023fc8:	e51b1018 	ldr	r1, [fp, #-24]	@ 0xffffffe8
80023fcc:	e51b0008 	ldr	r0, [fp, #-8]
80023fd0:	ebffff06 	bl	80023bf0 <dirlookup>
80023fd4:	e50b000c 	str	r0, [fp, #-12]
80023fd8:	e51b300c 	ldr	r3, [fp, #-12]
80023fdc:	e3530000 	cmp	r3, #0
80023fe0:	1a000003 	bne	80023ff4 <namex+0xdc>
80023fe4:	e51b0008 	ldr	r0, [fp, #-8]
80023fe8:	ebfffd06 	bl	80023408 <iunlockput>
80023fec:	e3a03000 	mov	r3, #0
80023ff0:	ea000012 	b	80024040 <namex+0x128>
80023ff4:	e51b0008 	ldr	r0, [fp, #-8]
80023ff8:	ebfffd02 	bl	80023408 <iunlockput>
80023ffc:	e51b300c 	ldr	r3, [fp, #-12]
80024000:	e50b3008 	str	r3, [fp, #-8]
80024004:	e51b1018 	ldr	r1, [fp, #-24]	@ 0xffffffe8
80024008:	e51b0010 	ldr	r0, [fp, #-16]
8002400c:	ebffff7e 	bl	80023e0c <skipelem>
80024010:	e50b0010 	str	r0, [fp, #-16]
80024014:	e51b3010 	ldr	r3, [fp, #-16]
80024018:	e3530000 	cmp	r3, #0
8002401c:	1affffd3 	bne	80023f70 <namex+0x58>
80024020:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024024:	e3530000 	cmp	r3, #0
80024028:	0a000003 	beq	8002403c <namex+0x124>
8002402c:	e51b0008 	ldr	r0, [fp, #-8]
80024030:	ebfffcb9 	bl	8002331c <iput>
80024034:	e3a03000 	mov	r3, #0
80024038:	ea000000 	b	80024040 <namex+0x128>
8002403c:	e51b3008 	ldr	r3, [fp, #-8]
80024040:	e1a00003 	mov	r0, r3
80024044:	e24bd004 	sub	sp, fp, #4
80024048:	e8bd8800 	pop	{fp, pc}
8002404c:	800b003c 	.word	0x800b003c

80024050 <namei>:
80024050:	e92d4800 	push	{fp, lr}
80024054:	e28db004 	add	fp, sp, #4
80024058:	e24dd018 	sub	sp, sp, #24
8002405c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80024060:	e24b3014 	sub	r3, fp, #20
80024064:	e1a02003 	mov	r2, r3
80024068:	e3a01000 	mov	r1, #0
8002406c:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80024070:	ebffffa8 	bl	80023f18 <namex>
80024074:	e1a03000 	mov	r3, r0
80024078:	e1a00003 	mov	r0, r3
8002407c:	e24bd004 	sub	sp, fp, #4
80024080:	e8bd8800 	pop	{fp, pc}

80024084 <nameiparent>:
80024084:	e92d4800 	push	{fp, lr}
80024088:	e28db004 	add	fp, sp, #4
8002408c:	e24dd008 	sub	sp, sp, #8
80024090:	e50b0008 	str	r0, [fp, #-8]
80024094:	e50b100c 	str	r1, [fp, #-12]
80024098:	e51b200c 	ldr	r2, [fp, #-12]
8002409c:	e3a01001 	mov	r1, #1
800240a0:	e51b0008 	ldr	r0, [fp, #-8]
800240a4:	ebffff9b 	bl	80023f18 <namex>
800240a8:	e1a03000 	mov	r3, r0
800240ac:	e1a00003 	mov	r0, r3
800240b0:	e24bd004 	sub	sp, fp, #4
800240b4:	e8bd8800 	pop	{fp, pc}

800240b8 <initlog>:
800240b8:	e92d4800 	push	{fp, lr}
800240bc:	e28db004 	add	fp, sp, #4
800240c0:	e24dd010 	sub	sp, sp, #16
800240c4:	e59f1058 	ldr	r1, [pc, #88]	@ 80024124 <initlog+0x6c>
800240c8:	e59f0058 	ldr	r0, [pc, #88]	@ 80024128 <initlog+0x70>
800240cc:	eb0007cd 	bl	80026008 <initlock>
800240d0:	e24b3014 	sub	r3, fp, #20
800240d4:	e1a01003 	mov	r1, r3
800240d8:	e3a00001 	mov	r0, #1
800240dc:	ebfffa3c 	bl	800229d4 <readsb>
800240e0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
800240e4:	e51b3008 	ldr	r3, [fp, #-8]
800240e8:	e0423003 	sub	r3, r2, r3
800240ec:	e1a02003 	mov	r2, r3
800240f0:	e59f3030 	ldr	r3, [pc, #48]	@ 80024128 <initlog+0x70>
800240f4:	e5832034 	str	r2, [r3, #52]	@ 0x34
800240f8:	e51b3008 	ldr	r3, [fp, #-8]
800240fc:	e1a02003 	mov	r2, r3
80024100:	e59f3020 	ldr	r3, [pc, #32]	@ 80024128 <initlog+0x70>
80024104:	e5832038 	str	r2, [r3, #56]	@ 0x38
80024108:	e59f3018 	ldr	r3, [pc, #24]	@ 80024128 <initlog+0x70>
8002410c:	e3a02001 	mov	r2, #1
80024110:	e5832040 	str	r2, [r3, #64]	@ 0x40
80024114:	eb00009b 	bl	80024388 <recover_from_log>
80024118:	e1a00000 	nop			@ (mov r0, r0)
8002411c:	e24bd004 	sub	sp, fp, #4
80024120:	e8bd8800 	pop	{fp, pc}
80024124:	800295f4 	.word	0x800295f4
80024128:	800ad4a8 	.word	0x800ad4a8

8002412c <install_trans>:
8002412c:	e92d4800 	push	{fp, lr}
80024130:	e28db004 	add	fp, sp, #4
80024134:	e24dd010 	sub	sp, sp, #16
80024138:	e3a03000 	mov	r3, #0
8002413c:	e50b3008 	str	r3, [fp, #-8]
80024140:	ea000026 	b	800241e0 <install_trans+0xb4>
80024144:	e59f30b8 	ldr	r3, [pc, #184]	@ 80024204 <install_trans+0xd8>
80024148:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
8002414c:	e1a00003 	mov	r0, r3
80024150:	e59f30ac 	ldr	r3, [pc, #172]	@ 80024204 <install_trans+0xd8>
80024154:	e5932034 	ldr	r2, [r3, #52]	@ 0x34
80024158:	e51b3008 	ldr	r3, [fp, #-8]
8002415c:	e0823003 	add	r3, r2, r3
80024160:	e2833001 	add	r3, r3, #1
80024164:	e1a01003 	mov	r1, r3
80024168:	ebfff269 	bl	80020b14 <bread>
8002416c:	e50b000c 	str	r0, [fp, #-12]
80024170:	e59f308c 	ldr	r3, [pc, #140]	@ 80024204 <install_trans+0xd8>
80024174:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
80024178:	e1a00003 	mov	r0, r3
8002417c:	e59f2080 	ldr	r2, [pc, #128]	@ 80024204 <install_trans+0xd8>
80024180:	e51b3008 	ldr	r3, [fp, #-8]
80024184:	e2833010 	add	r3, r3, #16
80024188:	e1a03103 	lsl	r3, r3, #2
8002418c:	e0823003 	add	r3, r2, r3
80024190:	e5933008 	ldr	r3, [r3, #8]
80024194:	e1a01003 	mov	r1, r3
80024198:	ebfff25d 	bl	80020b14 <bread>
8002419c:	e50b0010 	str	r0, [fp, #-16]
800241a0:	e51b3010 	ldr	r3, [fp, #-16]
800241a4:	e2830018 	add	r0, r3, #24
800241a8:	e51b300c 	ldr	r3, [fp, #-12]
800241ac:	e2833018 	add	r3, r3, #24
800241b0:	e3a02c02 	mov	r2, #512	@ 0x200
800241b4:	e1a01003 	mov	r1, r3
800241b8:	ebfff002 	bl	800201c8 <memmove>
800241bc:	e51b0010 	ldr	r0, [fp, #-16]
800241c0:	ebfff267 	bl	80020b64 <bwrite>
800241c4:	e51b000c 	ldr	r0, [fp, #-12]
800241c8:	ebfff27b 	bl	80020bbc <brelse>
800241cc:	e51b0010 	ldr	r0, [fp, #-16]
800241d0:	ebfff279 	bl	80020bbc <brelse>
800241d4:	e51b3008 	ldr	r3, [fp, #-8]
800241d8:	e2833001 	add	r3, r3, #1
800241dc:	e50b3008 	str	r3, [fp, #-8]
800241e0:	e59f301c 	ldr	r3, [pc, #28]	@ 80024204 <install_trans+0xd8>
800241e4:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800241e8:	e51b2008 	ldr	r2, [fp, #-8]
800241ec:	e1520003 	cmp	r2, r3
800241f0:	baffffd3 	blt	80024144 <install_trans+0x18>
800241f4:	e1a00000 	nop			@ (mov r0, r0)
800241f8:	e1a00000 	nop			@ (mov r0, r0)
800241fc:	e24bd004 	sub	sp, fp, #4
80024200:	e8bd8800 	pop	{fp, pc}
80024204:	800ad4a8 	.word	0x800ad4a8

80024208 <read_head>:
80024208:	e92d4800 	push	{fp, lr}
8002420c:	e28db004 	add	fp, sp, #4
80024210:	e24dd010 	sub	sp, sp, #16
80024214:	e59f30a4 	ldr	r3, [pc, #164]	@ 800242c0 <read_head+0xb8>
80024218:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
8002421c:	e1a02003 	mov	r2, r3
80024220:	e59f3098 	ldr	r3, [pc, #152]	@ 800242c0 <read_head+0xb8>
80024224:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80024228:	e1a01003 	mov	r1, r3
8002422c:	e1a00002 	mov	r0, r2
80024230:	ebfff237 	bl	80020b14 <bread>
80024234:	e50b000c 	str	r0, [fp, #-12]
80024238:	e51b300c 	ldr	r3, [fp, #-12]
8002423c:	e2833018 	add	r3, r3, #24
80024240:	e50b3010 	str	r3, [fp, #-16]
80024244:	e51b3010 	ldr	r3, [fp, #-16]
80024248:	e5933000 	ldr	r3, [r3]
8002424c:	e59f206c 	ldr	r2, [pc, #108]	@ 800242c0 <read_head+0xb8>
80024250:	e5823044 	str	r3, [r2, #68]	@ 0x44
80024254:	e3a03000 	mov	r3, #0
80024258:	e50b3008 	str	r3, [fp, #-8]
8002425c:	ea00000d 	b	80024298 <read_head+0x90>
80024260:	e51b2010 	ldr	r2, [fp, #-16]
80024264:	e51b3008 	ldr	r3, [fp, #-8]
80024268:	e1a03103 	lsl	r3, r3, #2
8002426c:	e0823003 	add	r3, r2, r3
80024270:	e5932004 	ldr	r2, [r3, #4]
80024274:	e59f1044 	ldr	r1, [pc, #68]	@ 800242c0 <read_head+0xb8>
80024278:	e51b3008 	ldr	r3, [fp, #-8]
8002427c:	e2833010 	add	r3, r3, #16
80024280:	e1a03103 	lsl	r3, r3, #2
80024284:	e0813003 	add	r3, r1, r3
80024288:	e5832008 	str	r2, [r3, #8]
8002428c:	e51b3008 	ldr	r3, [fp, #-8]
80024290:	e2833001 	add	r3, r3, #1
80024294:	e50b3008 	str	r3, [fp, #-8]
80024298:	e59f3020 	ldr	r3, [pc, #32]	@ 800242c0 <read_head+0xb8>
8002429c:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800242a0:	e51b2008 	ldr	r2, [fp, #-8]
800242a4:	e1520003 	cmp	r2, r3
800242a8:	baffffec 	blt	80024260 <read_head+0x58>
800242ac:	e51b000c 	ldr	r0, [fp, #-12]
800242b0:	ebfff241 	bl	80020bbc <brelse>
800242b4:	e1a00000 	nop			@ (mov r0, r0)
800242b8:	e24bd004 	sub	sp, fp, #4
800242bc:	e8bd8800 	pop	{fp, pc}
800242c0:	800ad4a8 	.word	0x800ad4a8

800242c4 <write_head>:
800242c4:	e92d4800 	push	{fp, lr}
800242c8:	e28db004 	add	fp, sp, #4
800242cc:	e24dd010 	sub	sp, sp, #16
800242d0:	e59f30ac 	ldr	r3, [pc, #172]	@ 80024384 <write_head+0xc0>
800242d4:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
800242d8:	e1a02003 	mov	r2, r3
800242dc:	e59f30a0 	ldr	r3, [pc, #160]	@ 80024384 <write_head+0xc0>
800242e0:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
800242e4:	e1a01003 	mov	r1, r3
800242e8:	e1a00002 	mov	r0, r2
800242ec:	ebfff208 	bl	80020b14 <bread>
800242f0:	e50b000c 	str	r0, [fp, #-12]
800242f4:	e51b300c 	ldr	r3, [fp, #-12]
800242f8:	e2833018 	add	r3, r3, #24
800242fc:	e50b3010 	str	r3, [fp, #-16]
80024300:	e59f307c 	ldr	r3, [pc, #124]	@ 80024384 <write_head+0xc0>
80024304:	e5932044 	ldr	r2, [r3, #68]	@ 0x44
80024308:	e51b3010 	ldr	r3, [fp, #-16]
8002430c:	e5832000 	str	r2, [r3]
80024310:	e3a03000 	mov	r3, #0
80024314:	e50b3008 	str	r3, [fp, #-8]
80024318:	ea00000d 	b	80024354 <write_head+0x90>
8002431c:	e59f2060 	ldr	r2, [pc, #96]	@ 80024384 <write_head+0xc0>
80024320:	e51b3008 	ldr	r3, [fp, #-8]
80024324:	e2833010 	add	r3, r3, #16
80024328:	e1a03103 	lsl	r3, r3, #2
8002432c:	e0823003 	add	r3, r2, r3
80024330:	e5932008 	ldr	r2, [r3, #8]
80024334:	e51b1010 	ldr	r1, [fp, #-16]
80024338:	e51b3008 	ldr	r3, [fp, #-8]
8002433c:	e1a03103 	lsl	r3, r3, #2
80024340:	e0813003 	add	r3, r1, r3
80024344:	e5832004 	str	r2, [r3, #4]
80024348:	e51b3008 	ldr	r3, [fp, #-8]
8002434c:	e2833001 	add	r3, r3, #1
80024350:	e50b3008 	str	r3, [fp, #-8]
80024354:	e59f3028 	ldr	r3, [pc, #40]	@ 80024384 <write_head+0xc0>
80024358:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
8002435c:	e51b2008 	ldr	r2, [fp, #-8]
80024360:	e1520003 	cmp	r2, r3
80024364:	baffffec 	blt	8002431c <write_head+0x58>
80024368:	e51b000c 	ldr	r0, [fp, #-12]
8002436c:	ebfff1fc 	bl	80020b64 <bwrite>
80024370:	e51b000c 	ldr	r0, [fp, #-12]
80024374:	ebfff210 	bl	80020bbc <brelse>
80024378:	e1a00000 	nop			@ (mov r0, r0)
8002437c:	e24bd004 	sub	sp, fp, #4
80024380:	e8bd8800 	pop	{fp, pc}
80024384:	800ad4a8 	.word	0x800ad4a8

80024388 <recover_from_log>:
80024388:	e92d4800 	push	{fp, lr}
8002438c:	e28db004 	add	fp, sp, #4
80024390:	ebffff9c 	bl	80024208 <read_head>
80024394:	ebffff64 	bl	8002412c <install_trans>
80024398:	e59f3010 	ldr	r3, [pc, #16]	@ 800243b0 <recover_from_log+0x28>
8002439c:	e3a02000 	mov	r2, #0
800243a0:	e5832044 	str	r2, [r3, #68]	@ 0x44
800243a4:	ebffffc6 	bl	800242c4 <write_head>
800243a8:	e1a00000 	nop			@ (mov r0, r0)
800243ac:	e8bd8800 	pop	{fp, pc}
800243b0:	800ad4a8 	.word	0x800ad4a8

800243b4 <begin_trans>:
800243b4:	e92d4800 	push	{fp, lr}
800243b8:	e28db004 	add	fp, sp, #4
800243bc:	e59f003c 	ldr	r0, [pc, #60]	@ 80024400 <begin_trans+0x4c>
800243c0:	eb000722 	bl	80026050 <acquire>
800243c4:	ea000002 	b	800243d4 <begin_trans+0x20>
800243c8:	e59f1030 	ldr	r1, [pc, #48]	@ 80024400 <begin_trans+0x4c>
800243cc:	e59f002c 	ldr	r0, [pc, #44]	@ 80024400 <begin_trans+0x4c>
800243d0:	eb0005bb 	bl	80025ac4 <sleep>
800243d4:	e59f3024 	ldr	r3, [pc, #36]	@ 80024400 <begin_trans+0x4c>
800243d8:	e593303c 	ldr	r3, [r3, #60]	@ 0x3c
800243dc:	e3530000 	cmp	r3, #0
800243e0:	1afffff8 	bne	800243c8 <begin_trans+0x14>
800243e4:	e59f3014 	ldr	r3, [pc, #20]	@ 80024400 <begin_trans+0x4c>
800243e8:	e3a02001 	mov	r2, #1
800243ec:	e583203c 	str	r2, [r3, #60]	@ 0x3c
800243f0:	e59f0008 	ldr	r0, [pc, #8]	@ 80024400 <begin_trans+0x4c>
800243f4:	eb000720 	bl	8002607c <release>
800243f8:	e1a00000 	nop			@ (mov r0, r0)
800243fc:	e8bd8800 	pop	{fp, pc}
80024400:	800ad4a8 	.word	0x800ad4a8

80024404 <commit_trans>:
80024404:	e92d4800 	push	{fp, lr}
80024408:	e28db004 	add	fp, sp, #4
8002440c:	e59f304c 	ldr	r3, [pc, #76]	@ 80024460 <commit_trans+0x5c>
80024410:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80024414:	e3530000 	cmp	r3, #0
80024418:	da000005 	ble	80024434 <commit_trans+0x30>
8002441c:	ebffffa8 	bl	800242c4 <write_head>
80024420:	ebffff41 	bl	8002412c <install_trans>
80024424:	e59f3034 	ldr	r3, [pc, #52]	@ 80024460 <commit_trans+0x5c>
80024428:	e3a02000 	mov	r2, #0
8002442c:	e5832044 	str	r2, [r3, #68]	@ 0x44
80024430:	ebffffa3 	bl	800242c4 <write_head>
80024434:	e59f0024 	ldr	r0, [pc, #36]	@ 80024460 <commit_trans+0x5c>
80024438:	eb000704 	bl	80026050 <acquire>
8002443c:	e59f301c 	ldr	r3, [pc, #28]	@ 80024460 <commit_trans+0x5c>
80024440:	e3a02000 	mov	r2, #0
80024444:	e583203c 	str	r2, [r3, #60]	@ 0x3c
80024448:	e59f0010 	ldr	r0, [pc, #16]	@ 80024460 <commit_trans+0x5c>
8002444c:	eb0005f1 	bl	80025c18 <wakeup>
80024450:	e59f0008 	ldr	r0, [pc, #8]	@ 80024460 <commit_trans+0x5c>
80024454:	eb000708 	bl	8002607c <release>
80024458:	e1a00000 	nop			@ (mov r0, r0)
8002445c:	e8bd8800 	pop	{fp, pc}
80024460:	800ad4a8 	.word	0x800ad4a8

80024464 <log_write>:
80024464:	e92d4800 	push	{fp, lr}
80024468:	e28db004 	add	fp, sp, #4
8002446c:	e24dd010 	sub	sp, sp, #16
80024470:	e50b0010 	str	r0, [fp, #-16]
80024474:	e59f3164 	ldr	r3, [pc, #356]	@ 800245e0 <log_write+0x17c>
80024478:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
8002447c:	e3530009 	cmp	r3, #9
80024480:	ca000006 	bgt	800244a0 <log_write+0x3c>
80024484:	e59f3154 	ldr	r3, [pc, #340]	@ 800245e0 <log_write+0x17c>
80024488:	e5932044 	ldr	r2, [r3, #68]	@ 0x44
8002448c:	e59f314c 	ldr	r3, [pc, #332]	@ 800245e0 <log_write+0x17c>
80024490:	e5933038 	ldr	r3, [r3, #56]	@ 0x38
80024494:	e2433001 	sub	r3, r3, #1
80024498:	e1520003 	cmp	r2, r3
8002449c:	ba000001 	blt	800244a8 <log_write+0x44>
800244a0:	e59f013c 	ldr	r0, [pc, #316]	@ 800245e4 <log_write+0x180>
800244a4:	ebfff584 	bl	80021abc <panic>
800244a8:	e59f3130 	ldr	r3, [pc, #304]	@ 800245e0 <log_write+0x17c>
800244ac:	e593303c 	ldr	r3, [r3, #60]	@ 0x3c
800244b0:	e3530000 	cmp	r3, #0
800244b4:	1a000001 	bne	800244c0 <log_write+0x5c>
800244b8:	e59f0128 	ldr	r0, [pc, #296]	@ 800245e8 <log_write+0x184>
800244bc:	ebfff57e 	bl	80021abc <panic>
800244c0:	e3a03000 	mov	r3, #0
800244c4:	e50b3008 	str	r3, [fp, #-8]
800244c8:	ea00000d 	b	80024504 <log_write+0xa0>
800244cc:	e59f210c 	ldr	r2, [pc, #268]	@ 800245e0 <log_write+0x17c>
800244d0:	e51b3008 	ldr	r3, [fp, #-8]
800244d4:	e2833010 	add	r3, r3, #16
800244d8:	e1a03103 	lsl	r3, r3, #2
800244dc:	e0823003 	add	r3, r2, r3
800244e0:	e5933008 	ldr	r3, [r3, #8]
800244e4:	e1a02003 	mov	r2, r3
800244e8:	e51b3010 	ldr	r3, [fp, #-16]
800244ec:	e5933008 	ldr	r3, [r3, #8]
800244f0:	e1520003 	cmp	r2, r3
800244f4:	0a000008 	beq	8002451c <log_write+0xb8>
800244f8:	e51b3008 	ldr	r3, [fp, #-8]
800244fc:	e2833001 	add	r3, r3, #1
80024500:	e50b3008 	str	r3, [fp, #-8]
80024504:	e59f30d4 	ldr	r3, [pc, #212]	@ 800245e0 <log_write+0x17c>
80024508:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
8002450c:	e51b2008 	ldr	r2, [fp, #-8]
80024510:	e1520003 	cmp	r2, r3
80024514:	baffffec 	blt	800244cc <log_write+0x68>
80024518:	ea000000 	b	80024520 <log_write+0xbc>
8002451c:	e1a00000 	nop			@ (mov r0, r0)
80024520:	e51b3010 	ldr	r3, [fp, #-16]
80024524:	e5933008 	ldr	r3, [r3, #8]
80024528:	e1a01003 	mov	r1, r3
8002452c:	e59f20ac 	ldr	r2, [pc, #172]	@ 800245e0 <log_write+0x17c>
80024530:	e51b3008 	ldr	r3, [fp, #-8]
80024534:	e2833010 	add	r3, r3, #16
80024538:	e1a03103 	lsl	r3, r3, #2
8002453c:	e0823003 	add	r3, r2, r3
80024540:	e5831008 	str	r1, [r3, #8]
80024544:	e51b3010 	ldr	r3, [fp, #-16]
80024548:	e5930004 	ldr	r0, [r3, #4]
8002454c:	e59f308c 	ldr	r3, [pc, #140]	@ 800245e0 <log_write+0x17c>
80024550:	e5932034 	ldr	r2, [r3, #52]	@ 0x34
80024554:	e51b3008 	ldr	r3, [fp, #-8]
80024558:	e0823003 	add	r3, r2, r3
8002455c:	e2833001 	add	r3, r3, #1
80024560:	e1a01003 	mov	r1, r3
80024564:	ebfff16a 	bl	80020b14 <bread>
80024568:	e50b000c 	str	r0, [fp, #-12]
8002456c:	e51b300c 	ldr	r3, [fp, #-12]
80024570:	e2830018 	add	r0, r3, #24
80024574:	e51b3010 	ldr	r3, [fp, #-16]
80024578:	e2833018 	add	r3, r3, #24
8002457c:	e3a02c02 	mov	r2, #512	@ 0x200
80024580:	e1a01003 	mov	r1, r3
80024584:	ebffef0f 	bl	800201c8 <memmove>
80024588:	e51b000c 	ldr	r0, [fp, #-12]
8002458c:	ebfff174 	bl	80020b64 <bwrite>
80024590:	e51b000c 	ldr	r0, [fp, #-12]
80024594:	ebfff188 	bl	80020bbc <brelse>
80024598:	e59f3040 	ldr	r3, [pc, #64]	@ 800245e0 <log_write+0x17c>
8002459c:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800245a0:	e51b2008 	ldr	r2, [fp, #-8]
800245a4:	e1520003 	cmp	r2, r3
800245a8:	1a000004 	bne	800245c0 <log_write+0x15c>
800245ac:	e59f302c 	ldr	r3, [pc, #44]	@ 800245e0 <log_write+0x17c>
800245b0:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800245b4:	e2833001 	add	r3, r3, #1
800245b8:	e59f2020 	ldr	r2, [pc, #32]	@ 800245e0 <log_write+0x17c>
800245bc:	e5823044 	str	r3, [r2, #68]	@ 0x44
800245c0:	e51b3010 	ldr	r3, [fp, #-16]
800245c4:	e5933000 	ldr	r3, [r3]
800245c8:	e3832004 	orr	r2, r3, #4
800245cc:	e51b3010 	ldr	r3, [fp, #-16]
800245d0:	e5832000 	str	r2, [r3]
800245d4:	e1a00000 	nop			@ (mov r0, r0)
800245d8:	e24bd004 	sub	sp, fp, #4
800245dc:	e8bd8800 	pop	{fp, pc}
800245e0:	800ad4a8 	.word	0x800ad4a8
800245e4:	800295f8 	.word	0x800295f8
800245e8:	80029610 	.word	0x80029610

800245ec <kmain>:
800245ec:	e92d4800 	push	{fp, lr}
800245f0:	e28db004 	add	fp, sp, #4
800245f4:	e24dd008 	sub	sp, sp, #8
800245f8:	e59f30a4 	ldr	r3, [pc, #164]	@ 800246a4 <kmain+0xb8>
800245fc:	e59f20a4 	ldr	r2, [pc, #164]	@ 800246a8 <kmain+0xbc>
80024600:	e5832000 	str	r2, [r3]
80024604:	e59f00a0 	ldr	r0, [pc, #160]	@ 800246ac <kmain+0xc0>
80024608:	eb001246 	bl	80028f28 <uart_init>
8002460c:	e59f309c 	ldr	r3, [pc, #156]	@ 800246b0 <kmain+0xc4>
80024610:	e50b3008 	str	r3, [fp, #-8]
80024614:	eb000e42 	bl	80027f24 <init_vmm>
80024618:	e59f3094 	ldr	r3, [pc, #148]	@ 800246b4 <kmain+0xc8>
8002461c:	e2833fff 	add	r3, r3, #1020	@ 0x3fc
80024620:	e2833003 	add	r3, r3, #3
80024624:	e3c33fff 	bic	r3, r3, #1020	@ 0x3fc
80024628:	e3c33003 	bic	r3, r3, #3
8002462c:	e51b1008 	ldr	r1, [fp, #-8]
80024630:	e1a00003 	mov	r0, r3
80024634:	eb000e6e 	bl	80027ff4 <kpt_freerange>
80024638:	e51b3008 	ldr	r3, [fp, #-8]
8002463c:	e2833b01 	add	r3, r3, #1024	@ 0x400
80024640:	e59f1070 	ldr	r1, [pc, #112]	@ 800246b8 <kmain+0xcc>
80024644:	e1a00003 	mov	r0, r3
80024648:	eb000e69 	bl	80027ff4 <kpt_freerange>
8002464c:	e3a01302 	mov	r1, #134217728	@ 0x8000000
80024650:	e3a00601 	mov	r0, #1048576	@ 0x100000
80024654:	eb00112e 	bl	80028b14 <paging_init>
80024658:	ebfff1d6 	bl	80020db8 <kmem_init>
8002465c:	e3a01322 	mov	r1, #-2013265920	@ 0x88000000
80024660:	e59f0050 	ldr	r0, [pc, #80]	@ 800246b8 <kmain+0xcc>
80024664:	ebfff1dc 	bl	80020ddc <kmem_init2>
80024668:	eb000d31 	bl	80027b34 <trap_init>
8002466c:	e59f0048 	ldr	r0, [pc, #72]	@ 800246bc <kmain+0xd0>
80024670:	eb001148 	bl	80028b98 <pic_init>
80024674:	eb00125c 	bl	80028fec <uart_enable_rx>
80024678:	ebfff644 	bl	80021f90 <consoleinit>
8002467c:	eb0001ca 	bl	80024dac <pinit>
80024680:	ebfff092 	bl	800208d0 <binit>
80024684:	ebfff78e 	bl	800224c4 <fileinit>
80024688:	ebfff9ba 	bl	80022d78 <iinit>
8002468c:	eb00000b 	bl	800246c0 <ideinit>
80024690:	e3a0000a 	mov	r0, #10
80024694:	eb0011d2 	bl	80028de4 <timer_init>
80024698:	ebffefb6 	bl	80020578 <sti>
8002469c:	eb000238 	bl	80024f84 <userinit>
800246a0:	eb000447 	bl	800257c4 <scheduler>
800246a4:	800ad5f8 	.word	0x800ad5f8
800246a8:	800ad518 	.word	0x800ad518
800246ac:	901f1000 	.word	0x901f1000
800246b0:	800f0000 	.word	0x800f0000
800246b4:	800b1000 	.word	0x800b1000
800246b8:	80100000 	.word	0x80100000
800246bc:	90140000 	.word	0x90140000

800246c0 <ideinit>:
800246c0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800246c4:	e28db000 	add	fp, sp, #0
800246c8:	e59f3028 	ldr	r3, [pc, #40]	@ 800246f8 <ideinit+0x38>
800246cc:	e59f2028 	ldr	r2, [pc, #40]	@ 800246fc <ideinit+0x3c>
800246d0:	e5832000 	str	r2, [r3]
800246d4:	e59f3024 	ldr	r3, [pc, #36]	@ 80024700 <ideinit+0x40>
800246d8:	e1a034a3 	lsr	r3, r3, #9
800246dc:	e1a02003 	mov	r2, r3
800246e0:	e59f301c 	ldr	r3, [pc, #28]	@ 80024704 <ideinit+0x44>
800246e4:	e5832000 	str	r2, [r3]
800246e8:	e1a00000 	nop			@ (mov r0, r0)
800246ec:	e28bd000 	add	sp, fp, #0
800246f0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800246f4:	e12fff1e 	bx	lr
800246f8:	800ad600 	.word	0x800ad600
800246fc:	8002a0c0 	.word	0x8002a0c0
80024700:	00080000 	.word	0x00080000
80024704:	800ad5fc 	.word	0x800ad5fc

80024708 <ideintr>:
80024708:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
8002470c:	e28db000 	add	fp, sp, #0
80024710:	e1a00000 	nop			@ (mov r0, r0)
80024714:	e28bd000 	add	sp, fp, #0
80024718:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
8002471c:	e12fff1e 	bx	lr

80024720 <iderw>:
80024720:	e92d4800 	push	{fp, lr}
80024724:	e28db004 	add	fp, sp, #4
80024728:	e24dd010 	sub	sp, sp, #16
8002472c:	e50b0010 	str	r0, [fp, #-16]
80024730:	e51b3010 	ldr	r3, [fp, #-16]
80024734:	e5933000 	ldr	r3, [r3]
80024738:	e2033001 	and	r3, r3, #1
8002473c:	e3530000 	cmp	r3, #0
80024740:	1a000001 	bne	8002474c <iderw+0x2c>
80024744:	e59f00ec 	ldr	r0, [pc, #236]	@ 80024838 <iderw+0x118>
80024748:	ebfff4db 	bl	80021abc <panic>
8002474c:	e51b3010 	ldr	r3, [fp, #-16]
80024750:	e5933000 	ldr	r3, [r3]
80024754:	e2033006 	and	r3, r3, #6
80024758:	e3530002 	cmp	r3, #2
8002475c:	1a000001 	bne	80024768 <iderw+0x48>
80024760:	e59f00d4 	ldr	r0, [pc, #212]	@ 8002483c <iderw+0x11c>
80024764:	ebfff4d4 	bl	80021abc <panic>
80024768:	e51b3010 	ldr	r3, [fp, #-16]
8002476c:	e5933004 	ldr	r3, [r3, #4]
80024770:	e3530001 	cmp	r3, #1
80024774:	0a000001 	beq	80024780 <iderw+0x60>
80024778:	e59f00c0 	ldr	r0, [pc, #192]	@ 80024840 <iderw+0x120>
8002477c:	ebfff4ce 	bl	80021abc <panic>
80024780:	e51b3010 	ldr	r3, [fp, #-16]
80024784:	e5933008 	ldr	r3, [r3, #8]
80024788:	e59f20b4 	ldr	r2, [pc, #180]	@ 80024844 <iderw+0x124>
8002478c:	e5922000 	ldr	r2, [r2]
80024790:	e1530002 	cmp	r3, r2
80024794:	3a000001 	bcc	800247a0 <iderw+0x80>
80024798:	e59f00a8 	ldr	r0, [pc, #168]	@ 80024848 <iderw+0x128>
8002479c:	ebfff4c6 	bl	80021abc <panic>
800247a0:	e59f30a4 	ldr	r3, [pc, #164]	@ 8002484c <iderw+0x12c>
800247a4:	e5932000 	ldr	r2, [r3]
800247a8:	e51b3010 	ldr	r3, [fp, #-16]
800247ac:	e5933008 	ldr	r3, [r3, #8]
800247b0:	e1a03483 	lsl	r3, r3, #9
800247b4:	e0823003 	add	r3, r2, r3
800247b8:	e50b3008 	str	r3, [fp, #-8]
800247bc:	e51b3010 	ldr	r3, [fp, #-16]
800247c0:	e5933000 	ldr	r3, [r3]
800247c4:	e2033004 	and	r3, r3, #4
800247c8:	e3530000 	cmp	r3, #0
800247cc:	0a00000b 	beq	80024800 <iderw+0xe0>
800247d0:	e51b3010 	ldr	r3, [fp, #-16]
800247d4:	e5933000 	ldr	r3, [r3]
800247d8:	e3c32004 	bic	r2, r3, #4
800247dc:	e51b3010 	ldr	r3, [fp, #-16]
800247e0:	e5832000 	str	r2, [r3]
800247e4:	e51b3010 	ldr	r3, [fp, #-16]
800247e8:	e2833018 	add	r3, r3, #24
800247ec:	e3a02c02 	mov	r2, #512	@ 0x200
800247f0:	e1a01003 	mov	r1, r3
800247f4:	e51b0008 	ldr	r0, [fp, #-8]
800247f8:	ebffee72 	bl	800201c8 <memmove>
800247fc:	ea000005 	b	80024818 <iderw+0xf8>
80024800:	e51b3010 	ldr	r3, [fp, #-16]
80024804:	e2833018 	add	r3, r3, #24
80024808:	e3a02c02 	mov	r2, #512	@ 0x200
8002480c:	e51b1008 	ldr	r1, [fp, #-8]
80024810:	e1a00003 	mov	r0, r3
80024814:	ebffee6b 	bl	800201c8 <memmove>
80024818:	e51b3010 	ldr	r3, [fp, #-16]
8002481c:	e5933000 	ldr	r3, [r3]
80024820:	e3832002 	orr	r2, r3, #2
80024824:	e51b3010 	ldr	r3, [fp, #-16]
80024828:	e5832000 	str	r2, [r3]
8002482c:	e1a00000 	nop			@ (mov r0, r0)
80024830:	e24bd004 	sub	sp, fp, #4
80024834:	e8bd8800 	pop	{fp, pc}
80024838:	80029628 	.word	0x80029628
8002483c:	8002963c 	.word	0x8002963c
80024840:	80029654 	.word	0x80029654
80024844:	800ad5fc 	.word	0x800ad5fc
80024848:	80029674 	.word	0x80029674
8002484c:	800ad600 	.word	0x800ad600

80024850 <pipealloc>:
80024850:	e92d4800 	push	{fp, lr}
80024854:	e28db004 	add	fp, sp, #4
80024858:	e24dd010 	sub	sp, sp, #16
8002485c:	e50b0010 	str	r0, [fp, #-16]
80024860:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80024864:	e3a03000 	mov	r3, #0
80024868:	e50b3008 	str	r3, [fp, #-8]
8002486c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024870:	e3a02000 	mov	r2, #0
80024874:	e5832000 	str	r2, [r3]
80024878:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002487c:	e5932000 	ldr	r2, [r3]
80024880:	e51b3010 	ldr	r3, [fp, #-16]
80024884:	e5832000 	str	r2, [r3]
80024888:	ebfff716 	bl	800224e8 <filealloc>
8002488c:	e1a02000 	mov	r2, r0
80024890:	e51b3010 	ldr	r3, [fp, #-16]
80024894:	e5832000 	str	r2, [r3]
80024898:	e51b3010 	ldr	r3, [fp, #-16]
8002489c:	e5933000 	ldr	r3, [r3]
800248a0:	e3530000 	cmp	r3, #0
800248a4:	0a000042 	beq	800249b4 <pipealloc+0x164>
800248a8:	ebfff70e 	bl	800224e8 <filealloc>
800248ac:	e1a02000 	mov	r2, r0
800248b0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800248b4:	e5832000 	str	r2, [r3]
800248b8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800248bc:	e5933000 	ldr	r3, [r3]
800248c0:	e3530000 	cmp	r3, #0
800248c4:	0a00003a 	beq	800249b4 <pipealloc+0x164>
800248c8:	e3a00f91 	mov	r0, #580	@ 0x244
800248cc:	ebfff35e 	bl	8002164c <get_order>
800248d0:	e1a03000 	mov	r3, r0
800248d4:	e1a00003 	mov	r0, r3
800248d8:	ebfff2d1 	bl	80021424 <kmalloc>
800248dc:	e50b0008 	str	r0, [fp, #-8]
800248e0:	e51b3008 	ldr	r3, [fp, #-8]
800248e4:	e3530000 	cmp	r3, #0
800248e8:	0a000033 	beq	800249bc <pipealloc+0x16c>
800248ec:	e51b3008 	ldr	r3, [fp, #-8]
800248f0:	e3a02001 	mov	r2, #1
800248f4:	e583223c 	str	r2, [r3, #572]	@ 0x23c
800248f8:	e51b3008 	ldr	r3, [fp, #-8]
800248fc:	e3a02001 	mov	r2, #1
80024900:	e5832240 	str	r2, [r3, #576]	@ 0x240
80024904:	e51b3008 	ldr	r3, [fp, #-8]
80024908:	e3a02000 	mov	r2, #0
8002490c:	e5832238 	str	r2, [r3, #568]	@ 0x238
80024910:	e51b3008 	ldr	r3, [fp, #-8]
80024914:	e3a02000 	mov	r2, #0
80024918:	e5832234 	str	r2, [r3, #564]	@ 0x234
8002491c:	e51b3008 	ldr	r3, [fp, #-8]
80024920:	e59f110c 	ldr	r1, [pc, #268]	@ 80024a34 <pipealloc+0x1e4>
80024924:	e1a00003 	mov	r0, r3
80024928:	eb0005b6 	bl	80026008 <initlock>
8002492c:	e51b3010 	ldr	r3, [fp, #-16]
80024930:	e5933000 	ldr	r3, [r3]
80024934:	e3a02001 	mov	r2, #1
80024938:	e5c32000 	strb	r2, [r3]
8002493c:	e51b3010 	ldr	r3, [fp, #-16]
80024940:	e5933000 	ldr	r3, [r3]
80024944:	e3a02001 	mov	r2, #1
80024948:	e5c32008 	strb	r2, [r3, #8]
8002494c:	e51b3010 	ldr	r3, [fp, #-16]
80024950:	e5933000 	ldr	r3, [r3]
80024954:	e3a02000 	mov	r2, #0
80024958:	e5c32009 	strb	r2, [r3, #9]
8002495c:	e51b3010 	ldr	r3, [fp, #-16]
80024960:	e5933000 	ldr	r3, [r3]
80024964:	e51b2008 	ldr	r2, [fp, #-8]
80024968:	e583200c 	str	r2, [r3, #12]
8002496c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024970:	e5933000 	ldr	r3, [r3]
80024974:	e3a02001 	mov	r2, #1
80024978:	e5c32000 	strb	r2, [r3]
8002497c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024980:	e5933000 	ldr	r3, [r3]
80024984:	e3a02000 	mov	r2, #0
80024988:	e5c32008 	strb	r2, [r3, #8]
8002498c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024990:	e5933000 	ldr	r3, [r3]
80024994:	e3a02001 	mov	r2, #1
80024998:	e5c32009 	strb	r2, [r3, #9]
8002499c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800249a0:	e5933000 	ldr	r3, [r3]
800249a4:	e51b2008 	ldr	r2, [fp, #-8]
800249a8:	e583200c 	str	r2, [r3, #12]
800249ac:	e3a03000 	mov	r3, #0
800249b0:	ea00001c 	b	80024a28 <pipealloc+0x1d8>
800249b4:	e1a00000 	nop			@ (mov r0, r0)
800249b8:	ea000000 	b	800249c0 <pipealloc+0x170>
800249bc:	e1a00000 	nop			@ (mov r0, r0)
800249c0:	e51b3008 	ldr	r3, [fp, #-8]
800249c4:	e3530000 	cmp	r3, #0
800249c8:	0a000005 	beq	800249e4 <pipealloc+0x194>
800249cc:	e3a00f91 	mov	r0, #580	@ 0x244
800249d0:	ebfff31d 	bl	8002164c <get_order>
800249d4:	e1a03000 	mov	r3, r0
800249d8:	e1a01003 	mov	r1, r3
800249dc:	e51b0008 	ldr	r0, [fp, #-8]
800249e0:	ebfff2e6 	bl	80021580 <kfree>
800249e4:	e51b3010 	ldr	r3, [fp, #-16]
800249e8:	e5933000 	ldr	r3, [r3]
800249ec:	e3530000 	cmp	r3, #0
800249f0:	0a000003 	beq	80024a04 <pipealloc+0x1b4>
800249f4:	e51b3010 	ldr	r3, [fp, #-16]
800249f8:	e5933000 	ldr	r3, [r3]
800249fc:	e1a00003 	mov	r0, r3
80024a00:	ebfff6f4 	bl	800225d8 <fileclose>
80024a04:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024a08:	e5933000 	ldr	r3, [r3]
80024a0c:	e3530000 	cmp	r3, #0
80024a10:	0a000003 	beq	80024a24 <pipealloc+0x1d4>
80024a14:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80024a18:	e5933000 	ldr	r3, [r3]
80024a1c:	e1a00003 	mov	r0, r3
80024a20:	ebfff6ec 	bl	800225d8 <fileclose>
80024a24:	e3e03000 	mvn	r3, #0
80024a28:	e1a00003 	mov	r0, r3
80024a2c:	e24bd004 	sub	sp, fp, #4
80024a30:	e8bd8800 	pop	{fp, pc}
80024a34:	80029690 	.word	0x80029690

80024a38 <pipeclose>:
80024a38:	e92d4800 	push	{fp, lr}
80024a3c:	e28db004 	add	fp, sp, #4
80024a40:	e24dd008 	sub	sp, sp, #8
80024a44:	e50b0008 	str	r0, [fp, #-8]
80024a48:	e50b100c 	str	r1, [fp, #-12]
80024a4c:	e51b3008 	ldr	r3, [fp, #-8]
80024a50:	e1a00003 	mov	r0, r3
80024a54:	eb00057d 	bl	80026050 <acquire>
80024a58:	e51b300c 	ldr	r3, [fp, #-12]
80024a5c:	e3530000 	cmp	r3, #0
80024a60:	0a000007 	beq	80024a84 <pipeclose+0x4c>
80024a64:	e51b3008 	ldr	r3, [fp, #-8]
80024a68:	e3a02000 	mov	r2, #0
80024a6c:	e5832240 	str	r2, [r3, #576]	@ 0x240
80024a70:	e51b3008 	ldr	r3, [fp, #-8]
80024a74:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024a78:	e1a00003 	mov	r0, r3
80024a7c:	eb000465 	bl	80025c18 <wakeup>
80024a80:	ea000006 	b	80024aa0 <pipeclose+0x68>
80024a84:	e51b3008 	ldr	r3, [fp, #-8]
80024a88:	e3a02000 	mov	r2, #0
80024a8c:	e583223c 	str	r2, [r3, #572]	@ 0x23c
80024a90:	e51b3008 	ldr	r3, [fp, #-8]
80024a94:	e2833f8e 	add	r3, r3, #568	@ 0x238
80024a98:	e1a00003 	mov	r0, r3
80024a9c:	eb00045d 	bl	80025c18 <wakeup>
80024aa0:	e51b3008 	ldr	r3, [fp, #-8]
80024aa4:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80024aa8:	e3530000 	cmp	r3, #0
80024aac:	1a00000d 	bne	80024ae8 <pipeclose+0xb0>
80024ab0:	e51b3008 	ldr	r3, [fp, #-8]
80024ab4:	e5933240 	ldr	r3, [r3, #576]	@ 0x240
80024ab8:	e3530000 	cmp	r3, #0
80024abc:	1a000009 	bne	80024ae8 <pipeclose+0xb0>
80024ac0:	e51b3008 	ldr	r3, [fp, #-8]
80024ac4:	e1a00003 	mov	r0, r3
80024ac8:	eb00056b 	bl	8002607c <release>
80024acc:	e3a00f91 	mov	r0, #580	@ 0x244
80024ad0:	ebfff2dd 	bl	8002164c <get_order>
80024ad4:	e1a03000 	mov	r3, r0
80024ad8:	e1a01003 	mov	r1, r3
80024adc:	e51b0008 	ldr	r0, [fp, #-8]
80024ae0:	ebfff2a6 	bl	80021580 <kfree>
80024ae4:	ea000003 	b	80024af8 <pipeclose+0xc0>
80024ae8:	e51b3008 	ldr	r3, [fp, #-8]
80024aec:	e1a00003 	mov	r0, r3
80024af0:	eb000561 	bl	8002607c <release>
80024af4:	e1a00000 	nop			@ (mov r0, r0)
80024af8:	e1a00000 	nop			@ (mov r0, r0)
80024afc:	e24bd004 	sub	sp, fp, #4
80024b00:	e8bd8800 	pop	{fp, pc}

80024b04 <pipewrite>:
80024b04:	e92d4800 	push	{fp, lr}
80024b08:	e28db004 	add	fp, sp, #4
80024b0c:	e24dd018 	sub	sp, sp, #24
80024b10:	e50b0010 	str	r0, [fp, #-16]
80024b14:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80024b18:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80024b1c:	e51b3010 	ldr	r3, [fp, #-16]
80024b20:	e1a00003 	mov	r0, r3
80024b24:	eb000549 	bl	80026050 <acquire>
80024b28:	e3a03000 	mov	r3, #0
80024b2c:	e50b3008 	str	r3, [fp, #-8]
80024b30:	ea00002b 	b	80024be4 <pipewrite+0xe0>
80024b34:	e51b3010 	ldr	r3, [fp, #-16]
80024b38:	e593323c 	ldr	r3, [r3, #572]	@ 0x23c
80024b3c:	e3530000 	cmp	r3, #0
80024b40:	1a000004 	bne	80024b58 <pipewrite+0x54>
80024b44:	e51b3010 	ldr	r3, [fp, #-16]
80024b48:	e1a00003 	mov	r0, r3
80024b4c:	eb00054a 	bl	8002607c <release>
80024b50:	e3e03000 	mvn	r3, #0
80024b54:	ea00002e 	b	80024c14 <pipewrite+0x110>
80024b58:	e51b3010 	ldr	r3, [fp, #-16]
80024b5c:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024b60:	e1a00003 	mov	r0, r3
80024b64:	eb00042b 	bl	80025c18 <wakeup>
80024b68:	e51b3010 	ldr	r3, [fp, #-16]
80024b6c:	e2833f8e 	add	r3, r3, #568	@ 0x238
80024b70:	e51b2010 	ldr	r2, [fp, #-16]
80024b74:	e1a01002 	mov	r1, r2
80024b78:	e1a00003 	mov	r0, r3
80024b7c:	eb0003d0 	bl	80025ac4 <sleep>
80024b80:	e51b3010 	ldr	r3, [fp, #-16]
80024b84:	e5932238 	ldr	r2, [r3, #568]	@ 0x238
80024b88:	e51b3010 	ldr	r3, [fp, #-16]
80024b8c:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80024b90:	e2833c02 	add	r3, r3, #512	@ 0x200
80024b94:	e1520003 	cmp	r2, r3
80024b98:	0affffe5 	beq	80024b34 <pipewrite+0x30>
80024b9c:	e51b3008 	ldr	r3, [fp, #-8]
80024ba0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80024ba4:	e0822003 	add	r2, r2, r3
80024ba8:	e51b3010 	ldr	r3, [fp, #-16]
80024bac:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80024bb0:	e2830001 	add	r0, r3, #1
80024bb4:	e51b1010 	ldr	r1, [fp, #-16]
80024bb8:	e5810238 	str	r0, [r1, #568]	@ 0x238
80024bbc:	e1a03b83 	lsl	r3, r3, #23
80024bc0:	e1a03ba3 	lsr	r3, r3, #23
80024bc4:	e5d21000 	ldrb	r1, [r2]
80024bc8:	e51b2010 	ldr	r2, [fp, #-16]
80024bcc:	e0823003 	add	r3, r2, r3
80024bd0:	e1a02001 	mov	r2, r1
80024bd4:	e5c32034 	strb	r2, [r3, #52]	@ 0x34
80024bd8:	e51b3008 	ldr	r3, [fp, #-8]
80024bdc:	e2833001 	add	r3, r3, #1
80024be0:	e50b3008 	str	r3, [fp, #-8]
80024be4:	e51b2008 	ldr	r2, [fp, #-8]
80024be8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80024bec:	e1520003 	cmp	r2, r3
80024bf0:	baffffe2 	blt	80024b80 <pipewrite+0x7c>
80024bf4:	e51b3010 	ldr	r3, [fp, #-16]
80024bf8:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024bfc:	e1a00003 	mov	r0, r3
80024c00:	eb000404 	bl	80025c18 <wakeup>
80024c04:	e51b3010 	ldr	r3, [fp, #-16]
80024c08:	e1a00003 	mov	r0, r3
80024c0c:	eb00051a 	bl	8002607c <release>
80024c10:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80024c14:	e1a00003 	mov	r0, r3
80024c18:	e24bd004 	sub	sp, fp, #4
80024c1c:	e8bd8800 	pop	{fp, pc}

80024c20 <piperead>:
80024c20:	e92d4800 	push	{fp, lr}
80024c24:	e28db004 	add	fp, sp, #4
80024c28:	e24dd018 	sub	sp, sp, #24
80024c2c:	e50b0010 	str	r0, [fp, #-16]
80024c30:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80024c34:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80024c38:	e51b3010 	ldr	r3, [fp, #-16]
80024c3c:	e1a00003 	mov	r0, r3
80024c40:	eb000502 	bl	80026050 <acquire>
80024c44:	ea00000f 	b	80024c88 <piperead+0x68>
80024c48:	e59f310c 	ldr	r3, [pc, #268]	@ 80024d5c <piperead+0x13c>
80024c4c:	e5933000 	ldr	r3, [r3]
80024c50:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80024c54:	e3530000 	cmp	r3, #0
80024c58:	0a000004 	beq	80024c70 <piperead+0x50>
80024c5c:	e51b3010 	ldr	r3, [fp, #-16]
80024c60:	e1a00003 	mov	r0, r3
80024c64:	eb000504 	bl	8002607c <release>
80024c68:	e3e03000 	mvn	r3, #0
80024c6c:	ea000037 	b	80024d50 <piperead+0x130>
80024c70:	e51b3010 	ldr	r3, [fp, #-16]
80024c74:	e2833f8d 	add	r3, r3, #564	@ 0x234
80024c78:	e51b2010 	ldr	r2, [fp, #-16]
80024c7c:	e1a01002 	mov	r1, r2
80024c80:	e1a00003 	mov	r0, r3
80024c84:	eb00038e 	bl	80025ac4 <sleep>
80024c88:	e51b3010 	ldr	r3, [fp, #-16]
80024c8c:	e5932234 	ldr	r2, [r3, #564]	@ 0x234
80024c90:	e51b3010 	ldr	r3, [fp, #-16]
80024c94:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80024c98:	e1520003 	cmp	r2, r3
80024c9c:	1a000003 	bne	80024cb0 <piperead+0x90>
80024ca0:	e51b3010 	ldr	r3, [fp, #-16]
80024ca4:	e5933240 	ldr	r3, [r3, #576]	@ 0x240
80024ca8:	e3530000 	cmp	r3, #0
80024cac:	1affffe5 	bne	80024c48 <piperead+0x28>
80024cb0:	e3a03000 	mov	r3, #0
80024cb4:	e50b3008 	str	r3, [fp, #-8]
80024cb8:	ea000016 	b	80024d18 <piperead+0xf8>
80024cbc:	e51b3010 	ldr	r3, [fp, #-16]
80024cc0:	e5932234 	ldr	r2, [r3, #564]	@ 0x234
80024cc4:	e51b3010 	ldr	r3, [fp, #-16]
80024cc8:	e5933238 	ldr	r3, [r3, #568]	@ 0x238
80024ccc:	e1520003 	cmp	r2, r3
80024cd0:	0a000015 	beq	80024d2c <piperead+0x10c>
80024cd4:	e51b3010 	ldr	r3, [fp, #-16]
80024cd8:	e5933234 	ldr	r3, [r3, #564]	@ 0x234
80024cdc:	e2831001 	add	r1, r3, #1
80024ce0:	e51b2010 	ldr	r2, [fp, #-16]
80024ce4:	e5821234 	str	r1, [r2, #564]	@ 0x234
80024ce8:	e1a03b83 	lsl	r3, r3, #23
80024cec:	e1a03ba3 	lsr	r3, r3, #23
80024cf0:	e51b2008 	ldr	r2, [fp, #-8]
80024cf4:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80024cf8:	e0812002 	add	r2, r1, r2
80024cfc:	e51b1010 	ldr	r1, [fp, #-16]
80024d00:	e0813003 	add	r3, r1, r3
80024d04:	e5d33034 	ldrb	r3, [r3, #52]	@ 0x34
80024d08:	e5c23000 	strb	r3, [r2]
80024d0c:	e51b3008 	ldr	r3, [fp, #-8]
80024d10:	e2833001 	add	r3, r3, #1
80024d14:	e50b3008 	str	r3, [fp, #-8]
80024d18:	e51b2008 	ldr	r2, [fp, #-8]
80024d1c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80024d20:	e1520003 	cmp	r2, r3
80024d24:	baffffe4 	blt	80024cbc <piperead+0x9c>
80024d28:	ea000000 	b	80024d30 <piperead+0x110>
80024d2c:	e1a00000 	nop			@ (mov r0, r0)
80024d30:	e51b3010 	ldr	r3, [fp, #-16]
80024d34:	e2833f8e 	add	r3, r3, #568	@ 0x238
80024d38:	e1a00003 	mov	r0, r3
80024d3c:	eb0003b5 	bl	80025c18 <wakeup>
80024d40:	e51b3010 	ldr	r3, [fp, #-16]
80024d44:	e1a00003 	mov	r0, r3
80024d48:	eb0004cb 	bl	8002607c <release>
80024d4c:	e51b3008 	ldr	r3, [fp, #-8]
80024d50:	e1a00003 	mov	r0, r3
80024d54:	e24bd004 	sub	sp, fp, #4
80024d58:	e8bd8800 	pop	{fp, pc}
80024d5c:	800b003c 	.word	0x800b003c

80024d60 <rand>:
80024d60:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80024d64:	e28db000 	add	fp, sp, #0
80024d68:	e59f3034 	ldr	r3, [pc, #52]	@ 80024da4 <rand+0x44>
80024d6c:	e5933000 	ldr	r3, [r3]
80024d70:	e59f2030 	ldr	r2, [pc, #48]	@ 80024da8 <rand+0x48>
80024d74:	e0030392 	mul	r3, r2, r3
80024d78:	e2833a03 	add	r3, r3, #12288	@ 0x3000
80024d7c:	e2833039 	add	r3, r3, #57	@ 0x39
80024d80:	e3c33102 	bic	r3, r3, #-2147483648	@ 0x80000000
80024d84:	e59f2018 	ldr	r2, [pc, #24]	@ 80024da4 <rand+0x44>
80024d88:	e5823000 	str	r3, [r2]
80024d8c:	e59f3010 	ldr	r3, [pc, #16]	@ 80024da4 <rand+0x44>
80024d90:	e5933000 	ldr	r3, [r3]
80024d94:	e1a00003 	mov	r0, r3
80024d98:	e28bd000 	add	sp, fp, #0
80024d9c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80024da0:	e12fff1e 	bx	lr
80024da4:	8002a014 	.word	0x8002a014
80024da8:	41c64e6d 	.word	0x41c64e6d

80024dac <pinit>:
80024dac:	e92d4800 	push	{fp, lr}
80024db0:	e28db004 	add	fp, sp, #4
80024db4:	e59f100c 	ldr	r1, [pc, #12]	@ 80024dc8 <pinit+0x1c>
80024db8:	e59f000c 	ldr	r0, [pc, #12]	@ 80024dcc <pinit+0x20>
80024dbc:	eb000491 	bl	80026008 <initlock>
80024dc0:	e1a00000 	nop			@ (mov r0, r0)
80024dc4:	e8bd8800 	pop	{fp, pc}
80024dc8:	80029698 	.word	0x80029698
80024dcc:	800ad604 	.word	0x800ad604

80024dd0 <allocproc>:
80024dd0:	e92d4800 	push	{fp, lr}
80024dd4:	e28db004 	add	fp, sp, #4
80024dd8:	e24dd008 	sub	sp, sp, #8
80024ddc:	e59f0188 	ldr	r0, [pc, #392]	@ 80024f6c <allocproc+0x19c>
80024de0:	eb00049a 	bl	80026050 <acquire>
80024de4:	e59f3184 	ldr	r3, [pc, #388]	@ 80024f70 <allocproc+0x1a0>
80024de8:	e50b3008 	str	r3, [fp, #-8]
80024dec:	ea000006 	b	80024e0c <allocproc+0x3c>
80024df0:	e51b3008 	ldr	r3, [fp, #-8]
80024df4:	e5d3300c 	ldrb	r3, [r3, #12]
80024df8:	e3530000 	cmp	r3, #0
80024dfc:	0a00000a 	beq	80024e2c <allocproc+0x5c>
80024e00:	e51b3008 	ldr	r3, [fp, #-8]
80024e04:	e28330a8 	add	r3, r3, #168	@ 0xa8
80024e08:	e50b3008 	str	r3, [fp, #-8]
80024e0c:	e51b3008 	ldr	r3, [fp, #-8]
80024e10:	e59f215c 	ldr	r2, [pc, #348]	@ 80024f74 <allocproc+0x1a4>
80024e14:	e1530002 	cmp	r3, r2
80024e18:	3afffff4 	bcc	80024df0 <allocproc+0x20>
80024e1c:	e59f0148 	ldr	r0, [pc, #328]	@ 80024f6c <allocproc+0x19c>
80024e20:	eb000495 	bl	8002607c <release>
80024e24:	e3a03000 	mov	r3, #0
80024e28:	ea00004c 	b	80024f60 <allocproc+0x190>
80024e2c:	e1a00000 	nop			@ (mov r0, r0)
80024e30:	e51b3008 	ldr	r3, [fp, #-8]
80024e34:	e3a02001 	mov	r2, #1
80024e38:	e5c3200c 	strb	r2, [r3, #12]
80024e3c:	e59f3134 	ldr	r3, [pc, #308]	@ 80024f78 <allocproc+0x1a8>
80024e40:	e5933000 	ldr	r3, [r3]
80024e44:	e2832001 	add	r2, r3, #1
80024e48:	e59f1128 	ldr	r1, [pc, #296]	@ 80024f78 <allocproc+0x1a8>
80024e4c:	e5812000 	str	r2, [r1]
80024e50:	e51b2008 	ldr	r2, [fp, #-8]
80024e54:	e5823010 	str	r3, [r2, #16]
80024e58:	e51b3008 	ldr	r3, [fp, #-8]
80024e5c:	e3a02001 	mov	r2, #1
80024e60:	e5832080 	str	r2, [r3, #128]	@ 0x80
80024e64:	e51b3008 	ldr	r3, [fp, #-8]
80024e68:	e3a02000 	mov	r2, #0
80024e6c:	e5832088 	str	r2, [r3, #136]	@ 0x88
80024e70:	e51b3008 	ldr	r3, [fp, #-8]
80024e74:	e3a02000 	mov	r2, #0
80024e78:	e583208c 	str	r2, [r3, #140]	@ 0x8c
80024e7c:	e59f00e8 	ldr	r0, [pc, #232]	@ 80024f6c <allocproc+0x19c>
80024e80:	eb00047d 	bl	8002607c <release>
80024e84:	ebfff1e9 	bl	80021630 <alloc_page>
80024e88:	e1a02000 	mov	r2, r0
80024e8c:	e51b3008 	ldr	r3, [fp, #-8]
80024e90:	e5832008 	str	r2, [r3, #8]
80024e94:	e51b3008 	ldr	r3, [fp, #-8]
80024e98:	e5933008 	ldr	r3, [r3, #8]
80024e9c:	e3530000 	cmp	r3, #0
80024ea0:	1a000004 	bne	80024eb8 <allocproc+0xe8>
80024ea4:	e51b3008 	ldr	r3, [fp, #-8]
80024ea8:	e3a02000 	mov	r2, #0
80024eac:	e5c3200c 	strb	r2, [r3, #12]
80024eb0:	e3a03000 	mov	r3, #0
80024eb4:	ea000029 	b	80024f60 <allocproc+0x190>
80024eb8:	e51b3008 	ldr	r3, [fp, #-8]
80024ebc:	e5933008 	ldr	r3, [r3, #8]
80024ec0:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80024ec4:	e50b300c 	str	r3, [fp, #-12]
80024ec8:	e51b300c 	ldr	r3, [fp, #-12]
80024ecc:	e2433048 	sub	r3, r3, #72	@ 0x48
80024ed0:	e50b300c 	str	r3, [fp, #-12]
80024ed4:	e51b3008 	ldr	r3, [fp, #-8]
80024ed8:	e51b200c 	ldr	r2, [fp, #-12]
80024edc:	e5832018 	str	r2, [r3, #24]
80024ee0:	e51b300c 	ldr	r3, [fp, #-12]
80024ee4:	e2433004 	sub	r3, r3, #4
80024ee8:	e50b300c 	str	r3, [fp, #-12]
80024eec:	e59f2088 	ldr	r2, [pc, #136]	@ 80024f7c <allocproc+0x1ac>
80024ef0:	e51b300c 	ldr	r3, [fp, #-12]
80024ef4:	e5832000 	str	r2, [r3]
80024ef8:	e51b300c 	ldr	r3, [fp, #-12]
80024efc:	e2433004 	sub	r3, r3, #4
80024f00:	e50b300c 	str	r3, [fp, #-12]
80024f04:	e51b3008 	ldr	r3, [fp, #-8]
80024f08:	e5933008 	ldr	r3, [r3, #8]
80024f0c:	e2832a01 	add	r2, r3, #4096	@ 0x1000
80024f10:	e51b300c 	ldr	r3, [fp, #-12]
80024f14:	e5832000 	str	r2, [r3]
80024f18:	e51b300c 	ldr	r3, [fp, #-12]
80024f1c:	e2433028 	sub	r3, r3, #40	@ 0x28
80024f20:	e50b300c 	str	r3, [fp, #-12]
80024f24:	e51b3008 	ldr	r3, [fp, #-8]
80024f28:	e51b200c 	ldr	r2, [fp, #-12]
80024f2c:	e583201c 	str	r2, [r3, #28]
80024f30:	e51b3008 	ldr	r3, [fp, #-8]
80024f34:	e593301c 	ldr	r3, [r3, #28]
80024f38:	e3a02028 	mov	r2, #40	@ 0x28
80024f3c:	e3a01000 	mov	r1, #0
80024f40:	e1a00003 	mov	r0, r3
80024f44:	ebffec2d 	bl	80020000 <memset>
80024f48:	e59f2030 	ldr	r2, [pc, #48]	@ 80024f80 <allocproc+0x1b0>
80024f4c:	e51b3008 	ldr	r3, [fp, #-8]
80024f50:	e593301c 	ldr	r3, [r3, #28]
80024f54:	e2822004 	add	r2, r2, #4
80024f58:	e5832024 	str	r2, [r3, #36]	@ 0x24
80024f5c:	e51b3008 	ldr	r3, [fp, #-8]
80024f60:	e1a00003 	mov	r0, r3
80024f64:	e24bd004 	sub	sp, fp, #4
80024f68:	e8bd8800 	pop	{fp, pc}
80024f6c:	800ad604 	.word	0x800ad604
80024f70:	800ad638 	.word	0x800ad638
80024f74:	800b0038 	.word	0x800b0038
80024f78:	8002a018 	.word	0x8002a018
80024f7c:	80027788 	.word	0x80027788
80024f80:	80025a84 	.word	0x80025a84

80024f84 <userinit>:
80024f84:	e92d4810 	push	{r4, fp, lr}
80024f88:	e28db008 	add	fp, sp, #8
80024f8c:	e24dd00c 	sub	sp, sp, #12
80024f90:	ebffff8e 	bl	80024dd0 <allocproc>
80024f94:	e50b0010 	str	r0, [fp, #-16]
80024f98:	e59f2100 	ldr	r2, [pc, #256]	@ 800250a0 <userinit+0x11c>
80024f9c:	e51b3010 	ldr	r3, [fp, #-16]
80024fa0:	e5823000 	str	r3, [r2]
80024fa4:	eb000c26 	bl	80028044 <kpt_alloc>
80024fa8:	e1a02000 	mov	r2, r0
80024fac:	e51b3010 	ldr	r3, [fp, #-16]
80024fb0:	e5832004 	str	r2, [r3, #4]
80024fb4:	e51b3010 	ldr	r3, [fp, #-16]
80024fb8:	e5933004 	ldr	r3, [r3, #4]
80024fbc:	e3530000 	cmp	r3, #0
80024fc0:	1a000001 	bne	80024fcc <userinit+0x48>
80024fc4:	e59f00d8 	ldr	r0, [pc, #216]	@ 800250a4 <userinit+0x120>
80024fc8:	ebfff2bb 	bl	80021abc <panic>
80024fcc:	e51b3010 	ldr	r3, [fp, #-16]
80024fd0:	e5933004 	ldr	r3, [r3, #4]
80024fd4:	e59f20cc 	ldr	r2, [pc, #204]	@ 800250a8 <userinit+0x124>
80024fd8:	e59f10cc 	ldr	r1, [pc, #204]	@ 800250ac <userinit+0x128>
80024fdc:	e1a00003 	mov	r0, r3
80024fe0:	eb000cd5 	bl	8002833c <inituvm>
80024fe4:	e51b3010 	ldr	r3, [fp, #-16]
80024fe8:	e3a02a01 	mov	r2, #4096	@ 0x1000
80024fec:	e5832000 	str	r2, [r3]
80024ff0:	e51b3010 	ldr	r3, [fp, #-16]
80024ff4:	e5933018 	ldr	r3, [r3, #24]
80024ff8:	e3a02048 	mov	r2, #72	@ 0x48
80024ffc:	e3a01000 	mov	r1, #0
80025000:	e1a00003 	mov	r0, r3
80025004:	ebffebfd 	bl	80020000 <memset>
80025008:	e51b3010 	ldr	r3, [fp, #-16]
8002500c:	e5933018 	ldr	r3, [r3, #24]
80025010:	e3a02000 	mov	r2, #0
80025014:	e5832008 	str	r2, [r3, #8]
80025018:	e51b3010 	ldr	r3, [fp, #-16]
8002501c:	e5934018 	ldr	r4, [r3, #24]
80025020:	ebffed62 	bl	800205b0 <spsr_usr>
80025024:	e1a03000 	mov	r3, r0
80025028:	e584300c 	str	r3, [r4, #12]
8002502c:	e51b3010 	ldr	r3, [fp, #-16]
80025030:	e5933018 	ldr	r3, [r3, #24]
80025034:	e3a02a01 	mov	r2, #4096	@ 0x1000
80025038:	e5832000 	str	r2, [r3]
8002503c:	e51b3010 	ldr	r3, [fp, #-16]
80025040:	e5933018 	ldr	r3, [r3, #24]
80025044:	e3a02000 	mov	r2, #0
80025048:	e5832004 	str	r2, [r3, #4]
8002504c:	e51b3010 	ldr	r3, [fp, #-16]
80025050:	e5933018 	ldr	r3, [r3, #24]
80025054:	e3a02000 	mov	r2, #0
80025058:	e5832044 	str	r2, [r3, #68]	@ 0x44
8002505c:	e51b3010 	ldr	r3, [fp, #-16]
80025060:	e283306c 	add	r3, r3, #108	@ 0x6c
80025064:	e3a02010 	mov	r2, #16
80025068:	e59f1040 	ldr	r1, [pc, #64]	@ 800250b0 <userinit+0x12c>
8002506c:	e1a00003 	mov	r0, r3
80025070:	ebffecf6 	bl	80020450 <safestrcpy>
80025074:	e59f0038 	ldr	r0, [pc, #56]	@ 800250b4 <userinit+0x130>
80025078:	ebfffbf4 	bl	80024050 <namei>
8002507c:	e1a02000 	mov	r2, r0
80025080:	e51b3010 	ldr	r3, [fp, #-16]
80025084:	e5832068 	str	r2, [r3, #104]	@ 0x68
80025088:	e51b3010 	ldr	r3, [fp, #-16]
8002508c:	e3a02003 	mov	r2, #3
80025090:	e5c3200c 	strb	r2, [r3, #12]
80025094:	e1a00000 	nop			@ (mov r0, r0)
80025098:	e24bd008 	sub	sp, fp, #8
8002509c:	e8bd8810 	pop	{r4, fp, pc}
800250a0:	800b0038 	.word	0x800b0038
800250a4:	800296a0 	.word	0x800296a0
800250a8:	00000034 	.word	0x00000034
800250ac:	8002a08c 	.word	0x8002a08c
800250b0:	800296b8 	.word	0x800296b8
800250b4:	800296c4 	.word	0x800296c4

800250b8 <growproc>:
800250b8:	e92d4800 	push	{fp, lr}
800250bc:	e28db004 	add	fp, sp, #4
800250c0:	e24dd010 	sub	sp, sp, #16
800250c4:	e50b0010 	str	r0, [fp, #-16]
800250c8:	e59f30d0 	ldr	r3, [pc, #208]	@ 800251a0 <growproc+0xe8>
800250cc:	e5933000 	ldr	r3, [r3]
800250d0:	e5933000 	ldr	r3, [r3]
800250d4:	e50b3008 	str	r3, [fp, #-8]
800250d8:	e51b3010 	ldr	r3, [fp, #-16]
800250dc:	e3530000 	cmp	r3, #0
800250e0:	da00000f 	ble	80025124 <growproc+0x6c>
800250e4:	e59f30b4 	ldr	r3, [pc, #180]	@ 800251a0 <growproc+0xe8>
800250e8:	e5933000 	ldr	r3, [r3]
800250ec:	e5930004 	ldr	r0, [r3, #4]
800250f0:	e51b2010 	ldr	r2, [fp, #-16]
800250f4:	e51b3008 	ldr	r3, [fp, #-8]
800250f8:	e0823003 	add	r3, r2, r3
800250fc:	e1a02003 	mov	r2, r3
80025100:	e51b1008 	ldr	r1, [fp, #-8]
80025104:	eb000cfa 	bl	800284f4 <allocuvm>
80025108:	e1a03000 	mov	r3, r0
8002510c:	e50b3008 	str	r3, [fp, #-8]
80025110:	e51b3008 	ldr	r3, [fp, #-8]
80025114:	e3530000 	cmp	r3, #0
80025118:	1a000014 	bne	80025170 <growproc+0xb8>
8002511c:	e3e03000 	mvn	r3, #0
80025120:	ea00001b 	b	80025194 <growproc+0xdc>
80025124:	e51b3010 	ldr	r3, [fp, #-16]
80025128:	e3530000 	cmp	r3, #0
8002512c:	aa00000f 	bge	80025170 <growproc+0xb8>
80025130:	e59f3068 	ldr	r3, [pc, #104]	@ 800251a0 <growproc+0xe8>
80025134:	e5933000 	ldr	r3, [r3]
80025138:	e5930004 	ldr	r0, [r3, #4]
8002513c:	e51b2010 	ldr	r2, [fp, #-16]
80025140:	e51b3008 	ldr	r3, [fp, #-8]
80025144:	e0823003 	add	r3, r2, r3
80025148:	e1a02003 	mov	r2, r3
8002514c:	e51b1008 	ldr	r1, [fp, #-8]
80025150:	eb000d26 	bl	800285f0 <deallocuvm>
80025154:	e1a03000 	mov	r3, r0
80025158:	e50b3008 	str	r3, [fp, #-8]
8002515c:	e51b3008 	ldr	r3, [fp, #-8]
80025160:	e3530000 	cmp	r3, #0
80025164:	1a000001 	bne	80025170 <growproc+0xb8>
80025168:	e3e03000 	mvn	r3, #0
8002516c:	ea000008 	b	80025194 <growproc+0xdc>
80025170:	e59f3028 	ldr	r3, [pc, #40]	@ 800251a0 <growproc+0xe8>
80025174:	e5933000 	ldr	r3, [r3]
80025178:	e51b2008 	ldr	r2, [fp, #-8]
8002517c:	e5832000 	str	r2, [r3]
80025180:	e59f3018 	ldr	r3, [pc, #24]	@ 800251a0 <growproc+0xe8>
80025184:	e5933000 	ldr	r3, [r3]
80025188:	e1a00003 	mov	r0, r3
8002518c:	eb000c53 	bl	800282e0 <switchuvm>
80025190:	e3a03000 	mov	r3, #0
80025194:	e1a00003 	mov	r0, r3
80025198:	e24bd004 	sub	sp, fp, #4
8002519c:	e8bd8800 	pop	{fp, pc}
800251a0:	800b003c 	.word	0x800b003c

800251a4 <fork>:
800251a4:	e92d4800 	push	{fp, lr}
800251a8:	e28db004 	add	fp, sp, #4
800251ac:	e24dd010 	sub	sp, sp, #16
800251b0:	ebffff06 	bl	80024dd0 <allocproc>
800251b4:	e50b000c 	str	r0, [fp, #-12]
800251b8:	e51b300c 	ldr	r3, [fp, #-12]
800251bc:	e3530000 	cmp	r3, #0
800251c0:	1a000001 	bne	800251cc <fork+0x28>
800251c4:	e3e03000 	mvn	r3, #0
800251c8:	ea000070 	b	80025390 <fork+0x1ec>
800251cc:	e59f31c8 	ldr	r3, [pc, #456]	@ 8002539c <fork+0x1f8>
800251d0:	e5933000 	ldr	r3, [r3]
800251d4:	e5932004 	ldr	r2, [r3, #4]
800251d8:	e59f31bc 	ldr	r3, [pc, #444]	@ 8002539c <fork+0x1f8>
800251dc:	e5933000 	ldr	r3, [r3]
800251e0:	e5933000 	ldr	r3, [r3]
800251e4:	e1a01003 	mov	r1, r3
800251e8:	e1a00002 	mov	r0, r2
800251ec:	eb000d8e 	bl	8002882c <copyuvm>
800251f0:	e1a02000 	mov	r2, r0
800251f4:	e51b300c 	ldr	r3, [fp, #-12]
800251f8:	e5832004 	str	r2, [r3, #4]
800251fc:	e51b300c 	ldr	r3, [fp, #-12]
80025200:	e5933004 	ldr	r3, [r3, #4]
80025204:	e3530000 	cmp	r3, #0
80025208:	1a00000b 	bne	8002523c <fork+0x98>
8002520c:	e51b300c 	ldr	r3, [fp, #-12]
80025210:	e5933008 	ldr	r3, [r3, #8]
80025214:	e1a00003 	mov	r0, r3
80025218:	ebfff0fa 	bl	80021608 <free_page>
8002521c:	e51b300c 	ldr	r3, [fp, #-12]
80025220:	e3a02000 	mov	r2, #0
80025224:	e5832008 	str	r2, [r3, #8]
80025228:	e51b300c 	ldr	r3, [fp, #-12]
8002522c:	e3a02000 	mov	r2, #0
80025230:	e5c3200c 	strb	r2, [r3, #12]
80025234:	e3e03000 	mvn	r3, #0
80025238:	ea000054 	b	80025390 <fork+0x1ec>
8002523c:	e59f3158 	ldr	r3, [pc, #344]	@ 8002539c <fork+0x1f8>
80025240:	e5933000 	ldr	r3, [r3]
80025244:	e5932000 	ldr	r2, [r3]
80025248:	e51b300c 	ldr	r3, [fp, #-12]
8002524c:	e5832000 	str	r2, [r3]
80025250:	e59f3144 	ldr	r3, [pc, #324]	@ 8002539c <fork+0x1f8>
80025254:	e5932000 	ldr	r2, [r3]
80025258:	e51b300c 	ldr	r3, [fp, #-12]
8002525c:	e5832014 	str	r2, [r3, #20]
80025260:	e59f3134 	ldr	r3, [pc, #308]	@ 8002539c <fork+0x1f8>
80025264:	e5933000 	ldr	r3, [r3]
80025268:	e5932018 	ldr	r2, [r3, #24]
8002526c:	e51b300c 	ldr	r3, [fp, #-12]
80025270:	e5933018 	ldr	r3, [r3, #24]
80025274:	e1a00003 	mov	r0, r3
80025278:	e1a01002 	mov	r1, r2
8002527c:	e3a03048 	mov	r3, #72	@ 0x48
80025280:	e1a02003 	mov	r2, r3
80025284:	ebffec0e 	bl	800202c4 <memcpy>
80025288:	e59f310c 	ldr	r3, [pc, #268]	@ 8002539c <fork+0x1f8>
8002528c:	e5933000 	ldr	r3, [r3]
80025290:	e5932080 	ldr	r2, [r3, #128]	@ 0x80
80025294:	e51b300c 	ldr	r3, [fp, #-12]
80025298:	e5832080 	str	r2, [r3, #128]	@ 0x80
8002529c:	e51b300c 	ldr	r3, [fp, #-12]
800252a0:	e3a02000 	mov	r2, #0
800252a4:	e5832088 	str	r2, [r3, #136]	@ 0x88
800252a8:	e51b300c 	ldr	r3, [fp, #-12]
800252ac:	e3a02000 	mov	r2, #0
800252b0:	e583208c 	str	r2, [r3, #140]	@ 0x8c
800252b4:	e51b300c 	ldr	r3, [fp, #-12]
800252b8:	e5933018 	ldr	r3, [r3, #24]
800252bc:	e3a02000 	mov	r2, #0
800252c0:	e5832010 	str	r2, [r3, #16]
800252c4:	e3a03000 	mov	r3, #0
800252c8:	e50b3008 	str	r3, [fp, #-8]
800252cc:	ea000015 	b	80025328 <fork+0x184>
800252d0:	e59f30c4 	ldr	r3, [pc, #196]	@ 8002539c <fork+0x1f8>
800252d4:	e5933000 	ldr	r3, [r3]
800252d8:	e51b2008 	ldr	r2, [fp, #-8]
800252dc:	e282200a 	add	r2, r2, #10
800252e0:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800252e4:	e3530000 	cmp	r3, #0
800252e8:	0a00000b 	beq	8002531c <fork+0x178>
800252ec:	e59f30a8 	ldr	r3, [pc, #168]	@ 8002539c <fork+0x1f8>
800252f0:	e5933000 	ldr	r3, [r3]
800252f4:	e51b2008 	ldr	r2, [fp, #-8]
800252f8:	e282200a 	add	r2, r2, #10
800252fc:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025300:	e1a00003 	mov	r0, r3
80025304:	ebfff49a 	bl	80022574 <filedup>
80025308:	e1a01000 	mov	r1, r0
8002530c:	e51b300c 	ldr	r3, [fp, #-12]
80025310:	e51b2008 	ldr	r2, [fp, #-8]
80025314:	e282200a 	add	r2, r2, #10
80025318:	e7831102 	str	r1, [r3, r2, lsl #2]
8002531c:	e51b3008 	ldr	r3, [fp, #-8]
80025320:	e2833001 	add	r3, r3, #1
80025324:	e50b3008 	str	r3, [fp, #-8]
80025328:	e51b3008 	ldr	r3, [fp, #-8]
8002532c:	e353000f 	cmp	r3, #15
80025330:	daffffe6 	ble	800252d0 <fork+0x12c>
80025334:	e59f3060 	ldr	r3, [pc, #96]	@ 8002539c <fork+0x1f8>
80025338:	e5933000 	ldr	r3, [r3]
8002533c:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
80025340:	e1a00003 	mov	r0, r3
80025344:	ebfff75c 	bl	800230bc <idup>
80025348:	e1a02000 	mov	r2, r0
8002534c:	e51b300c 	ldr	r3, [fp, #-12]
80025350:	e5832068 	str	r2, [r3, #104]	@ 0x68
80025354:	e51b300c 	ldr	r3, [fp, #-12]
80025358:	e5933010 	ldr	r3, [r3, #16]
8002535c:	e50b3010 	str	r3, [fp, #-16]
80025360:	e51b300c 	ldr	r3, [fp, #-12]
80025364:	e3a02003 	mov	r2, #3
80025368:	e5c3200c 	strb	r2, [r3, #12]
8002536c:	e51b300c 	ldr	r3, [fp, #-12]
80025370:	e283006c 	add	r0, r3, #108	@ 0x6c
80025374:	e59f3020 	ldr	r3, [pc, #32]	@ 8002539c <fork+0x1f8>
80025378:	e5933000 	ldr	r3, [r3]
8002537c:	e283306c 	add	r3, r3, #108	@ 0x6c
80025380:	e3a02010 	mov	r2, #16
80025384:	e1a01003 	mov	r1, r3
80025388:	ebffec30 	bl	80020450 <safestrcpy>
8002538c:	e51b3010 	ldr	r3, [fp, #-16]
80025390:	e1a00003 	mov	r0, r3
80025394:	e24bd004 	sub	sp, fp, #4
80025398:	e8bd8800 	pop	{fp, pc}
8002539c:	800b003c 	.word	0x800b003c

800253a0 <exit>:
800253a0:	e92d4800 	push	{fp, lr}
800253a4:	e28db004 	add	fp, sp, #4
800253a8:	e24dd008 	sub	sp, sp, #8
800253ac:	e59f3158 	ldr	r3, [pc, #344]	@ 8002550c <exit+0x16c>
800253b0:	e5932000 	ldr	r2, [r3]
800253b4:	e59f3154 	ldr	r3, [pc, #340]	@ 80025510 <exit+0x170>
800253b8:	e5933000 	ldr	r3, [r3]
800253bc:	e1520003 	cmp	r2, r3
800253c0:	1a000001 	bne	800253cc <exit+0x2c>
800253c4:	e59f0148 	ldr	r0, [pc, #328]	@ 80025514 <exit+0x174>
800253c8:	ebfff1bb 	bl	80021abc <panic>
800253cc:	e3a03000 	mov	r3, #0
800253d0:	e50b300c 	str	r3, [fp, #-12]
800253d4:	ea000016 	b	80025434 <exit+0x94>
800253d8:	e59f312c 	ldr	r3, [pc, #300]	@ 8002550c <exit+0x16c>
800253dc:	e5933000 	ldr	r3, [r3]
800253e0:	e51b200c 	ldr	r2, [fp, #-12]
800253e4:	e282200a 	add	r2, r2, #10
800253e8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800253ec:	e3530000 	cmp	r3, #0
800253f0:	0a00000c 	beq	80025428 <exit+0x88>
800253f4:	e59f3110 	ldr	r3, [pc, #272]	@ 8002550c <exit+0x16c>
800253f8:	e5933000 	ldr	r3, [r3]
800253fc:	e51b200c 	ldr	r2, [fp, #-12]
80025400:	e282200a 	add	r2, r2, #10
80025404:	e7933102 	ldr	r3, [r3, r2, lsl #2]
80025408:	e1a00003 	mov	r0, r3
8002540c:	ebfff471 	bl	800225d8 <fileclose>
80025410:	e59f30f4 	ldr	r3, [pc, #244]	@ 8002550c <exit+0x16c>
80025414:	e5933000 	ldr	r3, [r3]
80025418:	e51b200c 	ldr	r2, [fp, #-12]
8002541c:	e282200a 	add	r2, r2, #10
80025420:	e3a01000 	mov	r1, #0
80025424:	e7831102 	str	r1, [r3, r2, lsl #2]
80025428:	e51b300c 	ldr	r3, [fp, #-12]
8002542c:	e2833001 	add	r3, r3, #1
80025430:	e50b300c 	str	r3, [fp, #-12]
80025434:	e51b300c 	ldr	r3, [fp, #-12]
80025438:	e353000f 	cmp	r3, #15
8002543c:	daffffe5 	ble	800253d8 <exit+0x38>
80025440:	e59f30c4 	ldr	r3, [pc, #196]	@ 8002550c <exit+0x16c>
80025444:	e5933000 	ldr	r3, [r3]
80025448:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
8002544c:	e1a00003 	mov	r0, r3
80025450:	ebfff7b1 	bl	8002331c <iput>
80025454:	e59f30b0 	ldr	r3, [pc, #176]	@ 8002550c <exit+0x16c>
80025458:	e5933000 	ldr	r3, [r3]
8002545c:	e3a02000 	mov	r2, #0
80025460:	e5832068 	str	r2, [r3, #104]	@ 0x68
80025464:	e59f00ac 	ldr	r0, [pc, #172]	@ 80025518 <exit+0x178>
80025468:	eb0002f8 	bl	80026050 <acquire>
8002546c:	e59f3098 	ldr	r3, [pc, #152]	@ 8002550c <exit+0x16c>
80025470:	e5933000 	ldr	r3, [r3]
80025474:	e5933014 	ldr	r3, [r3, #20]
80025478:	e1a00003 	mov	r0, r3
8002547c:	eb0001c4 	bl	80025b94 <wakeup1>
80025480:	e59f3094 	ldr	r3, [pc, #148]	@ 8002551c <exit+0x17c>
80025484:	e50b3008 	str	r3, [fp, #-8]
80025488:	ea000014 	b	800254e0 <exit+0x140>
8002548c:	e51b3008 	ldr	r3, [fp, #-8]
80025490:	e5932014 	ldr	r2, [r3, #20]
80025494:	e59f3070 	ldr	r3, [pc, #112]	@ 8002550c <exit+0x16c>
80025498:	e5933000 	ldr	r3, [r3]
8002549c:	e1520003 	cmp	r2, r3
800254a0:	1a00000b 	bne	800254d4 <exit+0x134>
800254a4:	e59f3064 	ldr	r3, [pc, #100]	@ 80025510 <exit+0x170>
800254a8:	e5932000 	ldr	r2, [r3]
800254ac:	e51b3008 	ldr	r3, [fp, #-8]
800254b0:	e5832014 	str	r2, [r3, #20]
800254b4:	e51b3008 	ldr	r3, [fp, #-8]
800254b8:	e5d3300c 	ldrb	r3, [r3, #12]
800254bc:	e3530005 	cmp	r3, #5
800254c0:	1a000003 	bne	800254d4 <exit+0x134>
800254c4:	e59f3044 	ldr	r3, [pc, #68]	@ 80025510 <exit+0x170>
800254c8:	e5933000 	ldr	r3, [r3]
800254cc:	e1a00003 	mov	r0, r3
800254d0:	eb0001af 	bl	80025b94 <wakeup1>
800254d4:	e51b3008 	ldr	r3, [fp, #-8]
800254d8:	e28330a8 	add	r3, r3, #168	@ 0xa8
800254dc:	e50b3008 	str	r3, [fp, #-8]
800254e0:	e51b3008 	ldr	r3, [fp, #-8]
800254e4:	e59f2034 	ldr	r2, [pc, #52]	@ 80025520 <exit+0x180>
800254e8:	e1530002 	cmp	r3, r2
800254ec:	3affffe6 	bcc	8002548c <exit+0xec>
800254f0:	e59f3014 	ldr	r3, [pc, #20]	@ 8002550c <exit+0x16c>
800254f4:	e5933000 	ldr	r3, [r3]
800254f8:	e3a02005 	mov	r2, #5
800254fc:	e5c3200c 	strb	r2, [r3, #12]
80025500:	eb000117 	bl	80025964 <sched>
80025504:	e59f0018 	ldr	r0, [pc, #24]	@ 80025524 <exit+0x184>
80025508:	ebfff16b 	bl	80021abc <panic>
8002550c:	800b003c 	.word	0x800b003c
80025510:	800b0038 	.word	0x800b0038
80025514:	800296c8 	.word	0x800296c8
80025518:	800ad604 	.word	0x800ad604
8002551c:	800ad638 	.word	0x800ad638
80025520:	800b0038 	.word	0x800b0038
80025524:	800296d8 	.word	0x800296d8

80025528 <wait>:
80025528:	e92d4800 	push	{fp, lr}
8002552c:	e28db004 	add	fp, sp, #4
80025530:	e24dd010 	sub	sp, sp, #16
80025534:	e59f013c 	ldr	r0, [pc, #316]	@ 80025678 <wait+0x150>
80025538:	eb0002c4 	bl	80026050 <acquire>
8002553c:	e3a03000 	mov	r3, #0
80025540:	e50b300c 	str	r3, [fp, #-12]
80025544:	e59f3130 	ldr	r3, [pc, #304]	@ 8002567c <wait+0x154>
80025548:	e50b3008 	str	r3, [fp, #-8]
8002554c:	ea000030 	b	80025614 <wait+0xec>
80025550:	e51b3008 	ldr	r3, [fp, #-8]
80025554:	e5932014 	ldr	r2, [r3, #20]
80025558:	e59f3120 	ldr	r3, [pc, #288]	@ 80025680 <wait+0x158>
8002555c:	e5933000 	ldr	r3, [r3]
80025560:	e1520003 	cmp	r2, r3
80025564:	1a000026 	bne	80025604 <wait+0xdc>
80025568:	e3a03001 	mov	r3, #1
8002556c:	e50b300c 	str	r3, [fp, #-12]
80025570:	e51b3008 	ldr	r3, [fp, #-8]
80025574:	e5d3300c 	ldrb	r3, [r3, #12]
80025578:	e3530005 	cmp	r3, #5
8002557c:	1a000021 	bne	80025608 <wait+0xe0>
80025580:	e51b3008 	ldr	r3, [fp, #-8]
80025584:	e5933010 	ldr	r3, [r3, #16]
80025588:	e50b3010 	str	r3, [fp, #-16]
8002558c:	e51b3008 	ldr	r3, [fp, #-8]
80025590:	e5933008 	ldr	r3, [r3, #8]
80025594:	e1a00003 	mov	r0, r3
80025598:	ebfff01a 	bl	80021608 <free_page>
8002559c:	e51b3008 	ldr	r3, [fp, #-8]
800255a0:	e3a02000 	mov	r2, #0
800255a4:	e5832008 	str	r2, [r3, #8]
800255a8:	e51b3008 	ldr	r3, [fp, #-8]
800255ac:	e5933004 	ldr	r3, [r3, #4]
800255b0:	e1a00003 	mov	r0, r3
800255b4:	eb000c53 	bl	80028708 <freevm>
800255b8:	e51b3008 	ldr	r3, [fp, #-8]
800255bc:	e3a02000 	mov	r2, #0
800255c0:	e5c3200c 	strb	r2, [r3, #12]
800255c4:	e51b3008 	ldr	r3, [fp, #-8]
800255c8:	e3a02000 	mov	r2, #0
800255cc:	e5832010 	str	r2, [r3, #16]
800255d0:	e51b3008 	ldr	r3, [fp, #-8]
800255d4:	e3a02000 	mov	r2, #0
800255d8:	e5832014 	str	r2, [r3, #20]
800255dc:	e51b3008 	ldr	r3, [fp, #-8]
800255e0:	e3a02000 	mov	r2, #0
800255e4:	e5c3206c 	strb	r2, [r3, #108]	@ 0x6c
800255e8:	e51b3008 	ldr	r3, [fp, #-8]
800255ec:	e3a02000 	mov	r2, #0
800255f0:	e5832024 	str	r2, [r3, #36]	@ 0x24
800255f4:	e59f007c 	ldr	r0, [pc, #124]	@ 80025678 <wait+0x150>
800255f8:	eb00029f 	bl	8002607c <release>
800255fc:	e51b3010 	ldr	r3, [fp, #-16]
80025600:	ea000019 	b	8002566c <wait+0x144>
80025604:	e1a00000 	nop			@ (mov r0, r0)
80025608:	e51b3008 	ldr	r3, [fp, #-8]
8002560c:	e28330a8 	add	r3, r3, #168	@ 0xa8
80025610:	e50b3008 	str	r3, [fp, #-8]
80025614:	e51b3008 	ldr	r3, [fp, #-8]
80025618:	e59f2064 	ldr	r2, [pc, #100]	@ 80025684 <wait+0x15c>
8002561c:	e1530002 	cmp	r3, r2
80025620:	3affffca 	bcc	80025550 <wait+0x28>
80025624:	e51b300c 	ldr	r3, [fp, #-12]
80025628:	e3530000 	cmp	r3, #0
8002562c:	0a000004 	beq	80025644 <wait+0x11c>
80025630:	e59f3048 	ldr	r3, [pc, #72]	@ 80025680 <wait+0x158>
80025634:	e5933000 	ldr	r3, [r3]
80025638:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
8002563c:	e3530000 	cmp	r3, #0
80025640:	0a000003 	beq	80025654 <wait+0x12c>
80025644:	e59f002c 	ldr	r0, [pc, #44]	@ 80025678 <wait+0x150>
80025648:	eb00028b 	bl	8002607c <release>
8002564c:	e3e03000 	mvn	r3, #0
80025650:	ea000005 	b	8002566c <wait+0x144>
80025654:	e59f3024 	ldr	r3, [pc, #36]	@ 80025680 <wait+0x158>
80025658:	e5933000 	ldr	r3, [r3]
8002565c:	e59f1014 	ldr	r1, [pc, #20]	@ 80025678 <wait+0x150>
80025660:	e1a00003 	mov	r0, r3
80025664:	eb000116 	bl	80025ac4 <sleep>
80025668:	eaffffb3 	b	8002553c <wait+0x14>
8002566c:	e1a00003 	mov	r0, r3
80025670:	e24bd004 	sub	sp, fp, #4
80025674:	e8bd8800 	pop	{fp, pc}
80025678:	800ad604 	.word	0x800ad604
8002567c:	800ad638 	.word	0x800ad638
80025680:	800b003c 	.word	0x800b003c
80025684:	800b0038 	.word	0x800b0038

80025688 <randomgen>:
80025688:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
8002568c:	e28db000 	add	fp, sp, #0
80025690:	e59f3030 	ldr	r3, [pc, #48]	@ 800256c8 <randomgen+0x40>
80025694:	e5933000 	ldr	r3, [r3]
80025698:	e59f202c 	ldr	r2, [pc, #44]	@ 800256cc <randomgen+0x44>
8002569c:	e0020392 	mul	r2, r2, r3
800256a0:	e59f3028 	ldr	r3, [pc, #40]	@ 800256d0 <randomgen+0x48>
800256a4:	e0823003 	add	r3, r2, r3
800256a8:	e59f2018 	ldr	r2, [pc, #24]	@ 800256c8 <randomgen+0x40>
800256ac:	e5823000 	str	r3, [r2]
800256b0:	e59f3010 	ldr	r3, [pc, #16]	@ 800256c8 <randomgen+0x40>
800256b4:	e5933000 	ldr	r3, [r3]
800256b8:	e1a00003 	mov	r0, r3
800256bc:	e28bd000 	add	sp, fp, #0
800256c0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800256c4:	e12fff1e 	bx	lr
800256c8:	8002a01c 	.word	0x8002a01c
800256cc:	0019660d 	.word	0x0019660d
800256d0:	3c6ef35f 	.word	0x3c6ef35f

800256d4 <hold_lottery>:
800256d4:	e92d4800 	push	{fp, lr}
800256d8:	e28db004 	add	fp, sp, #4
800256dc:	e24dd018 	sub	sp, sp, #24
800256e0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
800256e4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800256e8:	e3530000 	cmp	r3, #0
800256ec:	ca000001 	bgt	800256f8 <hold_lottery+0x24>
800256f0:	e3a03000 	mov	r3, #0
800256f4:	ea00002d 	b	800257b0 <hold_lottery+0xdc>
800256f8:	ebffffe2 	bl	80025688 <randomgen>
800256fc:	e1a02000 	mov	r2, r0
80025700:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80025704:	e1a01003 	mov	r1, r3
80025708:	e1a00002 	mov	r0, r2
8002570c:	eb000ec2 	bl	8002921c <__aeabi_uidivmod>
80025710:	e1a03001 	mov	r3, r1
80025714:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80025718:	e3a03000 	mov	r3, #0
8002571c:	e50b3008 	str	r3, [fp, #-8]
80025720:	e59f3094 	ldr	r3, [pc, #148]	@ 800257bc <hold_lottery+0xe8>
80025724:	e50b300c 	str	r3, [fp, #-12]
80025728:	ea00001b 	b	8002579c <hold_lottery+0xc8>
8002572c:	e51b300c 	ldr	r3, [fp, #-12]
80025730:	e5d3300c 	ldrb	r3, [r3, #12]
80025734:	e3530003 	cmp	r3, #3
80025738:	1a000013 	bne	8002578c <hold_lottery+0xb8>
8002573c:	e51b300c 	ldr	r3, [fp, #-12]
80025740:	e5933080 	ldr	r3, [r3, #128]	@ 0x80
80025744:	e50b3010 	str	r3, [fp, #-16]
80025748:	e51b300c 	ldr	r3, [fp, #-12]
8002574c:	e593308c 	ldr	r3, [r3, #140]	@ 0x8c
80025750:	e3530000 	cmp	r3, #0
80025754:	da000002 	ble	80025764 <hold_lottery+0x90>
80025758:	e51b3010 	ldr	r3, [fp, #-16]
8002575c:	e1a03083 	lsl	r3, r3, #1
80025760:	e50b3010 	str	r3, [fp, #-16]
80025764:	e51b2008 	ldr	r2, [fp, #-8]
80025768:	e51b3010 	ldr	r3, [fp, #-16]
8002576c:	e0823003 	add	r3, r2, r3
80025770:	e50b3008 	str	r3, [fp, #-8]
80025774:	e51b2008 	ldr	r2, [fp, #-8]
80025778:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002577c:	e1520003 	cmp	r2, r3
80025780:	da000002 	ble	80025790 <hold_lottery+0xbc>
80025784:	e51b300c 	ldr	r3, [fp, #-12]
80025788:	ea000008 	b	800257b0 <hold_lottery+0xdc>
8002578c:	e1a00000 	nop			@ (mov r0, r0)
80025790:	e51b300c 	ldr	r3, [fp, #-12]
80025794:	e28330a8 	add	r3, r3, #168	@ 0xa8
80025798:	e50b300c 	str	r3, [fp, #-12]
8002579c:	e51b300c 	ldr	r3, [fp, #-12]
800257a0:	e59f2018 	ldr	r2, [pc, #24]	@ 800257c0 <hold_lottery+0xec>
800257a4:	e1530002 	cmp	r3, r2
800257a8:	3affffdf 	bcc	8002572c <hold_lottery+0x58>
800257ac:	e3a03000 	mov	r3, #0
800257b0:	e1a00003 	mov	r0, r3
800257b4:	e24bd004 	sub	sp, fp, #4
800257b8:	e8bd8800 	pop	{fp, pc}
800257bc:	800ad638 	.word	0x800ad638
800257c0:	800b0038 	.word	0x800b0038

800257c4 <scheduler>:
800257c4:	e92d4800 	push	{fp, lr}
800257c8:	e28db004 	add	fp, sp, #4
800257cc:	e24dd010 	sub	sp, sp, #16
800257d0:	ebffeb68 	bl	80020578 <sti>
800257d4:	e59f0174 	ldr	r0, [pc, #372]	@ 80025950 <scheduler+0x18c>
800257d8:	eb00021c 	bl	80026050 <acquire>
800257dc:	e3a03000 	mov	r3, #0
800257e0:	e50b300c 	str	r3, [fp, #-12]
800257e4:	e59f3168 	ldr	r3, [pc, #360]	@ 80025954 <scheduler+0x190>
800257e8:	e50b3008 	str	r3, [fp, #-8]
800257ec:	ea000016 	b	8002584c <scheduler+0x88>
800257f0:	e51b3008 	ldr	r3, [fp, #-8]
800257f4:	e5d3300c 	ldrb	r3, [r3, #12]
800257f8:	e3530003 	cmp	r3, #3
800257fc:	1a00000e 	bne	8002583c <scheduler+0x78>
80025800:	e51b3008 	ldr	r3, [fp, #-8]
80025804:	e5933080 	ldr	r3, [r3, #128]	@ 0x80
80025808:	e50b3010 	str	r3, [fp, #-16]
8002580c:	e51b3008 	ldr	r3, [fp, #-8]
80025810:	e593308c 	ldr	r3, [r3, #140]	@ 0x8c
80025814:	e3530000 	cmp	r3, #0
80025818:	da000002 	ble	80025828 <scheduler+0x64>
8002581c:	e51b3010 	ldr	r3, [fp, #-16]
80025820:	e1a03083 	lsl	r3, r3, #1
80025824:	e50b3010 	str	r3, [fp, #-16]
80025828:	e51b200c 	ldr	r2, [fp, #-12]
8002582c:	e51b3010 	ldr	r3, [fp, #-16]
80025830:	e0823003 	add	r3, r2, r3
80025834:	e50b300c 	str	r3, [fp, #-12]
80025838:	ea000000 	b	80025840 <scheduler+0x7c>
8002583c:	e1a00000 	nop			@ (mov r0, r0)
80025840:	e51b3008 	ldr	r3, [fp, #-8]
80025844:	e28330a8 	add	r3, r3, #168	@ 0xa8
80025848:	e50b3008 	str	r3, [fp, #-8]
8002584c:	e51b3008 	ldr	r3, [fp, #-8]
80025850:	e59f2100 	ldr	r2, [pc, #256]	@ 80025958 <scheduler+0x194>
80025854:	e1530002 	cmp	r3, r2
80025858:	3affffe4 	bcc	800257f0 <scheduler+0x2c>
8002585c:	e51b300c 	ldr	r3, [fp, #-12]
80025860:	e3530000 	cmp	r3, #0
80025864:	da000036 	ble	80025944 <scheduler+0x180>
80025868:	e51b000c 	ldr	r0, [fp, #-12]
8002586c:	ebffff98 	bl	800256d4 <hold_lottery>
80025870:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80025874:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80025878:	e3530000 	cmp	r3, #0
8002587c:	0a000019 	beq	800258e8 <scheduler+0x124>
80025880:	e59f20d4 	ldr	r2, [pc, #212]	@ 8002595c <scheduler+0x198>
80025884:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80025888:	e5823000 	str	r3, [r2]
8002588c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80025890:	eb000a92 	bl	800282e0 <switchuvm>
80025894:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80025898:	e3a02004 	mov	r2, #4
8002589c:	e5c3200c 	strb	r2, [r3, #12]
800258a0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800258a4:	e5933088 	ldr	r3, [r3, #136]	@ 0x88
800258a8:	e2832001 	add	r2, r3, #1
800258ac:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800258b0:	e5832088 	str	r2, [r3, #136]	@ 0x88
800258b4:	e59f30a4 	ldr	r3, [pc, #164]	@ 80025960 <scheduler+0x19c>
800258b8:	e5933000 	ldr	r3, [r3]
800258bc:	e2832004 	add	r2, r3, #4
800258c0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800258c4:	e593301c 	ldr	r3, [r3, #28]
800258c8:	e1a01003 	mov	r1, r3
800258cc:	e1a00002 	mov	r0, r2
800258d0:	eb0001fe 	bl	800260d0 <swtch>
800258d4:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
800258d8:	eb000a80 	bl	800282e0 <switchuvm>
800258dc:	e59f3078 	ldr	r3, [pc, #120]	@ 8002595c <scheduler+0x198>
800258e0:	e3a02000 	mov	r2, #0
800258e4:	e5832000 	str	r2, [r3]
800258e8:	e59f3064 	ldr	r3, [pc, #100]	@ 80025954 <scheduler+0x190>
800258ec:	e50b3008 	str	r3, [fp, #-8]
800258f0:	ea00000f 	b	80025934 <scheduler+0x170>
800258f4:	e51b3008 	ldr	r3, [fp, #-8]
800258f8:	e5d3300c 	ldrb	r3, [r3, #12]
800258fc:	e3530003 	cmp	r3, #3
80025900:	1a000008 	bne	80025928 <scheduler+0x164>
80025904:	e51b3008 	ldr	r3, [fp, #-8]
80025908:	e593308c 	ldr	r3, [r3, #140]	@ 0x8c
8002590c:	e3530000 	cmp	r3, #0
80025910:	da000004 	ble	80025928 <scheduler+0x164>
80025914:	e51b3008 	ldr	r3, [fp, #-8]
80025918:	e593308c 	ldr	r3, [r3, #140]	@ 0x8c
8002591c:	e2432001 	sub	r2, r3, #1
80025920:	e51b3008 	ldr	r3, [fp, #-8]
80025924:	e583208c 	str	r2, [r3, #140]	@ 0x8c
80025928:	e51b3008 	ldr	r3, [fp, #-8]
8002592c:	e28330a8 	add	r3, r3, #168	@ 0xa8
80025930:	e50b3008 	str	r3, [fp, #-8]
80025934:	e51b3008 	ldr	r3, [fp, #-8]
80025938:	e59f2018 	ldr	r2, [pc, #24]	@ 80025958 <scheduler+0x194>
8002593c:	e1530002 	cmp	r3, r2
80025940:	3affffeb 	bcc	800258f4 <scheduler+0x130>
80025944:	e59f0004 	ldr	r0, [pc, #4]	@ 80025950 <scheduler+0x18c>
80025948:	eb0001cb 	bl	8002607c <release>
8002594c:	eaffff9f 	b	800257d0 <scheduler+0xc>
80025950:	800ad604 	.word	0x800ad604
80025954:	800ad638 	.word	0x800ad638
80025958:	800b0038 	.word	0x800b0038
8002595c:	800b003c 	.word	0x800b003c
80025960:	800ad5f8 	.word	0x800ad5f8

80025964 <sched>:
80025964:	e92d4800 	push	{fp, lr}
80025968:	e28db004 	add	fp, sp, #4
8002596c:	e24dd008 	sub	sp, sp, #8
80025970:	e59f00b4 	ldr	r0, [pc, #180]	@ 80025a2c <sched+0xc8>
80025974:	eb0001cb 	bl	800260a8 <holding>
80025978:	e1a03000 	mov	r3, r0
8002597c:	e3530000 	cmp	r3, #0
80025980:	1a000001 	bne	8002598c <sched+0x28>
80025984:	e59f00a4 	ldr	r0, [pc, #164]	@ 80025a30 <sched+0xcc>
80025988:	ebfff04b 	bl	80021abc <panic>
8002598c:	e59f30a0 	ldr	r3, [pc, #160]	@ 80025a34 <sched+0xd0>
80025990:	e5933000 	ldr	r3, [r3]
80025994:	e593300c 	ldr	r3, [r3, #12]
80025998:	e3530001 	cmp	r3, #1
8002599c:	0a000001 	beq	800259a8 <sched+0x44>
800259a0:	e59f0090 	ldr	r0, [pc, #144]	@ 80025a38 <sched+0xd4>
800259a4:	ebfff044 	bl	80021abc <panic>
800259a8:	e59f308c 	ldr	r3, [pc, #140]	@ 80025a3c <sched+0xd8>
800259ac:	e5933000 	ldr	r3, [r3]
800259b0:	e5d3300c 	ldrb	r3, [r3, #12]
800259b4:	e3530004 	cmp	r3, #4
800259b8:	1a000001 	bne	800259c4 <sched+0x60>
800259bc:	e59f007c 	ldr	r0, [pc, #124]	@ 80025a40 <sched+0xdc>
800259c0:	ebfff03d 	bl	80021abc <panic>
800259c4:	ebffeb09 	bl	800205f0 <int_enabled>
800259c8:	e1a03000 	mov	r3, r0
800259cc:	e3530000 	cmp	r3, #0
800259d0:	0a000001 	beq	800259dc <sched+0x78>
800259d4:	e59f0068 	ldr	r0, [pc, #104]	@ 80025a44 <sched+0xe0>
800259d8:	ebfff037 	bl	80021abc <panic>
800259dc:	e59f3050 	ldr	r3, [pc, #80]	@ 80025a34 <sched+0xd0>
800259e0:	e5933000 	ldr	r3, [r3]
800259e4:	e5933010 	ldr	r3, [r3, #16]
800259e8:	e50b3008 	str	r3, [fp, #-8]
800259ec:	e59f3048 	ldr	r3, [pc, #72]	@ 80025a3c <sched+0xd8>
800259f0:	e5933000 	ldr	r3, [r3]
800259f4:	e283201c 	add	r2, r3, #28
800259f8:	e59f3034 	ldr	r3, [pc, #52]	@ 80025a34 <sched+0xd0>
800259fc:	e5933000 	ldr	r3, [r3]
80025a00:	e5933004 	ldr	r3, [r3, #4]
80025a04:	e1a01003 	mov	r1, r3
80025a08:	e1a00002 	mov	r0, r2
80025a0c:	eb0001af 	bl	800260d0 <swtch>
80025a10:	e59f301c 	ldr	r3, [pc, #28]	@ 80025a34 <sched+0xd0>
80025a14:	e5933000 	ldr	r3, [r3]
80025a18:	e51b2008 	ldr	r2, [fp, #-8]
80025a1c:	e5832010 	str	r2, [r3, #16]
80025a20:	e1a00000 	nop			@ (mov r0, r0)
80025a24:	e24bd004 	sub	sp, fp, #4
80025a28:	e8bd8800 	pop	{fp, pc}
80025a2c:	800ad604 	.word	0x800ad604
80025a30:	800296e4 	.word	0x800296e4
80025a34:	800ad5f8 	.word	0x800ad5f8
80025a38:	800296f8 	.word	0x800296f8
80025a3c:	800b003c 	.word	0x800b003c
80025a40:	80029704 	.word	0x80029704
80025a44:	80029714 	.word	0x80029714

80025a48 <yield>:
80025a48:	e92d4800 	push	{fp, lr}
80025a4c:	e28db004 	add	fp, sp, #4
80025a50:	e59f0024 	ldr	r0, [pc, #36]	@ 80025a7c <yield+0x34>
80025a54:	eb00017d 	bl	80026050 <acquire>
80025a58:	e59f3020 	ldr	r3, [pc, #32]	@ 80025a80 <yield+0x38>
80025a5c:	e5933000 	ldr	r3, [r3]
80025a60:	e3a02003 	mov	r2, #3
80025a64:	e5c3200c 	strb	r2, [r3, #12]
80025a68:	ebffffbd 	bl	80025964 <sched>
80025a6c:	e59f0008 	ldr	r0, [pc, #8]	@ 80025a7c <yield+0x34>
80025a70:	eb000181 	bl	8002607c <release>
80025a74:	e1a00000 	nop			@ (mov r0, r0)
80025a78:	e8bd8800 	pop	{fp, pc}
80025a7c:	800ad604 	.word	0x800ad604
80025a80:	800b003c 	.word	0x800b003c

80025a84 <forkret>:
80025a84:	e92d4800 	push	{fp, lr}
80025a88:	e28db004 	add	fp, sp, #4
80025a8c:	e59f0028 	ldr	r0, [pc, #40]	@ 80025abc <forkret+0x38>
80025a90:	eb000179 	bl	8002607c <release>
80025a94:	e59f3024 	ldr	r3, [pc, #36]	@ 80025ac0 <forkret+0x3c>
80025a98:	e5933000 	ldr	r3, [r3]
80025a9c:	e3530000 	cmp	r3, #0
80025aa0:	0a000003 	beq	80025ab4 <forkret+0x30>
80025aa4:	e59f3014 	ldr	r3, [pc, #20]	@ 80025ac0 <forkret+0x3c>
80025aa8:	e3a02000 	mov	r2, #0
80025aac:	e5832000 	str	r2, [r3]
80025ab0:	ebfff980 	bl	800240b8 <initlog>
80025ab4:	e1a00000 	nop			@ (mov r0, r0)
80025ab8:	e8bd8800 	pop	{fp, pc}
80025abc:	800ad604 	.word	0x800ad604
80025ac0:	8002a020 	.word	0x8002a020

80025ac4 <sleep>:
80025ac4:	e92d4800 	push	{fp, lr}
80025ac8:	e28db004 	add	fp, sp, #4
80025acc:	e24dd008 	sub	sp, sp, #8
80025ad0:	e50b0008 	str	r0, [fp, #-8]
80025ad4:	e50b100c 	str	r1, [fp, #-12]
80025ad8:	e59f30a4 	ldr	r3, [pc, #164]	@ 80025b84 <sleep+0xc0>
80025adc:	e5933000 	ldr	r3, [r3]
80025ae0:	e3530000 	cmp	r3, #0
80025ae4:	1a000001 	bne	80025af0 <sleep+0x2c>
80025ae8:	e59f0098 	ldr	r0, [pc, #152]	@ 80025b88 <sleep+0xc4>
80025aec:	ebffeff2 	bl	80021abc <panic>
80025af0:	e51b300c 	ldr	r3, [fp, #-12]
80025af4:	e3530000 	cmp	r3, #0
80025af8:	1a000001 	bne	80025b04 <sleep+0x40>
80025afc:	e59f0088 	ldr	r0, [pc, #136]	@ 80025b8c <sleep+0xc8>
80025b00:	ebffefed 	bl	80021abc <panic>
80025b04:	e51b300c 	ldr	r3, [fp, #-12]
80025b08:	e59f2080 	ldr	r2, [pc, #128]	@ 80025b90 <sleep+0xcc>
80025b0c:	e1530002 	cmp	r3, r2
80025b10:	0a000003 	beq	80025b24 <sleep+0x60>
80025b14:	e59f0074 	ldr	r0, [pc, #116]	@ 80025b90 <sleep+0xcc>
80025b18:	eb00014c 	bl	80026050 <acquire>
80025b1c:	e51b000c 	ldr	r0, [fp, #-12]
80025b20:	eb000155 	bl	8002607c <release>
80025b24:	e59f3058 	ldr	r3, [pc, #88]	@ 80025b84 <sleep+0xc0>
80025b28:	e5933000 	ldr	r3, [r3]
80025b2c:	e51b2008 	ldr	r2, [fp, #-8]
80025b30:	e5832020 	str	r2, [r3, #32]
80025b34:	e59f3048 	ldr	r3, [pc, #72]	@ 80025b84 <sleep+0xc0>
80025b38:	e5933000 	ldr	r3, [r3]
80025b3c:	e3a02002 	mov	r2, #2
80025b40:	e5c3200c 	strb	r2, [r3, #12]
80025b44:	ebffff86 	bl	80025964 <sched>
80025b48:	e59f3034 	ldr	r3, [pc, #52]	@ 80025b84 <sleep+0xc0>
80025b4c:	e5933000 	ldr	r3, [r3]
80025b50:	e3a02000 	mov	r2, #0
80025b54:	e5832020 	str	r2, [r3, #32]
80025b58:	e51b300c 	ldr	r3, [fp, #-12]
80025b5c:	e59f202c 	ldr	r2, [pc, #44]	@ 80025b90 <sleep+0xcc>
80025b60:	e1530002 	cmp	r3, r2
80025b64:	0a000003 	beq	80025b78 <sleep+0xb4>
80025b68:	e59f0020 	ldr	r0, [pc, #32]	@ 80025b90 <sleep+0xcc>
80025b6c:	eb000142 	bl	8002607c <release>
80025b70:	e51b000c 	ldr	r0, [fp, #-12]
80025b74:	eb000135 	bl	80026050 <acquire>
80025b78:	e1a00000 	nop			@ (mov r0, r0)
80025b7c:	e24bd004 	sub	sp, fp, #4
80025b80:	e8bd8800 	pop	{fp, pc}
80025b84:	800b003c 	.word	0x800b003c
80025b88:	80029728 	.word	0x80029728
80025b8c:	80029730 	.word	0x80029730
80025b90:	800ad604 	.word	0x800ad604

80025b94 <wakeup1>:
80025b94:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80025b98:	e28db000 	add	fp, sp, #0
80025b9c:	e24dd014 	sub	sp, sp, #20
80025ba0:	e50b0010 	str	r0, [fp, #-16]
80025ba4:	e59f3064 	ldr	r3, [pc, #100]	@ 80025c10 <wakeup1+0x7c>
80025ba8:	e50b3008 	str	r3, [fp, #-8]
80025bac:	ea00000e 	b	80025bec <wakeup1+0x58>
80025bb0:	e51b3008 	ldr	r3, [fp, #-8]
80025bb4:	e5d3300c 	ldrb	r3, [r3, #12]
80025bb8:	e3530002 	cmp	r3, #2
80025bbc:	1a000007 	bne	80025be0 <wakeup1+0x4c>
80025bc0:	e51b3008 	ldr	r3, [fp, #-8]
80025bc4:	e5933020 	ldr	r3, [r3, #32]
80025bc8:	e51b2010 	ldr	r2, [fp, #-16]
80025bcc:	e1520003 	cmp	r2, r3
80025bd0:	1a000002 	bne	80025be0 <wakeup1+0x4c>
80025bd4:	e51b3008 	ldr	r3, [fp, #-8]
80025bd8:	e3a02003 	mov	r2, #3
80025bdc:	e5c3200c 	strb	r2, [r3, #12]
80025be0:	e51b3008 	ldr	r3, [fp, #-8]
80025be4:	e28330a8 	add	r3, r3, #168	@ 0xa8
80025be8:	e50b3008 	str	r3, [fp, #-8]
80025bec:	e51b3008 	ldr	r3, [fp, #-8]
80025bf0:	e59f201c 	ldr	r2, [pc, #28]	@ 80025c14 <wakeup1+0x80>
80025bf4:	e1530002 	cmp	r3, r2
80025bf8:	3affffec 	bcc	80025bb0 <wakeup1+0x1c>
80025bfc:	e1a00000 	nop			@ (mov r0, r0)
80025c00:	e1a00000 	nop			@ (mov r0, r0)
80025c04:	e28bd000 	add	sp, fp, #0
80025c08:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80025c0c:	e12fff1e 	bx	lr
80025c10:	800ad638 	.word	0x800ad638
80025c14:	800b0038 	.word	0x800b0038

80025c18 <wakeup>:
80025c18:	e92d4800 	push	{fp, lr}
80025c1c:	e28db004 	add	fp, sp, #4
80025c20:	e24dd008 	sub	sp, sp, #8
80025c24:	e50b0008 	str	r0, [fp, #-8]
80025c28:	e59f001c 	ldr	r0, [pc, #28]	@ 80025c4c <wakeup+0x34>
80025c2c:	eb000107 	bl	80026050 <acquire>
80025c30:	e51b0008 	ldr	r0, [fp, #-8]
80025c34:	ebffffd6 	bl	80025b94 <wakeup1>
80025c38:	e59f000c 	ldr	r0, [pc, #12]	@ 80025c4c <wakeup+0x34>
80025c3c:	eb00010e 	bl	8002607c <release>
80025c40:	e1a00000 	nop			@ (mov r0, r0)
80025c44:	e24bd004 	sub	sp, fp, #4
80025c48:	e8bd8800 	pop	{fp, pc}
80025c4c:	800ad604 	.word	0x800ad604

80025c50 <sys_srand>:
80025c50:	e92d4800 	push	{fp, lr}
80025c54:	e28db004 	add	fp, sp, #4
80025c58:	e24dd008 	sub	sp, sp, #8
80025c5c:	e24b3008 	sub	r3, fp, #8
80025c60:	e1a01003 	mov	r1, r3
80025c64:	e3a00000 	mov	r0, #0
80025c68:	eb000169 	bl	80026214 <argint>
80025c6c:	e1a03000 	mov	r3, r0
80025c70:	e3530000 	cmp	r3, #0
80025c74:	aa000001 	bge	80025c80 <sys_srand+0x30>
80025c78:	e3e03000 	mvn	r3, #0
80025c7c:	ea000003 	b	80025c90 <sys_srand+0x40>
80025c80:	e51b3008 	ldr	r3, [fp, #-8]
80025c84:	e59f2010 	ldr	r2, [pc, #16]	@ 80025c9c <sys_srand+0x4c>
80025c88:	e5823000 	str	r3, [r2]
80025c8c:	e3a03000 	mov	r3, #0
80025c90:	e1a00003 	mov	r0, r3
80025c94:	e24bd004 	sub	sp, fp, #4
80025c98:	e8bd8800 	pop	{fp, pc}
80025c9c:	8002a014 	.word	0x8002a014

80025ca0 <sys_getpinfo>:
80025ca0:	e92d4800 	push	{fp, lr}
80025ca4:	e28db004 	add	fp, sp, #4
80025ca8:	e24dd010 	sub	sp, sp, #16
80025cac:	e24b3010 	sub	r3, fp, #16
80025cb0:	e3a02c05 	mov	r2, #1280	@ 0x500
80025cb4:	e1a01003 	mov	r1, r3
80025cb8:	e3a00000 	mov	r0, #0
80025cbc:	eb00016f 	bl	80026280 <argptr>
80025cc0:	e1a03000 	mov	r3, r0
80025cc4:	e3530000 	cmp	r3, #0
80025cc8:	aa000001 	bge	80025cd4 <sys_getpinfo+0x34>
80025ccc:	e3e03000 	mvn	r3, #0
80025cd0:	ea00003c 	b	80025dc8 <sys_getpinfo+0x128>
80025cd4:	e59f00f8 	ldr	r0, [pc, #248]	@ 80025dd4 <sys_getpinfo+0x134>
80025cd8:	eb0000dc 	bl	80026050 <acquire>
80025cdc:	e3a03000 	mov	r3, #0
80025ce0:	e50b3008 	str	r3, [fp, #-8]
80025ce4:	ea000031 	b	80025db0 <sys_getpinfo+0x110>
80025ce8:	e51b2008 	ldr	r2, [fp, #-8]
80025cec:	e1a03002 	mov	r3, r2
80025cf0:	e1a03083 	lsl	r3, r3, #1
80025cf4:	e0833002 	add	r3, r3, r2
80025cf8:	e1a02183 	lsl	r2, r3, #3
80025cfc:	e0422003 	sub	r2, r2, r3
80025d00:	e1a03182 	lsl	r3, r2, #3
80025d04:	e1a02003 	mov	r2, r3
80025d08:	e2823030 	add	r3, r2, #48	@ 0x30
80025d0c:	e59f20c0 	ldr	r2, [pc, #192]	@ 80025dd4 <sys_getpinfo+0x134>
80025d10:	e0833002 	add	r3, r3, r2
80025d14:	e2833004 	add	r3, r3, #4
80025d18:	e50b300c 	str	r3, [fp, #-12]
80025d1c:	e51b300c 	ldr	r3, [fp, #-12]
80025d20:	e5d3300c 	ldrb	r3, [r3, #12]
80025d24:	e3530000 	cmp	r3, #0
80025d28:	13a03001 	movne	r3, #1
80025d2c:	03a03000 	moveq	r3, #0
80025d30:	e6ef2073 	uxtb	r2, r3
80025d34:	e51b3010 	ldr	r3, [fp, #-16]
80025d38:	e1a01002 	mov	r1, r2
80025d3c:	e51b2008 	ldr	r2, [fp, #-8]
80025d40:	e7831102 	str	r1, [r3, r2, lsl #2]
80025d44:	e51b3010 	ldr	r3, [fp, #-16]
80025d48:	e51b200c 	ldr	r2, [fp, #-12]
80025d4c:	e5921010 	ldr	r1, [r2, #16]
80025d50:	e51b2008 	ldr	r2, [fp, #-8]
80025d54:	e2822040 	add	r2, r2, #64	@ 0x40
80025d58:	e7831102 	str	r1, [r3, r2, lsl #2]
80025d5c:	e51b3010 	ldr	r3, [fp, #-16]
80025d60:	e51b200c 	ldr	r2, [fp, #-12]
80025d64:	e5921080 	ldr	r1, [r2, #128]	@ 0x80
80025d68:	e51b2008 	ldr	r2, [fp, #-8]
80025d6c:	e2822080 	add	r2, r2, #128	@ 0x80
80025d70:	e7831102 	str	r1, [r3, r2, lsl #2]
80025d74:	e51b3010 	ldr	r3, [fp, #-16]
80025d78:	e51b200c 	ldr	r2, [fp, #-12]
80025d7c:	e5921088 	ldr	r1, [r2, #136]	@ 0x88
80025d80:	e51b2008 	ldr	r2, [fp, #-8]
80025d84:	e28220c0 	add	r2, r2, #192	@ 0xc0
80025d88:	e7831102 	str	r1, [r3, r2, lsl #2]
80025d8c:	e51b3010 	ldr	r3, [fp, #-16]
80025d90:	e51b200c 	ldr	r2, [fp, #-12]
80025d94:	e592108c 	ldr	r1, [r2, #140]	@ 0x8c
80025d98:	e51b2008 	ldr	r2, [fp, #-8]
80025d9c:	e2822c01 	add	r2, r2, #256	@ 0x100
80025da0:	e7831102 	str	r1, [r3, r2, lsl #2]
80025da4:	e51b3008 	ldr	r3, [fp, #-8]
80025da8:	e2833001 	add	r3, r3, #1
80025dac:	e50b3008 	str	r3, [fp, #-8]
80025db0:	e51b3008 	ldr	r3, [fp, #-8]
80025db4:	e353003f 	cmp	r3, #63	@ 0x3f
80025db8:	daffffca 	ble	80025ce8 <sys_getpinfo+0x48>
80025dbc:	e59f0010 	ldr	r0, [pc, #16]	@ 80025dd4 <sys_getpinfo+0x134>
80025dc0:	eb0000ad 	bl	8002607c <release>
80025dc4:	e3a03000 	mov	r3, #0
80025dc8:	e1a00003 	mov	r0, r3
80025dcc:	e24bd004 	sub	sp, fp, #4
80025dd0:	e8bd8800 	pop	{fp, pc}
80025dd4:	800ad604 	.word	0x800ad604

80025dd8 <procdump>:
80025dd8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80025ddc:	e28db000 	add	fp, sp, #0
80025de0:	e1a00000 	nop			@ (mov r0, r0)
80025de4:	e28bd000 	add	sp, fp, #0
80025de8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80025dec:	e12fff1e 	bx	lr

80025df0 <kill>:
80025df0:	e92d4800 	push	{fp, lr}
80025df4:	e28db004 	add	fp, sp, #4
80025df8:	e24dd010 	sub	sp, sp, #16
80025dfc:	e50b0010 	str	r0, [fp, #-16]
80025e00:	e59f008c 	ldr	r0, [pc, #140]	@ 80025e94 <kill+0xa4>
80025e04:	eb000091 	bl	80026050 <acquire>
80025e08:	e59f3088 	ldr	r3, [pc, #136]	@ 80025e98 <kill+0xa8>
80025e0c:	e50b3008 	str	r3, [fp, #-8]
80025e10:	ea000015 	b	80025e6c <kill+0x7c>
80025e14:	e51b3008 	ldr	r3, [fp, #-8]
80025e18:	e5933010 	ldr	r3, [r3, #16]
80025e1c:	e51b2010 	ldr	r2, [fp, #-16]
80025e20:	e1520003 	cmp	r2, r3
80025e24:	1a00000d 	bne	80025e60 <kill+0x70>
80025e28:	e51b3008 	ldr	r3, [fp, #-8]
80025e2c:	e3a02001 	mov	r2, #1
80025e30:	e5832024 	str	r2, [r3, #36]	@ 0x24
80025e34:	e51b3008 	ldr	r3, [fp, #-8]
80025e38:	e5d3300c 	ldrb	r3, [r3, #12]
80025e3c:	e3530002 	cmp	r3, #2
80025e40:	1a000002 	bne	80025e50 <kill+0x60>
80025e44:	e51b3008 	ldr	r3, [fp, #-8]
80025e48:	e3a02003 	mov	r2, #3
80025e4c:	e5c3200c 	strb	r2, [r3, #12]
80025e50:	e59f003c 	ldr	r0, [pc, #60]	@ 80025e94 <kill+0xa4>
80025e54:	eb000088 	bl	8002607c <release>
80025e58:	e3a03000 	mov	r3, #0
80025e5c:	ea000009 	b	80025e88 <kill+0x98>
80025e60:	e51b3008 	ldr	r3, [fp, #-8]
80025e64:	e28330a8 	add	r3, r3, #168	@ 0xa8
80025e68:	e50b3008 	str	r3, [fp, #-8]
80025e6c:	e51b3008 	ldr	r3, [fp, #-8]
80025e70:	e59f2024 	ldr	r2, [pc, #36]	@ 80025e9c <kill+0xac>
80025e74:	e1530002 	cmp	r3, r2
80025e78:	3affffe5 	bcc	80025e14 <kill+0x24>
80025e7c:	e59f0010 	ldr	r0, [pc, #16]	@ 80025e94 <kill+0xa4>
80025e80:	eb00007d 	bl	8002607c <release>
80025e84:	e3e03000 	mvn	r3, #0
80025e88:	e1a00003 	mov	r0, r3
80025e8c:	e24bd004 	sub	sp, fp, #4
80025e90:	e8bd8800 	pop	{fp, pc}
80025e94:	800ad604 	.word	0x800ad604
80025e98:	800ad638 	.word	0x800ad638
80025e9c:	800b0038 	.word	0x800b0038

80025ea0 <getprocinfo>:
80025ea0:	e92d4800 	push	{fp, lr}
80025ea4:	e28db004 	add	fp, sp, #4
80025ea8:	e24dd010 	sub	sp, sp, #16
80025eac:	e50b0010 	str	r0, [fp, #-16]
80025eb0:	e59f014c 	ldr	r0, [pc, #332]	@ 80026004 <getprocinfo+0x164>
80025eb4:	eb000065 	bl	80026050 <acquire>
80025eb8:	e3a03000 	mov	r3, #0
80025ebc:	e50b3008 	str	r3, [fp, #-8]
80025ec0:	ea000046 	b	80025fe0 <getprocinfo+0x140>
80025ec4:	e59f1138 	ldr	r1, [pc, #312]	@ 80026004 <getprocinfo+0x164>
80025ec8:	e51b2008 	ldr	r2, [fp, #-8]
80025ecc:	e1a03002 	mov	r3, r2
80025ed0:	e1a03083 	lsl	r3, r3, #1
80025ed4:	e0833002 	add	r3, r3, r2
80025ed8:	e1a02183 	lsl	r2, r3, #3
80025edc:	e0422003 	sub	r2, r2, r3
80025ee0:	e1a03182 	lsl	r3, r2, #3
80025ee4:	e1a02003 	mov	r2, r3
80025ee8:	e0813002 	add	r3, r1, r2
80025eec:	e2833040 	add	r3, r3, #64	@ 0x40
80025ef0:	e5d33000 	ldrb	r3, [r3]
80025ef4:	e3530000 	cmp	r3, #0
80025ef8:	13a03001 	movne	r3, #1
80025efc:	03a03000 	moveq	r3, #0
80025f00:	e6ef3073 	uxtb	r3, r3
80025f04:	e1a01003 	mov	r1, r3
80025f08:	e51b3010 	ldr	r3, [fp, #-16]
80025f0c:	e51b2008 	ldr	r2, [fp, #-8]
80025f10:	e7831102 	str	r1, [r3, r2, lsl #2]
80025f14:	e59f10e8 	ldr	r1, [pc, #232]	@ 80026004 <getprocinfo+0x164>
80025f18:	e51b2008 	ldr	r2, [fp, #-8]
80025f1c:	e1a03002 	mov	r3, r2
80025f20:	e1a03083 	lsl	r3, r3, #1
80025f24:	e0833002 	add	r3, r3, r2
80025f28:	e1a02183 	lsl	r2, r3, #3
80025f2c:	e0422003 	sub	r2, r2, r3
80025f30:	e1a03182 	lsl	r3, r2, #3
80025f34:	e1a02003 	mov	r2, r3
80025f38:	e0813002 	add	r3, r1, r2
80025f3c:	e2833044 	add	r3, r3, #68	@ 0x44
80025f40:	e5931000 	ldr	r1, [r3]
80025f44:	e51b3010 	ldr	r3, [fp, #-16]
80025f48:	e51b2008 	ldr	r2, [fp, #-8]
80025f4c:	e2822040 	add	r2, r2, #64	@ 0x40
80025f50:	e7831102 	str	r1, [r3, r2, lsl #2]
80025f54:	e59f10a8 	ldr	r1, [pc, #168]	@ 80026004 <getprocinfo+0x164>
80025f58:	e51b2008 	ldr	r2, [fp, #-8]
80025f5c:	e1a03002 	mov	r3, r2
80025f60:	e1a03083 	lsl	r3, r3, #1
80025f64:	e0833002 	add	r3, r3, r2
80025f68:	e1a02183 	lsl	r2, r3, #3
80025f6c:	e0422003 	sub	r2, r2, r3
80025f70:	e1a03182 	lsl	r3, r2, #3
80025f74:	e1a02003 	mov	r2, r3
80025f78:	e0813002 	add	r3, r1, r2
80025f7c:	e28330b4 	add	r3, r3, #180	@ 0xb4
80025f80:	e5931000 	ldr	r1, [r3]
80025f84:	e51b3010 	ldr	r3, [fp, #-16]
80025f88:	e51b2008 	ldr	r2, [fp, #-8]
80025f8c:	e2822080 	add	r2, r2, #128	@ 0x80
80025f90:	e7831102 	str	r1, [r3, r2, lsl #2]
80025f94:	e59f1068 	ldr	r1, [pc, #104]	@ 80026004 <getprocinfo+0x164>
80025f98:	e51b2008 	ldr	r2, [fp, #-8]
80025f9c:	e1a03002 	mov	r3, r2
80025fa0:	e1a03083 	lsl	r3, r3, #1
80025fa4:	e0833002 	add	r3, r3, r2
80025fa8:	e1a02183 	lsl	r2, r3, #3
80025fac:	e0422003 	sub	r2, r2, r3
80025fb0:	e1a03182 	lsl	r3, r2, #3
80025fb4:	e1a02003 	mov	r2, r3
80025fb8:	e0813002 	add	r3, r1, r2
80025fbc:	e28330bc 	add	r3, r3, #188	@ 0xbc
80025fc0:	e5931000 	ldr	r1, [r3]
80025fc4:	e51b3010 	ldr	r3, [fp, #-16]
80025fc8:	e51b2008 	ldr	r2, [fp, #-8]
80025fcc:	e28220c0 	add	r2, r2, #192	@ 0xc0
80025fd0:	e7831102 	str	r1, [r3, r2, lsl #2]
80025fd4:	e51b3008 	ldr	r3, [fp, #-8]
80025fd8:	e2833001 	add	r3, r3, #1
80025fdc:	e50b3008 	str	r3, [fp, #-8]
80025fe0:	e51b3008 	ldr	r3, [fp, #-8]
80025fe4:	e353003f 	cmp	r3, #63	@ 0x3f
80025fe8:	daffffb5 	ble	80025ec4 <getprocinfo+0x24>
80025fec:	e59f0010 	ldr	r0, [pc, #16]	@ 80026004 <getprocinfo+0x164>
80025ff0:	eb000021 	bl	8002607c <release>
80025ff4:	e3a03000 	mov	r3, #0
80025ff8:	e1a00003 	mov	r0, r3
80025ffc:	e24bd004 	sub	sp, fp, #4
80026000:	e8bd8800 	pop	{fp, pc}
80026004:	800ad604 	.word	0x800ad604

80026008 <initlock>:
80026008:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
8002600c:	e28db000 	add	fp, sp, #0
80026010:	e24dd00c 	sub	sp, sp, #12
80026014:	e50b0008 	str	r0, [fp, #-8]
80026018:	e50b100c 	str	r1, [fp, #-12]
8002601c:	e51b3008 	ldr	r3, [fp, #-8]
80026020:	e51b200c 	ldr	r2, [fp, #-12]
80026024:	e5832004 	str	r2, [r3, #4]
80026028:	e51b3008 	ldr	r3, [fp, #-8]
8002602c:	e3a02000 	mov	r2, #0
80026030:	e5832000 	str	r2, [r3]
80026034:	e51b3008 	ldr	r3, [fp, #-8]
80026038:	e3a02000 	mov	r2, #0
8002603c:	e5832008 	str	r2, [r3, #8]
80026040:	e1a00000 	nop			@ (mov r0, r0)
80026044:	e28bd000 	add	sp, fp, #0
80026048:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
8002604c:	e12fff1e 	bx	lr

80026050 <acquire>:
80026050:	e92d4800 	push	{fp, lr}
80026054:	e28db004 	add	fp, sp, #4
80026058:	e24dd008 	sub	sp, sp, #8
8002605c:	e50b0008 	str	r0, [fp, #-8]
80026060:	ebffe971 	bl	8002062c <pushcli>
80026064:	e51b3008 	ldr	r3, [fp, #-8]
80026068:	e3a02001 	mov	r2, #1
8002606c:	e5832000 	str	r2, [r3]
80026070:	e1a00000 	nop			@ (mov r0, r0)
80026074:	e24bd004 	sub	sp, fp, #4
80026078:	e8bd8800 	pop	{fp, pc}

8002607c <release>:
8002607c:	e92d4800 	push	{fp, lr}
80026080:	e28db004 	add	fp, sp, #4
80026084:	e24dd008 	sub	sp, sp, #8
80026088:	e50b0008 	str	r0, [fp, #-8]
8002608c:	e51b3008 	ldr	r3, [fp, #-8]
80026090:	e3a02000 	mov	r2, #0
80026094:	e5832000 	str	r2, [r3]
80026098:	ebffe978 	bl	80020680 <popcli>
8002609c:	e1a00000 	nop			@ (mov r0, r0)
800260a0:	e24bd004 	sub	sp, fp, #4
800260a4:	e8bd8800 	pop	{fp, pc}

800260a8 <holding>:
800260a8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800260ac:	e28db000 	add	fp, sp, #0
800260b0:	e24dd00c 	sub	sp, sp, #12
800260b4:	e50b0008 	str	r0, [fp, #-8]
800260b8:	e51b3008 	ldr	r3, [fp, #-8]
800260bc:	e5933000 	ldr	r3, [r3]
800260c0:	e1a00003 	mov	r0, r3
800260c4:	e28bd000 	add	sp, fp, #0
800260c8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800260cc:	e12fff1e 	bx	lr

800260d0 <swtch>:
800260d0:	e92d5ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800260d4:	e580d000 	str	sp, [r0]
800260d8:	e1a0d001 	mov	sp, r1
800260dc:	e8bd5ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800260e0:	e12fff1e 	bx	lr

800260e4 <fetchint>:
800260e4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800260e8:	e28db000 	add	fp, sp, #0
800260ec:	e24dd00c 	sub	sp, sp, #12
800260f0:	e50b0008 	str	r0, [fp, #-8]
800260f4:	e50b100c 	str	r1, [fp, #-12]
800260f8:	e59f3058 	ldr	r3, [pc, #88]	@ 80026158 <fetchint+0x74>
800260fc:	e5933000 	ldr	r3, [r3]
80026100:	e5933000 	ldr	r3, [r3]
80026104:	e51b2008 	ldr	r2, [fp, #-8]
80026108:	e1520003 	cmp	r2, r3
8002610c:	2a000006 	bcs	8002612c <fetchint+0x48>
80026110:	e51b3008 	ldr	r3, [fp, #-8]
80026114:	e2832004 	add	r2, r3, #4
80026118:	e59f3038 	ldr	r3, [pc, #56]	@ 80026158 <fetchint+0x74>
8002611c:	e5933000 	ldr	r3, [r3]
80026120:	e5933000 	ldr	r3, [r3]
80026124:	e1520003 	cmp	r2, r3
80026128:	9a000001 	bls	80026134 <fetchint+0x50>
8002612c:	e3e03000 	mvn	r3, #0
80026130:	ea000004 	b	80026148 <fetchint+0x64>
80026134:	e51b3008 	ldr	r3, [fp, #-8]
80026138:	e5932000 	ldr	r2, [r3]
8002613c:	e51b300c 	ldr	r3, [fp, #-12]
80026140:	e5832000 	str	r2, [r3]
80026144:	e3a03000 	mov	r3, #0
80026148:	e1a00003 	mov	r0, r3
8002614c:	e28bd000 	add	sp, fp, #0
80026150:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80026154:	e12fff1e 	bx	lr
80026158:	800b003c 	.word	0x800b003c

8002615c <fetchstr>:
8002615c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80026160:	e28db000 	add	fp, sp, #0
80026164:	e24dd014 	sub	sp, sp, #20
80026168:	e50b0010 	str	r0, [fp, #-16]
8002616c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80026170:	e59f3098 	ldr	r3, [pc, #152]	@ 80026210 <fetchstr+0xb4>
80026174:	e5933000 	ldr	r3, [r3]
80026178:	e5933000 	ldr	r3, [r3]
8002617c:	e51b2010 	ldr	r2, [fp, #-16]
80026180:	e1520003 	cmp	r2, r3
80026184:	3a000001 	bcc	80026190 <fetchstr+0x34>
80026188:	e3e03000 	mvn	r3, #0
8002618c:	ea00001b 	b	80026200 <fetchstr+0xa4>
80026190:	e51b2010 	ldr	r2, [fp, #-16]
80026194:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026198:	e5832000 	str	r2, [r3]
8002619c:	e59f306c 	ldr	r3, [pc, #108]	@ 80026210 <fetchstr+0xb4>
800261a0:	e5933000 	ldr	r3, [r3]
800261a4:	e5933000 	ldr	r3, [r3]
800261a8:	e50b300c 	str	r3, [fp, #-12]
800261ac:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800261b0:	e5933000 	ldr	r3, [r3]
800261b4:	e50b3008 	str	r3, [fp, #-8]
800261b8:	ea00000b 	b	800261ec <fetchstr+0x90>
800261bc:	e51b3008 	ldr	r3, [fp, #-8]
800261c0:	e5d33000 	ldrb	r3, [r3]
800261c4:	e3530000 	cmp	r3, #0
800261c8:	1a000004 	bne	800261e0 <fetchstr+0x84>
800261cc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800261d0:	e5933000 	ldr	r3, [r3]
800261d4:	e51b2008 	ldr	r2, [fp, #-8]
800261d8:	e0423003 	sub	r3, r2, r3
800261dc:	ea000007 	b	80026200 <fetchstr+0xa4>
800261e0:	e51b3008 	ldr	r3, [fp, #-8]
800261e4:	e2833001 	add	r3, r3, #1
800261e8:	e50b3008 	str	r3, [fp, #-8]
800261ec:	e51b2008 	ldr	r2, [fp, #-8]
800261f0:	e51b300c 	ldr	r3, [fp, #-12]
800261f4:	e1520003 	cmp	r2, r3
800261f8:	3affffef 	bcc	800261bc <fetchstr+0x60>
800261fc:	e3e03000 	mvn	r3, #0
80026200:	e1a00003 	mov	r0, r3
80026204:	e28bd000 	add	sp, fp, #0
80026208:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
8002620c:	e12fff1e 	bx	lr
80026210:	800b003c 	.word	0x800b003c

80026214 <argint>:
80026214:	e92d4800 	push	{fp, lr}
80026218:	e28db004 	add	fp, sp, #4
8002621c:	e24dd008 	sub	sp, sp, #8
80026220:	e50b0008 	str	r0, [fp, #-8]
80026224:	e50b100c 	str	r1, [fp, #-12]
80026228:	e51b3008 	ldr	r3, [fp, #-8]
8002622c:	e3530003 	cmp	r3, #3
80026230:	da000001 	ble	8002623c <argint+0x28>
80026234:	e59f003c 	ldr	r0, [pc, #60]	@ 80026278 <argint+0x64>
80026238:	ebffee1f 	bl	80021abc <panic>
8002623c:	e59f3038 	ldr	r3, [pc, #56]	@ 8002627c <argint+0x68>
80026240:	e5933000 	ldr	r3, [r3]
80026244:	e5933018 	ldr	r3, [r3, #24]
80026248:	e2832014 	add	r2, r3, #20
8002624c:	e51b3008 	ldr	r3, [fp, #-8]
80026250:	e1a03103 	lsl	r3, r3, #2
80026254:	e0823003 	add	r3, r2, r3
80026258:	e5933000 	ldr	r3, [r3]
8002625c:	e1a02003 	mov	r2, r3
80026260:	e51b300c 	ldr	r3, [fp, #-12]
80026264:	e5832000 	str	r2, [r3]
80026268:	e3a03000 	mov	r3, #0
8002626c:	e1a00003 	mov	r0, r3
80026270:	e24bd004 	sub	sp, fp, #4
80026274:	e8bd8800 	pop	{fp, pc}
80026278:	80029744 	.word	0x80029744
8002627c:	800b003c 	.word	0x800b003c

80026280 <argptr>:
80026280:	e92d4800 	push	{fp, lr}
80026284:	e28db004 	add	fp, sp, #4
80026288:	e24dd018 	sub	sp, sp, #24
8002628c:	e50b0010 	str	r0, [fp, #-16]
80026290:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80026294:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80026298:	e24b3008 	sub	r3, fp, #8
8002629c:	e1a01003 	mov	r1, r3
800262a0:	e51b0010 	ldr	r0, [fp, #-16]
800262a4:	ebffffda 	bl	80026214 <argint>
800262a8:	e1a03000 	mov	r3, r0
800262ac:	e3530000 	cmp	r3, #0
800262b0:	aa000001 	bge	800262bc <argptr+0x3c>
800262b4:	e3e03000 	mvn	r3, #0
800262b8:	ea000015 	b	80026314 <argptr+0x94>
800262bc:	e59f305c 	ldr	r3, [pc, #92]	@ 80026320 <argptr+0xa0>
800262c0:	e5933000 	ldr	r3, [r3]
800262c4:	e5933000 	ldr	r3, [r3]
800262c8:	e51b2008 	ldr	r2, [fp, #-8]
800262cc:	e1530002 	cmp	r3, r2
800262d0:	9a000008 	bls	800262f8 <argptr+0x78>
800262d4:	e51b3008 	ldr	r3, [fp, #-8]
800262d8:	e1a02003 	mov	r2, r3
800262dc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800262e0:	e0822003 	add	r2, r2, r3
800262e4:	e59f3034 	ldr	r3, [pc, #52]	@ 80026320 <argptr+0xa0>
800262e8:	e5933000 	ldr	r3, [r3]
800262ec:	e5933000 	ldr	r3, [r3]
800262f0:	e1520003 	cmp	r2, r3
800262f4:	9a000001 	bls	80026300 <argptr+0x80>
800262f8:	e3e03000 	mvn	r3, #0
800262fc:	ea000004 	b	80026314 <argptr+0x94>
80026300:	e51b3008 	ldr	r3, [fp, #-8]
80026304:	e1a02003 	mov	r2, r3
80026308:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002630c:	e5832000 	str	r2, [r3]
80026310:	e3a03000 	mov	r3, #0
80026314:	e1a00003 	mov	r0, r3
80026318:	e24bd004 	sub	sp, fp, #4
8002631c:	e8bd8800 	pop	{fp, pc}
80026320:	800b003c 	.word	0x800b003c

80026324 <argstr>:
80026324:	e92d4800 	push	{fp, lr}
80026328:	e28db004 	add	fp, sp, #4
8002632c:	e24dd010 	sub	sp, sp, #16
80026330:	e50b0010 	str	r0, [fp, #-16]
80026334:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80026338:	e24b3008 	sub	r3, fp, #8
8002633c:	e1a01003 	mov	r1, r3
80026340:	e51b0010 	ldr	r0, [fp, #-16]
80026344:	ebffffb2 	bl	80026214 <argint>
80026348:	e1a03000 	mov	r3, r0
8002634c:	e3530000 	cmp	r3, #0
80026350:	aa000001 	bge	8002635c <argstr+0x38>
80026354:	e3e03000 	mvn	r3, #0
80026358:	ea000004 	b	80026370 <argstr+0x4c>
8002635c:	e51b3008 	ldr	r3, [fp, #-8]
80026360:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
80026364:	e1a00003 	mov	r0, r3
80026368:	ebffff7b 	bl	8002615c <fetchstr>
8002636c:	e1a03000 	mov	r3, r0
80026370:	e1a00003 	mov	r0, r3
80026374:	e24bd004 	sub	sp, fp, #4
80026378:	e8bd8800 	pop	{fp, pc}

8002637c <syscall>:
8002637c:	e92d4800 	push	{fp, lr}
80026380:	e28db004 	add	fp, sp, #4
80026384:	e24dd008 	sub	sp, sp, #8
80026388:	e59f30cc 	ldr	r3, [pc, #204]	@ 8002645c <syscall+0xe0>
8002638c:	e5933000 	ldr	r3, [r3]
80026390:	e5933018 	ldr	r3, [r3, #24]
80026394:	e5933010 	ldr	r3, [r3, #16]
80026398:	e50b3008 	str	r3, [fp, #-8]
8002639c:	e59f30b8 	ldr	r3, [pc, #184]	@ 8002645c <syscall+0xe0>
800263a0:	e5933000 	ldr	r3, [r3]
800263a4:	e593207c 	ldr	r2, [r3, #124]	@ 0x7c
800263a8:	e2822001 	add	r2, r2, #1
800263ac:	e583207c 	str	r2, [r3, #124]	@ 0x7c
800263b0:	e51b3008 	ldr	r3, [fp, #-8]
800263b4:	e3530000 	cmp	r3, #0
800263b8:	da000015 	ble	80026414 <syscall+0x98>
800263bc:	e51b3008 	ldr	r3, [fp, #-8]
800263c0:	e353001a 	cmp	r3, #26
800263c4:	8a000012 	bhi	80026414 <syscall+0x98>
800263c8:	e59f2090 	ldr	r2, [pc, #144]	@ 80026460 <syscall+0xe4>
800263cc:	e51b3008 	ldr	r3, [fp, #-8]
800263d0:	e7923103 	ldr	r3, [r2, r3, lsl #2]
800263d4:	e3530000 	cmp	r3, #0
800263d8:	0a00000d 	beq	80026414 <syscall+0x98>
800263dc:	e59f207c 	ldr	r2, [pc, #124]	@ 80026460 <syscall+0xe4>
800263e0:	e51b3008 	ldr	r3, [fp, #-8]
800263e4:	e7923103 	ldr	r3, [r2, r3, lsl #2]
800263e8:	e12fff33 	blx	r3
800263ec:	e50b000c 	str	r0, [fp, #-12]
800263f0:	e51b3008 	ldr	r3, [fp, #-8]
800263f4:	e3530007 	cmp	r3, #7
800263f8:	0a000014 	beq	80026450 <syscall+0xd4>
800263fc:	e59f3058 	ldr	r3, [pc, #88]	@ 8002645c <syscall+0xe0>
80026400:	e5933000 	ldr	r3, [r3]
80026404:	e5933018 	ldr	r3, [r3, #24]
80026408:	e51b200c 	ldr	r2, [fp, #-12]
8002640c:	e5832010 	str	r2, [r3, #16]
80026410:	ea00000e 	b	80026450 <syscall+0xd4>
80026414:	e59f3040 	ldr	r3, [pc, #64]	@ 8002645c <syscall+0xe0>
80026418:	e5933000 	ldr	r3, [r3]
8002641c:	e5931010 	ldr	r1, [r3, #16]
80026420:	e59f3034 	ldr	r3, [pc, #52]	@ 8002645c <syscall+0xe0>
80026424:	e5933000 	ldr	r3, [r3]
80026428:	e283206c 	add	r2, r3, #108	@ 0x6c
8002642c:	e51b3008 	ldr	r3, [fp, #-8]
80026430:	e59f002c 	ldr	r0, [pc, #44]	@ 80026464 <syscall+0xe8>
80026434:	ebffed16 	bl	80021894 <cprintf>
80026438:	e59f301c 	ldr	r3, [pc, #28]	@ 8002645c <syscall+0xe0>
8002643c:	e5933000 	ldr	r3, [r3]
80026440:	e5933018 	ldr	r3, [r3, #24]
80026444:	e3e02000 	mvn	r2, #0
80026448:	e5832010 	str	r2, [r3, #16]
8002644c:	e1a00000 	nop			@ (mov r0, r0)
80026450:	e1a00000 	nop			@ (mov r0, r0)
80026454:	e24bd004 	sub	sp, fp, #4
80026458:	e8bd8800 	pop	{fp, pc}
8002645c:	800b003c 	.word	0x800b003c
80026460:	8002a024 	.word	0x8002a024
80026464:	80029768 	.word	0x80029768

80026468 <argfd>:
80026468:	e92d4800 	push	{fp, lr}
8002646c:	e28db004 	add	fp, sp, #4
80026470:	e24dd018 	sub	sp, sp, #24
80026474:	e50b0010 	str	r0, [fp, #-16]
80026478:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
8002647c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80026480:	e24b300c 	sub	r3, fp, #12
80026484:	e1a01003 	mov	r1, r3
80026488:	e51b0010 	ldr	r0, [fp, #-16]
8002648c:	ebffff60 	bl	80026214 <argint>
80026490:	e1a03000 	mov	r3, r0
80026494:	e3530000 	cmp	r3, #0
80026498:	aa000001 	bge	800264a4 <argfd+0x3c>
8002649c:	e3e03000 	mvn	r3, #0
800264a0:	ea00001d 	b	8002651c <argfd+0xb4>
800264a4:	e51b300c 	ldr	r3, [fp, #-12]
800264a8:	e3530000 	cmp	r3, #0
800264ac:	ba00000b 	blt	800264e0 <argfd+0x78>
800264b0:	e51b300c 	ldr	r3, [fp, #-12]
800264b4:	e353000f 	cmp	r3, #15
800264b8:	ca000008 	bgt	800264e0 <argfd+0x78>
800264bc:	e59f3064 	ldr	r3, [pc, #100]	@ 80026528 <argfd+0xc0>
800264c0:	e5933000 	ldr	r3, [r3]
800264c4:	e51b200c 	ldr	r2, [fp, #-12]
800264c8:	e282200a 	add	r2, r2, #10
800264cc:	e7933102 	ldr	r3, [r3, r2, lsl #2]
800264d0:	e50b3008 	str	r3, [fp, #-8]
800264d4:	e51b3008 	ldr	r3, [fp, #-8]
800264d8:	e3530000 	cmp	r3, #0
800264dc:	1a000001 	bne	800264e8 <argfd+0x80>
800264e0:	e3e03000 	mvn	r3, #0
800264e4:	ea00000c 	b	8002651c <argfd+0xb4>
800264e8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800264ec:	e3530000 	cmp	r3, #0
800264f0:	0a000002 	beq	80026500 <argfd+0x98>
800264f4:	e51b200c 	ldr	r2, [fp, #-12]
800264f8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800264fc:	e5832000 	str	r2, [r3]
80026500:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026504:	e3530000 	cmp	r3, #0
80026508:	0a000002 	beq	80026518 <argfd+0xb0>
8002650c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026510:	e51b2008 	ldr	r2, [fp, #-8]
80026514:	e5832000 	str	r2, [r3]
80026518:	e3a03000 	mov	r3, #0
8002651c:	e1a00003 	mov	r0, r3
80026520:	e24bd004 	sub	sp, fp, #4
80026524:	e8bd8800 	pop	{fp, pc}
80026528:	800b003c 	.word	0x800b003c

8002652c <fdalloc>:
8002652c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80026530:	e28db000 	add	fp, sp, #0
80026534:	e24dd014 	sub	sp, sp, #20
80026538:	e50b0010 	str	r0, [fp, #-16]
8002653c:	e3a03000 	mov	r3, #0
80026540:	e50b3008 	str	r3, [fp, #-8]
80026544:	ea000011 	b	80026590 <fdalloc+0x64>
80026548:	e59f3060 	ldr	r3, [pc, #96]	@ 800265b0 <fdalloc+0x84>
8002654c:	e5933000 	ldr	r3, [r3]
80026550:	e51b2008 	ldr	r2, [fp, #-8]
80026554:	e282200a 	add	r2, r2, #10
80026558:	e7933102 	ldr	r3, [r3, r2, lsl #2]
8002655c:	e3530000 	cmp	r3, #0
80026560:	1a000007 	bne	80026584 <fdalloc+0x58>
80026564:	e59f3044 	ldr	r3, [pc, #68]	@ 800265b0 <fdalloc+0x84>
80026568:	e5933000 	ldr	r3, [r3]
8002656c:	e51b2008 	ldr	r2, [fp, #-8]
80026570:	e282200a 	add	r2, r2, #10
80026574:	e51b1010 	ldr	r1, [fp, #-16]
80026578:	e7831102 	str	r1, [r3, r2, lsl #2]
8002657c:	e51b3008 	ldr	r3, [fp, #-8]
80026580:	ea000006 	b	800265a0 <fdalloc+0x74>
80026584:	e51b3008 	ldr	r3, [fp, #-8]
80026588:	e2833001 	add	r3, r3, #1
8002658c:	e50b3008 	str	r3, [fp, #-8]
80026590:	e51b3008 	ldr	r3, [fp, #-8]
80026594:	e353000f 	cmp	r3, #15
80026598:	daffffea 	ble	80026548 <fdalloc+0x1c>
8002659c:	e3e03000 	mvn	r3, #0
800265a0:	e1a00003 	mov	r0, r3
800265a4:	e28bd000 	add	sp, fp, #0
800265a8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800265ac:	e12fff1e 	bx	lr
800265b0:	800b003c 	.word	0x800b003c

800265b4 <sys_dup>:
800265b4:	e92d4800 	push	{fp, lr}
800265b8:	e28db004 	add	fp, sp, #4
800265bc:	e24dd008 	sub	sp, sp, #8
800265c0:	e24b300c 	sub	r3, fp, #12
800265c4:	e1a02003 	mov	r2, r3
800265c8:	e3a01000 	mov	r1, #0
800265cc:	e3a00000 	mov	r0, #0
800265d0:	ebffffa4 	bl	80026468 <argfd>
800265d4:	e1a03000 	mov	r3, r0
800265d8:	e3530000 	cmp	r3, #0
800265dc:	aa000001 	bge	800265e8 <sys_dup+0x34>
800265e0:	e3e03000 	mvn	r3, #0
800265e4:	ea00000c 	b	8002661c <sys_dup+0x68>
800265e8:	e51b300c 	ldr	r3, [fp, #-12]
800265ec:	e1a00003 	mov	r0, r3
800265f0:	ebffffcd 	bl	8002652c <fdalloc>
800265f4:	e50b0008 	str	r0, [fp, #-8]
800265f8:	e51b3008 	ldr	r3, [fp, #-8]
800265fc:	e3530000 	cmp	r3, #0
80026600:	aa000001 	bge	8002660c <sys_dup+0x58>
80026604:	e3e03000 	mvn	r3, #0
80026608:	ea000003 	b	8002661c <sys_dup+0x68>
8002660c:	e51b300c 	ldr	r3, [fp, #-12]
80026610:	e1a00003 	mov	r0, r3
80026614:	ebffefd6 	bl	80022574 <filedup>
80026618:	e51b3008 	ldr	r3, [fp, #-8]
8002661c:	e1a00003 	mov	r0, r3
80026620:	e24bd004 	sub	sp, fp, #4
80026624:	e8bd8800 	pop	{fp, pc}

80026628 <sys_read>:
80026628:	e92d4800 	push	{fp, lr}
8002662c:	e28db004 	add	fp, sp, #4
80026630:	e24dd010 	sub	sp, sp, #16
80026634:	e24b3008 	sub	r3, fp, #8
80026638:	e1a02003 	mov	r2, r3
8002663c:	e3a01000 	mov	r1, #0
80026640:	e3a00000 	mov	r0, #0
80026644:	ebffff87 	bl	80026468 <argfd>
80026648:	e1a03000 	mov	r3, r0
8002664c:	e3530000 	cmp	r3, #0
80026650:	ba00000e 	blt	80026690 <sys_read+0x68>
80026654:	e24b300c 	sub	r3, fp, #12
80026658:	e1a01003 	mov	r1, r3
8002665c:	e3a00002 	mov	r0, #2
80026660:	ebfffeeb 	bl	80026214 <argint>
80026664:	e1a03000 	mov	r3, r0
80026668:	e3530000 	cmp	r3, #0
8002666c:	ba000007 	blt	80026690 <sys_read+0x68>
80026670:	e51b200c 	ldr	r2, [fp, #-12]
80026674:	e24b3010 	sub	r3, fp, #16
80026678:	e1a01003 	mov	r1, r3
8002667c:	e3a00001 	mov	r0, #1
80026680:	ebfffefe 	bl	80026280 <argptr>
80026684:	e1a03000 	mov	r3, r0
80026688:	e3530000 	cmp	r3, #0
8002668c:	aa000001 	bge	80026698 <sys_read+0x70>
80026690:	e3e03000 	mvn	r3, #0
80026694:	ea000005 	b	800266b0 <sys_read+0x88>
80026698:	e51b3008 	ldr	r3, [fp, #-8]
8002669c:	e51b1010 	ldr	r1, [fp, #-16]
800266a0:	e51b200c 	ldr	r2, [fp, #-12]
800266a4:	e1a00003 	mov	r0, r3
800266a8:	ebfff022 	bl	80022738 <fileread>
800266ac:	e1a03000 	mov	r3, r0
800266b0:	e1a00003 	mov	r0, r3
800266b4:	e24bd004 	sub	sp, fp, #4
800266b8:	e8bd8800 	pop	{fp, pc}

800266bc <sys_write>:
800266bc:	e92d4800 	push	{fp, lr}
800266c0:	e28db004 	add	fp, sp, #4
800266c4:	e24dd010 	sub	sp, sp, #16
800266c8:	e24b3008 	sub	r3, fp, #8
800266cc:	e1a02003 	mov	r2, r3
800266d0:	e3a01000 	mov	r1, #0
800266d4:	e3a00000 	mov	r0, #0
800266d8:	ebffff62 	bl	80026468 <argfd>
800266dc:	e1a03000 	mov	r3, r0
800266e0:	e3530000 	cmp	r3, #0
800266e4:	ba00000e 	blt	80026724 <sys_write+0x68>
800266e8:	e24b300c 	sub	r3, fp, #12
800266ec:	e1a01003 	mov	r1, r3
800266f0:	e3a00002 	mov	r0, #2
800266f4:	ebfffec6 	bl	80026214 <argint>
800266f8:	e1a03000 	mov	r3, r0
800266fc:	e3530000 	cmp	r3, #0
80026700:	ba000007 	blt	80026724 <sys_write+0x68>
80026704:	e51b200c 	ldr	r2, [fp, #-12]
80026708:	e24b3010 	sub	r3, fp, #16
8002670c:	e1a01003 	mov	r1, r3
80026710:	e3a00001 	mov	r0, #1
80026714:	ebfffed9 	bl	80026280 <argptr>
80026718:	e1a03000 	mov	r3, r0
8002671c:	e3530000 	cmp	r3, #0
80026720:	aa000001 	bge	8002672c <sys_write+0x70>
80026724:	e3e03000 	mvn	r3, #0
80026728:	ea000005 	b	80026744 <sys_write+0x88>
8002672c:	e51b3008 	ldr	r3, [fp, #-8]
80026730:	e51b1010 	ldr	r1, [fp, #-16]
80026734:	e51b200c 	ldr	r2, [fp, #-12]
80026738:	e1a00003 	mov	r0, r3
8002673c:	ebfff03a 	bl	8002282c <filewrite>
80026740:	e1a03000 	mov	r3, r0
80026744:	e1a00003 	mov	r0, r3
80026748:	e24bd004 	sub	sp, fp, #4
8002674c:	e8bd8800 	pop	{fp, pc}

80026750 <sys_close>:
80026750:	e92d4800 	push	{fp, lr}
80026754:	e28db004 	add	fp, sp, #4
80026758:	e24dd008 	sub	sp, sp, #8
8002675c:	e24b200c 	sub	r2, fp, #12
80026760:	e24b3008 	sub	r3, fp, #8
80026764:	e1a01003 	mov	r1, r3
80026768:	e3a00000 	mov	r0, #0
8002676c:	ebffff3d 	bl	80026468 <argfd>
80026770:	e1a03000 	mov	r3, r0
80026774:	e3530000 	cmp	r3, #0
80026778:	aa000001 	bge	80026784 <sys_close+0x34>
8002677c:	e3e03000 	mvn	r3, #0
80026780:	ea000009 	b	800267ac <sys_close+0x5c>
80026784:	e59f302c 	ldr	r3, [pc, #44]	@ 800267b8 <sys_close+0x68>
80026788:	e5933000 	ldr	r3, [r3]
8002678c:	e51b2008 	ldr	r2, [fp, #-8]
80026790:	e282200a 	add	r2, r2, #10
80026794:	e3a01000 	mov	r1, #0
80026798:	e7831102 	str	r1, [r3, r2, lsl #2]
8002679c:	e51b300c 	ldr	r3, [fp, #-12]
800267a0:	e1a00003 	mov	r0, r3
800267a4:	ebffef8b 	bl	800225d8 <fileclose>
800267a8:	e3a03000 	mov	r3, #0
800267ac:	e1a00003 	mov	r0, r3
800267b0:	e24bd004 	sub	sp, fp, #4
800267b4:	e8bd8800 	pop	{fp, pc}
800267b8:	800b003c 	.word	0x800b003c

800267bc <sys_fstat>:
800267bc:	e92d4800 	push	{fp, lr}
800267c0:	e28db004 	add	fp, sp, #4
800267c4:	e24dd008 	sub	sp, sp, #8
800267c8:	e24b3008 	sub	r3, fp, #8
800267cc:	e1a02003 	mov	r2, r3
800267d0:	e3a01000 	mov	r1, #0
800267d4:	e3a00000 	mov	r0, #0
800267d8:	ebffff22 	bl	80026468 <argfd>
800267dc:	e1a03000 	mov	r3, r0
800267e0:	e3530000 	cmp	r3, #0
800267e4:	ba000007 	blt	80026808 <sys_fstat+0x4c>
800267e8:	e24b300c 	sub	r3, fp, #12
800267ec:	e3a02014 	mov	r2, #20
800267f0:	e1a01003 	mov	r1, r3
800267f4:	e3a00001 	mov	r0, #1
800267f8:	ebfffea0 	bl	80026280 <argptr>
800267fc:	e1a03000 	mov	r3, r0
80026800:	e3530000 	cmp	r3, #0
80026804:	aa000001 	bge	80026810 <sys_fstat+0x54>
80026808:	e3e03000 	mvn	r3, #0
8002680c:	ea000005 	b	80026828 <sys_fstat+0x6c>
80026810:	e51b3008 	ldr	r3, [fp, #-8]
80026814:	e51b200c 	ldr	r2, [fp, #-12]
80026818:	e1a01002 	mov	r1, r2
8002681c:	e1a00003 	mov	r0, r3
80026820:	ebffefa8 	bl	800226c8 <filestat>
80026824:	e1a03000 	mov	r3, r0
80026828:	e1a00003 	mov	r0, r3
8002682c:	e24bd004 	sub	sp, fp, #4
80026830:	e8bd8800 	pop	{fp, pc}

80026834 <sys_link>:
80026834:	e92d4800 	push	{fp, lr}
80026838:	e28db004 	add	fp, sp, #4
8002683c:	e24dd020 	sub	sp, sp, #32
80026840:	e24b3024 	sub	r3, fp, #36	@ 0x24
80026844:	e1a01003 	mov	r1, r3
80026848:	e3a00000 	mov	r0, #0
8002684c:	ebfffeb4 	bl	80026324 <argstr>
80026850:	e1a03000 	mov	r3, r0
80026854:	e3530000 	cmp	r3, #0
80026858:	ba000006 	blt	80026878 <sys_link+0x44>
8002685c:	e24b3020 	sub	r3, fp, #32
80026860:	e1a01003 	mov	r1, r3
80026864:	e3a00001 	mov	r0, #1
80026868:	ebfffead 	bl	80026324 <argstr>
8002686c:	e1a03000 	mov	r3, r0
80026870:	e3530000 	cmp	r3, #0
80026874:	aa000001 	bge	80026880 <sys_link+0x4c>
80026878:	e3e03000 	mvn	r3, #0
8002687c:	ea000055 	b	800269d8 <sys_link+0x1a4>
80026880:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80026884:	e1a00003 	mov	r0, r3
80026888:	ebfff5f0 	bl	80024050 <namei>
8002688c:	e50b0008 	str	r0, [fp, #-8]
80026890:	e51b3008 	ldr	r3, [fp, #-8]
80026894:	e3530000 	cmp	r3, #0
80026898:	1a000001 	bne	800268a4 <sys_link+0x70>
8002689c:	e3e03000 	mvn	r3, #0
800268a0:	ea00004c 	b	800269d8 <sys_link+0x1a4>
800268a4:	ebfff6c2 	bl	800243b4 <begin_trans>
800268a8:	e51b0008 	ldr	r0, [fp, #-8]
800268ac:	ebfff214 	bl	80023104 <ilock>
800268b0:	e51b3008 	ldr	r3, [fp, #-8]
800268b4:	e1d331f0 	ldrsh	r3, [r3, #16]
800268b8:	e3530001 	cmp	r3, #1
800268bc:	1a000004 	bne	800268d4 <sys_link+0xa0>
800268c0:	e51b0008 	ldr	r0, [fp, #-8]
800268c4:	ebfff2cf 	bl	80023408 <iunlockput>
800268c8:	ebfff6cd 	bl	80024404 <commit_trans>
800268cc:	e3e03000 	mvn	r3, #0
800268d0:	ea000040 	b	800269d8 <sys_link+0x1a4>
800268d4:	e51b3008 	ldr	r3, [fp, #-8]
800268d8:	e1d331f6 	ldrsh	r3, [r3, #22]
800268dc:	e6ff3073 	uxth	r3, r3
800268e0:	e2833001 	add	r3, r3, #1
800268e4:	e6ff3073 	uxth	r3, r3
800268e8:	e6bf2073 	sxth	r2, r3
800268ec:	e51b3008 	ldr	r3, [fp, #-8]
800268f0:	e1c321b6 	strh	r2, [r3, #22]
800268f4:	e51b0008 	ldr	r0, [fp, #-8]
800268f8:	ebfff167 	bl	80022e9c <iupdate>
800268fc:	e51b0008 	ldr	r0, [fp, #-8]
80026900:	ebfff263 	bl	80023294 <iunlock>
80026904:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80026908:	e24b201c 	sub	r2, fp, #28
8002690c:	e1a01002 	mov	r1, r2
80026910:	e1a00003 	mov	r0, r3
80026914:	ebfff5da 	bl	80024084 <nameiparent>
80026918:	e50b000c 	str	r0, [fp, #-12]
8002691c:	e51b300c 	ldr	r3, [fp, #-12]
80026920:	e3530000 	cmp	r3, #0
80026924:	0a00001a 	beq	80026994 <sys_link+0x160>
80026928:	e51b000c 	ldr	r0, [fp, #-12]
8002692c:	ebfff1f4 	bl	80023104 <ilock>
80026930:	e51b300c 	ldr	r3, [fp, #-12]
80026934:	e5932000 	ldr	r2, [r3]
80026938:	e51b3008 	ldr	r3, [fp, #-8]
8002693c:	e5933000 	ldr	r3, [r3]
80026940:	e1520003 	cmp	r2, r3
80026944:	1a000008 	bne	8002696c <sys_link+0x138>
80026948:	e51b3008 	ldr	r3, [fp, #-8]
8002694c:	e5932004 	ldr	r2, [r3, #4]
80026950:	e24b301c 	sub	r3, fp, #28
80026954:	e1a01003 	mov	r1, r3
80026958:	e51b000c 	ldr	r0, [fp, #-12]
8002695c:	ebfff4e5 	bl	80023cf8 <dirlink>
80026960:	e1a03000 	mov	r3, r0
80026964:	e3530000 	cmp	r3, #0
80026968:	aa000002 	bge	80026978 <sys_link+0x144>
8002696c:	e51b000c 	ldr	r0, [fp, #-12]
80026970:	ebfff2a4 	bl	80023408 <iunlockput>
80026974:	ea000007 	b	80026998 <sys_link+0x164>
80026978:	e51b000c 	ldr	r0, [fp, #-12]
8002697c:	ebfff2a1 	bl	80023408 <iunlockput>
80026980:	e51b0008 	ldr	r0, [fp, #-8]
80026984:	ebfff264 	bl	8002331c <iput>
80026988:	ebfff69d 	bl	80024404 <commit_trans>
8002698c:	e3a03000 	mov	r3, #0
80026990:	ea000010 	b	800269d8 <sys_link+0x1a4>
80026994:	e1a00000 	nop			@ (mov r0, r0)
80026998:	e51b0008 	ldr	r0, [fp, #-8]
8002699c:	ebfff1d8 	bl	80023104 <ilock>
800269a0:	e51b3008 	ldr	r3, [fp, #-8]
800269a4:	e1d331f6 	ldrsh	r3, [r3, #22]
800269a8:	e6ff3073 	uxth	r3, r3
800269ac:	e2433001 	sub	r3, r3, #1
800269b0:	e6ff3073 	uxth	r3, r3
800269b4:	e6bf2073 	sxth	r2, r3
800269b8:	e51b3008 	ldr	r3, [fp, #-8]
800269bc:	e1c321b6 	strh	r2, [r3, #22]
800269c0:	e51b0008 	ldr	r0, [fp, #-8]
800269c4:	ebfff134 	bl	80022e9c <iupdate>
800269c8:	e51b0008 	ldr	r0, [fp, #-8]
800269cc:	ebfff28d 	bl	80023408 <iunlockput>
800269d0:	ebfff68b 	bl	80024404 <commit_trans>
800269d4:	e3e03000 	mvn	r3, #0
800269d8:	e1a00003 	mov	r0, r3
800269dc:	e24bd004 	sub	sp, fp, #4
800269e0:	e8bd8800 	pop	{fp, pc}

800269e4 <isdirempty>:
800269e4:	e92d4800 	push	{fp, lr}
800269e8:	e28db004 	add	fp, sp, #4
800269ec:	e24dd020 	sub	sp, sp, #32
800269f0:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
800269f4:	e3a03020 	mov	r3, #32
800269f8:	e50b3008 	str	r3, [fp, #-8]
800269fc:	ea000011 	b	80026a48 <isdirempty+0x64>
80026a00:	e51b2008 	ldr	r2, [fp, #-8]
80026a04:	e24b1018 	sub	r1, fp, #24
80026a08:	e3a03010 	mov	r3, #16
80026a0c:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
80026a10:	ebfff367 	bl	800237b4 <readi>
80026a14:	e1a03000 	mov	r3, r0
80026a18:	e3530010 	cmp	r3, #16
80026a1c:	0a000001 	beq	80026a28 <isdirempty+0x44>
80026a20:	e59f0044 	ldr	r0, [pc, #68]	@ 80026a6c <isdirempty+0x88>
80026a24:	ebffec24 	bl	80021abc <panic>
80026a28:	e15b31b8 	ldrh	r3, [fp, #-24]	@ 0xffffffe8
80026a2c:	e3530000 	cmp	r3, #0
80026a30:	0a000001 	beq	80026a3c <isdirempty+0x58>
80026a34:	e3a03000 	mov	r3, #0
80026a38:	ea000008 	b	80026a60 <isdirempty+0x7c>
80026a3c:	e51b3008 	ldr	r3, [fp, #-8]
80026a40:	e2833010 	add	r3, r3, #16
80026a44:	e50b3008 	str	r3, [fp, #-8]
80026a48:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80026a4c:	e5932018 	ldr	r2, [r3, #24]
80026a50:	e51b3008 	ldr	r3, [fp, #-8]
80026a54:	e1520003 	cmp	r2, r3
80026a58:	8affffe8 	bhi	80026a00 <isdirempty+0x1c>
80026a5c:	e3a03001 	mov	r3, #1
80026a60:	e1a00003 	mov	r0, r3
80026a64:	e24bd004 	sub	sp, fp, #4
80026a68:	e8bd8800 	pop	{fp, pc}
80026a6c:	80029784 	.word	0x80029784

80026a70 <sys_unlink>:
80026a70:	e92d4800 	push	{fp, lr}
80026a74:	e28db004 	add	fp, sp, #4
80026a78:	e24dd030 	sub	sp, sp, #48	@ 0x30
80026a7c:	e24b3030 	sub	r3, fp, #48	@ 0x30
80026a80:	e1a01003 	mov	r1, r3
80026a84:	e3a00000 	mov	r0, #0
80026a88:	ebfffe25 	bl	80026324 <argstr>
80026a8c:	e1a03000 	mov	r3, r0
80026a90:	e3530000 	cmp	r3, #0
80026a94:	aa000001 	bge	80026aa0 <sys_unlink+0x30>
80026a98:	e3e03000 	mvn	r3, #0
80026a9c:	ea00006d 	b	80026c58 <sys_unlink+0x1e8>
80026aa0:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
80026aa4:	e24b202c 	sub	r2, fp, #44	@ 0x2c
80026aa8:	e1a01002 	mov	r1, r2
80026aac:	e1a00003 	mov	r0, r3
80026ab0:	ebfff573 	bl	80024084 <nameiparent>
80026ab4:	e50b0008 	str	r0, [fp, #-8]
80026ab8:	e51b3008 	ldr	r3, [fp, #-8]
80026abc:	e3530000 	cmp	r3, #0
80026ac0:	1a000001 	bne	80026acc <sys_unlink+0x5c>
80026ac4:	e3e03000 	mvn	r3, #0
80026ac8:	ea000062 	b	80026c58 <sys_unlink+0x1e8>
80026acc:	ebfff638 	bl	800243b4 <begin_trans>
80026ad0:	e51b0008 	ldr	r0, [fp, #-8]
80026ad4:	ebfff18a 	bl	80023104 <ilock>
80026ad8:	e24b302c 	sub	r3, fp, #44	@ 0x2c
80026adc:	e59f1180 	ldr	r1, [pc, #384]	@ 80026c64 <sys_unlink+0x1f4>
80026ae0:	e1a00003 	mov	r0, r3
80026ae4:	ebfff434 	bl	80023bbc <namecmp>
80026ae8:	e1a03000 	mov	r3, r0
80026aec:	e3530000 	cmp	r3, #0
80026af0:	0a000051 	beq	80026c3c <sys_unlink+0x1cc>
80026af4:	e24b302c 	sub	r3, fp, #44	@ 0x2c
80026af8:	e59f1168 	ldr	r1, [pc, #360]	@ 80026c68 <sys_unlink+0x1f8>
80026afc:	e1a00003 	mov	r0, r3
80026b00:	ebfff42d 	bl	80023bbc <namecmp>
80026b04:	e1a03000 	mov	r3, r0
80026b08:	e3530000 	cmp	r3, #0
80026b0c:	0a00004a 	beq	80026c3c <sys_unlink+0x1cc>
80026b10:	e24b2034 	sub	r2, fp, #52	@ 0x34
80026b14:	e24b302c 	sub	r3, fp, #44	@ 0x2c
80026b18:	e1a01003 	mov	r1, r3
80026b1c:	e51b0008 	ldr	r0, [fp, #-8]
80026b20:	ebfff432 	bl	80023bf0 <dirlookup>
80026b24:	e50b000c 	str	r0, [fp, #-12]
80026b28:	e51b300c 	ldr	r3, [fp, #-12]
80026b2c:	e3530000 	cmp	r3, #0
80026b30:	0a000043 	beq	80026c44 <sys_unlink+0x1d4>
80026b34:	e51b000c 	ldr	r0, [fp, #-12]
80026b38:	ebfff171 	bl	80023104 <ilock>
80026b3c:	e51b300c 	ldr	r3, [fp, #-12]
80026b40:	e1d331f6 	ldrsh	r3, [r3, #22]
80026b44:	e3530000 	cmp	r3, #0
80026b48:	ca000001 	bgt	80026b54 <sys_unlink+0xe4>
80026b4c:	e59f0118 	ldr	r0, [pc, #280]	@ 80026c6c <sys_unlink+0x1fc>
80026b50:	ebffebd9 	bl	80021abc <panic>
80026b54:	e51b300c 	ldr	r3, [fp, #-12]
80026b58:	e1d331f0 	ldrsh	r3, [r3, #16]
80026b5c:	e3530001 	cmp	r3, #1
80026b60:	1a000007 	bne	80026b84 <sys_unlink+0x114>
80026b64:	e51b000c 	ldr	r0, [fp, #-12]
80026b68:	ebffff9d 	bl	800269e4 <isdirempty>
80026b6c:	e1a03000 	mov	r3, r0
80026b70:	e3530000 	cmp	r3, #0
80026b74:	1a000002 	bne	80026b84 <sys_unlink+0x114>
80026b78:	e51b000c 	ldr	r0, [fp, #-12]
80026b7c:	ebfff221 	bl	80023408 <iunlockput>
80026b80:	ea000030 	b	80026c48 <sys_unlink+0x1d8>
80026b84:	e24b301c 	sub	r3, fp, #28
80026b88:	e3a02010 	mov	r2, #16
80026b8c:	e3a01000 	mov	r1, #0
80026b90:	e1a00003 	mov	r0, r3
80026b94:	ebffe519 	bl	80020000 <memset>
80026b98:	e51b2034 	ldr	r2, [fp, #-52]	@ 0xffffffcc
80026b9c:	e24b101c 	sub	r1, fp, #28
80026ba0:	e3a03010 	mov	r3, #16
80026ba4:	e51b0008 	ldr	r0, [fp, #-8]
80026ba8:	ebfff37c 	bl	800239a0 <writei>
80026bac:	e1a03000 	mov	r3, r0
80026bb0:	e3530010 	cmp	r3, #16
80026bb4:	0a000001 	beq	80026bc0 <sys_unlink+0x150>
80026bb8:	e59f00b0 	ldr	r0, [pc, #176]	@ 80026c70 <sys_unlink+0x200>
80026bbc:	ebffebbe 	bl	80021abc <panic>
80026bc0:	e51b300c 	ldr	r3, [fp, #-12]
80026bc4:	e1d331f0 	ldrsh	r3, [r3, #16]
80026bc8:	e3530001 	cmp	r3, #1
80026bcc:	1a000009 	bne	80026bf8 <sys_unlink+0x188>
80026bd0:	e51b3008 	ldr	r3, [fp, #-8]
80026bd4:	e1d331f6 	ldrsh	r3, [r3, #22]
80026bd8:	e6ff3073 	uxth	r3, r3
80026bdc:	e2433001 	sub	r3, r3, #1
80026be0:	e6ff3073 	uxth	r3, r3
80026be4:	e6bf2073 	sxth	r2, r3
80026be8:	e51b3008 	ldr	r3, [fp, #-8]
80026bec:	e1c321b6 	strh	r2, [r3, #22]
80026bf0:	e51b0008 	ldr	r0, [fp, #-8]
80026bf4:	ebfff0a8 	bl	80022e9c <iupdate>
80026bf8:	e51b0008 	ldr	r0, [fp, #-8]
80026bfc:	ebfff201 	bl	80023408 <iunlockput>
80026c00:	e51b300c 	ldr	r3, [fp, #-12]
80026c04:	e1d331f6 	ldrsh	r3, [r3, #22]
80026c08:	e6ff3073 	uxth	r3, r3
80026c0c:	e2433001 	sub	r3, r3, #1
80026c10:	e6ff3073 	uxth	r3, r3
80026c14:	e6bf2073 	sxth	r2, r3
80026c18:	e51b300c 	ldr	r3, [fp, #-12]
80026c1c:	e1c321b6 	strh	r2, [r3, #22]
80026c20:	e51b000c 	ldr	r0, [fp, #-12]
80026c24:	ebfff09c 	bl	80022e9c <iupdate>
80026c28:	e51b000c 	ldr	r0, [fp, #-12]
80026c2c:	ebfff1f5 	bl	80023408 <iunlockput>
80026c30:	ebfff5f3 	bl	80024404 <commit_trans>
80026c34:	e3a03000 	mov	r3, #0
80026c38:	ea000006 	b	80026c58 <sys_unlink+0x1e8>
80026c3c:	e1a00000 	nop			@ (mov r0, r0)
80026c40:	ea000000 	b	80026c48 <sys_unlink+0x1d8>
80026c44:	e1a00000 	nop			@ (mov r0, r0)
80026c48:	e51b0008 	ldr	r0, [fp, #-8]
80026c4c:	ebfff1ed 	bl	80023408 <iunlockput>
80026c50:	ebfff5eb 	bl	80024404 <commit_trans>
80026c54:	e3e03000 	mvn	r3, #0
80026c58:	e1a00003 	mov	r0, r3
80026c5c:	e24bd004 	sub	sp, fp, #4
80026c60:	e8bd8800 	pop	{fp, pc}
80026c64:	80029798 	.word	0x80029798
80026c68:	8002979c 	.word	0x8002979c
80026c6c:	800297a0 	.word	0x800297a0
80026c70:	800297b4 	.word	0x800297b4

80026c74 <create>:
80026c74:	e92d4800 	push	{fp, lr}
80026c78:	e28db004 	add	fp, sp, #4
80026c7c:	e24dd030 	sub	sp, sp, #48	@ 0x30
80026c80:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
80026c84:	e1a00001 	mov	r0, r1
80026c88:	e1a01002 	mov	r1, r2
80026c8c:	e1a02003 	mov	r2, r3
80026c90:	e1a03000 	mov	r3, r0
80026c94:	e14b32ba 	strh	r3, [fp, #-42]	@ 0xffffffd6
80026c98:	e1a03001 	mov	r3, r1
80026c9c:	e14b32bc 	strh	r3, [fp, #-44]	@ 0xffffffd4
80026ca0:	e1a03002 	mov	r3, r2
80026ca4:	e14b32be 	strh	r3, [fp, #-46]	@ 0xffffffd2
80026ca8:	e24b3020 	sub	r3, fp, #32
80026cac:	e1a01003 	mov	r1, r3
80026cb0:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80026cb4:	ebfff4f2 	bl	80024084 <nameiparent>
80026cb8:	e50b0008 	str	r0, [fp, #-8]
80026cbc:	e51b3008 	ldr	r3, [fp, #-8]
80026cc0:	e3530000 	cmp	r3, #0
80026cc4:	1a000001 	bne	80026cd0 <create+0x5c>
80026cc8:	e3a03000 	mov	r3, #0
80026ccc:	ea000063 	b	80026e60 <create+0x1ec>
80026cd0:	e51b0008 	ldr	r0, [fp, #-8]
80026cd4:	ebfff10a 	bl	80023104 <ilock>
80026cd8:	e24b2010 	sub	r2, fp, #16
80026cdc:	e24b3020 	sub	r3, fp, #32
80026ce0:	e1a01003 	mov	r1, r3
80026ce4:	e51b0008 	ldr	r0, [fp, #-8]
80026ce8:	ebfff3c0 	bl	80023bf0 <dirlookup>
80026cec:	e50b000c 	str	r0, [fp, #-12]
80026cf0:	e51b300c 	ldr	r3, [fp, #-12]
80026cf4:	e3530000 	cmp	r3, #0
80026cf8:	0a000010 	beq	80026d40 <create+0xcc>
80026cfc:	e51b0008 	ldr	r0, [fp, #-8]
80026d00:	ebfff1c0 	bl	80023408 <iunlockput>
80026d04:	e51b000c 	ldr	r0, [fp, #-12]
80026d08:	ebfff0fd 	bl	80023104 <ilock>
80026d0c:	e15b32fa 	ldrsh	r3, [fp, #-42]	@ 0xffffffd6
80026d10:	e3530002 	cmp	r3, #2
80026d14:	1a000005 	bne	80026d30 <create+0xbc>
80026d18:	e51b300c 	ldr	r3, [fp, #-12]
80026d1c:	e1d331f0 	ldrsh	r3, [r3, #16]
80026d20:	e3530002 	cmp	r3, #2
80026d24:	1a000001 	bne	80026d30 <create+0xbc>
80026d28:	e51b300c 	ldr	r3, [fp, #-12]
80026d2c:	ea00004b 	b	80026e60 <create+0x1ec>
80026d30:	e51b000c 	ldr	r0, [fp, #-12]
80026d34:	ebfff1b3 	bl	80023408 <iunlockput>
80026d38:	e3a03000 	mov	r3, #0
80026d3c:	ea000047 	b	80026e60 <create+0x1ec>
80026d40:	e51b3008 	ldr	r3, [fp, #-8]
80026d44:	e5933000 	ldr	r3, [r3]
80026d48:	e15b22fa 	ldrsh	r2, [fp, #-42]	@ 0xffffffd6
80026d4c:	e1a01002 	mov	r1, r2
80026d50:	e1a00003 	mov	r0, r3
80026d54:	ebfff010 	bl	80022d9c <ialloc>
80026d58:	e50b000c 	str	r0, [fp, #-12]
80026d5c:	e51b300c 	ldr	r3, [fp, #-12]
80026d60:	e3530000 	cmp	r3, #0
80026d64:	1a000001 	bne	80026d70 <create+0xfc>
80026d68:	e59f00fc 	ldr	r0, [pc, #252]	@ 80026e6c <create+0x1f8>
80026d6c:	ebffeb52 	bl	80021abc <panic>
80026d70:	e51b000c 	ldr	r0, [fp, #-12]
80026d74:	ebfff0e2 	bl	80023104 <ilock>
80026d78:	e51b300c 	ldr	r3, [fp, #-12]
80026d7c:	e15b22bc 	ldrh	r2, [fp, #-44]	@ 0xffffffd4
80026d80:	e1c321b2 	strh	r2, [r3, #18]
80026d84:	e51b300c 	ldr	r3, [fp, #-12]
80026d88:	e15b22be 	ldrh	r2, [fp, #-46]	@ 0xffffffd2
80026d8c:	e1c321b4 	strh	r2, [r3, #20]
80026d90:	e51b300c 	ldr	r3, [fp, #-12]
80026d94:	e3a02001 	mov	r2, #1
80026d98:	e1c321b6 	strh	r2, [r3, #22]
80026d9c:	e51b000c 	ldr	r0, [fp, #-12]
80026da0:	ebfff03d 	bl	80022e9c <iupdate>
80026da4:	e15b32fa 	ldrsh	r3, [fp, #-42]	@ 0xffffffd6
80026da8:	e3530001 	cmp	r3, #1
80026dac:	1a00001d 	bne	80026e28 <create+0x1b4>
80026db0:	e51b3008 	ldr	r3, [fp, #-8]
80026db4:	e1d331f6 	ldrsh	r3, [r3, #22]
80026db8:	e6ff3073 	uxth	r3, r3
80026dbc:	e2833001 	add	r3, r3, #1
80026dc0:	e6ff3073 	uxth	r3, r3
80026dc4:	e6bf2073 	sxth	r2, r3
80026dc8:	e51b3008 	ldr	r3, [fp, #-8]
80026dcc:	e1c321b6 	strh	r2, [r3, #22]
80026dd0:	e51b0008 	ldr	r0, [fp, #-8]
80026dd4:	ebfff030 	bl	80022e9c <iupdate>
80026dd8:	e51b300c 	ldr	r3, [fp, #-12]
80026ddc:	e5933004 	ldr	r3, [r3, #4]
80026de0:	e1a02003 	mov	r2, r3
80026de4:	e59f1084 	ldr	r1, [pc, #132]	@ 80026e70 <create+0x1fc>
80026de8:	e51b000c 	ldr	r0, [fp, #-12]
80026dec:	ebfff3c1 	bl	80023cf8 <dirlink>
80026df0:	e1a03000 	mov	r3, r0
80026df4:	e3530000 	cmp	r3, #0
80026df8:	ba000008 	blt	80026e20 <create+0x1ac>
80026dfc:	e51b3008 	ldr	r3, [fp, #-8]
80026e00:	e5933004 	ldr	r3, [r3, #4]
80026e04:	e1a02003 	mov	r2, r3
80026e08:	e59f1064 	ldr	r1, [pc, #100]	@ 80026e74 <create+0x200>
80026e0c:	e51b000c 	ldr	r0, [fp, #-12]
80026e10:	ebfff3b8 	bl	80023cf8 <dirlink>
80026e14:	e1a03000 	mov	r3, r0
80026e18:	e3530000 	cmp	r3, #0
80026e1c:	aa000001 	bge	80026e28 <create+0x1b4>
80026e20:	e59f0050 	ldr	r0, [pc, #80]	@ 80026e78 <create+0x204>
80026e24:	ebffeb24 	bl	80021abc <panic>
80026e28:	e51b300c 	ldr	r3, [fp, #-12]
80026e2c:	e5932004 	ldr	r2, [r3, #4]
80026e30:	e24b3020 	sub	r3, fp, #32
80026e34:	e1a01003 	mov	r1, r3
80026e38:	e51b0008 	ldr	r0, [fp, #-8]
80026e3c:	ebfff3ad 	bl	80023cf8 <dirlink>
80026e40:	e1a03000 	mov	r3, r0
80026e44:	e3530000 	cmp	r3, #0
80026e48:	aa000001 	bge	80026e54 <create+0x1e0>
80026e4c:	e59f0028 	ldr	r0, [pc, #40]	@ 80026e7c <create+0x208>
80026e50:	ebffeb19 	bl	80021abc <panic>
80026e54:	e51b0008 	ldr	r0, [fp, #-8]
80026e58:	ebfff16a 	bl	80023408 <iunlockput>
80026e5c:	e51b300c 	ldr	r3, [fp, #-12]
80026e60:	e1a00003 	mov	r0, r3
80026e64:	e24bd004 	sub	sp, fp, #4
80026e68:	e8bd8800 	pop	{fp, pc}
80026e6c:	800297c4 	.word	0x800297c4
80026e70:	80029798 	.word	0x80029798
80026e74:	8002979c 	.word	0x8002979c
80026e78:	800297d4 	.word	0x800297d4
80026e7c:	800297e0 	.word	0x800297e0

80026e80 <sys_open>:
80026e80:	e92d4800 	push	{fp, lr}
80026e84:	e28db004 	add	fp, sp, #4
80026e88:	e24dd018 	sub	sp, sp, #24
80026e8c:	e24b3014 	sub	r3, fp, #20
80026e90:	e1a01003 	mov	r1, r3
80026e94:	e3a00000 	mov	r0, #0
80026e98:	ebfffd21 	bl	80026324 <argstr>
80026e9c:	e1a03000 	mov	r3, r0
80026ea0:	e3530000 	cmp	r3, #0
80026ea4:	ba000006 	blt	80026ec4 <sys_open+0x44>
80026ea8:	e24b3018 	sub	r3, fp, #24
80026eac:	e1a01003 	mov	r1, r3
80026eb0:	e3a00001 	mov	r0, #1
80026eb4:	ebfffcd6 	bl	80026214 <argint>
80026eb8:	e1a03000 	mov	r3, r0
80026ebc:	e3530000 	cmp	r3, #0
80026ec0:	aa000001 	bge	80026ecc <sys_open+0x4c>
80026ec4:	e3e03000 	mvn	r3, #0
80026ec8:	ea00005c 	b	80027040 <sys_open+0x1c0>
80026ecc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026ed0:	e2033c02 	and	r3, r3, #512	@ 0x200
80026ed4:	e3530000 	cmp	r3, #0
80026ed8:	0a00000c 	beq	80026f10 <sys_open+0x90>
80026edc:	ebfff534 	bl	800243b4 <begin_trans>
80026ee0:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80026ee4:	e3a03000 	mov	r3, #0
80026ee8:	e3a02000 	mov	r2, #0
80026eec:	e3a01002 	mov	r1, #2
80026ef0:	ebffff5f 	bl	80026c74 <create>
80026ef4:	e50b0008 	str	r0, [fp, #-8]
80026ef8:	ebfff541 	bl	80024404 <commit_trans>
80026efc:	e51b3008 	ldr	r3, [fp, #-8]
80026f00:	e3530000 	cmp	r3, #0
80026f04:	1a000017 	bne	80026f68 <sys_open+0xe8>
80026f08:	e3e03000 	mvn	r3, #0
80026f0c:	ea00004b 	b	80027040 <sys_open+0x1c0>
80026f10:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80026f14:	e1a00003 	mov	r0, r3
80026f18:	ebfff44c 	bl	80024050 <namei>
80026f1c:	e50b0008 	str	r0, [fp, #-8]
80026f20:	e51b3008 	ldr	r3, [fp, #-8]
80026f24:	e3530000 	cmp	r3, #0
80026f28:	1a000001 	bne	80026f34 <sys_open+0xb4>
80026f2c:	e3e03000 	mvn	r3, #0
80026f30:	ea000042 	b	80027040 <sys_open+0x1c0>
80026f34:	e51b0008 	ldr	r0, [fp, #-8]
80026f38:	ebfff071 	bl	80023104 <ilock>
80026f3c:	e51b3008 	ldr	r3, [fp, #-8]
80026f40:	e1d331f0 	ldrsh	r3, [r3, #16]
80026f44:	e3530001 	cmp	r3, #1
80026f48:	1a000006 	bne	80026f68 <sys_open+0xe8>
80026f4c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026f50:	e3530000 	cmp	r3, #0
80026f54:	0a000003 	beq	80026f68 <sys_open+0xe8>
80026f58:	e51b0008 	ldr	r0, [fp, #-8]
80026f5c:	ebfff129 	bl	80023408 <iunlockput>
80026f60:	e3e03000 	mvn	r3, #0
80026f64:	ea000035 	b	80027040 <sys_open+0x1c0>
80026f68:	ebffed5e 	bl	800224e8 <filealloc>
80026f6c:	e50b000c 	str	r0, [fp, #-12]
80026f70:	e51b300c 	ldr	r3, [fp, #-12]
80026f74:	e3530000 	cmp	r3, #0
80026f78:	0a000005 	beq	80026f94 <sys_open+0x114>
80026f7c:	e51b000c 	ldr	r0, [fp, #-12]
80026f80:	ebfffd69 	bl	8002652c <fdalloc>
80026f84:	e50b0010 	str	r0, [fp, #-16]
80026f88:	e51b3010 	ldr	r3, [fp, #-16]
80026f8c:	e3530000 	cmp	r3, #0
80026f90:	aa000008 	bge	80026fb8 <sys_open+0x138>
80026f94:	e51b300c 	ldr	r3, [fp, #-12]
80026f98:	e3530000 	cmp	r3, #0
80026f9c:	0a000001 	beq	80026fa8 <sys_open+0x128>
80026fa0:	e51b000c 	ldr	r0, [fp, #-12]
80026fa4:	ebffed8b 	bl	800225d8 <fileclose>
80026fa8:	e51b0008 	ldr	r0, [fp, #-8]
80026fac:	ebfff115 	bl	80023408 <iunlockput>
80026fb0:	e3e03000 	mvn	r3, #0
80026fb4:	ea000021 	b	80027040 <sys_open+0x1c0>
80026fb8:	e51b0008 	ldr	r0, [fp, #-8]
80026fbc:	ebfff0b4 	bl	80023294 <iunlock>
80026fc0:	e51b300c 	ldr	r3, [fp, #-12]
80026fc4:	e3a02002 	mov	r2, #2
80026fc8:	e5c32000 	strb	r2, [r3]
80026fcc:	e51b300c 	ldr	r3, [fp, #-12]
80026fd0:	e51b2008 	ldr	r2, [fp, #-8]
80026fd4:	e5832010 	str	r2, [r3, #16]
80026fd8:	e51b300c 	ldr	r3, [fp, #-12]
80026fdc:	e3a02000 	mov	r2, #0
80026fe0:	e5832014 	str	r2, [r3, #20]
80026fe4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80026fe8:	e2033001 	and	r3, r3, #1
80026fec:	e2033001 	and	r3, r3, #1
80026ff0:	e2233001 	eor	r3, r3, #1
80026ff4:	e6ef3073 	uxtb	r3, r3
80026ff8:	e1a02003 	mov	r2, r3
80026ffc:	e51b300c 	ldr	r3, [fp, #-12]
80027000:	e5c32008 	strb	r2, [r3, #8]
80027004:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027008:	e2033001 	and	r3, r3, #1
8002700c:	e3530000 	cmp	r3, #0
80027010:	1a000003 	bne	80027024 <sys_open+0x1a4>
80027014:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027018:	e2033002 	and	r3, r3, #2
8002701c:	e3530000 	cmp	r3, #0
80027020:	0a000001 	beq	8002702c <sys_open+0x1ac>
80027024:	e3a03001 	mov	r3, #1
80027028:	ea000000 	b	80027030 <sys_open+0x1b0>
8002702c:	e3a03000 	mov	r3, #0
80027030:	e6ef2073 	uxtb	r2, r3
80027034:	e51b300c 	ldr	r3, [fp, #-12]
80027038:	e5c32009 	strb	r2, [r3, #9]
8002703c:	e51b3010 	ldr	r3, [fp, #-16]
80027040:	e1a00003 	mov	r0, r3
80027044:	e24bd004 	sub	sp, fp, #4
80027048:	e8bd8800 	pop	{fp, pc}

8002704c <sys_mkdir>:
8002704c:	e92d4800 	push	{fp, lr}
80027050:	e28db004 	add	fp, sp, #4
80027054:	e24dd008 	sub	sp, sp, #8
80027058:	ebfff4d5 	bl	800243b4 <begin_trans>
8002705c:	e24b300c 	sub	r3, fp, #12
80027060:	e1a01003 	mov	r1, r3
80027064:	e3a00000 	mov	r0, #0
80027068:	ebfffcad 	bl	80026324 <argstr>
8002706c:	e1a03000 	mov	r3, r0
80027070:	e3530000 	cmp	r3, #0
80027074:	ba000008 	blt	8002709c <sys_mkdir+0x50>
80027078:	e51b000c 	ldr	r0, [fp, #-12]
8002707c:	e3a03000 	mov	r3, #0
80027080:	e3a02000 	mov	r2, #0
80027084:	e3a01001 	mov	r1, #1
80027088:	ebfffef9 	bl	80026c74 <create>
8002708c:	e50b0008 	str	r0, [fp, #-8]
80027090:	e51b3008 	ldr	r3, [fp, #-8]
80027094:	e3530000 	cmp	r3, #0
80027098:	1a000002 	bne	800270a8 <sys_mkdir+0x5c>
8002709c:	ebfff4d8 	bl	80024404 <commit_trans>
800270a0:	e3e03000 	mvn	r3, #0
800270a4:	ea000003 	b	800270b8 <sys_mkdir+0x6c>
800270a8:	e51b0008 	ldr	r0, [fp, #-8]
800270ac:	ebfff0d5 	bl	80023408 <iunlockput>
800270b0:	ebfff4d3 	bl	80024404 <commit_trans>
800270b4:	e3a03000 	mov	r3, #0
800270b8:	e1a00003 	mov	r0, r3
800270bc:	e24bd004 	sub	sp, fp, #4
800270c0:	e8bd8800 	pop	{fp, pc}

800270c4 <sys_mknod>:
800270c4:	e92d4800 	push	{fp, lr}
800270c8:	e28db004 	add	fp, sp, #4
800270cc:	e24dd018 	sub	sp, sp, #24
800270d0:	ebfff4b7 	bl	800243b4 <begin_trans>
800270d4:	e24b3010 	sub	r3, fp, #16
800270d8:	e1a01003 	mov	r1, r3
800270dc:	e3a00000 	mov	r0, #0
800270e0:	ebfffc8f 	bl	80026324 <argstr>
800270e4:	e50b0008 	str	r0, [fp, #-8]
800270e8:	e51b3008 	ldr	r3, [fp, #-8]
800270ec:	e3530000 	cmp	r3, #0
800270f0:	ba000018 	blt	80027158 <sys_mknod+0x94>
800270f4:	e24b3014 	sub	r3, fp, #20
800270f8:	e1a01003 	mov	r1, r3
800270fc:	e3a00001 	mov	r0, #1
80027100:	ebfffc43 	bl	80026214 <argint>
80027104:	e1a03000 	mov	r3, r0
80027108:	e3530000 	cmp	r3, #0
8002710c:	ba000011 	blt	80027158 <sys_mknod+0x94>
80027110:	e24b3018 	sub	r3, fp, #24
80027114:	e1a01003 	mov	r1, r3
80027118:	e3a00002 	mov	r0, #2
8002711c:	ebfffc3c 	bl	80026214 <argint>
80027120:	e1a03000 	mov	r3, r0
80027124:	e3530000 	cmp	r3, #0
80027128:	ba00000a 	blt	80027158 <sys_mknod+0x94>
8002712c:	e51b0010 	ldr	r0, [fp, #-16]
80027130:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80027134:	e6bf2073 	sxth	r2, r3
80027138:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
8002713c:	e6bf3073 	sxth	r3, r3
80027140:	e3a01003 	mov	r1, #3
80027144:	ebfffeca 	bl	80026c74 <create>
80027148:	e50b000c 	str	r0, [fp, #-12]
8002714c:	e51b300c 	ldr	r3, [fp, #-12]
80027150:	e3530000 	cmp	r3, #0
80027154:	1a000002 	bne	80027164 <sys_mknod+0xa0>
80027158:	ebfff4a9 	bl	80024404 <commit_trans>
8002715c:	e3e03000 	mvn	r3, #0
80027160:	ea000003 	b	80027174 <sys_mknod+0xb0>
80027164:	e51b000c 	ldr	r0, [fp, #-12]
80027168:	ebfff0a6 	bl	80023408 <iunlockput>
8002716c:	ebfff4a4 	bl	80024404 <commit_trans>
80027170:	e3a03000 	mov	r3, #0
80027174:	e1a00003 	mov	r0, r3
80027178:	e24bd004 	sub	sp, fp, #4
8002717c:	e8bd8800 	pop	{fp, pc}

80027180 <sys_chdir>:
80027180:	e92d4800 	push	{fp, lr}
80027184:	e28db004 	add	fp, sp, #4
80027188:	e24dd008 	sub	sp, sp, #8
8002718c:	e24b300c 	sub	r3, fp, #12
80027190:	e1a01003 	mov	r1, r3
80027194:	e3a00000 	mov	r0, #0
80027198:	ebfffc61 	bl	80026324 <argstr>
8002719c:	e1a03000 	mov	r3, r0
800271a0:	e3530000 	cmp	r3, #0
800271a4:	ba000006 	blt	800271c4 <sys_chdir+0x44>
800271a8:	e51b300c 	ldr	r3, [fp, #-12]
800271ac:	e1a00003 	mov	r0, r3
800271b0:	ebfff3a6 	bl	80024050 <namei>
800271b4:	e50b0008 	str	r0, [fp, #-8]
800271b8:	e51b3008 	ldr	r3, [fp, #-8]
800271bc:	e3530000 	cmp	r3, #0
800271c0:	1a000001 	bne	800271cc <sys_chdir+0x4c>
800271c4:	e3e03000 	mvn	r3, #0
800271c8:	ea000015 	b	80027224 <sys_chdir+0xa4>
800271cc:	e51b0008 	ldr	r0, [fp, #-8]
800271d0:	ebffefcb 	bl	80023104 <ilock>
800271d4:	e51b3008 	ldr	r3, [fp, #-8]
800271d8:	e1d331f0 	ldrsh	r3, [r3, #16]
800271dc:	e3530001 	cmp	r3, #1
800271e0:	0a000003 	beq	800271f4 <sys_chdir+0x74>
800271e4:	e51b0008 	ldr	r0, [fp, #-8]
800271e8:	ebfff086 	bl	80023408 <iunlockput>
800271ec:	e3e03000 	mvn	r3, #0
800271f0:	ea00000b 	b	80027224 <sys_chdir+0xa4>
800271f4:	e51b0008 	ldr	r0, [fp, #-8]
800271f8:	ebfff025 	bl	80023294 <iunlock>
800271fc:	e59f302c 	ldr	r3, [pc, #44]	@ 80027230 <sys_chdir+0xb0>
80027200:	e5933000 	ldr	r3, [r3]
80027204:	e5933068 	ldr	r3, [r3, #104]	@ 0x68
80027208:	e1a00003 	mov	r0, r3
8002720c:	ebfff042 	bl	8002331c <iput>
80027210:	e59f3018 	ldr	r3, [pc, #24]	@ 80027230 <sys_chdir+0xb0>
80027214:	e5933000 	ldr	r3, [r3]
80027218:	e51b2008 	ldr	r2, [fp, #-8]
8002721c:	e5832068 	str	r2, [r3, #104]	@ 0x68
80027220:	e3a03000 	mov	r3, #0
80027224:	e1a00003 	mov	r0, r3
80027228:	e24bd004 	sub	sp, fp, #4
8002722c:	e8bd8800 	pop	{fp, pc}
80027230:	800b003c 	.word	0x800b003c

80027234 <sys_exec>:
80027234:	e92d4800 	push	{fp, lr}
80027238:	e28db004 	add	fp, sp, #4
8002723c:	e24dd090 	sub	sp, sp, #144	@ 0x90
80027240:	e24b300c 	sub	r3, fp, #12
80027244:	e1a01003 	mov	r1, r3
80027248:	e3a00000 	mov	r0, #0
8002724c:	ebfffc34 	bl	80026324 <argstr>
80027250:	e1a03000 	mov	r3, r0
80027254:	e3530000 	cmp	r3, #0
80027258:	ba000006 	blt	80027278 <sys_exec+0x44>
8002725c:	e24b3090 	sub	r3, fp, #144	@ 0x90
80027260:	e1a01003 	mov	r1, r3
80027264:	e3a00001 	mov	r0, #1
80027268:	ebfffbe9 	bl	80026214 <argint>
8002726c:	e1a03000 	mov	r3, r0
80027270:	e3530000 	cmp	r3, #0
80027274:	aa000001 	bge	80027280 <sys_exec+0x4c>
80027278:	e3e03000 	mvn	r3, #0
8002727c:	ea00003a 	b	8002736c <sys_exec+0x138>
80027280:	e24b308c 	sub	r3, fp, #140	@ 0x8c
80027284:	e3a02080 	mov	r2, #128	@ 0x80
80027288:	e3a01000 	mov	r1, #0
8002728c:	e1a00003 	mov	r0, r3
80027290:	ebffe35a 	bl	80020000 <memset>
80027294:	e3a03000 	mov	r3, #0
80027298:	e50b3008 	str	r3, [fp, #-8]
8002729c:	e51b3008 	ldr	r3, [fp, #-8]
800272a0:	e353001f 	cmp	r3, #31
800272a4:	9a000001 	bls	800272b0 <sys_exec+0x7c>
800272a8:	e3e03000 	mvn	r3, #0
800272ac:	ea00002e 	b	8002736c <sys_exec+0x138>
800272b0:	e51b3008 	ldr	r3, [fp, #-8]
800272b4:	e1a03103 	lsl	r3, r3, #2
800272b8:	e1a02003 	mov	r2, r3
800272bc:	e51b3090 	ldr	r3, [fp, #-144]	@ 0xffffff70
800272c0:	e0823003 	add	r3, r2, r3
800272c4:	e24b2094 	sub	r2, fp, #148	@ 0x94
800272c8:	e1a01002 	mov	r1, r2
800272cc:	e1a00003 	mov	r0, r3
800272d0:	ebfffb83 	bl	800260e4 <fetchint>
800272d4:	e1a03000 	mov	r3, r0
800272d8:	e3530000 	cmp	r3, #0
800272dc:	aa000001 	bge	800272e8 <sys_exec+0xb4>
800272e0:	e3e03000 	mvn	r3, #0
800272e4:	ea000020 	b	8002736c <sys_exec+0x138>
800272e8:	e51b3094 	ldr	r3, [fp, #-148]	@ 0xffffff6c
800272ec:	e3530000 	cmp	r3, #0
800272f0:	1a00000d 	bne	8002732c <sys_exec+0xf8>
800272f4:	e51b3008 	ldr	r3, [fp, #-8]
800272f8:	e1a03103 	lsl	r3, r3, #2
800272fc:	e2433004 	sub	r3, r3, #4
80027300:	e083300b 	add	r3, r3, fp
80027304:	e3a02000 	mov	r2, #0
80027308:	e5032088 	str	r2, [r3, #-136]	@ 0xffffff78
8002730c:	e1a00000 	nop			@ (mov r0, r0)
80027310:	e51b300c 	ldr	r3, [fp, #-12]
80027314:	e24b208c 	sub	r2, fp, #140	@ 0x8c
80027318:	e1a01002 	mov	r1, r2
8002731c:	e1a00003 	mov	r0, r3
80027320:	ebffeb34 	bl	80021ff8 <exec>
80027324:	e1a03000 	mov	r3, r0
80027328:	ea00000f 	b	8002736c <sys_exec+0x138>
8002732c:	e51b0094 	ldr	r0, [fp, #-148]	@ 0xffffff6c
80027330:	e24b208c 	sub	r2, fp, #140	@ 0x8c
80027334:	e51b3008 	ldr	r3, [fp, #-8]
80027338:	e1a03103 	lsl	r3, r3, #2
8002733c:	e0823003 	add	r3, r2, r3
80027340:	e1a01003 	mov	r1, r3
80027344:	ebfffb84 	bl	8002615c <fetchstr>
80027348:	e1a03000 	mov	r3, r0
8002734c:	e3530000 	cmp	r3, #0
80027350:	aa000001 	bge	8002735c <sys_exec+0x128>
80027354:	e3e03000 	mvn	r3, #0
80027358:	ea000003 	b	8002736c <sys_exec+0x138>
8002735c:	e51b3008 	ldr	r3, [fp, #-8]
80027360:	e2833001 	add	r3, r3, #1
80027364:	e50b3008 	str	r3, [fp, #-8]
80027368:	eaffffcb 	b	8002729c <sys_exec+0x68>
8002736c:	e1a00003 	mov	r0, r3
80027370:	e24bd004 	sub	sp, fp, #4
80027374:	e8bd8800 	pop	{fp, pc}

80027378 <sys_pipe>:
80027378:	e92d4800 	push	{fp, lr}
8002737c:	e28db004 	add	fp, sp, #4
80027380:	e24dd018 	sub	sp, sp, #24
80027384:	e24b3010 	sub	r3, fp, #16
80027388:	e3a02008 	mov	r2, #8
8002738c:	e1a01003 	mov	r1, r3
80027390:	e3a00000 	mov	r0, #0
80027394:	ebfffbb9 	bl	80026280 <argptr>
80027398:	e1a03000 	mov	r3, r0
8002739c:	e3530000 	cmp	r3, #0
800273a0:	aa000001 	bge	800273ac <sys_pipe+0x34>
800273a4:	e3e03000 	mvn	r3, #0
800273a8:	ea000032 	b	80027478 <sys_pipe+0x100>
800273ac:	e24b2018 	sub	r2, fp, #24
800273b0:	e24b3014 	sub	r3, fp, #20
800273b4:	e1a01002 	mov	r1, r2
800273b8:	e1a00003 	mov	r0, r3
800273bc:	ebfff523 	bl	80024850 <pipealloc>
800273c0:	e1a03000 	mov	r3, r0
800273c4:	e3530000 	cmp	r3, #0
800273c8:	aa000001 	bge	800273d4 <sys_pipe+0x5c>
800273cc:	e3e03000 	mvn	r3, #0
800273d0:	ea000028 	b	80027478 <sys_pipe+0x100>
800273d4:	e3e03000 	mvn	r3, #0
800273d8:	e50b3008 	str	r3, [fp, #-8]
800273dc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800273e0:	e1a00003 	mov	r0, r3
800273e4:	ebfffc50 	bl	8002652c <fdalloc>
800273e8:	e50b0008 	str	r0, [fp, #-8]
800273ec:	e51b3008 	ldr	r3, [fp, #-8]
800273f0:	e3530000 	cmp	r3, #0
800273f4:	ba000006 	blt	80027414 <sys_pipe+0x9c>
800273f8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800273fc:	e1a00003 	mov	r0, r3
80027400:	ebfffc49 	bl	8002652c <fdalloc>
80027404:	e50b000c 	str	r0, [fp, #-12]
80027408:	e51b300c 	ldr	r3, [fp, #-12]
8002740c:	e3530000 	cmp	r3, #0
80027410:	aa000010 	bge	80027458 <sys_pipe+0xe0>
80027414:	e51b3008 	ldr	r3, [fp, #-8]
80027418:	e3530000 	cmp	r3, #0
8002741c:	ba000005 	blt	80027438 <sys_pipe+0xc0>
80027420:	e59f305c 	ldr	r3, [pc, #92]	@ 80027484 <sys_pipe+0x10c>
80027424:	e5933000 	ldr	r3, [r3]
80027428:	e51b2008 	ldr	r2, [fp, #-8]
8002742c:	e282200a 	add	r2, r2, #10
80027430:	e3a01000 	mov	r1, #0
80027434:	e7831102 	str	r1, [r3, r2, lsl #2]
80027438:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002743c:	e1a00003 	mov	r0, r3
80027440:	ebffec64 	bl	800225d8 <fileclose>
80027444:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80027448:	e1a00003 	mov	r0, r3
8002744c:	ebffec61 	bl	800225d8 <fileclose>
80027450:	e3e03000 	mvn	r3, #0
80027454:	ea000007 	b	80027478 <sys_pipe+0x100>
80027458:	e51b3010 	ldr	r3, [fp, #-16]
8002745c:	e51b2008 	ldr	r2, [fp, #-8]
80027460:	e5832000 	str	r2, [r3]
80027464:	e51b3010 	ldr	r3, [fp, #-16]
80027468:	e2833004 	add	r3, r3, #4
8002746c:	e51b200c 	ldr	r2, [fp, #-12]
80027470:	e5832000 	str	r2, [r3]
80027474:	e3a03000 	mov	r3, #0
80027478:	e1a00003 	mov	r0, r3
8002747c:	e24bd004 	sub	sp, fp, #4
80027480:	e8bd8800 	pop	{fp, pc}
80027484:	800b003c 	.word	0x800b003c

80027488 <sys_fork>:
80027488:	e92d4800 	push	{fp, lr}
8002748c:	e28db004 	add	fp, sp, #4
80027490:	ebfff743 	bl	800251a4 <fork>
80027494:	e1a03000 	mov	r3, r0
80027498:	e1a00003 	mov	r0, r3
8002749c:	e8bd8800 	pop	{fp, pc}

800274a0 <sys_exit>:
800274a0:	e92d4800 	push	{fp, lr}
800274a4:	e28db004 	add	fp, sp, #4
800274a8:	ebfff7bc 	bl	800253a0 <exit>
800274ac:	e3a03000 	mov	r3, #0
800274b0:	e1a00003 	mov	r0, r3
800274b4:	e8bd8800 	pop	{fp, pc}

800274b8 <sys_wait>:
800274b8:	e92d4800 	push	{fp, lr}
800274bc:	e28db004 	add	fp, sp, #4
800274c0:	ebfff818 	bl	80025528 <wait>
800274c4:	e1a03000 	mov	r3, r0
800274c8:	e1a00003 	mov	r0, r3
800274cc:	e8bd8800 	pop	{fp, pc}

800274d0 <sys_kill>:
800274d0:	e92d4800 	push	{fp, lr}
800274d4:	e28db004 	add	fp, sp, #4
800274d8:	e24dd008 	sub	sp, sp, #8
800274dc:	e24b3008 	sub	r3, fp, #8
800274e0:	e1a01003 	mov	r1, r3
800274e4:	e3a00000 	mov	r0, #0
800274e8:	ebfffb49 	bl	80026214 <argint>
800274ec:	e1a03000 	mov	r3, r0
800274f0:	e3530000 	cmp	r3, #0
800274f4:	aa000001 	bge	80027500 <sys_kill+0x30>
800274f8:	e3e03000 	mvn	r3, #0
800274fc:	ea000003 	b	80027510 <sys_kill+0x40>
80027500:	e51b3008 	ldr	r3, [fp, #-8]
80027504:	e1a00003 	mov	r0, r3
80027508:	ebfffa38 	bl	80025df0 <kill>
8002750c:	e1a03000 	mov	r3, r0
80027510:	e1a00003 	mov	r0, r3
80027514:	e24bd004 	sub	sp, fp, #4
80027518:	e8bd8800 	pop	{fp, pc}

8002751c <sys_getpid>:
8002751c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80027520:	e28db000 	add	fp, sp, #0
80027524:	e59f3014 	ldr	r3, [pc, #20]	@ 80027540 <sys_getpid+0x24>
80027528:	e5933000 	ldr	r3, [r3]
8002752c:	e5933010 	ldr	r3, [r3, #16]
80027530:	e1a00003 	mov	r0, r3
80027534:	e28bd000 	add	sp, fp, #0
80027538:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
8002753c:	e12fff1e 	bx	lr
80027540:	800b003c 	.word	0x800b003c

80027544 <sys_sbrk>:
80027544:	e92d4800 	push	{fp, lr}
80027548:	e28db004 	add	fp, sp, #4
8002754c:	e24dd008 	sub	sp, sp, #8
80027550:	e24b300c 	sub	r3, fp, #12
80027554:	e1a01003 	mov	r1, r3
80027558:	e3a00000 	mov	r0, #0
8002755c:	ebfffb2c 	bl	80026214 <argint>
80027560:	e1a03000 	mov	r3, r0
80027564:	e3530000 	cmp	r3, #0
80027568:	aa000001 	bge	80027574 <sys_sbrk+0x30>
8002756c:	e3e03000 	mvn	r3, #0
80027570:	ea00000c 	b	800275a8 <sys_sbrk+0x64>
80027574:	e59f3038 	ldr	r3, [pc, #56]	@ 800275b4 <sys_sbrk+0x70>
80027578:	e5933000 	ldr	r3, [r3]
8002757c:	e5933000 	ldr	r3, [r3]
80027580:	e50b3008 	str	r3, [fp, #-8]
80027584:	e51b300c 	ldr	r3, [fp, #-12]
80027588:	e1a00003 	mov	r0, r3
8002758c:	ebfff6c9 	bl	800250b8 <growproc>
80027590:	e1a03000 	mov	r3, r0
80027594:	e3530000 	cmp	r3, #0
80027598:	aa000001 	bge	800275a4 <sys_sbrk+0x60>
8002759c:	e3e03000 	mvn	r3, #0
800275a0:	ea000000 	b	800275a8 <sys_sbrk+0x64>
800275a4:	e51b3008 	ldr	r3, [fp, #-8]
800275a8:	e1a00003 	mov	r0, r3
800275ac:	e24bd004 	sub	sp, fp, #4
800275b0:	e8bd8800 	pop	{fp, pc}
800275b4:	800b003c 	.word	0x800b003c

800275b8 <sys_sleep>:
800275b8:	e92d4800 	push	{fp, lr}
800275bc:	e28db004 	add	fp, sp, #4
800275c0:	e24dd008 	sub	sp, sp, #8
800275c4:	e24b300c 	sub	r3, fp, #12
800275c8:	e1a01003 	mov	r1, r3
800275cc:	e3a00000 	mov	r0, #0
800275d0:	ebfffb0f 	bl	80026214 <argint>
800275d4:	e1a03000 	mov	r3, r0
800275d8:	e3530000 	cmp	r3, #0
800275dc:	aa000001 	bge	800275e8 <sys_sleep+0x30>
800275e0:	e3e03000 	mvn	r3, #0
800275e4:	ea00001b 	b	80027658 <sys_sleep+0xa0>
800275e8:	e59f0074 	ldr	r0, [pc, #116]	@ 80027664 <sys_sleep+0xac>
800275ec:	ebfffa97 	bl	80026050 <acquire>
800275f0:	e59f3070 	ldr	r3, [pc, #112]	@ 80027668 <sys_sleep+0xb0>
800275f4:	e5933000 	ldr	r3, [r3]
800275f8:	e50b3008 	str	r3, [fp, #-8]
800275fc:	ea00000b 	b	80027630 <sys_sleep+0x78>
80027600:	e59f3064 	ldr	r3, [pc, #100]	@ 8002766c <sys_sleep+0xb4>
80027604:	e5933000 	ldr	r3, [r3]
80027608:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
8002760c:	e3530000 	cmp	r3, #0
80027610:	0a000003 	beq	80027624 <sys_sleep+0x6c>
80027614:	e59f0048 	ldr	r0, [pc, #72]	@ 80027664 <sys_sleep+0xac>
80027618:	ebfffa97 	bl	8002607c <release>
8002761c:	e3e03000 	mvn	r3, #0
80027620:	ea00000c 	b	80027658 <sys_sleep+0xa0>
80027624:	e59f1038 	ldr	r1, [pc, #56]	@ 80027664 <sys_sleep+0xac>
80027628:	e59f0038 	ldr	r0, [pc, #56]	@ 80027668 <sys_sleep+0xb0>
8002762c:	ebfff924 	bl	80025ac4 <sleep>
80027630:	e59f3030 	ldr	r3, [pc, #48]	@ 80027668 <sys_sleep+0xb0>
80027634:	e5932000 	ldr	r2, [r3]
80027638:	e51b3008 	ldr	r3, [fp, #-8]
8002763c:	e0423003 	sub	r3, r2, r3
80027640:	e51b200c 	ldr	r2, [fp, #-12]
80027644:	e1530002 	cmp	r3, r2
80027648:	3affffec 	bcc	80027600 <sys_sleep+0x48>
8002764c:	e59f0010 	ldr	r0, [pc, #16]	@ 80027664 <sys_sleep+0xac>
80027650:	ebfffa89 	bl	8002607c <release>
80027654:	e3a03000 	mov	r3, #0
80027658:	e1a00003 	mov	r0, r3
8002765c:	e24bd004 	sub	sp, fp, #4
80027660:	e8bd8800 	pop	{fp, pc}
80027664:	800b0100 	.word	0x800b0100
80027668:	800b0134 	.word	0x800b0134
8002766c:	800b003c 	.word	0x800b003c

80027670 <sys_uptime>:
80027670:	e92d4800 	push	{fp, lr}
80027674:	e28db004 	add	fp, sp, #4
80027678:	e24dd008 	sub	sp, sp, #8
8002767c:	e59f0024 	ldr	r0, [pc, #36]	@ 800276a8 <sys_uptime+0x38>
80027680:	ebfffa72 	bl	80026050 <acquire>
80027684:	e59f3020 	ldr	r3, [pc, #32]	@ 800276ac <sys_uptime+0x3c>
80027688:	e5933000 	ldr	r3, [r3]
8002768c:	e50b3008 	str	r3, [fp, #-8]
80027690:	e59f0010 	ldr	r0, [pc, #16]	@ 800276a8 <sys_uptime+0x38>
80027694:	ebfffa78 	bl	8002607c <release>
80027698:	e51b3008 	ldr	r3, [fp, #-8]
8002769c:	e1a00003 	mov	r0, r3
800276a0:	e24bd004 	sub	sp, fp, #4
800276a4:	e8bd8800 	pop	{fp, pc}
800276a8:	800b0100 	.word	0x800b0100
800276ac:	800b0134 	.word	0x800b0134

800276b0 <sys_getprocinfo>:
800276b0:	e92d4800 	push	{fp, lr}
800276b4:	e28db004 	add	fp, sp, #4
800276b8:	e24dd008 	sub	sp, sp, #8
800276bc:	e24b3008 	sub	r3, fp, #8
800276c0:	e3a02905 	mov	r2, #81920	@ 0x14000
800276c4:	e1a01003 	mov	r1, r3
800276c8:	e3a00000 	mov	r0, #0
800276cc:	ebfffaeb 	bl	80026280 <argptr>
800276d0:	e1a03000 	mov	r3, r0
800276d4:	e3530000 	cmp	r3, #0
800276d8:	aa000001 	bge	800276e4 <sys_getprocinfo+0x34>
800276dc:	e3e03000 	mvn	r3, #0
800276e0:	ea000003 	b	800276f4 <sys_getprocinfo+0x44>
800276e4:	e51b3008 	ldr	r3, [fp, #-8]
800276e8:	e1a00003 	mov	r0, r3
800276ec:	ebfff9eb 	bl	80025ea0 <getprocinfo>
800276f0:	e1a03000 	mov	r3, r0
800276f4:	e1a00003 	mov	r0, r3
800276f8:	e24bd004 	sub	sp, fp, #4
800276fc:	e8bd8800 	pop	{fp, pc}

80027700 <sys_settickets>:
80027700:	e92d4800 	push	{fp, lr}
80027704:	e28db004 	add	fp, sp, #4
80027708:	e24dd008 	sub	sp, sp, #8
8002770c:	e24b3008 	sub	r3, fp, #8
80027710:	e1a01003 	mov	r1, r3
80027714:	e3a00000 	mov	r0, #0
80027718:	ebfffabd 	bl	80026214 <argint>
8002771c:	e1a03000 	mov	r3, r0
80027720:	e3530000 	cmp	r3, #0
80027724:	aa000001 	bge	80027730 <sys_settickets+0x30>
80027728:	e3e03000 	mvn	r3, #0
8002772c:	ea000009 	b	80027758 <sys_settickets+0x58>
80027730:	e51b3008 	ldr	r3, [fp, #-8]
80027734:	e3530000 	cmp	r3, #0
80027738:	ca000001 	bgt	80027744 <sys_settickets+0x44>
8002773c:	e3a03001 	mov	r3, #1
80027740:	e50b3008 	str	r3, [fp, #-8]
80027744:	e59f3018 	ldr	r3, [pc, #24]	@ 80027764 <sys_settickets+0x64>
80027748:	e5933000 	ldr	r3, [r3]
8002774c:	e51b2008 	ldr	r2, [fp, #-8]
80027750:	e5832080 	str	r2, [r3, #128]	@ 0x80
80027754:	e3a03000 	mov	r3, #0
80027758:	e1a00003 	mov	r0, r3
8002775c:	e24bd004 	sub	sp, fp, #4
80027760:	e8bd8800 	pop	{fp, pc}
80027764:	800b003c 	.word	0x800b003c

80027768 <trap_swi>:
80027768:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
8002776c:	e14f2000 	mrs	r2, SPSR
80027770:	e92d0004 	stmfd	sp!, {r2}
80027774:	e92d4000 	stmfd	sp!, {lr}
80027778:	e94d6000 	stmdb	sp, {sp, lr}^
8002777c:	e24dd008 	sub	sp, sp, #8
80027780:	e1a0000d 	mov	r0, sp
80027784:	eb000054 	bl	800278dc <swi_handler>

80027788 <trapret>:
80027788:	e8dd6000 	ldm	sp, {sp, lr}^
8002778c:	e28dd008 	add	sp, sp, #8
80027790:	e8bd4000 	ldmfd	sp!, {lr}
80027794:	e8bd0004 	ldmfd	sp!, {r2}
80027798:	e16ff002 	msr	SPSR_fsxc, r2
8002779c:	e8fd9fff 	ldm	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}^

800277a0 <trap_irq>:
800277a0:	e24ee004 	sub	lr, lr, #4
800277a4:	e92d4007 	push	{r0, r1, r2, lr}
800277a8:	e14f1000 	mrs	r1, SPSR
800277ac:	e1a0000d 	mov	r0, sp
800277b0:	e28dd010 	add	sp, sp, #16
800277b4:	e10f2000 	mrs	r2, CPSR
800277b8:	e3c2201f 	bic	r2, r2, #31
800277bc:	e3822013 	orr	r2, r2, #19
800277c0:	e12ff002 	msr	CPSR_fsxc, r2
800277c4:	e590200c 	ldr	r2, [r0, #12]
800277c8:	e92d0004 	stmfd	sp!, {r2}
800277cc:	e92d1ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, ip}
800277d0:	e8900038 	ldm	r0, {r3, r4, r5}
800277d4:	e92d0038 	push	{r3, r4, r5}
800277d8:	e92d0002 	stmfd	sp!, {r1}
800277dc:	e92d4000 	stmfd	sp!, {lr}
800277e0:	e94d6000 	stmdb	sp, {sp, lr}^
800277e4:	e24dd008 	sub	sp, sp, #8
800277e8:	e1a0000d 	mov	r0, sp
800277ec:	eb000047 	bl	80027910 <irq_handler>
800277f0:	eaffffe4 	b	80027788 <trapret>

800277f4 <trap_reset>:
800277f4:	e3a0e000 	mov	lr, #0
800277f8:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800277fc:	e14f2000 	mrs	r2, SPSR
80027800:	e92d0004 	stmfd	sp!, {r2}
80027804:	e92d4000 	stmfd	sp!, {lr}
80027808:	e94d6000 	stmdb	sp, {sp, lr}^
8002780c:	e24dd008 	sub	sp, sp, #8
80027810:	e1a0000d 	mov	r0, sp
80027814:	eb000066 	bl	800279b4 <reset_handler>
80027818:	eafffffe 	b	80027818 <trap_reset+0x24>

8002781c <trap_und>:
8002781c:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027820:	e14f2000 	mrs	r2, SPSR
80027824:	e92d0004 	stmfd	sp!, {r2}
80027828:	e92d4000 	stmfd	sp!, {lr}
8002782c:	e94d6000 	stmdb	sp, {sp, lr}^
80027830:	e24dd008 	sub	sp, sp, #8
80027834:	e1a0000d 	mov	r0, sp
80027838:	eb00006b 	bl	800279ec <und_handler>
8002783c:	eafffffe 	b	8002783c <trap_und+0x20>

80027840 <trap_iabort>:
80027840:	e24ee004 	sub	lr, lr, #4
80027844:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027848:	e14f2000 	mrs	r2, SPSR
8002784c:	e92d0004 	stmfd	sp!, {r2}
80027850:	e92d4000 	stmfd	sp!, {lr}
80027854:	e94d6000 	stmdb	sp, {sp, lr}^
80027858:	e24dd008 	sub	sp, sp, #8
8002785c:	e1a0000d 	mov	r0, sp
80027860:	eb000084 	bl	80027a78 <iabort_handler>
80027864:	eafffffe 	b	80027864 <trap_iabort+0x24>

80027868 <trap_dabort>:
80027868:	e24ee008 	sub	lr, lr, #8
8002786c:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027870:	e14f2000 	mrs	r2, SPSR
80027874:	e92d0004 	stmfd	sp!, {r2}
80027878:	e92d4000 	stmfd	sp!, {lr}
8002787c:	e94d6000 	stmdb	sp, {sp, lr}^
80027880:	e24dd008 	sub	sp, sp, #8
80027884:	e1a0000d 	mov	r0, sp
80027888:	eb000065 	bl	80027a24 <dabort_handler>
8002788c:	eafffffe 	b	8002788c <trap_dabort+0x24>

80027890 <trap_na>:
80027890:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
80027894:	e14f2000 	mrs	r2, SPSR
80027898:	e92d0004 	stmfd	sp!, {r2}
8002789c:	e92d4000 	stmfd	sp!, {lr}
800278a0:	e94d6000 	stmdb	sp, {sp, lr}^
800278a4:	e24dd008 	sub	sp, sp, #8
800278a8:	e1a0000d 	mov	r0, sp
800278ac:	eb000084 	bl	80027ac4 <na_handler>
800278b0:	eafffffe 	b	800278b0 <trap_na+0x20>

800278b4 <trap_fiq>:
800278b4:	e24ee004 	sub	lr, lr, #4
800278b8:	e92d5fff 	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
800278bc:	e14f2000 	mrs	r2, SPSR
800278c0:	e92d0004 	stmfd	sp!, {r2}
800278c4:	e92d4000 	stmfd	sp!, {lr}
800278c8:	e94d6000 	stmdb	sp, {sp, lr}^
800278cc:	e24dd008 	sub	sp, sp, #8
800278d0:	e1a0000d 	mov	r0, sp
800278d4:	eb000088 	bl	80027afc <fiq_handler>
800278d8:	eafffffe 	b	800278d8 <trap_fiq+0x24>

800278dc <swi_handler>:
800278dc:	e92d4800 	push	{fp, lr}
800278e0:	e28db004 	add	fp, sp, #4
800278e4:	e24dd008 	sub	sp, sp, #8
800278e8:	e50b0008 	str	r0, [fp, #-8]
800278ec:	e59f3018 	ldr	r3, [pc, #24]	@ 8002790c <swi_handler+0x30>
800278f0:	e5933000 	ldr	r3, [r3]
800278f4:	e51b2008 	ldr	r2, [fp, #-8]
800278f8:	e5832018 	str	r2, [r3, #24]
800278fc:	ebfffa9e 	bl	8002637c <syscall>
80027900:	e1a00000 	nop			@ (mov r0, r0)
80027904:	e24bd004 	sub	sp, fp, #4
80027908:	e8bd8800 	pop	{fp, pc}
8002790c:	800b003c 	.word	0x800b003c

80027910 <irq_handler>:
80027910:	e92d4800 	push	{fp, lr}
80027914:	e28db004 	add	fp, sp, #4
80027918:	e24dd008 	sub	sp, sp, #8
8002791c:	e50b0008 	str	r0, [fp, #-8]
80027920:	e59f3080 	ldr	r3, [pc, #128]	@ 800279a8 <irq_handler+0x98>
80027924:	e5933000 	ldr	r3, [r3]
80027928:	e3530000 	cmp	r3, #0
8002792c:	0a000003 	beq	80027940 <irq_handler+0x30>
80027930:	e59f3070 	ldr	r3, [pc, #112]	@ 800279a8 <irq_handler+0x98>
80027934:	e5933000 	ldr	r3, [r3]
80027938:	e51b2008 	ldr	r2, [fp, #-8]
8002793c:	e5832018 	str	r2, [r3, #24]
80027940:	e51b0008 	ldr	r0, [fp, #-8]
80027944:	eb0004f0 	bl	80028d0c <pic_dispatch>
80027948:	e59f005c 	ldr	r0, [pc, #92]	@ 800279ac <irq_handler+0x9c>
8002794c:	ebfff9bf 	bl	80026050 <acquire>
80027950:	e59f3058 	ldr	r3, [pc, #88]	@ 800279b0 <irq_handler+0xa0>
80027954:	e5933000 	ldr	r3, [r3]
80027958:	e2833001 	add	r3, r3, #1
8002795c:	e59f204c 	ldr	r2, [pc, #76]	@ 800279b0 <irq_handler+0xa0>
80027960:	e5823000 	str	r3, [r2]
80027964:	e59f0044 	ldr	r0, [pc, #68]	@ 800279b0 <irq_handler+0xa0>
80027968:	ebfff8aa 	bl	80025c18 <wakeup>
8002796c:	e59f0038 	ldr	r0, [pc, #56]	@ 800279ac <irq_handler+0x9c>
80027970:	ebfff9c1 	bl	8002607c <release>
80027974:	e59f302c 	ldr	r3, [pc, #44]	@ 800279a8 <irq_handler+0x98>
80027978:	e5933000 	ldr	r3, [r3]
8002797c:	e3530000 	cmp	r3, #0
80027980:	0a000005 	beq	8002799c <irq_handler+0x8c>
80027984:	e59f301c 	ldr	r3, [pc, #28]	@ 800279a8 <irq_handler+0x98>
80027988:	e5933000 	ldr	r3, [r3]
8002798c:	e5d3300c 	ldrb	r3, [r3, #12]
80027990:	e3530004 	cmp	r3, #4
80027994:	1a000000 	bne	8002799c <irq_handler+0x8c>
80027998:	ebfff82a 	bl	80025a48 <yield>
8002799c:	e1a00000 	nop			@ (mov r0, r0)
800279a0:	e24bd004 	sub	sp, fp, #4
800279a4:	e8bd8800 	pop	{fp, pc}
800279a8:	800b003c 	.word	0x800b003c
800279ac:	800b0100 	.word	0x800b0100
800279b0:	800b0134 	.word	0x800b0134

800279b4 <reset_handler>:
800279b4:	e92d4800 	push	{fp, lr}
800279b8:	e28db004 	add	fp, sp, #4
800279bc:	e24dd008 	sub	sp, sp, #8
800279c0:	e50b0008 	str	r0, [fp, #-8]
800279c4:	ebffe2dd 	bl	80020540 <cli>
800279c8:	e51b3008 	ldr	r3, [fp, #-8]
800279cc:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
800279d0:	e1a01003 	mov	r1, r3
800279d4:	e59f000c 	ldr	r0, [pc, #12]	@ 800279e8 <reset_handler+0x34>
800279d8:	ebffe7ad 	bl	80021894 <cprintf>
800279dc:	e1a00000 	nop			@ (mov r0, r0)
800279e0:	e24bd004 	sub	sp, fp, #4
800279e4:	e8bd8800 	pop	{fp, pc}
800279e8:	800297f0 	.word	0x800297f0

800279ec <und_handler>:
800279ec:	e92d4800 	push	{fp, lr}
800279f0:	e28db004 	add	fp, sp, #4
800279f4:	e24dd008 	sub	sp, sp, #8
800279f8:	e50b0008 	str	r0, [fp, #-8]
800279fc:	ebffe2cf 	bl	80020540 <cli>
80027a00:	e51b3008 	ldr	r3, [fp, #-8]
80027a04:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80027a08:	e1a01003 	mov	r1, r3
80027a0c:	e59f000c 	ldr	r0, [pc, #12]	@ 80027a20 <und_handler+0x34>
80027a10:	ebffe79f 	bl	80021894 <cprintf>
80027a14:	e1a00000 	nop			@ (mov r0, r0)
80027a18:	e24bd004 	sub	sp, fp, #4
80027a1c:	e8bd8800 	pop	{fp, pc}
80027a20:	80029804 	.word	0x80029804

80027a24 <dabort_handler>:
80027a24:	e92d4800 	push	{fp, lr}
80027a28:	e28db004 	add	fp, sp, #4
80027a2c:	e24dd010 	sub	sp, sp, #16
80027a30:	e50b0010 	str	r0, [fp, #-16]
80027a34:	ebffe2c1 	bl	80020540 <cli>
80027a38:	ee153f10 	mrc	15, 0, r3, cr5, cr0, {0}
80027a3c:	e50b3008 	str	r3, [fp, #-8]
80027a40:	ee163f10 	mrc	15, 0, r3, cr6, cr0, {0}
80027a44:	e50b300c 	str	r3, [fp, #-12]
80027a48:	e51b3010 	ldr	r3, [fp, #-16]
80027a4c:	e5931044 	ldr	r1, [r3, #68]	@ 0x44
80027a50:	e51b3008 	ldr	r3, [fp, #-8]
80027a54:	e51b200c 	ldr	r2, [fp, #-12]
80027a58:	e59f0014 	ldr	r0, [pc, #20]	@ 80027a74 <dabort_handler+0x50>
80027a5c:	ebffe78c 	bl	80021894 <cprintf>
80027a60:	e51b0010 	ldr	r0, [fp, #-16]
80027a64:	eb0000b3 	bl	80027d38 <dump_trapframe>
80027a68:	e1a00000 	nop			@ (mov r0, r0)
80027a6c:	e24bd004 	sub	sp, fp, #4
80027a70:	e8bd8800 	pop	{fp, pc}
80027a74:	80029814 	.word	0x80029814

80027a78 <iabort_handler>:
80027a78:	e92d4800 	push	{fp, lr}
80027a7c:	e28db004 	add	fp, sp, #4
80027a80:	e24dd010 	sub	sp, sp, #16
80027a84:	e50b0010 	str	r0, [fp, #-16]
80027a88:	ee153f10 	mrc	15, 0, r3, cr5, cr0, {0}
80027a8c:	e50b3008 	str	r3, [fp, #-8]
80027a90:	ebffe2aa 	bl	80020540 <cli>
80027a94:	e51b3010 	ldr	r3, [fp, #-16]
80027a98:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80027a9c:	e51b2008 	ldr	r2, [fp, #-8]
80027aa0:	e1a01003 	mov	r1, r3
80027aa4:	e59f0014 	ldr	r0, [pc, #20]	@ 80027ac0 <iabort_handler+0x48>
80027aa8:	ebffe779 	bl	80021894 <cprintf>
80027aac:	e51b0010 	ldr	r0, [fp, #-16]
80027ab0:	eb0000a0 	bl	80027d38 <dump_trapframe>
80027ab4:	e1a00000 	nop			@ (mov r0, r0)
80027ab8:	e24bd004 	sub	sp, fp, #4
80027abc:	e8bd8800 	pop	{fp, pc}
80027ac0:	80029854 	.word	0x80029854

80027ac4 <na_handler>:
80027ac4:	e92d4800 	push	{fp, lr}
80027ac8:	e28db004 	add	fp, sp, #4
80027acc:	e24dd008 	sub	sp, sp, #8
80027ad0:	e50b0008 	str	r0, [fp, #-8]
80027ad4:	ebffe299 	bl	80020540 <cli>
80027ad8:	e51b3008 	ldr	r3, [fp, #-8]
80027adc:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80027ae0:	e1a01003 	mov	r1, r3
80027ae4:	e59f000c 	ldr	r0, [pc, #12]	@ 80027af8 <na_handler+0x34>
80027ae8:	ebffe769 	bl	80021894 <cprintf>
80027aec:	e1a00000 	nop			@ (mov r0, r0)
80027af0:	e24bd004 	sub	sp, fp, #4
80027af4:	e8bd8800 	pop	{fp, pc}
80027af8:	8002987c 	.word	0x8002987c

80027afc <fiq_handler>:
80027afc:	e92d4800 	push	{fp, lr}
80027b00:	e28db004 	add	fp, sp, #4
80027b04:	e24dd008 	sub	sp, sp, #8
80027b08:	e50b0008 	str	r0, [fp, #-8]
80027b0c:	ebffe28b 	bl	80020540 <cli>
80027b10:	e51b3008 	ldr	r3, [fp, #-8]
80027b14:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80027b18:	e1a01003 	mov	r1, r3
80027b1c:	e59f000c 	ldr	r0, [pc, #12]	@ 80027b30 <fiq_handler+0x34>
80027b20:	ebffe75b 	bl	80021894 <cprintf>
80027b24:	e1a00000 	nop			@ (mov r0, r0)
80027b28:	e24bd004 	sub	sp, fp, #4
80027b2c:	e8bd8800 	pop	{fp, pc}
80027b30:	8002988c 	.word	0x8002988c

80027b34 <trap_init>:
80027b34:	e92d4800 	push	{fp, lr}
80027b38:	e28db004 	add	fp, sp, #4
80027b3c:	e24dd020 	sub	sp, sp, #32
80027b40:	e59f31c0 	ldr	r3, [pc, #448]	@ 80027d08 <trap_init+0x1d4>
80027b44:	e24bc020 	sub	ip, fp, #32
80027b48:	e893000f 	ldm	r3, {r0, r1, r2, r3}
80027b4c:	e88c000f 	stm	ip, {r0, r1, r2, r3}
80027b50:	e59f31b4 	ldr	r3, [pc, #436]	@ 80027d0c <trap_init+0x1d8>
80027b54:	e50b300c 	str	r3, [fp, #-12]
80027b58:	e59f31b0 	ldr	r3, [pc, #432]	@ 80027d10 <trap_init+0x1dc>
80027b5c:	e5933000 	ldr	r3, [r3]
80027b60:	e3832018 	orr	r2, r3, #24
80027b64:	e51b300c 	ldr	r3, [fp, #-12]
80027b68:	e5832000 	str	r2, [r3]
80027b6c:	e59f319c 	ldr	r3, [pc, #412]	@ 80027d10 <trap_init+0x1dc>
80027b70:	e5932000 	ldr	r2, [r3]
80027b74:	e51b300c 	ldr	r3, [fp, #-12]
80027b78:	e2833004 	add	r3, r3, #4
80027b7c:	e3822018 	orr	r2, r2, #24
80027b80:	e5832000 	str	r2, [r3]
80027b84:	e59f3184 	ldr	r3, [pc, #388]	@ 80027d10 <trap_init+0x1dc>
80027b88:	e5932000 	ldr	r2, [r3]
80027b8c:	e51b300c 	ldr	r3, [fp, #-12]
80027b90:	e2833008 	add	r3, r3, #8
80027b94:	e3822018 	orr	r2, r2, #24
80027b98:	e5832000 	str	r2, [r3]
80027b9c:	e59f316c 	ldr	r3, [pc, #364]	@ 80027d10 <trap_init+0x1dc>
80027ba0:	e5932000 	ldr	r2, [r3]
80027ba4:	e51b300c 	ldr	r3, [fp, #-12]
80027ba8:	e283300c 	add	r3, r3, #12
80027bac:	e3822018 	orr	r2, r2, #24
80027bb0:	e5832000 	str	r2, [r3]
80027bb4:	e59f3154 	ldr	r3, [pc, #340]	@ 80027d10 <trap_init+0x1dc>
80027bb8:	e5932000 	ldr	r2, [r3]
80027bbc:	e51b300c 	ldr	r3, [fp, #-12]
80027bc0:	e2833010 	add	r3, r3, #16
80027bc4:	e3822018 	orr	r2, r2, #24
80027bc8:	e5832000 	str	r2, [r3]
80027bcc:	e59f313c 	ldr	r3, [pc, #316]	@ 80027d10 <trap_init+0x1dc>
80027bd0:	e5932000 	ldr	r2, [r3]
80027bd4:	e51b300c 	ldr	r3, [fp, #-12]
80027bd8:	e2833014 	add	r3, r3, #20
80027bdc:	e3822018 	orr	r2, r2, #24
80027be0:	e5832000 	str	r2, [r3]
80027be4:	e59f3124 	ldr	r3, [pc, #292]	@ 80027d10 <trap_init+0x1dc>
80027be8:	e5932000 	ldr	r2, [r3]
80027bec:	e51b300c 	ldr	r3, [fp, #-12]
80027bf0:	e2833018 	add	r3, r3, #24
80027bf4:	e3822018 	orr	r2, r2, #24
80027bf8:	e5832000 	str	r2, [r3]
80027bfc:	e59f310c 	ldr	r3, [pc, #268]	@ 80027d10 <trap_init+0x1dc>
80027c00:	e5932000 	ldr	r2, [r3]
80027c04:	e51b300c 	ldr	r3, [fp, #-12]
80027c08:	e283301c 	add	r3, r3, #28
80027c0c:	e3822018 	orr	r2, r2, #24
80027c10:	e5832000 	str	r2, [r3]
80027c14:	e51b300c 	ldr	r3, [fp, #-12]
80027c18:	e2833020 	add	r3, r3, #32
80027c1c:	e59f20f0 	ldr	r2, [pc, #240]	@ 80027d14 <trap_init+0x1e0>
80027c20:	e5832000 	str	r2, [r3]
80027c24:	e51b300c 	ldr	r3, [fp, #-12]
80027c28:	e2833024 	add	r3, r3, #36	@ 0x24
80027c2c:	e59f20e4 	ldr	r2, [pc, #228]	@ 80027d18 <trap_init+0x1e4>
80027c30:	e5832000 	str	r2, [r3]
80027c34:	e51b300c 	ldr	r3, [fp, #-12]
80027c38:	e2833028 	add	r3, r3, #40	@ 0x28
80027c3c:	e59f20d8 	ldr	r2, [pc, #216]	@ 80027d1c <trap_init+0x1e8>
80027c40:	e5832000 	str	r2, [r3]
80027c44:	e51b300c 	ldr	r3, [fp, #-12]
80027c48:	e283302c 	add	r3, r3, #44	@ 0x2c
80027c4c:	e59f20cc 	ldr	r2, [pc, #204]	@ 80027d20 <trap_init+0x1ec>
80027c50:	e5832000 	str	r2, [r3]
80027c54:	e51b300c 	ldr	r3, [fp, #-12]
80027c58:	e2833030 	add	r3, r3, #48	@ 0x30
80027c5c:	e59f20c0 	ldr	r2, [pc, #192]	@ 80027d24 <trap_init+0x1f0>
80027c60:	e5832000 	str	r2, [r3]
80027c64:	e51b300c 	ldr	r3, [fp, #-12]
80027c68:	e2833034 	add	r3, r3, #52	@ 0x34
80027c6c:	e59f20b4 	ldr	r2, [pc, #180]	@ 80027d28 <trap_init+0x1f4>
80027c70:	e5832000 	str	r2, [r3]
80027c74:	e51b300c 	ldr	r3, [fp, #-12]
80027c78:	e2833038 	add	r3, r3, #56	@ 0x38
80027c7c:	e59f20a8 	ldr	r2, [pc, #168]	@ 80027d2c <trap_init+0x1f8>
80027c80:	e5832000 	str	r2, [r3]
80027c84:	e51b300c 	ldr	r3, [fp, #-12]
80027c88:	e283303c 	add	r3, r3, #60	@ 0x3c
80027c8c:	e59f209c 	ldr	r2, [pc, #156]	@ 80027d30 <trap_init+0x1fc>
80027c90:	e5832000 	str	r2, [r3]
80027c94:	e3a03000 	mov	r3, #0
80027c98:	e50b3008 	str	r3, [fp, #-8]
80027c9c:	ea000012 	b	80027cec <trap_init+0x1b8>
80027ca0:	ebffe662 	bl	80021630 <alloc_page>
80027ca4:	e50b0010 	str	r0, [fp, #-16]
80027ca8:	e51b3010 	ldr	r3, [fp, #-16]
80027cac:	e3530000 	cmp	r3, #0
80027cb0:	1a000001 	bne	80027cbc <trap_init+0x188>
80027cb4:	e59f0078 	ldr	r0, [pc, #120]	@ 80027d34 <trap_init+0x200>
80027cb8:	ebffe77f 	bl	80021abc <panic>
80027cbc:	e51b3008 	ldr	r3, [fp, #-8]
80027cc0:	e1a03103 	lsl	r3, r3, #2
80027cc4:	e2433004 	sub	r3, r3, #4
80027cc8:	e083300b 	add	r3, r3, fp
80027ccc:	e513301c 	ldr	r3, [r3, #-28]	@ 0xffffffe4
80027cd0:	e51b2010 	ldr	r2, [fp, #-16]
80027cd4:	e1a01002 	mov	r1, r2
80027cd8:	e1a00003 	mov	r0, r3
80027cdc:	ebffe2f0 	bl	800208a4 <set_stk>
80027ce0:	e51b3008 	ldr	r3, [fp, #-8]
80027ce4:	e2833001 	add	r3, r3, #1
80027ce8:	e50b3008 	str	r3, [fp, #-8]
80027cec:	e51b3008 	ldr	r3, [fp, #-8]
80027cf0:	e3530003 	cmp	r3, #3
80027cf4:	9affffe9 	bls	80027ca0 <trap_init+0x16c>
80027cf8:	e1a00000 	nop			@ (mov r0, r0)
80027cfc:	e1a00000 	nop			@ (mov r0, r0)
80027d00:	e24bd004 	sub	sp, fp, #4
80027d04:	e8bd8800 	pop	{fp, pc}
80027d08:	800298c4 	.word	0x800298c4
80027d0c:	ffff0000 	.word	0xffff0000
80027d10:	800299d4 	.word	0x800299d4
80027d14:	800277f4 	.word	0x800277f4
80027d18:	8002781c 	.word	0x8002781c
80027d1c:	80027768 	.word	0x80027768
80027d20:	80027840 	.word	0x80027840
80027d24:	80027868 	.word	0x80027868
80027d28:	80027890 	.word	0x80027890
80027d2c:	800277a0 	.word	0x800277a0
80027d30:	800278b4 	.word	0x800278b4
80027d34:	8002989c 	.word	0x8002989c

80027d38 <dump_trapframe>:
80027d38:	e92d4800 	push	{fp, lr}
80027d3c:	e28db004 	add	fp, sp, #4
80027d40:	e24dd008 	sub	sp, sp, #8
80027d44:	e50b0008 	str	r0, [fp, #-8]
80027d48:	e51b3008 	ldr	r3, [fp, #-8]
80027d4c:	e5933008 	ldr	r3, [r3, #8]
80027d50:	e1a01003 	mov	r1, r3
80027d54:	e59f0138 	ldr	r0, [pc, #312]	@ 80027e94 <dump_trapframe+0x15c>
80027d58:	ebffe6cd 	bl	80021894 <cprintf>
80027d5c:	e51b3008 	ldr	r3, [fp, #-8]
80027d60:	e593300c 	ldr	r3, [r3, #12]
80027d64:	e1a01003 	mov	r1, r3
80027d68:	e59f0128 	ldr	r0, [pc, #296]	@ 80027e98 <dump_trapframe+0x160>
80027d6c:	ebffe6c8 	bl	80021894 <cprintf>
80027d70:	e51b3008 	ldr	r3, [fp, #-8]
80027d74:	e5933010 	ldr	r3, [r3, #16]
80027d78:	e1a01003 	mov	r1, r3
80027d7c:	e59f0118 	ldr	r0, [pc, #280]	@ 80027e9c <dump_trapframe+0x164>
80027d80:	ebffe6c3 	bl	80021894 <cprintf>
80027d84:	e51b3008 	ldr	r3, [fp, #-8]
80027d88:	e5933014 	ldr	r3, [r3, #20]
80027d8c:	e1a01003 	mov	r1, r3
80027d90:	e59f0108 	ldr	r0, [pc, #264]	@ 80027ea0 <dump_trapframe+0x168>
80027d94:	ebffe6be 	bl	80021894 <cprintf>
80027d98:	e51b3008 	ldr	r3, [fp, #-8]
80027d9c:	e5933018 	ldr	r3, [r3, #24]
80027da0:	e1a01003 	mov	r1, r3
80027da4:	e59f00f8 	ldr	r0, [pc, #248]	@ 80027ea4 <dump_trapframe+0x16c>
80027da8:	ebffe6b9 	bl	80021894 <cprintf>
80027dac:	e51b3008 	ldr	r3, [fp, #-8]
80027db0:	e593301c 	ldr	r3, [r3, #28]
80027db4:	e1a01003 	mov	r1, r3
80027db8:	e59f00e8 	ldr	r0, [pc, #232]	@ 80027ea8 <dump_trapframe+0x170>
80027dbc:	ebffe6b4 	bl	80021894 <cprintf>
80027dc0:	e51b3008 	ldr	r3, [fp, #-8]
80027dc4:	e5933020 	ldr	r3, [r3, #32]
80027dc8:	e1a01003 	mov	r1, r3
80027dcc:	e59f00d8 	ldr	r0, [pc, #216]	@ 80027eac <dump_trapframe+0x174>
80027dd0:	ebffe6af 	bl	80021894 <cprintf>
80027dd4:	e51b3008 	ldr	r3, [fp, #-8]
80027dd8:	e5933024 	ldr	r3, [r3, #36]	@ 0x24
80027ddc:	e1a01003 	mov	r1, r3
80027de0:	e59f00c8 	ldr	r0, [pc, #200]	@ 80027eb0 <dump_trapframe+0x178>
80027de4:	ebffe6aa 	bl	80021894 <cprintf>
80027de8:	e51b3008 	ldr	r3, [fp, #-8]
80027dec:	e5933028 	ldr	r3, [r3, #40]	@ 0x28
80027df0:	e1a01003 	mov	r1, r3
80027df4:	e59f00b8 	ldr	r0, [pc, #184]	@ 80027eb4 <dump_trapframe+0x17c>
80027df8:	ebffe6a5 	bl	80021894 <cprintf>
80027dfc:	e51b3008 	ldr	r3, [fp, #-8]
80027e00:	e593302c 	ldr	r3, [r3, #44]	@ 0x2c
80027e04:	e1a01003 	mov	r1, r3
80027e08:	e59f00a8 	ldr	r0, [pc, #168]	@ 80027eb8 <dump_trapframe+0x180>
80027e0c:	ebffe6a0 	bl	80021894 <cprintf>
80027e10:	e51b3008 	ldr	r3, [fp, #-8]
80027e14:	e5933030 	ldr	r3, [r3, #48]	@ 0x30
80027e18:	e1a01003 	mov	r1, r3
80027e1c:	e59f0098 	ldr	r0, [pc, #152]	@ 80027ebc <dump_trapframe+0x184>
80027e20:	ebffe69b 	bl	80021894 <cprintf>
80027e24:	e51b3008 	ldr	r3, [fp, #-8]
80027e28:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80027e2c:	e1a01003 	mov	r1, r3
80027e30:	e59f0088 	ldr	r0, [pc, #136]	@ 80027ec0 <dump_trapframe+0x188>
80027e34:	ebffe696 	bl	80021894 <cprintf>
80027e38:	e51b3008 	ldr	r3, [fp, #-8]
80027e3c:	e5933038 	ldr	r3, [r3, #56]	@ 0x38
80027e40:	e1a01003 	mov	r1, r3
80027e44:	e59f0078 	ldr	r0, [pc, #120]	@ 80027ec4 <dump_trapframe+0x18c>
80027e48:	ebffe691 	bl	80021894 <cprintf>
80027e4c:	e51b3008 	ldr	r3, [fp, #-8]
80027e50:	e593303c 	ldr	r3, [r3, #60]	@ 0x3c
80027e54:	e1a01003 	mov	r1, r3
80027e58:	e59f0068 	ldr	r0, [pc, #104]	@ 80027ec8 <dump_trapframe+0x190>
80027e5c:	ebffe68c 	bl	80021894 <cprintf>
80027e60:	e51b3008 	ldr	r3, [fp, #-8]
80027e64:	e5933040 	ldr	r3, [r3, #64]	@ 0x40
80027e68:	e1a01003 	mov	r1, r3
80027e6c:	e59f0058 	ldr	r0, [pc, #88]	@ 80027ecc <dump_trapframe+0x194>
80027e70:	ebffe687 	bl	80021894 <cprintf>
80027e74:	e51b3008 	ldr	r3, [fp, #-8]
80027e78:	e5933044 	ldr	r3, [r3, #68]	@ 0x44
80027e7c:	e1a01003 	mov	r1, r3
80027e80:	e59f0048 	ldr	r0, [pc, #72]	@ 80027ed0 <dump_trapframe+0x198>
80027e84:	ebffe682 	bl	80021894 <cprintf>
80027e88:	e1a00000 	nop			@ (mov r0, r0)
80027e8c:	e24bd004 	sub	sp, fp, #4
80027e90:	e8bd8800 	pop	{fp, pc}
80027e94:	800298d4 	.word	0x800298d4
80027e98:	800298e4 	.word	0x800298e4
80027e9c:	800298f4 	.word	0x800298f4
80027ea0:	80029904 	.word	0x80029904
80027ea4:	80029914 	.word	0x80029914
80027ea8:	80029924 	.word	0x80029924
80027eac:	80029934 	.word	0x80029934
80027eb0:	80029944 	.word	0x80029944
80027eb4:	80029954 	.word	0x80029954
80027eb8:	80029964 	.word	0x80029964
80027ebc:	80029974 	.word	0x80029974
80027ec0:	80029984 	.word	0x80029984
80027ec4:	80029994 	.word	0x80029994
80027ec8:	800299a4 	.word	0x800299a4
80027ecc:	800299b4 	.word	0x800299b4
80027ed0:	800299c4 	.word	0x800299c4

80027ed4 <v2p>:
80027ed4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80027ed8:	e28db000 	add	fp, sp, #0
80027edc:	e24dd00c 	sub	sp, sp, #12
80027ee0:	e50b0008 	str	r0, [fp, #-8]
80027ee4:	e51b3008 	ldr	r3, [fp, #-8]
80027ee8:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
80027eec:	e1a00003 	mov	r0, r3
80027ef0:	e28bd000 	add	sp, fp, #0
80027ef4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80027ef8:	e12fff1e 	bx	lr

80027efc <p2v>:
80027efc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80027f00:	e28db000 	add	fp, sp, #0
80027f04:	e24dd00c 	sub	sp, sp, #12
80027f08:	e50b0008 	str	r0, [fp, #-8]
80027f0c:	e51b3008 	ldr	r3, [fp, #-8]
80027f10:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
80027f14:	e1a00003 	mov	r0, r3
80027f18:	e28bd000 	add	sp, fp, #0
80027f1c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80027f20:	e12fff1e 	bx	lr

80027f24 <init_vmm>:
80027f24:	e92d4800 	push	{fp, lr}
80027f28:	e28db004 	add	fp, sp, #4
80027f2c:	e59f1018 	ldr	r1, [pc, #24]	@ 80027f4c <init_vmm+0x28>
80027f30:	e59f0018 	ldr	r0, [pc, #24]	@ 80027f50 <init_vmm+0x2c>
80027f34:	ebfff833 	bl	80026008 <initlock>
80027f38:	e59f3010 	ldr	r3, [pc, #16]	@ 80027f50 <init_vmm+0x2c>
80027f3c:	e3a02000 	mov	r2, #0
80027f40:	e5832034 	str	r2, [r3, #52]	@ 0x34
80027f44:	e1a00000 	nop			@ (mov r0, r0)
80027f48:	e8bd8800 	pop	{fp, pc}
80027f4c:	800299d8 	.word	0x800299d8
80027f50:	800b0044 	.word	0x800b0044

80027f54 <_kpt_free>:
80027f54:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80027f58:	e28db000 	add	fp, sp, #0
80027f5c:	e24dd014 	sub	sp, sp, #20
80027f60:	e50b0010 	str	r0, [fp, #-16]
80027f64:	e51b3010 	ldr	r3, [fp, #-16]
80027f68:	e50b3008 	str	r3, [fp, #-8]
80027f6c:	e59f3024 	ldr	r3, [pc, #36]	@ 80027f98 <_kpt_free+0x44>
80027f70:	e5932034 	ldr	r2, [r3, #52]	@ 0x34
80027f74:	e51b3008 	ldr	r3, [fp, #-8]
80027f78:	e5832000 	str	r2, [r3]
80027f7c:	e59f2014 	ldr	r2, [pc, #20]	@ 80027f98 <_kpt_free+0x44>
80027f80:	e51b3008 	ldr	r3, [fp, #-8]
80027f84:	e5823034 	str	r3, [r2, #52]	@ 0x34
80027f88:	e1a00000 	nop			@ (mov r0, r0)
80027f8c:	e28bd000 	add	sp, fp, #0
80027f90:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80027f94:	e12fff1e 	bx	lr
80027f98:	800b0044 	.word	0x800b0044

80027f9c <kpt_free>:
80027f9c:	e92d4800 	push	{fp, lr}
80027fa0:	e28db004 	add	fp, sp, #4
80027fa4:	e24dd008 	sub	sp, sp, #8
80027fa8:	e50b0008 	str	r0, [fp, #-8]
80027fac:	e51b3008 	ldr	r3, [fp, #-8]
80027fb0:	e59f2034 	ldr	r2, [pc, #52]	@ 80027fec <kpt_free+0x50>
80027fb4:	e1530002 	cmp	r3, r2
80027fb8:	9a000003 	bls	80027fcc <kpt_free+0x30>
80027fbc:	e3a0100a 	mov	r1, #10
80027fc0:	e51b0008 	ldr	r0, [fp, #-8]
80027fc4:	ebffe56d 	bl	80021580 <kfree>
80027fc8:	ea000005 	b	80027fe4 <kpt_free+0x48>
80027fcc:	e59f001c 	ldr	r0, [pc, #28]	@ 80027ff0 <kpt_free+0x54>
80027fd0:	ebfff81e 	bl	80026050 <acquire>
80027fd4:	e51b0008 	ldr	r0, [fp, #-8]
80027fd8:	ebffffdd 	bl	80027f54 <_kpt_free>
80027fdc:	e59f000c 	ldr	r0, [pc, #12]	@ 80027ff0 <kpt_free+0x54>
80027fe0:	ebfff825 	bl	8002607c <release>
80027fe4:	e24bd004 	sub	sp, fp, #4
80027fe8:	e8bd8800 	pop	{fp, pc}
80027fec:	800fffff 	.word	0x800fffff
80027ff0:	800b0044 	.word	0x800b0044

80027ff4 <kpt_freerange>:
80027ff4:	e92d4800 	push	{fp, lr}
80027ff8:	e28db004 	add	fp, sp, #4
80027ffc:	e24dd008 	sub	sp, sp, #8
80028000:	e50b0008 	str	r0, [fp, #-8]
80028004:	e50b100c 	str	r1, [fp, #-12]
80028008:	ea000005 	b	80028024 <kpt_freerange+0x30>
8002800c:	e51b3008 	ldr	r3, [fp, #-8]
80028010:	e1a00003 	mov	r0, r3
80028014:	ebffffce 	bl	80027f54 <_kpt_free>
80028018:	e51b3008 	ldr	r3, [fp, #-8]
8002801c:	e2833b01 	add	r3, r3, #1024	@ 0x400
80028020:	e50b3008 	str	r3, [fp, #-8]
80028024:	e51b2008 	ldr	r2, [fp, #-8]
80028028:	e51b300c 	ldr	r3, [fp, #-12]
8002802c:	e1520003 	cmp	r2, r3
80028030:	3afffff5 	bcc	8002800c <kpt_freerange+0x18>
80028034:	e1a00000 	nop			@ (mov r0, r0)
80028038:	e1a00000 	nop			@ (mov r0, r0)
8002803c:	e24bd004 	sub	sp, fp, #4
80028040:	e8bd8800 	pop	{fp, pc}

80028044 <kpt_alloc>:
80028044:	e92d4800 	push	{fp, lr}
80028048:	e28db004 	add	fp, sp, #4
8002804c:	e24dd008 	sub	sp, sp, #8
80028050:	e59f007c 	ldr	r0, [pc, #124]	@ 800280d4 <kpt_alloc+0x90>
80028054:	ebfff7fd 	bl	80026050 <acquire>
80028058:	e59f3074 	ldr	r3, [pc, #116]	@ 800280d4 <kpt_alloc+0x90>
8002805c:	e5933034 	ldr	r3, [r3, #52]	@ 0x34
80028060:	e50b3008 	str	r3, [fp, #-8]
80028064:	e51b3008 	ldr	r3, [fp, #-8]
80028068:	e3530000 	cmp	r3, #0
8002806c:	0a000003 	beq	80028080 <kpt_alloc+0x3c>
80028070:	e51b3008 	ldr	r3, [fp, #-8]
80028074:	e5933000 	ldr	r3, [r3]
80028078:	e59f2054 	ldr	r2, [pc, #84]	@ 800280d4 <kpt_alloc+0x90>
8002807c:	e5823034 	str	r3, [r2, #52]	@ 0x34
80028080:	e59f004c 	ldr	r0, [pc, #76]	@ 800280d4 <kpt_alloc+0x90>
80028084:	ebfff7fc 	bl	8002607c <release>
80028088:	e51b3008 	ldr	r3, [fp, #-8]
8002808c:	e3530000 	cmp	r3, #0
80028090:	1a000007 	bne	800280b4 <kpt_alloc+0x70>
80028094:	e3a0000a 	mov	r0, #10
80028098:	ebffe4e1 	bl	80021424 <kmalloc>
8002809c:	e50b0008 	str	r0, [fp, #-8]
800280a0:	e51b3008 	ldr	r3, [fp, #-8]
800280a4:	e3530000 	cmp	r3, #0
800280a8:	1a000001 	bne	800280b4 <kpt_alloc+0x70>
800280ac:	e59f0024 	ldr	r0, [pc, #36]	@ 800280d8 <kpt_alloc+0x94>
800280b0:	ebffe681 	bl	80021abc <panic>
800280b4:	e3a02b01 	mov	r2, #1024	@ 0x400
800280b8:	e3a01000 	mov	r1, #0
800280bc:	e51b0008 	ldr	r0, [fp, #-8]
800280c0:	ebffdfce 	bl	80020000 <memset>
800280c4:	e51b3008 	ldr	r3, [fp, #-8]
800280c8:	e1a00003 	mov	r0, r3
800280cc:	e24bd004 	sub	sp, fp, #4
800280d0:	e8bd8800 	pop	{fp, pc}
800280d4:	800b0044 	.word	0x800b0044
800280d8:	800299dc 	.word	0x800299dc

800280dc <walkpgdir>:
800280dc:	e92d4800 	push	{fp, lr}
800280e0:	e28db004 	add	fp, sp, #4
800280e4:	e24dd018 	sub	sp, sp, #24
800280e8:	e50b0010 	str	r0, [fp, #-16]
800280ec:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800280f0:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
800280f4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
800280f8:	e1a03a23 	lsr	r3, r3, #20
800280fc:	e1a03103 	lsl	r3, r3, #2
80028100:	e51b2010 	ldr	r2, [fp, #-16]
80028104:	e0823003 	add	r3, r2, r3
80028108:	e50b300c 	str	r3, [fp, #-12]
8002810c:	e51b300c 	ldr	r3, [fp, #-12]
80028110:	e5933000 	ldr	r3, [r3]
80028114:	e2033003 	and	r3, r3, #3
80028118:	e3530000 	cmp	r3, #0
8002811c:	0a000007 	beq	80028140 <walkpgdir+0x64>
80028120:	e51b300c 	ldr	r3, [fp, #-12]
80028124:	e5933000 	ldr	r3, [r3]
80028128:	e3c33fff 	bic	r3, r3, #1020	@ 0x3fc
8002812c:	e3c33003 	bic	r3, r3, #3
80028130:	e1a00003 	mov	r0, r3
80028134:	ebffff70 	bl	80027efc <p2v>
80028138:	e50b0008 	str	r0, [fp, #-8]
8002813c:	ea000013 	b	80028190 <walkpgdir+0xb4>
80028140:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80028144:	e3530000 	cmp	r3, #0
80028148:	0a000004 	beq	80028160 <walkpgdir+0x84>
8002814c:	ebffffbc 	bl	80028044 <kpt_alloc>
80028150:	e50b0008 	str	r0, [fp, #-8]
80028154:	e51b3008 	ldr	r3, [fp, #-8]
80028158:	e3530000 	cmp	r3, #0
8002815c:	1a000001 	bne	80028168 <walkpgdir+0x8c>
80028160:	e3a03000 	mov	r3, #0
80028164:	ea00000f 	b	800281a8 <walkpgdir+0xcc>
80028168:	e3a02b01 	mov	r2, #1024	@ 0x400
8002816c:	e3a01000 	mov	r1, #0
80028170:	e51b0008 	ldr	r0, [fp, #-8]
80028174:	ebffdfa1 	bl	80020000 <memset>
80028178:	e51b0008 	ldr	r0, [fp, #-8]
8002817c:	ebffff54 	bl	80027ed4 <v2p>
80028180:	e1a03000 	mov	r3, r0
80028184:	e3832001 	orr	r2, r3, #1
80028188:	e51b300c 	ldr	r3, [fp, #-12]
8002818c:	e5832000 	str	r2, [r3]
80028190:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028194:	e1a03623 	lsr	r3, r3, #12
80028198:	e6ef3073 	uxtb	r3, r3
8002819c:	e1a03103 	lsl	r3, r3, #2
800281a0:	e51b2008 	ldr	r2, [fp, #-8]
800281a4:	e0823003 	add	r3, r2, r3
800281a8:	e1a00003 	mov	r0, r3
800281ac:	e24bd004 	sub	sp, fp, #4
800281b0:	e8bd8800 	pop	{fp, pc}

800281b4 <mappages>:
800281b4:	e92d4800 	push	{fp, lr}
800281b8:	e28db004 	add	fp, sp, #4
800281bc:	e24dd020 	sub	sp, sp, #32
800281c0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
800281c4:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
800281c8:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
800281cc:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
800281d0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800281d4:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
800281d8:	e3c3300f 	bic	r3, r3, #15
800281dc:	e50b3008 	str	r3, [fp, #-8]
800281e0:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
800281e4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800281e8:	e0823003 	add	r3, r2, r3
800281ec:	e2433001 	sub	r3, r3, #1
800281f0:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
800281f4:	e3c3300f 	bic	r3, r3, #15
800281f8:	e50b300c 	str	r3, [fp, #-12]
800281fc:	e3a02001 	mov	r2, #1
80028200:	e51b1008 	ldr	r1, [fp, #-8]
80028204:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028208:	ebffffb3 	bl	800280dc <walkpgdir>
8002820c:	e50b0010 	str	r0, [fp, #-16]
80028210:	e51b3010 	ldr	r3, [fp, #-16]
80028214:	e3530000 	cmp	r3, #0
80028218:	1a000001 	bne	80028224 <mappages+0x70>
8002821c:	e3e03000 	mvn	r3, #0
80028220:	ea00001b 	b	80028294 <mappages+0xe0>
80028224:	e51b3010 	ldr	r3, [fp, #-16]
80028228:	e5933000 	ldr	r3, [r3]
8002822c:	e2033003 	and	r3, r3, #3
80028230:	e3530000 	cmp	r3, #0
80028234:	0a000001 	beq	80028240 <mappages+0x8c>
80028238:	e59f0060 	ldr	r0, [pc, #96]	@ 800282a0 <mappages+0xec>
8002823c:	ebffe61e 	bl	80021abc <panic>
80028240:	e59b3004 	ldr	r3, [fp, #4]
80028244:	e1a03203 	lsl	r3, r3, #4
80028248:	e2032030 	and	r2, r3, #48	@ 0x30
8002824c:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80028250:	e1823003 	orr	r3, r2, r3
80028254:	e383200e 	orr	r2, r3, #14
80028258:	e51b3010 	ldr	r3, [fp, #-16]
8002825c:	e5832000 	str	r2, [r3]
80028260:	e51b2008 	ldr	r2, [fp, #-8]
80028264:	e51b300c 	ldr	r3, [fp, #-12]
80028268:	e1520003 	cmp	r2, r3
8002826c:	0a000006 	beq	8002828c <mappages+0xd8>
80028270:	e51b3008 	ldr	r3, [fp, #-8]
80028274:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028278:	e50b3008 	str	r3, [fp, #-8]
8002827c:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80028280:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028284:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80028288:	eaffffdb 	b	800281fc <mappages+0x48>
8002828c:	e1a00000 	nop			@ (mov r0, r0)
80028290:	e3a03000 	mov	r3, #0
80028294:	e1a00003 	mov	r0, r3
80028298:	e24bd004 	sub	sp, fp, #4
8002829c:	e8bd8800 	pop	{fp, pc}
800282a0:	800299ec 	.word	0x800299ec

800282a4 <flush_tlb>:
800282a4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
800282a8:	e28db000 	add	fp, sp, #0
800282ac:	e24dd00c 	sub	sp, sp, #12
800282b0:	e3a03000 	mov	r3, #0
800282b4:	e50b3008 	str	r3, [fp, #-8]
800282b8:	e51b3008 	ldr	r3, [fp, #-8]
800282bc:	ee083f17 	mcr	15, 0, r3, cr8, cr7, {0}
800282c0:	e51b3008 	ldr	r3, [fp, #-8]
800282c4:	ee073f1a 	mcr	15, 0, r3, cr7, cr10, {0}
800282c8:	e51b3008 	ldr	r3, [fp, #-8]
800282cc:	ee073f1b 	mcr	15, 0, r3, cr7, cr11, {0}
800282d0:	e1a00000 	nop			@ (mov r0, r0)
800282d4:	e28bd000 	add	sp, fp, #0
800282d8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800282dc:	e12fff1e 	bx	lr

800282e0 <switchuvm>:
800282e0:	e92d4800 	push	{fp, lr}
800282e4:	e28db004 	add	fp, sp, #4
800282e8:	e24dd010 	sub	sp, sp, #16
800282ec:	e50b0010 	str	r0, [fp, #-16]
800282f0:	ebffe0cd 	bl	8002062c <pushcli>
800282f4:	e51b3010 	ldr	r3, [fp, #-16]
800282f8:	e5933004 	ldr	r3, [r3, #4]
800282fc:	e3530000 	cmp	r3, #0
80028300:	1a000001 	bne	8002830c <switchuvm+0x2c>
80028304:	e59f002c 	ldr	r0, [pc, #44]	@ 80028338 <switchuvm+0x58>
80028308:	ebffe5eb 	bl	80021abc <panic>
8002830c:	e51b3010 	ldr	r3, [fp, #-16]
80028310:	e5933004 	ldr	r3, [r3, #4]
80028314:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
80028318:	e50b3008 	str	r3, [fp, #-8]
8002831c:	e51b3008 	ldr	r3, [fp, #-8]
80028320:	ee023f10 	mcr	15, 0, r3, cr2, cr0, {0}
80028324:	ebffffde 	bl	800282a4 <flush_tlb>
80028328:	ebffe0d4 	bl	80020680 <popcli>
8002832c:	e1a00000 	nop			@ (mov r0, r0)
80028330:	e24bd004 	sub	sp, fp, #4
80028334:	e8bd8800 	pop	{fp, pc}
80028338:	800299f4 	.word	0x800299f4

8002833c <inituvm>:
8002833c:	e92d4800 	push	{fp, lr}
80028340:	e28db004 	add	fp, sp, #4
80028344:	e24dd020 	sub	sp, sp, #32
80028348:	e50b0010 	str	r0, [fp, #-16]
8002834c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
80028350:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
80028354:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80028358:	e3530a01 	cmp	r3, #4096	@ 0x1000
8002835c:	3a000001 	bcc	80028368 <inituvm+0x2c>
80028360:	e59f0058 	ldr	r0, [pc, #88]	@ 800283c0 <inituvm+0x84>
80028364:	ebffe5d4 	bl	80021abc <panic>
80028368:	ebffe4b0 	bl	80021630 <alloc_page>
8002836c:	e50b0008 	str	r0, [fp, #-8]
80028370:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028374:	e3a01000 	mov	r1, #0
80028378:	e51b0008 	ldr	r0, [fp, #-8]
8002837c:	ebffdf1f 	bl	80020000 <memset>
80028380:	e51b0008 	ldr	r0, [fp, #-8]
80028384:	ebfffed2 	bl	80027ed4 <v2p>
80028388:	e1a03000 	mov	r3, r0
8002838c:	e3a02003 	mov	r2, #3
80028390:	e58d2000 	str	r2, [sp]
80028394:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028398:	e3a01000 	mov	r1, #0
8002839c:	e51b0010 	ldr	r0, [fp, #-16]
800283a0:	ebffff83 	bl	800281b4 <mappages>
800283a4:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
800283a8:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800283ac:	e51b0008 	ldr	r0, [fp, #-8]
800283b0:	ebffdf84 	bl	800201c8 <memmove>
800283b4:	e1a00000 	nop			@ (mov r0, r0)
800283b8:	e24bd004 	sub	sp, fp, #4
800283bc:	e8bd8800 	pop	{fp, pc}
800283c0:	80029a08 	.word	0x80029a08

800283c4 <loaduvm>:
800283c4:	e92d4800 	push	{fp, lr}
800283c8:	e28db004 	add	fp, sp, #4
800283cc:	e24dd020 	sub	sp, sp, #32
800283d0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
800283d4:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
800283d8:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
800283dc:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
800283e0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800283e4:	e1a03a03 	lsl	r3, r3, #20
800283e8:	e1a03a23 	lsr	r3, r3, #20
800283ec:	e3530000 	cmp	r3, #0
800283f0:	0a000001 	beq	800283fc <loaduvm+0x38>
800283f4:	e59f00f0 	ldr	r0, [pc, #240]	@ 800284ec <loaduvm+0x128>
800283f8:	ebffe5af 	bl	80021abc <panic>
800283fc:	e3a03000 	mov	r3, #0
80028400:	e50b3008 	str	r3, [fp, #-8]
80028404:	ea000030 	b	800284cc <loaduvm+0x108>
80028408:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
8002840c:	e51b3008 	ldr	r3, [fp, #-8]
80028410:	e0823003 	add	r3, r2, r3
80028414:	e3a02000 	mov	r2, #0
80028418:	e1a01003 	mov	r1, r3
8002841c:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028420:	ebffff2d 	bl	800280dc <walkpgdir>
80028424:	e50b0010 	str	r0, [fp, #-16]
80028428:	e51b3010 	ldr	r3, [fp, #-16]
8002842c:	e3530000 	cmp	r3, #0
80028430:	1a000001 	bne	8002843c <loaduvm+0x78>
80028434:	e59f00b4 	ldr	r0, [pc, #180]	@ 800284f0 <loaduvm+0x12c>
80028438:	ebffe59f 	bl	80021abc <panic>
8002843c:	e51b3010 	ldr	r3, [fp, #-16]
80028440:	e5933000 	ldr	r3, [r3]
80028444:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028448:	e3c3300f 	bic	r3, r3, #15
8002844c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
80028450:	e59b2004 	ldr	r2, [fp, #4]
80028454:	e51b3008 	ldr	r3, [fp, #-8]
80028458:	e0423003 	sub	r3, r2, r3
8002845c:	e3530a01 	cmp	r3, #4096	@ 0x1000
80028460:	2a000004 	bcs	80028478 <loaduvm+0xb4>
80028464:	e59b2004 	ldr	r2, [fp, #4]
80028468:	e51b3008 	ldr	r3, [fp, #-8]
8002846c:	e0423003 	sub	r3, r2, r3
80028470:	e50b300c 	str	r3, [fp, #-12]
80028474:	ea000001 	b	80028480 <loaduvm+0xbc>
80028478:	e3a03a01 	mov	r3, #4096	@ 0x1000
8002847c:	e50b300c 	str	r3, [fp, #-12]
80028480:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80028484:	ebfffe9c 	bl	80027efc <p2v>
80028488:	e1a01000 	mov	r1, r0
8002848c:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80028490:	e51b3008 	ldr	r3, [fp, #-8]
80028494:	e0822003 	add	r2, r2, r3
80028498:	e51b300c 	ldr	r3, [fp, #-12]
8002849c:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
800284a0:	ebffecc3 	bl	800237b4 <readi>
800284a4:	e1a03000 	mov	r3, r0
800284a8:	e1a02003 	mov	r2, r3
800284ac:	e51b300c 	ldr	r3, [fp, #-12]
800284b0:	e1530002 	cmp	r3, r2
800284b4:	0a000001 	beq	800284c0 <loaduvm+0xfc>
800284b8:	e3e03000 	mvn	r3, #0
800284bc:	ea000007 	b	800284e0 <loaduvm+0x11c>
800284c0:	e51b3008 	ldr	r3, [fp, #-8]
800284c4:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800284c8:	e50b3008 	str	r3, [fp, #-8]
800284cc:	e51b2008 	ldr	r2, [fp, #-8]
800284d0:	e59b3004 	ldr	r3, [fp, #4]
800284d4:	e1520003 	cmp	r2, r3
800284d8:	3affffca 	bcc	80028408 <loaduvm+0x44>
800284dc:	e3a03000 	mov	r3, #0
800284e0:	e1a00003 	mov	r0, r3
800284e4:	e24bd004 	sub	sp, fp, #4
800284e8:	e8bd8800 	pop	{fp, pc}
800284ec:	80029a24 	.word	0x80029a24
800284f0:	80029a48 	.word	0x80029a48

800284f4 <allocuvm>:
800284f4:	e92d4810 	push	{r4, fp, lr}
800284f8:	e28db008 	add	fp, sp, #8
800284fc:	e24dd024 	sub	sp, sp, #36	@ 0x24
80028500:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028504:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80028508:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
8002850c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028510:	e373021f 	cmn	r3, #-268435455	@ 0xf0000001
80028514:	9a000001 	bls	80028520 <allocuvm+0x2c>
80028518:	e3a03000 	mov	r3, #0
8002851c:	ea00002f 	b	800285e0 <allocuvm+0xec>
80028520:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
80028524:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028528:	e1520003 	cmp	r2, r3
8002852c:	2a000001 	bcs	80028538 <allocuvm+0x44>
80028530:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028534:	ea000029 	b	800285e0 <allocuvm+0xec>
80028538:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002853c:	e2833eff 	add	r3, r3, #4080	@ 0xff0
80028540:	e283300f 	add	r3, r3, #15
80028544:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028548:	e3c3300f 	bic	r3, r3, #15
8002854c:	e50b3010 	str	r3, [fp, #-16]
80028550:	ea00001d 	b	800285cc <allocuvm+0xd8>
80028554:	ebffe435 	bl	80021630 <alloc_page>
80028558:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
8002855c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028560:	e3530000 	cmp	r3, #0
80028564:	1a000007 	bne	80028588 <allocuvm+0x94>
80028568:	e59f007c 	ldr	r0, [pc, #124]	@ 800285ec <allocuvm+0xf8>
8002856c:	ebffe4c8 	bl	80021894 <cprintf>
80028570:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
80028574:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
80028578:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
8002857c:	eb00001b 	bl	800285f0 <deallocuvm>
80028580:	e3a03000 	mov	r3, #0
80028584:	ea000015 	b	800285e0 <allocuvm+0xec>
80028588:	e3a02a01 	mov	r2, #4096	@ 0x1000
8002858c:	e3a01000 	mov	r1, #0
80028590:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80028594:	ebffde99 	bl	80020000 <memset>
80028598:	e51b4010 	ldr	r4, [fp, #-16]
8002859c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
800285a0:	ebfffe4b 	bl	80027ed4 <v2p>
800285a4:	e1a03000 	mov	r3, r0
800285a8:	e3a02003 	mov	r2, #3
800285ac:	e58d2000 	str	r2, [sp]
800285b0:	e3a02a01 	mov	r2, #4096	@ 0x1000
800285b4:	e1a01004 	mov	r1, r4
800285b8:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
800285bc:	ebfffefc 	bl	800281b4 <mappages>
800285c0:	e51b3010 	ldr	r3, [fp, #-16]
800285c4:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800285c8:	e50b3010 	str	r3, [fp, #-16]
800285cc:	e51b2010 	ldr	r2, [fp, #-16]
800285d0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800285d4:	e1520003 	cmp	r2, r3
800285d8:	3affffdd 	bcc	80028554 <allocuvm+0x60>
800285dc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800285e0:	e1a00003 	mov	r0, r3
800285e4:	e24bd008 	sub	sp, fp, #8
800285e8:	e8bd8810 	pop	{r4, fp, pc}
800285ec:	80029a68 	.word	0x80029a68

800285f0 <deallocuvm>:
800285f0:	e92d4800 	push	{fp, lr}
800285f4:	e28db004 	add	fp, sp, #4
800285f8:	e24dd020 	sub	sp, sp, #32
800285fc:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028600:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80028604:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80028608:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
8002860c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028610:	e1520003 	cmp	r2, r3
80028614:	3a000001 	bcc	80028620 <deallocuvm+0x30>
80028618:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
8002861c:	ea000035 	b	800286f8 <deallocuvm+0x108>
80028620:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028624:	e2833eff 	add	r3, r3, #4080	@ 0xff0
80028628:	e283300f 	add	r3, r3, #15
8002862c:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028630:	e3c3300f 	bic	r3, r3, #15
80028634:	e50b3008 	str	r3, [fp, #-8]
80028638:	ea000029 	b	800286e4 <deallocuvm+0xf4>
8002863c:	e51b3008 	ldr	r3, [fp, #-8]
80028640:	e3a02000 	mov	r2, #0
80028644:	e1a01003 	mov	r1, r3
80028648:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
8002864c:	ebfffea2 	bl	800280dc <walkpgdir>
80028650:	e50b000c 	str	r0, [fp, #-12]
80028654:	e51b300c 	ldr	r3, [fp, #-12]
80028658:	e3530000 	cmp	r3, #0
8002865c:	1a000006 	bne	8002867c <deallocuvm+0x8c>
80028660:	e51b3008 	ldr	r3, [fp, #-8]
80028664:	e243337f 	sub	r3, r3, #-67108863	@ 0xfc000001
80028668:	e243363f 	sub	r3, r3, #66060288	@ 0x3f00000
8002866c:	e1a03a23 	lsr	r3, r3, #20
80028670:	e1a03a03 	lsl	r3, r3, #20
80028674:	e50b3008 	str	r3, [fp, #-8]
80028678:	ea000016 	b	800286d8 <deallocuvm+0xe8>
8002867c:	e51b300c 	ldr	r3, [fp, #-12]
80028680:	e5933000 	ldr	r3, [r3]
80028684:	e2033003 	and	r3, r3, #3
80028688:	e3530000 	cmp	r3, #0
8002868c:	0a000011 	beq	800286d8 <deallocuvm+0xe8>
80028690:	e51b300c 	ldr	r3, [fp, #-12]
80028694:	e5933000 	ldr	r3, [r3]
80028698:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
8002869c:	e3c3300f 	bic	r3, r3, #15
800286a0:	e50b3010 	str	r3, [fp, #-16]
800286a4:	e51b3010 	ldr	r3, [fp, #-16]
800286a8:	e3530000 	cmp	r3, #0
800286ac:	1a000001 	bne	800286b8 <deallocuvm+0xc8>
800286b0:	e59f004c 	ldr	r0, [pc, #76]	@ 80028704 <deallocuvm+0x114>
800286b4:	ebffe500 	bl	80021abc <panic>
800286b8:	e51b0010 	ldr	r0, [fp, #-16]
800286bc:	ebfffe0e 	bl	80027efc <p2v>
800286c0:	e1a03000 	mov	r3, r0
800286c4:	e1a00003 	mov	r0, r3
800286c8:	ebffe3ce 	bl	80021608 <free_page>
800286cc:	e51b300c 	ldr	r3, [fp, #-12]
800286d0:	e3a02000 	mov	r2, #0
800286d4:	e5832000 	str	r2, [r3]
800286d8:	e51b3008 	ldr	r3, [fp, #-8]
800286dc:	e2833a01 	add	r3, r3, #4096	@ 0x1000
800286e0:	e50b3008 	str	r3, [fp, #-8]
800286e4:	e51b2008 	ldr	r2, [fp, #-8]
800286e8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
800286ec:	e1520003 	cmp	r2, r3
800286f0:	3affffd1 	bcc	8002863c <deallocuvm+0x4c>
800286f4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
800286f8:	e1a00003 	mov	r0, r3
800286fc:	e24bd004 	sub	sp, fp, #4
80028700:	e8bd8800 	pop	{fp, pc}
80028704:	80029a80 	.word	0x80029a80

80028708 <freevm>:
80028708:	e92d4800 	push	{fp, lr}
8002870c:	e28db004 	add	fp, sp, #4
80028710:	e24dd010 	sub	sp, sp, #16
80028714:	e50b0010 	str	r0, [fp, #-16]
80028718:	e51b3010 	ldr	r3, [fp, #-16]
8002871c:	e3530000 	cmp	r3, #0
80028720:	1a000001 	bne	8002872c <freevm+0x24>
80028724:	e59f0098 	ldr	r0, [pc, #152]	@ 800287c4 <freevm+0xbc>
80028728:	ebffe4e3 	bl	80021abc <panic>
8002872c:	e3a02000 	mov	r2, #0
80028730:	e3a01201 	mov	r1, #268435456	@ 0x10000000
80028734:	e51b0010 	ldr	r0, [fp, #-16]
80028738:	ebffffac 	bl	800285f0 <deallocuvm>
8002873c:	e3a03000 	mov	r3, #0
80028740:	e50b3008 	str	r3, [fp, #-8]
80028744:	ea000016 	b	800287a4 <freevm+0x9c>
80028748:	e51b3008 	ldr	r3, [fp, #-8]
8002874c:	e1a03103 	lsl	r3, r3, #2
80028750:	e51b2010 	ldr	r2, [fp, #-16]
80028754:	e0823003 	add	r3, r2, r3
80028758:	e5933000 	ldr	r3, [r3]
8002875c:	e2033003 	and	r3, r3, #3
80028760:	e3530000 	cmp	r3, #0
80028764:	0a00000b 	beq	80028798 <freevm+0x90>
80028768:	e51b3008 	ldr	r3, [fp, #-8]
8002876c:	e1a03103 	lsl	r3, r3, #2
80028770:	e51b2010 	ldr	r2, [fp, #-16]
80028774:	e0823003 	add	r3, r2, r3
80028778:	e5933000 	ldr	r3, [r3]
8002877c:	e3c33fff 	bic	r3, r3, #1020	@ 0x3fc
80028780:	e3c33003 	bic	r3, r3, #3
80028784:	e1a00003 	mov	r0, r3
80028788:	ebfffddb 	bl	80027efc <p2v>
8002878c:	e50b000c 	str	r0, [fp, #-12]
80028790:	e51b000c 	ldr	r0, [fp, #-12]
80028794:	ebfffe00 	bl	80027f9c <kpt_free>
80028798:	e51b3008 	ldr	r3, [fp, #-8]
8002879c:	e2833001 	add	r3, r3, #1
800287a0:	e50b3008 	str	r3, [fp, #-8]
800287a4:	e51b3008 	ldr	r3, [fp, #-8]
800287a8:	e35300ff 	cmp	r3, #255	@ 0xff
800287ac:	9affffe5 	bls	80028748 <freevm+0x40>
800287b0:	e51b0010 	ldr	r0, [fp, #-16]
800287b4:	ebfffdf8 	bl	80027f9c <kpt_free>
800287b8:	e1a00000 	nop			@ (mov r0, r0)
800287bc:	e24bd004 	sub	sp, fp, #4
800287c0:	e8bd8800 	pop	{fp, pc}
800287c4:	80029a8c 	.word	0x80029a8c

800287c8 <clearpteu>:
800287c8:	e92d4800 	push	{fp, lr}
800287cc:	e28db004 	add	fp, sp, #4
800287d0:	e24dd010 	sub	sp, sp, #16
800287d4:	e50b0010 	str	r0, [fp, #-16]
800287d8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800287dc:	e3a02000 	mov	r2, #0
800287e0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800287e4:	e51b0010 	ldr	r0, [fp, #-16]
800287e8:	ebfffe3b 	bl	800280dc <walkpgdir>
800287ec:	e50b0008 	str	r0, [fp, #-8]
800287f0:	e51b3008 	ldr	r3, [fp, #-8]
800287f4:	e3530000 	cmp	r3, #0
800287f8:	1a000001 	bne	80028804 <clearpteu+0x3c>
800287fc:	e59f0024 	ldr	r0, [pc, #36]	@ 80028828 <clearpteu+0x60>
80028800:	ebffe4ad 	bl	80021abc <panic>
80028804:	e51b3008 	ldr	r3, [fp, #-8]
80028808:	e5933000 	ldr	r3, [r3]
8002880c:	e3c33030 	bic	r3, r3, #48	@ 0x30
80028810:	e3832010 	orr	r2, r3, #16
80028814:	e51b3008 	ldr	r3, [fp, #-8]
80028818:	e5832000 	str	r2, [r3]
8002881c:	e1a00000 	nop			@ (mov r0, r0)
80028820:	e24bd004 	sub	sp, fp, #4
80028824:	e8bd8800 	pop	{fp, pc}
80028828:	80029aa0 	.word	0x80029aa0

8002882c <copyuvm>:
8002882c:	e92d4810 	push	{r4, fp, lr}
80028830:	e28db008 	add	fp, sp, #8
80028834:	e24dd02c 	sub	sp, sp, #44	@ 0x2c
80028838:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
8002883c:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
80028840:	ebfffdff 	bl	80028044 <kpt_alloc>
80028844:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80028848:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
8002884c:	e3530000 	cmp	r3, #0
80028850:	1a000001 	bne	8002885c <copyuvm+0x30>
80028854:	e3a03000 	mov	r3, #0
80028858:	ea000047 	b	8002897c <copyuvm+0x150>
8002885c:	e3a03000 	mov	r3, #0
80028860:	e50b3010 	str	r3, [fp, #-16]
80028864:	ea000038 	b	8002894c <copyuvm+0x120>
80028868:	e51b3010 	ldr	r3, [fp, #-16]
8002886c:	e3a02000 	mov	r2, #0
80028870:	e1a01003 	mov	r1, r3
80028874:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
80028878:	ebfffe17 	bl	800280dc <walkpgdir>
8002887c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028880:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80028884:	e3530000 	cmp	r3, #0
80028888:	1a000001 	bne	80028894 <copyuvm+0x68>
8002888c:	e59f00f4 	ldr	r0, [pc, #244]	@ 80028988 <copyuvm+0x15c>
80028890:	ebffe489 	bl	80021abc <panic>
80028894:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
80028898:	e5933000 	ldr	r3, [r3]
8002889c:	e2033003 	and	r3, r3, #3
800288a0:	e3530000 	cmp	r3, #0
800288a4:	1a000001 	bne	800288b0 <copyuvm+0x84>
800288a8:	e59f00dc 	ldr	r0, [pc, #220]	@ 8002898c <copyuvm+0x160>
800288ac:	ebffe482 	bl	80021abc <panic>
800288b0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800288b4:	e5933000 	ldr	r3, [r3]
800288b8:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
800288bc:	e3c3300f 	bic	r3, r3, #15
800288c0:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
800288c4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
800288c8:	e5933000 	ldr	r3, [r3]
800288cc:	e1a03223 	lsr	r3, r3, #4
800288d0:	e2033003 	and	r3, r3, #3
800288d4:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
800288d8:	ebffe354 	bl	80021630 <alloc_page>
800288dc:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
800288e0:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
800288e4:	e3530000 	cmp	r3, #0
800288e8:	0a00001d 	beq	80028964 <copyuvm+0x138>
800288ec:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
800288f0:	ebfffd81 	bl	80027efc <p2v>
800288f4:	e1a03000 	mov	r3, r0
800288f8:	e3a02a01 	mov	r2, #4096	@ 0x1000
800288fc:	e1a01003 	mov	r1, r3
80028900:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
80028904:	ebffde2f 	bl	800201c8 <memmove>
80028908:	e51b4010 	ldr	r4, [fp, #-16]
8002890c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
80028910:	ebfffd6f 	bl	80027ed4 <v2p>
80028914:	e1a02000 	mov	r2, r0
80028918:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
8002891c:	e58d3000 	str	r3, [sp]
80028920:	e1a03002 	mov	r3, r2
80028924:	e3a02a01 	mov	r2, #4096	@ 0x1000
80028928:	e1a01004 	mov	r1, r4
8002892c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80028930:	ebfffe1f 	bl	800281b4 <mappages>
80028934:	e1a03000 	mov	r3, r0
80028938:	e3530000 	cmp	r3, #0
8002893c:	ba00000a 	blt	8002896c <copyuvm+0x140>
80028940:	e51b3010 	ldr	r3, [fp, #-16]
80028944:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028948:	e50b3010 	str	r3, [fp, #-16]
8002894c:	e51b2010 	ldr	r2, [fp, #-16]
80028950:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
80028954:	e1520003 	cmp	r2, r3
80028958:	3affffc2 	bcc	80028868 <copyuvm+0x3c>
8002895c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028960:	ea000005 	b	8002897c <copyuvm+0x150>
80028964:	e1a00000 	nop			@ (mov r0, r0)
80028968:	ea000000 	b	80028970 <copyuvm+0x144>
8002896c:	e1a00000 	nop			@ (mov r0, r0)
80028970:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
80028974:	ebffff63 	bl	80028708 <freevm>
80028978:	e3a03000 	mov	r3, #0
8002897c:	e1a00003 	mov	r0, r3
80028980:	e24bd008 	sub	sp, fp, #8
80028984:	e8bd8810 	pop	{r4, fp, pc}
80028988:	80029aac 	.word	0x80029aac
8002898c:	80029ac8 	.word	0x80029ac8

80028990 <uva2ka>:
80028990:	e92d4800 	push	{fp, lr}
80028994:	e28db004 	add	fp, sp, #4
80028998:	e24dd010 	sub	sp, sp, #16
8002899c:	e50b0010 	str	r0, [fp, #-16]
800289a0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
800289a4:	e3a02000 	mov	r2, #0
800289a8:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
800289ac:	e51b0010 	ldr	r0, [fp, #-16]
800289b0:	ebfffdc9 	bl	800280dc <walkpgdir>
800289b4:	e50b0008 	str	r0, [fp, #-8]
800289b8:	e51b3008 	ldr	r3, [fp, #-8]
800289bc:	e5933000 	ldr	r3, [r3]
800289c0:	e2033003 	and	r3, r3, #3
800289c4:	e3530000 	cmp	r3, #0
800289c8:	1a000001 	bne	800289d4 <uva2ka+0x44>
800289cc:	e3a03000 	mov	r3, #0
800289d0:	ea00000e 	b	80028a10 <uva2ka+0x80>
800289d4:	e51b3008 	ldr	r3, [fp, #-8]
800289d8:	e5933000 	ldr	r3, [r3]
800289dc:	e2033030 	and	r3, r3, #48	@ 0x30
800289e0:	e3530030 	cmp	r3, #48	@ 0x30
800289e4:	0a000001 	beq	800289f0 <uva2ka+0x60>
800289e8:	e3a03000 	mov	r3, #0
800289ec:	ea000007 	b	80028a10 <uva2ka+0x80>
800289f0:	e51b3008 	ldr	r3, [fp, #-8]
800289f4:	e5933000 	ldr	r3, [r3]
800289f8:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
800289fc:	e3c3300f 	bic	r3, r3, #15
80028a00:	e1a00003 	mov	r0, r3
80028a04:	ebfffd3c 	bl	80027efc <p2v>
80028a08:	e1a03000 	mov	r3, r0
80028a0c:	e1a00000 	nop			@ (mov r0, r0)
80028a10:	e1a00003 	mov	r0, r3
80028a14:	e24bd004 	sub	sp, fp, #4
80028a18:	e8bd8800 	pop	{fp, pc}

80028a1c <copyout>:
80028a1c:	e92d4800 	push	{fp, lr}
80028a20:	e28db004 	add	fp, sp, #4
80028a24:	e24dd020 	sub	sp, sp, #32
80028a28:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
80028a2c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
80028a30:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
80028a34:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80028a38:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
80028a3c:	e50b3008 	str	r3, [fp, #-8]
80028a40:	ea00002c 	b	80028af8 <copyout+0xdc>
80028a44:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028a48:	e3c33eff 	bic	r3, r3, #4080	@ 0xff0
80028a4c:	e3c3300f 	bic	r3, r3, #15
80028a50:	e50b3010 	str	r3, [fp, #-16]
80028a54:	e51b3010 	ldr	r3, [fp, #-16]
80028a58:	e1a01003 	mov	r1, r3
80028a5c:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
80028a60:	ebffffca 	bl	80028990 <uva2ka>
80028a64:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
80028a68:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
80028a6c:	e3530000 	cmp	r3, #0
80028a70:	1a000001 	bne	80028a7c <copyout+0x60>
80028a74:	e3e03000 	mvn	r3, #0
80028a78:	ea000022 	b	80028b08 <copyout+0xec>
80028a7c:	e51b2010 	ldr	r2, [fp, #-16]
80028a80:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
80028a84:	e0423003 	sub	r3, r2, r3
80028a88:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028a8c:	e50b300c 	str	r3, [fp, #-12]
80028a90:	e51b200c 	ldr	r2, [fp, #-12]
80028a94:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80028a98:	e1520003 	cmp	r2, r3
80028a9c:	9a000001 	bls	80028aa8 <copyout+0x8c>
80028aa0:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80028aa4:	e50b300c 	str	r3, [fp, #-12]
80028aa8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
80028aac:	e51b3010 	ldr	r3, [fp, #-16]
80028ab0:	e0423003 	sub	r3, r2, r3
80028ab4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
80028ab8:	e0823003 	add	r3, r2, r3
80028abc:	e51b200c 	ldr	r2, [fp, #-12]
80028ac0:	e51b1008 	ldr	r1, [fp, #-8]
80028ac4:	e1a00003 	mov	r0, r3
80028ac8:	ebffddbe 	bl	800201c8 <memmove>
80028acc:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
80028ad0:	e51b300c 	ldr	r3, [fp, #-12]
80028ad4:	e0423003 	sub	r3, r2, r3
80028ad8:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
80028adc:	e51b2008 	ldr	r2, [fp, #-8]
80028ae0:	e51b300c 	ldr	r3, [fp, #-12]
80028ae4:	e0823003 	add	r3, r2, r3
80028ae8:	e50b3008 	str	r3, [fp, #-8]
80028aec:	e51b3010 	ldr	r3, [fp, #-16]
80028af0:	e2833a01 	add	r3, r3, #4096	@ 0x1000
80028af4:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
80028af8:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
80028afc:	e3530000 	cmp	r3, #0
80028b00:	1affffcf 	bne	80028a44 <copyout+0x28>
80028b04:	e3a03000 	mov	r3, #0
80028b08:	e1a00003 	mov	r0, r3
80028b0c:	e24bd004 	sub	sp, fp, #4
80028b10:	e8bd8800 	pop	{fp, pc}

80028b14 <paging_init>:
80028b14:	e92d4800 	push	{fp, lr}
80028b18:	e28db004 	add	fp, sp, #4
80028b1c:	e24dd010 	sub	sp, sp, #16
80028b20:	e50b0008 	str	r0, [fp, #-8]
80028b24:	e50b100c 	str	r1, [fp, #-12]
80028b28:	e59f0034 	ldr	r0, [pc, #52]	@ 80028b64 <paging_init+0x50>
80028b2c:	e51b3008 	ldr	r3, [fp, #-8]
80028b30:	e2833102 	add	r3, r3, #-2147483648	@ 0x80000000
80028b34:	e1a01003 	mov	r1, r3
80028b38:	e51b200c 	ldr	r2, [fp, #-12]
80028b3c:	e51b3008 	ldr	r3, [fp, #-8]
80028b40:	e0422003 	sub	r2, r2, r3
80028b44:	e3a03003 	mov	r3, #3
80028b48:	e58d3000 	str	r3, [sp]
80028b4c:	e51b3008 	ldr	r3, [fp, #-8]
80028b50:	ebfffd97 	bl	800281b4 <mappages>
80028b54:	ebfffdd2 	bl	800282a4 <flush_tlb>
80028b58:	e1a00000 	nop			@ (mov r0, r0)
80028b5c:	e24bd004 	sub	sp, fp, #4
80028b60:	e8bd8800 	pop	{fp, pc}
80028b64:	80014000 	.word	0x80014000

80028b68 <default_isr>:
80028b68:	e92d4800 	push	{fp, lr}
80028b6c:	e28db004 	add	fp, sp, #4
80028b70:	e24dd008 	sub	sp, sp, #8
80028b74:	e50b0008 	str	r0, [fp, #-8]
80028b78:	e50b100c 	str	r1, [fp, #-12]
80028b7c:	e51b100c 	ldr	r1, [fp, #-12]
80028b80:	e59f000c 	ldr	r0, [pc, #12]	@ 80028b94 <default_isr+0x2c>
80028b84:	ebffe342 	bl	80021894 <cprintf>
80028b88:	e1a00000 	nop			@ (mov r0, r0)
80028b8c:	e24bd004 	sub	sp, fp, #4
80028b90:	e8bd8800 	pop	{fp, pc}
80028b94:	80029ae4 	.word	0x80029ae4

80028b98 <pic_init>:
80028b98:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028b9c:	e28db000 	add	fp, sp, #0
80028ba0:	e24dd014 	sub	sp, sp, #20
80028ba4:	e50b0010 	str	r0, [fp, #-16]
80028ba8:	e59f2060 	ldr	r2, [pc, #96]	@ 80028c10 <pic_init+0x78>
80028bac:	e51b3010 	ldr	r3, [fp, #-16]
80028bb0:	e5823000 	str	r3, [r2]
80028bb4:	e59f3054 	ldr	r3, [pc, #84]	@ 80028c10 <pic_init+0x78>
80028bb8:	e5933000 	ldr	r3, [r3]
80028bbc:	e2833014 	add	r3, r3, #20
80028bc0:	e3e02000 	mvn	r2, #0
80028bc4:	e5832000 	str	r2, [r3]
80028bc8:	e3a03000 	mov	r3, #0
80028bcc:	e50b3008 	str	r3, [fp, #-8]
80028bd0:	ea000006 	b	80028bf0 <pic_init+0x58>
80028bd4:	e59f2038 	ldr	r2, [pc, #56]	@ 80028c14 <pic_init+0x7c>
80028bd8:	e51b3008 	ldr	r3, [fp, #-8]
80028bdc:	e59f1034 	ldr	r1, [pc, #52]	@ 80028c18 <pic_init+0x80>
80028be0:	e7821103 	str	r1, [r2, r3, lsl #2]
80028be4:	e51b3008 	ldr	r3, [fp, #-8]
80028be8:	e2833001 	add	r3, r3, #1
80028bec:	e50b3008 	str	r3, [fp, #-8]
80028bf0:	e51b3008 	ldr	r3, [fp, #-8]
80028bf4:	e353001f 	cmp	r3, #31
80028bf8:	dafffff5 	ble	80028bd4 <pic_init+0x3c>
80028bfc:	e1a00000 	nop			@ (mov r0, r0)
80028c00:	e1a00000 	nop			@ (mov r0, r0)
80028c04:	e28bd000 	add	sp, fp, #0
80028c08:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028c0c:	e12fff1e 	bx	lr
80028c10:	800b007c 	.word	0x800b007c
80028c14:	800b0080 	.word	0x800b0080
80028c18:	80028b68 	.word	0x80028b68

80028c1c <pic_enable>:
80028c1c:	e92d4800 	push	{fp, lr}
80028c20:	e28db004 	add	fp, sp, #4
80028c24:	e24dd008 	sub	sp, sp, #8
80028c28:	e50b0008 	str	r0, [fp, #-8]
80028c2c:	e50b100c 	str	r1, [fp, #-12]
80028c30:	e51b3008 	ldr	r3, [fp, #-8]
80028c34:	e3530000 	cmp	r3, #0
80028c38:	ba000002 	blt	80028c48 <pic_enable+0x2c>
80028c3c:	e51b3008 	ldr	r3, [fp, #-8]
80028c40:	e353001f 	cmp	r3, #31
80028c44:	da000001 	ble	80028c50 <pic_enable+0x34>
80028c48:	e59f0038 	ldr	r0, [pc, #56]	@ 80028c88 <pic_enable+0x6c>
80028c4c:	ebffe39a 	bl	80021abc <panic>
80028c50:	e59f1034 	ldr	r1, [pc, #52]	@ 80028c8c <pic_enable+0x70>
80028c54:	e51b3008 	ldr	r3, [fp, #-8]
80028c58:	e51b200c 	ldr	r2, [fp, #-12]
80028c5c:	e7812103 	str	r2, [r1, r3, lsl #2]
80028c60:	e3a02001 	mov	r2, #1
80028c64:	e51b3008 	ldr	r3, [fp, #-8]
80028c68:	e1a02312 	lsl	r2, r2, r3
80028c6c:	e59f301c 	ldr	r3, [pc, #28]	@ 80028c90 <pic_enable+0x74>
80028c70:	e5933000 	ldr	r3, [r3]
80028c74:	e2833010 	add	r3, r3, #16
80028c78:	e5832000 	str	r2, [r3]
80028c7c:	e1a00000 	nop			@ (mov r0, r0)
80028c80:	e24bd004 	sub	sp, fp, #4
80028c84:	e8bd8800 	pop	{fp, pc}
80028c88:	80029b00 	.word	0x80029b00
80028c8c:	800b0080 	.word	0x800b0080
80028c90:	800b007c 	.word	0x800b007c

80028c94 <pic_disable>:
80028c94:	e92d4800 	push	{fp, lr}
80028c98:	e28db004 	add	fp, sp, #4
80028c9c:	e24dd008 	sub	sp, sp, #8
80028ca0:	e50b0008 	str	r0, [fp, #-8]
80028ca4:	e51b3008 	ldr	r3, [fp, #-8]
80028ca8:	e3530000 	cmp	r3, #0
80028cac:	ba000002 	blt	80028cbc <pic_disable+0x28>
80028cb0:	e51b3008 	ldr	r3, [fp, #-8]
80028cb4:	e353001f 	cmp	r3, #31
80028cb8:	da000001 	ble	80028cc4 <pic_disable+0x30>
80028cbc:	e59f0038 	ldr	r0, [pc, #56]	@ 80028cfc <pic_disable+0x68>
80028cc0:	ebffe37d 	bl	80021abc <panic>
80028cc4:	e3a02001 	mov	r2, #1
80028cc8:	e51b3008 	ldr	r3, [fp, #-8]
80028ccc:	e1a02312 	lsl	r2, r2, r3
80028cd0:	e59f3028 	ldr	r3, [pc, #40]	@ 80028d00 <pic_disable+0x6c>
80028cd4:	e5933000 	ldr	r3, [r3]
80028cd8:	e2833014 	add	r3, r3, #20
80028cdc:	e5832000 	str	r2, [r3]
80028ce0:	e59f201c 	ldr	r2, [pc, #28]	@ 80028d04 <pic_disable+0x70>
80028ce4:	e51b3008 	ldr	r3, [fp, #-8]
80028ce8:	e59f1018 	ldr	r1, [pc, #24]	@ 80028d08 <pic_disable+0x74>
80028cec:	e7821103 	str	r1, [r2, r3, lsl #2]
80028cf0:	e1a00000 	nop			@ (mov r0, r0)
80028cf4:	e24bd004 	sub	sp, fp, #4
80028cf8:	e8bd8800 	pop	{fp, pc}
80028cfc:	80029b00 	.word	0x80029b00
80028d00:	800b007c 	.word	0x800b007c
80028d04:	800b0080 	.word	0x800b0080
80028d08:	80028b68 	.word	0x80028b68

80028d0c <pic_dispatch>:
80028d0c:	e92d4800 	push	{fp, lr}
80028d10:	e28db004 	add	fp, sp, #4
80028d14:	e24dd010 	sub	sp, sp, #16
80028d18:	e50b0010 	str	r0, [fp, #-16]
80028d1c:	e59f3080 	ldr	r3, [pc, #128]	@ 80028da4 <pic_dispatch+0x98>
80028d20:	e5933000 	ldr	r3, [r3]
80028d24:	e5933000 	ldr	r3, [r3]
80028d28:	e50b300c 	str	r3, [fp, #-12]
80028d2c:	e3a03000 	mov	r3, #0
80028d30:	e50b3008 	str	r3, [fp, #-8]
80028d34:	ea000010 	b	80028d7c <pic_dispatch+0x70>
80028d38:	e3a02001 	mov	r2, #1
80028d3c:	e51b3008 	ldr	r3, [fp, #-8]
80028d40:	e1a03312 	lsl	r3, r2, r3
80028d44:	e1a02003 	mov	r2, r3
80028d48:	e51b300c 	ldr	r3, [fp, #-12]
80028d4c:	e0033002 	and	r3, r3, r2
80028d50:	e3530000 	cmp	r3, #0
80028d54:	0a000005 	beq	80028d70 <pic_dispatch+0x64>
80028d58:	e59f2048 	ldr	r2, [pc, #72]	@ 80028da8 <pic_dispatch+0x9c>
80028d5c:	e51b3008 	ldr	r3, [fp, #-8]
80028d60:	e7923103 	ldr	r3, [r2, r3, lsl #2]
80028d64:	e51b1008 	ldr	r1, [fp, #-8]
80028d68:	e51b0010 	ldr	r0, [fp, #-16]
80028d6c:	e12fff33 	blx	r3
80028d70:	e51b3008 	ldr	r3, [fp, #-8]
80028d74:	e2833001 	add	r3, r3, #1
80028d78:	e50b3008 	str	r3, [fp, #-8]
80028d7c:	e51b3008 	ldr	r3, [fp, #-8]
80028d80:	e353001f 	cmp	r3, #31
80028d84:	daffffeb 	ble	80028d38 <pic_dispatch+0x2c>
80028d88:	e59f3014 	ldr	r3, [pc, #20]	@ 80028da4 <pic_dispatch+0x98>
80028d8c:	e5933000 	ldr	r3, [r3]
80028d90:	e5933000 	ldr	r3, [r3]
80028d94:	e50b300c 	str	r3, [fp, #-12]
80028d98:	e1a00000 	nop			@ (mov r0, r0)
80028d9c:	e24bd004 	sub	sp, fp, #4
80028da0:	e8bd8800 	pop	{fp, pc}
80028da4:	800b007c 	.word	0x800b007c
80028da8:	800b0080 	.word	0x800b0080

80028dac <ack_timer>:
80028dac:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028db0:	e28db000 	add	fp, sp, #0
80028db4:	e24dd00c 	sub	sp, sp, #12
80028db8:	e59f3020 	ldr	r3, [pc, #32]	@ 80028de0 <ack_timer+0x34>
80028dbc:	e50b3008 	str	r3, [fp, #-8]
80028dc0:	e51b3008 	ldr	r3, [fp, #-8]
80028dc4:	e283300c 	add	r3, r3, #12
80028dc8:	e3a02001 	mov	r2, #1
80028dcc:	e5832000 	str	r2, [r3]
80028dd0:	e1a00000 	nop			@ (mov r0, r0)
80028dd4:	e28bd000 	add	sp, fp, #0
80028dd8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028ddc:	e12fff1e 	bx	lr
80028de0:	901e2000 	.word	0x901e2000

80028de4 <timer_init>:
80028de4:	e92d4800 	push	{fp, lr}
80028de8:	e28db004 	add	fp, sp, #4
80028dec:	e24dd010 	sub	sp, sp, #16
80028df0:	e50b0010 	str	r0, [fp, #-16]
80028df4:	e59f3050 	ldr	r3, [pc, #80]	@ 80028e4c <timer_init+0x68>
80028df8:	e50b3008 	str	r3, [fp, #-8]
80028dfc:	e59f104c 	ldr	r1, [pc, #76]	@ 80028e50 <timer_init+0x6c>
80028e00:	e59f004c 	ldr	r0, [pc, #76]	@ 80028e54 <timer_init+0x70>
80028e04:	ebfff47f 	bl	80026008 <initlock>
80028e08:	e51b1010 	ldr	r1, [fp, #-16]
80028e0c:	e59f0044 	ldr	r0, [pc, #68]	@ 80028e58 <timer_init+0x74>
80028e10:	eb000109 	bl	8002923c <__divsi3>
80028e14:	e1a03000 	mov	r3, r0
80028e18:	e1a02003 	mov	r2, r3
80028e1c:	e51b3008 	ldr	r3, [fp, #-8]
80028e20:	e5832000 	str	r2, [r3]
80028e24:	e51b3008 	ldr	r3, [fp, #-8]
80028e28:	e2833008 	add	r3, r3, #8
80028e2c:	e3a020e2 	mov	r2, #226	@ 0xe2
80028e30:	e5832000 	str	r2, [r3]
80028e34:	e59f1020 	ldr	r1, [pc, #32]	@ 80028e5c <timer_init+0x78>
80028e38:	e3a00004 	mov	r0, #4
80028e3c:	ebffff76 	bl	80028c1c <pic_enable>
80028e40:	e1a00000 	nop			@ (mov r0, r0)
80028e44:	e24bd004 	sub	sp, fp, #4
80028e48:	e8bd8800 	pop	{fp, pc}
80028e4c:	901e2000 	.word	0x901e2000
80028e50:	80029b1c 	.word	0x80029b1c
80028e54:	800b0100 	.word	0x800b0100
80028e58:	000f4240 	.word	0x000f4240
80028e5c:	80028e60 	.word	0x80028e60

80028e60 <isr_timer>:
80028e60:	e92d4800 	push	{fp, lr}
80028e64:	e28db004 	add	fp, sp, #4
80028e68:	e24dd008 	sub	sp, sp, #8
80028e6c:	e50b0008 	str	r0, [fp, #-8]
80028e70:	e50b100c 	str	r1, [fp, #-12]
80028e74:	e59f0034 	ldr	r0, [pc, #52]	@ 80028eb0 <isr_timer+0x50>
80028e78:	ebfff474 	bl	80026050 <acquire>
80028e7c:	e59f3030 	ldr	r3, [pc, #48]	@ 80028eb4 <isr_timer+0x54>
80028e80:	e5933000 	ldr	r3, [r3]
80028e84:	e2833001 	add	r3, r3, #1
80028e88:	e59f2024 	ldr	r2, [pc, #36]	@ 80028eb4 <isr_timer+0x54>
80028e8c:	e5823000 	str	r3, [r2]
80028e90:	e59f001c 	ldr	r0, [pc, #28]	@ 80028eb4 <isr_timer+0x54>
80028e94:	ebfff35f 	bl	80025c18 <wakeup>
80028e98:	e59f0010 	ldr	r0, [pc, #16]	@ 80028eb0 <isr_timer+0x50>
80028e9c:	ebfff476 	bl	8002607c <release>
80028ea0:	ebffffc1 	bl	80028dac <ack_timer>
80028ea4:	e1a00000 	nop			@ (mov r0, r0)
80028ea8:	e24bd004 	sub	sp, fp, #4
80028eac:	e8bd8800 	pop	{fp, pc}
80028eb0:	800b0100 	.word	0x800b0100
80028eb4:	800b0134 	.word	0x800b0134

80028eb8 <micro_delay>:
80028eb8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028ebc:	e28db000 	add	fp, sp, #0
80028ec0:	e24dd014 	sub	sp, sp, #20
80028ec4:	e50b0010 	str	r0, [fp, #-16]
80028ec8:	e59f3054 	ldr	r3, [pc, #84]	@ 80028f24 <micro_delay+0x6c>
80028ecc:	e50b3008 	str	r3, [fp, #-8]
80028ed0:	e51b3008 	ldr	r3, [fp, #-8]
80028ed4:	e2833008 	add	r3, r3, #8
80028ed8:	e3a02082 	mov	r2, #130	@ 0x82
80028edc:	e5832000 	str	r2, [r3]
80028ee0:	e51b2010 	ldr	r2, [fp, #-16]
80028ee4:	e51b3008 	ldr	r3, [fp, #-8]
80028ee8:	e5832000 	str	r2, [r3]
80028eec:	e1a00000 	nop			@ (mov r0, r0)
80028ef0:	e51b3008 	ldr	r3, [fp, #-8]
80028ef4:	e2833004 	add	r3, r3, #4
80028ef8:	e5933000 	ldr	r3, [r3]
80028efc:	e3530000 	cmp	r3, #0
80028f00:	cafffffa 	bgt	80028ef0 <micro_delay+0x38>
80028f04:	e51b3008 	ldr	r3, [fp, #-8]
80028f08:	e2833008 	add	r3, r3, #8
80028f0c:	e3a02000 	mov	r2, #0
80028f10:	e5832000 	str	r2, [r3]
80028f14:	e1a00000 	nop			@ (mov r0, r0)
80028f18:	e28bd000 	add	sp, fp, #0
80028f1c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028f20:	e12fff1e 	bx	lr
80028f24:	901e2020 	.word	0x901e2020

80028f28 <uart_init>:
80028f28:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80028f2c:	e28db000 	add	fp, sp, #0
80028f30:	e24dd014 	sub	sp, sp, #20
80028f34:	e50b0010 	str	r0, [fp, #-16]
80028f38:	e59f20a4 	ldr	r2, [pc, #164]	@ 80028fe4 <uart_init+0xbc>
80028f3c:	e51b3010 	ldr	r3, [fp, #-16]
80028f40:	e5823000 	str	r3, [r2]
80028f44:	e59f3098 	ldr	r3, [pc, #152]	@ 80028fe4 <uart_init+0xbc>
80028f48:	e5933000 	ldr	r3, [r3]
80028f4c:	e2833024 	add	r3, r3, #36	@ 0x24
80028f50:	e3a0204e 	mov	r2, #78	@ 0x4e
80028f54:	e5832000 	str	r2, [r3]
80028f58:	e3a03c96 	mov	r3, #38400	@ 0x9600
80028f5c:	e50b3008 	str	r3, [fp, #-8]
80028f60:	e51b3008 	ldr	r3, [fp, #-8]
80028f64:	e2833e96 	add	r3, r3, #2400	@ 0x960
80028f68:	e1a02103 	lsl	r2, r3, #2
80028f6c:	e59f3070 	ldr	r3, [pc, #112]	@ 80028fe4 <uart_init+0xbc>
80028f70:	e5933000 	ldr	r3, [r3]
80028f74:	e2833028 	add	r3, r3, #40	@ 0x28
80028f78:	e59f1068 	ldr	r1, [pc, #104]	@ 80028fe8 <uart_init+0xc0>
80028f7c:	e0821291 	umull	r1, r2, r1, r2
80028f80:	e1a025a2 	lsr	r2, r2, #11
80028f84:	e5832000 	str	r2, [r3]
80028f88:	e59f3054 	ldr	r3, [pc, #84]	@ 80028fe4 <uart_init+0xbc>
80028f8c:	e5933000 	ldr	r3, [r3]
80028f90:	e2833030 	add	r3, r3, #48	@ 0x30
80028f94:	e5933000 	ldr	r3, [r3]
80028f98:	e59f2044 	ldr	r2, [pc, #68]	@ 80028fe4 <uart_init+0xbc>
80028f9c:	e5922000 	ldr	r2, [r2]
80028fa0:	e2822030 	add	r2, r2, #48	@ 0x30
80028fa4:	e3833c03 	orr	r3, r3, #768	@ 0x300
80028fa8:	e3833001 	orr	r3, r3, #1
80028fac:	e5823000 	str	r3, [r2]
80028fb0:	e59f302c 	ldr	r3, [pc, #44]	@ 80028fe4 <uart_init+0xbc>
80028fb4:	e5933000 	ldr	r3, [r3]
80028fb8:	e283302c 	add	r3, r3, #44	@ 0x2c
80028fbc:	e5932000 	ldr	r2, [r3]
80028fc0:	e59f301c 	ldr	r3, [pc, #28]	@ 80028fe4 <uart_init+0xbc>
80028fc4:	e5933000 	ldr	r3, [r3]
80028fc8:	e283302c 	add	r3, r3, #44	@ 0x2c
80028fcc:	e3822010 	orr	r2, r2, #16
80028fd0:	e5832000 	str	r2, [r3]
80028fd4:	e1a00000 	nop			@ (mov r0, r0)
80028fd8:	e28bd000 	add	sp, fp, #0
80028fdc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
80028fe0:	e12fff1e 	bx	lr
80028fe4:	800b0138 	.word	0x800b0138
80028fe8:	1b4e81b5 	.word	0x1b4e81b5

80028fec <uart_enable_rx>:
80028fec:	e92d4800 	push	{fp, lr}
80028ff0:	e28db004 	add	fp, sp, #4
80028ff4:	e59f3020 	ldr	r3, [pc, #32]	@ 8002901c <uart_enable_rx+0x30>
80028ff8:	e5933000 	ldr	r3, [r3]
80028ffc:	e2833038 	add	r3, r3, #56	@ 0x38
80029000:	e3a02010 	mov	r2, #16
80029004:	e5832000 	str	r2, [r3]
80029008:	e59f1010 	ldr	r1, [pc, #16]	@ 80029020 <uart_enable_rx+0x34>
8002900c:	e3a0000c 	mov	r0, #12
80029010:	ebffff01 	bl	80028c1c <pic_enable>
80029014:	e1a00000 	nop			@ (mov r0, r0)
80029018:	e8bd8800 	pop	{fp, pc}
8002901c:	800b0138 	.word	0x800b0138
80029020:	800290c8 	.word	0x800290c8

80029024 <uartputc>:
80029024:	e92d4800 	push	{fp, lr}
80029028:	e28db004 	add	fp, sp, #4
8002902c:	e24dd008 	sub	sp, sp, #8
80029030:	e50b0008 	str	r0, [fp, #-8]
80029034:	ea000001 	b	80029040 <uartputc+0x1c>
80029038:	e3a0000a 	mov	r0, #10
8002903c:	ebffff9d 	bl	80028eb8 <micro_delay>
80029040:	e59f3030 	ldr	r3, [pc, #48]	@ 80029078 <uartputc+0x54>
80029044:	e5933000 	ldr	r3, [r3]
80029048:	e2833018 	add	r3, r3, #24
8002904c:	e5933000 	ldr	r3, [r3]
80029050:	e2033020 	and	r3, r3, #32
80029054:	e3530000 	cmp	r3, #0
80029058:	1afffff6 	bne	80029038 <uartputc+0x14>
8002905c:	e59f3014 	ldr	r3, [pc, #20]	@ 80029078 <uartputc+0x54>
80029060:	e5933000 	ldr	r3, [r3]
80029064:	e51b2008 	ldr	r2, [fp, #-8]
80029068:	e5832000 	str	r2, [r3]
8002906c:	e1a00000 	nop			@ (mov r0, r0)
80029070:	e24bd004 	sub	sp, fp, #4
80029074:	e8bd8800 	pop	{fp, pc}
80029078:	800b0138 	.word	0x800b0138

8002907c <uartgetc>:
8002907c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
80029080:	e28db000 	add	fp, sp, #0
80029084:	e59f3038 	ldr	r3, [pc, #56]	@ 800290c4 <uartgetc+0x48>
80029088:	e5933000 	ldr	r3, [r3]
8002908c:	e2833018 	add	r3, r3, #24
80029090:	e5933000 	ldr	r3, [r3]
80029094:	e2033010 	and	r3, r3, #16
80029098:	e3530000 	cmp	r3, #0
8002909c:	0a000001 	beq	800290a8 <uartgetc+0x2c>
800290a0:	e3e03000 	mvn	r3, #0
800290a4:	ea000002 	b	800290b4 <uartgetc+0x38>
800290a8:	e59f3014 	ldr	r3, [pc, #20]	@ 800290c4 <uartgetc+0x48>
800290ac:	e5933000 	ldr	r3, [r3]
800290b0:	e5933000 	ldr	r3, [r3]
800290b4:	e1a00003 	mov	r0, r3
800290b8:	e28bd000 	add	sp, fp, #0
800290bc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
800290c0:	e12fff1e 	bx	lr
800290c4:	800b0138 	.word	0x800b0138

800290c8 <isr_uart>:
800290c8:	e92d4800 	push	{fp, lr}
800290cc:	e28db004 	add	fp, sp, #4
800290d0:	e24dd008 	sub	sp, sp, #8
800290d4:	e50b0008 	str	r0, [fp, #-8]
800290d8:	e50b100c 	str	r1, [fp, #-12]
800290dc:	e59f303c 	ldr	r3, [pc, #60]	@ 80029120 <isr_uart+0x58>
800290e0:	e5933000 	ldr	r3, [r3]
800290e4:	e2833040 	add	r3, r3, #64	@ 0x40
800290e8:	e5933000 	ldr	r3, [r3]
800290ec:	e2033010 	and	r3, r3, #16
800290f0:	e3530000 	cmp	r3, #0
800290f4:	0a000001 	beq	80029100 <isr_uart+0x38>
800290f8:	e59f0024 	ldr	r0, [pc, #36]	@ 80029124 <isr_uart+0x5c>
800290fc:	ebffe2a2 	bl	80021b8c <consoleintr>
80029100:	e59f3018 	ldr	r3, [pc, #24]	@ 80029120 <isr_uart+0x58>
80029104:	e5933000 	ldr	r3, [r3]
80029108:	e2833044 	add	r3, r3, #68	@ 0x44
8002910c:	e3a02030 	mov	r2, #48	@ 0x30
80029110:	e5832000 	str	r2, [r3]
80029114:	e1a00000 	nop			@ (mov r0, r0)
80029118:	e24bd004 	sub	sp, fp, #4
8002911c:	e8bd8800 	pop	{fp, pc}
80029120:	800b0138 	.word	0x800b0138
80029124:	8002907c 	.word	0x8002907c

80029128 <__udivsi3>:
80029128:	e2512001 	subs	r2, r1, #1
8002912c:	012fff1e 	bxeq	lr
80029130:	3a000036 	bcc	80029210 <__udivsi3+0xe8>
80029134:	e1500001 	cmp	r0, r1
80029138:	9a000022 	bls	800291c8 <__udivsi3+0xa0>
8002913c:	e1110002 	tst	r1, r2
80029140:	0a000023 	beq	800291d4 <__udivsi3+0xac>
80029144:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
80029148:	01a01181 	lsleq	r1, r1, #3
8002914c:	03a03008 	moveq	r3, #8
80029150:	13a03001 	movne	r3, #1
80029154:	e3510201 	cmp	r1, #268435456	@ 0x10000000
80029158:	31510000 	cmpcc	r1, r0
8002915c:	31a01201 	lslcc	r1, r1, #4
80029160:	31a03203 	lslcc	r3, r3, #4
80029164:	3afffffa 	bcc	80029154 <__udivsi3+0x2c>
80029168:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
8002916c:	31510000 	cmpcc	r1, r0
80029170:	31a01081 	lslcc	r1, r1, #1
80029174:	31a03083 	lslcc	r3, r3, #1
80029178:	3afffffa 	bcc	80029168 <__udivsi3+0x40>
8002917c:	e3a02000 	mov	r2, #0
80029180:	e1500001 	cmp	r0, r1
80029184:	20400001 	subcs	r0, r0, r1
80029188:	21822003 	orrcs	r2, r2, r3
8002918c:	e15000a1 	cmp	r0, r1, lsr #1
80029190:	204000a1 	subcs	r0, r0, r1, lsr #1
80029194:	218220a3 	orrcs	r2, r2, r3, lsr #1
80029198:	e1500121 	cmp	r0, r1, lsr #2
8002919c:	20400121 	subcs	r0, r0, r1, lsr #2
800291a0:	21822123 	orrcs	r2, r2, r3, lsr #2
800291a4:	e15001a1 	cmp	r0, r1, lsr #3
800291a8:	204001a1 	subcs	r0, r0, r1, lsr #3
800291ac:	218221a3 	orrcs	r2, r2, r3, lsr #3
800291b0:	e3500000 	cmp	r0, #0
800291b4:	11b03223 	lsrsne	r3, r3, #4
800291b8:	11a01221 	lsrne	r1, r1, #4
800291bc:	1affffef 	bne	80029180 <__udivsi3+0x58>
800291c0:	e1a00002 	mov	r0, r2
800291c4:	e12fff1e 	bx	lr
800291c8:	03a00001 	moveq	r0, #1
800291cc:	13a00000 	movne	r0, #0
800291d0:	e12fff1e 	bx	lr
800291d4:	e3510801 	cmp	r1, #65536	@ 0x10000
800291d8:	21a01821 	lsrcs	r1, r1, #16
800291dc:	23a02010 	movcs	r2, #16
800291e0:	33a02000 	movcc	r2, #0
800291e4:	e3510c01 	cmp	r1, #256	@ 0x100
800291e8:	21a01421 	lsrcs	r1, r1, #8
800291ec:	22822008 	addcs	r2, r2, #8
800291f0:	e3510010 	cmp	r1, #16
800291f4:	21a01221 	lsrcs	r1, r1, #4
800291f8:	22822004 	addcs	r2, r2, #4
800291fc:	e3510004 	cmp	r1, #4
80029200:	82822003 	addhi	r2, r2, #3
80029204:	908220a1 	addls	r2, r2, r1, lsr #1
80029208:	e1a00230 	lsr	r0, r0, r2
8002920c:	e12fff1e 	bx	lr
80029210:	e3500000 	cmp	r0, #0
80029214:	13e00000 	mvnne	r0, #0
80029218:	ea000059 	b	80029384 <__aeabi_idiv0>

8002921c <__aeabi_uidivmod>:
8002921c:	e3510000 	cmp	r1, #0
80029220:	0afffffa 	beq	80029210 <__udivsi3+0xe8>
80029224:	e92d4003 	push	{r0, r1, lr}
80029228:	ebffffbe 	bl	80029128 <__udivsi3>
8002922c:	e8bd4006 	pop	{r1, r2, lr}
80029230:	e0030092 	mul	r3, r2, r0
80029234:	e0411003 	sub	r1, r1, r3
80029238:	e12fff1e 	bx	lr

8002923c <__divsi3>:
8002923c:	e3510000 	cmp	r1, #0
80029240:	0a000043 	beq	80029354 <.divsi3_skip_div0_test+0x110>

80029244 <.divsi3_skip_div0_test>:
80029244:	e020c001 	eor	ip, r0, r1
80029248:	42611000 	rsbmi	r1, r1, #0
8002924c:	e2512001 	subs	r2, r1, #1
80029250:	0a000027 	beq	800292f4 <.divsi3_skip_div0_test+0xb0>
80029254:	e1b03000 	movs	r3, r0
80029258:	42603000 	rsbmi	r3, r0, #0
8002925c:	e1530001 	cmp	r3, r1
80029260:	9a000026 	bls	80029300 <.divsi3_skip_div0_test+0xbc>
80029264:	e1110002 	tst	r1, r2
80029268:	0a000028 	beq	80029310 <.divsi3_skip_div0_test+0xcc>
8002926c:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
80029270:	01a01181 	lsleq	r1, r1, #3
80029274:	03a02008 	moveq	r2, #8
80029278:	13a02001 	movne	r2, #1
8002927c:	e3510201 	cmp	r1, #268435456	@ 0x10000000
80029280:	31510003 	cmpcc	r1, r3
80029284:	31a01201 	lslcc	r1, r1, #4
80029288:	31a02202 	lslcc	r2, r2, #4
8002928c:	3afffffa 	bcc	8002927c <.divsi3_skip_div0_test+0x38>
80029290:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
80029294:	31510003 	cmpcc	r1, r3
80029298:	31a01081 	lslcc	r1, r1, #1
8002929c:	31a02082 	lslcc	r2, r2, #1
800292a0:	3afffffa 	bcc	80029290 <.divsi3_skip_div0_test+0x4c>
800292a4:	e3a00000 	mov	r0, #0
800292a8:	e1530001 	cmp	r3, r1
800292ac:	20433001 	subcs	r3, r3, r1
800292b0:	21800002 	orrcs	r0, r0, r2
800292b4:	e15300a1 	cmp	r3, r1, lsr #1
800292b8:	204330a1 	subcs	r3, r3, r1, lsr #1
800292bc:	218000a2 	orrcs	r0, r0, r2, lsr #1
800292c0:	e1530121 	cmp	r3, r1, lsr #2
800292c4:	20433121 	subcs	r3, r3, r1, lsr #2
800292c8:	21800122 	orrcs	r0, r0, r2, lsr #2
800292cc:	e15301a1 	cmp	r3, r1, lsr #3
800292d0:	204331a1 	subcs	r3, r3, r1, lsr #3
800292d4:	218001a2 	orrcs	r0, r0, r2, lsr #3
800292d8:	e3530000 	cmp	r3, #0
800292dc:	11b02222 	lsrsne	r2, r2, #4
800292e0:	11a01221 	lsrne	r1, r1, #4
800292e4:	1affffef 	bne	800292a8 <.divsi3_skip_div0_test+0x64>
800292e8:	e35c0000 	cmp	ip, #0
800292ec:	42600000 	rsbmi	r0, r0, #0
800292f0:	e12fff1e 	bx	lr
800292f4:	e13c0000 	teq	ip, r0
800292f8:	42600000 	rsbmi	r0, r0, #0
800292fc:	e12fff1e 	bx	lr
80029300:	33a00000 	movcc	r0, #0
80029304:	01a00fcc 	asreq	r0, ip, #31
80029308:	03800001 	orreq	r0, r0, #1
8002930c:	e12fff1e 	bx	lr
80029310:	e3510801 	cmp	r1, #65536	@ 0x10000
80029314:	21a01821 	lsrcs	r1, r1, #16
80029318:	23a02010 	movcs	r2, #16
8002931c:	33a02000 	movcc	r2, #0
80029320:	e3510c01 	cmp	r1, #256	@ 0x100
80029324:	21a01421 	lsrcs	r1, r1, #8
80029328:	22822008 	addcs	r2, r2, #8
8002932c:	e3510010 	cmp	r1, #16
80029330:	21a01221 	lsrcs	r1, r1, #4
80029334:	22822004 	addcs	r2, r2, #4
80029338:	e3510004 	cmp	r1, #4
8002933c:	82822003 	addhi	r2, r2, #3
80029340:	908220a1 	addls	r2, r2, r1, lsr #1
80029344:	e35c0000 	cmp	ip, #0
80029348:	e1a00233 	lsr	r0, r3, r2
8002934c:	42600000 	rsbmi	r0, r0, #0
80029350:	e12fff1e 	bx	lr
80029354:	e3500000 	cmp	r0, #0
80029358:	c3e00102 	mvngt	r0, #-2147483648	@ 0x80000000
8002935c:	b3a00102 	movlt	r0, #-2147483648	@ 0x80000000
80029360:	ea000007 	b	80029384 <__aeabi_idiv0>

80029364 <__aeabi_idivmod>:
80029364:	e3510000 	cmp	r1, #0
80029368:	0afffff9 	beq	80029354 <.divsi3_skip_div0_test+0x110>
8002936c:	e92d4003 	push	{r0, r1, lr}
80029370:	ebffffb3 	bl	80029244 <.divsi3_skip_div0_test>
80029374:	e8bd4006 	pop	{r1, r2, lr}
80029378:	e0030092 	mul	r3, r2, r0
8002937c:	e0411003 	sub	r1, r1, r3
80029380:	e12fff1e 	bx	lr

80029384 <__aeabi_idiv0>:
80029384:	e12fff1e 	bx	lr
