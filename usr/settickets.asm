
_settickets:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd010 	sub	sp, sp, #16
       c:	e50b0010 	str	r0, [fp, #-16]
      10:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      14:	e51b3010 	ldr	r3, [fp, #-16]
      18:	e3530003 	cmp	r3, #3
      1c:	0a000003 	beq	30 <main+0x30>
      20:	e59f1098 	ldr	r1, [pc, #152]	@ c0 <main+0xc0>
      24:	e3a00002 	mov	r0, #2
      28:	eb0002c7 	bl	b4c <printf>
      2c:	eb000192 	bl	67c <exit>
      30:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      34:	e2833004 	add	r3, r3, #4
      38:	e5933000 	ldr	r3, [r3]
      3c:	e1a00003 	mov	r0, r3
      40:	eb000100 	bl	448 <atoi>
      44:	e50b0008 	str	r0, [fp, #-8]
      48:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      4c:	e2833008 	add	r3, r3, #8
      50:	e5933000 	ldr	r3, [r3]
      54:	e1a00003 	mov	r0, r3
      58:	eb0000fa 	bl	448 <atoi>
      5c:	e50b000c 	str	r0, [fp, #-12]
      60:	e51b300c 	ldr	r3, [fp, #-12]
      64:	e3530000 	cmp	r3, #0
      68:	ca000003 	bgt	7c <main+0x7c>
      6c:	e59f1050 	ldr	r1, [pc, #80]	@ c4 <main+0xc4>
      70:	e3a00002 	mov	r0, #2
      74:	eb0002b4 	bl	b4c <printf>
      78:	eb00017f 	bl	67c <exit>
      7c:	e51b100c 	ldr	r1, [fp, #-12]
      80:	e51b0008 	ldr	r0, [fp, #-8]
      84:	eb000239 	bl	970 <settickets>
      88:	e1a03000 	mov	r3, r0
      8c:	e3530000 	cmp	r3, #0
      90:	aa000004 	bge	a8 <main+0xa8>
      94:	e51b2008 	ldr	r2, [fp, #-8]
      98:	e59f1028 	ldr	r1, [pc, #40]	@ c8 <main+0xc8>
      9c:	e3a00002 	mov	r0, #2
      a0:	eb0002a9 	bl	b4c <printf>
      a4:	eb000174 	bl	67c <exit>
      a8:	e51b3008 	ldr	r3, [fp, #-8]
      ac:	e51b200c 	ldr	r2, [fp, #-12]
      b0:	e59f1014 	ldr	r1, [pc, #20]	@ cc <main+0xcc>
      b4:	e3a00001 	mov	r0, #1
      b8:	eb0002a3 	bl	b4c <printf>
      bc:	eb00016e 	bl	67c <exit>
      c0:	00001208 	.word	0x00001208
      c4:	0000122c 	.word	0x0000122c
      c8:	00001258 	.word	0x00001258
      cc:	0000127c 	.word	0x0000127c

000000d0 <strcpy>:
      d0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      d4:	e28db000 	add	fp, sp, #0
      d8:	e24dd014 	sub	sp, sp, #20
      dc:	e50b0010 	str	r0, [fp, #-16]
      e0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      e4:	e51b3010 	ldr	r3, [fp, #-16]
      e8:	e50b3008 	str	r3, [fp, #-8]
      ec:	e1a00000 	nop			@ (mov r0, r0)
      f0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
      f4:	e2823001 	add	r3, r2, #1
      f8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      fc:	e51b3010 	ldr	r3, [fp, #-16]
     100:	e2831001 	add	r1, r3, #1
     104:	e50b1010 	str	r1, [fp, #-16]
     108:	e5d22000 	ldrb	r2, [r2]
     10c:	e5c32000 	strb	r2, [r3]
     110:	e5d33000 	ldrb	r3, [r3]
     114:	e3530000 	cmp	r3, #0
     118:	1afffff4 	bne	f0 <strcpy+0x20>
     11c:	e51b3008 	ldr	r3, [fp, #-8]
     120:	e1a00003 	mov	r0, r3
     124:	e28bd000 	add	sp, fp, #0
     128:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     12c:	e12fff1e 	bx	lr

00000130 <strcmp>:
     130:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     134:	e28db000 	add	fp, sp, #0
     138:	e24dd00c 	sub	sp, sp, #12
     13c:	e50b0008 	str	r0, [fp, #-8]
     140:	e50b100c 	str	r1, [fp, #-12]
     144:	ea000005 	b	160 <strcmp+0x30>
     148:	e51b3008 	ldr	r3, [fp, #-8]
     14c:	e2833001 	add	r3, r3, #1
     150:	e50b3008 	str	r3, [fp, #-8]
     154:	e51b300c 	ldr	r3, [fp, #-12]
     158:	e2833001 	add	r3, r3, #1
     15c:	e50b300c 	str	r3, [fp, #-12]
     160:	e51b3008 	ldr	r3, [fp, #-8]
     164:	e5d33000 	ldrb	r3, [r3]
     168:	e3530000 	cmp	r3, #0
     16c:	0a000005 	beq	188 <strcmp+0x58>
     170:	e51b3008 	ldr	r3, [fp, #-8]
     174:	e5d32000 	ldrb	r2, [r3]
     178:	e51b300c 	ldr	r3, [fp, #-12]
     17c:	e5d33000 	ldrb	r3, [r3]
     180:	e1520003 	cmp	r2, r3
     184:	0affffef 	beq	148 <strcmp+0x18>
     188:	e51b3008 	ldr	r3, [fp, #-8]
     18c:	e5d33000 	ldrb	r3, [r3]
     190:	e1a02003 	mov	r2, r3
     194:	e51b300c 	ldr	r3, [fp, #-12]
     198:	e5d33000 	ldrb	r3, [r3]
     19c:	e0423003 	sub	r3, r2, r3
     1a0:	e1a00003 	mov	r0, r3
     1a4:	e28bd000 	add	sp, fp, #0
     1a8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     1ac:	e12fff1e 	bx	lr

000001b0 <strlen>:
     1b0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     1b4:	e28db000 	add	fp, sp, #0
     1b8:	e24dd014 	sub	sp, sp, #20
     1bc:	e50b0010 	str	r0, [fp, #-16]
     1c0:	e3a03000 	mov	r3, #0
     1c4:	e50b3008 	str	r3, [fp, #-8]
     1c8:	ea000002 	b	1d8 <strlen+0x28>
     1cc:	e51b3008 	ldr	r3, [fp, #-8]
     1d0:	e2833001 	add	r3, r3, #1
     1d4:	e50b3008 	str	r3, [fp, #-8]
     1d8:	e51b3008 	ldr	r3, [fp, #-8]
     1dc:	e51b2010 	ldr	r2, [fp, #-16]
     1e0:	e0823003 	add	r3, r2, r3
     1e4:	e5d33000 	ldrb	r3, [r3]
     1e8:	e3530000 	cmp	r3, #0
     1ec:	1afffff6 	bne	1cc <strlen+0x1c>
     1f0:	e51b3008 	ldr	r3, [fp, #-8]
     1f4:	e1a00003 	mov	r0, r3
     1f8:	e28bd000 	add	sp, fp, #0
     1fc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     200:	e12fff1e 	bx	lr

00000204 <memset>:
     204:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     208:	e28db000 	add	fp, sp, #0
     20c:	e24dd024 	sub	sp, sp, #36	@ 0x24
     210:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     214:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     218:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     21c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     220:	e50b3008 	str	r3, [fp, #-8]
     224:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     228:	e54b300d 	strb	r3, [fp, #-13]
     22c:	e55b200d 	ldrb	r2, [fp, #-13]
     230:	e1a03002 	mov	r3, r2
     234:	e1a03403 	lsl	r3, r3, #8
     238:	e0833002 	add	r3, r3, r2
     23c:	e1a03803 	lsl	r3, r3, #16
     240:	e1a02003 	mov	r2, r3
     244:	e55b300d 	ldrb	r3, [fp, #-13]
     248:	e1a03403 	lsl	r3, r3, #8
     24c:	e1822003 	orr	r2, r2, r3
     250:	e55b300d 	ldrb	r3, [fp, #-13]
     254:	e1823003 	orr	r3, r2, r3
     258:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     25c:	ea000008 	b	284 <memset+0x80>
     260:	e51b3008 	ldr	r3, [fp, #-8]
     264:	e55b200d 	ldrb	r2, [fp, #-13]
     268:	e5c32000 	strb	r2, [r3]
     26c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     270:	e2433001 	sub	r3, r3, #1
     274:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     278:	e51b3008 	ldr	r3, [fp, #-8]
     27c:	e2833001 	add	r3, r3, #1
     280:	e50b3008 	str	r3, [fp, #-8]
     284:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     288:	e3530000 	cmp	r3, #0
     28c:	0a000003 	beq	2a0 <memset+0x9c>
     290:	e51b3008 	ldr	r3, [fp, #-8]
     294:	e2033003 	and	r3, r3, #3
     298:	e3530000 	cmp	r3, #0
     29c:	1affffef 	bne	260 <memset+0x5c>
     2a0:	e51b3008 	ldr	r3, [fp, #-8]
     2a4:	e50b300c 	str	r3, [fp, #-12]
     2a8:	ea000008 	b	2d0 <memset+0xcc>
     2ac:	e51b300c 	ldr	r3, [fp, #-12]
     2b0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     2b4:	e5832000 	str	r2, [r3]
     2b8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2bc:	e2433004 	sub	r3, r3, #4
     2c0:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     2c4:	e51b300c 	ldr	r3, [fp, #-12]
     2c8:	e2833004 	add	r3, r3, #4
     2cc:	e50b300c 	str	r3, [fp, #-12]
     2d0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2d4:	e3530003 	cmp	r3, #3
     2d8:	8afffff3 	bhi	2ac <memset+0xa8>
     2dc:	e51b300c 	ldr	r3, [fp, #-12]
     2e0:	e50b3008 	str	r3, [fp, #-8]
     2e4:	ea000008 	b	30c <memset+0x108>
     2e8:	e51b3008 	ldr	r3, [fp, #-8]
     2ec:	e55b200d 	ldrb	r2, [fp, #-13]
     2f0:	e5c32000 	strb	r2, [r3]
     2f4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2f8:	e2433001 	sub	r3, r3, #1
     2fc:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     300:	e51b3008 	ldr	r3, [fp, #-8]
     304:	e2833001 	add	r3, r3, #1
     308:	e50b3008 	str	r3, [fp, #-8]
     30c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     310:	e3530000 	cmp	r3, #0
     314:	1afffff3 	bne	2e8 <memset+0xe4>
     318:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     31c:	e1a00003 	mov	r0, r3
     320:	e28bd000 	add	sp, fp, #0
     324:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     328:	e12fff1e 	bx	lr

0000032c <gets>:
     32c:	e92d4800 	push	{fp, lr}
     330:	e28db004 	add	fp, sp, #4
     334:	e24dd018 	sub	sp, sp, #24
     338:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     33c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     340:	e3a03000 	mov	r3, #0
     344:	e50b3008 	str	r3, [fp, #-8]
     348:	ea000016 	b	3a8 <gets+0x7c>
     34c:	e24b300d 	sub	r3, fp, #13
     350:	e3a02001 	mov	r2, #1
     354:	e1a01003 	mov	r1, r3
     358:	e3a00000 	mov	r0, #0
     35c:	eb0000e1 	bl	6e8 <read>
     360:	e50b000c 	str	r0, [fp, #-12]
     364:	e51b300c 	ldr	r3, [fp, #-12]
     368:	e3530000 	cmp	r3, #0
     36c:	da000013 	ble	3c0 <gets+0x94>
     370:	e51b3008 	ldr	r3, [fp, #-8]
     374:	e2832001 	add	r2, r3, #1
     378:	e50b2008 	str	r2, [fp, #-8]
     37c:	e1a02003 	mov	r2, r3
     380:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     384:	e0833002 	add	r3, r3, r2
     388:	e55b200d 	ldrb	r2, [fp, #-13]
     38c:	e5c32000 	strb	r2, [r3]
     390:	e55b300d 	ldrb	r3, [fp, #-13]
     394:	e353000a 	cmp	r3, #10
     398:	0a000009 	beq	3c4 <gets+0x98>
     39c:	e55b300d 	ldrb	r3, [fp, #-13]
     3a0:	e353000d 	cmp	r3, #13
     3a4:	0a000006 	beq	3c4 <gets+0x98>
     3a8:	e51b3008 	ldr	r3, [fp, #-8]
     3ac:	e2833001 	add	r3, r3, #1
     3b0:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     3b4:	e1520003 	cmp	r2, r3
     3b8:	caffffe3 	bgt	34c <gets+0x20>
     3bc:	ea000000 	b	3c4 <gets+0x98>
     3c0:	e1a00000 	nop			@ (mov r0, r0)
     3c4:	e51b3008 	ldr	r3, [fp, #-8]
     3c8:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     3cc:	e0823003 	add	r3, r2, r3
     3d0:	e3a02000 	mov	r2, #0
     3d4:	e5c32000 	strb	r2, [r3]
     3d8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3dc:	e1a00003 	mov	r0, r3
     3e0:	e24bd004 	sub	sp, fp, #4
     3e4:	e8bd8800 	pop	{fp, pc}

000003e8 <stat>:
     3e8:	e92d4800 	push	{fp, lr}
     3ec:	e28db004 	add	fp, sp, #4
     3f0:	e24dd010 	sub	sp, sp, #16
     3f4:	e50b0010 	str	r0, [fp, #-16]
     3f8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     3fc:	e3a01000 	mov	r1, #0
     400:	e51b0010 	ldr	r0, [fp, #-16]
     404:	eb0000e4 	bl	79c <open>
     408:	e50b0008 	str	r0, [fp, #-8]
     40c:	e51b3008 	ldr	r3, [fp, #-8]
     410:	e3530000 	cmp	r3, #0
     414:	aa000001 	bge	420 <stat+0x38>
     418:	e3e03000 	mvn	r3, #0
     41c:	ea000006 	b	43c <stat+0x54>
     420:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     424:	e51b0008 	ldr	r0, [fp, #-8]
     428:	eb0000f6 	bl	808 <fstat>
     42c:	e50b000c 	str	r0, [fp, #-12]
     430:	e51b0008 	ldr	r0, [fp, #-8]
     434:	eb0000bd 	bl	730 <close>
     438:	e51b300c 	ldr	r3, [fp, #-12]
     43c:	e1a00003 	mov	r0, r3
     440:	e24bd004 	sub	sp, fp, #4
     444:	e8bd8800 	pop	{fp, pc}

00000448 <atoi>:
     448:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     44c:	e28db000 	add	fp, sp, #0
     450:	e24dd014 	sub	sp, sp, #20
     454:	e50b0010 	str	r0, [fp, #-16]
     458:	e3a03000 	mov	r3, #0
     45c:	e50b3008 	str	r3, [fp, #-8]
     460:	ea00000c 	b	498 <atoi+0x50>
     464:	e51b2008 	ldr	r2, [fp, #-8]
     468:	e1a03002 	mov	r3, r2
     46c:	e1a03103 	lsl	r3, r3, #2
     470:	e0833002 	add	r3, r3, r2
     474:	e1a03083 	lsl	r3, r3, #1
     478:	e1a01003 	mov	r1, r3
     47c:	e51b3010 	ldr	r3, [fp, #-16]
     480:	e2832001 	add	r2, r3, #1
     484:	e50b2010 	str	r2, [fp, #-16]
     488:	e5d33000 	ldrb	r3, [r3]
     48c:	e0813003 	add	r3, r1, r3
     490:	e2433030 	sub	r3, r3, #48	@ 0x30
     494:	e50b3008 	str	r3, [fp, #-8]
     498:	e51b3010 	ldr	r3, [fp, #-16]
     49c:	e5d33000 	ldrb	r3, [r3]
     4a0:	e353002f 	cmp	r3, #47	@ 0x2f
     4a4:	9a000003 	bls	4b8 <atoi+0x70>
     4a8:	e51b3010 	ldr	r3, [fp, #-16]
     4ac:	e5d33000 	ldrb	r3, [r3]
     4b0:	e3530039 	cmp	r3, #57	@ 0x39
     4b4:	9affffea 	bls	464 <atoi+0x1c>
     4b8:	e51b3008 	ldr	r3, [fp, #-8]
     4bc:	e1a00003 	mov	r0, r3
     4c0:	e28bd000 	add	sp, fp, #0
     4c4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     4c8:	e12fff1e 	bx	lr

000004cc <memmove>:
     4cc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4d0:	e28db000 	add	fp, sp, #0
     4d4:	e24dd01c 	sub	sp, sp, #28
     4d8:	e50b0010 	str	r0, [fp, #-16]
     4dc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     4e0:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     4e4:	e51b3010 	ldr	r3, [fp, #-16]
     4e8:	e50b3008 	str	r3, [fp, #-8]
     4ec:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     4f0:	e50b300c 	str	r3, [fp, #-12]
     4f4:	ea000007 	b	518 <memmove+0x4c>
     4f8:	e51b200c 	ldr	r2, [fp, #-12]
     4fc:	e2823001 	add	r3, r2, #1
     500:	e50b300c 	str	r3, [fp, #-12]
     504:	e51b3008 	ldr	r3, [fp, #-8]
     508:	e2831001 	add	r1, r3, #1
     50c:	e50b1008 	str	r1, [fp, #-8]
     510:	e5d22000 	ldrb	r2, [r2]
     514:	e5c32000 	strb	r2, [r3]
     518:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     51c:	e2432001 	sub	r2, r3, #1
     520:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     524:	e3530000 	cmp	r3, #0
     528:	cafffff2 	bgt	4f8 <memmove+0x2c>
     52c:	e51b3010 	ldr	r3, [fp, #-16]
     530:	e1a00003 	mov	r0, r3
     534:	e28bd000 	add	sp, fp, #0
     538:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     53c:	e12fff1e 	bx	lr

00000540 <strncmp>:
     540:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     544:	e28db000 	add	fp, sp, #0
     548:	e24dd014 	sub	sp, sp, #20
     54c:	e50b0008 	str	r0, [fp, #-8]
     550:	e50b100c 	str	r1, [fp, #-12]
     554:	e50b2010 	str	r2, [fp, #-16]
     558:	ea000008 	b	580 <strncmp+0x40>
     55c:	e51b3010 	ldr	r3, [fp, #-16]
     560:	e2433001 	sub	r3, r3, #1
     564:	e50b3010 	str	r3, [fp, #-16]
     568:	e51b3008 	ldr	r3, [fp, #-8]
     56c:	e2833001 	add	r3, r3, #1
     570:	e50b3008 	str	r3, [fp, #-8]
     574:	e51b300c 	ldr	r3, [fp, #-12]
     578:	e2833001 	add	r3, r3, #1
     57c:	e50b300c 	str	r3, [fp, #-12]
     580:	e51b3010 	ldr	r3, [fp, #-16]
     584:	e3530000 	cmp	r3, #0
     588:	0a000009 	beq	5b4 <strncmp+0x74>
     58c:	e51b3008 	ldr	r3, [fp, #-8]
     590:	e5d33000 	ldrb	r3, [r3]
     594:	e3530000 	cmp	r3, #0
     598:	0a000005 	beq	5b4 <strncmp+0x74>
     59c:	e51b3008 	ldr	r3, [fp, #-8]
     5a0:	e5d32000 	ldrb	r2, [r3]
     5a4:	e51b300c 	ldr	r3, [fp, #-12]
     5a8:	e5d33000 	ldrb	r3, [r3]
     5ac:	e1520003 	cmp	r2, r3
     5b0:	0affffe9 	beq	55c <strncmp+0x1c>
     5b4:	e51b3010 	ldr	r3, [fp, #-16]
     5b8:	e3530000 	cmp	r3, #0
     5bc:	1a000001 	bne	5c8 <strncmp+0x88>
     5c0:	e3a03000 	mov	r3, #0
     5c4:	ea000005 	b	5e0 <strncmp+0xa0>
     5c8:	e51b3008 	ldr	r3, [fp, #-8]
     5cc:	e5d33000 	ldrb	r3, [r3]
     5d0:	e1a02003 	mov	r2, r3
     5d4:	e51b300c 	ldr	r3, [fp, #-12]
     5d8:	e5d33000 	ldrb	r3, [r3]
     5dc:	e0423003 	sub	r3, r2, r3
     5e0:	e1a00003 	mov	r0, r3
     5e4:	e28bd000 	add	sp, fp, #0
     5e8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     5ec:	e12fff1e 	bx	lr

000005f0 <strchr>:
     5f0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     5f4:	e28db000 	add	fp, sp, #0
     5f8:	e24dd00c 	sub	sp, sp, #12
     5fc:	e50b0008 	str	r0, [fp, #-8]
     600:	e1a03001 	mov	r3, r1
     604:	e54b3009 	strb	r3, [fp, #-9]
     608:	ea000009 	b	634 <strchr+0x44>
     60c:	e51b3008 	ldr	r3, [fp, #-8]
     610:	e5d33000 	ldrb	r3, [r3]
     614:	e55b2009 	ldrb	r2, [fp, #-9]
     618:	e1520003 	cmp	r2, r3
     61c:	1a000001 	bne	628 <strchr+0x38>
     620:	e51b3008 	ldr	r3, [fp, #-8]
     624:	ea000007 	b	648 <strchr+0x58>
     628:	e51b3008 	ldr	r3, [fp, #-8]
     62c:	e2833001 	add	r3, r3, #1
     630:	e50b3008 	str	r3, [fp, #-8]
     634:	e51b3008 	ldr	r3, [fp, #-8]
     638:	e5d33000 	ldrb	r3, [r3]
     63c:	e3530000 	cmp	r3, #0
     640:	1afffff1 	bne	60c <strchr+0x1c>
     644:	e3a03000 	mov	r3, #0
     648:	e1a00003 	mov	r0, r3
     64c:	e28bd000 	add	sp, fp, #0
     650:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     654:	e12fff1e 	bx	lr

00000658 <fork>:
     658:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     65c:	e1a04003 	mov	r4, r3
     660:	e1a03002 	mov	r3, r2
     664:	e1a02001 	mov	r2, r1
     668:	e1a01000 	mov	r1, r0
     66c:	e3a00001 	mov	r0, #1
     670:	ef000000 	svc	0x00000000
     674:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     678:	e12fff1e 	bx	lr

0000067c <exit>:
     67c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     680:	e1a04003 	mov	r4, r3
     684:	e1a03002 	mov	r3, r2
     688:	e1a02001 	mov	r2, r1
     68c:	e1a01000 	mov	r1, r0
     690:	e3a00002 	mov	r0, #2
     694:	ef000000 	svc	0x00000000
     698:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     69c:	e12fff1e 	bx	lr

000006a0 <wait>:
     6a0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6a4:	e1a04003 	mov	r4, r3
     6a8:	e1a03002 	mov	r3, r2
     6ac:	e1a02001 	mov	r2, r1
     6b0:	e1a01000 	mov	r1, r0
     6b4:	e3a00003 	mov	r0, #3
     6b8:	ef000000 	svc	0x00000000
     6bc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6c0:	e12fff1e 	bx	lr

000006c4 <pipe>:
     6c4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6c8:	e1a04003 	mov	r4, r3
     6cc:	e1a03002 	mov	r3, r2
     6d0:	e1a02001 	mov	r2, r1
     6d4:	e1a01000 	mov	r1, r0
     6d8:	e3a00004 	mov	r0, #4
     6dc:	ef000000 	svc	0x00000000
     6e0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6e4:	e12fff1e 	bx	lr

000006e8 <read>:
     6e8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6ec:	e1a04003 	mov	r4, r3
     6f0:	e1a03002 	mov	r3, r2
     6f4:	e1a02001 	mov	r2, r1
     6f8:	e1a01000 	mov	r1, r0
     6fc:	e3a00005 	mov	r0, #5
     700:	ef000000 	svc	0x00000000
     704:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     708:	e12fff1e 	bx	lr

0000070c <write>:
     70c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     710:	e1a04003 	mov	r4, r3
     714:	e1a03002 	mov	r3, r2
     718:	e1a02001 	mov	r2, r1
     71c:	e1a01000 	mov	r1, r0
     720:	e3a00010 	mov	r0, #16
     724:	ef000000 	svc	0x00000000
     728:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     72c:	e12fff1e 	bx	lr

00000730 <close>:
     730:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     734:	e1a04003 	mov	r4, r3
     738:	e1a03002 	mov	r3, r2
     73c:	e1a02001 	mov	r2, r1
     740:	e1a01000 	mov	r1, r0
     744:	e3a00015 	mov	r0, #21
     748:	ef000000 	svc	0x00000000
     74c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     750:	e12fff1e 	bx	lr

00000754 <kill>:
     754:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     758:	e1a04003 	mov	r4, r3
     75c:	e1a03002 	mov	r3, r2
     760:	e1a02001 	mov	r2, r1
     764:	e1a01000 	mov	r1, r0
     768:	e3a00006 	mov	r0, #6
     76c:	ef000000 	svc	0x00000000
     770:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     774:	e12fff1e 	bx	lr

00000778 <exec>:
     778:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     77c:	e1a04003 	mov	r4, r3
     780:	e1a03002 	mov	r3, r2
     784:	e1a02001 	mov	r2, r1
     788:	e1a01000 	mov	r1, r0
     78c:	e3a00007 	mov	r0, #7
     790:	ef000000 	svc	0x00000000
     794:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     798:	e12fff1e 	bx	lr

0000079c <open>:
     79c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7a0:	e1a04003 	mov	r4, r3
     7a4:	e1a03002 	mov	r3, r2
     7a8:	e1a02001 	mov	r2, r1
     7ac:	e1a01000 	mov	r1, r0
     7b0:	e3a0000f 	mov	r0, #15
     7b4:	ef000000 	svc	0x00000000
     7b8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7bc:	e12fff1e 	bx	lr

000007c0 <mknod>:
     7c0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7c4:	e1a04003 	mov	r4, r3
     7c8:	e1a03002 	mov	r3, r2
     7cc:	e1a02001 	mov	r2, r1
     7d0:	e1a01000 	mov	r1, r0
     7d4:	e3a00011 	mov	r0, #17
     7d8:	ef000000 	svc	0x00000000
     7dc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7e0:	e12fff1e 	bx	lr

000007e4 <unlink>:
     7e4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7e8:	e1a04003 	mov	r4, r3
     7ec:	e1a03002 	mov	r3, r2
     7f0:	e1a02001 	mov	r2, r1
     7f4:	e1a01000 	mov	r1, r0
     7f8:	e3a00012 	mov	r0, #18
     7fc:	ef000000 	svc	0x00000000
     800:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     804:	e12fff1e 	bx	lr

00000808 <fstat>:
     808:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     80c:	e1a04003 	mov	r4, r3
     810:	e1a03002 	mov	r3, r2
     814:	e1a02001 	mov	r2, r1
     818:	e1a01000 	mov	r1, r0
     81c:	e3a00008 	mov	r0, #8
     820:	ef000000 	svc	0x00000000
     824:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     828:	e12fff1e 	bx	lr

0000082c <link>:
     82c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     830:	e1a04003 	mov	r4, r3
     834:	e1a03002 	mov	r3, r2
     838:	e1a02001 	mov	r2, r1
     83c:	e1a01000 	mov	r1, r0
     840:	e3a00013 	mov	r0, #19
     844:	ef000000 	svc	0x00000000
     848:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     84c:	e12fff1e 	bx	lr

00000850 <mkdir>:
     850:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     854:	e1a04003 	mov	r4, r3
     858:	e1a03002 	mov	r3, r2
     85c:	e1a02001 	mov	r2, r1
     860:	e1a01000 	mov	r1, r0
     864:	e3a00014 	mov	r0, #20
     868:	ef000000 	svc	0x00000000
     86c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     870:	e12fff1e 	bx	lr

00000874 <chdir>:
     874:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     878:	e1a04003 	mov	r4, r3
     87c:	e1a03002 	mov	r3, r2
     880:	e1a02001 	mov	r2, r1
     884:	e1a01000 	mov	r1, r0
     888:	e3a00009 	mov	r0, #9
     88c:	ef000000 	svc	0x00000000
     890:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     894:	e12fff1e 	bx	lr

00000898 <dup>:
     898:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     89c:	e1a04003 	mov	r4, r3
     8a0:	e1a03002 	mov	r3, r2
     8a4:	e1a02001 	mov	r2, r1
     8a8:	e1a01000 	mov	r1, r0
     8ac:	e3a0000a 	mov	r0, #10
     8b0:	ef000000 	svc	0x00000000
     8b4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8b8:	e12fff1e 	bx	lr

000008bc <getpid>:
     8bc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8c0:	e1a04003 	mov	r4, r3
     8c4:	e1a03002 	mov	r3, r2
     8c8:	e1a02001 	mov	r2, r1
     8cc:	e1a01000 	mov	r1, r0
     8d0:	e3a0000b 	mov	r0, #11
     8d4:	ef000000 	svc	0x00000000
     8d8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8dc:	e12fff1e 	bx	lr

000008e0 <sbrk>:
     8e0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8e4:	e1a04003 	mov	r4, r3
     8e8:	e1a03002 	mov	r3, r2
     8ec:	e1a02001 	mov	r2, r1
     8f0:	e1a01000 	mov	r1, r0
     8f4:	e3a0000c 	mov	r0, #12
     8f8:	ef000000 	svc	0x00000000
     8fc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     900:	e12fff1e 	bx	lr

00000904 <sleep>:
     904:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     908:	e1a04003 	mov	r4, r3
     90c:	e1a03002 	mov	r3, r2
     910:	e1a02001 	mov	r2, r1
     914:	e1a01000 	mov	r1, r0
     918:	e3a0000d 	mov	r0, #13
     91c:	ef000000 	svc	0x00000000
     920:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     924:	e12fff1e 	bx	lr

00000928 <uptime>:
     928:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     92c:	e1a04003 	mov	r4, r3
     930:	e1a03002 	mov	r3, r2
     934:	e1a02001 	mov	r2, r1
     938:	e1a01000 	mov	r1, r0
     93c:	e3a0000e 	mov	r0, #14
     940:	ef000000 	svc	0x00000000
     944:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     948:	e12fff1e 	bx	lr

0000094c <getprocinfo>:
     94c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     950:	e1a04003 	mov	r4, r3
     954:	e1a03002 	mov	r3, r2
     958:	e1a02001 	mov	r2, r1
     95c:	e1a01000 	mov	r1, r0
     960:	e3a00019 	mov	r0, #25
     964:	ef000000 	svc	0x00000000
     968:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     96c:	e12fff1e 	bx	lr

00000970 <settickets>:
     970:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     974:	e1a04003 	mov	r4, r3
     978:	e1a03002 	mov	r3, r2
     97c:	e1a02001 	mov	r2, r1
     980:	e1a01000 	mov	r1, r0
     984:	e3a00017 	mov	r0, #23
     988:	ef000000 	svc	0x00000000
     98c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     990:	e12fff1e 	bx	lr

00000994 <getpinfo>:
     994:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     998:	e1a04003 	mov	r4, r3
     99c:	e1a03002 	mov	r3, r2
     9a0:	e1a02001 	mov	r2, r1
     9a4:	e1a01000 	mov	r1, r0
     9a8:	e3a00016 	mov	r0, #22
     9ac:	ef000000 	svc	0x00000000
     9b0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9b4:	e12fff1e 	bx	lr

000009b8 <srand>:
     9b8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9bc:	e1a04003 	mov	r4, r3
     9c0:	e1a03002 	mov	r3, r2
     9c4:	e1a02001 	mov	r2, r1
     9c8:	e1a01000 	mov	r1, r0
     9cc:	e3a00018 	mov	r0, #24
     9d0:	ef000000 	svc	0x00000000
     9d4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9d8:	e12fff1e 	bx	lr

000009dc <putc>:
     9dc:	e92d4800 	push	{fp, lr}
     9e0:	e28db004 	add	fp, sp, #4
     9e4:	e24dd008 	sub	sp, sp, #8
     9e8:	e50b0008 	str	r0, [fp, #-8]
     9ec:	e1a03001 	mov	r3, r1
     9f0:	e54b3009 	strb	r3, [fp, #-9]
     9f4:	e24b3009 	sub	r3, fp, #9
     9f8:	e3a02001 	mov	r2, #1
     9fc:	e1a01003 	mov	r1, r3
     a00:	e51b0008 	ldr	r0, [fp, #-8]
     a04:	ebffff40 	bl	70c <write>
     a08:	e1a00000 	nop			@ (mov r0, r0)
     a0c:	e24bd004 	sub	sp, fp, #4
     a10:	e8bd8800 	pop	{fp, pc}

00000a14 <printint>:
     a14:	e92d4800 	push	{fp, lr}
     a18:	e28db004 	add	fp, sp, #4
     a1c:	e24dd030 	sub	sp, sp, #48	@ 0x30
     a20:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     a24:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     a28:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     a2c:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     a30:	e3a03000 	mov	r3, #0
     a34:	e50b300c 	str	r3, [fp, #-12]
     a38:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     a3c:	e3530000 	cmp	r3, #0
     a40:	0a000008 	beq	a68 <printint+0x54>
     a44:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a48:	e3530000 	cmp	r3, #0
     a4c:	aa000005 	bge	a68 <printint+0x54>
     a50:	e3a03001 	mov	r3, #1
     a54:	e50b300c 	str	r3, [fp, #-12]
     a58:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a5c:	e2633000 	rsb	r3, r3, #0
     a60:	e50b3010 	str	r3, [fp, #-16]
     a64:	ea000001 	b	a70 <printint+0x5c>
     a68:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a6c:	e50b3010 	str	r3, [fp, #-16]
     a70:	e3a03000 	mov	r3, #0
     a74:	e50b3008 	str	r3, [fp, #-8]
     a78:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     a7c:	e51b3010 	ldr	r3, [fp, #-16]
     a80:	e1a01002 	mov	r1, r2
     a84:	e1a00003 	mov	r0, r3
     a88:	eb0001d5 	bl	11e4 <__aeabi_uidivmod>
     a8c:	e1a03001 	mov	r3, r1
     a90:	e1a01003 	mov	r1, r3
     a94:	e51b3008 	ldr	r3, [fp, #-8]
     a98:	e2832001 	add	r2, r3, #1
     a9c:	e50b2008 	str	r2, [fp, #-8]
     aa0:	e59f20a0 	ldr	r2, [pc, #160]	@ b48 <printint+0x134>
     aa4:	e7d22001 	ldrb	r2, [r2, r1]
     aa8:	e2433004 	sub	r3, r3, #4
     aac:	e083300b 	add	r3, r3, fp
     ab0:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     ab4:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     ab8:	e1a01003 	mov	r1, r3
     abc:	e51b0010 	ldr	r0, [fp, #-16]
     ac0:	eb00018a 	bl	10f0 <__udivsi3>
     ac4:	e1a03000 	mov	r3, r0
     ac8:	e50b3010 	str	r3, [fp, #-16]
     acc:	e51b3010 	ldr	r3, [fp, #-16]
     ad0:	e3530000 	cmp	r3, #0
     ad4:	1affffe7 	bne	a78 <printint+0x64>
     ad8:	e51b300c 	ldr	r3, [fp, #-12]
     adc:	e3530000 	cmp	r3, #0
     ae0:	0a00000e 	beq	b20 <printint+0x10c>
     ae4:	e51b3008 	ldr	r3, [fp, #-8]
     ae8:	e2832001 	add	r2, r3, #1
     aec:	e50b2008 	str	r2, [fp, #-8]
     af0:	e2433004 	sub	r3, r3, #4
     af4:	e083300b 	add	r3, r3, fp
     af8:	e3a0202d 	mov	r2, #45	@ 0x2d
     afc:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     b00:	ea000006 	b	b20 <printint+0x10c>
     b04:	e24b2020 	sub	r2, fp, #32
     b08:	e51b3008 	ldr	r3, [fp, #-8]
     b0c:	e0823003 	add	r3, r2, r3
     b10:	e5d33000 	ldrb	r3, [r3]
     b14:	e1a01003 	mov	r1, r3
     b18:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     b1c:	ebffffae 	bl	9dc <putc>
     b20:	e51b3008 	ldr	r3, [fp, #-8]
     b24:	e2433001 	sub	r3, r3, #1
     b28:	e50b3008 	str	r3, [fp, #-8]
     b2c:	e51b3008 	ldr	r3, [fp, #-8]
     b30:	e3530000 	cmp	r3, #0
     b34:	aafffff2 	bge	b04 <printint+0xf0>
     b38:	e1a00000 	nop			@ (mov r0, r0)
     b3c:	e1a00000 	nop			@ (mov r0, r0)
     b40:	e24bd004 	sub	sp, fp, #4
     b44:	e8bd8800 	pop	{fp, pc}
     b48:	000012ac 	.word	0x000012ac

00000b4c <printf>:
     b4c:	e92d000e 	push	{r1, r2, r3}
     b50:	e92d4800 	push	{fp, lr}
     b54:	e28db004 	add	fp, sp, #4
     b58:	e24dd024 	sub	sp, sp, #36	@ 0x24
     b5c:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     b60:	e3a03000 	mov	r3, #0
     b64:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     b68:	e28b3008 	add	r3, fp, #8
     b6c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b70:	e3a03000 	mov	r3, #0
     b74:	e50b3010 	str	r3, [fp, #-16]
     b78:	ea000074 	b	d50 <printf+0x204>
     b7c:	e59b2004 	ldr	r2, [fp, #4]
     b80:	e51b3010 	ldr	r3, [fp, #-16]
     b84:	e0823003 	add	r3, r2, r3
     b88:	e5d33000 	ldrb	r3, [r3]
     b8c:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     b90:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     b94:	e3530000 	cmp	r3, #0
     b98:	1a00000b 	bne	bcc <printf+0x80>
     b9c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ba0:	e3530025 	cmp	r3, #37	@ 0x25
     ba4:	1a000002 	bne	bb4 <printf+0x68>
     ba8:	e3a03025 	mov	r3, #37	@ 0x25
     bac:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     bb0:	ea000063 	b	d44 <printf+0x1f8>
     bb4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bb8:	e6ef3073 	uxtb	r3, r3
     bbc:	e1a01003 	mov	r1, r3
     bc0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     bc4:	ebffff84 	bl	9dc <putc>
     bc8:	ea00005d 	b	d44 <printf+0x1f8>
     bcc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     bd0:	e3530025 	cmp	r3, #37	@ 0x25
     bd4:	1a00005a 	bne	d44 <printf+0x1f8>
     bd8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bdc:	e3530064 	cmp	r3, #100	@ 0x64
     be0:	1a00000a 	bne	c10 <printf+0xc4>
     be4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     be8:	e5933000 	ldr	r3, [r3]
     bec:	e1a01003 	mov	r1, r3
     bf0:	e3a03001 	mov	r3, #1
     bf4:	e3a0200a 	mov	r2, #10
     bf8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     bfc:	ebffff84 	bl	a14 <printint>
     c00:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c04:	e2833004 	add	r3, r3, #4
     c08:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c0c:	ea00004a 	b	d3c <printf+0x1f0>
     c10:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c14:	e3530078 	cmp	r3, #120	@ 0x78
     c18:	0a000002 	beq	c28 <printf+0xdc>
     c1c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c20:	e3530070 	cmp	r3, #112	@ 0x70
     c24:	1a00000a 	bne	c54 <printf+0x108>
     c28:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c2c:	e5933000 	ldr	r3, [r3]
     c30:	e1a01003 	mov	r1, r3
     c34:	e3a03000 	mov	r3, #0
     c38:	e3a02010 	mov	r2, #16
     c3c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c40:	ebffff73 	bl	a14 <printint>
     c44:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c48:	e2833004 	add	r3, r3, #4
     c4c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c50:	ea000039 	b	d3c <printf+0x1f0>
     c54:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c58:	e3530073 	cmp	r3, #115	@ 0x73
     c5c:	1a000018 	bne	cc4 <printf+0x178>
     c60:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c64:	e5933000 	ldr	r3, [r3]
     c68:	e50b300c 	str	r3, [fp, #-12]
     c6c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c70:	e2833004 	add	r3, r3, #4
     c74:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c78:	e51b300c 	ldr	r3, [fp, #-12]
     c7c:	e3530000 	cmp	r3, #0
     c80:	1a00000a 	bne	cb0 <printf+0x164>
     c84:	e59f30f4 	ldr	r3, [pc, #244]	@ d80 <printf+0x234>
     c88:	e50b300c 	str	r3, [fp, #-12]
     c8c:	ea000007 	b	cb0 <printf+0x164>
     c90:	e51b300c 	ldr	r3, [fp, #-12]
     c94:	e5d33000 	ldrb	r3, [r3]
     c98:	e1a01003 	mov	r1, r3
     c9c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ca0:	ebffff4d 	bl	9dc <putc>
     ca4:	e51b300c 	ldr	r3, [fp, #-12]
     ca8:	e2833001 	add	r3, r3, #1
     cac:	e50b300c 	str	r3, [fp, #-12]
     cb0:	e51b300c 	ldr	r3, [fp, #-12]
     cb4:	e5d33000 	ldrb	r3, [r3]
     cb8:	e3530000 	cmp	r3, #0
     cbc:	1afffff3 	bne	c90 <printf+0x144>
     cc0:	ea00001d 	b	d3c <printf+0x1f0>
     cc4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cc8:	e3530063 	cmp	r3, #99	@ 0x63
     ccc:	1a000009 	bne	cf8 <printf+0x1ac>
     cd0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cd4:	e5933000 	ldr	r3, [r3]
     cd8:	e6ef3073 	uxtb	r3, r3
     cdc:	e1a01003 	mov	r1, r3
     ce0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ce4:	ebffff3c 	bl	9dc <putc>
     ce8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cec:	e2833004 	add	r3, r3, #4
     cf0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     cf4:	ea000010 	b	d3c <printf+0x1f0>
     cf8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cfc:	e3530025 	cmp	r3, #37	@ 0x25
     d00:	1a000005 	bne	d1c <printf+0x1d0>
     d04:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d08:	e6ef3073 	uxtb	r3, r3
     d0c:	e1a01003 	mov	r1, r3
     d10:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d14:	ebffff30 	bl	9dc <putc>
     d18:	ea000007 	b	d3c <printf+0x1f0>
     d1c:	e3a01025 	mov	r1, #37	@ 0x25
     d20:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d24:	ebffff2c 	bl	9dc <putc>
     d28:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d2c:	e6ef3073 	uxtb	r3, r3
     d30:	e1a01003 	mov	r1, r3
     d34:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d38:	ebffff27 	bl	9dc <putc>
     d3c:	e3a03000 	mov	r3, #0
     d40:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     d44:	e51b3010 	ldr	r3, [fp, #-16]
     d48:	e2833001 	add	r3, r3, #1
     d4c:	e50b3010 	str	r3, [fp, #-16]
     d50:	e59b2004 	ldr	r2, [fp, #4]
     d54:	e51b3010 	ldr	r3, [fp, #-16]
     d58:	e0823003 	add	r3, r2, r3
     d5c:	e5d33000 	ldrb	r3, [r3]
     d60:	e3530000 	cmp	r3, #0
     d64:	1affff84 	bne	b7c <printf+0x30>
     d68:	e1a00000 	nop			@ (mov r0, r0)
     d6c:	e1a00000 	nop			@ (mov r0, r0)
     d70:	e24bd004 	sub	sp, fp, #4
     d74:	e8bd4800 	pop	{fp, lr}
     d78:	e28dd00c 	add	sp, sp, #12
     d7c:	e12fff1e 	bx	lr
     d80:	000012a4 	.word	0x000012a4

00000d84 <free>:
     d84:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     d88:	e28db000 	add	fp, sp, #0
     d8c:	e24dd014 	sub	sp, sp, #20
     d90:	e50b0010 	str	r0, [fp, #-16]
     d94:	e51b3010 	ldr	r3, [fp, #-16]
     d98:	e2433008 	sub	r3, r3, #8
     d9c:	e50b300c 	str	r3, [fp, #-12]
     da0:	e59f3154 	ldr	r3, [pc, #340]	@ efc <free+0x178>
     da4:	e5933000 	ldr	r3, [r3]
     da8:	e50b3008 	str	r3, [fp, #-8]
     dac:	ea000010 	b	df4 <free+0x70>
     db0:	e51b3008 	ldr	r3, [fp, #-8]
     db4:	e5933000 	ldr	r3, [r3]
     db8:	e51b2008 	ldr	r2, [fp, #-8]
     dbc:	e1520003 	cmp	r2, r3
     dc0:	3a000008 	bcc	de8 <free+0x64>
     dc4:	e51b200c 	ldr	r2, [fp, #-12]
     dc8:	e51b3008 	ldr	r3, [fp, #-8]
     dcc:	e1520003 	cmp	r2, r3
     dd0:	8a000010 	bhi	e18 <free+0x94>
     dd4:	e51b3008 	ldr	r3, [fp, #-8]
     dd8:	e5933000 	ldr	r3, [r3]
     ddc:	e51b200c 	ldr	r2, [fp, #-12]
     de0:	e1520003 	cmp	r2, r3
     de4:	3a00000b 	bcc	e18 <free+0x94>
     de8:	e51b3008 	ldr	r3, [fp, #-8]
     dec:	e5933000 	ldr	r3, [r3]
     df0:	e50b3008 	str	r3, [fp, #-8]
     df4:	e51b200c 	ldr	r2, [fp, #-12]
     df8:	e51b3008 	ldr	r3, [fp, #-8]
     dfc:	e1520003 	cmp	r2, r3
     e00:	9affffea 	bls	db0 <free+0x2c>
     e04:	e51b3008 	ldr	r3, [fp, #-8]
     e08:	e5933000 	ldr	r3, [r3]
     e0c:	e51b200c 	ldr	r2, [fp, #-12]
     e10:	e1520003 	cmp	r2, r3
     e14:	2affffe5 	bcs	db0 <free+0x2c>
     e18:	e51b300c 	ldr	r3, [fp, #-12]
     e1c:	e5933004 	ldr	r3, [r3, #4]
     e20:	e1a03183 	lsl	r3, r3, #3
     e24:	e51b200c 	ldr	r2, [fp, #-12]
     e28:	e0822003 	add	r2, r2, r3
     e2c:	e51b3008 	ldr	r3, [fp, #-8]
     e30:	e5933000 	ldr	r3, [r3]
     e34:	e1520003 	cmp	r2, r3
     e38:	1a00000d 	bne	e74 <free+0xf0>
     e3c:	e51b300c 	ldr	r3, [fp, #-12]
     e40:	e5932004 	ldr	r2, [r3, #4]
     e44:	e51b3008 	ldr	r3, [fp, #-8]
     e48:	e5933000 	ldr	r3, [r3]
     e4c:	e5933004 	ldr	r3, [r3, #4]
     e50:	e0822003 	add	r2, r2, r3
     e54:	e51b300c 	ldr	r3, [fp, #-12]
     e58:	e5832004 	str	r2, [r3, #4]
     e5c:	e51b3008 	ldr	r3, [fp, #-8]
     e60:	e5933000 	ldr	r3, [r3]
     e64:	e5932000 	ldr	r2, [r3]
     e68:	e51b300c 	ldr	r3, [fp, #-12]
     e6c:	e5832000 	str	r2, [r3]
     e70:	ea000003 	b	e84 <free+0x100>
     e74:	e51b3008 	ldr	r3, [fp, #-8]
     e78:	e5932000 	ldr	r2, [r3]
     e7c:	e51b300c 	ldr	r3, [fp, #-12]
     e80:	e5832000 	str	r2, [r3]
     e84:	e51b3008 	ldr	r3, [fp, #-8]
     e88:	e5933004 	ldr	r3, [r3, #4]
     e8c:	e1a03183 	lsl	r3, r3, #3
     e90:	e51b2008 	ldr	r2, [fp, #-8]
     e94:	e0823003 	add	r3, r2, r3
     e98:	e51b200c 	ldr	r2, [fp, #-12]
     e9c:	e1520003 	cmp	r2, r3
     ea0:	1a00000b 	bne	ed4 <free+0x150>
     ea4:	e51b3008 	ldr	r3, [fp, #-8]
     ea8:	e5932004 	ldr	r2, [r3, #4]
     eac:	e51b300c 	ldr	r3, [fp, #-12]
     eb0:	e5933004 	ldr	r3, [r3, #4]
     eb4:	e0822003 	add	r2, r2, r3
     eb8:	e51b3008 	ldr	r3, [fp, #-8]
     ebc:	e5832004 	str	r2, [r3, #4]
     ec0:	e51b300c 	ldr	r3, [fp, #-12]
     ec4:	e5932000 	ldr	r2, [r3]
     ec8:	e51b3008 	ldr	r3, [fp, #-8]
     ecc:	e5832000 	str	r2, [r3]
     ed0:	ea000002 	b	ee0 <free+0x15c>
     ed4:	e51b3008 	ldr	r3, [fp, #-8]
     ed8:	e51b200c 	ldr	r2, [fp, #-12]
     edc:	e5832000 	str	r2, [r3]
     ee0:	e59f2014 	ldr	r2, [pc, #20]	@ efc <free+0x178>
     ee4:	e51b3008 	ldr	r3, [fp, #-8]
     ee8:	e5823000 	str	r3, [r2]
     eec:	e1a00000 	nop			@ (mov r0, r0)
     ef0:	e28bd000 	add	sp, fp, #0
     ef4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     ef8:	e12fff1e 	bx	lr
     efc:	000012c8 	.word	0x000012c8

00000f00 <morecore>:
     f00:	e92d4800 	push	{fp, lr}
     f04:	e28db004 	add	fp, sp, #4
     f08:	e24dd010 	sub	sp, sp, #16
     f0c:	e50b0010 	str	r0, [fp, #-16]
     f10:	e51b3010 	ldr	r3, [fp, #-16]
     f14:	e3530a01 	cmp	r3, #4096	@ 0x1000
     f18:	2a000001 	bcs	f24 <morecore+0x24>
     f1c:	e3a03a01 	mov	r3, #4096	@ 0x1000
     f20:	e50b3010 	str	r3, [fp, #-16]
     f24:	e51b3010 	ldr	r3, [fp, #-16]
     f28:	e1a03183 	lsl	r3, r3, #3
     f2c:	e1a00003 	mov	r0, r3
     f30:	ebfffe6a 	bl	8e0 <sbrk>
     f34:	e50b0008 	str	r0, [fp, #-8]
     f38:	e51b3008 	ldr	r3, [fp, #-8]
     f3c:	e3730001 	cmn	r3, #1
     f40:	1a000001 	bne	f4c <morecore+0x4c>
     f44:	e3a03000 	mov	r3, #0
     f48:	ea00000a 	b	f78 <morecore+0x78>
     f4c:	e51b3008 	ldr	r3, [fp, #-8]
     f50:	e50b300c 	str	r3, [fp, #-12]
     f54:	e51b300c 	ldr	r3, [fp, #-12]
     f58:	e51b2010 	ldr	r2, [fp, #-16]
     f5c:	e5832004 	str	r2, [r3, #4]
     f60:	e51b300c 	ldr	r3, [fp, #-12]
     f64:	e2833008 	add	r3, r3, #8
     f68:	e1a00003 	mov	r0, r3
     f6c:	ebffff84 	bl	d84 <free>
     f70:	e59f300c 	ldr	r3, [pc, #12]	@ f84 <morecore+0x84>
     f74:	e5933000 	ldr	r3, [r3]
     f78:	e1a00003 	mov	r0, r3
     f7c:	e24bd004 	sub	sp, fp, #4
     f80:	e8bd8800 	pop	{fp, pc}
     f84:	000012c8 	.word	0x000012c8

00000f88 <malloc>:
     f88:	e92d4800 	push	{fp, lr}
     f8c:	e28db004 	add	fp, sp, #4
     f90:	e24dd018 	sub	sp, sp, #24
     f94:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     f98:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f9c:	e2833007 	add	r3, r3, #7
     fa0:	e1a031a3 	lsr	r3, r3, #3
     fa4:	e2833001 	add	r3, r3, #1
     fa8:	e50b3010 	str	r3, [fp, #-16]
     fac:	e59f3134 	ldr	r3, [pc, #308]	@ 10e8 <malloc+0x160>
     fb0:	e5933000 	ldr	r3, [r3]
     fb4:	e50b300c 	str	r3, [fp, #-12]
     fb8:	e51b300c 	ldr	r3, [fp, #-12]
     fbc:	e3530000 	cmp	r3, #0
     fc0:	1a00000b 	bne	ff4 <malloc+0x6c>
     fc4:	e59f3120 	ldr	r3, [pc, #288]	@ 10ec <malloc+0x164>
     fc8:	e50b300c 	str	r3, [fp, #-12]
     fcc:	e59f2114 	ldr	r2, [pc, #276]	@ 10e8 <malloc+0x160>
     fd0:	e51b300c 	ldr	r3, [fp, #-12]
     fd4:	e5823000 	str	r3, [r2]
     fd8:	e59f3108 	ldr	r3, [pc, #264]	@ 10e8 <malloc+0x160>
     fdc:	e5933000 	ldr	r3, [r3]
     fe0:	e59f2104 	ldr	r2, [pc, #260]	@ 10ec <malloc+0x164>
     fe4:	e5823000 	str	r3, [r2]
     fe8:	e59f30fc 	ldr	r3, [pc, #252]	@ 10ec <malloc+0x164>
     fec:	e3a02000 	mov	r2, #0
     ff0:	e5832004 	str	r2, [r3, #4]
     ff4:	e51b300c 	ldr	r3, [fp, #-12]
     ff8:	e5933000 	ldr	r3, [r3]
     ffc:	e50b3008 	str	r3, [fp, #-8]
    1000:	e51b3008 	ldr	r3, [fp, #-8]
    1004:	e5933004 	ldr	r3, [r3, #4]
    1008:	e51b2010 	ldr	r2, [fp, #-16]
    100c:	e1520003 	cmp	r2, r3
    1010:	8a00001e 	bhi	1090 <malloc+0x108>
    1014:	e51b3008 	ldr	r3, [fp, #-8]
    1018:	e5933004 	ldr	r3, [r3, #4]
    101c:	e51b2010 	ldr	r2, [fp, #-16]
    1020:	e1520003 	cmp	r2, r3
    1024:	1a000004 	bne	103c <malloc+0xb4>
    1028:	e51b3008 	ldr	r3, [fp, #-8]
    102c:	e5932000 	ldr	r2, [r3]
    1030:	e51b300c 	ldr	r3, [fp, #-12]
    1034:	e5832000 	str	r2, [r3]
    1038:	ea00000e 	b	1078 <malloc+0xf0>
    103c:	e51b3008 	ldr	r3, [fp, #-8]
    1040:	e5932004 	ldr	r2, [r3, #4]
    1044:	e51b3010 	ldr	r3, [fp, #-16]
    1048:	e0422003 	sub	r2, r2, r3
    104c:	e51b3008 	ldr	r3, [fp, #-8]
    1050:	e5832004 	str	r2, [r3, #4]
    1054:	e51b3008 	ldr	r3, [fp, #-8]
    1058:	e5933004 	ldr	r3, [r3, #4]
    105c:	e1a03183 	lsl	r3, r3, #3
    1060:	e51b2008 	ldr	r2, [fp, #-8]
    1064:	e0823003 	add	r3, r2, r3
    1068:	e50b3008 	str	r3, [fp, #-8]
    106c:	e51b3008 	ldr	r3, [fp, #-8]
    1070:	e51b2010 	ldr	r2, [fp, #-16]
    1074:	e5832004 	str	r2, [r3, #4]
    1078:	e59f2068 	ldr	r2, [pc, #104]	@ 10e8 <malloc+0x160>
    107c:	e51b300c 	ldr	r3, [fp, #-12]
    1080:	e5823000 	str	r3, [r2]
    1084:	e51b3008 	ldr	r3, [fp, #-8]
    1088:	e2833008 	add	r3, r3, #8
    108c:	ea000012 	b	10dc <malloc+0x154>
    1090:	e59f3050 	ldr	r3, [pc, #80]	@ 10e8 <malloc+0x160>
    1094:	e5933000 	ldr	r3, [r3]
    1098:	e51b2008 	ldr	r2, [fp, #-8]
    109c:	e1520003 	cmp	r2, r3
    10a0:	1a000007 	bne	10c4 <malloc+0x13c>
    10a4:	e51b0010 	ldr	r0, [fp, #-16]
    10a8:	ebffff94 	bl	f00 <morecore>
    10ac:	e50b0008 	str	r0, [fp, #-8]
    10b0:	e51b3008 	ldr	r3, [fp, #-8]
    10b4:	e3530000 	cmp	r3, #0
    10b8:	1a000001 	bne	10c4 <malloc+0x13c>
    10bc:	e3a03000 	mov	r3, #0
    10c0:	ea000005 	b	10dc <malloc+0x154>
    10c4:	e51b3008 	ldr	r3, [fp, #-8]
    10c8:	e50b300c 	str	r3, [fp, #-12]
    10cc:	e51b3008 	ldr	r3, [fp, #-8]
    10d0:	e5933000 	ldr	r3, [r3]
    10d4:	e50b3008 	str	r3, [fp, #-8]
    10d8:	eaffffc8 	b	1000 <malloc+0x78>
    10dc:	e1a00003 	mov	r0, r3
    10e0:	e24bd004 	sub	sp, fp, #4
    10e4:	e8bd8800 	pop	{fp, pc}
    10e8:	000012c8 	.word	0x000012c8
    10ec:	000012c0 	.word	0x000012c0

000010f0 <__udivsi3>:
    10f0:	e2512001 	subs	r2, r1, #1
    10f4:	012fff1e 	bxeq	lr
    10f8:	3a000036 	bcc	11d8 <__udivsi3+0xe8>
    10fc:	e1500001 	cmp	r0, r1
    1100:	9a000022 	bls	1190 <__udivsi3+0xa0>
    1104:	e1110002 	tst	r1, r2
    1108:	0a000023 	beq	119c <__udivsi3+0xac>
    110c:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    1110:	01a01181 	lsleq	r1, r1, #3
    1114:	03a03008 	moveq	r3, #8
    1118:	13a03001 	movne	r3, #1
    111c:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    1120:	31510000 	cmpcc	r1, r0
    1124:	31a01201 	lslcc	r1, r1, #4
    1128:	31a03203 	lslcc	r3, r3, #4
    112c:	3afffffa 	bcc	111c <__udivsi3+0x2c>
    1130:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1134:	31510000 	cmpcc	r1, r0
    1138:	31a01081 	lslcc	r1, r1, #1
    113c:	31a03083 	lslcc	r3, r3, #1
    1140:	3afffffa 	bcc	1130 <__udivsi3+0x40>
    1144:	e3a02000 	mov	r2, #0
    1148:	e1500001 	cmp	r0, r1
    114c:	20400001 	subcs	r0, r0, r1
    1150:	21822003 	orrcs	r2, r2, r3
    1154:	e15000a1 	cmp	r0, r1, lsr #1
    1158:	204000a1 	subcs	r0, r0, r1, lsr #1
    115c:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1160:	e1500121 	cmp	r0, r1, lsr #2
    1164:	20400121 	subcs	r0, r0, r1, lsr #2
    1168:	21822123 	orrcs	r2, r2, r3, lsr #2
    116c:	e15001a1 	cmp	r0, r1, lsr #3
    1170:	204001a1 	subcs	r0, r0, r1, lsr #3
    1174:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1178:	e3500000 	cmp	r0, #0
    117c:	11b03223 	lsrsne	r3, r3, #4
    1180:	11a01221 	lsrne	r1, r1, #4
    1184:	1affffef 	bne	1148 <__udivsi3+0x58>
    1188:	e1a00002 	mov	r0, r2
    118c:	e12fff1e 	bx	lr
    1190:	03a00001 	moveq	r0, #1
    1194:	13a00000 	movne	r0, #0
    1198:	e12fff1e 	bx	lr
    119c:	e3510801 	cmp	r1, #65536	@ 0x10000
    11a0:	21a01821 	lsrcs	r1, r1, #16
    11a4:	23a02010 	movcs	r2, #16
    11a8:	33a02000 	movcc	r2, #0
    11ac:	e3510c01 	cmp	r1, #256	@ 0x100
    11b0:	21a01421 	lsrcs	r1, r1, #8
    11b4:	22822008 	addcs	r2, r2, #8
    11b8:	e3510010 	cmp	r1, #16
    11bc:	21a01221 	lsrcs	r1, r1, #4
    11c0:	22822004 	addcs	r2, r2, #4
    11c4:	e3510004 	cmp	r1, #4
    11c8:	82822003 	addhi	r2, r2, #3
    11cc:	908220a1 	addls	r2, r2, r1, lsr #1
    11d0:	e1a00230 	lsr	r0, r0, r2
    11d4:	e12fff1e 	bx	lr
    11d8:	e3500000 	cmp	r0, #0
    11dc:	13e00000 	mvnne	r0, #0
    11e0:	ea000007 	b	1204 <__aeabi_idiv0>

000011e4 <__aeabi_uidivmod>:
    11e4:	e3510000 	cmp	r1, #0
    11e8:	0afffffa 	beq	11d8 <__udivsi3+0xe8>
    11ec:	e92d4003 	push	{r0, r1, lr}
    11f0:	ebffffbe 	bl	10f0 <__udivsi3>
    11f4:	e8bd4006 	pop	{r1, r2, lr}
    11f8:	e0030092 	mul	r3, r2, r0
    11fc:	e0411003 	sub	r1, r1, r3
    1200:	e12fff1e 	bx	lr

00001204 <__aeabi_idiv0>:
    1204:	e12fff1e 	bx	lr
