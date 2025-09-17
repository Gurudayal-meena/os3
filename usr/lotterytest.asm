
_lotterytest:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd010 	sub	sp, sp, #16
       c:	e3a03000 	mov	r3, #0
      10:	e50b3008 	str	r3, [fp, #-8]
      14:	ea00004a 	b	144 <main+0x144>
      18:	eb0001c0 	bl	720 <fork>
      1c:	e50b0010 	str	r0, [fp, #-16]
      20:	e51b3010 	ldr	r3, [fp, #-16]
      24:	e3530000 	cmp	r3, #0
      28:	1a000042 	bne	138 <main+0x138>
      2c:	e51b3008 	ldr	r3, [fp, #-8]
      30:	e3530000 	cmp	r3, #0
      34:	1a000004 	bne	4c <main+0x4c>
      38:	eb000251 	bl	984 <getpid>
      3c:	e1a03000 	mov	r3, r0
      40:	e3a01005 	mov	r1, #5
      44:	e1a00003 	mov	r0, r3
      48:	eb00027a 	bl	a38 <settickets>
      4c:	e51b3008 	ldr	r3, [fp, #-8]
      50:	e3530001 	cmp	r3, #1
      54:	1a000004 	bne	6c <main+0x6c>
      58:	eb000249 	bl	984 <getpid>
      5c:	e1a03000 	mov	r3, r0
      60:	e3a0100a 	mov	r1, #10
      64:	e1a00003 	mov	r0, r3
      68:	eb000272 	bl	a38 <settickets>
      6c:	e51b3008 	ldr	r3, [fp, #-8]
      70:	e3530002 	cmp	r3, #2
      74:	1a000004 	bne	8c <main+0x8c>
      78:	eb000241 	bl	984 <getpid>
      7c:	e1a03000 	mov	r3, r0
      80:	e3a01001 	mov	r1, #1
      84:	e1a00003 	mov	r0, r3
      88:	eb00026a 	bl	a38 <settickets>
      8c:	eb00023c 	bl	984 <getpid>
      90:	e1a02000 	mov	r2, r0
      94:	e51b3008 	ldr	r3, [fp, #-8]
      98:	e3530000 	cmp	r3, #0
      9c:	0a000006 	beq	bc <main+0xbc>
      a0:	e51b3008 	ldr	r3, [fp, #-8]
      a4:	e3530001 	cmp	r3, #1
      a8:	1a000001 	bne	b4 <main+0xb4>
      ac:	e3a0300a 	mov	r3, #10
      b0:	ea000002 	b	c0 <main+0xc0>
      b4:	e3a03001 	mov	r3, #1
      b8:	ea000000 	b	c0 <main+0xc0>
      bc:	e3a03005 	mov	r3, #5
      c0:	e59f10c0 	ldr	r1, [pc, #192]	@ 188 <main+0x188>
      c4:	e3a00001 	mov	r0, #1
      c8:	eb0002d1 	bl	c14 <printf>
      cc:	e3a03000 	mov	r3, #0
      d0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      d4:	ea000002 	b	e4 <main+0xe4>
      d8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      dc:	e2833001 	add	r3, r3, #1
      e0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      e4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      e8:	e59f209c 	ldr	r2, [pc, #156]	@ 18c <main+0x18c>
      ec:	e1530002 	cmp	r3, r2
      f0:	bafffff8 	blt	d8 <main+0xd8>
      f4:	eb000222 	bl	984 <getpid>
      f8:	e1a02000 	mov	r2, r0
      fc:	e51b3008 	ldr	r3, [fp, #-8]
     100:	e3530000 	cmp	r3, #0
     104:	0a000006 	beq	124 <main+0x124>
     108:	e51b3008 	ldr	r3, [fp, #-8]
     10c:	e3530001 	cmp	r3, #1
     110:	1a000001 	bne	11c <main+0x11c>
     114:	e3a0300a 	mov	r3, #10
     118:	ea000002 	b	128 <main+0x128>
     11c:	e3a03001 	mov	r3, #1
     120:	ea000000 	b	128 <main+0x128>
     124:	e3a03005 	mov	r3, #5
     128:	e59f1060 	ldr	r1, [pc, #96]	@ 190 <main+0x190>
     12c:	e3a00001 	mov	r0, #1
     130:	eb0002b7 	bl	c14 <printf>
     134:	eb000182 	bl	744 <exit>
     138:	e51b3008 	ldr	r3, [fp, #-8]
     13c:	e2833001 	add	r3, r3, #1
     140:	e50b3008 	str	r3, [fp, #-8]
     144:	e51b3008 	ldr	r3, [fp, #-8]
     148:	e3530002 	cmp	r3, #2
     14c:	daffffb1 	ble	18 <main+0x18>
     150:	e3a03000 	mov	r3, #0
     154:	e50b300c 	str	r3, [fp, #-12]
     158:	ea000003 	b	16c <main+0x16c>
     15c:	eb000181 	bl	768 <wait>
     160:	e51b300c 	ldr	r3, [fp, #-12]
     164:	e2833001 	add	r3, r3, #1
     168:	e50b300c 	str	r3, [fp, #-12]
     16c:	e51b300c 	ldr	r3, [fp, #-12]
     170:	e3530002 	cmp	r3, #2
     174:	dafffff8 	ble	15c <main+0x15c>
     178:	e59f1014 	ldr	r1, [pc, #20]	@ 194 <main+0x194>
     17c:	e3a00001 	mov	r0, #1
     180:	eb0002a3 	bl	c14 <printf>
     184:	eb00016e 	bl	744 <exit>
     188:	000012d0 	.word	0x000012d0
     18c:	0007a120 	.word	0x0007a120
     190:	000012f4 	.word	0x000012f4
     194:	00001318 	.word	0x00001318

00000198 <strcpy>:
     198:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     19c:	e28db000 	add	fp, sp, #0
     1a0:	e24dd014 	sub	sp, sp, #20
     1a4:	e50b0010 	str	r0, [fp, #-16]
     1a8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     1ac:	e51b3010 	ldr	r3, [fp, #-16]
     1b0:	e50b3008 	str	r3, [fp, #-8]
     1b4:	e1a00000 	nop			@ (mov r0, r0)
     1b8:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     1bc:	e2823001 	add	r3, r2, #1
     1c0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     1c4:	e51b3010 	ldr	r3, [fp, #-16]
     1c8:	e2831001 	add	r1, r3, #1
     1cc:	e50b1010 	str	r1, [fp, #-16]
     1d0:	e5d22000 	ldrb	r2, [r2]
     1d4:	e5c32000 	strb	r2, [r3]
     1d8:	e5d33000 	ldrb	r3, [r3]
     1dc:	e3530000 	cmp	r3, #0
     1e0:	1afffff4 	bne	1b8 <strcpy+0x20>
     1e4:	e51b3008 	ldr	r3, [fp, #-8]
     1e8:	e1a00003 	mov	r0, r3
     1ec:	e28bd000 	add	sp, fp, #0
     1f0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     1f4:	e12fff1e 	bx	lr

000001f8 <strcmp>:
     1f8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     1fc:	e28db000 	add	fp, sp, #0
     200:	e24dd00c 	sub	sp, sp, #12
     204:	e50b0008 	str	r0, [fp, #-8]
     208:	e50b100c 	str	r1, [fp, #-12]
     20c:	ea000005 	b	228 <strcmp+0x30>
     210:	e51b3008 	ldr	r3, [fp, #-8]
     214:	e2833001 	add	r3, r3, #1
     218:	e50b3008 	str	r3, [fp, #-8]
     21c:	e51b300c 	ldr	r3, [fp, #-12]
     220:	e2833001 	add	r3, r3, #1
     224:	e50b300c 	str	r3, [fp, #-12]
     228:	e51b3008 	ldr	r3, [fp, #-8]
     22c:	e5d33000 	ldrb	r3, [r3]
     230:	e3530000 	cmp	r3, #0
     234:	0a000005 	beq	250 <strcmp+0x58>
     238:	e51b3008 	ldr	r3, [fp, #-8]
     23c:	e5d32000 	ldrb	r2, [r3]
     240:	e51b300c 	ldr	r3, [fp, #-12]
     244:	e5d33000 	ldrb	r3, [r3]
     248:	e1520003 	cmp	r2, r3
     24c:	0affffef 	beq	210 <strcmp+0x18>
     250:	e51b3008 	ldr	r3, [fp, #-8]
     254:	e5d33000 	ldrb	r3, [r3]
     258:	e1a02003 	mov	r2, r3
     25c:	e51b300c 	ldr	r3, [fp, #-12]
     260:	e5d33000 	ldrb	r3, [r3]
     264:	e0423003 	sub	r3, r2, r3
     268:	e1a00003 	mov	r0, r3
     26c:	e28bd000 	add	sp, fp, #0
     270:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     274:	e12fff1e 	bx	lr

00000278 <strlen>:
     278:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     27c:	e28db000 	add	fp, sp, #0
     280:	e24dd014 	sub	sp, sp, #20
     284:	e50b0010 	str	r0, [fp, #-16]
     288:	e3a03000 	mov	r3, #0
     28c:	e50b3008 	str	r3, [fp, #-8]
     290:	ea000002 	b	2a0 <strlen+0x28>
     294:	e51b3008 	ldr	r3, [fp, #-8]
     298:	e2833001 	add	r3, r3, #1
     29c:	e50b3008 	str	r3, [fp, #-8]
     2a0:	e51b3008 	ldr	r3, [fp, #-8]
     2a4:	e51b2010 	ldr	r2, [fp, #-16]
     2a8:	e0823003 	add	r3, r2, r3
     2ac:	e5d33000 	ldrb	r3, [r3]
     2b0:	e3530000 	cmp	r3, #0
     2b4:	1afffff6 	bne	294 <strlen+0x1c>
     2b8:	e51b3008 	ldr	r3, [fp, #-8]
     2bc:	e1a00003 	mov	r0, r3
     2c0:	e28bd000 	add	sp, fp, #0
     2c4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     2c8:	e12fff1e 	bx	lr

000002cc <memset>:
     2cc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     2d0:	e28db000 	add	fp, sp, #0
     2d4:	e24dd024 	sub	sp, sp, #36	@ 0x24
     2d8:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     2dc:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     2e0:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     2e4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     2e8:	e50b3008 	str	r3, [fp, #-8]
     2ec:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     2f0:	e54b300d 	strb	r3, [fp, #-13]
     2f4:	e55b200d 	ldrb	r2, [fp, #-13]
     2f8:	e1a03002 	mov	r3, r2
     2fc:	e1a03403 	lsl	r3, r3, #8
     300:	e0833002 	add	r3, r3, r2
     304:	e1a03803 	lsl	r3, r3, #16
     308:	e1a02003 	mov	r2, r3
     30c:	e55b300d 	ldrb	r3, [fp, #-13]
     310:	e1a03403 	lsl	r3, r3, #8
     314:	e1822003 	orr	r2, r2, r3
     318:	e55b300d 	ldrb	r3, [fp, #-13]
     31c:	e1823003 	orr	r3, r2, r3
     320:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     324:	ea000008 	b	34c <memset+0x80>
     328:	e51b3008 	ldr	r3, [fp, #-8]
     32c:	e55b200d 	ldrb	r2, [fp, #-13]
     330:	e5c32000 	strb	r2, [r3]
     334:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     338:	e2433001 	sub	r3, r3, #1
     33c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     340:	e51b3008 	ldr	r3, [fp, #-8]
     344:	e2833001 	add	r3, r3, #1
     348:	e50b3008 	str	r3, [fp, #-8]
     34c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     350:	e3530000 	cmp	r3, #0
     354:	0a000003 	beq	368 <memset+0x9c>
     358:	e51b3008 	ldr	r3, [fp, #-8]
     35c:	e2033003 	and	r3, r3, #3
     360:	e3530000 	cmp	r3, #0
     364:	1affffef 	bne	328 <memset+0x5c>
     368:	e51b3008 	ldr	r3, [fp, #-8]
     36c:	e50b300c 	str	r3, [fp, #-12]
     370:	ea000008 	b	398 <memset+0xcc>
     374:	e51b300c 	ldr	r3, [fp, #-12]
     378:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     37c:	e5832000 	str	r2, [r3]
     380:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     384:	e2433004 	sub	r3, r3, #4
     388:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     38c:	e51b300c 	ldr	r3, [fp, #-12]
     390:	e2833004 	add	r3, r3, #4
     394:	e50b300c 	str	r3, [fp, #-12]
     398:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     39c:	e3530003 	cmp	r3, #3
     3a0:	8afffff3 	bhi	374 <memset+0xa8>
     3a4:	e51b300c 	ldr	r3, [fp, #-12]
     3a8:	e50b3008 	str	r3, [fp, #-8]
     3ac:	ea000008 	b	3d4 <memset+0x108>
     3b0:	e51b3008 	ldr	r3, [fp, #-8]
     3b4:	e55b200d 	ldrb	r2, [fp, #-13]
     3b8:	e5c32000 	strb	r2, [r3]
     3bc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     3c0:	e2433001 	sub	r3, r3, #1
     3c4:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     3c8:	e51b3008 	ldr	r3, [fp, #-8]
     3cc:	e2833001 	add	r3, r3, #1
     3d0:	e50b3008 	str	r3, [fp, #-8]
     3d4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     3d8:	e3530000 	cmp	r3, #0
     3dc:	1afffff3 	bne	3b0 <memset+0xe4>
     3e0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3e4:	e1a00003 	mov	r0, r3
     3e8:	e28bd000 	add	sp, fp, #0
     3ec:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     3f0:	e12fff1e 	bx	lr

000003f4 <gets>:
     3f4:	e92d4800 	push	{fp, lr}
     3f8:	e28db004 	add	fp, sp, #4
     3fc:	e24dd018 	sub	sp, sp, #24
     400:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     404:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     408:	e3a03000 	mov	r3, #0
     40c:	e50b3008 	str	r3, [fp, #-8]
     410:	ea000016 	b	470 <gets+0x7c>
     414:	e24b300d 	sub	r3, fp, #13
     418:	e3a02001 	mov	r2, #1
     41c:	e1a01003 	mov	r1, r3
     420:	e3a00000 	mov	r0, #0
     424:	eb0000e1 	bl	7b0 <read>
     428:	e50b000c 	str	r0, [fp, #-12]
     42c:	e51b300c 	ldr	r3, [fp, #-12]
     430:	e3530000 	cmp	r3, #0
     434:	da000013 	ble	488 <gets+0x94>
     438:	e51b3008 	ldr	r3, [fp, #-8]
     43c:	e2832001 	add	r2, r3, #1
     440:	e50b2008 	str	r2, [fp, #-8]
     444:	e1a02003 	mov	r2, r3
     448:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     44c:	e0833002 	add	r3, r3, r2
     450:	e55b200d 	ldrb	r2, [fp, #-13]
     454:	e5c32000 	strb	r2, [r3]
     458:	e55b300d 	ldrb	r3, [fp, #-13]
     45c:	e353000a 	cmp	r3, #10
     460:	0a000009 	beq	48c <gets+0x98>
     464:	e55b300d 	ldrb	r3, [fp, #-13]
     468:	e353000d 	cmp	r3, #13
     46c:	0a000006 	beq	48c <gets+0x98>
     470:	e51b3008 	ldr	r3, [fp, #-8]
     474:	e2833001 	add	r3, r3, #1
     478:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     47c:	e1520003 	cmp	r2, r3
     480:	caffffe3 	bgt	414 <gets+0x20>
     484:	ea000000 	b	48c <gets+0x98>
     488:	e1a00000 	nop			@ (mov r0, r0)
     48c:	e51b3008 	ldr	r3, [fp, #-8]
     490:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     494:	e0823003 	add	r3, r2, r3
     498:	e3a02000 	mov	r2, #0
     49c:	e5c32000 	strb	r2, [r3]
     4a0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     4a4:	e1a00003 	mov	r0, r3
     4a8:	e24bd004 	sub	sp, fp, #4
     4ac:	e8bd8800 	pop	{fp, pc}

000004b0 <stat>:
     4b0:	e92d4800 	push	{fp, lr}
     4b4:	e28db004 	add	fp, sp, #4
     4b8:	e24dd010 	sub	sp, sp, #16
     4bc:	e50b0010 	str	r0, [fp, #-16]
     4c0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     4c4:	e3a01000 	mov	r1, #0
     4c8:	e51b0010 	ldr	r0, [fp, #-16]
     4cc:	eb0000e4 	bl	864 <open>
     4d0:	e50b0008 	str	r0, [fp, #-8]
     4d4:	e51b3008 	ldr	r3, [fp, #-8]
     4d8:	e3530000 	cmp	r3, #0
     4dc:	aa000001 	bge	4e8 <stat+0x38>
     4e0:	e3e03000 	mvn	r3, #0
     4e4:	ea000006 	b	504 <stat+0x54>
     4e8:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     4ec:	e51b0008 	ldr	r0, [fp, #-8]
     4f0:	eb0000f6 	bl	8d0 <fstat>
     4f4:	e50b000c 	str	r0, [fp, #-12]
     4f8:	e51b0008 	ldr	r0, [fp, #-8]
     4fc:	eb0000bd 	bl	7f8 <close>
     500:	e51b300c 	ldr	r3, [fp, #-12]
     504:	e1a00003 	mov	r0, r3
     508:	e24bd004 	sub	sp, fp, #4
     50c:	e8bd8800 	pop	{fp, pc}

00000510 <atoi>:
     510:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     514:	e28db000 	add	fp, sp, #0
     518:	e24dd014 	sub	sp, sp, #20
     51c:	e50b0010 	str	r0, [fp, #-16]
     520:	e3a03000 	mov	r3, #0
     524:	e50b3008 	str	r3, [fp, #-8]
     528:	ea00000c 	b	560 <atoi+0x50>
     52c:	e51b2008 	ldr	r2, [fp, #-8]
     530:	e1a03002 	mov	r3, r2
     534:	e1a03103 	lsl	r3, r3, #2
     538:	e0833002 	add	r3, r3, r2
     53c:	e1a03083 	lsl	r3, r3, #1
     540:	e1a01003 	mov	r1, r3
     544:	e51b3010 	ldr	r3, [fp, #-16]
     548:	e2832001 	add	r2, r3, #1
     54c:	e50b2010 	str	r2, [fp, #-16]
     550:	e5d33000 	ldrb	r3, [r3]
     554:	e0813003 	add	r3, r1, r3
     558:	e2433030 	sub	r3, r3, #48	@ 0x30
     55c:	e50b3008 	str	r3, [fp, #-8]
     560:	e51b3010 	ldr	r3, [fp, #-16]
     564:	e5d33000 	ldrb	r3, [r3]
     568:	e353002f 	cmp	r3, #47	@ 0x2f
     56c:	9a000003 	bls	580 <atoi+0x70>
     570:	e51b3010 	ldr	r3, [fp, #-16]
     574:	e5d33000 	ldrb	r3, [r3]
     578:	e3530039 	cmp	r3, #57	@ 0x39
     57c:	9affffea 	bls	52c <atoi+0x1c>
     580:	e51b3008 	ldr	r3, [fp, #-8]
     584:	e1a00003 	mov	r0, r3
     588:	e28bd000 	add	sp, fp, #0
     58c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     590:	e12fff1e 	bx	lr

00000594 <memmove>:
     594:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     598:	e28db000 	add	fp, sp, #0
     59c:	e24dd01c 	sub	sp, sp, #28
     5a0:	e50b0010 	str	r0, [fp, #-16]
     5a4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     5a8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     5ac:	e51b3010 	ldr	r3, [fp, #-16]
     5b0:	e50b3008 	str	r3, [fp, #-8]
     5b4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     5b8:	e50b300c 	str	r3, [fp, #-12]
     5bc:	ea000007 	b	5e0 <memmove+0x4c>
     5c0:	e51b200c 	ldr	r2, [fp, #-12]
     5c4:	e2823001 	add	r3, r2, #1
     5c8:	e50b300c 	str	r3, [fp, #-12]
     5cc:	e51b3008 	ldr	r3, [fp, #-8]
     5d0:	e2831001 	add	r1, r3, #1
     5d4:	e50b1008 	str	r1, [fp, #-8]
     5d8:	e5d22000 	ldrb	r2, [r2]
     5dc:	e5c32000 	strb	r2, [r3]
     5e0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     5e4:	e2432001 	sub	r2, r3, #1
     5e8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     5ec:	e3530000 	cmp	r3, #0
     5f0:	cafffff2 	bgt	5c0 <memmove+0x2c>
     5f4:	e51b3010 	ldr	r3, [fp, #-16]
     5f8:	e1a00003 	mov	r0, r3
     5fc:	e28bd000 	add	sp, fp, #0
     600:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     604:	e12fff1e 	bx	lr

00000608 <strncmp>:
     608:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     60c:	e28db000 	add	fp, sp, #0
     610:	e24dd014 	sub	sp, sp, #20
     614:	e50b0008 	str	r0, [fp, #-8]
     618:	e50b100c 	str	r1, [fp, #-12]
     61c:	e50b2010 	str	r2, [fp, #-16]
     620:	ea000008 	b	648 <strncmp+0x40>
     624:	e51b3010 	ldr	r3, [fp, #-16]
     628:	e2433001 	sub	r3, r3, #1
     62c:	e50b3010 	str	r3, [fp, #-16]
     630:	e51b3008 	ldr	r3, [fp, #-8]
     634:	e2833001 	add	r3, r3, #1
     638:	e50b3008 	str	r3, [fp, #-8]
     63c:	e51b300c 	ldr	r3, [fp, #-12]
     640:	e2833001 	add	r3, r3, #1
     644:	e50b300c 	str	r3, [fp, #-12]
     648:	e51b3010 	ldr	r3, [fp, #-16]
     64c:	e3530000 	cmp	r3, #0
     650:	0a000009 	beq	67c <strncmp+0x74>
     654:	e51b3008 	ldr	r3, [fp, #-8]
     658:	e5d33000 	ldrb	r3, [r3]
     65c:	e3530000 	cmp	r3, #0
     660:	0a000005 	beq	67c <strncmp+0x74>
     664:	e51b3008 	ldr	r3, [fp, #-8]
     668:	e5d32000 	ldrb	r2, [r3]
     66c:	e51b300c 	ldr	r3, [fp, #-12]
     670:	e5d33000 	ldrb	r3, [r3]
     674:	e1520003 	cmp	r2, r3
     678:	0affffe9 	beq	624 <strncmp+0x1c>
     67c:	e51b3010 	ldr	r3, [fp, #-16]
     680:	e3530000 	cmp	r3, #0
     684:	1a000001 	bne	690 <strncmp+0x88>
     688:	e3a03000 	mov	r3, #0
     68c:	ea000005 	b	6a8 <strncmp+0xa0>
     690:	e51b3008 	ldr	r3, [fp, #-8]
     694:	e5d33000 	ldrb	r3, [r3]
     698:	e1a02003 	mov	r2, r3
     69c:	e51b300c 	ldr	r3, [fp, #-12]
     6a0:	e5d33000 	ldrb	r3, [r3]
     6a4:	e0423003 	sub	r3, r2, r3
     6a8:	e1a00003 	mov	r0, r3
     6ac:	e28bd000 	add	sp, fp, #0
     6b0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     6b4:	e12fff1e 	bx	lr

000006b8 <strchr>:
     6b8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     6bc:	e28db000 	add	fp, sp, #0
     6c0:	e24dd00c 	sub	sp, sp, #12
     6c4:	e50b0008 	str	r0, [fp, #-8]
     6c8:	e1a03001 	mov	r3, r1
     6cc:	e54b3009 	strb	r3, [fp, #-9]
     6d0:	ea000009 	b	6fc <strchr+0x44>
     6d4:	e51b3008 	ldr	r3, [fp, #-8]
     6d8:	e5d33000 	ldrb	r3, [r3]
     6dc:	e55b2009 	ldrb	r2, [fp, #-9]
     6e0:	e1520003 	cmp	r2, r3
     6e4:	1a000001 	bne	6f0 <strchr+0x38>
     6e8:	e51b3008 	ldr	r3, [fp, #-8]
     6ec:	ea000007 	b	710 <strchr+0x58>
     6f0:	e51b3008 	ldr	r3, [fp, #-8]
     6f4:	e2833001 	add	r3, r3, #1
     6f8:	e50b3008 	str	r3, [fp, #-8]
     6fc:	e51b3008 	ldr	r3, [fp, #-8]
     700:	e5d33000 	ldrb	r3, [r3]
     704:	e3530000 	cmp	r3, #0
     708:	1afffff1 	bne	6d4 <strchr+0x1c>
     70c:	e3a03000 	mov	r3, #0
     710:	e1a00003 	mov	r0, r3
     714:	e28bd000 	add	sp, fp, #0
     718:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     71c:	e12fff1e 	bx	lr

00000720 <fork>:
     720:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     724:	e1a04003 	mov	r4, r3
     728:	e1a03002 	mov	r3, r2
     72c:	e1a02001 	mov	r2, r1
     730:	e1a01000 	mov	r1, r0
     734:	e3a00001 	mov	r0, #1
     738:	ef000000 	svc	0x00000000
     73c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     740:	e12fff1e 	bx	lr

00000744 <exit>:
     744:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     748:	e1a04003 	mov	r4, r3
     74c:	e1a03002 	mov	r3, r2
     750:	e1a02001 	mov	r2, r1
     754:	e1a01000 	mov	r1, r0
     758:	e3a00002 	mov	r0, #2
     75c:	ef000000 	svc	0x00000000
     760:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     764:	e12fff1e 	bx	lr

00000768 <wait>:
     768:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     76c:	e1a04003 	mov	r4, r3
     770:	e1a03002 	mov	r3, r2
     774:	e1a02001 	mov	r2, r1
     778:	e1a01000 	mov	r1, r0
     77c:	e3a00003 	mov	r0, #3
     780:	ef000000 	svc	0x00000000
     784:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     788:	e12fff1e 	bx	lr

0000078c <pipe>:
     78c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     790:	e1a04003 	mov	r4, r3
     794:	e1a03002 	mov	r3, r2
     798:	e1a02001 	mov	r2, r1
     79c:	e1a01000 	mov	r1, r0
     7a0:	e3a00004 	mov	r0, #4
     7a4:	ef000000 	svc	0x00000000
     7a8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7ac:	e12fff1e 	bx	lr

000007b0 <read>:
     7b0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7b4:	e1a04003 	mov	r4, r3
     7b8:	e1a03002 	mov	r3, r2
     7bc:	e1a02001 	mov	r2, r1
     7c0:	e1a01000 	mov	r1, r0
     7c4:	e3a00005 	mov	r0, #5
     7c8:	ef000000 	svc	0x00000000
     7cc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7d0:	e12fff1e 	bx	lr

000007d4 <write>:
     7d4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7d8:	e1a04003 	mov	r4, r3
     7dc:	e1a03002 	mov	r3, r2
     7e0:	e1a02001 	mov	r2, r1
     7e4:	e1a01000 	mov	r1, r0
     7e8:	e3a00010 	mov	r0, #16
     7ec:	ef000000 	svc	0x00000000
     7f0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7f4:	e12fff1e 	bx	lr

000007f8 <close>:
     7f8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7fc:	e1a04003 	mov	r4, r3
     800:	e1a03002 	mov	r3, r2
     804:	e1a02001 	mov	r2, r1
     808:	e1a01000 	mov	r1, r0
     80c:	e3a00015 	mov	r0, #21
     810:	ef000000 	svc	0x00000000
     814:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     818:	e12fff1e 	bx	lr

0000081c <kill>:
     81c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     820:	e1a04003 	mov	r4, r3
     824:	e1a03002 	mov	r3, r2
     828:	e1a02001 	mov	r2, r1
     82c:	e1a01000 	mov	r1, r0
     830:	e3a00006 	mov	r0, #6
     834:	ef000000 	svc	0x00000000
     838:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     83c:	e12fff1e 	bx	lr

00000840 <exec>:
     840:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     844:	e1a04003 	mov	r4, r3
     848:	e1a03002 	mov	r3, r2
     84c:	e1a02001 	mov	r2, r1
     850:	e1a01000 	mov	r1, r0
     854:	e3a00007 	mov	r0, #7
     858:	ef000000 	svc	0x00000000
     85c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     860:	e12fff1e 	bx	lr

00000864 <open>:
     864:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     868:	e1a04003 	mov	r4, r3
     86c:	e1a03002 	mov	r3, r2
     870:	e1a02001 	mov	r2, r1
     874:	e1a01000 	mov	r1, r0
     878:	e3a0000f 	mov	r0, #15
     87c:	ef000000 	svc	0x00000000
     880:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     884:	e12fff1e 	bx	lr

00000888 <mknod>:
     888:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     88c:	e1a04003 	mov	r4, r3
     890:	e1a03002 	mov	r3, r2
     894:	e1a02001 	mov	r2, r1
     898:	e1a01000 	mov	r1, r0
     89c:	e3a00011 	mov	r0, #17
     8a0:	ef000000 	svc	0x00000000
     8a4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8a8:	e12fff1e 	bx	lr

000008ac <unlink>:
     8ac:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8b0:	e1a04003 	mov	r4, r3
     8b4:	e1a03002 	mov	r3, r2
     8b8:	e1a02001 	mov	r2, r1
     8bc:	e1a01000 	mov	r1, r0
     8c0:	e3a00012 	mov	r0, #18
     8c4:	ef000000 	svc	0x00000000
     8c8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8cc:	e12fff1e 	bx	lr

000008d0 <fstat>:
     8d0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8d4:	e1a04003 	mov	r4, r3
     8d8:	e1a03002 	mov	r3, r2
     8dc:	e1a02001 	mov	r2, r1
     8e0:	e1a01000 	mov	r1, r0
     8e4:	e3a00008 	mov	r0, #8
     8e8:	ef000000 	svc	0x00000000
     8ec:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8f0:	e12fff1e 	bx	lr

000008f4 <link>:
     8f4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8f8:	e1a04003 	mov	r4, r3
     8fc:	e1a03002 	mov	r3, r2
     900:	e1a02001 	mov	r2, r1
     904:	e1a01000 	mov	r1, r0
     908:	e3a00013 	mov	r0, #19
     90c:	ef000000 	svc	0x00000000
     910:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     914:	e12fff1e 	bx	lr

00000918 <mkdir>:
     918:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     91c:	e1a04003 	mov	r4, r3
     920:	e1a03002 	mov	r3, r2
     924:	e1a02001 	mov	r2, r1
     928:	e1a01000 	mov	r1, r0
     92c:	e3a00014 	mov	r0, #20
     930:	ef000000 	svc	0x00000000
     934:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     938:	e12fff1e 	bx	lr

0000093c <chdir>:
     93c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     940:	e1a04003 	mov	r4, r3
     944:	e1a03002 	mov	r3, r2
     948:	e1a02001 	mov	r2, r1
     94c:	e1a01000 	mov	r1, r0
     950:	e3a00009 	mov	r0, #9
     954:	ef000000 	svc	0x00000000
     958:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     95c:	e12fff1e 	bx	lr

00000960 <dup>:
     960:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     964:	e1a04003 	mov	r4, r3
     968:	e1a03002 	mov	r3, r2
     96c:	e1a02001 	mov	r2, r1
     970:	e1a01000 	mov	r1, r0
     974:	e3a0000a 	mov	r0, #10
     978:	ef000000 	svc	0x00000000
     97c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     980:	e12fff1e 	bx	lr

00000984 <getpid>:
     984:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     988:	e1a04003 	mov	r4, r3
     98c:	e1a03002 	mov	r3, r2
     990:	e1a02001 	mov	r2, r1
     994:	e1a01000 	mov	r1, r0
     998:	e3a0000b 	mov	r0, #11
     99c:	ef000000 	svc	0x00000000
     9a0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9a4:	e12fff1e 	bx	lr

000009a8 <sbrk>:
     9a8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9ac:	e1a04003 	mov	r4, r3
     9b0:	e1a03002 	mov	r3, r2
     9b4:	e1a02001 	mov	r2, r1
     9b8:	e1a01000 	mov	r1, r0
     9bc:	e3a0000c 	mov	r0, #12
     9c0:	ef000000 	svc	0x00000000
     9c4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9c8:	e12fff1e 	bx	lr

000009cc <sleep>:
     9cc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9d0:	e1a04003 	mov	r4, r3
     9d4:	e1a03002 	mov	r3, r2
     9d8:	e1a02001 	mov	r2, r1
     9dc:	e1a01000 	mov	r1, r0
     9e0:	e3a0000d 	mov	r0, #13
     9e4:	ef000000 	svc	0x00000000
     9e8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9ec:	e12fff1e 	bx	lr

000009f0 <uptime>:
     9f0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9f4:	e1a04003 	mov	r4, r3
     9f8:	e1a03002 	mov	r3, r2
     9fc:	e1a02001 	mov	r2, r1
     a00:	e1a01000 	mov	r1, r0
     a04:	e3a0000e 	mov	r0, #14
     a08:	ef000000 	svc	0x00000000
     a0c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a10:	e12fff1e 	bx	lr

00000a14 <getprocinfo>:
     a14:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a18:	e1a04003 	mov	r4, r3
     a1c:	e1a03002 	mov	r3, r2
     a20:	e1a02001 	mov	r2, r1
     a24:	e1a01000 	mov	r1, r0
     a28:	e3a00019 	mov	r0, #25
     a2c:	ef000000 	svc	0x00000000
     a30:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a34:	e12fff1e 	bx	lr

00000a38 <settickets>:
     a38:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a3c:	e1a04003 	mov	r4, r3
     a40:	e1a03002 	mov	r3, r2
     a44:	e1a02001 	mov	r2, r1
     a48:	e1a01000 	mov	r1, r0
     a4c:	e3a00017 	mov	r0, #23
     a50:	ef000000 	svc	0x00000000
     a54:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a58:	e12fff1e 	bx	lr

00000a5c <getpinfo>:
     a5c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a60:	e1a04003 	mov	r4, r3
     a64:	e1a03002 	mov	r3, r2
     a68:	e1a02001 	mov	r2, r1
     a6c:	e1a01000 	mov	r1, r0
     a70:	e3a00016 	mov	r0, #22
     a74:	ef000000 	svc	0x00000000
     a78:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a7c:	e12fff1e 	bx	lr

00000a80 <srand>:
     a80:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a84:	e1a04003 	mov	r4, r3
     a88:	e1a03002 	mov	r3, r2
     a8c:	e1a02001 	mov	r2, r1
     a90:	e1a01000 	mov	r1, r0
     a94:	e3a00018 	mov	r0, #24
     a98:	ef000000 	svc	0x00000000
     a9c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     aa0:	e12fff1e 	bx	lr

00000aa4 <putc>:
     aa4:	e92d4800 	push	{fp, lr}
     aa8:	e28db004 	add	fp, sp, #4
     aac:	e24dd008 	sub	sp, sp, #8
     ab0:	e50b0008 	str	r0, [fp, #-8]
     ab4:	e1a03001 	mov	r3, r1
     ab8:	e54b3009 	strb	r3, [fp, #-9]
     abc:	e24b3009 	sub	r3, fp, #9
     ac0:	e3a02001 	mov	r2, #1
     ac4:	e1a01003 	mov	r1, r3
     ac8:	e51b0008 	ldr	r0, [fp, #-8]
     acc:	ebffff40 	bl	7d4 <write>
     ad0:	e1a00000 	nop			@ (mov r0, r0)
     ad4:	e24bd004 	sub	sp, fp, #4
     ad8:	e8bd8800 	pop	{fp, pc}

00000adc <printint>:
     adc:	e92d4800 	push	{fp, lr}
     ae0:	e28db004 	add	fp, sp, #4
     ae4:	e24dd030 	sub	sp, sp, #48	@ 0x30
     ae8:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     aec:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     af0:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     af4:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     af8:	e3a03000 	mov	r3, #0
     afc:	e50b300c 	str	r3, [fp, #-12]
     b00:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     b04:	e3530000 	cmp	r3, #0
     b08:	0a000008 	beq	b30 <printint+0x54>
     b0c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b10:	e3530000 	cmp	r3, #0
     b14:	aa000005 	bge	b30 <printint+0x54>
     b18:	e3a03001 	mov	r3, #1
     b1c:	e50b300c 	str	r3, [fp, #-12]
     b20:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b24:	e2633000 	rsb	r3, r3, #0
     b28:	e50b3010 	str	r3, [fp, #-16]
     b2c:	ea000001 	b	b38 <printint+0x5c>
     b30:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b34:	e50b3010 	str	r3, [fp, #-16]
     b38:	e3a03000 	mov	r3, #0
     b3c:	e50b3008 	str	r3, [fp, #-8]
     b40:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     b44:	e51b3010 	ldr	r3, [fp, #-16]
     b48:	e1a01002 	mov	r1, r2
     b4c:	e1a00003 	mov	r0, r3
     b50:	eb0001d5 	bl	12ac <__aeabi_uidivmod>
     b54:	e1a03001 	mov	r3, r1
     b58:	e1a01003 	mov	r1, r3
     b5c:	e51b3008 	ldr	r3, [fp, #-8]
     b60:	e2832001 	add	r2, r3, #1
     b64:	e50b2008 	str	r2, [fp, #-8]
     b68:	e59f20a0 	ldr	r2, [pc, #160]	@ c10 <printint+0x134>
     b6c:	e7d22001 	ldrb	r2, [r2, r1]
     b70:	e2433004 	sub	r3, r3, #4
     b74:	e083300b 	add	r3, r3, fp
     b78:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     b7c:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     b80:	e1a01003 	mov	r1, r3
     b84:	e51b0010 	ldr	r0, [fp, #-16]
     b88:	eb00018a 	bl	11b8 <__udivsi3>
     b8c:	e1a03000 	mov	r3, r0
     b90:	e50b3010 	str	r3, [fp, #-16]
     b94:	e51b3010 	ldr	r3, [fp, #-16]
     b98:	e3530000 	cmp	r3, #0
     b9c:	1affffe7 	bne	b40 <printint+0x64>
     ba0:	e51b300c 	ldr	r3, [fp, #-12]
     ba4:	e3530000 	cmp	r3, #0
     ba8:	0a00000e 	beq	be8 <printint+0x10c>
     bac:	e51b3008 	ldr	r3, [fp, #-8]
     bb0:	e2832001 	add	r2, r3, #1
     bb4:	e50b2008 	str	r2, [fp, #-8]
     bb8:	e2433004 	sub	r3, r3, #4
     bbc:	e083300b 	add	r3, r3, fp
     bc0:	e3a0202d 	mov	r2, #45	@ 0x2d
     bc4:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     bc8:	ea000006 	b	be8 <printint+0x10c>
     bcc:	e24b2020 	sub	r2, fp, #32
     bd0:	e51b3008 	ldr	r3, [fp, #-8]
     bd4:	e0823003 	add	r3, r2, r3
     bd8:	e5d33000 	ldrb	r3, [r3]
     bdc:	e1a01003 	mov	r1, r3
     be0:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     be4:	ebffffae 	bl	aa4 <putc>
     be8:	e51b3008 	ldr	r3, [fp, #-8]
     bec:	e2433001 	sub	r3, r3, #1
     bf0:	e50b3008 	str	r3, [fp, #-8]
     bf4:	e51b3008 	ldr	r3, [fp, #-8]
     bf8:	e3530000 	cmp	r3, #0
     bfc:	aafffff2 	bge	bcc <printint+0xf0>
     c00:	e1a00000 	nop			@ (mov r0, r0)
     c04:	e1a00000 	nop			@ (mov r0, r0)
     c08:	e24bd004 	sub	sp, fp, #4
     c0c:	e8bd8800 	pop	{fp, pc}
     c10:	0000133c 	.word	0x0000133c

00000c14 <printf>:
     c14:	e92d000e 	push	{r1, r2, r3}
     c18:	e92d4800 	push	{fp, lr}
     c1c:	e28db004 	add	fp, sp, #4
     c20:	e24dd024 	sub	sp, sp, #36	@ 0x24
     c24:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     c28:	e3a03000 	mov	r3, #0
     c2c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     c30:	e28b3008 	add	r3, fp, #8
     c34:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c38:	e3a03000 	mov	r3, #0
     c3c:	e50b3010 	str	r3, [fp, #-16]
     c40:	ea000074 	b	e18 <printf+0x204>
     c44:	e59b2004 	ldr	r2, [fp, #4]
     c48:	e51b3010 	ldr	r3, [fp, #-16]
     c4c:	e0823003 	add	r3, r2, r3
     c50:	e5d33000 	ldrb	r3, [r3]
     c54:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     c58:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     c5c:	e3530000 	cmp	r3, #0
     c60:	1a00000b 	bne	c94 <printf+0x80>
     c64:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c68:	e3530025 	cmp	r3, #37	@ 0x25
     c6c:	1a000002 	bne	c7c <printf+0x68>
     c70:	e3a03025 	mov	r3, #37	@ 0x25
     c74:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     c78:	ea000063 	b	e0c <printf+0x1f8>
     c7c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c80:	e6ef3073 	uxtb	r3, r3
     c84:	e1a01003 	mov	r1, r3
     c88:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c8c:	ebffff84 	bl	aa4 <putc>
     c90:	ea00005d 	b	e0c <printf+0x1f8>
     c94:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     c98:	e3530025 	cmp	r3, #37	@ 0x25
     c9c:	1a00005a 	bne	e0c <printf+0x1f8>
     ca0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ca4:	e3530064 	cmp	r3, #100	@ 0x64
     ca8:	1a00000a 	bne	cd8 <printf+0xc4>
     cac:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cb0:	e5933000 	ldr	r3, [r3]
     cb4:	e1a01003 	mov	r1, r3
     cb8:	e3a03001 	mov	r3, #1
     cbc:	e3a0200a 	mov	r2, #10
     cc0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cc4:	ebffff84 	bl	adc <printint>
     cc8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ccc:	e2833004 	add	r3, r3, #4
     cd0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     cd4:	ea00004a 	b	e04 <printf+0x1f0>
     cd8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cdc:	e3530078 	cmp	r3, #120	@ 0x78
     ce0:	0a000002 	beq	cf0 <printf+0xdc>
     ce4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ce8:	e3530070 	cmp	r3, #112	@ 0x70
     cec:	1a00000a 	bne	d1c <printf+0x108>
     cf0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cf4:	e5933000 	ldr	r3, [r3]
     cf8:	e1a01003 	mov	r1, r3
     cfc:	e3a03000 	mov	r3, #0
     d00:	e3a02010 	mov	r2, #16
     d04:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d08:	ebffff73 	bl	adc <printint>
     d0c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d10:	e2833004 	add	r3, r3, #4
     d14:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d18:	ea000039 	b	e04 <printf+0x1f0>
     d1c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d20:	e3530073 	cmp	r3, #115	@ 0x73
     d24:	1a000018 	bne	d8c <printf+0x178>
     d28:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d2c:	e5933000 	ldr	r3, [r3]
     d30:	e50b300c 	str	r3, [fp, #-12]
     d34:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d38:	e2833004 	add	r3, r3, #4
     d3c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d40:	e51b300c 	ldr	r3, [fp, #-12]
     d44:	e3530000 	cmp	r3, #0
     d48:	1a00000a 	bne	d78 <printf+0x164>
     d4c:	e59f30f4 	ldr	r3, [pc, #244]	@ e48 <printf+0x234>
     d50:	e50b300c 	str	r3, [fp, #-12]
     d54:	ea000007 	b	d78 <printf+0x164>
     d58:	e51b300c 	ldr	r3, [fp, #-12]
     d5c:	e5d33000 	ldrb	r3, [r3]
     d60:	e1a01003 	mov	r1, r3
     d64:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d68:	ebffff4d 	bl	aa4 <putc>
     d6c:	e51b300c 	ldr	r3, [fp, #-12]
     d70:	e2833001 	add	r3, r3, #1
     d74:	e50b300c 	str	r3, [fp, #-12]
     d78:	e51b300c 	ldr	r3, [fp, #-12]
     d7c:	e5d33000 	ldrb	r3, [r3]
     d80:	e3530000 	cmp	r3, #0
     d84:	1afffff3 	bne	d58 <printf+0x144>
     d88:	ea00001d 	b	e04 <printf+0x1f0>
     d8c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d90:	e3530063 	cmp	r3, #99	@ 0x63
     d94:	1a000009 	bne	dc0 <printf+0x1ac>
     d98:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d9c:	e5933000 	ldr	r3, [r3]
     da0:	e6ef3073 	uxtb	r3, r3
     da4:	e1a01003 	mov	r1, r3
     da8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     dac:	ebffff3c 	bl	aa4 <putc>
     db0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     db4:	e2833004 	add	r3, r3, #4
     db8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     dbc:	ea000010 	b	e04 <printf+0x1f0>
     dc0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     dc4:	e3530025 	cmp	r3, #37	@ 0x25
     dc8:	1a000005 	bne	de4 <printf+0x1d0>
     dcc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     dd0:	e6ef3073 	uxtb	r3, r3
     dd4:	e1a01003 	mov	r1, r3
     dd8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ddc:	ebffff30 	bl	aa4 <putc>
     de0:	ea000007 	b	e04 <printf+0x1f0>
     de4:	e3a01025 	mov	r1, #37	@ 0x25
     de8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     dec:	ebffff2c 	bl	aa4 <putc>
     df0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     df4:	e6ef3073 	uxtb	r3, r3
     df8:	e1a01003 	mov	r1, r3
     dfc:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e00:	ebffff27 	bl	aa4 <putc>
     e04:	e3a03000 	mov	r3, #0
     e08:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     e0c:	e51b3010 	ldr	r3, [fp, #-16]
     e10:	e2833001 	add	r3, r3, #1
     e14:	e50b3010 	str	r3, [fp, #-16]
     e18:	e59b2004 	ldr	r2, [fp, #4]
     e1c:	e51b3010 	ldr	r3, [fp, #-16]
     e20:	e0823003 	add	r3, r2, r3
     e24:	e5d33000 	ldrb	r3, [r3]
     e28:	e3530000 	cmp	r3, #0
     e2c:	1affff84 	bne	c44 <printf+0x30>
     e30:	e1a00000 	nop			@ (mov r0, r0)
     e34:	e1a00000 	nop			@ (mov r0, r0)
     e38:	e24bd004 	sub	sp, fp, #4
     e3c:	e8bd4800 	pop	{fp, lr}
     e40:	e28dd00c 	add	sp, sp, #12
     e44:	e12fff1e 	bx	lr
     e48:	00001334 	.word	0x00001334

00000e4c <free>:
     e4c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     e50:	e28db000 	add	fp, sp, #0
     e54:	e24dd014 	sub	sp, sp, #20
     e58:	e50b0010 	str	r0, [fp, #-16]
     e5c:	e51b3010 	ldr	r3, [fp, #-16]
     e60:	e2433008 	sub	r3, r3, #8
     e64:	e50b300c 	str	r3, [fp, #-12]
     e68:	e59f3154 	ldr	r3, [pc, #340]	@ fc4 <free+0x178>
     e6c:	e5933000 	ldr	r3, [r3]
     e70:	e50b3008 	str	r3, [fp, #-8]
     e74:	ea000010 	b	ebc <free+0x70>
     e78:	e51b3008 	ldr	r3, [fp, #-8]
     e7c:	e5933000 	ldr	r3, [r3]
     e80:	e51b2008 	ldr	r2, [fp, #-8]
     e84:	e1520003 	cmp	r2, r3
     e88:	3a000008 	bcc	eb0 <free+0x64>
     e8c:	e51b200c 	ldr	r2, [fp, #-12]
     e90:	e51b3008 	ldr	r3, [fp, #-8]
     e94:	e1520003 	cmp	r2, r3
     e98:	8a000010 	bhi	ee0 <free+0x94>
     e9c:	e51b3008 	ldr	r3, [fp, #-8]
     ea0:	e5933000 	ldr	r3, [r3]
     ea4:	e51b200c 	ldr	r2, [fp, #-12]
     ea8:	e1520003 	cmp	r2, r3
     eac:	3a00000b 	bcc	ee0 <free+0x94>
     eb0:	e51b3008 	ldr	r3, [fp, #-8]
     eb4:	e5933000 	ldr	r3, [r3]
     eb8:	e50b3008 	str	r3, [fp, #-8]
     ebc:	e51b200c 	ldr	r2, [fp, #-12]
     ec0:	e51b3008 	ldr	r3, [fp, #-8]
     ec4:	e1520003 	cmp	r2, r3
     ec8:	9affffea 	bls	e78 <free+0x2c>
     ecc:	e51b3008 	ldr	r3, [fp, #-8]
     ed0:	e5933000 	ldr	r3, [r3]
     ed4:	e51b200c 	ldr	r2, [fp, #-12]
     ed8:	e1520003 	cmp	r2, r3
     edc:	2affffe5 	bcs	e78 <free+0x2c>
     ee0:	e51b300c 	ldr	r3, [fp, #-12]
     ee4:	e5933004 	ldr	r3, [r3, #4]
     ee8:	e1a03183 	lsl	r3, r3, #3
     eec:	e51b200c 	ldr	r2, [fp, #-12]
     ef0:	e0822003 	add	r2, r2, r3
     ef4:	e51b3008 	ldr	r3, [fp, #-8]
     ef8:	e5933000 	ldr	r3, [r3]
     efc:	e1520003 	cmp	r2, r3
     f00:	1a00000d 	bne	f3c <free+0xf0>
     f04:	e51b300c 	ldr	r3, [fp, #-12]
     f08:	e5932004 	ldr	r2, [r3, #4]
     f0c:	e51b3008 	ldr	r3, [fp, #-8]
     f10:	e5933000 	ldr	r3, [r3]
     f14:	e5933004 	ldr	r3, [r3, #4]
     f18:	e0822003 	add	r2, r2, r3
     f1c:	e51b300c 	ldr	r3, [fp, #-12]
     f20:	e5832004 	str	r2, [r3, #4]
     f24:	e51b3008 	ldr	r3, [fp, #-8]
     f28:	e5933000 	ldr	r3, [r3]
     f2c:	e5932000 	ldr	r2, [r3]
     f30:	e51b300c 	ldr	r3, [fp, #-12]
     f34:	e5832000 	str	r2, [r3]
     f38:	ea000003 	b	f4c <free+0x100>
     f3c:	e51b3008 	ldr	r3, [fp, #-8]
     f40:	e5932000 	ldr	r2, [r3]
     f44:	e51b300c 	ldr	r3, [fp, #-12]
     f48:	e5832000 	str	r2, [r3]
     f4c:	e51b3008 	ldr	r3, [fp, #-8]
     f50:	e5933004 	ldr	r3, [r3, #4]
     f54:	e1a03183 	lsl	r3, r3, #3
     f58:	e51b2008 	ldr	r2, [fp, #-8]
     f5c:	e0823003 	add	r3, r2, r3
     f60:	e51b200c 	ldr	r2, [fp, #-12]
     f64:	e1520003 	cmp	r2, r3
     f68:	1a00000b 	bne	f9c <free+0x150>
     f6c:	e51b3008 	ldr	r3, [fp, #-8]
     f70:	e5932004 	ldr	r2, [r3, #4]
     f74:	e51b300c 	ldr	r3, [fp, #-12]
     f78:	e5933004 	ldr	r3, [r3, #4]
     f7c:	e0822003 	add	r2, r2, r3
     f80:	e51b3008 	ldr	r3, [fp, #-8]
     f84:	e5832004 	str	r2, [r3, #4]
     f88:	e51b300c 	ldr	r3, [fp, #-12]
     f8c:	e5932000 	ldr	r2, [r3]
     f90:	e51b3008 	ldr	r3, [fp, #-8]
     f94:	e5832000 	str	r2, [r3]
     f98:	ea000002 	b	fa8 <free+0x15c>
     f9c:	e51b3008 	ldr	r3, [fp, #-8]
     fa0:	e51b200c 	ldr	r2, [fp, #-12]
     fa4:	e5832000 	str	r2, [r3]
     fa8:	e59f2014 	ldr	r2, [pc, #20]	@ fc4 <free+0x178>
     fac:	e51b3008 	ldr	r3, [fp, #-8]
     fb0:	e5823000 	str	r3, [r2]
     fb4:	e1a00000 	nop			@ (mov r0, r0)
     fb8:	e28bd000 	add	sp, fp, #0
     fbc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     fc0:	e12fff1e 	bx	lr
     fc4:	00001358 	.word	0x00001358

00000fc8 <morecore>:
     fc8:	e92d4800 	push	{fp, lr}
     fcc:	e28db004 	add	fp, sp, #4
     fd0:	e24dd010 	sub	sp, sp, #16
     fd4:	e50b0010 	str	r0, [fp, #-16]
     fd8:	e51b3010 	ldr	r3, [fp, #-16]
     fdc:	e3530a01 	cmp	r3, #4096	@ 0x1000
     fe0:	2a000001 	bcs	fec <morecore+0x24>
     fe4:	e3a03a01 	mov	r3, #4096	@ 0x1000
     fe8:	e50b3010 	str	r3, [fp, #-16]
     fec:	e51b3010 	ldr	r3, [fp, #-16]
     ff0:	e1a03183 	lsl	r3, r3, #3
     ff4:	e1a00003 	mov	r0, r3
     ff8:	ebfffe6a 	bl	9a8 <sbrk>
     ffc:	e50b0008 	str	r0, [fp, #-8]
    1000:	e51b3008 	ldr	r3, [fp, #-8]
    1004:	e3730001 	cmn	r3, #1
    1008:	1a000001 	bne	1014 <morecore+0x4c>
    100c:	e3a03000 	mov	r3, #0
    1010:	ea00000a 	b	1040 <morecore+0x78>
    1014:	e51b3008 	ldr	r3, [fp, #-8]
    1018:	e50b300c 	str	r3, [fp, #-12]
    101c:	e51b300c 	ldr	r3, [fp, #-12]
    1020:	e51b2010 	ldr	r2, [fp, #-16]
    1024:	e5832004 	str	r2, [r3, #4]
    1028:	e51b300c 	ldr	r3, [fp, #-12]
    102c:	e2833008 	add	r3, r3, #8
    1030:	e1a00003 	mov	r0, r3
    1034:	ebffff84 	bl	e4c <free>
    1038:	e59f300c 	ldr	r3, [pc, #12]	@ 104c <morecore+0x84>
    103c:	e5933000 	ldr	r3, [r3]
    1040:	e1a00003 	mov	r0, r3
    1044:	e24bd004 	sub	sp, fp, #4
    1048:	e8bd8800 	pop	{fp, pc}
    104c:	00001358 	.word	0x00001358

00001050 <malloc>:
    1050:	e92d4800 	push	{fp, lr}
    1054:	e28db004 	add	fp, sp, #4
    1058:	e24dd018 	sub	sp, sp, #24
    105c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1060:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1064:	e2833007 	add	r3, r3, #7
    1068:	e1a031a3 	lsr	r3, r3, #3
    106c:	e2833001 	add	r3, r3, #1
    1070:	e50b3010 	str	r3, [fp, #-16]
    1074:	e59f3134 	ldr	r3, [pc, #308]	@ 11b0 <malloc+0x160>
    1078:	e5933000 	ldr	r3, [r3]
    107c:	e50b300c 	str	r3, [fp, #-12]
    1080:	e51b300c 	ldr	r3, [fp, #-12]
    1084:	e3530000 	cmp	r3, #0
    1088:	1a00000b 	bne	10bc <malloc+0x6c>
    108c:	e59f3120 	ldr	r3, [pc, #288]	@ 11b4 <malloc+0x164>
    1090:	e50b300c 	str	r3, [fp, #-12]
    1094:	e59f2114 	ldr	r2, [pc, #276]	@ 11b0 <malloc+0x160>
    1098:	e51b300c 	ldr	r3, [fp, #-12]
    109c:	e5823000 	str	r3, [r2]
    10a0:	e59f3108 	ldr	r3, [pc, #264]	@ 11b0 <malloc+0x160>
    10a4:	e5933000 	ldr	r3, [r3]
    10a8:	e59f2104 	ldr	r2, [pc, #260]	@ 11b4 <malloc+0x164>
    10ac:	e5823000 	str	r3, [r2]
    10b0:	e59f30fc 	ldr	r3, [pc, #252]	@ 11b4 <malloc+0x164>
    10b4:	e3a02000 	mov	r2, #0
    10b8:	e5832004 	str	r2, [r3, #4]
    10bc:	e51b300c 	ldr	r3, [fp, #-12]
    10c0:	e5933000 	ldr	r3, [r3]
    10c4:	e50b3008 	str	r3, [fp, #-8]
    10c8:	e51b3008 	ldr	r3, [fp, #-8]
    10cc:	e5933004 	ldr	r3, [r3, #4]
    10d0:	e51b2010 	ldr	r2, [fp, #-16]
    10d4:	e1520003 	cmp	r2, r3
    10d8:	8a00001e 	bhi	1158 <malloc+0x108>
    10dc:	e51b3008 	ldr	r3, [fp, #-8]
    10e0:	e5933004 	ldr	r3, [r3, #4]
    10e4:	e51b2010 	ldr	r2, [fp, #-16]
    10e8:	e1520003 	cmp	r2, r3
    10ec:	1a000004 	bne	1104 <malloc+0xb4>
    10f0:	e51b3008 	ldr	r3, [fp, #-8]
    10f4:	e5932000 	ldr	r2, [r3]
    10f8:	e51b300c 	ldr	r3, [fp, #-12]
    10fc:	e5832000 	str	r2, [r3]
    1100:	ea00000e 	b	1140 <malloc+0xf0>
    1104:	e51b3008 	ldr	r3, [fp, #-8]
    1108:	e5932004 	ldr	r2, [r3, #4]
    110c:	e51b3010 	ldr	r3, [fp, #-16]
    1110:	e0422003 	sub	r2, r2, r3
    1114:	e51b3008 	ldr	r3, [fp, #-8]
    1118:	e5832004 	str	r2, [r3, #4]
    111c:	e51b3008 	ldr	r3, [fp, #-8]
    1120:	e5933004 	ldr	r3, [r3, #4]
    1124:	e1a03183 	lsl	r3, r3, #3
    1128:	e51b2008 	ldr	r2, [fp, #-8]
    112c:	e0823003 	add	r3, r2, r3
    1130:	e50b3008 	str	r3, [fp, #-8]
    1134:	e51b3008 	ldr	r3, [fp, #-8]
    1138:	e51b2010 	ldr	r2, [fp, #-16]
    113c:	e5832004 	str	r2, [r3, #4]
    1140:	e59f2068 	ldr	r2, [pc, #104]	@ 11b0 <malloc+0x160>
    1144:	e51b300c 	ldr	r3, [fp, #-12]
    1148:	e5823000 	str	r3, [r2]
    114c:	e51b3008 	ldr	r3, [fp, #-8]
    1150:	e2833008 	add	r3, r3, #8
    1154:	ea000012 	b	11a4 <malloc+0x154>
    1158:	e59f3050 	ldr	r3, [pc, #80]	@ 11b0 <malloc+0x160>
    115c:	e5933000 	ldr	r3, [r3]
    1160:	e51b2008 	ldr	r2, [fp, #-8]
    1164:	e1520003 	cmp	r2, r3
    1168:	1a000007 	bne	118c <malloc+0x13c>
    116c:	e51b0010 	ldr	r0, [fp, #-16]
    1170:	ebffff94 	bl	fc8 <morecore>
    1174:	e50b0008 	str	r0, [fp, #-8]
    1178:	e51b3008 	ldr	r3, [fp, #-8]
    117c:	e3530000 	cmp	r3, #0
    1180:	1a000001 	bne	118c <malloc+0x13c>
    1184:	e3a03000 	mov	r3, #0
    1188:	ea000005 	b	11a4 <malloc+0x154>
    118c:	e51b3008 	ldr	r3, [fp, #-8]
    1190:	e50b300c 	str	r3, [fp, #-12]
    1194:	e51b3008 	ldr	r3, [fp, #-8]
    1198:	e5933000 	ldr	r3, [r3]
    119c:	e50b3008 	str	r3, [fp, #-8]
    11a0:	eaffffc8 	b	10c8 <malloc+0x78>
    11a4:	e1a00003 	mov	r0, r3
    11a8:	e24bd004 	sub	sp, fp, #4
    11ac:	e8bd8800 	pop	{fp, pc}
    11b0:	00001358 	.word	0x00001358
    11b4:	00001350 	.word	0x00001350

000011b8 <__udivsi3>:
    11b8:	e2512001 	subs	r2, r1, #1
    11bc:	012fff1e 	bxeq	lr
    11c0:	3a000036 	bcc	12a0 <__udivsi3+0xe8>
    11c4:	e1500001 	cmp	r0, r1
    11c8:	9a000022 	bls	1258 <__udivsi3+0xa0>
    11cc:	e1110002 	tst	r1, r2
    11d0:	0a000023 	beq	1264 <__udivsi3+0xac>
    11d4:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    11d8:	01a01181 	lsleq	r1, r1, #3
    11dc:	03a03008 	moveq	r3, #8
    11e0:	13a03001 	movne	r3, #1
    11e4:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    11e8:	31510000 	cmpcc	r1, r0
    11ec:	31a01201 	lslcc	r1, r1, #4
    11f0:	31a03203 	lslcc	r3, r3, #4
    11f4:	3afffffa 	bcc	11e4 <__udivsi3+0x2c>
    11f8:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    11fc:	31510000 	cmpcc	r1, r0
    1200:	31a01081 	lslcc	r1, r1, #1
    1204:	31a03083 	lslcc	r3, r3, #1
    1208:	3afffffa 	bcc	11f8 <__udivsi3+0x40>
    120c:	e3a02000 	mov	r2, #0
    1210:	e1500001 	cmp	r0, r1
    1214:	20400001 	subcs	r0, r0, r1
    1218:	21822003 	orrcs	r2, r2, r3
    121c:	e15000a1 	cmp	r0, r1, lsr #1
    1220:	204000a1 	subcs	r0, r0, r1, lsr #1
    1224:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1228:	e1500121 	cmp	r0, r1, lsr #2
    122c:	20400121 	subcs	r0, r0, r1, lsr #2
    1230:	21822123 	orrcs	r2, r2, r3, lsr #2
    1234:	e15001a1 	cmp	r0, r1, lsr #3
    1238:	204001a1 	subcs	r0, r0, r1, lsr #3
    123c:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1240:	e3500000 	cmp	r0, #0
    1244:	11b03223 	lsrsne	r3, r3, #4
    1248:	11a01221 	lsrne	r1, r1, #4
    124c:	1affffef 	bne	1210 <__udivsi3+0x58>
    1250:	e1a00002 	mov	r0, r2
    1254:	e12fff1e 	bx	lr
    1258:	03a00001 	moveq	r0, #1
    125c:	13a00000 	movne	r0, #0
    1260:	e12fff1e 	bx	lr
    1264:	e3510801 	cmp	r1, #65536	@ 0x10000
    1268:	21a01821 	lsrcs	r1, r1, #16
    126c:	23a02010 	movcs	r2, #16
    1270:	33a02000 	movcc	r2, #0
    1274:	e3510c01 	cmp	r1, #256	@ 0x100
    1278:	21a01421 	lsrcs	r1, r1, #8
    127c:	22822008 	addcs	r2, r2, #8
    1280:	e3510010 	cmp	r1, #16
    1284:	21a01221 	lsrcs	r1, r1, #4
    1288:	22822004 	addcs	r2, r2, #4
    128c:	e3510004 	cmp	r1, #4
    1290:	82822003 	addhi	r2, r2, #3
    1294:	908220a1 	addls	r2, r2, r1, lsr #1
    1298:	e1a00230 	lsr	r0, r0, r2
    129c:	e12fff1e 	bx	lr
    12a0:	e3500000 	cmp	r0, #0
    12a4:	13e00000 	mvnne	r0, #0
    12a8:	ea000007 	b	12cc <__aeabi_idiv0>

000012ac <__aeabi_uidivmod>:
    12ac:	e3510000 	cmp	r1, #0
    12b0:	0afffffa 	beq	12a0 <__udivsi3+0xe8>
    12b4:	e92d4003 	push	{r0, r1, lr}
    12b8:	ebffffbe 	bl	11b8 <__udivsi3>
    12bc:	e8bd4006 	pop	{r1, r2, lr}
    12c0:	e0030092 	mul	r3, r2, r0
    12c4:	e0411003 	sub	r1, r1, r3
    12c8:	e12fff1e 	bx	lr

000012cc <__aeabi_idiv0>:
    12cc:	e12fff1e 	bx	lr
