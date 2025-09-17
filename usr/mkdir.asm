
_mkdir:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd010 	sub	sp, sp, #16
       c:	e50b0010 	str	r0, [fp, #-16]
      10:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      14:	e51b3010 	ldr	r3, [fp, #-16]
      18:	e3530001 	cmp	r3, #1
      1c:	ca000003 	bgt	30 <main+0x30>
      20:	e59f1084 	ldr	r1, [pc, #132]	@ ac <main+0xac>
      24:	e3a00002 	mov	r0, #2
      28:	eb0002c0 	bl	b30 <printf>
      2c:	eb00018b 	bl	660 <exit>
      30:	e3a03001 	mov	r3, #1
      34:	e50b3008 	str	r3, [fp, #-8]
      38:	ea000016 	b	98 <main+0x98>
      3c:	e51b3008 	ldr	r3, [fp, #-8]
      40:	e1a03103 	lsl	r3, r3, #2
      44:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
      48:	e0823003 	add	r3, r2, r3
      4c:	e5933000 	ldr	r3, [r3]
      50:	e1a00003 	mov	r0, r3
      54:	eb0001f6 	bl	834 <mkdir>
      58:	e1a03000 	mov	r3, r0
      5c:	e3530000 	cmp	r3, #0
      60:	aa000009 	bge	8c <main+0x8c>
      64:	e51b3008 	ldr	r3, [fp, #-8]
      68:	e1a03103 	lsl	r3, r3, #2
      6c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
      70:	e0823003 	add	r3, r2, r3
      74:	e5933000 	ldr	r3, [r3]
      78:	e1a02003 	mov	r2, r3
      7c:	e59f102c 	ldr	r1, [pc, #44]	@ b0 <main+0xb0>
      80:	e3a00002 	mov	r0, #2
      84:	eb0002a9 	bl	b30 <printf>
      88:	ea000006 	b	a8 <main+0xa8>
      8c:	e51b3008 	ldr	r3, [fp, #-8]
      90:	e2833001 	add	r3, r3, #1
      94:	e50b3008 	str	r3, [fp, #-8]
      98:	e51b2008 	ldr	r2, [fp, #-8]
      9c:	e51b3010 	ldr	r3, [fp, #-16]
      a0:	e1520003 	cmp	r2, r3
      a4:	baffffe4 	blt	3c <main+0x3c>
      a8:	eb00016c 	bl	660 <exit>
      ac:	000011ec 	.word	0x000011ec
      b0:	00001204 	.word	0x00001204

000000b4 <strcpy>:
      b4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      b8:	e28db000 	add	fp, sp, #0
      bc:	e24dd014 	sub	sp, sp, #20
      c0:	e50b0010 	str	r0, [fp, #-16]
      c4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      c8:	e51b3010 	ldr	r3, [fp, #-16]
      cc:	e50b3008 	str	r3, [fp, #-8]
      d0:	e1a00000 	nop			@ (mov r0, r0)
      d4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
      d8:	e2823001 	add	r3, r2, #1
      dc:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      e0:	e51b3010 	ldr	r3, [fp, #-16]
      e4:	e2831001 	add	r1, r3, #1
      e8:	e50b1010 	str	r1, [fp, #-16]
      ec:	e5d22000 	ldrb	r2, [r2]
      f0:	e5c32000 	strb	r2, [r3]
      f4:	e5d33000 	ldrb	r3, [r3]
      f8:	e3530000 	cmp	r3, #0
      fc:	1afffff4 	bne	d4 <strcpy+0x20>
     100:	e51b3008 	ldr	r3, [fp, #-8]
     104:	e1a00003 	mov	r0, r3
     108:	e28bd000 	add	sp, fp, #0
     10c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     110:	e12fff1e 	bx	lr

00000114 <strcmp>:
     114:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     118:	e28db000 	add	fp, sp, #0
     11c:	e24dd00c 	sub	sp, sp, #12
     120:	e50b0008 	str	r0, [fp, #-8]
     124:	e50b100c 	str	r1, [fp, #-12]
     128:	ea000005 	b	144 <strcmp+0x30>
     12c:	e51b3008 	ldr	r3, [fp, #-8]
     130:	e2833001 	add	r3, r3, #1
     134:	e50b3008 	str	r3, [fp, #-8]
     138:	e51b300c 	ldr	r3, [fp, #-12]
     13c:	e2833001 	add	r3, r3, #1
     140:	e50b300c 	str	r3, [fp, #-12]
     144:	e51b3008 	ldr	r3, [fp, #-8]
     148:	e5d33000 	ldrb	r3, [r3]
     14c:	e3530000 	cmp	r3, #0
     150:	0a000005 	beq	16c <strcmp+0x58>
     154:	e51b3008 	ldr	r3, [fp, #-8]
     158:	e5d32000 	ldrb	r2, [r3]
     15c:	e51b300c 	ldr	r3, [fp, #-12]
     160:	e5d33000 	ldrb	r3, [r3]
     164:	e1520003 	cmp	r2, r3
     168:	0affffef 	beq	12c <strcmp+0x18>
     16c:	e51b3008 	ldr	r3, [fp, #-8]
     170:	e5d33000 	ldrb	r3, [r3]
     174:	e1a02003 	mov	r2, r3
     178:	e51b300c 	ldr	r3, [fp, #-12]
     17c:	e5d33000 	ldrb	r3, [r3]
     180:	e0423003 	sub	r3, r2, r3
     184:	e1a00003 	mov	r0, r3
     188:	e28bd000 	add	sp, fp, #0
     18c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     190:	e12fff1e 	bx	lr

00000194 <strlen>:
     194:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     198:	e28db000 	add	fp, sp, #0
     19c:	e24dd014 	sub	sp, sp, #20
     1a0:	e50b0010 	str	r0, [fp, #-16]
     1a4:	e3a03000 	mov	r3, #0
     1a8:	e50b3008 	str	r3, [fp, #-8]
     1ac:	ea000002 	b	1bc <strlen+0x28>
     1b0:	e51b3008 	ldr	r3, [fp, #-8]
     1b4:	e2833001 	add	r3, r3, #1
     1b8:	e50b3008 	str	r3, [fp, #-8]
     1bc:	e51b3008 	ldr	r3, [fp, #-8]
     1c0:	e51b2010 	ldr	r2, [fp, #-16]
     1c4:	e0823003 	add	r3, r2, r3
     1c8:	e5d33000 	ldrb	r3, [r3]
     1cc:	e3530000 	cmp	r3, #0
     1d0:	1afffff6 	bne	1b0 <strlen+0x1c>
     1d4:	e51b3008 	ldr	r3, [fp, #-8]
     1d8:	e1a00003 	mov	r0, r3
     1dc:	e28bd000 	add	sp, fp, #0
     1e0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     1e4:	e12fff1e 	bx	lr

000001e8 <memset>:
     1e8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     1ec:	e28db000 	add	fp, sp, #0
     1f0:	e24dd024 	sub	sp, sp, #36	@ 0x24
     1f4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     1f8:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     1fc:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     200:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     204:	e50b3008 	str	r3, [fp, #-8]
     208:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     20c:	e54b300d 	strb	r3, [fp, #-13]
     210:	e55b200d 	ldrb	r2, [fp, #-13]
     214:	e1a03002 	mov	r3, r2
     218:	e1a03403 	lsl	r3, r3, #8
     21c:	e0833002 	add	r3, r3, r2
     220:	e1a03803 	lsl	r3, r3, #16
     224:	e1a02003 	mov	r2, r3
     228:	e55b300d 	ldrb	r3, [fp, #-13]
     22c:	e1a03403 	lsl	r3, r3, #8
     230:	e1822003 	orr	r2, r2, r3
     234:	e55b300d 	ldrb	r3, [fp, #-13]
     238:	e1823003 	orr	r3, r2, r3
     23c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     240:	ea000008 	b	268 <memset+0x80>
     244:	e51b3008 	ldr	r3, [fp, #-8]
     248:	e55b200d 	ldrb	r2, [fp, #-13]
     24c:	e5c32000 	strb	r2, [r3]
     250:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     254:	e2433001 	sub	r3, r3, #1
     258:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     25c:	e51b3008 	ldr	r3, [fp, #-8]
     260:	e2833001 	add	r3, r3, #1
     264:	e50b3008 	str	r3, [fp, #-8]
     268:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     26c:	e3530000 	cmp	r3, #0
     270:	0a000003 	beq	284 <memset+0x9c>
     274:	e51b3008 	ldr	r3, [fp, #-8]
     278:	e2033003 	and	r3, r3, #3
     27c:	e3530000 	cmp	r3, #0
     280:	1affffef 	bne	244 <memset+0x5c>
     284:	e51b3008 	ldr	r3, [fp, #-8]
     288:	e50b300c 	str	r3, [fp, #-12]
     28c:	ea000008 	b	2b4 <memset+0xcc>
     290:	e51b300c 	ldr	r3, [fp, #-12]
     294:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     298:	e5832000 	str	r2, [r3]
     29c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2a0:	e2433004 	sub	r3, r3, #4
     2a4:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     2a8:	e51b300c 	ldr	r3, [fp, #-12]
     2ac:	e2833004 	add	r3, r3, #4
     2b0:	e50b300c 	str	r3, [fp, #-12]
     2b4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2b8:	e3530003 	cmp	r3, #3
     2bc:	8afffff3 	bhi	290 <memset+0xa8>
     2c0:	e51b300c 	ldr	r3, [fp, #-12]
     2c4:	e50b3008 	str	r3, [fp, #-8]
     2c8:	ea000008 	b	2f0 <memset+0x108>
     2cc:	e51b3008 	ldr	r3, [fp, #-8]
     2d0:	e55b200d 	ldrb	r2, [fp, #-13]
     2d4:	e5c32000 	strb	r2, [r3]
     2d8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2dc:	e2433001 	sub	r3, r3, #1
     2e0:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     2e4:	e51b3008 	ldr	r3, [fp, #-8]
     2e8:	e2833001 	add	r3, r3, #1
     2ec:	e50b3008 	str	r3, [fp, #-8]
     2f0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2f4:	e3530000 	cmp	r3, #0
     2f8:	1afffff3 	bne	2cc <memset+0xe4>
     2fc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     300:	e1a00003 	mov	r0, r3
     304:	e28bd000 	add	sp, fp, #0
     308:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     30c:	e12fff1e 	bx	lr

00000310 <gets>:
     310:	e92d4800 	push	{fp, lr}
     314:	e28db004 	add	fp, sp, #4
     318:	e24dd018 	sub	sp, sp, #24
     31c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     320:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     324:	e3a03000 	mov	r3, #0
     328:	e50b3008 	str	r3, [fp, #-8]
     32c:	ea000016 	b	38c <gets+0x7c>
     330:	e24b300d 	sub	r3, fp, #13
     334:	e3a02001 	mov	r2, #1
     338:	e1a01003 	mov	r1, r3
     33c:	e3a00000 	mov	r0, #0
     340:	eb0000e1 	bl	6cc <read>
     344:	e50b000c 	str	r0, [fp, #-12]
     348:	e51b300c 	ldr	r3, [fp, #-12]
     34c:	e3530000 	cmp	r3, #0
     350:	da000013 	ble	3a4 <gets+0x94>
     354:	e51b3008 	ldr	r3, [fp, #-8]
     358:	e2832001 	add	r2, r3, #1
     35c:	e50b2008 	str	r2, [fp, #-8]
     360:	e1a02003 	mov	r2, r3
     364:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     368:	e0833002 	add	r3, r3, r2
     36c:	e55b200d 	ldrb	r2, [fp, #-13]
     370:	e5c32000 	strb	r2, [r3]
     374:	e55b300d 	ldrb	r3, [fp, #-13]
     378:	e353000a 	cmp	r3, #10
     37c:	0a000009 	beq	3a8 <gets+0x98>
     380:	e55b300d 	ldrb	r3, [fp, #-13]
     384:	e353000d 	cmp	r3, #13
     388:	0a000006 	beq	3a8 <gets+0x98>
     38c:	e51b3008 	ldr	r3, [fp, #-8]
     390:	e2833001 	add	r3, r3, #1
     394:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     398:	e1520003 	cmp	r2, r3
     39c:	caffffe3 	bgt	330 <gets+0x20>
     3a0:	ea000000 	b	3a8 <gets+0x98>
     3a4:	e1a00000 	nop			@ (mov r0, r0)
     3a8:	e51b3008 	ldr	r3, [fp, #-8]
     3ac:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     3b0:	e0823003 	add	r3, r2, r3
     3b4:	e3a02000 	mov	r2, #0
     3b8:	e5c32000 	strb	r2, [r3]
     3bc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3c0:	e1a00003 	mov	r0, r3
     3c4:	e24bd004 	sub	sp, fp, #4
     3c8:	e8bd8800 	pop	{fp, pc}

000003cc <stat>:
     3cc:	e92d4800 	push	{fp, lr}
     3d0:	e28db004 	add	fp, sp, #4
     3d4:	e24dd010 	sub	sp, sp, #16
     3d8:	e50b0010 	str	r0, [fp, #-16]
     3dc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     3e0:	e3a01000 	mov	r1, #0
     3e4:	e51b0010 	ldr	r0, [fp, #-16]
     3e8:	eb0000e4 	bl	780 <open>
     3ec:	e50b0008 	str	r0, [fp, #-8]
     3f0:	e51b3008 	ldr	r3, [fp, #-8]
     3f4:	e3530000 	cmp	r3, #0
     3f8:	aa000001 	bge	404 <stat+0x38>
     3fc:	e3e03000 	mvn	r3, #0
     400:	ea000006 	b	420 <stat+0x54>
     404:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     408:	e51b0008 	ldr	r0, [fp, #-8]
     40c:	eb0000f6 	bl	7ec <fstat>
     410:	e50b000c 	str	r0, [fp, #-12]
     414:	e51b0008 	ldr	r0, [fp, #-8]
     418:	eb0000bd 	bl	714 <close>
     41c:	e51b300c 	ldr	r3, [fp, #-12]
     420:	e1a00003 	mov	r0, r3
     424:	e24bd004 	sub	sp, fp, #4
     428:	e8bd8800 	pop	{fp, pc}

0000042c <atoi>:
     42c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     430:	e28db000 	add	fp, sp, #0
     434:	e24dd014 	sub	sp, sp, #20
     438:	e50b0010 	str	r0, [fp, #-16]
     43c:	e3a03000 	mov	r3, #0
     440:	e50b3008 	str	r3, [fp, #-8]
     444:	ea00000c 	b	47c <atoi+0x50>
     448:	e51b2008 	ldr	r2, [fp, #-8]
     44c:	e1a03002 	mov	r3, r2
     450:	e1a03103 	lsl	r3, r3, #2
     454:	e0833002 	add	r3, r3, r2
     458:	e1a03083 	lsl	r3, r3, #1
     45c:	e1a01003 	mov	r1, r3
     460:	e51b3010 	ldr	r3, [fp, #-16]
     464:	e2832001 	add	r2, r3, #1
     468:	e50b2010 	str	r2, [fp, #-16]
     46c:	e5d33000 	ldrb	r3, [r3]
     470:	e0813003 	add	r3, r1, r3
     474:	e2433030 	sub	r3, r3, #48	@ 0x30
     478:	e50b3008 	str	r3, [fp, #-8]
     47c:	e51b3010 	ldr	r3, [fp, #-16]
     480:	e5d33000 	ldrb	r3, [r3]
     484:	e353002f 	cmp	r3, #47	@ 0x2f
     488:	9a000003 	bls	49c <atoi+0x70>
     48c:	e51b3010 	ldr	r3, [fp, #-16]
     490:	e5d33000 	ldrb	r3, [r3]
     494:	e3530039 	cmp	r3, #57	@ 0x39
     498:	9affffea 	bls	448 <atoi+0x1c>
     49c:	e51b3008 	ldr	r3, [fp, #-8]
     4a0:	e1a00003 	mov	r0, r3
     4a4:	e28bd000 	add	sp, fp, #0
     4a8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     4ac:	e12fff1e 	bx	lr

000004b0 <memmove>:
     4b0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4b4:	e28db000 	add	fp, sp, #0
     4b8:	e24dd01c 	sub	sp, sp, #28
     4bc:	e50b0010 	str	r0, [fp, #-16]
     4c0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     4c4:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     4c8:	e51b3010 	ldr	r3, [fp, #-16]
     4cc:	e50b3008 	str	r3, [fp, #-8]
     4d0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     4d4:	e50b300c 	str	r3, [fp, #-12]
     4d8:	ea000007 	b	4fc <memmove+0x4c>
     4dc:	e51b200c 	ldr	r2, [fp, #-12]
     4e0:	e2823001 	add	r3, r2, #1
     4e4:	e50b300c 	str	r3, [fp, #-12]
     4e8:	e51b3008 	ldr	r3, [fp, #-8]
     4ec:	e2831001 	add	r1, r3, #1
     4f0:	e50b1008 	str	r1, [fp, #-8]
     4f4:	e5d22000 	ldrb	r2, [r2]
     4f8:	e5c32000 	strb	r2, [r3]
     4fc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     500:	e2432001 	sub	r2, r3, #1
     504:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     508:	e3530000 	cmp	r3, #0
     50c:	cafffff2 	bgt	4dc <memmove+0x2c>
     510:	e51b3010 	ldr	r3, [fp, #-16]
     514:	e1a00003 	mov	r0, r3
     518:	e28bd000 	add	sp, fp, #0
     51c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     520:	e12fff1e 	bx	lr

00000524 <strncmp>:
     524:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     528:	e28db000 	add	fp, sp, #0
     52c:	e24dd014 	sub	sp, sp, #20
     530:	e50b0008 	str	r0, [fp, #-8]
     534:	e50b100c 	str	r1, [fp, #-12]
     538:	e50b2010 	str	r2, [fp, #-16]
     53c:	ea000008 	b	564 <strncmp+0x40>
     540:	e51b3010 	ldr	r3, [fp, #-16]
     544:	e2433001 	sub	r3, r3, #1
     548:	e50b3010 	str	r3, [fp, #-16]
     54c:	e51b3008 	ldr	r3, [fp, #-8]
     550:	e2833001 	add	r3, r3, #1
     554:	e50b3008 	str	r3, [fp, #-8]
     558:	e51b300c 	ldr	r3, [fp, #-12]
     55c:	e2833001 	add	r3, r3, #1
     560:	e50b300c 	str	r3, [fp, #-12]
     564:	e51b3010 	ldr	r3, [fp, #-16]
     568:	e3530000 	cmp	r3, #0
     56c:	0a000009 	beq	598 <strncmp+0x74>
     570:	e51b3008 	ldr	r3, [fp, #-8]
     574:	e5d33000 	ldrb	r3, [r3]
     578:	e3530000 	cmp	r3, #0
     57c:	0a000005 	beq	598 <strncmp+0x74>
     580:	e51b3008 	ldr	r3, [fp, #-8]
     584:	e5d32000 	ldrb	r2, [r3]
     588:	e51b300c 	ldr	r3, [fp, #-12]
     58c:	e5d33000 	ldrb	r3, [r3]
     590:	e1520003 	cmp	r2, r3
     594:	0affffe9 	beq	540 <strncmp+0x1c>
     598:	e51b3010 	ldr	r3, [fp, #-16]
     59c:	e3530000 	cmp	r3, #0
     5a0:	1a000001 	bne	5ac <strncmp+0x88>
     5a4:	e3a03000 	mov	r3, #0
     5a8:	ea000005 	b	5c4 <strncmp+0xa0>
     5ac:	e51b3008 	ldr	r3, [fp, #-8]
     5b0:	e5d33000 	ldrb	r3, [r3]
     5b4:	e1a02003 	mov	r2, r3
     5b8:	e51b300c 	ldr	r3, [fp, #-12]
     5bc:	e5d33000 	ldrb	r3, [r3]
     5c0:	e0423003 	sub	r3, r2, r3
     5c4:	e1a00003 	mov	r0, r3
     5c8:	e28bd000 	add	sp, fp, #0
     5cc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     5d0:	e12fff1e 	bx	lr

000005d4 <strchr>:
     5d4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     5d8:	e28db000 	add	fp, sp, #0
     5dc:	e24dd00c 	sub	sp, sp, #12
     5e0:	e50b0008 	str	r0, [fp, #-8]
     5e4:	e1a03001 	mov	r3, r1
     5e8:	e54b3009 	strb	r3, [fp, #-9]
     5ec:	ea000009 	b	618 <strchr+0x44>
     5f0:	e51b3008 	ldr	r3, [fp, #-8]
     5f4:	e5d33000 	ldrb	r3, [r3]
     5f8:	e55b2009 	ldrb	r2, [fp, #-9]
     5fc:	e1520003 	cmp	r2, r3
     600:	1a000001 	bne	60c <strchr+0x38>
     604:	e51b3008 	ldr	r3, [fp, #-8]
     608:	ea000007 	b	62c <strchr+0x58>
     60c:	e51b3008 	ldr	r3, [fp, #-8]
     610:	e2833001 	add	r3, r3, #1
     614:	e50b3008 	str	r3, [fp, #-8]
     618:	e51b3008 	ldr	r3, [fp, #-8]
     61c:	e5d33000 	ldrb	r3, [r3]
     620:	e3530000 	cmp	r3, #0
     624:	1afffff1 	bne	5f0 <strchr+0x1c>
     628:	e3a03000 	mov	r3, #0
     62c:	e1a00003 	mov	r0, r3
     630:	e28bd000 	add	sp, fp, #0
     634:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     638:	e12fff1e 	bx	lr

0000063c <fork>:
     63c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     640:	e1a04003 	mov	r4, r3
     644:	e1a03002 	mov	r3, r2
     648:	e1a02001 	mov	r2, r1
     64c:	e1a01000 	mov	r1, r0
     650:	e3a00001 	mov	r0, #1
     654:	ef000000 	svc	0x00000000
     658:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     65c:	e12fff1e 	bx	lr

00000660 <exit>:
     660:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     664:	e1a04003 	mov	r4, r3
     668:	e1a03002 	mov	r3, r2
     66c:	e1a02001 	mov	r2, r1
     670:	e1a01000 	mov	r1, r0
     674:	e3a00002 	mov	r0, #2
     678:	ef000000 	svc	0x00000000
     67c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     680:	e12fff1e 	bx	lr

00000684 <wait>:
     684:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     688:	e1a04003 	mov	r4, r3
     68c:	e1a03002 	mov	r3, r2
     690:	e1a02001 	mov	r2, r1
     694:	e1a01000 	mov	r1, r0
     698:	e3a00003 	mov	r0, #3
     69c:	ef000000 	svc	0x00000000
     6a0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6a4:	e12fff1e 	bx	lr

000006a8 <pipe>:
     6a8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6ac:	e1a04003 	mov	r4, r3
     6b0:	e1a03002 	mov	r3, r2
     6b4:	e1a02001 	mov	r2, r1
     6b8:	e1a01000 	mov	r1, r0
     6bc:	e3a00004 	mov	r0, #4
     6c0:	ef000000 	svc	0x00000000
     6c4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6c8:	e12fff1e 	bx	lr

000006cc <read>:
     6cc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6d0:	e1a04003 	mov	r4, r3
     6d4:	e1a03002 	mov	r3, r2
     6d8:	e1a02001 	mov	r2, r1
     6dc:	e1a01000 	mov	r1, r0
     6e0:	e3a00005 	mov	r0, #5
     6e4:	ef000000 	svc	0x00000000
     6e8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6ec:	e12fff1e 	bx	lr

000006f0 <write>:
     6f0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6f4:	e1a04003 	mov	r4, r3
     6f8:	e1a03002 	mov	r3, r2
     6fc:	e1a02001 	mov	r2, r1
     700:	e1a01000 	mov	r1, r0
     704:	e3a00010 	mov	r0, #16
     708:	ef000000 	svc	0x00000000
     70c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     710:	e12fff1e 	bx	lr

00000714 <close>:
     714:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     718:	e1a04003 	mov	r4, r3
     71c:	e1a03002 	mov	r3, r2
     720:	e1a02001 	mov	r2, r1
     724:	e1a01000 	mov	r1, r0
     728:	e3a00015 	mov	r0, #21
     72c:	ef000000 	svc	0x00000000
     730:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     734:	e12fff1e 	bx	lr

00000738 <kill>:
     738:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     73c:	e1a04003 	mov	r4, r3
     740:	e1a03002 	mov	r3, r2
     744:	e1a02001 	mov	r2, r1
     748:	e1a01000 	mov	r1, r0
     74c:	e3a00006 	mov	r0, #6
     750:	ef000000 	svc	0x00000000
     754:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     758:	e12fff1e 	bx	lr

0000075c <exec>:
     75c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     760:	e1a04003 	mov	r4, r3
     764:	e1a03002 	mov	r3, r2
     768:	e1a02001 	mov	r2, r1
     76c:	e1a01000 	mov	r1, r0
     770:	e3a00007 	mov	r0, #7
     774:	ef000000 	svc	0x00000000
     778:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     77c:	e12fff1e 	bx	lr

00000780 <open>:
     780:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     784:	e1a04003 	mov	r4, r3
     788:	e1a03002 	mov	r3, r2
     78c:	e1a02001 	mov	r2, r1
     790:	e1a01000 	mov	r1, r0
     794:	e3a0000f 	mov	r0, #15
     798:	ef000000 	svc	0x00000000
     79c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7a0:	e12fff1e 	bx	lr

000007a4 <mknod>:
     7a4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7a8:	e1a04003 	mov	r4, r3
     7ac:	e1a03002 	mov	r3, r2
     7b0:	e1a02001 	mov	r2, r1
     7b4:	e1a01000 	mov	r1, r0
     7b8:	e3a00011 	mov	r0, #17
     7bc:	ef000000 	svc	0x00000000
     7c0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7c4:	e12fff1e 	bx	lr

000007c8 <unlink>:
     7c8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7cc:	e1a04003 	mov	r4, r3
     7d0:	e1a03002 	mov	r3, r2
     7d4:	e1a02001 	mov	r2, r1
     7d8:	e1a01000 	mov	r1, r0
     7dc:	e3a00012 	mov	r0, #18
     7e0:	ef000000 	svc	0x00000000
     7e4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7e8:	e12fff1e 	bx	lr

000007ec <fstat>:
     7ec:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7f0:	e1a04003 	mov	r4, r3
     7f4:	e1a03002 	mov	r3, r2
     7f8:	e1a02001 	mov	r2, r1
     7fc:	e1a01000 	mov	r1, r0
     800:	e3a00008 	mov	r0, #8
     804:	ef000000 	svc	0x00000000
     808:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     80c:	e12fff1e 	bx	lr

00000810 <link>:
     810:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     814:	e1a04003 	mov	r4, r3
     818:	e1a03002 	mov	r3, r2
     81c:	e1a02001 	mov	r2, r1
     820:	e1a01000 	mov	r1, r0
     824:	e3a00013 	mov	r0, #19
     828:	ef000000 	svc	0x00000000
     82c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     830:	e12fff1e 	bx	lr

00000834 <mkdir>:
     834:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     838:	e1a04003 	mov	r4, r3
     83c:	e1a03002 	mov	r3, r2
     840:	e1a02001 	mov	r2, r1
     844:	e1a01000 	mov	r1, r0
     848:	e3a00014 	mov	r0, #20
     84c:	ef000000 	svc	0x00000000
     850:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     854:	e12fff1e 	bx	lr

00000858 <chdir>:
     858:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     85c:	e1a04003 	mov	r4, r3
     860:	e1a03002 	mov	r3, r2
     864:	e1a02001 	mov	r2, r1
     868:	e1a01000 	mov	r1, r0
     86c:	e3a00009 	mov	r0, #9
     870:	ef000000 	svc	0x00000000
     874:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     878:	e12fff1e 	bx	lr

0000087c <dup>:
     87c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     880:	e1a04003 	mov	r4, r3
     884:	e1a03002 	mov	r3, r2
     888:	e1a02001 	mov	r2, r1
     88c:	e1a01000 	mov	r1, r0
     890:	e3a0000a 	mov	r0, #10
     894:	ef000000 	svc	0x00000000
     898:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     89c:	e12fff1e 	bx	lr

000008a0 <getpid>:
     8a0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8a4:	e1a04003 	mov	r4, r3
     8a8:	e1a03002 	mov	r3, r2
     8ac:	e1a02001 	mov	r2, r1
     8b0:	e1a01000 	mov	r1, r0
     8b4:	e3a0000b 	mov	r0, #11
     8b8:	ef000000 	svc	0x00000000
     8bc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8c0:	e12fff1e 	bx	lr

000008c4 <sbrk>:
     8c4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8c8:	e1a04003 	mov	r4, r3
     8cc:	e1a03002 	mov	r3, r2
     8d0:	e1a02001 	mov	r2, r1
     8d4:	e1a01000 	mov	r1, r0
     8d8:	e3a0000c 	mov	r0, #12
     8dc:	ef000000 	svc	0x00000000
     8e0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8e4:	e12fff1e 	bx	lr

000008e8 <sleep>:
     8e8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8ec:	e1a04003 	mov	r4, r3
     8f0:	e1a03002 	mov	r3, r2
     8f4:	e1a02001 	mov	r2, r1
     8f8:	e1a01000 	mov	r1, r0
     8fc:	e3a0000d 	mov	r0, #13
     900:	ef000000 	svc	0x00000000
     904:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     908:	e12fff1e 	bx	lr

0000090c <uptime>:
     90c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     910:	e1a04003 	mov	r4, r3
     914:	e1a03002 	mov	r3, r2
     918:	e1a02001 	mov	r2, r1
     91c:	e1a01000 	mov	r1, r0
     920:	e3a0000e 	mov	r0, #14
     924:	ef000000 	svc	0x00000000
     928:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     92c:	e12fff1e 	bx	lr

00000930 <getprocinfo>:
     930:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     934:	e1a04003 	mov	r4, r3
     938:	e1a03002 	mov	r3, r2
     93c:	e1a02001 	mov	r2, r1
     940:	e1a01000 	mov	r1, r0
     944:	e3a00019 	mov	r0, #25
     948:	ef000000 	svc	0x00000000
     94c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     950:	e12fff1e 	bx	lr

00000954 <settickets>:
     954:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     958:	e1a04003 	mov	r4, r3
     95c:	e1a03002 	mov	r3, r2
     960:	e1a02001 	mov	r2, r1
     964:	e1a01000 	mov	r1, r0
     968:	e3a00017 	mov	r0, #23
     96c:	ef000000 	svc	0x00000000
     970:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     974:	e12fff1e 	bx	lr

00000978 <getpinfo>:
     978:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     97c:	e1a04003 	mov	r4, r3
     980:	e1a03002 	mov	r3, r2
     984:	e1a02001 	mov	r2, r1
     988:	e1a01000 	mov	r1, r0
     98c:	e3a00016 	mov	r0, #22
     990:	ef000000 	svc	0x00000000
     994:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     998:	e12fff1e 	bx	lr

0000099c <srand>:
     99c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9a0:	e1a04003 	mov	r4, r3
     9a4:	e1a03002 	mov	r3, r2
     9a8:	e1a02001 	mov	r2, r1
     9ac:	e1a01000 	mov	r1, r0
     9b0:	e3a00018 	mov	r0, #24
     9b4:	ef000000 	svc	0x00000000
     9b8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9bc:	e12fff1e 	bx	lr

000009c0 <putc>:
     9c0:	e92d4800 	push	{fp, lr}
     9c4:	e28db004 	add	fp, sp, #4
     9c8:	e24dd008 	sub	sp, sp, #8
     9cc:	e50b0008 	str	r0, [fp, #-8]
     9d0:	e1a03001 	mov	r3, r1
     9d4:	e54b3009 	strb	r3, [fp, #-9]
     9d8:	e24b3009 	sub	r3, fp, #9
     9dc:	e3a02001 	mov	r2, #1
     9e0:	e1a01003 	mov	r1, r3
     9e4:	e51b0008 	ldr	r0, [fp, #-8]
     9e8:	ebffff40 	bl	6f0 <write>
     9ec:	e1a00000 	nop			@ (mov r0, r0)
     9f0:	e24bd004 	sub	sp, fp, #4
     9f4:	e8bd8800 	pop	{fp, pc}

000009f8 <printint>:
     9f8:	e92d4800 	push	{fp, lr}
     9fc:	e28db004 	add	fp, sp, #4
     a00:	e24dd030 	sub	sp, sp, #48	@ 0x30
     a04:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     a08:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     a0c:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     a10:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     a14:	e3a03000 	mov	r3, #0
     a18:	e50b300c 	str	r3, [fp, #-12]
     a1c:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     a20:	e3530000 	cmp	r3, #0
     a24:	0a000008 	beq	a4c <printint+0x54>
     a28:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a2c:	e3530000 	cmp	r3, #0
     a30:	aa000005 	bge	a4c <printint+0x54>
     a34:	e3a03001 	mov	r3, #1
     a38:	e50b300c 	str	r3, [fp, #-12]
     a3c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a40:	e2633000 	rsb	r3, r3, #0
     a44:	e50b3010 	str	r3, [fp, #-16]
     a48:	ea000001 	b	a54 <printint+0x5c>
     a4c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a50:	e50b3010 	str	r3, [fp, #-16]
     a54:	e3a03000 	mov	r3, #0
     a58:	e50b3008 	str	r3, [fp, #-8]
     a5c:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     a60:	e51b3010 	ldr	r3, [fp, #-16]
     a64:	e1a01002 	mov	r1, r2
     a68:	e1a00003 	mov	r0, r3
     a6c:	eb0001d5 	bl	11c8 <__aeabi_uidivmod>
     a70:	e1a03001 	mov	r3, r1
     a74:	e1a01003 	mov	r1, r3
     a78:	e51b3008 	ldr	r3, [fp, #-8]
     a7c:	e2832001 	add	r2, r3, #1
     a80:	e50b2008 	str	r2, [fp, #-8]
     a84:	e59f20a0 	ldr	r2, [pc, #160]	@ b2c <printint+0x134>
     a88:	e7d22001 	ldrb	r2, [r2, r1]
     a8c:	e2433004 	sub	r3, r3, #4
     a90:	e083300b 	add	r3, r3, fp
     a94:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     a98:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     a9c:	e1a01003 	mov	r1, r3
     aa0:	e51b0010 	ldr	r0, [fp, #-16]
     aa4:	eb00018a 	bl	10d4 <__udivsi3>
     aa8:	e1a03000 	mov	r3, r0
     aac:	e50b3010 	str	r3, [fp, #-16]
     ab0:	e51b3010 	ldr	r3, [fp, #-16]
     ab4:	e3530000 	cmp	r3, #0
     ab8:	1affffe7 	bne	a5c <printint+0x64>
     abc:	e51b300c 	ldr	r3, [fp, #-12]
     ac0:	e3530000 	cmp	r3, #0
     ac4:	0a00000e 	beq	b04 <printint+0x10c>
     ac8:	e51b3008 	ldr	r3, [fp, #-8]
     acc:	e2832001 	add	r2, r3, #1
     ad0:	e50b2008 	str	r2, [fp, #-8]
     ad4:	e2433004 	sub	r3, r3, #4
     ad8:	e083300b 	add	r3, r3, fp
     adc:	e3a0202d 	mov	r2, #45	@ 0x2d
     ae0:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     ae4:	ea000006 	b	b04 <printint+0x10c>
     ae8:	e24b2020 	sub	r2, fp, #32
     aec:	e51b3008 	ldr	r3, [fp, #-8]
     af0:	e0823003 	add	r3, r2, r3
     af4:	e5d33000 	ldrb	r3, [r3]
     af8:	e1a01003 	mov	r1, r3
     afc:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     b00:	ebffffae 	bl	9c0 <putc>
     b04:	e51b3008 	ldr	r3, [fp, #-8]
     b08:	e2433001 	sub	r3, r3, #1
     b0c:	e50b3008 	str	r3, [fp, #-8]
     b10:	e51b3008 	ldr	r3, [fp, #-8]
     b14:	e3530000 	cmp	r3, #0
     b18:	aafffff2 	bge	ae8 <printint+0xf0>
     b1c:	e1a00000 	nop			@ (mov r0, r0)
     b20:	e1a00000 	nop			@ (mov r0, r0)
     b24:	e24bd004 	sub	sp, fp, #4
     b28:	e8bd8800 	pop	{fp, pc}
     b2c:	00001228 	.word	0x00001228

00000b30 <printf>:
     b30:	e92d000e 	push	{r1, r2, r3}
     b34:	e92d4800 	push	{fp, lr}
     b38:	e28db004 	add	fp, sp, #4
     b3c:	e24dd024 	sub	sp, sp, #36	@ 0x24
     b40:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     b44:	e3a03000 	mov	r3, #0
     b48:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     b4c:	e28b3008 	add	r3, fp, #8
     b50:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b54:	e3a03000 	mov	r3, #0
     b58:	e50b3010 	str	r3, [fp, #-16]
     b5c:	ea000074 	b	d34 <printf+0x204>
     b60:	e59b2004 	ldr	r2, [fp, #4]
     b64:	e51b3010 	ldr	r3, [fp, #-16]
     b68:	e0823003 	add	r3, r2, r3
     b6c:	e5d33000 	ldrb	r3, [r3]
     b70:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     b74:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     b78:	e3530000 	cmp	r3, #0
     b7c:	1a00000b 	bne	bb0 <printf+0x80>
     b80:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b84:	e3530025 	cmp	r3, #37	@ 0x25
     b88:	1a000002 	bne	b98 <printf+0x68>
     b8c:	e3a03025 	mov	r3, #37	@ 0x25
     b90:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     b94:	ea000063 	b	d28 <printf+0x1f8>
     b98:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b9c:	e6ef3073 	uxtb	r3, r3
     ba0:	e1a01003 	mov	r1, r3
     ba4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ba8:	ebffff84 	bl	9c0 <putc>
     bac:	ea00005d 	b	d28 <printf+0x1f8>
     bb0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     bb4:	e3530025 	cmp	r3, #37	@ 0x25
     bb8:	1a00005a 	bne	d28 <printf+0x1f8>
     bbc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bc0:	e3530064 	cmp	r3, #100	@ 0x64
     bc4:	1a00000a 	bne	bf4 <printf+0xc4>
     bc8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     bcc:	e5933000 	ldr	r3, [r3]
     bd0:	e1a01003 	mov	r1, r3
     bd4:	e3a03001 	mov	r3, #1
     bd8:	e3a0200a 	mov	r2, #10
     bdc:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     be0:	ebffff84 	bl	9f8 <printint>
     be4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     be8:	e2833004 	add	r3, r3, #4
     bec:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     bf0:	ea00004a 	b	d20 <printf+0x1f0>
     bf4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bf8:	e3530078 	cmp	r3, #120	@ 0x78
     bfc:	0a000002 	beq	c0c <printf+0xdc>
     c00:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c04:	e3530070 	cmp	r3, #112	@ 0x70
     c08:	1a00000a 	bne	c38 <printf+0x108>
     c0c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c10:	e5933000 	ldr	r3, [r3]
     c14:	e1a01003 	mov	r1, r3
     c18:	e3a03000 	mov	r3, #0
     c1c:	e3a02010 	mov	r2, #16
     c20:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c24:	ebffff73 	bl	9f8 <printint>
     c28:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c2c:	e2833004 	add	r3, r3, #4
     c30:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c34:	ea000039 	b	d20 <printf+0x1f0>
     c38:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c3c:	e3530073 	cmp	r3, #115	@ 0x73
     c40:	1a000018 	bne	ca8 <printf+0x178>
     c44:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c48:	e5933000 	ldr	r3, [r3]
     c4c:	e50b300c 	str	r3, [fp, #-12]
     c50:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c54:	e2833004 	add	r3, r3, #4
     c58:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c5c:	e51b300c 	ldr	r3, [fp, #-12]
     c60:	e3530000 	cmp	r3, #0
     c64:	1a00000a 	bne	c94 <printf+0x164>
     c68:	e59f30f4 	ldr	r3, [pc, #244]	@ d64 <printf+0x234>
     c6c:	e50b300c 	str	r3, [fp, #-12]
     c70:	ea000007 	b	c94 <printf+0x164>
     c74:	e51b300c 	ldr	r3, [fp, #-12]
     c78:	e5d33000 	ldrb	r3, [r3]
     c7c:	e1a01003 	mov	r1, r3
     c80:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c84:	ebffff4d 	bl	9c0 <putc>
     c88:	e51b300c 	ldr	r3, [fp, #-12]
     c8c:	e2833001 	add	r3, r3, #1
     c90:	e50b300c 	str	r3, [fp, #-12]
     c94:	e51b300c 	ldr	r3, [fp, #-12]
     c98:	e5d33000 	ldrb	r3, [r3]
     c9c:	e3530000 	cmp	r3, #0
     ca0:	1afffff3 	bne	c74 <printf+0x144>
     ca4:	ea00001d 	b	d20 <printf+0x1f0>
     ca8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cac:	e3530063 	cmp	r3, #99	@ 0x63
     cb0:	1a000009 	bne	cdc <printf+0x1ac>
     cb4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cb8:	e5933000 	ldr	r3, [r3]
     cbc:	e6ef3073 	uxtb	r3, r3
     cc0:	e1a01003 	mov	r1, r3
     cc4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cc8:	ebffff3c 	bl	9c0 <putc>
     ccc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cd0:	e2833004 	add	r3, r3, #4
     cd4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     cd8:	ea000010 	b	d20 <printf+0x1f0>
     cdc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ce0:	e3530025 	cmp	r3, #37	@ 0x25
     ce4:	1a000005 	bne	d00 <printf+0x1d0>
     ce8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cec:	e6ef3073 	uxtb	r3, r3
     cf0:	e1a01003 	mov	r1, r3
     cf4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cf8:	ebffff30 	bl	9c0 <putc>
     cfc:	ea000007 	b	d20 <printf+0x1f0>
     d00:	e3a01025 	mov	r1, #37	@ 0x25
     d04:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d08:	ebffff2c 	bl	9c0 <putc>
     d0c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d10:	e6ef3073 	uxtb	r3, r3
     d14:	e1a01003 	mov	r1, r3
     d18:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d1c:	ebffff27 	bl	9c0 <putc>
     d20:	e3a03000 	mov	r3, #0
     d24:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     d28:	e51b3010 	ldr	r3, [fp, #-16]
     d2c:	e2833001 	add	r3, r3, #1
     d30:	e50b3010 	str	r3, [fp, #-16]
     d34:	e59b2004 	ldr	r2, [fp, #4]
     d38:	e51b3010 	ldr	r3, [fp, #-16]
     d3c:	e0823003 	add	r3, r2, r3
     d40:	e5d33000 	ldrb	r3, [r3]
     d44:	e3530000 	cmp	r3, #0
     d48:	1affff84 	bne	b60 <printf+0x30>
     d4c:	e1a00000 	nop			@ (mov r0, r0)
     d50:	e1a00000 	nop			@ (mov r0, r0)
     d54:	e24bd004 	sub	sp, fp, #4
     d58:	e8bd4800 	pop	{fp, lr}
     d5c:	e28dd00c 	add	sp, sp, #12
     d60:	e12fff1e 	bx	lr
     d64:	00001220 	.word	0x00001220

00000d68 <free>:
     d68:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     d6c:	e28db000 	add	fp, sp, #0
     d70:	e24dd014 	sub	sp, sp, #20
     d74:	e50b0010 	str	r0, [fp, #-16]
     d78:	e51b3010 	ldr	r3, [fp, #-16]
     d7c:	e2433008 	sub	r3, r3, #8
     d80:	e50b300c 	str	r3, [fp, #-12]
     d84:	e59f3154 	ldr	r3, [pc, #340]	@ ee0 <free+0x178>
     d88:	e5933000 	ldr	r3, [r3]
     d8c:	e50b3008 	str	r3, [fp, #-8]
     d90:	ea000010 	b	dd8 <free+0x70>
     d94:	e51b3008 	ldr	r3, [fp, #-8]
     d98:	e5933000 	ldr	r3, [r3]
     d9c:	e51b2008 	ldr	r2, [fp, #-8]
     da0:	e1520003 	cmp	r2, r3
     da4:	3a000008 	bcc	dcc <free+0x64>
     da8:	e51b200c 	ldr	r2, [fp, #-12]
     dac:	e51b3008 	ldr	r3, [fp, #-8]
     db0:	e1520003 	cmp	r2, r3
     db4:	8a000010 	bhi	dfc <free+0x94>
     db8:	e51b3008 	ldr	r3, [fp, #-8]
     dbc:	e5933000 	ldr	r3, [r3]
     dc0:	e51b200c 	ldr	r2, [fp, #-12]
     dc4:	e1520003 	cmp	r2, r3
     dc8:	3a00000b 	bcc	dfc <free+0x94>
     dcc:	e51b3008 	ldr	r3, [fp, #-8]
     dd0:	e5933000 	ldr	r3, [r3]
     dd4:	e50b3008 	str	r3, [fp, #-8]
     dd8:	e51b200c 	ldr	r2, [fp, #-12]
     ddc:	e51b3008 	ldr	r3, [fp, #-8]
     de0:	e1520003 	cmp	r2, r3
     de4:	9affffea 	bls	d94 <free+0x2c>
     de8:	e51b3008 	ldr	r3, [fp, #-8]
     dec:	e5933000 	ldr	r3, [r3]
     df0:	e51b200c 	ldr	r2, [fp, #-12]
     df4:	e1520003 	cmp	r2, r3
     df8:	2affffe5 	bcs	d94 <free+0x2c>
     dfc:	e51b300c 	ldr	r3, [fp, #-12]
     e00:	e5933004 	ldr	r3, [r3, #4]
     e04:	e1a03183 	lsl	r3, r3, #3
     e08:	e51b200c 	ldr	r2, [fp, #-12]
     e0c:	e0822003 	add	r2, r2, r3
     e10:	e51b3008 	ldr	r3, [fp, #-8]
     e14:	e5933000 	ldr	r3, [r3]
     e18:	e1520003 	cmp	r2, r3
     e1c:	1a00000d 	bne	e58 <free+0xf0>
     e20:	e51b300c 	ldr	r3, [fp, #-12]
     e24:	e5932004 	ldr	r2, [r3, #4]
     e28:	e51b3008 	ldr	r3, [fp, #-8]
     e2c:	e5933000 	ldr	r3, [r3]
     e30:	e5933004 	ldr	r3, [r3, #4]
     e34:	e0822003 	add	r2, r2, r3
     e38:	e51b300c 	ldr	r3, [fp, #-12]
     e3c:	e5832004 	str	r2, [r3, #4]
     e40:	e51b3008 	ldr	r3, [fp, #-8]
     e44:	e5933000 	ldr	r3, [r3]
     e48:	e5932000 	ldr	r2, [r3]
     e4c:	e51b300c 	ldr	r3, [fp, #-12]
     e50:	e5832000 	str	r2, [r3]
     e54:	ea000003 	b	e68 <free+0x100>
     e58:	e51b3008 	ldr	r3, [fp, #-8]
     e5c:	e5932000 	ldr	r2, [r3]
     e60:	e51b300c 	ldr	r3, [fp, #-12]
     e64:	e5832000 	str	r2, [r3]
     e68:	e51b3008 	ldr	r3, [fp, #-8]
     e6c:	e5933004 	ldr	r3, [r3, #4]
     e70:	e1a03183 	lsl	r3, r3, #3
     e74:	e51b2008 	ldr	r2, [fp, #-8]
     e78:	e0823003 	add	r3, r2, r3
     e7c:	e51b200c 	ldr	r2, [fp, #-12]
     e80:	e1520003 	cmp	r2, r3
     e84:	1a00000b 	bne	eb8 <free+0x150>
     e88:	e51b3008 	ldr	r3, [fp, #-8]
     e8c:	e5932004 	ldr	r2, [r3, #4]
     e90:	e51b300c 	ldr	r3, [fp, #-12]
     e94:	e5933004 	ldr	r3, [r3, #4]
     e98:	e0822003 	add	r2, r2, r3
     e9c:	e51b3008 	ldr	r3, [fp, #-8]
     ea0:	e5832004 	str	r2, [r3, #4]
     ea4:	e51b300c 	ldr	r3, [fp, #-12]
     ea8:	e5932000 	ldr	r2, [r3]
     eac:	e51b3008 	ldr	r3, [fp, #-8]
     eb0:	e5832000 	str	r2, [r3]
     eb4:	ea000002 	b	ec4 <free+0x15c>
     eb8:	e51b3008 	ldr	r3, [fp, #-8]
     ebc:	e51b200c 	ldr	r2, [fp, #-12]
     ec0:	e5832000 	str	r2, [r3]
     ec4:	e59f2014 	ldr	r2, [pc, #20]	@ ee0 <free+0x178>
     ec8:	e51b3008 	ldr	r3, [fp, #-8]
     ecc:	e5823000 	str	r3, [r2]
     ed0:	e1a00000 	nop			@ (mov r0, r0)
     ed4:	e28bd000 	add	sp, fp, #0
     ed8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     edc:	e12fff1e 	bx	lr
     ee0:	00001244 	.word	0x00001244

00000ee4 <morecore>:
     ee4:	e92d4800 	push	{fp, lr}
     ee8:	e28db004 	add	fp, sp, #4
     eec:	e24dd010 	sub	sp, sp, #16
     ef0:	e50b0010 	str	r0, [fp, #-16]
     ef4:	e51b3010 	ldr	r3, [fp, #-16]
     ef8:	e3530a01 	cmp	r3, #4096	@ 0x1000
     efc:	2a000001 	bcs	f08 <morecore+0x24>
     f00:	e3a03a01 	mov	r3, #4096	@ 0x1000
     f04:	e50b3010 	str	r3, [fp, #-16]
     f08:	e51b3010 	ldr	r3, [fp, #-16]
     f0c:	e1a03183 	lsl	r3, r3, #3
     f10:	e1a00003 	mov	r0, r3
     f14:	ebfffe6a 	bl	8c4 <sbrk>
     f18:	e50b0008 	str	r0, [fp, #-8]
     f1c:	e51b3008 	ldr	r3, [fp, #-8]
     f20:	e3730001 	cmn	r3, #1
     f24:	1a000001 	bne	f30 <morecore+0x4c>
     f28:	e3a03000 	mov	r3, #0
     f2c:	ea00000a 	b	f5c <morecore+0x78>
     f30:	e51b3008 	ldr	r3, [fp, #-8]
     f34:	e50b300c 	str	r3, [fp, #-12]
     f38:	e51b300c 	ldr	r3, [fp, #-12]
     f3c:	e51b2010 	ldr	r2, [fp, #-16]
     f40:	e5832004 	str	r2, [r3, #4]
     f44:	e51b300c 	ldr	r3, [fp, #-12]
     f48:	e2833008 	add	r3, r3, #8
     f4c:	e1a00003 	mov	r0, r3
     f50:	ebffff84 	bl	d68 <free>
     f54:	e59f300c 	ldr	r3, [pc, #12]	@ f68 <morecore+0x84>
     f58:	e5933000 	ldr	r3, [r3]
     f5c:	e1a00003 	mov	r0, r3
     f60:	e24bd004 	sub	sp, fp, #4
     f64:	e8bd8800 	pop	{fp, pc}
     f68:	00001244 	.word	0x00001244

00000f6c <malloc>:
     f6c:	e92d4800 	push	{fp, lr}
     f70:	e28db004 	add	fp, sp, #4
     f74:	e24dd018 	sub	sp, sp, #24
     f78:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     f7c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f80:	e2833007 	add	r3, r3, #7
     f84:	e1a031a3 	lsr	r3, r3, #3
     f88:	e2833001 	add	r3, r3, #1
     f8c:	e50b3010 	str	r3, [fp, #-16]
     f90:	e59f3134 	ldr	r3, [pc, #308]	@ 10cc <malloc+0x160>
     f94:	e5933000 	ldr	r3, [r3]
     f98:	e50b300c 	str	r3, [fp, #-12]
     f9c:	e51b300c 	ldr	r3, [fp, #-12]
     fa0:	e3530000 	cmp	r3, #0
     fa4:	1a00000b 	bne	fd8 <malloc+0x6c>
     fa8:	e59f3120 	ldr	r3, [pc, #288]	@ 10d0 <malloc+0x164>
     fac:	e50b300c 	str	r3, [fp, #-12]
     fb0:	e59f2114 	ldr	r2, [pc, #276]	@ 10cc <malloc+0x160>
     fb4:	e51b300c 	ldr	r3, [fp, #-12]
     fb8:	e5823000 	str	r3, [r2]
     fbc:	e59f3108 	ldr	r3, [pc, #264]	@ 10cc <malloc+0x160>
     fc0:	e5933000 	ldr	r3, [r3]
     fc4:	e59f2104 	ldr	r2, [pc, #260]	@ 10d0 <malloc+0x164>
     fc8:	e5823000 	str	r3, [r2]
     fcc:	e59f30fc 	ldr	r3, [pc, #252]	@ 10d0 <malloc+0x164>
     fd0:	e3a02000 	mov	r2, #0
     fd4:	e5832004 	str	r2, [r3, #4]
     fd8:	e51b300c 	ldr	r3, [fp, #-12]
     fdc:	e5933000 	ldr	r3, [r3]
     fe0:	e50b3008 	str	r3, [fp, #-8]
     fe4:	e51b3008 	ldr	r3, [fp, #-8]
     fe8:	e5933004 	ldr	r3, [r3, #4]
     fec:	e51b2010 	ldr	r2, [fp, #-16]
     ff0:	e1520003 	cmp	r2, r3
     ff4:	8a00001e 	bhi	1074 <malloc+0x108>
     ff8:	e51b3008 	ldr	r3, [fp, #-8]
     ffc:	e5933004 	ldr	r3, [r3, #4]
    1000:	e51b2010 	ldr	r2, [fp, #-16]
    1004:	e1520003 	cmp	r2, r3
    1008:	1a000004 	bne	1020 <malloc+0xb4>
    100c:	e51b3008 	ldr	r3, [fp, #-8]
    1010:	e5932000 	ldr	r2, [r3]
    1014:	e51b300c 	ldr	r3, [fp, #-12]
    1018:	e5832000 	str	r2, [r3]
    101c:	ea00000e 	b	105c <malloc+0xf0>
    1020:	e51b3008 	ldr	r3, [fp, #-8]
    1024:	e5932004 	ldr	r2, [r3, #4]
    1028:	e51b3010 	ldr	r3, [fp, #-16]
    102c:	e0422003 	sub	r2, r2, r3
    1030:	e51b3008 	ldr	r3, [fp, #-8]
    1034:	e5832004 	str	r2, [r3, #4]
    1038:	e51b3008 	ldr	r3, [fp, #-8]
    103c:	e5933004 	ldr	r3, [r3, #4]
    1040:	e1a03183 	lsl	r3, r3, #3
    1044:	e51b2008 	ldr	r2, [fp, #-8]
    1048:	e0823003 	add	r3, r2, r3
    104c:	e50b3008 	str	r3, [fp, #-8]
    1050:	e51b3008 	ldr	r3, [fp, #-8]
    1054:	e51b2010 	ldr	r2, [fp, #-16]
    1058:	e5832004 	str	r2, [r3, #4]
    105c:	e59f2068 	ldr	r2, [pc, #104]	@ 10cc <malloc+0x160>
    1060:	e51b300c 	ldr	r3, [fp, #-12]
    1064:	e5823000 	str	r3, [r2]
    1068:	e51b3008 	ldr	r3, [fp, #-8]
    106c:	e2833008 	add	r3, r3, #8
    1070:	ea000012 	b	10c0 <malloc+0x154>
    1074:	e59f3050 	ldr	r3, [pc, #80]	@ 10cc <malloc+0x160>
    1078:	e5933000 	ldr	r3, [r3]
    107c:	e51b2008 	ldr	r2, [fp, #-8]
    1080:	e1520003 	cmp	r2, r3
    1084:	1a000007 	bne	10a8 <malloc+0x13c>
    1088:	e51b0010 	ldr	r0, [fp, #-16]
    108c:	ebffff94 	bl	ee4 <morecore>
    1090:	e50b0008 	str	r0, [fp, #-8]
    1094:	e51b3008 	ldr	r3, [fp, #-8]
    1098:	e3530000 	cmp	r3, #0
    109c:	1a000001 	bne	10a8 <malloc+0x13c>
    10a0:	e3a03000 	mov	r3, #0
    10a4:	ea000005 	b	10c0 <malloc+0x154>
    10a8:	e51b3008 	ldr	r3, [fp, #-8]
    10ac:	e50b300c 	str	r3, [fp, #-12]
    10b0:	e51b3008 	ldr	r3, [fp, #-8]
    10b4:	e5933000 	ldr	r3, [r3]
    10b8:	e50b3008 	str	r3, [fp, #-8]
    10bc:	eaffffc8 	b	fe4 <malloc+0x78>
    10c0:	e1a00003 	mov	r0, r3
    10c4:	e24bd004 	sub	sp, fp, #4
    10c8:	e8bd8800 	pop	{fp, pc}
    10cc:	00001244 	.word	0x00001244
    10d0:	0000123c 	.word	0x0000123c

000010d4 <__udivsi3>:
    10d4:	e2512001 	subs	r2, r1, #1
    10d8:	012fff1e 	bxeq	lr
    10dc:	3a000036 	bcc	11bc <__udivsi3+0xe8>
    10e0:	e1500001 	cmp	r0, r1
    10e4:	9a000022 	bls	1174 <__udivsi3+0xa0>
    10e8:	e1110002 	tst	r1, r2
    10ec:	0a000023 	beq	1180 <__udivsi3+0xac>
    10f0:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    10f4:	01a01181 	lsleq	r1, r1, #3
    10f8:	03a03008 	moveq	r3, #8
    10fc:	13a03001 	movne	r3, #1
    1100:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    1104:	31510000 	cmpcc	r1, r0
    1108:	31a01201 	lslcc	r1, r1, #4
    110c:	31a03203 	lslcc	r3, r3, #4
    1110:	3afffffa 	bcc	1100 <__udivsi3+0x2c>
    1114:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1118:	31510000 	cmpcc	r1, r0
    111c:	31a01081 	lslcc	r1, r1, #1
    1120:	31a03083 	lslcc	r3, r3, #1
    1124:	3afffffa 	bcc	1114 <__udivsi3+0x40>
    1128:	e3a02000 	mov	r2, #0
    112c:	e1500001 	cmp	r0, r1
    1130:	20400001 	subcs	r0, r0, r1
    1134:	21822003 	orrcs	r2, r2, r3
    1138:	e15000a1 	cmp	r0, r1, lsr #1
    113c:	204000a1 	subcs	r0, r0, r1, lsr #1
    1140:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1144:	e1500121 	cmp	r0, r1, lsr #2
    1148:	20400121 	subcs	r0, r0, r1, lsr #2
    114c:	21822123 	orrcs	r2, r2, r3, lsr #2
    1150:	e15001a1 	cmp	r0, r1, lsr #3
    1154:	204001a1 	subcs	r0, r0, r1, lsr #3
    1158:	218221a3 	orrcs	r2, r2, r3, lsr #3
    115c:	e3500000 	cmp	r0, #0
    1160:	11b03223 	lsrsne	r3, r3, #4
    1164:	11a01221 	lsrne	r1, r1, #4
    1168:	1affffef 	bne	112c <__udivsi3+0x58>
    116c:	e1a00002 	mov	r0, r2
    1170:	e12fff1e 	bx	lr
    1174:	03a00001 	moveq	r0, #1
    1178:	13a00000 	movne	r0, #0
    117c:	e12fff1e 	bx	lr
    1180:	e3510801 	cmp	r1, #65536	@ 0x10000
    1184:	21a01821 	lsrcs	r1, r1, #16
    1188:	23a02010 	movcs	r2, #16
    118c:	33a02000 	movcc	r2, #0
    1190:	e3510c01 	cmp	r1, #256	@ 0x100
    1194:	21a01421 	lsrcs	r1, r1, #8
    1198:	22822008 	addcs	r2, r2, #8
    119c:	e3510010 	cmp	r1, #16
    11a0:	21a01221 	lsrcs	r1, r1, #4
    11a4:	22822004 	addcs	r2, r2, #4
    11a8:	e3510004 	cmp	r1, #4
    11ac:	82822003 	addhi	r2, r2, #3
    11b0:	908220a1 	addls	r2, r2, r1, lsr #1
    11b4:	e1a00230 	lsr	r0, r0, r2
    11b8:	e12fff1e 	bx	lr
    11bc:	e3500000 	cmp	r0, #0
    11c0:	13e00000 	mvnne	r0, #0
    11c4:	ea000007 	b	11e8 <__aeabi_idiv0>

000011c8 <__aeabi_uidivmod>:
    11c8:	e3510000 	cmp	r1, #0
    11cc:	0afffffa 	beq	11bc <__udivsi3+0xe8>
    11d0:	e92d4003 	push	{r0, r1, lr}
    11d4:	ebffffbe 	bl	10d4 <__udivsi3>
    11d8:	e8bd4006 	pop	{r1, r2, lr}
    11dc:	e0030092 	mul	r3, r2, r0
    11e0:	e0411003 	sub	r1, r1, r3
    11e4:	e12fff1e 	bx	lr

000011e8 <__aeabi_idiv0>:
    11e8:	e12fff1e 	bx	lr
