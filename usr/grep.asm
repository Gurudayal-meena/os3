
_grep:     file format elf32-littlearm


Disassembly of section .text:

00000000 <grep>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd018 	sub	sp, sp, #24
       c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
      10:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
      14:	e3a03000 	mov	r3, #0
      18:	e50b3008 	str	r3, [fp, #-8]
      1c:	ea000037 	b	100 <grep+0x100>
      20:	e51b2008 	ldr	r2, [fp, #-8]
      24:	e51b3010 	ldr	r3, [fp, #-16]
      28:	e0823003 	add	r3, r2, r3
      2c:	e50b3008 	str	r3, [fp, #-8]
      30:	e59f3108 	ldr	r3, [pc, #264]	@ 140 <grep+0x140>
      34:	e50b300c 	str	r3, [fp, #-12]
      38:	ea000016 	b	98 <grep+0x98>
      3c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      40:	e3a02000 	mov	r2, #0
      44:	e5c32000 	strb	r2, [r3]
      48:	e51b100c 	ldr	r1, [fp, #-12]
      4c:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
      50:	eb000079 	bl	23c <match>
      54:	e1a03000 	mov	r3, r0
      58:	e3530000 	cmp	r3, #0
      5c:	0a00000a 	beq	8c <grep+0x8c>
      60:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      64:	e3a0200a 	mov	r2, #10
      68:	e5c32000 	strb	r2, [r3]
      6c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      70:	e2832001 	add	r2, r3, #1
      74:	e51b300c 	ldr	r3, [fp, #-12]
      78:	e0423003 	sub	r3, r2, r3
      7c:	e1a02003 	mov	r2, r3
      80:	e51b100c 	ldr	r1, [fp, #-12]
      84:	e3a00001 	mov	r0, #1
      88:	eb000282 	bl	a98 <write>
      8c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      90:	e2833001 	add	r3, r3, #1
      94:	e50b300c 	str	r3, [fp, #-12]
      98:	e3a0100a 	mov	r1, #10
      9c:	e51b000c 	ldr	r0, [fp, #-12]
      a0:	eb000235 	bl	97c <strchr>
      a4:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
      a8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      ac:	e3530000 	cmp	r3, #0
      b0:	1affffe1 	bne	3c <grep+0x3c>
      b4:	e51b300c 	ldr	r3, [fp, #-12]
      b8:	e59f2080 	ldr	r2, [pc, #128]	@ 140 <grep+0x140>
      bc:	e1530002 	cmp	r3, r2
      c0:	1a000001 	bne	cc <grep+0xcc>
      c4:	e3a03000 	mov	r3, #0
      c8:	e50b3008 	str	r3, [fp, #-8]
      cc:	e51b3008 	ldr	r3, [fp, #-8]
      d0:	e3530000 	cmp	r3, #0
      d4:	da000009 	ble	100 <grep+0x100>
      d8:	e51b300c 	ldr	r3, [fp, #-12]
      dc:	e59f205c 	ldr	r2, [pc, #92]	@ 140 <grep+0x140>
      e0:	e0433002 	sub	r3, r3, r2
      e4:	e51b2008 	ldr	r2, [fp, #-8]
      e8:	e0423003 	sub	r3, r2, r3
      ec:	e50b3008 	str	r3, [fp, #-8]
      f0:	e51b2008 	ldr	r2, [fp, #-8]
      f4:	e51b100c 	ldr	r1, [fp, #-12]
      f8:	e59f0040 	ldr	r0, [pc, #64]	@ 140 <grep+0x140>
      fc:	eb0001d5 	bl	858 <memmove>
     100:	e51b3008 	ldr	r3, [fp, #-8]
     104:	e59f2034 	ldr	r2, [pc, #52]	@ 140 <grep+0x140>
     108:	e0831002 	add	r1, r3, r2
     10c:	e51b3008 	ldr	r3, [fp, #-8]
     110:	e2633b01 	rsb	r3, r3, #1024	@ 0x400
     114:	e1a02003 	mov	r2, r3
     118:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
     11c:	eb000254 	bl	a74 <read>
     120:	e50b0010 	str	r0, [fp, #-16]
     124:	e51b3010 	ldr	r3, [fp, #-16]
     128:	e3530000 	cmp	r3, #0
     12c:	caffffbb 	bgt	20 <grep+0x20>
     130:	e1a00000 	nop			@ (mov r0, r0)
     134:	e1a00000 	nop			@ (mov r0, r0)
     138:	e24bd004 	sub	sp, fp, #4
     13c:	e8bd8800 	pop	{fp, pc}
     140:	000015e8 	.word	0x000015e8

00000144 <main>:
     144:	e92d4800 	push	{fp, lr}
     148:	e28db004 	add	fp, sp, #4
     14c:	e24dd018 	sub	sp, sp, #24
     150:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     154:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     158:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     15c:	e3530001 	cmp	r3, #1
     160:	ca000003 	bgt	174 <main+0x30>
     164:	e59f10c8 	ldr	r1, [pc, #200]	@ 234 <main+0xf0>
     168:	e3a00002 	mov	r0, #2
     16c:	eb000359 	bl	ed8 <printf>
     170:	eb000224 	bl	a08 <exit>
     174:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     178:	e5933004 	ldr	r3, [r3, #4]
     17c:	e50b300c 	str	r3, [fp, #-12]
     180:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     184:	e3530002 	cmp	r3, #2
     188:	ca000003 	bgt	19c <main+0x58>
     18c:	e3a01000 	mov	r1, #0
     190:	e51b000c 	ldr	r0, [fp, #-12]
     194:	ebffff99 	bl	0 <grep>
     198:	eb00021a 	bl	a08 <exit>
     19c:	e3a03002 	mov	r3, #2
     1a0:	e50b3008 	str	r3, [fp, #-8]
     1a4:	ea00001d 	b	220 <main+0xdc>
     1a8:	e51b3008 	ldr	r3, [fp, #-8]
     1ac:	e1a03103 	lsl	r3, r3, #2
     1b0:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     1b4:	e0823003 	add	r3, r2, r3
     1b8:	e5933000 	ldr	r3, [r3]
     1bc:	e3a01000 	mov	r1, #0
     1c0:	e1a00003 	mov	r0, r3
     1c4:	eb000257 	bl	b28 <open>
     1c8:	e50b0010 	str	r0, [fp, #-16]
     1cc:	e51b3010 	ldr	r3, [fp, #-16]
     1d0:	e3530000 	cmp	r3, #0
     1d4:	aa000009 	bge	200 <main+0xbc>
     1d8:	e51b3008 	ldr	r3, [fp, #-8]
     1dc:	e1a03103 	lsl	r3, r3, #2
     1e0:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     1e4:	e0823003 	add	r3, r2, r3
     1e8:	e5933000 	ldr	r3, [r3]
     1ec:	e1a02003 	mov	r2, r3
     1f0:	e59f1040 	ldr	r1, [pc, #64]	@ 238 <main+0xf4>
     1f4:	e3a00001 	mov	r0, #1
     1f8:	eb000336 	bl	ed8 <printf>
     1fc:	eb000201 	bl	a08 <exit>
     200:	e51b1010 	ldr	r1, [fp, #-16]
     204:	e51b000c 	ldr	r0, [fp, #-12]
     208:	ebffff7c 	bl	0 <grep>
     20c:	e51b0010 	ldr	r0, [fp, #-16]
     210:	eb000229 	bl	abc <close>
     214:	e51b3008 	ldr	r3, [fp, #-8]
     218:	e2833001 	add	r3, r3, #1
     21c:	e50b3008 	str	r3, [fp, #-8]
     220:	e51b2008 	ldr	r2, [fp, #-8]
     224:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     228:	e1520003 	cmp	r2, r3
     22c:	baffffdd 	blt	1a8 <main+0x64>
     230:	eb0001f4 	bl	a08 <exit>
     234:	00001594 	.word	0x00001594
     238:	000015b4 	.word	0x000015b4

0000023c <match>:
     23c:	e92d4800 	push	{fp, lr}
     240:	e28db004 	add	fp, sp, #4
     244:	e24dd008 	sub	sp, sp, #8
     248:	e50b0008 	str	r0, [fp, #-8]
     24c:	e50b100c 	str	r1, [fp, #-12]
     250:	e51b3008 	ldr	r3, [fp, #-8]
     254:	e5d33000 	ldrb	r3, [r3]
     258:	e353005e 	cmp	r3, #94	@ 0x5e
     25c:	1a000006 	bne	27c <match+0x40>
     260:	e51b3008 	ldr	r3, [fp, #-8]
     264:	e2833001 	add	r3, r3, #1
     268:	e51b100c 	ldr	r1, [fp, #-12]
     26c:	e1a00003 	mov	r0, r3
     270:	eb000013 	bl	2c4 <matchhere>
     274:	e1a03000 	mov	r3, r0
     278:	ea00000e 	b	2b8 <match+0x7c>
     27c:	e51b100c 	ldr	r1, [fp, #-12]
     280:	e51b0008 	ldr	r0, [fp, #-8]
     284:	eb00000e 	bl	2c4 <matchhere>
     288:	e1a03000 	mov	r3, r0
     28c:	e3530000 	cmp	r3, #0
     290:	0a000001 	beq	29c <match+0x60>
     294:	e3a03001 	mov	r3, #1
     298:	ea000006 	b	2b8 <match+0x7c>
     29c:	e51b300c 	ldr	r3, [fp, #-12]
     2a0:	e2832001 	add	r2, r3, #1
     2a4:	e50b200c 	str	r2, [fp, #-12]
     2a8:	e5d33000 	ldrb	r3, [r3]
     2ac:	e3530000 	cmp	r3, #0
     2b0:	1afffff1 	bne	27c <match+0x40>
     2b4:	e3a03000 	mov	r3, #0
     2b8:	e1a00003 	mov	r0, r3
     2bc:	e24bd004 	sub	sp, fp, #4
     2c0:	e8bd8800 	pop	{fp, pc}

000002c4 <matchhere>:
     2c4:	e92d4800 	push	{fp, lr}
     2c8:	e28db004 	add	fp, sp, #4
     2cc:	e24dd008 	sub	sp, sp, #8
     2d0:	e50b0008 	str	r0, [fp, #-8]
     2d4:	e50b100c 	str	r1, [fp, #-12]
     2d8:	e51b3008 	ldr	r3, [fp, #-8]
     2dc:	e5d33000 	ldrb	r3, [r3]
     2e0:	e3530000 	cmp	r3, #0
     2e4:	1a000001 	bne	2f0 <matchhere+0x2c>
     2e8:	e3a03001 	mov	r3, #1
     2ec:	ea000036 	b	3cc <matchhere+0x108>
     2f0:	e51b3008 	ldr	r3, [fp, #-8]
     2f4:	e2833001 	add	r3, r3, #1
     2f8:	e5d33000 	ldrb	r3, [r3]
     2fc:	e353002a 	cmp	r3, #42	@ 0x2a
     300:	1a000009 	bne	32c <matchhere+0x68>
     304:	e51b3008 	ldr	r3, [fp, #-8]
     308:	e5d33000 	ldrb	r3, [r3]
     30c:	e1a00003 	mov	r0, r3
     310:	e51b3008 	ldr	r3, [fp, #-8]
     314:	e2833002 	add	r3, r3, #2
     318:	e51b200c 	ldr	r2, [fp, #-12]
     31c:	e1a01003 	mov	r1, r3
     320:	eb00002c 	bl	3d8 <matchstar>
     324:	e1a03000 	mov	r3, r0
     328:	ea000027 	b	3cc <matchhere+0x108>
     32c:	e51b3008 	ldr	r3, [fp, #-8]
     330:	e5d33000 	ldrb	r3, [r3]
     334:	e3530024 	cmp	r3, #36	@ 0x24
     338:	1a00000b 	bne	36c <matchhere+0xa8>
     33c:	e51b3008 	ldr	r3, [fp, #-8]
     340:	e2833001 	add	r3, r3, #1
     344:	e5d33000 	ldrb	r3, [r3]
     348:	e3530000 	cmp	r3, #0
     34c:	1a000006 	bne	36c <matchhere+0xa8>
     350:	e51b300c 	ldr	r3, [fp, #-12]
     354:	e5d33000 	ldrb	r3, [r3]
     358:	e3530000 	cmp	r3, #0
     35c:	03a03001 	moveq	r3, #1
     360:	13a03000 	movne	r3, #0
     364:	e6ef3073 	uxtb	r3, r3
     368:	ea000017 	b	3cc <matchhere+0x108>
     36c:	e51b300c 	ldr	r3, [fp, #-12]
     370:	e5d33000 	ldrb	r3, [r3]
     374:	e3530000 	cmp	r3, #0
     378:	0a000012 	beq	3c8 <matchhere+0x104>
     37c:	e51b3008 	ldr	r3, [fp, #-8]
     380:	e5d33000 	ldrb	r3, [r3]
     384:	e353002e 	cmp	r3, #46	@ 0x2e
     388:	0a000005 	beq	3a4 <matchhere+0xe0>
     38c:	e51b3008 	ldr	r3, [fp, #-8]
     390:	e5d32000 	ldrb	r2, [r3]
     394:	e51b300c 	ldr	r3, [fp, #-12]
     398:	e5d33000 	ldrb	r3, [r3]
     39c:	e1520003 	cmp	r2, r3
     3a0:	1a000008 	bne	3c8 <matchhere+0x104>
     3a4:	e51b3008 	ldr	r3, [fp, #-8]
     3a8:	e2832001 	add	r2, r3, #1
     3ac:	e51b300c 	ldr	r3, [fp, #-12]
     3b0:	e2833001 	add	r3, r3, #1
     3b4:	e1a01003 	mov	r1, r3
     3b8:	e1a00002 	mov	r0, r2
     3bc:	ebffffc0 	bl	2c4 <matchhere>
     3c0:	e1a03000 	mov	r3, r0
     3c4:	ea000000 	b	3cc <matchhere+0x108>
     3c8:	e3a03000 	mov	r3, #0
     3cc:	e1a00003 	mov	r0, r3
     3d0:	e24bd004 	sub	sp, fp, #4
     3d4:	e8bd8800 	pop	{fp, pc}

000003d8 <matchstar>:
     3d8:	e92d4800 	push	{fp, lr}
     3dc:	e28db004 	add	fp, sp, #4
     3e0:	e24dd010 	sub	sp, sp, #16
     3e4:	e50b0008 	str	r0, [fp, #-8]
     3e8:	e50b100c 	str	r1, [fp, #-12]
     3ec:	e50b2010 	str	r2, [fp, #-16]
     3f0:	e51b1010 	ldr	r1, [fp, #-16]
     3f4:	e51b000c 	ldr	r0, [fp, #-12]
     3f8:	ebffffb1 	bl	2c4 <matchhere>
     3fc:	e1a03000 	mov	r3, r0
     400:	e3530000 	cmp	r3, #0
     404:	0a000001 	beq	410 <matchstar+0x38>
     408:	e3a03001 	mov	r3, #1
     40c:	ea00000f 	b	450 <matchstar+0x78>
     410:	e51b3010 	ldr	r3, [fp, #-16]
     414:	e5d33000 	ldrb	r3, [r3]
     418:	e3530000 	cmp	r3, #0
     41c:	0a00000a 	beq	44c <matchstar+0x74>
     420:	e51b3010 	ldr	r3, [fp, #-16]
     424:	e2832001 	add	r2, r3, #1
     428:	e50b2010 	str	r2, [fp, #-16]
     42c:	e5d33000 	ldrb	r3, [r3]
     430:	e1a02003 	mov	r2, r3
     434:	e51b3008 	ldr	r3, [fp, #-8]
     438:	e1530002 	cmp	r3, r2
     43c:	0affffeb 	beq	3f0 <matchstar+0x18>
     440:	e51b3008 	ldr	r3, [fp, #-8]
     444:	e353002e 	cmp	r3, #46	@ 0x2e
     448:	0affffe8 	beq	3f0 <matchstar+0x18>
     44c:	e3a03000 	mov	r3, #0
     450:	e1a00003 	mov	r0, r3
     454:	e24bd004 	sub	sp, fp, #4
     458:	e8bd8800 	pop	{fp, pc}

0000045c <strcpy>:
     45c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     460:	e28db000 	add	fp, sp, #0
     464:	e24dd014 	sub	sp, sp, #20
     468:	e50b0010 	str	r0, [fp, #-16]
     46c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     470:	e51b3010 	ldr	r3, [fp, #-16]
     474:	e50b3008 	str	r3, [fp, #-8]
     478:	e1a00000 	nop			@ (mov r0, r0)
     47c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     480:	e2823001 	add	r3, r2, #1
     484:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     488:	e51b3010 	ldr	r3, [fp, #-16]
     48c:	e2831001 	add	r1, r3, #1
     490:	e50b1010 	str	r1, [fp, #-16]
     494:	e5d22000 	ldrb	r2, [r2]
     498:	e5c32000 	strb	r2, [r3]
     49c:	e5d33000 	ldrb	r3, [r3]
     4a0:	e3530000 	cmp	r3, #0
     4a4:	1afffff4 	bne	47c <strcpy+0x20>
     4a8:	e51b3008 	ldr	r3, [fp, #-8]
     4ac:	e1a00003 	mov	r0, r3
     4b0:	e28bd000 	add	sp, fp, #0
     4b4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     4b8:	e12fff1e 	bx	lr

000004bc <strcmp>:
     4bc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4c0:	e28db000 	add	fp, sp, #0
     4c4:	e24dd00c 	sub	sp, sp, #12
     4c8:	e50b0008 	str	r0, [fp, #-8]
     4cc:	e50b100c 	str	r1, [fp, #-12]
     4d0:	ea000005 	b	4ec <strcmp+0x30>
     4d4:	e51b3008 	ldr	r3, [fp, #-8]
     4d8:	e2833001 	add	r3, r3, #1
     4dc:	e50b3008 	str	r3, [fp, #-8]
     4e0:	e51b300c 	ldr	r3, [fp, #-12]
     4e4:	e2833001 	add	r3, r3, #1
     4e8:	e50b300c 	str	r3, [fp, #-12]
     4ec:	e51b3008 	ldr	r3, [fp, #-8]
     4f0:	e5d33000 	ldrb	r3, [r3]
     4f4:	e3530000 	cmp	r3, #0
     4f8:	0a000005 	beq	514 <strcmp+0x58>
     4fc:	e51b3008 	ldr	r3, [fp, #-8]
     500:	e5d32000 	ldrb	r2, [r3]
     504:	e51b300c 	ldr	r3, [fp, #-12]
     508:	e5d33000 	ldrb	r3, [r3]
     50c:	e1520003 	cmp	r2, r3
     510:	0affffef 	beq	4d4 <strcmp+0x18>
     514:	e51b3008 	ldr	r3, [fp, #-8]
     518:	e5d33000 	ldrb	r3, [r3]
     51c:	e1a02003 	mov	r2, r3
     520:	e51b300c 	ldr	r3, [fp, #-12]
     524:	e5d33000 	ldrb	r3, [r3]
     528:	e0423003 	sub	r3, r2, r3
     52c:	e1a00003 	mov	r0, r3
     530:	e28bd000 	add	sp, fp, #0
     534:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     538:	e12fff1e 	bx	lr

0000053c <strlen>:
     53c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     540:	e28db000 	add	fp, sp, #0
     544:	e24dd014 	sub	sp, sp, #20
     548:	e50b0010 	str	r0, [fp, #-16]
     54c:	e3a03000 	mov	r3, #0
     550:	e50b3008 	str	r3, [fp, #-8]
     554:	ea000002 	b	564 <strlen+0x28>
     558:	e51b3008 	ldr	r3, [fp, #-8]
     55c:	e2833001 	add	r3, r3, #1
     560:	e50b3008 	str	r3, [fp, #-8]
     564:	e51b3008 	ldr	r3, [fp, #-8]
     568:	e51b2010 	ldr	r2, [fp, #-16]
     56c:	e0823003 	add	r3, r2, r3
     570:	e5d33000 	ldrb	r3, [r3]
     574:	e3530000 	cmp	r3, #0
     578:	1afffff6 	bne	558 <strlen+0x1c>
     57c:	e51b3008 	ldr	r3, [fp, #-8]
     580:	e1a00003 	mov	r0, r3
     584:	e28bd000 	add	sp, fp, #0
     588:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     58c:	e12fff1e 	bx	lr

00000590 <memset>:
     590:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     594:	e28db000 	add	fp, sp, #0
     598:	e24dd024 	sub	sp, sp, #36	@ 0x24
     59c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     5a0:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     5a4:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     5a8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     5ac:	e50b3008 	str	r3, [fp, #-8]
     5b0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     5b4:	e54b300d 	strb	r3, [fp, #-13]
     5b8:	e55b200d 	ldrb	r2, [fp, #-13]
     5bc:	e1a03002 	mov	r3, r2
     5c0:	e1a03403 	lsl	r3, r3, #8
     5c4:	e0833002 	add	r3, r3, r2
     5c8:	e1a03803 	lsl	r3, r3, #16
     5cc:	e1a02003 	mov	r2, r3
     5d0:	e55b300d 	ldrb	r3, [fp, #-13]
     5d4:	e1a03403 	lsl	r3, r3, #8
     5d8:	e1822003 	orr	r2, r2, r3
     5dc:	e55b300d 	ldrb	r3, [fp, #-13]
     5e0:	e1823003 	orr	r3, r2, r3
     5e4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     5e8:	ea000008 	b	610 <memset+0x80>
     5ec:	e51b3008 	ldr	r3, [fp, #-8]
     5f0:	e55b200d 	ldrb	r2, [fp, #-13]
     5f4:	e5c32000 	strb	r2, [r3]
     5f8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     5fc:	e2433001 	sub	r3, r3, #1
     600:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     604:	e51b3008 	ldr	r3, [fp, #-8]
     608:	e2833001 	add	r3, r3, #1
     60c:	e50b3008 	str	r3, [fp, #-8]
     610:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     614:	e3530000 	cmp	r3, #0
     618:	0a000003 	beq	62c <memset+0x9c>
     61c:	e51b3008 	ldr	r3, [fp, #-8]
     620:	e2033003 	and	r3, r3, #3
     624:	e3530000 	cmp	r3, #0
     628:	1affffef 	bne	5ec <memset+0x5c>
     62c:	e51b3008 	ldr	r3, [fp, #-8]
     630:	e50b300c 	str	r3, [fp, #-12]
     634:	ea000008 	b	65c <memset+0xcc>
     638:	e51b300c 	ldr	r3, [fp, #-12]
     63c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     640:	e5832000 	str	r2, [r3]
     644:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     648:	e2433004 	sub	r3, r3, #4
     64c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     650:	e51b300c 	ldr	r3, [fp, #-12]
     654:	e2833004 	add	r3, r3, #4
     658:	e50b300c 	str	r3, [fp, #-12]
     65c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     660:	e3530003 	cmp	r3, #3
     664:	8afffff3 	bhi	638 <memset+0xa8>
     668:	e51b300c 	ldr	r3, [fp, #-12]
     66c:	e50b3008 	str	r3, [fp, #-8]
     670:	ea000008 	b	698 <memset+0x108>
     674:	e51b3008 	ldr	r3, [fp, #-8]
     678:	e55b200d 	ldrb	r2, [fp, #-13]
     67c:	e5c32000 	strb	r2, [r3]
     680:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     684:	e2433001 	sub	r3, r3, #1
     688:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     68c:	e51b3008 	ldr	r3, [fp, #-8]
     690:	e2833001 	add	r3, r3, #1
     694:	e50b3008 	str	r3, [fp, #-8]
     698:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     69c:	e3530000 	cmp	r3, #0
     6a0:	1afffff3 	bne	674 <memset+0xe4>
     6a4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     6a8:	e1a00003 	mov	r0, r3
     6ac:	e28bd000 	add	sp, fp, #0
     6b0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     6b4:	e12fff1e 	bx	lr

000006b8 <gets>:
     6b8:	e92d4800 	push	{fp, lr}
     6bc:	e28db004 	add	fp, sp, #4
     6c0:	e24dd018 	sub	sp, sp, #24
     6c4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     6c8:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     6cc:	e3a03000 	mov	r3, #0
     6d0:	e50b3008 	str	r3, [fp, #-8]
     6d4:	ea000016 	b	734 <gets+0x7c>
     6d8:	e24b300d 	sub	r3, fp, #13
     6dc:	e3a02001 	mov	r2, #1
     6e0:	e1a01003 	mov	r1, r3
     6e4:	e3a00000 	mov	r0, #0
     6e8:	eb0000e1 	bl	a74 <read>
     6ec:	e50b000c 	str	r0, [fp, #-12]
     6f0:	e51b300c 	ldr	r3, [fp, #-12]
     6f4:	e3530000 	cmp	r3, #0
     6f8:	da000013 	ble	74c <gets+0x94>
     6fc:	e51b3008 	ldr	r3, [fp, #-8]
     700:	e2832001 	add	r2, r3, #1
     704:	e50b2008 	str	r2, [fp, #-8]
     708:	e1a02003 	mov	r2, r3
     70c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     710:	e0833002 	add	r3, r3, r2
     714:	e55b200d 	ldrb	r2, [fp, #-13]
     718:	e5c32000 	strb	r2, [r3]
     71c:	e55b300d 	ldrb	r3, [fp, #-13]
     720:	e353000a 	cmp	r3, #10
     724:	0a000009 	beq	750 <gets+0x98>
     728:	e55b300d 	ldrb	r3, [fp, #-13]
     72c:	e353000d 	cmp	r3, #13
     730:	0a000006 	beq	750 <gets+0x98>
     734:	e51b3008 	ldr	r3, [fp, #-8]
     738:	e2833001 	add	r3, r3, #1
     73c:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     740:	e1520003 	cmp	r2, r3
     744:	caffffe3 	bgt	6d8 <gets+0x20>
     748:	ea000000 	b	750 <gets+0x98>
     74c:	e1a00000 	nop			@ (mov r0, r0)
     750:	e51b3008 	ldr	r3, [fp, #-8]
     754:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     758:	e0823003 	add	r3, r2, r3
     75c:	e3a02000 	mov	r2, #0
     760:	e5c32000 	strb	r2, [r3]
     764:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     768:	e1a00003 	mov	r0, r3
     76c:	e24bd004 	sub	sp, fp, #4
     770:	e8bd8800 	pop	{fp, pc}

00000774 <stat>:
     774:	e92d4800 	push	{fp, lr}
     778:	e28db004 	add	fp, sp, #4
     77c:	e24dd010 	sub	sp, sp, #16
     780:	e50b0010 	str	r0, [fp, #-16]
     784:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     788:	e3a01000 	mov	r1, #0
     78c:	e51b0010 	ldr	r0, [fp, #-16]
     790:	eb0000e4 	bl	b28 <open>
     794:	e50b0008 	str	r0, [fp, #-8]
     798:	e51b3008 	ldr	r3, [fp, #-8]
     79c:	e3530000 	cmp	r3, #0
     7a0:	aa000001 	bge	7ac <stat+0x38>
     7a4:	e3e03000 	mvn	r3, #0
     7a8:	ea000006 	b	7c8 <stat+0x54>
     7ac:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     7b0:	e51b0008 	ldr	r0, [fp, #-8]
     7b4:	eb0000f6 	bl	b94 <fstat>
     7b8:	e50b000c 	str	r0, [fp, #-12]
     7bc:	e51b0008 	ldr	r0, [fp, #-8]
     7c0:	eb0000bd 	bl	abc <close>
     7c4:	e51b300c 	ldr	r3, [fp, #-12]
     7c8:	e1a00003 	mov	r0, r3
     7cc:	e24bd004 	sub	sp, fp, #4
     7d0:	e8bd8800 	pop	{fp, pc}

000007d4 <atoi>:
     7d4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     7d8:	e28db000 	add	fp, sp, #0
     7dc:	e24dd014 	sub	sp, sp, #20
     7e0:	e50b0010 	str	r0, [fp, #-16]
     7e4:	e3a03000 	mov	r3, #0
     7e8:	e50b3008 	str	r3, [fp, #-8]
     7ec:	ea00000c 	b	824 <atoi+0x50>
     7f0:	e51b2008 	ldr	r2, [fp, #-8]
     7f4:	e1a03002 	mov	r3, r2
     7f8:	e1a03103 	lsl	r3, r3, #2
     7fc:	e0833002 	add	r3, r3, r2
     800:	e1a03083 	lsl	r3, r3, #1
     804:	e1a01003 	mov	r1, r3
     808:	e51b3010 	ldr	r3, [fp, #-16]
     80c:	e2832001 	add	r2, r3, #1
     810:	e50b2010 	str	r2, [fp, #-16]
     814:	e5d33000 	ldrb	r3, [r3]
     818:	e0813003 	add	r3, r1, r3
     81c:	e2433030 	sub	r3, r3, #48	@ 0x30
     820:	e50b3008 	str	r3, [fp, #-8]
     824:	e51b3010 	ldr	r3, [fp, #-16]
     828:	e5d33000 	ldrb	r3, [r3]
     82c:	e353002f 	cmp	r3, #47	@ 0x2f
     830:	9a000003 	bls	844 <atoi+0x70>
     834:	e51b3010 	ldr	r3, [fp, #-16]
     838:	e5d33000 	ldrb	r3, [r3]
     83c:	e3530039 	cmp	r3, #57	@ 0x39
     840:	9affffea 	bls	7f0 <atoi+0x1c>
     844:	e51b3008 	ldr	r3, [fp, #-8]
     848:	e1a00003 	mov	r0, r3
     84c:	e28bd000 	add	sp, fp, #0
     850:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     854:	e12fff1e 	bx	lr

00000858 <memmove>:
     858:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     85c:	e28db000 	add	fp, sp, #0
     860:	e24dd01c 	sub	sp, sp, #28
     864:	e50b0010 	str	r0, [fp, #-16]
     868:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     86c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     870:	e51b3010 	ldr	r3, [fp, #-16]
     874:	e50b3008 	str	r3, [fp, #-8]
     878:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     87c:	e50b300c 	str	r3, [fp, #-12]
     880:	ea000007 	b	8a4 <memmove+0x4c>
     884:	e51b200c 	ldr	r2, [fp, #-12]
     888:	e2823001 	add	r3, r2, #1
     88c:	e50b300c 	str	r3, [fp, #-12]
     890:	e51b3008 	ldr	r3, [fp, #-8]
     894:	e2831001 	add	r1, r3, #1
     898:	e50b1008 	str	r1, [fp, #-8]
     89c:	e5d22000 	ldrb	r2, [r2]
     8a0:	e5c32000 	strb	r2, [r3]
     8a4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     8a8:	e2432001 	sub	r2, r3, #1
     8ac:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     8b0:	e3530000 	cmp	r3, #0
     8b4:	cafffff2 	bgt	884 <memmove+0x2c>
     8b8:	e51b3010 	ldr	r3, [fp, #-16]
     8bc:	e1a00003 	mov	r0, r3
     8c0:	e28bd000 	add	sp, fp, #0
     8c4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     8c8:	e12fff1e 	bx	lr

000008cc <strncmp>:
     8cc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     8d0:	e28db000 	add	fp, sp, #0
     8d4:	e24dd014 	sub	sp, sp, #20
     8d8:	e50b0008 	str	r0, [fp, #-8]
     8dc:	e50b100c 	str	r1, [fp, #-12]
     8e0:	e50b2010 	str	r2, [fp, #-16]
     8e4:	ea000008 	b	90c <strncmp+0x40>
     8e8:	e51b3010 	ldr	r3, [fp, #-16]
     8ec:	e2433001 	sub	r3, r3, #1
     8f0:	e50b3010 	str	r3, [fp, #-16]
     8f4:	e51b3008 	ldr	r3, [fp, #-8]
     8f8:	e2833001 	add	r3, r3, #1
     8fc:	e50b3008 	str	r3, [fp, #-8]
     900:	e51b300c 	ldr	r3, [fp, #-12]
     904:	e2833001 	add	r3, r3, #1
     908:	e50b300c 	str	r3, [fp, #-12]
     90c:	e51b3010 	ldr	r3, [fp, #-16]
     910:	e3530000 	cmp	r3, #0
     914:	0a000009 	beq	940 <strncmp+0x74>
     918:	e51b3008 	ldr	r3, [fp, #-8]
     91c:	e5d33000 	ldrb	r3, [r3]
     920:	e3530000 	cmp	r3, #0
     924:	0a000005 	beq	940 <strncmp+0x74>
     928:	e51b3008 	ldr	r3, [fp, #-8]
     92c:	e5d32000 	ldrb	r2, [r3]
     930:	e51b300c 	ldr	r3, [fp, #-12]
     934:	e5d33000 	ldrb	r3, [r3]
     938:	e1520003 	cmp	r2, r3
     93c:	0affffe9 	beq	8e8 <strncmp+0x1c>
     940:	e51b3010 	ldr	r3, [fp, #-16]
     944:	e3530000 	cmp	r3, #0
     948:	1a000001 	bne	954 <strncmp+0x88>
     94c:	e3a03000 	mov	r3, #0
     950:	ea000005 	b	96c <strncmp+0xa0>
     954:	e51b3008 	ldr	r3, [fp, #-8]
     958:	e5d33000 	ldrb	r3, [r3]
     95c:	e1a02003 	mov	r2, r3
     960:	e51b300c 	ldr	r3, [fp, #-12]
     964:	e5d33000 	ldrb	r3, [r3]
     968:	e0423003 	sub	r3, r2, r3
     96c:	e1a00003 	mov	r0, r3
     970:	e28bd000 	add	sp, fp, #0
     974:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     978:	e12fff1e 	bx	lr

0000097c <strchr>:
     97c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     980:	e28db000 	add	fp, sp, #0
     984:	e24dd00c 	sub	sp, sp, #12
     988:	e50b0008 	str	r0, [fp, #-8]
     98c:	e1a03001 	mov	r3, r1
     990:	e54b3009 	strb	r3, [fp, #-9]
     994:	ea000009 	b	9c0 <strchr+0x44>
     998:	e51b3008 	ldr	r3, [fp, #-8]
     99c:	e5d33000 	ldrb	r3, [r3]
     9a0:	e55b2009 	ldrb	r2, [fp, #-9]
     9a4:	e1520003 	cmp	r2, r3
     9a8:	1a000001 	bne	9b4 <strchr+0x38>
     9ac:	e51b3008 	ldr	r3, [fp, #-8]
     9b0:	ea000007 	b	9d4 <strchr+0x58>
     9b4:	e51b3008 	ldr	r3, [fp, #-8]
     9b8:	e2833001 	add	r3, r3, #1
     9bc:	e50b3008 	str	r3, [fp, #-8]
     9c0:	e51b3008 	ldr	r3, [fp, #-8]
     9c4:	e5d33000 	ldrb	r3, [r3]
     9c8:	e3530000 	cmp	r3, #0
     9cc:	1afffff1 	bne	998 <strchr+0x1c>
     9d0:	e3a03000 	mov	r3, #0
     9d4:	e1a00003 	mov	r0, r3
     9d8:	e28bd000 	add	sp, fp, #0
     9dc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     9e0:	e12fff1e 	bx	lr

000009e4 <fork>:
     9e4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9e8:	e1a04003 	mov	r4, r3
     9ec:	e1a03002 	mov	r3, r2
     9f0:	e1a02001 	mov	r2, r1
     9f4:	e1a01000 	mov	r1, r0
     9f8:	e3a00001 	mov	r0, #1
     9fc:	ef000000 	svc	0x00000000
     a00:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a04:	e12fff1e 	bx	lr

00000a08 <exit>:
     a08:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a0c:	e1a04003 	mov	r4, r3
     a10:	e1a03002 	mov	r3, r2
     a14:	e1a02001 	mov	r2, r1
     a18:	e1a01000 	mov	r1, r0
     a1c:	e3a00002 	mov	r0, #2
     a20:	ef000000 	svc	0x00000000
     a24:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a28:	e12fff1e 	bx	lr

00000a2c <wait>:
     a2c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a30:	e1a04003 	mov	r4, r3
     a34:	e1a03002 	mov	r3, r2
     a38:	e1a02001 	mov	r2, r1
     a3c:	e1a01000 	mov	r1, r0
     a40:	e3a00003 	mov	r0, #3
     a44:	ef000000 	svc	0x00000000
     a48:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a4c:	e12fff1e 	bx	lr

00000a50 <pipe>:
     a50:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a54:	e1a04003 	mov	r4, r3
     a58:	e1a03002 	mov	r3, r2
     a5c:	e1a02001 	mov	r2, r1
     a60:	e1a01000 	mov	r1, r0
     a64:	e3a00004 	mov	r0, #4
     a68:	ef000000 	svc	0x00000000
     a6c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a70:	e12fff1e 	bx	lr

00000a74 <read>:
     a74:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a78:	e1a04003 	mov	r4, r3
     a7c:	e1a03002 	mov	r3, r2
     a80:	e1a02001 	mov	r2, r1
     a84:	e1a01000 	mov	r1, r0
     a88:	e3a00005 	mov	r0, #5
     a8c:	ef000000 	svc	0x00000000
     a90:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a94:	e12fff1e 	bx	lr

00000a98 <write>:
     a98:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a9c:	e1a04003 	mov	r4, r3
     aa0:	e1a03002 	mov	r3, r2
     aa4:	e1a02001 	mov	r2, r1
     aa8:	e1a01000 	mov	r1, r0
     aac:	e3a00010 	mov	r0, #16
     ab0:	ef000000 	svc	0x00000000
     ab4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ab8:	e12fff1e 	bx	lr

00000abc <close>:
     abc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ac0:	e1a04003 	mov	r4, r3
     ac4:	e1a03002 	mov	r3, r2
     ac8:	e1a02001 	mov	r2, r1
     acc:	e1a01000 	mov	r1, r0
     ad0:	e3a00015 	mov	r0, #21
     ad4:	ef000000 	svc	0x00000000
     ad8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     adc:	e12fff1e 	bx	lr

00000ae0 <kill>:
     ae0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ae4:	e1a04003 	mov	r4, r3
     ae8:	e1a03002 	mov	r3, r2
     aec:	e1a02001 	mov	r2, r1
     af0:	e1a01000 	mov	r1, r0
     af4:	e3a00006 	mov	r0, #6
     af8:	ef000000 	svc	0x00000000
     afc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b00:	e12fff1e 	bx	lr

00000b04 <exec>:
     b04:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b08:	e1a04003 	mov	r4, r3
     b0c:	e1a03002 	mov	r3, r2
     b10:	e1a02001 	mov	r2, r1
     b14:	e1a01000 	mov	r1, r0
     b18:	e3a00007 	mov	r0, #7
     b1c:	ef000000 	svc	0x00000000
     b20:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b24:	e12fff1e 	bx	lr

00000b28 <open>:
     b28:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b2c:	e1a04003 	mov	r4, r3
     b30:	e1a03002 	mov	r3, r2
     b34:	e1a02001 	mov	r2, r1
     b38:	e1a01000 	mov	r1, r0
     b3c:	e3a0000f 	mov	r0, #15
     b40:	ef000000 	svc	0x00000000
     b44:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b48:	e12fff1e 	bx	lr

00000b4c <mknod>:
     b4c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b50:	e1a04003 	mov	r4, r3
     b54:	e1a03002 	mov	r3, r2
     b58:	e1a02001 	mov	r2, r1
     b5c:	e1a01000 	mov	r1, r0
     b60:	e3a00011 	mov	r0, #17
     b64:	ef000000 	svc	0x00000000
     b68:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b6c:	e12fff1e 	bx	lr

00000b70 <unlink>:
     b70:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b74:	e1a04003 	mov	r4, r3
     b78:	e1a03002 	mov	r3, r2
     b7c:	e1a02001 	mov	r2, r1
     b80:	e1a01000 	mov	r1, r0
     b84:	e3a00012 	mov	r0, #18
     b88:	ef000000 	svc	0x00000000
     b8c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b90:	e12fff1e 	bx	lr

00000b94 <fstat>:
     b94:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b98:	e1a04003 	mov	r4, r3
     b9c:	e1a03002 	mov	r3, r2
     ba0:	e1a02001 	mov	r2, r1
     ba4:	e1a01000 	mov	r1, r0
     ba8:	e3a00008 	mov	r0, #8
     bac:	ef000000 	svc	0x00000000
     bb0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     bb4:	e12fff1e 	bx	lr

00000bb8 <link>:
     bb8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     bbc:	e1a04003 	mov	r4, r3
     bc0:	e1a03002 	mov	r3, r2
     bc4:	e1a02001 	mov	r2, r1
     bc8:	e1a01000 	mov	r1, r0
     bcc:	e3a00013 	mov	r0, #19
     bd0:	ef000000 	svc	0x00000000
     bd4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     bd8:	e12fff1e 	bx	lr

00000bdc <mkdir>:
     bdc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     be0:	e1a04003 	mov	r4, r3
     be4:	e1a03002 	mov	r3, r2
     be8:	e1a02001 	mov	r2, r1
     bec:	e1a01000 	mov	r1, r0
     bf0:	e3a00014 	mov	r0, #20
     bf4:	ef000000 	svc	0x00000000
     bf8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     bfc:	e12fff1e 	bx	lr

00000c00 <chdir>:
     c00:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     c04:	e1a04003 	mov	r4, r3
     c08:	e1a03002 	mov	r3, r2
     c0c:	e1a02001 	mov	r2, r1
     c10:	e1a01000 	mov	r1, r0
     c14:	e3a00009 	mov	r0, #9
     c18:	ef000000 	svc	0x00000000
     c1c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     c20:	e12fff1e 	bx	lr

00000c24 <dup>:
     c24:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     c28:	e1a04003 	mov	r4, r3
     c2c:	e1a03002 	mov	r3, r2
     c30:	e1a02001 	mov	r2, r1
     c34:	e1a01000 	mov	r1, r0
     c38:	e3a0000a 	mov	r0, #10
     c3c:	ef000000 	svc	0x00000000
     c40:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     c44:	e12fff1e 	bx	lr

00000c48 <getpid>:
     c48:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     c4c:	e1a04003 	mov	r4, r3
     c50:	e1a03002 	mov	r3, r2
     c54:	e1a02001 	mov	r2, r1
     c58:	e1a01000 	mov	r1, r0
     c5c:	e3a0000b 	mov	r0, #11
     c60:	ef000000 	svc	0x00000000
     c64:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     c68:	e12fff1e 	bx	lr

00000c6c <sbrk>:
     c6c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     c70:	e1a04003 	mov	r4, r3
     c74:	e1a03002 	mov	r3, r2
     c78:	e1a02001 	mov	r2, r1
     c7c:	e1a01000 	mov	r1, r0
     c80:	e3a0000c 	mov	r0, #12
     c84:	ef000000 	svc	0x00000000
     c88:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     c8c:	e12fff1e 	bx	lr

00000c90 <sleep>:
     c90:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     c94:	e1a04003 	mov	r4, r3
     c98:	e1a03002 	mov	r3, r2
     c9c:	e1a02001 	mov	r2, r1
     ca0:	e1a01000 	mov	r1, r0
     ca4:	e3a0000d 	mov	r0, #13
     ca8:	ef000000 	svc	0x00000000
     cac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     cb0:	e12fff1e 	bx	lr

00000cb4 <uptime>:
     cb4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     cb8:	e1a04003 	mov	r4, r3
     cbc:	e1a03002 	mov	r3, r2
     cc0:	e1a02001 	mov	r2, r1
     cc4:	e1a01000 	mov	r1, r0
     cc8:	e3a0000e 	mov	r0, #14
     ccc:	ef000000 	svc	0x00000000
     cd0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     cd4:	e12fff1e 	bx	lr

00000cd8 <getprocinfo>:
     cd8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     cdc:	e1a04003 	mov	r4, r3
     ce0:	e1a03002 	mov	r3, r2
     ce4:	e1a02001 	mov	r2, r1
     ce8:	e1a01000 	mov	r1, r0
     cec:	e3a00019 	mov	r0, #25
     cf0:	ef000000 	svc	0x00000000
     cf4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     cf8:	e12fff1e 	bx	lr

00000cfc <settickets>:
     cfc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     d00:	e1a04003 	mov	r4, r3
     d04:	e1a03002 	mov	r3, r2
     d08:	e1a02001 	mov	r2, r1
     d0c:	e1a01000 	mov	r1, r0
     d10:	e3a00017 	mov	r0, #23
     d14:	ef000000 	svc	0x00000000
     d18:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     d1c:	e12fff1e 	bx	lr

00000d20 <getpinfo>:
     d20:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     d24:	e1a04003 	mov	r4, r3
     d28:	e1a03002 	mov	r3, r2
     d2c:	e1a02001 	mov	r2, r1
     d30:	e1a01000 	mov	r1, r0
     d34:	e3a00016 	mov	r0, #22
     d38:	ef000000 	svc	0x00000000
     d3c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     d40:	e12fff1e 	bx	lr

00000d44 <srand>:
     d44:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     d48:	e1a04003 	mov	r4, r3
     d4c:	e1a03002 	mov	r3, r2
     d50:	e1a02001 	mov	r2, r1
     d54:	e1a01000 	mov	r1, r0
     d58:	e3a00018 	mov	r0, #24
     d5c:	ef000000 	svc	0x00000000
     d60:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     d64:	e12fff1e 	bx	lr

00000d68 <putc>:
     d68:	e92d4800 	push	{fp, lr}
     d6c:	e28db004 	add	fp, sp, #4
     d70:	e24dd008 	sub	sp, sp, #8
     d74:	e50b0008 	str	r0, [fp, #-8]
     d78:	e1a03001 	mov	r3, r1
     d7c:	e54b3009 	strb	r3, [fp, #-9]
     d80:	e24b3009 	sub	r3, fp, #9
     d84:	e3a02001 	mov	r2, #1
     d88:	e1a01003 	mov	r1, r3
     d8c:	e51b0008 	ldr	r0, [fp, #-8]
     d90:	ebffff40 	bl	a98 <write>
     d94:	e1a00000 	nop			@ (mov r0, r0)
     d98:	e24bd004 	sub	sp, fp, #4
     d9c:	e8bd8800 	pop	{fp, pc}

00000da0 <printint>:
     da0:	e92d4800 	push	{fp, lr}
     da4:	e28db004 	add	fp, sp, #4
     da8:	e24dd030 	sub	sp, sp, #48	@ 0x30
     dac:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     db0:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     db4:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     db8:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     dbc:	e3a03000 	mov	r3, #0
     dc0:	e50b300c 	str	r3, [fp, #-12]
     dc4:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     dc8:	e3530000 	cmp	r3, #0
     dcc:	0a000008 	beq	df4 <printint+0x54>
     dd0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     dd4:	e3530000 	cmp	r3, #0
     dd8:	aa000005 	bge	df4 <printint+0x54>
     ddc:	e3a03001 	mov	r3, #1
     de0:	e50b300c 	str	r3, [fp, #-12]
     de4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     de8:	e2633000 	rsb	r3, r3, #0
     dec:	e50b3010 	str	r3, [fp, #-16]
     df0:	ea000001 	b	dfc <printint+0x5c>
     df4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     df8:	e50b3010 	str	r3, [fp, #-16]
     dfc:	e3a03000 	mov	r3, #0
     e00:	e50b3008 	str	r3, [fp, #-8]
     e04:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     e08:	e51b3010 	ldr	r3, [fp, #-16]
     e0c:	e1a01002 	mov	r1, r2
     e10:	e1a00003 	mov	r0, r3
     e14:	eb0001d5 	bl	1570 <__aeabi_uidivmod>
     e18:	e1a03001 	mov	r3, r1
     e1c:	e1a01003 	mov	r1, r3
     e20:	e51b3008 	ldr	r3, [fp, #-8]
     e24:	e2832001 	add	r2, r3, #1
     e28:	e50b2008 	str	r2, [fp, #-8]
     e2c:	e59f20a0 	ldr	r2, [pc, #160]	@ ed4 <printint+0x134>
     e30:	e7d22001 	ldrb	r2, [r2, r1]
     e34:	e2433004 	sub	r3, r3, #4
     e38:	e083300b 	add	r3, r3, fp
     e3c:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     e40:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     e44:	e1a01003 	mov	r1, r3
     e48:	e51b0010 	ldr	r0, [fp, #-16]
     e4c:	eb00018a 	bl	147c <__udivsi3>
     e50:	e1a03000 	mov	r3, r0
     e54:	e50b3010 	str	r3, [fp, #-16]
     e58:	e51b3010 	ldr	r3, [fp, #-16]
     e5c:	e3530000 	cmp	r3, #0
     e60:	1affffe7 	bne	e04 <printint+0x64>
     e64:	e51b300c 	ldr	r3, [fp, #-12]
     e68:	e3530000 	cmp	r3, #0
     e6c:	0a00000e 	beq	eac <printint+0x10c>
     e70:	e51b3008 	ldr	r3, [fp, #-8]
     e74:	e2832001 	add	r2, r3, #1
     e78:	e50b2008 	str	r2, [fp, #-8]
     e7c:	e2433004 	sub	r3, r3, #4
     e80:	e083300b 	add	r3, r3, fp
     e84:	e3a0202d 	mov	r2, #45	@ 0x2d
     e88:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     e8c:	ea000006 	b	eac <printint+0x10c>
     e90:	e24b2020 	sub	r2, fp, #32
     e94:	e51b3008 	ldr	r3, [fp, #-8]
     e98:	e0823003 	add	r3, r2, r3
     e9c:	e5d33000 	ldrb	r3, [r3]
     ea0:	e1a01003 	mov	r1, r3
     ea4:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     ea8:	ebffffae 	bl	d68 <putc>
     eac:	e51b3008 	ldr	r3, [fp, #-8]
     eb0:	e2433001 	sub	r3, r3, #1
     eb4:	e50b3008 	str	r3, [fp, #-8]
     eb8:	e51b3008 	ldr	r3, [fp, #-8]
     ebc:	e3530000 	cmp	r3, #0
     ec0:	aafffff2 	bge	e90 <printint+0xf0>
     ec4:	e1a00000 	nop			@ (mov r0, r0)
     ec8:	e1a00000 	nop			@ (mov r0, r0)
     ecc:	e24bd004 	sub	sp, fp, #4
     ed0:	e8bd8800 	pop	{fp, pc}
     ed4:	000015d4 	.word	0x000015d4

00000ed8 <printf>:
     ed8:	e92d000e 	push	{r1, r2, r3}
     edc:	e92d4800 	push	{fp, lr}
     ee0:	e28db004 	add	fp, sp, #4
     ee4:	e24dd024 	sub	sp, sp, #36	@ 0x24
     ee8:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     eec:	e3a03000 	mov	r3, #0
     ef0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     ef4:	e28b3008 	add	r3, fp, #8
     ef8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     efc:	e3a03000 	mov	r3, #0
     f00:	e50b3010 	str	r3, [fp, #-16]
     f04:	ea000074 	b	10dc <printf+0x204>
     f08:	e59b2004 	ldr	r2, [fp, #4]
     f0c:	e51b3010 	ldr	r3, [fp, #-16]
     f10:	e0823003 	add	r3, r2, r3
     f14:	e5d33000 	ldrb	r3, [r3]
     f18:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     f1c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     f20:	e3530000 	cmp	r3, #0
     f24:	1a00000b 	bne	f58 <printf+0x80>
     f28:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f2c:	e3530025 	cmp	r3, #37	@ 0x25
     f30:	1a000002 	bne	f40 <printf+0x68>
     f34:	e3a03025 	mov	r3, #37	@ 0x25
     f38:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     f3c:	ea000063 	b	10d0 <printf+0x1f8>
     f40:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f44:	e6ef3073 	uxtb	r3, r3
     f48:	e1a01003 	mov	r1, r3
     f4c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     f50:	ebffff84 	bl	d68 <putc>
     f54:	ea00005d 	b	10d0 <printf+0x1f8>
     f58:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     f5c:	e3530025 	cmp	r3, #37	@ 0x25
     f60:	1a00005a 	bne	10d0 <printf+0x1f8>
     f64:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f68:	e3530064 	cmp	r3, #100	@ 0x64
     f6c:	1a00000a 	bne	f9c <printf+0xc4>
     f70:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f74:	e5933000 	ldr	r3, [r3]
     f78:	e1a01003 	mov	r1, r3
     f7c:	e3a03001 	mov	r3, #1
     f80:	e3a0200a 	mov	r2, #10
     f84:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     f88:	ebffff84 	bl	da0 <printint>
     f8c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f90:	e2833004 	add	r3, r3, #4
     f94:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     f98:	ea00004a 	b	10c8 <printf+0x1f0>
     f9c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     fa0:	e3530078 	cmp	r3, #120	@ 0x78
     fa4:	0a000002 	beq	fb4 <printf+0xdc>
     fa8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     fac:	e3530070 	cmp	r3, #112	@ 0x70
     fb0:	1a00000a 	bne	fe0 <printf+0x108>
     fb4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     fb8:	e5933000 	ldr	r3, [r3]
     fbc:	e1a01003 	mov	r1, r3
     fc0:	e3a03000 	mov	r3, #0
     fc4:	e3a02010 	mov	r2, #16
     fc8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     fcc:	ebffff73 	bl	da0 <printint>
     fd0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     fd4:	e2833004 	add	r3, r3, #4
     fd8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     fdc:	ea000039 	b	10c8 <printf+0x1f0>
     fe0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     fe4:	e3530073 	cmp	r3, #115	@ 0x73
     fe8:	1a000018 	bne	1050 <printf+0x178>
     fec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ff0:	e5933000 	ldr	r3, [r3]
     ff4:	e50b300c 	str	r3, [fp, #-12]
     ff8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ffc:	e2833004 	add	r3, r3, #4
    1000:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    1004:	e51b300c 	ldr	r3, [fp, #-12]
    1008:	e3530000 	cmp	r3, #0
    100c:	1a00000a 	bne	103c <printf+0x164>
    1010:	e59f30f4 	ldr	r3, [pc, #244]	@ 110c <printf+0x234>
    1014:	e50b300c 	str	r3, [fp, #-12]
    1018:	ea000007 	b	103c <printf+0x164>
    101c:	e51b300c 	ldr	r3, [fp, #-12]
    1020:	e5d33000 	ldrb	r3, [r3]
    1024:	e1a01003 	mov	r1, r3
    1028:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    102c:	ebffff4d 	bl	d68 <putc>
    1030:	e51b300c 	ldr	r3, [fp, #-12]
    1034:	e2833001 	add	r3, r3, #1
    1038:	e50b300c 	str	r3, [fp, #-12]
    103c:	e51b300c 	ldr	r3, [fp, #-12]
    1040:	e5d33000 	ldrb	r3, [r3]
    1044:	e3530000 	cmp	r3, #0
    1048:	1afffff3 	bne	101c <printf+0x144>
    104c:	ea00001d 	b	10c8 <printf+0x1f0>
    1050:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1054:	e3530063 	cmp	r3, #99	@ 0x63
    1058:	1a000009 	bne	1084 <printf+0x1ac>
    105c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1060:	e5933000 	ldr	r3, [r3]
    1064:	e6ef3073 	uxtb	r3, r3
    1068:	e1a01003 	mov	r1, r3
    106c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    1070:	ebffff3c 	bl	d68 <putc>
    1074:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1078:	e2833004 	add	r3, r3, #4
    107c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    1080:	ea000010 	b	10c8 <printf+0x1f0>
    1084:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1088:	e3530025 	cmp	r3, #37	@ 0x25
    108c:	1a000005 	bne	10a8 <printf+0x1d0>
    1090:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1094:	e6ef3073 	uxtb	r3, r3
    1098:	e1a01003 	mov	r1, r3
    109c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    10a0:	ebffff30 	bl	d68 <putc>
    10a4:	ea000007 	b	10c8 <printf+0x1f0>
    10a8:	e3a01025 	mov	r1, #37	@ 0x25
    10ac:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    10b0:	ebffff2c 	bl	d68 <putc>
    10b4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    10b8:	e6ef3073 	uxtb	r3, r3
    10bc:	e1a01003 	mov	r1, r3
    10c0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    10c4:	ebffff27 	bl	d68 <putc>
    10c8:	e3a03000 	mov	r3, #0
    10cc:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    10d0:	e51b3010 	ldr	r3, [fp, #-16]
    10d4:	e2833001 	add	r3, r3, #1
    10d8:	e50b3010 	str	r3, [fp, #-16]
    10dc:	e59b2004 	ldr	r2, [fp, #4]
    10e0:	e51b3010 	ldr	r3, [fp, #-16]
    10e4:	e0823003 	add	r3, r2, r3
    10e8:	e5d33000 	ldrb	r3, [r3]
    10ec:	e3530000 	cmp	r3, #0
    10f0:	1affff84 	bne	f08 <printf+0x30>
    10f4:	e1a00000 	nop			@ (mov r0, r0)
    10f8:	e1a00000 	nop			@ (mov r0, r0)
    10fc:	e24bd004 	sub	sp, fp, #4
    1100:	e8bd4800 	pop	{fp, lr}
    1104:	e28dd00c 	add	sp, sp, #12
    1108:	e12fff1e 	bx	lr
    110c:	000015cc 	.word	0x000015cc

00001110 <free>:
    1110:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1114:	e28db000 	add	fp, sp, #0
    1118:	e24dd014 	sub	sp, sp, #20
    111c:	e50b0010 	str	r0, [fp, #-16]
    1120:	e51b3010 	ldr	r3, [fp, #-16]
    1124:	e2433008 	sub	r3, r3, #8
    1128:	e50b300c 	str	r3, [fp, #-12]
    112c:	e59f3154 	ldr	r3, [pc, #340]	@ 1288 <free+0x178>
    1130:	e5933000 	ldr	r3, [r3]
    1134:	e50b3008 	str	r3, [fp, #-8]
    1138:	ea000010 	b	1180 <free+0x70>
    113c:	e51b3008 	ldr	r3, [fp, #-8]
    1140:	e5933000 	ldr	r3, [r3]
    1144:	e51b2008 	ldr	r2, [fp, #-8]
    1148:	e1520003 	cmp	r2, r3
    114c:	3a000008 	bcc	1174 <free+0x64>
    1150:	e51b200c 	ldr	r2, [fp, #-12]
    1154:	e51b3008 	ldr	r3, [fp, #-8]
    1158:	e1520003 	cmp	r2, r3
    115c:	8a000010 	bhi	11a4 <free+0x94>
    1160:	e51b3008 	ldr	r3, [fp, #-8]
    1164:	e5933000 	ldr	r3, [r3]
    1168:	e51b200c 	ldr	r2, [fp, #-12]
    116c:	e1520003 	cmp	r2, r3
    1170:	3a00000b 	bcc	11a4 <free+0x94>
    1174:	e51b3008 	ldr	r3, [fp, #-8]
    1178:	e5933000 	ldr	r3, [r3]
    117c:	e50b3008 	str	r3, [fp, #-8]
    1180:	e51b200c 	ldr	r2, [fp, #-12]
    1184:	e51b3008 	ldr	r3, [fp, #-8]
    1188:	e1520003 	cmp	r2, r3
    118c:	9affffea 	bls	113c <free+0x2c>
    1190:	e51b3008 	ldr	r3, [fp, #-8]
    1194:	e5933000 	ldr	r3, [r3]
    1198:	e51b200c 	ldr	r2, [fp, #-12]
    119c:	e1520003 	cmp	r2, r3
    11a0:	2affffe5 	bcs	113c <free+0x2c>
    11a4:	e51b300c 	ldr	r3, [fp, #-12]
    11a8:	e5933004 	ldr	r3, [r3, #4]
    11ac:	e1a03183 	lsl	r3, r3, #3
    11b0:	e51b200c 	ldr	r2, [fp, #-12]
    11b4:	e0822003 	add	r2, r2, r3
    11b8:	e51b3008 	ldr	r3, [fp, #-8]
    11bc:	e5933000 	ldr	r3, [r3]
    11c0:	e1520003 	cmp	r2, r3
    11c4:	1a00000d 	bne	1200 <free+0xf0>
    11c8:	e51b300c 	ldr	r3, [fp, #-12]
    11cc:	e5932004 	ldr	r2, [r3, #4]
    11d0:	e51b3008 	ldr	r3, [fp, #-8]
    11d4:	e5933000 	ldr	r3, [r3]
    11d8:	e5933004 	ldr	r3, [r3, #4]
    11dc:	e0822003 	add	r2, r2, r3
    11e0:	e51b300c 	ldr	r3, [fp, #-12]
    11e4:	e5832004 	str	r2, [r3, #4]
    11e8:	e51b3008 	ldr	r3, [fp, #-8]
    11ec:	e5933000 	ldr	r3, [r3]
    11f0:	e5932000 	ldr	r2, [r3]
    11f4:	e51b300c 	ldr	r3, [fp, #-12]
    11f8:	e5832000 	str	r2, [r3]
    11fc:	ea000003 	b	1210 <free+0x100>
    1200:	e51b3008 	ldr	r3, [fp, #-8]
    1204:	e5932000 	ldr	r2, [r3]
    1208:	e51b300c 	ldr	r3, [fp, #-12]
    120c:	e5832000 	str	r2, [r3]
    1210:	e51b3008 	ldr	r3, [fp, #-8]
    1214:	e5933004 	ldr	r3, [r3, #4]
    1218:	e1a03183 	lsl	r3, r3, #3
    121c:	e51b2008 	ldr	r2, [fp, #-8]
    1220:	e0823003 	add	r3, r2, r3
    1224:	e51b200c 	ldr	r2, [fp, #-12]
    1228:	e1520003 	cmp	r2, r3
    122c:	1a00000b 	bne	1260 <free+0x150>
    1230:	e51b3008 	ldr	r3, [fp, #-8]
    1234:	e5932004 	ldr	r2, [r3, #4]
    1238:	e51b300c 	ldr	r3, [fp, #-12]
    123c:	e5933004 	ldr	r3, [r3, #4]
    1240:	e0822003 	add	r2, r2, r3
    1244:	e51b3008 	ldr	r3, [fp, #-8]
    1248:	e5832004 	str	r2, [r3, #4]
    124c:	e51b300c 	ldr	r3, [fp, #-12]
    1250:	e5932000 	ldr	r2, [r3]
    1254:	e51b3008 	ldr	r3, [fp, #-8]
    1258:	e5832000 	str	r2, [r3]
    125c:	ea000002 	b	126c <free+0x15c>
    1260:	e51b3008 	ldr	r3, [fp, #-8]
    1264:	e51b200c 	ldr	r2, [fp, #-12]
    1268:	e5832000 	str	r2, [r3]
    126c:	e59f2014 	ldr	r2, [pc, #20]	@ 1288 <free+0x178>
    1270:	e51b3008 	ldr	r3, [fp, #-8]
    1274:	e5823000 	str	r3, [r2]
    1278:	e1a00000 	nop			@ (mov r0, r0)
    127c:	e28bd000 	add	sp, fp, #0
    1280:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1284:	e12fff1e 	bx	lr
    1288:	000019f0 	.word	0x000019f0

0000128c <morecore>:
    128c:	e92d4800 	push	{fp, lr}
    1290:	e28db004 	add	fp, sp, #4
    1294:	e24dd010 	sub	sp, sp, #16
    1298:	e50b0010 	str	r0, [fp, #-16]
    129c:	e51b3010 	ldr	r3, [fp, #-16]
    12a0:	e3530a01 	cmp	r3, #4096	@ 0x1000
    12a4:	2a000001 	bcs	12b0 <morecore+0x24>
    12a8:	e3a03a01 	mov	r3, #4096	@ 0x1000
    12ac:	e50b3010 	str	r3, [fp, #-16]
    12b0:	e51b3010 	ldr	r3, [fp, #-16]
    12b4:	e1a03183 	lsl	r3, r3, #3
    12b8:	e1a00003 	mov	r0, r3
    12bc:	ebfffe6a 	bl	c6c <sbrk>
    12c0:	e50b0008 	str	r0, [fp, #-8]
    12c4:	e51b3008 	ldr	r3, [fp, #-8]
    12c8:	e3730001 	cmn	r3, #1
    12cc:	1a000001 	bne	12d8 <morecore+0x4c>
    12d0:	e3a03000 	mov	r3, #0
    12d4:	ea00000a 	b	1304 <morecore+0x78>
    12d8:	e51b3008 	ldr	r3, [fp, #-8]
    12dc:	e50b300c 	str	r3, [fp, #-12]
    12e0:	e51b300c 	ldr	r3, [fp, #-12]
    12e4:	e51b2010 	ldr	r2, [fp, #-16]
    12e8:	e5832004 	str	r2, [r3, #4]
    12ec:	e51b300c 	ldr	r3, [fp, #-12]
    12f0:	e2833008 	add	r3, r3, #8
    12f4:	e1a00003 	mov	r0, r3
    12f8:	ebffff84 	bl	1110 <free>
    12fc:	e59f300c 	ldr	r3, [pc, #12]	@ 1310 <morecore+0x84>
    1300:	e5933000 	ldr	r3, [r3]
    1304:	e1a00003 	mov	r0, r3
    1308:	e24bd004 	sub	sp, fp, #4
    130c:	e8bd8800 	pop	{fp, pc}
    1310:	000019f0 	.word	0x000019f0

00001314 <malloc>:
    1314:	e92d4800 	push	{fp, lr}
    1318:	e28db004 	add	fp, sp, #4
    131c:	e24dd018 	sub	sp, sp, #24
    1320:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1324:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1328:	e2833007 	add	r3, r3, #7
    132c:	e1a031a3 	lsr	r3, r3, #3
    1330:	e2833001 	add	r3, r3, #1
    1334:	e50b3010 	str	r3, [fp, #-16]
    1338:	e59f3134 	ldr	r3, [pc, #308]	@ 1474 <malloc+0x160>
    133c:	e5933000 	ldr	r3, [r3]
    1340:	e50b300c 	str	r3, [fp, #-12]
    1344:	e51b300c 	ldr	r3, [fp, #-12]
    1348:	e3530000 	cmp	r3, #0
    134c:	1a00000b 	bne	1380 <malloc+0x6c>
    1350:	e59f3120 	ldr	r3, [pc, #288]	@ 1478 <malloc+0x164>
    1354:	e50b300c 	str	r3, [fp, #-12]
    1358:	e59f2114 	ldr	r2, [pc, #276]	@ 1474 <malloc+0x160>
    135c:	e51b300c 	ldr	r3, [fp, #-12]
    1360:	e5823000 	str	r3, [r2]
    1364:	e59f3108 	ldr	r3, [pc, #264]	@ 1474 <malloc+0x160>
    1368:	e5933000 	ldr	r3, [r3]
    136c:	e59f2104 	ldr	r2, [pc, #260]	@ 1478 <malloc+0x164>
    1370:	e5823000 	str	r3, [r2]
    1374:	e59f30fc 	ldr	r3, [pc, #252]	@ 1478 <malloc+0x164>
    1378:	e3a02000 	mov	r2, #0
    137c:	e5832004 	str	r2, [r3, #4]
    1380:	e51b300c 	ldr	r3, [fp, #-12]
    1384:	e5933000 	ldr	r3, [r3]
    1388:	e50b3008 	str	r3, [fp, #-8]
    138c:	e51b3008 	ldr	r3, [fp, #-8]
    1390:	e5933004 	ldr	r3, [r3, #4]
    1394:	e51b2010 	ldr	r2, [fp, #-16]
    1398:	e1520003 	cmp	r2, r3
    139c:	8a00001e 	bhi	141c <malloc+0x108>
    13a0:	e51b3008 	ldr	r3, [fp, #-8]
    13a4:	e5933004 	ldr	r3, [r3, #4]
    13a8:	e51b2010 	ldr	r2, [fp, #-16]
    13ac:	e1520003 	cmp	r2, r3
    13b0:	1a000004 	bne	13c8 <malloc+0xb4>
    13b4:	e51b3008 	ldr	r3, [fp, #-8]
    13b8:	e5932000 	ldr	r2, [r3]
    13bc:	e51b300c 	ldr	r3, [fp, #-12]
    13c0:	e5832000 	str	r2, [r3]
    13c4:	ea00000e 	b	1404 <malloc+0xf0>
    13c8:	e51b3008 	ldr	r3, [fp, #-8]
    13cc:	e5932004 	ldr	r2, [r3, #4]
    13d0:	e51b3010 	ldr	r3, [fp, #-16]
    13d4:	e0422003 	sub	r2, r2, r3
    13d8:	e51b3008 	ldr	r3, [fp, #-8]
    13dc:	e5832004 	str	r2, [r3, #4]
    13e0:	e51b3008 	ldr	r3, [fp, #-8]
    13e4:	e5933004 	ldr	r3, [r3, #4]
    13e8:	e1a03183 	lsl	r3, r3, #3
    13ec:	e51b2008 	ldr	r2, [fp, #-8]
    13f0:	e0823003 	add	r3, r2, r3
    13f4:	e50b3008 	str	r3, [fp, #-8]
    13f8:	e51b3008 	ldr	r3, [fp, #-8]
    13fc:	e51b2010 	ldr	r2, [fp, #-16]
    1400:	e5832004 	str	r2, [r3, #4]
    1404:	e59f2068 	ldr	r2, [pc, #104]	@ 1474 <malloc+0x160>
    1408:	e51b300c 	ldr	r3, [fp, #-12]
    140c:	e5823000 	str	r3, [r2]
    1410:	e51b3008 	ldr	r3, [fp, #-8]
    1414:	e2833008 	add	r3, r3, #8
    1418:	ea000012 	b	1468 <malloc+0x154>
    141c:	e59f3050 	ldr	r3, [pc, #80]	@ 1474 <malloc+0x160>
    1420:	e5933000 	ldr	r3, [r3]
    1424:	e51b2008 	ldr	r2, [fp, #-8]
    1428:	e1520003 	cmp	r2, r3
    142c:	1a000007 	bne	1450 <malloc+0x13c>
    1430:	e51b0010 	ldr	r0, [fp, #-16]
    1434:	ebffff94 	bl	128c <morecore>
    1438:	e50b0008 	str	r0, [fp, #-8]
    143c:	e51b3008 	ldr	r3, [fp, #-8]
    1440:	e3530000 	cmp	r3, #0
    1444:	1a000001 	bne	1450 <malloc+0x13c>
    1448:	e3a03000 	mov	r3, #0
    144c:	ea000005 	b	1468 <malloc+0x154>
    1450:	e51b3008 	ldr	r3, [fp, #-8]
    1454:	e50b300c 	str	r3, [fp, #-12]
    1458:	e51b3008 	ldr	r3, [fp, #-8]
    145c:	e5933000 	ldr	r3, [r3]
    1460:	e50b3008 	str	r3, [fp, #-8]
    1464:	eaffffc8 	b	138c <malloc+0x78>
    1468:	e1a00003 	mov	r0, r3
    146c:	e24bd004 	sub	sp, fp, #4
    1470:	e8bd8800 	pop	{fp, pc}
    1474:	000019f0 	.word	0x000019f0
    1478:	000019e8 	.word	0x000019e8

0000147c <__udivsi3>:
    147c:	e2512001 	subs	r2, r1, #1
    1480:	012fff1e 	bxeq	lr
    1484:	3a000036 	bcc	1564 <__udivsi3+0xe8>
    1488:	e1500001 	cmp	r0, r1
    148c:	9a000022 	bls	151c <__udivsi3+0xa0>
    1490:	e1110002 	tst	r1, r2
    1494:	0a000023 	beq	1528 <__udivsi3+0xac>
    1498:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    149c:	01a01181 	lsleq	r1, r1, #3
    14a0:	03a03008 	moveq	r3, #8
    14a4:	13a03001 	movne	r3, #1
    14a8:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    14ac:	31510000 	cmpcc	r1, r0
    14b0:	31a01201 	lslcc	r1, r1, #4
    14b4:	31a03203 	lslcc	r3, r3, #4
    14b8:	3afffffa 	bcc	14a8 <__udivsi3+0x2c>
    14bc:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    14c0:	31510000 	cmpcc	r1, r0
    14c4:	31a01081 	lslcc	r1, r1, #1
    14c8:	31a03083 	lslcc	r3, r3, #1
    14cc:	3afffffa 	bcc	14bc <__udivsi3+0x40>
    14d0:	e3a02000 	mov	r2, #0
    14d4:	e1500001 	cmp	r0, r1
    14d8:	20400001 	subcs	r0, r0, r1
    14dc:	21822003 	orrcs	r2, r2, r3
    14e0:	e15000a1 	cmp	r0, r1, lsr #1
    14e4:	204000a1 	subcs	r0, r0, r1, lsr #1
    14e8:	218220a3 	orrcs	r2, r2, r3, lsr #1
    14ec:	e1500121 	cmp	r0, r1, lsr #2
    14f0:	20400121 	subcs	r0, r0, r1, lsr #2
    14f4:	21822123 	orrcs	r2, r2, r3, lsr #2
    14f8:	e15001a1 	cmp	r0, r1, lsr #3
    14fc:	204001a1 	subcs	r0, r0, r1, lsr #3
    1500:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1504:	e3500000 	cmp	r0, #0
    1508:	11b03223 	lsrsne	r3, r3, #4
    150c:	11a01221 	lsrne	r1, r1, #4
    1510:	1affffef 	bne	14d4 <__udivsi3+0x58>
    1514:	e1a00002 	mov	r0, r2
    1518:	e12fff1e 	bx	lr
    151c:	03a00001 	moveq	r0, #1
    1520:	13a00000 	movne	r0, #0
    1524:	e12fff1e 	bx	lr
    1528:	e3510801 	cmp	r1, #65536	@ 0x10000
    152c:	21a01821 	lsrcs	r1, r1, #16
    1530:	23a02010 	movcs	r2, #16
    1534:	33a02000 	movcc	r2, #0
    1538:	e3510c01 	cmp	r1, #256	@ 0x100
    153c:	21a01421 	lsrcs	r1, r1, #8
    1540:	22822008 	addcs	r2, r2, #8
    1544:	e3510010 	cmp	r1, #16
    1548:	21a01221 	lsrcs	r1, r1, #4
    154c:	22822004 	addcs	r2, r2, #4
    1550:	e3510004 	cmp	r1, #4
    1554:	82822003 	addhi	r2, r2, #3
    1558:	908220a1 	addls	r2, r2, r1, lsr #1
    155c:	e1a00230 	lsr	r0, r0, r2
    1560:	e12fff1e 	bx	lr
    1564:	e3500000 	cmp	r0, #0
    1568:	13e00000 	mvnne	r0, #0
    156c:	ea000007 	b	1590 <__aeabi_idiv0>

00001570 <__aeabi_uidivmod>:
    1570:	e3510000 	cmp	r1, #0
    1574:	0afffffa 	beq	1564 <__udivsi3+0xe8>
    1578:	e92d4003 	push	{r0, r1, lr}
    157c:	ebffffbe 	bl	147c <__udivsi3>
    1580:	e8bd4006 	pop	{r1, r2, lr}
    1584:	e0030092 	mul	r3, r2, r0
    1588:	e0411003 	sub	r1, r1, r3
    158c:	e12fff1e 	bx	lr

00001590 <__aeabi_idiv0>:
    1590:	e12fff1e 	bx	lr
