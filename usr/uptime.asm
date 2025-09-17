
_uptime:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd008 	sub	sp, sp, #8
       c:	eb00021c 	bl	884 <uptime>
      10:	e50b0008 	str	r0, [fp, #-8]
      14:	e51b2008 	ldr	r2, [fp, #-8]
      18:	e59f1008 	ldr	r1, [pc, #8]	@ 28 <main+0x28>
      1c:	e3a00001 	mov	r0, #1
      20:	eb0002a0 	bl	aa8 <printf>
      24:	eb00016b 	bl	5d8 <exit>
      28:	00001164 	.word	0x00001164

0000002c <strcpy>:
      2c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      30:	e28db000 	add	fp, sp, #0
      34:	e24dd014 	sub	sp, sp, #20
      38:	e50b0010 	str	r0, [fp, #-16]
      3c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      40:	e51b3010 	ldr	r3, [fp, #-16]
      44:	e50b3008 	str	r3, [fp, #-8]
      48:	e1a00000 	nop			@ (mov r0, r0)
      4c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
      50:	e2823001 	add	r3, r2, #1
      54:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      58:	e51b3010 	ldr	r3, [fp, #-16]
      5c:	e2831001 	add	r1, r3, #1
      60:	e50b1010 	str	r1, [fp, #-16]
      64:	e5d22000 	ldrb	r2, [r2]
      68:	e5c32000 	strb	r2, [r3]
      6c:	e5d33000 	ldrb	r3, [r3]
      70:	e3530000 	cmp	r3, #0
      74:	1afffff4 	bne	4c <strcpy+0x20>
      78:	e51b3008 	ldr	r3, [fp, #-8]
      7c:	e1a00003 	mov	r0, r3
      80:	e28bd000 	add	sp, fp, #0
      84:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
      88:	e12fff1e 	bx	lr

0000008c <strcmp>:
      8c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      90:	e28db000 	add	fp, sp, #0
      94:	e24dd00c 	sub	sp, sp, #12
      98:	e50b0008 	str	r0, [fp, #-8]
      9c:	e50b100c 	str	r1, [fp, #-12]
      a0:	ea000005 	b	bc <strcmp+0x30>
      a4:	e51b3008 	ldr	r3, [fp, #-8]
      a8:	e2833001 	add	r3, r3, #1
      ac:	e50b3008 	str	r3, [fp, #-8]
      b0:	e51b300c 	ldr	r3, [fp, #-12]
      b4:	e2833001 	add	r3, r3, #1
      b8:	e50b300c 	str	r3, [fp, #-12]
      bc:	e51b3008 	ldr	r3, [fp, #-8]
      c0:	e5d33000 	ldrb	r3, [r3]
      c4:	e3530000 	cmp	r3, #0
      c8:	0a000005 	beq	e4 <strcmp+0x58>
      cc:	e51b3008 	ldr	r3, [fp, #-8]
      d0:	e5d32000 	ldrb	r2, [r3]
      d4:	e51b300c 	ldr	r3, [fp, #-12]
      d8:	e5d33000 	ldrb	r3, [r3]
      dc:	e1520003 	cmp	r2, r3
      e0:	0affffef 	beq	a4 <strcmp+0x18>
      e4:	e51b3008 	ldr	r3, [fp, #-8]
      e8:	e5d33000 	ldrb	r3, [r3]
      ec:	e1a02003 	mov	r2, r3
      f0:	e51b300c 	ldr	r3, [fp, #-12]
      f4:	e5d33000 	ldrb	r3, [r3]
      f8:	e0423003 	sub	r3, r2, r3
      fc:	e1a00003 	mov	r0, r3
     100:	e28bd000 	add	sp, fp, #0
     104:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     108:	e12fff1e 	bx	lr

0000010c <strlen>:
     10c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     110:	e28db000 	add	fp, sp, #0
     114:	e24dd014 	sub	sp, sp, #20
     118:	e50b0010 	str	r0, [fp, #-16]
     11c:	e3a03000 	mov	r3, #0
     120:	e50b3008 	str	r3, [fp, #-8]
     124:	ea000002 	b	134 <strlen+0x28>
     128:	e51b3008 	ldr	r3, [fp, #-8]
     12c:	e2833001 	add	r3, r3, #1
     130:	e50b3008 	str	r3, [fp, #-8]
     134:	e51b3008 	ldr	r3, [fp, #-8]
     138:	e51b2010 	ldr	r2, [fp, #-16]
     13c:	e0823003 	add	r3, r2, r3
     140:	e5d33000 	ldrb	r3, [r3]
     144:	e3530000 	cmp	r3, #0
     148:	1afffff6 	bne	128 <strlen+0x1c>
     14c:	e51b3008 	ldr	r3, [fp, #-8]
     150:	e1a00003 	mov	r0, r3
     154:	e28bd000 	add	sp, fp, #0
     158:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     15c:	e12fff1e 	bx	lr

00000160 <memset>:
     160:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     164:	e28db000 	add	fp, sp, #0
     168:	e24dd024 	sub	sp, sp, #36	@ 0x24
     16c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     170:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     174:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     178:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     17c:	e50b3008 	str	r3, [fp, #-8]
     180:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     184:	e54b300d 	strb	r3, [fp, #-13]
     188:	e55b200d 	ldrb	r2, [fp, #-13]
     18c:	e1a03002 	mov	r3, r2
     190:	e1a03403 	lsl	r3, r3, #8
     194:	e0833002 	add	r3, r3, r2
     198:	e1a03803 	lsl	r3, r3, #16
     19c:	e1a02003 	mov	r2, r3
     1a0:	e55b300d 	ldrb	r3, [fp, #-13]
     1a4:	e1a03403 	lsl	r3, r3, #8
     1a8:	e1822003 	orr	r2, r2, r3
     1ac:	e55b300d 	ldrb	r3, [fp, #-13]
     1b0:	e1823003 	orr	r3, r2, r3
     1b4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     1b8:	ea000008 	b	1e0 <memset+0x80>
     1bc:	e51b3008 	ldr	r3, [fp, #-8]
     1c0:	e55b200d 	ldrb	r2, [fp, #-13]
     1c4:	e5c32000 	strb	r2, [r3]
     1c8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     1cc:	e2433001 	sub	r3, r3, #1
     1d0:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     1d4:	e51b3008 	ldr	r3, [fp, #-8]
     1d8:	e2833001 	add	r3, r3, #1
     1dc:	e50b3008 	str	r3, [fp, #-8]
     1e0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     1e4:	e3530000 	cmp	r3, #0
     1e8:	0a000003 	beq	1fc <memset+0x9c>
     1ec:	e51b3008 	ldr	r3, [fp, #-8]
     1f0:	e2033003 	and	r3, r3, #3
     1f4:	e3530000 	cmp	r3, #0
     1f8:	1affffef 	bne	1bc <memset+0x5c>
     1fc:	e51b3008 	ldr	r3, [fp, #-8]
     200:	e50b300c 	str	r3, [fp, #-12]
     204:	ea000008 	b	22c <memset+0xcc>
     208:	e51b300c 	ldr	r3, [fp, #-12]
     20c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     210:	e5832000 	str	r2, [r3]
     214:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     218:	e2433004 	sub	r3, r3, #4
     21c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     220:	e51b300c 	ldr	r3, [fp, #-12]
     224:	e2833004 	add	r3, r3, #4
     228:	e50b300c 	str	r3, [fp, #-12]
     22c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     230:	e3530003 	cmp	r3, #3
     234:	8afffff3 	bhi	208 <memset+0xa8>
     238:	e51b300c 	ldr	r3, [fp, #-12]
     23c:	e50b3008 	str	r3, [fp, #-8]
     240:	ea000008 	b	268 <memset+0x108>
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
     270:	1afffff3 	bne	244 <memset+0xe4>
     274:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     278:	e1a00003 	mov	r0, r3
     27c:	e28bd000 	add	sp, fp, #0
     280:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     284:	e12fff1e 	bx	lr

00000288 <gets>:
     288:	e92d4800 	push	{fp, lr}
     28c:	e28db004 	add	fp, sp, #4
     290:	e24dd018 	sub	sp, sp, #24
     294:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     298:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     29c:	e3a03000 	mov	r3, #0
     2a0:	e50b3008 	str	r3, [fp, #-8]
     2a4:	ea000016 	b	304 <gets+0x7c>
     2a8:	e24b300d 	sub	r3, fp, #13
     2ac:	e3a02001 	mov	r2, #1
     2b0:	e1a01003 	mov	r1, r3
     2b4:	e3a00000 	mov	r0, #0
     2b8:	eb0000e1 	bl	644 <read>
     2bc:	e50b000c 	str	r0, [fp, #-12]
     2c0:	e51b300c 	ldr	r3, [fp, #-12]
     2c4:	e3530000 	cmp	r3, #0
     2c8:	da000013 	ble	31c <gets+0x94>
     2cc:	e51b3008 	ldr	r3, [fp, #-8]
     2d0:	e2832001 	add	r2, r3, #1
     2d4:	e50b2008 	str	r2, [fp, #-8]
     2d8:	e1a02003 	mov	r2, r3
     2dc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     2e0:	e0833002 	add	r3, r3, r2
     2e4:	e55b200d 	ldrb	r2, [fp, #-13]
     2e8:	e5c32000 	strb	r2, [r3]
     2ec:	e55b300d 	ldrb	r3, [fp, #-13]
     2f0:	e353000a 	cmp	r3, #10
     2f4:	0a000009 	beq	320 <gets+0x98>
     2f8:	e55b300d 	ldrb	r3, [fp, #-13]
     2fc:	e353000d 	cmp	r3, #13
     300:	0a000006 	beq	320 <gets+0x98>
     304:	e51b3008 	ldr	r3, [fp, #-8]
     308:	e2833001 	add	r3, r3, #1
     30c:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     310:	e1520003 	cmp	r2, r3
     314:	caffffe3 	bgt	2a8 <gets+0x20>
     318:	ea000000 	b	320 <gets+0x98>
     31c:	e1a00000 	nop			@ (mov r0, r0)
     320:	e51b3008 	ldr	r3, [fp, #-8]
     324:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     328:	e0823003 	add	r3, r2, r3
     32c:	e3a02000 	mov	r2, #0
     330:	e5c32000 	strb	r2, [r3]
     334:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     338:	e1a00003 	mov	r0, r3
     33c:	e24bd004 	sub	sp, fp, #4
     340:	e8bd8800 	pop	{fp, pc}

00000344 <stat>:
     344:	e92d4800 	push	{fp, lr}
     348:	e28db004 	add	fp, sp, #4
     34c:	e24dd010 	sub	sp, sp, #16
     350:	e50b0010 	str	r0, [fp, #-16]
     354:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     358:	e3a01000 	mov	r1, #0
     35c:	e51b0010 	ldr	r0, [fp, #-16]
     360:	eb0000e4 	bl	6f8 <open>
     364:	e50b0008 	str	r0, [fp, #-8]
     368:	e51b3008 	ldr	r3, [fp, #-8]
     36c:	e3530000 	cmp	r3, #0
     370:	aa000001 	bge	37c <stat+0x38>
     374:	e3e03000 	mvn	r3, #0
     378:	ea000006 	b	398 <stat+0x54>
     37c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     380:	e51b0008 	ldr	r0, [fp, #-8]
     384:	eb0000f6 	bl	764 <fstat>
     388:	e50b000c 	str	r0, [fp, #-12]
     38c:	e51b0008 	ldr	r0, [fp, #-8]
     390:	eb0000bd 	bl	68c <close>
     394:	e51b300c 	ldr	r3, [fp, #-12]
     398:	e1a00003 	mov	r0, r3
     39c:	e24bd004 	sub	sp, fp, #4
     3a0:	e8bd8800 	pop	{fp, pc}

000003a4 <atoi>:
     3a4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3a8:	e28db000 	add	fp, sp, #0
     3ac:	e24dd014 	sub	sp, sp, #20
     3b0:	e50b0010 	str	r0, [fp, #-16]
     3b4:	e3a03000 	mov	r3, #0
     3b8:	e50b3008 	str	r3, [fp, #-8]
     3bc:	ea00000c 	b	3f4 <atoi+0x50>
     3c0:	e51b2008 	ldr	r2, [fp, #-8]
     3c4:	e1a03002 	mov	r3, r2
     3c8:	e1a03103 	lsl	r3, r3, #2
     3cc:	e0833002 	add	r3, r3, r2
     3d0:	e1a03083 	lsl	r3, r3, #1
     3d4:	e1a01003 	mov	r1, r3
     3d8:	e51b3010 	ldr	r3, [fp, #-16]
     3dc:	e2832001 	add	r2, r3, #1
     3e0:	e50b2010 	str	r2, [fp, #-16]
     3e4:	e5d33000 	ldrb	r3, [r3]
     3e8:	e0813003 	add	r3, r1, r3
     3ec:	e2433030 	sub	r3, r3, #48	@ 0x30
     3f0:	e50b3008 	str	r3, [fp, #-8]
     3f4:	e51b3010 	ldr	r3, [fp, #-16]
     3f8:	e5d33000 	ldrb	r3, [r3]
     3fc:	e353002f 	cmp	r3, #47	@ 0x2f
     400:	9a000003 	bls	414 <atoi+0x70>
     404:	e51b3010 	ldr	r3, [fp, #-16]
     408:	e5d33000 	ldrb	r3, [r3]
     40c:	e3530039 	cmp	r3, #57	@ 0x39
     410:	9affffea 	bls	3c0 <atoi+0x1c>
     414:	e51b3008 	ldr	r3, [fp, #-8]
     418:	e1a00003 	mov	r0, r3
     41c:	e28bd000 	add	sp, fp, #0
     420:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     424:	e12fff1e 	bx	lr

00000428 <memmove>:
     428:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     42c:	e28db000 	add	fp, sp, #0
     430:	e24dd01c 	sub	sp, sp, #28
     434:	e50b0010 	str	r0, [fp, #-16]
     438:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     43c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     440:	e51b3010 	ldr	r3, [fp, #-16]
     444:	e50b3008 	str	r3, [fp, #-8]
     448:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     44c:	e50b300c 	str	r3, [fp, #-12]
     450:	ea000007 	b	474 <memmove+0x4c>
     454:	e51b200c 	ldr	r2, [fp, #-12]
     458:	e2823001 	add	r3, r2, #1
     45c:	e50b300c 	str	r3, [fp, #-12]
     460:	e51b3008 	ldr	r3, [fp, #-8]
     464:	e2831001 	add	r1, r3, #1
     468:	e50b1008 	str	r1, [fp, #-8]
     46c:	e5d22000 	ldrb	r2, [r2]
     470:	e5c32000 	strb	r2, [r3]
     474:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     478:	e2432001 	sub	r2, r3, #1
     47c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     480:	e3530000 	cmp	r3, #0
     484:	cafffff2 	bgt	454 <memmove+0x2c>
     488:	e51b3010 	ldr	r3, [fp, #-16]
     48c:	e1a00003 	mov	r0, r3
     490:	e28bd000 	add	sp, fp, #0
     494:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     498:	e12fff1e 	bx	lr

0000049c <strncmp>:
     49c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4a0:	e28db000 	add	fp, sp, #0
     4a4:	e24dd014 	sub	sp, sp, #20
     4a8:	e50b0008 	str	r0, [fp, #-8]
     4ac:	e50b100c 	str	r1, [fp, #-12]
     4b0:	e50b2010 	str	r2, [fp, #-16]
     4b4:	ea000008 	b	4dc <strncmp+0x40>
     4b8:	e51b3010 	ldr	r3, [fp, #-16]
     4bc:	e2433001 	sub	r3, r3, #1
     4c0:	e50b3010 	str	r3, [fp, #-16]
     4c4:	e51b3008 	ldr	r3, [fp, #-8]
     4c8:	e2833001 	add	r3, r3, #1
     4cc:	e50b3008 	str	r3, [fp, #-8]
     4d0:	e51b300c 	ldr	r3, [fp, #-12]
     4d4:	e2833001 	add	r3, r3, #1
     4d8:	e50b300c 	str	r3, [fp, #-12]
     4dc:	e51b3010 	ldr	r3, [fp, #-16]
     4e0:	e3530000 	cmp	r3, #0
     4e4:	0a000009 	beq	510 <strncmp+0x74>
     4e8:	e51b3008 	ldr	r3, [fp, #-8]
     4ec:	e5d33000 	ldrb	r3, [r3]
     4f0:	e3530000 	cmp	r3, #0
     4f4:	0a000005 	beq	510 <strncmp+0x74>
     4f8:	e51b3008 	ldr	r3, [fp, #-8]
     4fc:	e5d32000 	ldrb	r2, [r3]
     500:	e51b300c 	ldr	r3, [fp, #-12]
     504:	e5d33000 	ldrb	r3, [r3]
     508:	e1520003 	cmp	r2, r3
     50c:	0affffe9 	beq	4b8 <strncmp+0x1c>
     510:	e51b3010 	ldr	r3, [fp, #-16]
     514:	e3530000 	cmp	r3, #0
     518:	1a000001 	bne	524 <strncmp+0x88>
     51c:	e3a03000 	mov	r3, #0
     520:	ea000005 	b	53c <strncmp+0xa0>
     524:	e51b3008 	ldr	r3, [fp, #-8]
     528:	e5d33000 	ldrb	r3, [r3]
     52c:	e1a02003 	mov	r2, r3
     530:	e51b300c 	ldr	r3, [fp, #-12]
     534:	e5d33000 	ldrb	r3, [r3]
     538:	e0423003 	sub	r3, r2, r3
     53c:	e1a00003 	mov	r0, r3
     540:	e28bd000 	add	sp, fp, #0
     544:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     548:	e12fff1e 	bx	lr

0000054c <strchr>:
     54c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     550:	e28db000 	add	fp, sp, #0
     554:	e24dd00c 	sub	sp, sp, #12
     558:	e50b0008 	str	r0, [fp, #-8]
     55c:	e1a03001 	mov	r3, r1
     560:	e54b3009 	strb	r3, [fp, #-9]
     564:	ea000009 	b	590 <strchr+0x44>
     568:	e51b3008 	ldr	r3, [fp, #-8]
     56c:	e5d33000 	ldrb	r3, [r3]
     570:	e55b2009 	ldrb	r2, [fp, #-9]
     574:	e1520003 	cmp	r2, r3
     578:	1a000001 	bne	584 <strchr+0x38>
     57c:	e51b3008 	ldr	r3, [fp, #-8]
     580:	ea000007 	b	5a4 <strchr+0x58>
     584:	e51b3008 	ldr	r3, [fp, #-8]
     588:	e2833001 	add	r3, r3, #1
     58c:	e50b3008 	str	r3, [fp, #-8]
     590:	e51b3008 	ldr	r3, [fp, #-8]
     594:	e5d33000 	ldrb	r3, [r3]
     598:	e3530000 	cmp	r3, #0
     59c:	1afffff1 	bne	568 <strchr+0x1c>
     5a0:	e3a03000 	mov	r3, #0
     5a4:	e1a00003 	mov	r0, r3
     5a8:	e28bd000 	add	sp, fp, #0
     5ac:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     5b0:	e12fff1e 	bx	lr

000005b4 <fork>:
     5b4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5b8:	e1a04003 	mov	r4, r3
     5bc:	e1a03002 	mov	r3, r2
     5c0:	e1a02001 	mov	r2, r1
     5c4:	e1a01000 	mov	r1, r0
     5c8:	e3a00001 	mov	r0, #1
     5cc:	ef000000 	svc	0x00000000
     5d0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     5d4:	e12fff1e 	bx	lr

000005d8 <exit>:
     5d8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5dc:	e1a04003 	mov	r4, r3
     5e0:	e1a03002 	mov	r3, r2
     5e4:	e1a02001 	mov	r2, r1
     5e8:	e1a01000 	mov	r1, r0
     5ec:	e3a00002 	mov	r0, #2
     5f0:	ef000000 	svc	0x00000000
     5f4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     5f8:	e12fff1e 	bx	lr

000005fc <wait>:
     5fc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     600:	e1a04003 	mov	r4, r3
     604:	e1a03002 	mov	r3, r2
     608:	e1a02001 	mov	r2, r1
     60c:	e1a01000 	mov	r1, r0
     610:	e3a00003 	mov	r0, #3
     614:	ef000000 	svc	0x00000000
     618:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     61c:	e12fff1e 	bx	lr

00000620 <pipe>:
     620:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     624:	e1a04003 	mov	r4, r3
     628:	e1a03002 	mov	r3, r2
     62c:	e1a02001 	mov	r2, r1
     630:	e1a01000 	mov	r1, r0
     634:	e3a00004 	mov	r0, #4
     638:	ef000000 	svc	0x00000000
     63c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     640:	e12fff1e 	bx	lr

00000644 <read>:
     644:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     648:	e1a04003 	mov	r4, r3
     64c:	e1a03002 	mov	r3, r2
     650:	e1a02001 	mov	r2, r1
     654:	e1a01000 	mov	r1, r0
     658:	e3a00005 	mov	r0, #5
     65c:	ef000000 	svc	0x00000000
     660:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     664:	e12fff1e 	bx	lr

00000668 <write>:
     668:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     66c:	e1a04003 	mov	r4, r3
     670:	e1a03002 	mov	r3, r2
     674:	e1a02001 	mov	r2, r1
     678:	e1a01000 	mov	r1, r0
     67c:	e3a00010 	mov	r0, #16
     680:	ef000000 	svc	0x00000000
     684:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     688:	e12fff1e 	bx	lr

0000068c <close>:
     68c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     690:	e1a04003 	mov	r4, r3
     694:	e1a03002 	mov	r3, r2
     698:	e1a02001 	mov	r2, r1
     69c:	e1a01000 	mov	r1, r0
     6a0:	e3a00015 	mov	r0, #21
     6a4:	ef000000 	svc	0x00000000
     6a8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6ac:	e12fff1e 	bx	lr

000006b0 <kill>:
     6b0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6b4:	e1a04003 	mov	r4, r3
     6b8:	e1a03002 	mov	r3, r2
     6bc:	e1a02001 	mov	r2, r1
     6c0:	e1a01000 	mov	r1, r0
     6c4:	e3a00006 	mov	r0, #6
     6c8:	ef000000 	svc	0x00000000
     6cc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6d0:	e12fff1e 	bx	lr

000006d4 <exec>:
     6d4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6d8:	e1a04003 	mov	r4, r3
     6dc:	e1a03002 	mov	r3, r2
     6e0:	e1a02001 	mov	r2, r1
     6e4:	e1a01000 	mov	r1, r0
     6e8:	e3a00007 	mov	r0, #7
     6ec:	ef000000 	svc	0x00000000
     6f0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6f4:	e12fff1e 	bx	lr

000006f8 <open>:
     6f8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6fc:	e1a04003 	mov	r4, r3
     700:	e1a03002 	mov	r3, r2
     704:	e1a02001 	mov	r2, r1
     708:	e1a01000 	mov	r1, r0
     70c:	e3a0000f 	mov	r0, #15
     710:	ef000000 	svc	0x00000000
     714:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     718:	e12fff1e 	bx	lr

0000071c <mknod>:
     71c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     720:	e1a04003 	mov	r4, r3
     724:	e1a03002 	mov	r3, r2
     728:	e1a02001 	mov	r2, r1
     72c:	e1a01000 	mov	r1, r0
     730:	e3a00011 	mov	r0, #17
     734:	ef000000 	svc	0x00000000
     738:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     73c:	e12fff1e 	bx	lr

00000740 <unlink>:
     740:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     744:	e1a04003 	mov	r4, r3
     748:	e1a03002 	mov	r3, r2
     74c:	e1a02001 	mov	r2, r1
     750:	e1a01000 	mov	r1, r0
     754:	e3a00012 	mov	r0, #18
     758:	ef000000 	svc	0x00000000
     75c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     760:	e12fff1e 	bx	lr

00000764 <fstat>:
     764:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     768:	e1a04003 	mov	r4, r3
     76c:	e1a03002 	mov	r3, r2
     770:	e1a02001 	mov	r2, r1
     774:	e1a01000 	mov	r1, r0
     778:	e3a00008 	mov	r0, #8
     77c:	ef000000 	svc	0x00000000
     780:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     784:	e12fff1e 	bx	lr

00000788 <link>:
     788:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     78c:	e1a04003 	mov	r4, r3
     790:	e1a03002 	mov	r3, r2
     794:	e1a02001 	mov	r2, r1
     798:	e1a01000 	mov	r1, r0
     79c:	e3a00013 	mov	r0, #19
     7a0:	ef000000 	svc	0x00000000
     7a4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7a8:	e12fff1e 	bx	lr

000007ac <mkdir>:
     7ac:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7b0:	e1a04003 	mov	r4, r3
     7b4:	e1a03002 	mov	r3, r2
     7b8:	e1a02001 	mov	r2, r1
     7bc:	e1a01000 	mov	r1, r0
     7c0:	e3a00014 	mov	r0, #20
     7c4:	ef000000 	svc	0x00000000
     7c8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7cc:	e12fff1e 	bx	lr

000007d0 <chdir>:
     7d0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7d4:	e1a04003 	mov	r4, r3
     7d8:	e1a03002 	mov	r3, r2
     7dc:	e1a02001 	mov	r2, r1
     7e0:	e1a01000 	mov	r1, r0
     7e4:	e3a00009 	mov	r0, #9
     7e8:	ef000000 	svc	0x00000000
     7ec:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7f0:	e12fff1e 	bx	lr

000007f4 <dup>:
     7f4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7f8:	e1a04003 	mov	r4, r3
     7fc:	e1a03002 	mov	r3, r2
     800:	e1a02001 	mov	r2, r1
     804:	e1a01000 	mov	r1, r0
     808:	e3a0000a 	mov	r0, #10
     80c:	ef000000 	svc	0x00000000
     810:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     814:	e12fff1e 	bx	lr

00000818 <getpid>:
     818:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     81c:	e1a04003 	mov	r4, r3
     820:	e1a03002 	mov	r3, r2
     824:	e1a02001 	mov	r2, r1
     828:	e1a01000 	mov	r1, r0
     82c:	e3a0000b 	mov	r0, #11
     830:	ef000000 	svc	0x00000000
     834:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     838:	e12fff1e 	bx	lr

0000083c <sbrk>:
     83c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     840:	e1a04003 	mov	r4, r3
     844:	e1a03002 	mov	r3, r2
     848:	e1a02001 	mov	r2, r1
     84c:	e1a01000 	mov	r1, r0
     850:	e3a0000c 	mov	r0, #12
     854:	ef000000 	svc	0x00000000
     858:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     85c:	e12fff1e 	bx	lr

00000860 <sleep>:
     860:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     864:	e1a04003 	mov	r4, r3
     868:	e1a03002 	mov	r3, r2
     86c:	e1a02001 	mov	r2, r1
     870:	e1a01000 	mov	r1, r0
     874:	e3a0000d 	mov	r0, #13
     878:	ef000000 	svc	0x00000000
     87c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     880:	e12fff1e 	bx	lr

00000884 <uptime>:
     884:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     888:	e1a04003 	mov	r4, r3
     88c:	e1a03002 	mov	r3, r2
     890:	e1a02001 	mov	r2, r1
     894:	e1a01000 	mov	r1, r0
     898:	e3a0000e 	mov	r0, #14
     89c:	ef000000 	svc	0x00000000
     8a0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8a4:	e12fff1e 	bx	lr

000008a8 <getprocinfo>:
     8a8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8ac:	e1a04003 	mov	r4, r3
     8b0:	e1a03002 	mov	r3, r2
     8b4:	e1a02001 	mov	r2, r1
     8b8:	e1a01000 	mov	r1, r0
     8bc:	e3a00019 	mov	r0, #25
     8c0:	ef000000 	svc	0x00000000
     8c4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8c8:	e12fff1e 	bx	lr

000008cc <settickets>:
     8cc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8d0:	e1a04003 	mov	r4, r3
     8d4:	e1a03002 	mov	r3, r2
     8d8:	e1a02001 	mov	r2, r1
     8dc:	e1a01000 	mov	r1, r0
     8e0:	e3a00017 	mov	r0, #23
     8e4:	ef000000 	svc	0x00000000
     8e8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8ec:	e12fff1e 	bx	lr

000008f0 <getpinfo>:
     8f0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8f4:	e1a04003 	mov	r4, r3
     8f8:	e1a03002 	mov	r3, r2
     8fc:	e1a02001 	mov	r2, r1
     900:	e1a01000 	mov	r1, r0
     904:	e3a00016 	mov	r0, #22
     908:	ef000000 	svc	0x00000000
     90c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     910:	e12fff1e 	bx	lr

00000914 <srand>:
     914:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     918:	e1a04003 	mov	r4, r3
     91c:	e1a03002 	mov	r3, r2
     920:	e1a02001 	mov	r2, r1
     924:	e1a01000 	mov	r1, r0
     928:	e3a00018 	mov	r0, #24
     92c:	ef000000 	svc	0x00000000
     930:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     934:	e12fff1e 	bx	lr

00000938 <putc>:
     938:	e92d4800 	push	{fp, lr}
     93c:	e28db004 	add	fp, sp, #4
     940:	e24dd008 	sub	sp, sp, #8
     944:	e50b0008 	str	r0, [fp, #-8]
     948:	e1a03001 	mov	r3, r1
     94c:	e54b3009 	strb	r3, [fp, #-9]
     950:	e24b3009 	sub	r3, fp, #9
     954:	e3a02001 	mov	r2, #1
     958:	e1a01003 	mov	r1, r3
     95c:	e51b0008 	ldr	r0, [fp, #-8]
     960:	ebffff40 	bl	668 <write>
     964:	e1a00000 	nop			@ (mov r0, r0)
     968:	e24bd004 	sub	sp, fp, #4
     96c:	e8bd8800 	pop	{fp, pc}

00000970 <printint>:
     970:	e92d4800 	push	{fp, lr}
     974:	e28db004 	add	fp, sp, #4
     978:	e24dd030 	sub	sp, sp, #48	@ 0x30
     97c:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     980:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     984:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     988:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     98c:	e3a03000 	mov	r3, #0
     990:	e50b300c 	str	r3, [fp, #-12]
     994:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     998:	e3530000 	cmp	r3, #0
     99c:	0a000008 	beq	9c4 <printint+0x54>
     9a0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     9a4:	e3530000 	cmp	r3, #0
     9a8:	aa000005 	bge	9c4 <printint+0x54>
     9ac:	e3a03001 	mov	r3, #1
     9b0:	e50b300c 	str	r3, [fp, #-12]
     9b4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     9b8:	e2633000 	rsb	r3, r3, #0
     9bc:	e50b3010 	str	r3, [fp, #-16]
     9c0:	ea000001 	b	9cc <printint+0x5c>
     9c4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     9c8:	e50b3010 	str	r3, [fp, #-16]
     9cc:	e3a03000 	mov	r3, #0
     9d0:	e50b3008 	str	r3, [fp, #-8]
     9d4:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     9d8:	e51b3010 	ldr	r3, [fp, #-16]
     9dc:	e1a01002 	mov	r1, r2
     9e0:	e1a00003 	mov	r0, r3
     9e4:	eb0001d5 	bl	1140 <__aeabi_uidivmod>
     9e8:	e1a03001 	mov	r3, r1
     9ec:	e1a01003 	mov	r1, r3
     9f0:	e51b3008 	ldr	r3, [fp, #-8]
     9f4:	e2832001 	add	r2, r3, #1
     9f8:	e50b2008 	str	r2, [fp, #-8]
     9fc:	e59f20a0 	ldr	r2, [pc, #160]	@ aa4 <printint+0x134>
     a00:	e7d22001 	ldrb	r2, [r2, r1]
     a04:	e2433004 	sub	r3, r3, #4
     a08:	e083300b 	add	r3, r3, fp
     a0c:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     a10:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     a14:	e1a01003 	mov	r1, r3
     a18:	e51b0010 	ldr	r0, [fp, #-16]
     a1c:	eb00018a 	bl	104c <__udivsi3>
     a20:	e1a03000 	mov	r3, r0
     a24:	e50b3010 	str	r3, [fp, #-16]
     a28:	e51b3010 	ldr	r3, [fp, #-16]
     a2c:	e3530000 	cmp	r3, #0
     a30:	1affffe7 	bne	9d4 <printint+0x64>
     a34:	e51b300c 	ldr	r3, [fp, #-12]
     a38:	e3530000 	cmp	r3, #0
     a3c:	0a00000e 	beq	a7c <printint+0x10c>
     a40:	e51b3008 	ldr	r3, [fp, #-8]
     a44:	e2832001 	add	r2, r3, #1
     a48:	e50b2008 	str	r2, [fp, #-8]
     a4c:	e2433004 	sub	r3, r3, #4
     a50:	e083300b 	add	r3, r3, fp
     a54:	e3a0202d 	mov	r2, #45	@ 0x2d
     a58:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     a5c:	ea000006 	b	a7c <printint+0x10c>
     a60:	e24b2020 	sub	r2, fp, #32
     a64:	e51b3008 	ldr	r3, [fp, #-8]
     a68:	e0823003 	add	r3, r2, r3
     a6c:	e5d33000 	ldrb	r3, [r3]
     a70:	e1a01003 	mov	r1, r3
     a74:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     a78:	ebffffae 	bl	938 <putc>
     a7c:	e51b3008 	ldr	r3, [fp, #-8]
     a80:	e2433001 	sub	r3, r3, #1
     a84:	e50b3008 	str	r3, [fp, #-8]
     a88:	e51b3008 	ldr	r3, [fp, #-8]
     a8c:	e3530000 	cmp	r3, #0
     a90:	aafffff2 	bge	a60 <printint+0xf0>
     a94:	e1a00000 	nop			@ (mov r0, r0)
     a98:	e1a00000 	nop			@ (mov r0, r0)
     a9c:	e24bd004 	sub	sp, fp, #4
     aa0:	e8bd8800 	pop	{fp, pc}
     aa4:	00001188 	.word	0x00001188

00000aa8 <printf>:
     aa8:	e92d000e 	push	{r1, r2, r3}
     aac:	e92d4800 	push	{fp, lr}
     ab0:	e28db004 	add	fp, sp, #4
     ab4:	e24dd024 	sub	sp, sp, #36	@ 0x24
     ab8:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     abc:	e3a03000 	mov	r3, #0
     ac0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     ac4:	e28b3008 	add	r3, fp, #8
     ac8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     acc:	e3a03000 	mov	r3, #0
     ad0:	e50b3010 	str	r3, [fp, #-16]
     ad4:	ea000074 	b	cac <printf+0x204>
     ad8:	e59b2004 	ldr	r2, [fp, #4]
     adc:	e51b3010 	ldr	r3, [fp, #-16]
     ae0:	e0823003 	add	r3, r2, r3
     ae4:	e5d33000 	ldrb	r3, [r3]
     ae8:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     aec:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     af0:	e3530000 	cmp	r3, #0
     af4:	1a00000b 	bne	b28 <printf+0x80>
     af8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     afc:	e3530025 	cmp	r3, #37	@ 0x25
     b00:	1a000002 	bne	b10 <printf+0x68>
     b04:	e3a03025 	mov	r3, #37	@ 0x25
     b08:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     b0c:	ea000063 	b	ca0 <printf+0x1f8>
     b10:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b14:	e6ef3073 	uxtb	r3, r3
     b18:	e1a01003 	mov	r1, r3
     b1c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b20:	ebffff84 	bl	938 <putc>
     b24:	ea00005d 	b	ca0 <printf+0x1f8>
     b28:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     b2c:	e3530025 	cmp	r3, #37	@ 0x25
     b30:	1a00005a 	bne	ca0 <printf+0x1f8>
     b34:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b38:	e3530064 	cmp	r3, #100	@ 0x64
     b3c:	1a00000a 	bne	b6c <printf+0xc4>
     b40:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b44:	e5933000 	ldr	r3, [r3]
     b48:	e1a01003 	mov	r1, r3
     b4c:	e3a03001 	mov	r3, #1
     b50:	e3a0200a 	mov	r2, #10
     b54:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b58:	ebffff84 	bl	970 <printint>
     b5c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b60:	e2833004 	add	r3, r3, #4
     b64:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b68:	ea00004a 	b	c98 <printf+0x1f0>
     b6c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b70:	e3530078 	cmp	r3, #120	@ 0x78
     b74:	0a000002 	beq	b84 <printf+0xdc>
     b78:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b7c:	e3530070 	cmp	r3, #112	@ 0x70
     b80:	1a00000a 	bne	bb0 <printf+0x108>
     b84:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b88:	e5933000 	ldr	r3, [r3]
     b8c:	e1a01003 	mov	r1, r3
     b90:	e3a03000 	mov	r3, #0
     b94:	e3a02010 	mov	r2, #16
     b98:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b9c:	ebffff73 	bl	970 <printint>
     ba0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ba4:	e2833004 	add	r3, r3, #4
     ba8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     bac:	ea000039 	b	c98 <printf+0x1f0>
     bb0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bb4:	e3530073 	cmp	r3, #115	@ 0x73
     bb8:	1a000018 	bne	c20 <printf+0x178>
     bbc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     bc0:	e5933000 	ldr	r3, [r3]
     bc4:	e50b300c 	str	r3, [fp, #-12]
     bc8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     bcc:	e2833004 	add	r3, r3, #4
     bd0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     bd4:	e51b300c 	ldr	r3, [fp, #-12]
     bd8:	e3530000 	cmp	r3, #0
     bdc:	1a00000a 	bne	c0c <printf+0x164>
     be0:	e59f30f4 	ldr	r3, [pc, #244]	@ cdc <printf+0x234>
     be4:	e50b300c 	str	r3, [fp, #-12]
     be8:	ea000007 	b	c0c <printf+0x164>
     bec:	e51b300c 	ldr	r3, [fp, #-12]
     bf0:	e5d33000 	ldrb	r3, [r3]
     bf4:	e1a01003 	mov	r1, r3
     bf8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     bfc:	ebffff4d 	bl	938 <putc>
     c00:	e51b300c 	ldr	r3, [fp, #-12]
     c04:	e2833001 	add	r3, r3, #1
     c08:	e50b300c 	str	r3, [fp, #-12]
     c0c:	e51b300c 	ldr	r3, [fp, #-12]
     c10:	e5d33000 	ldrb	r3, [r3]
     c14:	e3530000 	cmp	r3, #0
     c18:	1afffff3 	bne	bec <printf+0x144>
     c1c:	ea00001d 	b	c98 <printf+0x1f0>
     c20:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c24:	e3530063 	cmp	r3, #99	@ 0x63
     c28:	1a000009 	bne	c54 <printf+0x1ac>
     c2c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c30:	e5933000 	ldr	r3, [r3]
     c34:	e6ef3073 	uxtb	r3, r3
     c38:	e1a01003 	mov	r1, r3
     c3c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c40:	ebffff3c 	bl	938 <putc>
     c44:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c48:	e2833004 	add	r3, r3, #4
     c4c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c50:	ea000010 	b	c98 <printf+0x1f0>
     c54:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c58:	e3530025 	cmp	r3, #37	@ 0x25
     c5c:	1a000005 	bne	c78 <printf+0x1d0>
     c60:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c64:	e6ef3073 	uxtb	r3, r3
     c68:	e1a01003 	mov	r1, r3
     c6c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c70:	ebffff30 	bl	938 <putc>
     c74:	ea000007 	b	c98 <printf+0x1f0>
     c78:	e3a01025 	mov	r1, #37	@ 0x25
     c7c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c80:	ebffff2c 	bl	938 <putc>
     c84:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c88:	e6ef3073 	uxtb	r3, r3
     c8c:	e1a01003 	mov	r1, r3
     c90:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c94:	ebffff27 	bl	938 <putc>
     c98:	e3a03000 	mov	r3, #0
     c9c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     ca0:	e51b3010 	ldr	r3, [fp, #-16]
     ca4:	e2833001 	add	r3, r3, #1
     ca8:	e50b3010 	str	r3, [fp, #-16]
     cac:	e59b2004 	ldr	r2, [fp, #4]
     cb0:	e51b3010 	ldr	r3, [fp, #-16]
     cb4:	e0823003 	add	r3, r2, r3
     cb8:	e5d33000 	ldrb	r3, [r3]
     cbc:	e3530000 	cmp	r3, #0
     cc0:	1affff84 	bne	ad8 <printf+0x30>
     cc4:	e1a00000 	nop			@ (mov r0, r0)
     cc8:	e1a00000 	nop			@ (mov r0, r0)
     ccc:	e24bd004 	sub	sp, fp, #4
     cd0:	e8bd4800 	pop	{fp, lr}
     cd4:	e28dd00c 	add	sp, sp, #12
     cd8:	e12fff1e 	bx	lr
     cdc:	00001180 	.word	0x00001180

00000ce0 <free>:
     ce0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     ce4:	e28db000 	add	fp, sp, #0
     ce8:	e24dd014 	sub	sp, sp, #20
     cec:	e50b0010 	str	r0, [fp, #-16]
     cf0:	e51b3010 	ldr	r3, [fp, #-16]
     cf4:	e2433008 	sub	r3, r3, #8
     cf8:	e50b300c 	str	r3, [fp, #-12]
     cfc:	e59f3154 	ldr	r3, [pc, #340]	@ e58 <free+0x178>
     d00:	e5933000 	ldr	r3, [r3]
     d04:	e50b3008 	str	r3, [fp, #-8]
     d08:	ea000010 	b	d50 <free+0x70>
     d0c:	e51b3008 	ldr	r3, [fp, #-8]
     d10:	e5933000 	ldr	r3, [r3]
     d14:	e51b2008 	ldr	r2, [fp, #-8]
     d18:	e1520003 	cmp	r2, r3
     d1c:	3a000008 	bcc	d44 <free+0x64>
     d20:	e51b200c 	ldr	r2, [fp, #-12]
     d24:	e51b3008 	ldr	r3, [fp, #-8]
     d28:	e1520003 	cmp	r2, r3
     d2c:	8a000010 	bhi	d74 <free+0x94>
     d30:	e51b3008 	ldr	r3, [fp, #-8]
     d34:	e5933000 	ldr	r3, [r3]
     d38:	e51b200c 	ldr	r2, [fp, #-12]
     d3c:	e1520003 	cmp	r2, r3
     d40:	3a00000b 	bcc	d74 <free+0x94>
     d44:	e51b3008 	ldr	r3, [fp, #-8]
     d48:	e5933000 	ldr	r3, [r3]
     d4c:	e50b3008 	str	r3, [fp, #-8]
     d50:	e51b200c 	ldr	r2, [fp, #-12]
     d54:	e51b3008 	ldr	r3, [fp, #-8]
     d58:	e1520003 	cmp	r2, r3
     d5c:	9affffea 	bls	d0c <free+0x2c>
     d60:	e51b3008 	ldr	r3, [fp, #-8]
     d64:	e5933000 	ldr	r3, [r3]
     d68:	e51b200c 	ldr	r2, [fp, #-12]
     d6c:	e1520003 	cmp	r2, r3
     d70:	2affffe5 	bcs	d0c <free+0x2c>
     d74:	e51b300c 	ldr	r3, [fp, #-12]
     d78:	e5933004 	ldr	r3, [r3, #4]
     d7c:	e1a03183 	lsl	r3, r3, #3
     d80:	e51b200c 	ldr	r2, [fp, #-12]
     d84:	e0822003 	add	r2, r2, r3
     d88:	e51b3008 	ldr	r3, [fp, #-8]
     d8c:	e5933000 	ldr	r3, [r3]
     d90:	e1520003 	cmp	r2, r3
     d94:	1a00000d 	bne	dd0 <free+0xf0>
     d98:	e51b300c 	ldr	r3, [fp, #-12]
     d9c:	e5932004 	ldr	r2, [r3, #4]
     da0:	e51b3008 	ldr	r3, [fp, #-8]
     da4:	e5933000 	ldr	r3, [r3]
     da8:	e5933004 	ldr	r3, [r3, #4]
     dac:	e0822003 	add	r2, r2, r3
     db0:	e51b300c 	ldr	r3, [fp, #-12]
     db4:	e5832004 	str	r2, [r3, #4]
     db8:	e51b3008 	ldr	r3, [fp, #-8]
     dbc:	e5933000 	ldr	r3, [r3]
     dc0:	e5932000 	ldr	r2, [r3]
     dc4:	e51b300c 	ldr	r3, [fp, #-12]
     dc8:	e5832000 	str	r2, [r3]
     dcc:	ea000003 	b	de0 <free+0x100>
     dd0:	e51b3008 	ldr	r3, [fp, #-8]
     dd4:	e5932000 	ldr	r2, [r3]
     dd8:	e51b300c 	ldr	r3, [fp, #-12]
     ddc:	e5832000 	str	r2, [r3]
     de0:	e51b3008 	ldr	r3, [fp, #-8]
     de4:	e5933004 	ldr	r3, [r3, #4]
     de8:	e1a03183 	lsl	r3, r3, #3
     dec:	e51b2008 	ldr	r2, [fp, #-8]
     df0:	e0823003 	add	r3, r2, r3
     df4:	e51b200c 	ldr	r2, [fp, #-12]
     df8:	e1520003 	cmp	r2, r3
     dfc:	1a00000b 	bne	e30 <free+0x150>
     e00:	e51b3008 	ldr	r3, [fp, #-8]
     e04:	e5932004 	ldr	r2, [r3, #4]
     e08:	e51b300c 	ldr	r3, [fp, #-12]
     e0c:	e5933004 	ldr	r3, [r3, #4]
     e10:	e0822003 	add	r2, r2, r3
     e14:	e51b3008 	ldr	r3, [fp, #-8]
     e18:	e5832004 	str	r2, [r3, #4]
     e1c:	e51b300c 	ldr	r3, [fp, #-12]
     e20:	e5932000 	ldr	r2, [r3]
     e24:	e51b3008 	ldr	r3, [fp, #-8]
     e28:	e5832000 	str	r2, [r3]
     e2c:	ea000002 	b	e3c <free+0x15c>
     e30:	e51b3008 	ldr	r3, [fp, #-8]
     e34:	e51b200c 	ldr	r2, [fp, #-12]
     e38:	e5832000 	str	r2, [r3]
     e3c:	e59f2014 	ldr	r2, [pc, #20]	@ e58 <free+0x178>
     e40:	e51b3008 	ldr	r3, [fp, #-8]
     e44:	e5823000 	str	r3, [r2]
     e48:	e1a00000 	nop			@ (mov r0, r0)
     e4c:	e28bd000 	add	sp, fp, #0
     e50:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     e54:	e12fff1e 	bx	lr
     e58:	000011a4 	.word	0x000011a4

00000e5c <morecore>:
     e5c:	e92d4800 	push	{fp, lr}
     e60:	e28db004 	add	fp, sp, #4
     e64:	e24dd010 	sub	sp, sp, #16
     e68:	e50b0010 	str	r0, [fp, #-16]
     e6c:	e51b3010 	ldr	r3, [fp, #-16]
     e70:	e3530a01 	cmp	r3, #4096	@ 0x1000
     e74:	2a000001 	bcs	e80 <morecore+0x24>
     e78:	e3a03a01 	mov	r3, #4096	@ 0x1000
     e7c:	e50b3010 	str	r3, [fp, #-16]
     e80:	e51b3010 	ldr	r3, [fp, #-16]
     e84:	e1a03183 	lsl	r3, r3, #3
     e88:	e1a00003 	mov	r0, r3
     e8c:	ebfffe6a 	bl	83c <sbrk>
     e90:	e50b0008 	str	r0, [fp, #-8]
     e94:	e51b3008 	ldr	r3, [fp, #-8]
     e98:	e3730001 	cmn	r3, #1
     e9c:	1a000001 	bne	ea8 <morecore+0x4c>
     ea0:	e3a03000 	mov	r3, #0
     ea4:	ea00000a 	b	ed4 <morecore+0x78>
     ea8:	e51b3008 	ldr	r3, [fp, #-8]
     eac:	e50b300c 	str	r3, [fp, #-12]
     eb0:	e51b300c 	ldr	r3, [fp, #-12]
     eb4:	e51b2010 	ldr	r2, [fp, #-16]
     eb8:	e5832004 	str	r2, [r3, #4]
     ebc:	e51b300c 	ldr	r3, [fp, #-12]
     ec0:	e2833008 	add	r3, r3, #8
     ec4:	e1a00003 	mov	r0, r3
     ec8:	ebffff84 	bl	ce0 <free>
     ecc:	e59f300c 	ldr	r3, [pc, #12]	@ ee0 <morecore+0x84>
     ed0:	e5933000 	ldr	r3, [r3]
     ed4:	e1a00003 	mov	r0, r3
     ed8:	e24bd004 	sub	sp, fp, #4
     edc:	e8bd8800 	pop	{fp, pc}
     ee0:	000011a4 	.word	0x000011a4

00000ee4 <malloc>:
     ee4:	e92d4800 	push	{fp, lr}
     ee8:	e28db004 	add	fp, sp, #4
     eec:	e24dd018 	sub	sp, sp, #24
     ef0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     ef4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ef8:	e2833007 	add	r3, r3, #7
     efc:	e1a031a3 	lsr	r3, r3, #3
     f00:	e2833001 	add	r3, r3, #1
     f04:	e50b3010 	str	r3, [fp, #-16]
     f08:	e59f3134 	ldr	r3, [pc, #308]	@ 1044 <malloc+0x160>
     f0c:	e5933000 	ldr	r3, [r3]
     f10:	e50b300c 	str	r3, [fp, #-12]
     f14:	e51b300c 	ldr	r3, [fp, #-12]
     f18:	e3530000 	cmp	r3, #0
     f1c:	1a00000b 	bne	f50 <malloc+0x6c>
     f20:	e59f3120 	ldr	r3, [pc, #288]	@ 1048 <malloc+0x164>
     f24:	e50b300c 	str	r3, [fp, #-12]
     f28:	e59f2114 	ldr	r2, [pc, #276]	@ 1044 <malloc+0x160>
     f2c:	e51b300c 	ldr	r3, [fp, #-12]
     f30:	e5823000 	str	r3, [r2]
     f34:	e59f3108 	ldr	r3, [pc, #264]	@ 1044 <malloc+0x160>
     f38:	e5933000 	ldr	r3, [r3]
     f3c:	e59f2104 	ldr	r2, [pc, #260]	@ 1048 <malloc+0x164>
     f40:	e5823000 	str	r3, [r2]
     f44:	e59f30fc 	ldr	r3, [pc, #252]	@ 1048 <malloc+0x164>
     f48:	e3a02000 	mov	r2, #0
     f4c:	e5832004 	str	r2, [r3, #4]
     f50:	e51b300c 	ldr	r3, [fp, #-12]
     f54:	e5933000 	ldr	r3, [r3]
     f58:	e50b3008 	str	r3, [fp, #-8]
     f5c:	e51b3008 	ldr	r3, [fp, #-8]
     f60:	e5933004 	ldr	r3, [r3, #4]
     f64:	e51b2010 	ldr	r2, [fp, #-16]
     f68:	e1520003 	cmp	r2, r3
     f6c:	8a00001e 	bhi	fec <malloc+0x108>
     f70:	e51b3008 	ldr	r3, [fp, #-8]
     f74:	e5933004 	ldr	r3, [r3, #4]
     f78:	e51b2010 	ldr	r2, [fp, #-16]
     f7c:	e1520003 	cmp	r2, r3
     f80:	1a000004 	bne	f98 <malloc+0xb4>
     f84:	e51b3008 	ldr	r3, [fp, #-8]
     f88:	e5932000 	ldr	r2, [r3]
     f8c:	e51b300c 	ldr	r3, [fp, #-12]
     f90:	e5832000 	str	r2, [r3]
     f94:	ea00000e 	b	fd4 <malloc+0xf0>
     f98:	e51b3008 	ldr	r3, [fp, #-8]
     f9c:	e5932004 	ldr	r2, [r3, #4]
     fa0:	e51b3010 	ldr	r3, [fp, #-16]
     fa4:	e0422003 	sub	r2, r2, r3
     fa8:	e51b3008 	ldr	r3, [fp, #-8]
     fac:	e5832004 	str	r2, [r3, #4]
     fb0:	e51b3008 	ldr	r3, [fp, #-8]
     fb4:	e5933004 	ldr	r3, [r3, #4]
     fb8:	e1a03183 	lsl	r3, r3, #3
     fbc:	e51b2008 	ldr	r2, [fp, #-8]
     fc0:	e0823003 	add	r3, r2, r3
     fc4:	e50b3008 	str	r3, [fp, #-8]
     fc8:	e51b3008 	ldr	r3, [fp, #-8]
     fcc:	e51b2010 	ldr	r2, [fp, #-16]
     fd0:	e5832004 	str	r2, [r3, #4]
     fd4:	e59f2068 	ldr	r2, [pc, #104]	@ 1044 <malloc+0x160>
     fd8:	e51b300c 	ldr	r3, [fp, #-12]
     fdc:	e5823000 	str	r3, [r2]
     fe0:	e51b3008 	ldr	r3, [fp, #-8]
     fe4:	e2833008 	add	r3, r3, #8
     fe8:	ea000012 	b	1038 <malloc+0x154>
     fec:	e59f3050 	ldr	r3, [pc, #80]	@ 1044 <malloc+0x160>
     ff0:	e5933000 	ldr	r3, [r3]
     ff4:	e51b2008 	ldr	r2, [fp, #-8]
     ff8:	e1520003 	cmp	r2, r3
     ffc:	1a000007 	bne	1020 <malloc+0x13c>
    1000:	e51b0010 	ldr	r0, [fp, #-16]
    1004:	ebffff94 	bl	e5c <morecore>
    1008:	e50b0008 	str	r0, [fp, #-8]
    100c:	e51b3008 	ldr	r3, [fp, #-8]
    1010:	e3530000 	cmp	r3, #0
    1014:	1a000001 	bne	1020 <malloc+0x13c>
    1018:	e3a03000 	mov	r3, #0
    101c:	ea000005 	b	1038 <malloc+0x154>
    1020:	e51b3008 	ldr	r3, [fp, #-8]
    1024:	e50b300c 	str	r3, [fp, #-12]
    1028:	e51b3008 	ldr	r3, [fp, #-8]
    102c:	e5933000 	ldr	r3, [r3]
    1030:	e50b3008 	str	r3, [fp, #-8]
    1034:	eaffffc8 	b	f5c <malloc+0x78>
    1038:	e1a00003 	mov	r0, r3
    103c:	e24bd004 	sub	sp, fp, #4
    1040:	e8bd8800 	pop	{fp, pc}
    1044:	000011a4 	.word	0x000011a4
    1048:	0000119c 	.word	0x0000119c

0000104c <__udivsi3>:
    104c:	e2512001 	subs	r2, r1, #1
    1050:	012fff1e 	bxeq	lr
    1054:	3a000036 	bcc	1134 <__udivsi3+0xe8>
    1058:	e1500001 	cmp	r0, r1
    105c:	9a000022 	bls	10ec <__udivsi3+0xa0>
    1060:	e1110002 	tst	r1, r2
    1064:	0a000023 	beq	10f8 <__udivsi3+0xac>
    1068:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    106c:	01a01181 	lsleq	r1, r1, #3
    1070:	03a03008 	moveq	r3, #8
    1074:	13a03001 	movne	r3, #1
    1078:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    107c:	31510000 	cmpcc	r1, r0
    1080:	31a01201 	lslcc	r1, r1, #4
    1084:	31a03203 	lslcc	r3, r3, #4
    1088:	3afffffa 	bcc	1078 <__udivsi3+0x2c>
    108c:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1090:	31510000 	cmpcc	r1, r0
    1094:	31a01081 	lslcc	r1, r1, #1
    1098:	31a03083 	lslcc	r3, r3, #1
    109c:	3afffffa 	bcc	108c <__udivsi3+0x40>
    10a0:	e3a02000 	mov	r2, #0
    10a4:	e1500001 	cmp	r0, r1
    10a8:	20400001 	subcs	r0, r0, r1
    10ac:	21822003 	orrcs	r2, r2, r3
    10b0:	e15000a1 	cmp	r0, r1, lsr #1
    10b4:	204000a1 	subcs	r0, r0, r1, lsr #1
    10b8:	218220a3 	orrcs	r2, r2, r3, lsr #1
    10bc:	e1500121 	cmp	r0, r1, lsr #2
    10c0:	20400121 	subcs	r0, r0, r1, lsr #2
    10c4:	21822123 	orrcs	r2, r2, r3, lsr #2
    10c8:	e15001a1 	cmp	r0, r1, lsr #3
    10cc:	204001a1 	subcs	r0, r0, r1, lsr #3
    10d0:	218221a3 	orrcs	r2, r2, r3, lsr #3
    10d4:	e3500000 	cmp	r0, #0
    10d8:	11b03223 	lsrsne	r3, r3, #4
    10dc:	11a01221 	lsrne	r1, r1, #4
    10e0:	1affffef 	bne	10a4 <__udivsi3+0x58>
    10e4:	e1a00002 	mov	r0, r2
    10e8:	e12fff1e 	bx	lr
    10ec:	03a00001 	moveq	r0, #1
    10f0:	13a00000 	movne	r0, #0
    10f4:	e12fff1e 	bx	lr
    10f8:	e3510801 	cmp	r1, #65536	@ 0x10000
    10fc:	21a01821 	lsrcs	r1, r1, #16
    1100:	23a02010 	movcs	r2, #16
    1104:	33a02000 	movcc	r2, #0
    1108:	e3510c01 	cmp	r1, #256	@ 0x100
    110c:	21a01421 	lsrcs	r1, r1, #8
    1110:	22822008 	addcs	r2, r2, #8
    1114:	e3510010 	cmp	r1, #16
    1118:	21a01221 	lsrcs	r1, r1, #4
    111c:	22822004 	addcs	r2, r2, #4
    1120:	e3510004 	cmp	r1, #4
    1124:	82822003 	addhi	r2, r2, #3
    1128:	908220a1 	addls	r2, r2, r1, lsr #1
    112c:	e1a00230 	lsr	r0, r0, r2
    1130:	e12fff1e 	bx	lr
    1134:	e3500000 	cmp	r0, #0
    1138:	13e00000 	mvnne	r0, #0
    113c:	ea000007 	b	1160 <__aeabi_idiv0>

00001140 <__aeabi_uidivmod>:
    1140:	e3510000 	cmp	r1, #0
    1144:	0afffffa 	beq	1134 <__udivsi3+0xe8>
    1148:	e92d4003 	push	{r0, r1, lr}
    114c:	ebffffbe 	bl	104c <__udivsi3>
    1150:	e8bd4006 	pop	{r1, r2, lr}
    1154:	e0030092 	mul	r3, r2, r0
    1158:	e0411003 	sub	r1, r1, r3
    115c:	e12fff1e 	bx	lr

00001160 <__aeabi_idiv0>:
    1160:	e12fff1e 	bx	lr
