
_lotterystats:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4830 	push	{r4, r5, fp, lr}
       4:	e28db00c 	add	fp, sp, #12
       8:	e24dd028 	sub	sp, sp, #40	@ 0x28
       c:	e59f2100 	ldr	r2, [pc, #256]	@ 114 <main+0x114>
      10:	e24b3030 	sub	r3, fp, #48	@ 0x30
      14:	e8920007 	ldm	r2, {r0, r1, r2}
      18:	e8830007 	stm	r3, {r0, r1, r2}
      1c:	e3a03000 	mov	r3, #0
      20:	e50b3010 	str	r3, [fp, #-16]
      24:	ea000029 	b	d0 <main+0xd0>
      28:	eb00019f 	bl	6ac <fork>
      2c:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
      30:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
      34:	e3530000 	cmp	r3, #0
      38:	1a000021 	bne	c4 <main+0xc4>
      3c:	eb000233 	bl	910 <getpid>
      40:	e1a02000 	mov	r2, r0
      44:	e51b3010 	ldr	r3, [fp, #-16]
      48:	e1a03103 	lsl	r3, r3, #2
      4c:	e243300c 	sub	r3, r3, #12
      50:	e083300b 	add	r3, r3, fp
      54:	e5133024 	ldr	r3, [r3, #-36]	@ 0xffffffdc
      58:	e1a01003 	mov	r1, r3
      5c:	e1a00002 	mov	r0, r2
      60:	eb000257 	bl	9c4 <settickets>
      64:	e3a02000 	mov	r2, #0
      68:	e3a03000 	mov	r3, #0
      6c:	e14b21fc 	strd	r2, [fp, #-28]	@ 0xffffffe4
      70:	ea000003 	b	84 <main+0x84>
      74:	e14b21dc 	ldrd	r2, [fp, #-28]	@ 0xffffffe4
      78:	e2924001 	adds	r4, r2, #1
      7c:	e2a35000 	adc	r5, r3, #0
      80:	e14b41fc 	strd	r4, [fp, #-28]	@ 0xffffffe4
      84:	e14b21dc 	ldrd	r2, [fp, #-28]	@ 0xffffffe4
      88:	e59f1088 	ldr	r1, [pc, #136]	@ 118 <main+0x118>
      8c:	e1520001 	cmp	r2, r1
      90:	e2d33000 	sbcs	r3, r3, #0
      94:	bafffff6 	blt	74 <main+0x74>
      98:	eb00021c 	bl	910 <getpid>
      9c:	e1a02000 	mov	r2, r0
      a0:	e51b3010 	ldr	r3, [fp, #-16]
      a4:	e1a03103 	lsl	r3, r3, #2
      a8:	e243300c 	sub	r3, r3, #12
      ac:	e083300b 	add	r3, r3, fp
      b0:	e5133024 	ldr	r3, [r3, #-36]	@ 0xffffffdc
      b4:	e59f1060 	ldr	r1, [pc, #96]	@ 11c <main+0x11c>
      b8:	e3a00001 	mov	r0, #1
      bc:	eb0002b7 	bl	ba0 <printf>
      c0:	eb000182 	bl	6d0 <exit>
      c4:	e51b3010 	ldr	r3, [fp, #-16]
      c8:	e2833001 	add	r3, r3, #1
      cc:	e50b3010 	str	r3, [fp, #-16]
      d0:	e51b3010 	ldr	r3, [fp, #-16]
      d4:	e3530002 	cmp	r3, #2
      d8:	daffffd2 	ble	28 <main+0x28>
      dc:	e3a03000 	mov	r3, #0
      e0:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
      e4:	ea000003 	b	f8 <main+0xf8>
      e8:	eb000181 	bl	6f4 <wait>
      ec:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
      f0:	e2833001 	add	r3, r3, #1
      f4:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
      f8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
      fc:	e3530002 	cmp	r3, #2
     100:	dafffff8 	ble	e8 <main+0xe8>
     104:	e59f1014 	ldr	r1, [pc, #20]	@ 120 <main+0x120>
     108:	e3a00001 	mov	r0, #1
     10c:	eb0002a3 	bl	ba0 <printf>
     110:	eb00016e 	bl	6d0 <exit>
     114:	00001290 	.word	0x00001290
     118:	00989680 	.word	0x00989680
     11c:	0000125c 	.word	0x0000125c
     120:	00001278 	.word	0x00001278

00000124 <strcpy>:
     124:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     128:	e28db000 	add	fp, sp, #0
     12c:	e24dd014 	sub	sp, sp, #20
     130:	e50b0010 	str	r0, [fp, #-16]
     134:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     138:	e51b3010 	ldr	r3, [fp, #-16]
     13c:	e50b3008 	str	r3, [fp, #-8]
     140:	e1a00000 	nop			@ (mov r0, r0)
     144:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     148:	e2823001 	add	r3, r2, #1
     14c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     150:	e51b3010 	ldr	r3, [fp, #-16]
     154:	e2831001 	add	r1, r3, #1
     158:	e50b1010 	str	r1, [fp, #-16]
     15c:	e5d22000 	ldrb	r2, [r2]
     160:	e5c32000 	strb	r2, [r3]
     164:	e5d33000 	ldrb	r3, [r3]
     168:	e3530000 	cmp	r3, #0
     16c:	1afffff4 	bne	144 <strcpy+0x20>
     170:	e51b3008 	ldr	r3, [fp, #-8]
     174:	e1a00003 	mov	r0, r3
     178:	e28bd000 	add	sp, fp, #0
     17c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     180:	e12fff1e 	bx	lr

00000184 <strcmp>:
     184:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     188:	e28db000 	add	fp, sp, #0
     18c:	e24dd00c 	sub	sp, sp, #12
     190:	e50b0008 	str	r0, [fp, #-8]
     194:	e50b100c 	str	r1, [fp, #-12]
     198:	ea000005 	b	1b4 <strcmp+0x30>
     19c:	e51b3008 	ldr	r3, [fp, #-8]
     1a0:	e2833001 	add	r3, r3, #1
     1a4:	e50b3008 	str	r3, [fp, #-8]
     1a8:	e51b300c 	ldr	r3, [fp, #-12]
     1ac:	e2833001 	add	r3, r3, #1
     1b0:	e50b300c 	str	r3, [fp, #-12]
     1b4:	e51b3008 	ldr	r3, [fp, #-8]
     1b8:	e5d33000 	ldrb	r3, [r3]
     1bc:	e3530000 	cmp	r3, #0
     1c0:	0a000005 	beq	1dc <strcmp+0x58>
     1c4:	e51b3008 	ldr	r3, [fp, #-8]
     1c8:	e5d32000 	ldrb	r2, [r3]
     1cc:	e51b300c 	ldr	r3, [fp, #-12]
     1d0:	e5d33000 	ldrb	r3, [r3]
     1d4:	e1520003 	cmp	r2, r3
     1d8:	0affffef 	beq	19c <strcmp+0x18>
     1dc:	e51b3008 	ldr	r3, [fp, #-8]
     1e0:	e5d33000 	ldrb	r3, [r3]
     1e4:	e1a02003 	mov	r2, r3
     1e8:	e51b300c 	ldr	r3, [fp, #-12]
     1ec:	e5d33000 	ldrb	r3, [r3]
     1f0:	e0423003 	sub	r3, r2, r3
     1f4:	e1a00003 	mov	r0, r3
     1f8:	e28bd000 	add	sp, fp, #0
     1fc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     200:	e12fff1e 	bx	lr

00000204 <strlen>:
     204:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     208:	e28db000 	add	fp, sp, #0
     20c:	e24dd014 	sub	sp, sp, #20
     210:	e50b0010 	str	r0, [fp, #-16]
     214:	e3a03000 	mov	r3, #0
     218:	e50b3008 	str	r3, [fp, #-8]
     21c:	ea000002 	b	22c <strlen+0x28>
     220:	e51b3008 	ldr	r3, [fp, #-8]
     224:	e2833001 	add	r3, r3, #1
     228:	e50b3008 	str	r3, [fp, #-8]
     22c:	e51b3008 	ldr	r3, [fp, #-8]
     230:	e51b2010 	ldr	r2, [fp, #-16]
     234:	e0823003 	add	r3, r2, r3
     238:	e5d33000 	ldrb	r3, [r3]
     23c:	e3530000 	cmp	r3, #0
     240:	1afffff6 	bne	220 <strlen+0x1c>
     244:	e51b3008 	ldr	r3, [fp, #-8]
     248:	e1a00003 	mov	r0, r3
     24c:	e28bd000 	add	sp, fp, #0
     250:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     254:	e12fff1e 	bx	lr

00000258 <memset>:
     258:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     25c:	e28db000 	add	fp, sp, #0
     260:	e24dd024 	sub	sp, sp, #36	@ 0x24
     264:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     268:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     26c:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     270:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     274:	e50b3008 	str	r3, [fp, #-8]
     278:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     27c:	e54b300d 	strb	r3, [fp, #-13]
     280:	e55b200d 	ldrb	r2, [fp, #-13]
     284:	e1a03002 	mov	r3, r2
     288:	e1a03403 	lsl	r3, r3, #8
     28c:	e0833002 	add	r3, r3, r2
     290:	e1a03803 	lsl	r3, r3, #16
     294:	e1a02003 	mov	r2, r3
     298:	e55b300d 	ldrb	r3, [fp, #-13]
     29c:	e1a03403 	lsl	r3, r3, #8
     2a0:	e1822003 	orr	r2, r2, r3
     2a4:	e55b300d 	ldrb	r3, [fp, #-13]
     2a8:	e1823003 	orr	r3, r2, r3
     2ac:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     2b0:	ea000008 	b	2d8 <memset+0x80>
     2b4:	e51b3008 	ldr	r3, [fp, #-8]
     2b8:	e55b200d 	ldrb	r2, [fp, #-13]
     2bc:	e5c32000 	strb	r2, [r3]
     2c0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2c4:	e2433001 	sub	r3, r3, #1
     2c8:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     2cc:	e51b3008 	ldr	r3, [fp, #-8]
     2d0:	e2833001 	add	r3, r3, #1
     2d4:	e50b3008 	str	r3, [fp, #-8]
     2d8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2dc:	e3530000 	cmp	r3, #0
     2e0:	0a000003 	beq	2f4 <memset+0x9c>
     2e4:	e51b3008 	ldr	r3, [fp, #-8]
     2e8:	e2033003 	and	r3, r3, #3
     2ec:	e3530000 	cmp	r3, #0
     2f0:	1affffef 	bne	2b4 <memset+0x5c>
     2f4:	e51b3008 	ldr	r3, [fp, #-8]
     2f8:	e50b300c 	str	r3, [fp, #-12]
     2fc:	ea000008 	b	324 <memset+0xcc>
     300:	e51b300c 	ldr	r3, [fp, #-12]
     304:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     308:	e5832000 	str	r2, [r3]
     30c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     310:	e2433004 	sub	r3, r3, #4
     314:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     318:	e51b300c 	ldr	r3, [fp, #-12]
     31c:	e2833004 	add	r3, r3, #4
     320:	e50b300c 	str	r3, [fp, #-12]
     324:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     328:	e3530003 	cmp	r3, #3
     32c:	8afffff3 	bhi	300 <memset+0xa8>
     330:	e51b300c 	ldr	r3, [fp, #-12]
     334:	e50b3008 	str	r3, [fp, #-8]
     338:	ea000008 	b	360 <memset+0x108>
     33c:	e51b3008 	ldr	r3, [fp, #-8]
     340:	e55b200d 	ldrb	r2, [fp, #-13]
     344:	e5c32000 	strb	r2, [r3]
     348:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     34c:	e2433001 	sub	r3, r3, #1
     350:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     354:	e51b3008 	ldr	r3, [fp, #-8]
     358:	e2833001 	add	r3, r3, #1
     35c:	e50b3008 	str	r3, [fp, #-8]
     360:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     364:	e3530000 	cmp	r3, #0
     368:	1afffff3 	bne	33c <memset+0xe4>
     36c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     370:	e1a00003 	mov	r0, r3
     374:	e28bd000 	add	sp, fp, #0
     378:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     37c:	e12fff1e 	bx	lr

00000380 <gets>:
     380:	e92d4800 	push	{fp, lr}
     384:	e28db004 	add	fp, sp, #4
     388:	e24dd018 	sub	sp, sp, #24
     38c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     390:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     394:	e3a03000 	mov	r3, #0
     398:	e50b3008 	str	r3, [fp, #-8]
     39c:	ea000016 	b	3fc <gets+0x7c>
     3a0:	e24b300d 	sub	r3, fp, #13
     3a4:	e3a02001 	mov	r2, #1
     3a8:	e1a01003 	mov	r1, r3
     3ac:	e3a00000 	mov	r0, #0
     3b0:	eb0000e1 	bl	73c <read>
     3b4:	e50b000c 	str	r0, [fp, #-12]
     3b8:	e51b300c 	ldr	r3, [fp, #-12]
     3bc:	e3530000 	cmp	r3, #0
     3c0:	da000013 	ble	414 <gets+0x94>
     3c4:	e51b3008 	ldr	r3, [fp, #-8]
     3c8:	e2832001 	add	r2, r3, #1
     3cc:	e50b2008 	str	r2, [fp, #-8]
     3d0:	e1a02003 	mov	r2, r3
     3d4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3d8:	e0833002 	add	r3, r3, r2
     3dc:	e55b200d 	ldrb	r2, [fp, #-13]
     3e0:	e5c32000 	strb	r2, [r3]
     3e4:	e55b300d 	ldrb	r3, [fp, #-13]
     3e8:	e353000a 	cmp	r3, #10
     3ec:	0a000009 	beq	418 <gets+0x98>
     3f0:	e55b300d 	ldrb	r3, [fp, #-13]
     3f4:	e353000d 	cmp	r3, #13
     3f8:	0a000006 	beq	418 <gets+0x98>
     3fc:	e51b3008 	ldr	r3, [fp, #-8]
     400:	e2833001 	add	r3, r3, #1
     404:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     408:	e1520003 	cmp	r2, r3
     40c:	caffffe3 	bgt	3a0 <gets+0x20>
     410:	ea000000 	b	418 <gets+0x98>
     414:	e1a00000 	nop			@ (mov r0, r0)
     418:	e51b3008 	ldr	r3, [fp, #-8]
     41c:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     420:	e0823003 	add	r3, r2, r3
     424:	e3a02000 	mov	r2, #0
     428:	e5c32000 	strb	r2, [r3]
     42c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     430:	e1a00003 	mov	r0, r3
     434:	e24bd004 	sub	sp, fp, #4
     438:	e8bd8800 	pop	{fp, pc}

0000043c <stat>:
     43c:	e92d4800 	push	{fp, lr}
     440:	e28db004 	add	fp, sp, #4
     444:	e24dd010 	sub	sp, sp, #16
     448:	e50b0010 	str	r0, [fp, #-16]
     44c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     450:	e3a01000 	mov	r1, #0
     454:	e51b0010 	ldr	r0, [fp, #-16]
     458:	eb0000e4 	bl	7f0 <open>
     45c:	e50b0008 	str	r0, [fp, #-8]
     460:	e51b3008 	ldr	r3, [fp, #-8]
     464:	e3530000 	cmp	r3, #0
     468:	aa000001 	bge	474 <stat+0x38>
     46c:	e3e03000 	mvn	r3, #0
     470:	ea000006 	b	490 <stat+0x54>
     474:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     478:	e51b0008 	ldr	r0, [fp, #-8]
     47c:	eb0000f6 	bl	85c <fstat>
     480:	e50b000c 	str	r0, [fp, #-12]
     484:	e51b0008 	ldr	r0, [fp, #-8]
     488:	eb0000bd 	bl	784 <close>
     48c:	e51b300c 	ldr	r3, [fp, #-12]
     490:	e1a00003 	mov	r0, r3
     494:	e24bd004 	sub	sp, fp, #4
     498:	e8bd8800 	pop	{fp, pc}

0000049c <atoi>:
     49c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4a0:	e28db000 	add	fp, sp, #0
     4a4:	e24dd014 	sub	sp, sp, #20
     4a8:	e50b0010 	str	r0, [fp, #-16]
     4ac:	e3a03000 	mov	r3, #0
     4b0:	e50b3008 	str	r3, [fp, #-8]
     4b4:	ea00000c 	b	4ec <atoi+0x50>
     4b8:	e51b2008 	ldr	r2, [fp, #-8]
     4bc:	e1a03002 	mov	r3, r2
     4c0:	e1a03103 	lsl	r3, r3, #2
     4c4:	e0833002 	add	r3, r3, r2
     4c8:	e1a03083 	lsl	r3, r3, #1
     4cc:	e1a01003 	mov	r1, r3
     4d0:	e51b3010 	ldr	r3, [fp, #-16]
     4d4:	e2832001 	add	r2, r3, #1
     4d8:	e50b2010 	str	r2, [fp, #-16]
     4dc:	e5d33000 	ldrb	r3, [r3]
     4e0:	e0813003 	add	r3, r1, r3
     4e4:	e2433030 	sub	r3, r3, #48	@ 0x30
     4e8:	e50b3008 	str	r3, [fp, #-8]
     4ec:	e51b3010 	ldr	r3, [fp, #-16]
     4f0:	e5d33000 	ldrb	r3, [r3]
     4f4:	e353002f 	cmp	r3, #47	@ 0x2f
     4f8:	9a000003 	bls	50c <atoi+0x70>
     4fc:	e51b3010 	ldr	r3, [fp, #-16]
     500:	e5d33000 	ldrb	r3, [r3]
     504:	e3530039 	cmp	r3, #57	@ 0x39
     508:	9affffea 	bls	4b8 <atoi+0x1c>
     50c:	e51b3008 	ldr	r3, [fp, #-8]
     510:	e1a00003 	mov	r0, r3
     514:	e28bd000 	add	sp, fp, #0
     518:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     51c:	e12fff1e 	bx	lr

00000520 <memmove>:
     520:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     524:	e28db000 	add	fp, sp, #0
     528:	e24dd01c 	sub	sp, sp, #28
     52c:	e50b0010 	str	r0, [fp, #-16]
     530:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     534:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     538:	e51b3010 	ldr	r3, [fp, #-16]
     53c:	e50b3008 	str	r3, [fp, #-8]
     540:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     544:	e50b300c 	str	r3, [fp, #-12]
     548:	ea000007 	b	56c <memmove+0x4c>
     54c:	e51b200c 	ldr	r2, [fp, #-12]
     550:	e2823001 	add	r3, r2, #1
     554:	e50b300c 	str	r3, [fp, #-12]
     558:	e51b3008 	ldr	r3, [fp, #-8]
     55c:	e2831001 	add	r1, r3, #1
     560:	e50b1008 	str	r1, [fp, #-8]
     564:	e5d22000 	ldrb	r2, [r2]
     568:	e5c32000 	strb	r2, [r3]
     56c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     570:	e2432001 	sub	r2, r3, #1
     574:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     578:	e3530000 	cmp	r3, #0
     57c:	cafffff2 	bgt	54c <memmove+0x2c>
     580:	e51b3010 	ldr	r3, [fp, #-16]
     584:	e1a00003 	mov	r0, r3
     588:	e28bd000 	add	sp, fp, #0
     58c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     590:	e12fff1e 	bx	lr

00000594 <strncmp>:
     594:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     598:	e28db000 	add	fp, sp, #0
     59c:	e24dd014 	sub	sp, sp, #20
     5a0:	e50b0008 	str	r0, [fp, #-8]
     5a4:	e50b100c 	str	r1, [fp, #-12]
     5a8:	e50b2010 	str	r2, [fp, #-16]
     5ac:	ea000008 	b	5d4 <strncmp+0x40>
     5b0:	e51b3010 	ldr	r3, [fp, #-16]
     5b4:	e2433001 	sub	r3, r3, #1
     5b8:	e50b3010 	str	r3, [fp, #-16]
     5bc:	e51b3008 	ldr	r3, [fp, #-8]
     5c0:	e2833001 	add	r3, r3, #1
     5c4:	e50b3008 	str	r3, [fp, #-8]
     5c8:	e51b300c 	ldr	r3, [fp, #-12]
     5cc:	e2833001 	add	r3, r3, #1
     5d0:	e50b300c 	str	r3, [fp, #-12]
     5d4:	e51b3010 	ldr	r3, [fp, #-16]
     5d8:	e3530000 	cmp	r3, #0
     5dc:	0a000009 	beq	608 <strncmp+0x74>
     5e0:	e51b3008 	ldr	r3, [fp, #-8]
     5e4:	e5d33000 	ldrb	r3, [r3]
     5e8:	e3530000 	cmp	r3, #0
     5ec:	0a000005 	beq	608 <strncmp+0x74>
     5f0:	e51b3008 	ldr	r3, [fp, #-8]
     5f4:	e5d32000 	ldrb	r2, [r3]
     5f8:	e51b300c 	ldr	r3, [fp, #-12]
     5fc:	e5d33000 	ldrb	r3, [r3]
     600:	e1520003 	cmp	r2, r3
     604:	0affffe9 	beq	5b0 <strncmp+0x1c>
     608:	e51b3010 	ldr	r3, [fp, #-16]
     60c:	e3530000 	cmp	r3, #0
     610:	1a000001 	bne	61c <strncmp+0x88>
     614:	e3a03000 	mov	r3, #0
     618:	ea000005 	b	634 <strncmp+0xa0>
     61c:	e51b3008 	ldr	r3, [fp, #-8]
     620:	e5d33000 	ldrb	r3, [r3]
     624:	e1a02003 	mov	r2, r3
     628:	e51b300c 	ldr	r3, [fp, #-12]
     62c:	e5d33000 	ldrb	r3, [r3]
     630:	e0423003 	sub	r3, r2, r3
     634:	e1a00003 	mov	r0, r3
     638:	e28bd000 	add	sp, fp, #0
     63c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     640:	e12fff1e 	bx	lr

00000644 <strchr>:
     644:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     648:	e28db000 	add	fp, sp, #0
     64c:	e24dd00c 	sub	sp, sp, #12
     650:	e50b0008 	str	r0, [fp, #-8]
     654:	e1a03001 	mov	r3, r1
     658:	e54b3009 	strb	r3, [fp, #-9]
     65c:	ea000009 	b	688 <strchr+0x44>
     660:	e51b3008 	ldr	r3, [fp, #-8]
     664:	e5d33000 	ldrb	r3, [r3]
     668:	e55b2009 	ldrb	r2, [fp, #-9]
     66c:	e1520003 	cmp	r2, r3
     670:	1a000001 	bne	67c <strchr+0x38>
     674:	e51b3008 	ldr	r3, [fp, #-8]
     678:	ea000007 	b	69c <strchr+0x58>
     67c:	e51b3008 	ldr	r3, [fp, #-8]
     680:	e2833001 	add	r3, r3, #1
     684:	e50b3008 	str	r3, [fp, #-8]
     688:	e51b3008 	ldr	r3, [fp, #-8]
     68c:	e5d33000 	ldrb	r3, [r3]
     690:	e3530000 	cmp	r3, #0
     694:	1afffff1 	bne	660 <strchr+0x1c>
     698:	e3a03000 	mov	r3, #0
     69c:	e1a00003 	mov	r0, r3
     6a0:	e28bd000 	add	sp, fp, #0
     6a4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     6a8:	e12fff1e 	bx	lr

000006ac <fork>:
     6ac:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6b0:	e1a04003 	mov	r4, r3
     6b4:	e1a03002 	mov	r3, r2
     6b8:	e1a02001 	mov	r2, r1
     6bc:	e1a01000 	mov	r1, r0
     6c0:	e3a00001 	mov	r0, #1
     6c4:	ef000000 	svc	0x00000000
     6c8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6cc:	e12fff1e 	bx	lr

000006d0 <exit>:
     6d0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6d4:	e1a04003 	mov	r4, r3
     6d8:	e1a03002 	mov	r3, r2
     6dc:	e1a02001 	mov	r2, r1
     6e0:	e1a01000 	mov	r1, r0
     6e4:	e3a00002 	mov	r0, #2
     6e8:	ef000000 	svc	0x00000000
     6ec:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6f0:	e12fff1e 	bx	lr

000006f4 <wait>:
     6f4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6f8:	e1a04003 	mov	r4, r3
     6fc:	e1a03002 	mov	r3, r2
     700:	e1a02001 	mov	r2, r1
     704:	e1a01000 	mov	r1, r0
     708:	e3a00003 	mov	r0, #3
     70c:	ef000000 	svc	0x00000000
     710:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     714:	e12fff1e 	bx	lr

00000718 <pipe>:
     718:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     71c:	e1a04003 	mov	r4, r3
     720:	e1a03002 	mov	r3, r2
     724:	e1a02001 	mov	r2, r1
     728:	e1a01000 	mov	r1, r0
     72c:	e3a00004 	mov	r0, #4
     730:	ef000000 	svc	0x00000000
     734:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     738:	e12fff1e 	bx	lr

0000073c <read>:
     73c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     740:	e1a04003 	mov	r4, r3
     744:	e1a03002 	mov	r3, r2
     748:	e1a02001 	mov	r2, r1
     74c:	e1a01000 	mov	r1, r0
     750:	e3a00005 	mov	r0, #5
     754:	ef000000 	svc	0x00000000
     758:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     75c:	e12fff1e 	bx	lr

00000760 <write>:
     760:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     764:	e1a04003 	mov	r4, r3
     768:	e1a03002 	mov	r3, r2
     76c:	e1a02001 	mov	r2, r1
     770:	e1a01000 	mov	r1, r0
     774:	e3a00010 	mov	r0, #16
     778:	ef000000 	svc	0x00000000
     77c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     780:	e12fff1e 	bx	lr

00000784 <close>:
     784:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     788:	e1a04003 	mov	r4, r3
     78c:	e1a03002 	mov	r3, r2
     790:	e1a02001 	mov	r2, r1
     794:	e1a01000 	mov	r1, r0
     798:	e3a00015 	mov	r0, #21
     79c:	ef000000 	svc	0x00000000
     7a0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7a4:	e12fff1e 	bx	lr

000007a8 <kill>:
     7a8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7ac:	e1a04003 	mov	r4, r3
     7b0:	e1a03002 	mov	r3, r2
     7b4:	e1a02001 	mov	r2, r1
     7b8:	e1a01000 	mov	r1, r0
     7bc:	e3a00006 	mov	r0, #6
     7c0:	ef000000 	svc	0x00000000
     7c4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7c8:	e12fff1e 	bx	lr

000007cc <exec>:
     7cc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7d0:	e1a04003 	mov	r4, r3
     7d4:	e1a03002 	mov	r3, r2
     7d8:	e1a02001 	mov	r2, r1
     7dc:	e1a01000 	mov	r1, r0
     7e0:	e3a00007 	mov	r0, #7
     7e4:	ef000000 	svc	0x00000000
     7e8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7ec:	e12fff1e 	bx	lr

000007f0 <open>:
     7f0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7f4:	e1a04003 	mov	r4, r3
     7f8:	e1a03002 	mov	r3, r2
     7fc:	e1a02001 	mov	r2, r1
     800:	e1a01000 	mov	r1, r0
     804:	e3a0000f 	mov	r0, #15
     808:	ef000000 	svc	0x00000000
     80c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     810:	e12fff1e 	bx	lr

00000814 <mknod>:
     814:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     818:	e1a04003 	mov	r4, r3
     81c:	e1a03002 	mov	r3, r2
     820:	e1a02001 	mov	r2, r1
     824:	e1a01000 	mov	r1, r0
     828:	e3a00011 	mov	r0, #17
     82c:	ef000000 	svc	0x00000000
     830:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     834:	e12fff1e 	bx	lr

00000838 <unlink>:
     838:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     83c:	e1a04003 	mov	r4, r3
     840:	e1a03002 	mov	r3, r2
     844:	e1a02001 	mov	r2, r1
     848:	e1a01000 	mov	r1, r0
     84c:	e3a00012 	mov	r0, #18
     850:	ef000000 	svc	0x00000000
     854:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     858:	e12fff1e 	bx	lr

0000085c <fstat>:
     85c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     860:	e1a04003 	mov	r4, r3
     864:	e1a03002 	mov	r3, r2
     868:	e1a02001 	mov	r2, r1
     86c:	e1a01000 	mov	r1, r0
     870:	e3a00008 	mov	r0, #8
     874:	ef000000 	svc	0x00000000
     878:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     87c:	e12fff1e 	bx	lr

00000880 <link>:
     880:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     884:	e1a04003 	mov	r4, r3
     888:	e1a03002 	mov	r3, r2
     88c:	e1a02001 	mov	r2, r1
     890:	e1a01000 	mov	r1, r0
     894:	e3a00013 	mov	r0, #19
     898:	ef000000 	svc	0x00000000
     89c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8a0:	e12fff1e 	bx	lr

000008a4 <mkdir>:
     8a4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8a8:	e1a04003 	mov	r4, r3
     8ac:	e1a03002 	mov	r3, r2
     8b0:	e1a02001 	mov	r2, r1
     8b4:	e1a01000 	mov	r1, r0
     8b8:	e3a00014 	mov	r0, #20
     8bc:	ef000000 	svc	0x00000000
     8c0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8c4:	e12fff1e 	bx	lr

000008c8 <chdir>:
     8c8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8cc:	e1a04003 	mov	r4, r3
     8d0:	e1a03002 	mov	r3, r2
     8d4:	e1a02001 	mov	r2, r1
     8d8:	e1a01000 	mov	r1, r0
     8dc:	e3a00009 	mov	r0, #9
     8e0:	ef000000 	svc	0x00000000
     8e4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8e8:	e12fff1e 	bx	lr

000008ec <dup>:
     8ec:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8f0:	e1a04003 	mov	r4, r3
     8f4:	e1a03002 	mov	r3, r2
     8f8:	e1a02001 	mov	r2, r1
     8fc:	e1a01000 	mov	r1, r0
     900:	e3a0000a 	mov	r0, #10
     904:	ef000000 	svc	0x00000000
     908:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     90c:	e12fff1e 	bx	lr

00000910 <getpid>:
     910:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     914:	e1a04003 	mov	r4, r3
     918:	e1a03002 	mov	r3, r2
     91c:	e1a02001 	mov	r2, r1
     920:	e1a01000 	mov	r1, r0
     924:	e3a0000b 	mov	r0, #11
     928:	ef000000 	svc	0x00000000
     92c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     930:	e12fff1e 	bx	lr

00000934 <sbrk>:
     934:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     938:	e1a04003 	mov	r4, r3
     93c:	e1a03002 	mov	r3, r2
     940:	e1a02001 	mov	r2, r1
     944:	e1a01000 	mov	r1, r0
     948:	e3a0000c 	mov	r0, #12
     94c:	ef000000 	svc	0x00000000
     950:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     954:	e12fff1e 	bx	lr

00000958 <sleep>:
     958:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     95c:	e1a04003 	mov	r4, r3
     960:	e1a03002 	mov	r3, r2
     964:	e1a02001 	mov	r2, r1
     968:	e1a01000 	mov	r1, r0
     96c:	e3a0000d 	mov	r0, #13
     970:	ef000000 	svc	0x00000000
     974:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     978:	e12fff1e 	bx	lr

0000097c <uptime>:
     97c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     980:	e1a04003 	mov	r4, r3
     984:	e1a03002 	mov	r3, r2
     988:	e1a02001 	mov	r2, r1
     98c:	e1a01000 	mov	r1, r0
     990:	e3a0000e 	mov	r0, #14
     994:	ef000000 	svc	0x00000000
     998:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     99c:	e12fff1e 	bx	lr

000009a0 <getprocinfo>:
     9a0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9a4:	e1a04003 	mov	r4, r3
     9a8:	e1a03002 	mov	r3, r2
     9ac:	e1a02001 	mov	r2, r1
     9b0:	e1a01000 	mov	r1, r0
     9b4:	e3a00019 	mov	r0, #25
     9b8:	ef000000 	svc	0x00000000
     9bc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9c0:	e12fff1e 	bx	lr

000009c4 <settickets>:
     9c4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9c8:	e1a04003 	mov	r4, r3
     9cc:	e1a03002 	mov	r3, r2
     9d0:	e1a02001 	mov	r2, r1
     9d4:	e1a01000 	mov	r1, r0
     9d8:	e3a00017 	mov	r0, #23
     9dc:	ef000000 	svc	0x00000000
     9e0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9e4:	e12fff1e 	bx	lr

000009e8 <getpinfo>:
     9e8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9ec:	e1a04003 	mov	r4, r3
     9f0:	e1a03002 	mov	r3, r2
     9f4:	e1a02001 	mov	r2, r1
     9f8:	e1a01000 	mov	r1, r0
     9fc:	e3a00016 	mov	r0, #22
     a00:	ef000000 	svc	0x00000000
     a04:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a08:	e12fff1e 	bx	lr

00000a0c <srand>:
     a0c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a10:	e1a04003 	mov	r4, r3
     a14:	e1a03002 	mov	r3, r2
     a18:	e1a02001 	mov	r2, r1
     a1c:	e1a01000 	mov	r1, r0
     a20:	e3a00018 	mov	r0, #24
     a24:	ef000000 	svc	0x00000000
     a28:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a2c:	e12fff1e 	bx	lr

00000a30 <putc>:
     a30:	e92d4800 	push	{fp, lr}
     a34:	e28db004 	add	fp, sp, #4
     a38:	e24dd008 	sub	sp, sp, #8
     a3c:	e50b0008 	str	r0, [fp, #-8]
     a40:	e1a03001 	mov	r3, r1
     a44:	e54b3009 	strb	r3, [fp, #-9]
     a48:	e24b3009 	sub	r3, fp, #9
     a4c:	e3a02001 	mov	r2, #1
     a50:	e1a01003 	mov	r1, r3
     a54:	e51b0008 	ldr	r0, [fp, #-8]
     a58:	ebffff40 	bl	760 <write>
     a5c:	e1a00000 	nop			@ (mov r0, r0)
     a60:	e24bd004 	sub	sp, fp, #4
     a64:	e8bd8800 	pop	{fp, pc}

00000a68 <printint>:
     a68:	e92d4800 	push	{fp, lr}
     a6c:	e28db004 	add	fp, sp, #4
     a70:	e24dd030 	sub	sp, sp, #48	@ 0x30
     a74:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     a78:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     a7c:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     a80:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     a84:	e3a03000 	mov	r3, #0
     a88:	e50b300c 	str	r3, [fp, #-12]
     a8c:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     a90:	e3530000 	cmp	r3, #0
     a94:	0a000008 	beq	abc <printint+0x54>
     a98:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a9c:	e3530000 	cmp	r3, #0
     aa0:	aa000005 	bge	abc <printint+0x54>
     aa4:	e3a03001 	mov	r3, #1
     aa8:	e50b300c 	str	r3, [fp, #-12]
     aac:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     ab0:	e2633000 	rsb	r3, r3, #0
     ab4:	e50b3010 	str	r3, [fp, #-16]
     ab8:	ea000001 	b	ac4 <printint+0x5c>
     abc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     ac0:	e50b3010 	str	r3, [fp, #-16]
     ac4:	e3a03000 	mov	r3, #0
     ac8:	e50b3008 	str	r3, [fp, #-8]
     acc:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     ad0:	e51b3010 	ldr	r3, [fp, #-16]
     ad4:	e1a01002 	mov	r1, r2
     ad8:	e1a00003 	mov	r0, r3
     adc:	eb0001d5 	bl	1238 <__aeabi_uidivmod>
     ae0:	e1a03001 	mov	r3, r1
     ae4:	e1a01003 	mov	r1, r3
     ae8:	e51b3008 	ldr	r3, [fp, #-8]
     aec:	e2832001 	add	r2, r3, #1
     af0:	e50b2008 	str	r2, [fp, #-8]
     af4:	e59f20a0 	ldr	r2, [pc, #160]	@ b9c <printint+0x134>
     af8:	e7d22001 	ldrb	r2, [r2, r1]
     afc:	e2433004 	sub	r3, r3, #4
     b00:	e083300b 	add	r3, r3, fp
     b04:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     b08:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     b0c:	e1a01003 	mov	r1, r3
     b10:	e51b0010 	ldr	r0, [fp, #-16]
     b14:	eb00018a 	bl	1144 <__udivsi3>
     b18:	e1a03000 	mov	r3, r0
     b1c:	e50b3010 	str	r3, [fp, #-16]
     b20:	e51b3010 	ldr	r3, [fp, #-16]
     b24:	e3530000 	cmp	r3, #0
     b28:	1affffe7 	bne	acc <printint+0x64>
     b2c:	e51b300c 	ldr	r3, [fp, #-12]
     b30:	e3530000 	cmp	r3, #0
     b34:	0a00000e 	beq	b74 <printint+0x10c>
     b38:	e51b3008 	ldr	r3, [fp, #-8]
     b3c:	e2832001 	add	r2, r3, #1
     b40:	e50b2008 	str	r2, [fp, #-8]
     b44:	e2433004 	sub	r3, r3, #4
     b48:	e083300b 	add	r3, r3, fp
     b4c:	e3a0202d 	mov	r2, #45	@ 0x2d
     b50:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     b54:	ea000006 	b	b74 <printint+0x10c>
     b58:	e24b2020 	sub	r2, fp, #32
     b5c:	e51b3008 	ldr	r3, [fp, #-8]
     b60:	e0823003 	add	r3, r2, r3
     b64:	e5d33000 	ldrb	r3, [r3]
     b68:	e1a01003 	mov	r1, r3
     b6c:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     b70:	ebffffae 	bl	a30 <putc>
     b74:	e51b3008 	ldr	r3, [fp, #-8]
     b78:	e2433001 	sub	r3, r3, #1
     b7c:	e50b3008 	str	r3, [fp, #-8]
     b80:	e51b3008 	ldr	r3, [fp, #-8]
     b84:	e3530000 	cmp	r3, #0
     b88:	aafffff2 	bge	b58 <printint+0xf0>
     b8c:	e1a00000 	nop			@ (mov r0, r0)
     b90:	e1a00000 	nop			@ (mov r0, r0)
     b94:	e24bd004 	sub	sp, fp, #4
     b98:	e8bd8800 	pop	{fp, pc}
     b9c:	000012a4 	.word	0x000012a4

00000ba0 <printf>:
     ba0:	e92d000e 	push	{r1, r2, r3}
     ba4:	e92d4800 	push	{fp, lr}
     ba8:	e28db004 	add	fp, sp, #4
     bac:	e24dd024 	sub	sp, sp, #36	@ 0x24
     bb0:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     bb4:	e3a03000 	mov	r3, #0
     bb8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     bbc:	e28b3008 	add	r3, fp, #8
     bc0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     bc4:	e3a03000 	mov	r3, #0
     bc8:	e50b3010 	str	r3, [fp, #-16]
     bcc:	ea000074 	b	da4 <printf+0x204>
     bd0:	e59b2004 	ldr	r2, [fp, #4]
     bd4:	e51b3010 	ldr	r3, [fp, #-16]
     bd8:	e0823003 	add	r3, r2, r3
     bdc:	e5d33000 	ldrb	r3, [r3]
     be0:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     be4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     be8:	e3530000 	cmp	r3, #0
     bec:	1a00000b 	bne	c20 <printf+0x80>
     bf0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bf4:	e3530025 	cmp	r3, #37	@ 0x25
     bf8:	1a000002 	bne	c08 <printf+0x68>
     bfc:	e3a03025 	mov	r3, #37	@ 0x25
     c00:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     c04:	ea000063 	b	d98 <printf+0x1f8>
     c08:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c0c:	e6ef3073 	uxtb	r3, r3
     c10:	e1a01003 	mov	r1, r3
     c14:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c18:	ebffff84 	bl	a30 <putc>
     c1c:	ea00005d 	b	d98 <printf+0x1f8>
     c20:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     c24:	e3530025 	cmp	r3, #37	@ 0x25
     c28:	1a00005a 	bne	d98 <printf+0x1f8>
     c2c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c30:	e3530064 	cmp	r3, #100	@ 0x64
     c34:	1a00000a 	bne	c64 <printf+0xc4>
     c38:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c3c:	e5933000 	ldr	r3, [r3]
     c40:	e1a01003 	mov	r1, r3
     c44:	e3a03001 	mov	r3, #1
     c48:	e3a0200a 	mov	r2, #10
     c4c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c50:	ebffff84 	bl	a68 <printint>
     c54:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c58:	e2833004 	add	r3, r3, #4
     c5c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c60:	ea00004a 	b	d90 <printf+0x1f0>
     c64:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c68:	e3530078 	cmp	r3, #120	@ 0x78
     c6c:	0a000002 	beq	c7c <printf+0xdc>
     c70:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c74:	e3530070 	cmp	r3, #112	@ 0x70
     c78:	1a00000a 	bne	ca8 <printf+0x108>
     c7c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c80:	e5933000 	ldr	r3, [r3]
     c84:	e1a01003 	mov	r1, r3
     c88:	e3a03000 	mov	r3, #0
     c8c:	e3a02010 	mov	r2, #16
     c90:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c94:	ebffff73 	bl	a68 <printint>
     c98:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c9c:	e2833004 	add	r3, r3, #4
     ca0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ca4:	ea000039 	b	d90 <printf+0x1f0>
     ca8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cac:	e3530073 	cmp	r3, #115	@ 0x73
     cb0:	1a000018 	bne	d18 <printf+0x178>
     cb4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cb8:	e5933000 	ldr	r3, [r3]
     cbc:	e50b300c 	str	r3, [fp, #-12]
     cc0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cc4:	e2833004 	add	r3, r3, #4
     cc8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ccc:	e51b300c 	ldr	r3, [fp, #-12]
     cd0:	e3530000 	cmp	r3, #0
     cd4:	1a00000a 	bne	d04 <printf+0x164>
     cd8:	e59f30f4 	ldr	r3, [pc, #244]	@ dd4 <printf+0x234>
     cdc:	e50b300c 	str	r3, [fp, #-12]
     ce0:	ea000007 	b	d04 <printf+0x164>
     ce4:	e51b300c 	ldr	r3, [fp, #-12]
     ce8:	e5d33000 	ldrb	r3, [r3]
     cec:	e1a01003 	mov	r1, r3
     cf0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cf4:	ebffff4d 	bl	a30 <putc>
     cf8:	e51b300c 	ldr	r3, [fp, #-12]
     cfc:	e2833001 	add	r3, r3, #1
     d00:	e50b300c 	str	r3, [fp, #-12]
     d04:	e51b300c 	ldr	r3, [fp, #-12]
     d08:	e5d33000 	ldrb	r3, [r3]
     d0c:	e3530000 	cmp	r3, #0
     d10:	1afffff3 	bne	ce4 <printf+0x144>
     d14:	ea00001d 	b	d90 <printf+0x1f0>
     d18:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d1c:	e3530063 	cmp	r3, #99	@ 0x63
     d20:	1a000009 	bne	d4c <printf+0x1ac>
     d24:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d28:	e5933000 	ldr	r3, [r3]
     d2c:	e6ef3073 	uxtb	r3, r3
     d30:	e1a01003 	mov	r1, r3
     d34:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d38:	ebffff3c 	bl	a30 <putc>
     d3c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d40:	e2833004 	add	r3, r3, #4
     d44:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d48:	ea000010 	b	d90 <printf+0x1f0>
     d4c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d50:	e3530025 	cmp	r3, #37	@ 0x25
     d54:	1a000005 	bne	d70 <printf+0x1d0>
     d58:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d5c:	e6ef3073 	uxtb	r3, r3
     d60:	e1a01003 	mov	r1, r3
     d64:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d68:	ebffff30 	bl	a30 <putc>
     d6c:	ea000007 	b	d90 <printf+0x1f0>
     d70:	e3a01025 	mov	r1, #37	@ 0x25
     d74:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d78:	ebffff2c 	bl	a30 <putc>
     d7c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d80:	e6ef3073 	uxtb	r3, r3
     d84:	e1a01003 	mov	r1, r3
     d88:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d8c:	ebffff27 	bl	a30 <putc>
     d90:	e3a03000 	mov	r3, #0
     d94:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     d98:	e51b3010 	ldr	r3, [fp, #-16]
     d9c:	e2833001 	add	r3, r3, #1
     da0:	e50b3010 	str	r3, [fp, #-16]
     da4:	e59b2004 	ldr	r2, [fp, #4]
     da8:	e51b3010 	ldr	r3, [fp, #-16]
     dac:	e0823003 	add	r3, r2, r3
     db0:	e5d33000 	ldrb	r3, [r3]
     db4:	e3530000 	cmp	r3, #0
     db8:	1affff84 	bne	bd0 <printf+0x30>
     dbc:	e1a00000 	nop			@ (mov r0, r0)
     dc0:	e1a00000 	nop			@ (mov r0, r0)
     dc4:	e24bd004 	sub	sp, fp, #4
     dc8:	e8bd4800 	pop	{fp, lr}
     dcc:	e28dd00c 	add	sp, sp, #12
     dd0:	e12fff1e 	bx	lr
     dd4:	0000129c 	.word	0x0000129c

00000dd8 <free>:
     dd8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     ddc:	e28db000 	add	fp, sp, #0
     de0:	e24dd014 	sub	sp, sp, #20
     de4:	e50b0010 	str	r0, [fp, #-16]
     de8:	e51b3010 	ldr	r3, [fp, #-16]
     dec:	e2433008 	sub	r3, r3, #8
     df0:	e50b300c 	str	r3, [fp, #-12]
     df4:	e59f3154 	ldr	r3, [pc, #340]	@ f50 <free+0x178>
     df8:	e5933000 	ldr	r3, [r3]
     dfc:	e50b3008 	str	r3, [fp, #-8]
     e00:	ea000010 	b	e48 <free+0x70>
     e04:	e51b3008 	ldr	r3, [fp, #-8]
     e08:	e5933000 	ldr	r3, [r3]
     e0c:	e51b2008 	ldr	r2, [fp, #-8]
     e10:	e1520003 	cmp	r2, r3
     e14:	3a000008 	bcc	e3c <free+0x64>
     e18:	e51b200c 	ldr	r2, [fp, #-12]
     e1c:	e51b3008 	ldr	r3, [fp, #-8]
     e20:	e1520003 	cmp	r2, r3
     e24:	8a000010 	bhi	e6c <free+0x94>
     e28:	e51b3008 	ldr	r3, [fp, #-8]
     e2c:	e5933000 	ldr	r3, [r3]
     e30:	e51b200c 	ldr	r2, [fp, #-12]
     e34:	e1520003 	cmp	r2, r3
     e38:	3a00000b 	bcc	e6c <free+0x94>
     e3c:	e51b3008 	ldr	r3, [fp, #-8]
     e40:	e5933000 	ldr	r3, [r3]
     e44:	e50b3008 	str	r3, [fp, #-8]
     e48:	e51b200c 	ldr	r2, [fp, #-12]
     e4c:	e51b3008 	ldr	r3, [fp, #-8]
     e50:	e1520003 	cmp	r2, r3
     e54:	9affffea 	bls	e04 <free+0x2c>
     e58:	e51b3008 	ldr	r3, [fp, #-8]
     e5c:	e5933000 	ldr	r3, [r3]
     e60:	e51b200c 	ldr	r2, [fp, #-12]
     e64:	e1520003 	cmp	r2, r3
     e68:	2affffe5 	bcs	e04 <free+0x2c>
     e6c:	e51b300c 	ldr	r3, [fp, #-12]
     e70:	e5933004 	ldr	r3, [r3, #4]
     e74:	e1a03183 	lsl	r3, r3, #3
     e78:	e51b200c 	ldr	r2, [fp, #-12]
     e7c:	e0822003 	add	r2, r2, r3
     e80:	e51b3008 	ldr	r3, [fp, #-8]
     e84:	e5933000 	ldr	r3, [r3]
     e88:	e1520003 	cmp	r2, r3
     e8c:	1a00000d 	bne	ec8 <free+0xf0>
     e90:	e51b300c 	ldr	r3, [fp, #-12]
     e94:	e5932004 	ldr	r2, [r3, #4]
     e98:	e51b3008 	ldr	r3, [fp, #-8]
     e9c:	e5933000 	ldr	r3, [r3]
     ea0:	e5933004 	ldr	r3, [r3, #4]
     ea4:	e0822003 	add	r2, r2, r3
     ea8:	e51b300c 	ldr	r3, [fp, #-12]
     eac:	e5832004 	str	r2, [r3, #4]
     eb0:	e51b3008 	ldr	r3, [fp, #-8]
     eb4:	e5933000 	ldr	r3, [r3]
     eb8:	e5932000 	ldr	r2, [r3]
     ebc:	e51b300c 	ldr	r3, [fp, #-12]
     ec0:	e5832000 	str	r2, [r3]
     ec4:	ea000003 	b	ed8 <free+0x100>
     ec8:	e51b3008 	ldr	r3, [fp, #-8]
     ecc:	e5932000 	ldr	r2, [r3]
     ed0:	e51b300c 	ldr	r3, [fp, #-12]
     ed4:	e5832000 	str	r2, [r3]
     ed8:	e51b3008 	ldr	r3, [fp, #-8]
     edc:	e5933004 	ldr	r3, [r3, #4]
     ee0:	e1a03183 	lsl	r3, r3, #3
     ee4:	e51b2008 	ldr	r2, [fp, #-8]
     ee8:	e0823003 	add	r3, r2, r3
     eec:	e51b200c 	ldr	r2, [fp, #-12]
     ef0:	e1520003 	cmp	r2, r3
     ef4:	1a00000b 	bne	f28 <free+0x150>
     ef8:	e51b3008 	ldr	r3, [fp, #-8]
     efc:	e5932004 	ldr	r2, [r3, #4]
     f00:	e51b300c 	ldr	r3, [fp, #-12]
     f04:	e5933004 	ldr	r3, [r3, #4]
     f08:	e0822003 	add	r2, r2, r3
     f0c:	e51b3008 	ldr	r3, [fp, #-8]
     f10:	e5832004 	str	r2, [r3, #4]
     f14:	e51b300c 	ldr	r3, [fp, #-12]
     f18:	e5932000 	ldr	r2, [r3]
     f1c:	e51b3008 	ldr	r3, [fp, #-8]
     f20:	e5832000 	str	r2, [r3]
     f24:	ea000002 	b	f34 <free+0x15c>
     f28:	e51b3008 	ldr	r3, [fp, #-8]
     f2c:	e51b200c 	ldr	r2, [fp, #-12]
     f30:	e5832000 	str	r2, [r3]
     f34:	e59f2014 	ldr	r2, [pc, #20]	@ f50 <free+0x178>
     f38:	e51b3008 	ldr	r3, [fp, #-8]
     f3c:	e5823000 	str	r3, [r2]
     f40:	e1a00000 	nop			@ (mov r0, r0)
     f44:	e28bd000 	add	sp, fp, #0
     f48:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     f4c:	e12fff1e 	bx	lr
     f50:	000012c0 	.word	0x000012c0

00000f54 <morecore>:
     f54:	e92d4800 	push	{fp, lr}
     f58:	e28db004 	add	fp, sp, #4
     f5c:	e24dd010 	sub	sp, sp, #16
     f60:	e50b0010 	str	r0, [fp, #-16]
     f64:	e51b3010 	ldr	r3, [fp, #-16]
     f68:	e3530a01 	cmp	r3, #4096	@ 0x1000
     f6c:	2a000001 	bcs	f78 <morecore+0x24>
     f70:	e3a03a01 	mov	r3, #4096	@ 0x1000
     f74:	e50b3010 	str	r3, [fp, #-16]
     f78:	e51b3010 	ldr	r3, [fp, #-16]
     f7c:	e1a03183 	lsl	r3, r3, #3
     f80:	e1a00003 	mov	r0, r3
     f84:	ebfffe6a 	bl	934 <sbrk>
     f88:	e50b0008 	str	r0, [fp, #-8]
     f8c:	e51b3008 	ldr	r3, [fp, #-8]
     f90:	e3730001 	cmn	r3, #1
     f94:	1a000001 	bne	fa0 <morecore+0x4c>
     f98:	e3a03000 	mov	r3, #0
     f9c:	ea00000a 	b	fcc <morecore+0x78>
     fa0:	e51b3008 	ldr	r3, [fp, #-8]
     fa4:	e50b300c 	str	r3, [fp, #-12]
     fa8:	e51b300c 	ldr	r3, [fp, #-12]
     fac:	e51b2010 	ldr	r2, [fp, #-16]
     fb0:	e5832004 	str	r2, [r3, #4]
     fb4:	e51b300c 	ldr	r3, [fp, #-12]
     fb8:	e2833008 	add	r3, r3, #8
     fbc:	e1a00003 	mov	r0, r3
     fc0:	ebffff84 	bl	dd8 <free>
     fc4:	e59f300c 	ldr	r3, [pc, #12]	@ fd8 <morecore+0x84>
     fc8:	e5933000 	ldr	r3, [r3]
     fcc:	e1a00003 	mov	r0, r3
     fd0:	e24bd004 	sub	sp, fp, #4
     fd4:	e8bd8800 	pop	{fp, pc}
     fd8:	000012c0 	.word	0x000012c0

00000fdc <malloc>:
     fdc:	e92d4800 	push	{fp, lr}
     fe0:	e28db004 	add	fp, sp, #4
     fe4:	e24dd018 	sub	sp, sp, #24
     fe8:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     fec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ff0:	e2833007 	add	r3, r3, #7
     ff4:	e1a031a3 	lsr	r3, r3, #3
     ff8:	e2833001 	add	r3, r3, #1
     ffc:	e50b3010 	str	r3, [fp, #-16]
    1000:	e59f3134 	ldr	r3, [pc, #308]	@ 113c <malloc+0x160>
    1004:	e5933000 	ldr	r3, [r3]
    1008:	e50b300c 	str	r3, [fp, #-12]
    100c:	e51b300c 	ldr	r3, [fp, #-12]
    1010:	e3530000 	cmp	r3, #0
    1014:	1a00000b 	bne	1048 <malloc+0x6c>
    1018:	e59f3120 	ldr	r3, [pc, #288]	@ 1140 <malloc+0x164>
    101c:	e50b300c 	str	r3, [fp, #-12]
    1020:	e59f2114 	ldr	r2, [pc, #276]	@ 113c <malloc+0x160>
    1024:	e51b300c 	ldr	r3, [fp, #-12]
    1028:	e5823000 	str	r3, [r2]
    102c:	e59f3108 	ldr	r3, [pc, #264]	@ 113c <malloc+0x160>
    1030:	e5933000 	ldr	r3, [r3]
    1034:	e59f2104 	ldr	r2, [pc, #260]	@ 1140 <malloc+0x164>
    1038:	e5823000 	str	r3, [r2]
    103c:	e59f30fc 	ldr	r3, [pc, #252]	@ 1140 <malloc+0x164>
    1040:	e3a02000 	mov	r2, #0
    1044:	e5832004 	str	r2, [r3, #4]
    1048:	e51b300c 	ldr	r3, [fp, #-12]
    104c:	e5933000 	ldr	r3, [r3]
    1050:	e50b3008 	str	r3, [fp, #-8]
    1054:	e51b3008 	ldr	r3, [fp, #-8]
    1058:	e5933004 	ldr	r3, [r3, #4]
    105c:	e51b2010 	ldr	r2, [fp, #-16]
    1060:	e1520003 	cmp	r2, r3
    1064:	8a00001e 	bhi	10e4 <malloc+0x108>
    1068:	e51b3008 	ldr	r3, [fp, #-8]
    106c:	e5933004 	ldr	r3, [r3, #4]
    1070:	e51b2010 	ldr	r2, [fp, #-16]
    1074:	e1520003 	cmp	r2, r3
    1078:	1a000004 	bne	1090 <malloc+0xb4>
    107c:	e51b3008 	ldr	r3, [fp, #-8]
    1080:	e5932000 	ldr	r2, [r3]
    1084:	e51b300c 	ldr	r3, [fp, #-12]
    1088:	e5832000 	str	r2, [r3]
    108c:	ea00000e 	b	10cc <malloc+0xf0>
    1090:	e51b3008 	ldr	r3, [fp, #-8]
    1094:	e5932004 	ldr	r2, [r3, #4]
    1098:	e51b3010 	ldr	r3, [fp, #-16]
    109c:	e0422003 	sub	r2, r2, r3
    10a0:	e51b3008 	ldr	r3, [fp, #-8]
    10a4:	e5832004 	str	r2, [r3, #4]
    10a8:	e51b3008 	ldr	r3, [fp, #-8]
    10ac:	e5933004 	ldr	r3, [r3, #4]
    10b0:	e1a03183 	lsl	r3, r3, #3
    10b4:	e51b2008 	ldr	r2, [fp, #-8]
    10b8:	e0823003 	add	r3, r2, r3
    10bc:	e50b3008 	str	r3, [fp, #-8]
    10c0:	e51b3008 	ldr	r3, [fp, #-8]
    10c4:	e51b2010 	ldr	r2, [fp, #-16]
    10c8:	e5832004 	str	r2, [r3, #4]
    10cc:	e59f2068 	ldr	r2, [pc, #104]	@ 113c <malloc+0x160>
    10d0:	e51b300c 	ldr	r3, [fp, #-12]
    10d4:	e5823000 	str	r3, [r2]
    10d8:	e51b3008 	ldr	r3, [fp, #-8]
    10dc:	e2833008 	add	r3, r3, #8
    10e0:	ea000012 	b	1130 <malloc+0x154>
    10e4:	e59f3050 	ldr	r3, [pc, #80]	@ 113c <malloc+0x160>
    10e8:	e5933000 	ldr	r3, [r3]
    10ec:	e51b2008 	ldr	r2, [fp, #-8]
    10f0:	e1520003 	cmp	r2, r3
    10f4:	1a000007 	bne	1118 <malloc+0x13c>
    10f8:	e51b0010 	ldr	r0, [fp, #-16]
    10fc:	ebffff94 	bl	f54 <morecore>
    1100:	e50b0008 	str	r0, [fp, #-8]
    1104:	e51b3008 	ldr	r3, [fp, #-8]
    1108:	e3530000 	cmp	r3, #0
    110c:	1a000001 	bne	1118 <malloc+0x13c>
    1110:	e3a03000 	mov	r3, #0
    1114:	ea000005 	b	1130 <malloc+0x154>
    1118:	e51b3008 	ldr	r3, [fp, #-8]
    111c:	e50b300c 	str	r3, [fp, #-12]
    1120:	e51b3008 	ldr	r3, [fp, #-8]
    1124:	e5933000 	ldr	r3, [r3]
    1128:	e50b3008 	str	r3, [fp, #-8]
    112c:	eaffffc8 	b	1054 <malloc+0x78>
    1130:	e1a00003 	mov	r0, r3
    1134:	e24bd004 	sub	sp, fp, #4
    1138:	e8bd8800 	pop	{fp, pc}
    113c:	000012c0 	.word	0x000012c0
    1140:	000012b8 	.word	0x000012b8

00001144 <__udivsi3>:
    1144:	e2512001 	subs	r2, r1, #1
    1148:	012fff1e 	bxeq	lr
    114c:	3a000036 	bcc	122c <__udivsi3+0xe8>
    1150:	e1500001 	cmp	r0, r1
    1154:	9a000022 	bls	11e4 <__udivsi3+0xa0>
    1158:	e1110002 	tst	r1, r2
    115c:	0a000023 	beq	11f0 <__udivsi3+0xac>
    1160:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    1164:	01a01181 	lsleq	r1, r1, #3
    1168:	03a03008 	moveq	r3, #8
    116c:	13a03001 	movne	r3, #1
    1170:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    1174:	31510000 	cmpcc	r1, r0
    1178:	31a01201 	lslcc	r1, r1, #4
    117c:	31a03203 	lslcc	r3, r3, #4
    1180:	3afffffa 	bcc	1170 <__udivsi3+0x2c>
    1184:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1188:	31510000 	cmpcc	r1, r0
    118c:	31a01081 	lslcc	r1, r1, #1
    1190:	31a03083 	lslcc	r3, r3, #1
    1194:	3afffffa 	bcc	1184 <__udivsi3+0x40>
    1198:	e3a02000 	mov	r2, #0
    119c:	e1500001 	cmp	r0, r1
    11a0:	20400001 	subcs	r0, r0, r1
    11a4:	21822003 	orrcs	r2, r2, r3
    11a8:	e15000a1 	cmp	r0, r1, lsr #1
    11ac:	204000a1 	subcs	r0, r0, r1, lsr #1
    11b0:	218220a3 	orrcs	r2, r2, r3, lsr #1
    11b4:	e1500121 	cmp	r0, r1, lsr #2
    11b8:	20400121 	subcs	r0, r0, r1, lsr #2
    11bc:	21822123 	orrcs	r2, r2, r3, lsr #2
    11c0:	e15001a1 	cmp	r0, r1, lsr #3
    11c4:	204001a1 	subcs	r0, r0, r1, lsr #3
    11c8:	218221a3 	orrcs	r2, r2, r3, lsr #3
    11cc:	e3500000 	cmp	r0, #0
    11d0:	11b03223 	lsrsne	r3, r3, #4
    11d4:	11a01221 	lsrne	r1, r1, #4
    11d8:	1affffef 	bne	119c <__udivsi3+0x58>
    11dc:	e1a00002 	mov	r0, r2
    11e0:	e12fff1e 	bx	lr
    11e4:	03a00001 	moveq	r0, #1
    11e8:	13a00000 	movne	r0, #0
    11ec:	e12fff1e 	bx	lr
    11f0:	e3510801 	cmp	r1, #65536	@ 0x10000
    11f4:	21a01821 	lsrcs	r1, r1, #16
    11f8:	23a02010 	movcs	r2, #16
    11fc:	33a02000 	movcc	r2, #0
    1200:	e3510c01 	cmp	r1, #256	@ 0x100
    1204:	21a01421 	lsrcs	r1, r1, #8
    1208:	22822008 	addcs	r2, r2, #8
    120c:	e3510010 	cmp	r1, #16
    1210:	21a01221 	lsrcs	r1, r1, #4
    1214:	22822004 	addcs	r2, r2, #4
    1218:	e3510004 	cmp	r1, #4
    121c:	82822003 	addhi	r2, r2, #3
    1220:	908220a1 	addls	r2, r2, r1, lsr #1
    1224:	e1a00230 	lsr	r0, r0, r2
    1228:	e12fff1e 	bx	lr
    122c:	e3500000 	cmp	r0, #0
    1230:	13e00000 	mvnne	r0, #0
    1234:	ea000007 	b	1258 <__aeabi_idiv0>

00001238 <__aeabi_uidivmod>:
    1238:	e3510000 	cmp	r1, #0
    123c:	0afffffa 	beq	122c <__udivsi3+0xe8>
    1240:	e92d4003 	push	{r0, r1, lr}
    1244:	ebffffbe 	bl	1144 <__udivsi3>
    1248:	e8bd4006 	pop	{r1, r2, lr}
    124c:	e0030092 	mul	r3, r2, r0
    1250:	e0411003 	sub	r1, r1, r3
    1254:	e12fff1e 	bx	lr

00001258 <__aeabi_idiv0>:
    1258:	e12fff1e 	bx	lr
