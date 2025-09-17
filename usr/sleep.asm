
_sleep:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd008 	sub	sp, sp, #8
       c:	e50b0008 	str	r0, [fp, #-8]
      10:	e50b100c 	str	r1, [fp, #-12]
      14:	e51b3008 	ldr	r3, [fp, #-8]
      18:	e3530001 	cmp	r3, #1
      1c:	ca000003 	bgt	30 <main+0x30>
      20:	e59f102c 	ldr	r1, [pc, #44]	@ 54 <main+0x54>
      24:	e3a00001 	mov	r0, #1
      28:	eb0002a9 	bl	ad4 <printf>
      2c:	eb000174 	bl	604 <exit>
      30:	e51b300c 	ldr	r3, [fp, #-12]
      34:	e2833004 	add	r3, r3, #4
      38:	e5933000 	ldr	r3, [r3]
      3c:	e1a00003 	mov	r0, r3
      40:	eb0000e2 	bl	3d0 <atoi>
      44:	e1a03000 	mov	r3, r0
      48:	e1a00003 	mov	r0, r3
      4c:	eb00020e 	bl	88c <sleep>
      50:	eb00016b 	bl	604 <exit>
      54:	00001190 	.word	0x00001190

00000058 <strcpy>:
      58:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      5c:	e28db000 	add	fp, sp, #0
      60:	e24dd014 	sub	sp, sp, #20
      64:	e50b0010 	str	r0, [fp, #-16]
      68:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      6c:	e51b3010 	ldr	r3, [fp, #-16]
      70:	e50b3008 	str	r3, [fp, #-8]
      74:	e1a00000 	nop			@ (mov r0, r0)
      78:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
      7c:	e2823001 	add	r3, r2, #1
      80:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      84:	e51b3010 	ldr	r3, [fp, #-16]
      88:	e2831001 	add	r1, r3, #1
      8c:	e50b1010 	str	r1, [fp, #-16]
      90:	e5d22000 	ldrb	r2, [r2]
      94:	e5c32000 	strb	r2, [r3]
      98:	e5d33000 	ldrb	r3, [r3]
      9c:	e3530000 	cmp	r3, #0
      a0:	1afffff4 	bne	78 <strcpy+0x20>
      a4:	e51b3008 	ldr	r3, [fp, #-8]
      a8:	e1a00003 	mov	r0, r3
      ac:	e28bd000 	add	sp, fp, #0
      b0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
      b4:	e12fff1e 	bx	lr

000000b8 <strcmp>:
      b8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      bc:	e28db000 	add	fp, sp, #0
      c0:	e24dd00c 	sub	sp, sp, #12
      c4:	e50b0008 	str	r0, [fp, #-8]
      c8:	e50b100c 	str	r1, [fp, #-12]
      cc:	ea000005 	b	e8 <strcmp+0x30>
      d0:	e51b3008 	ldr	r3, [fp, #-8]
      d4:	e2833001 	add	r3, r3, #1
      d8:	e50b3008 	str	r3, [fp, #-8]
      dc:	e51b300c 	ldr	r3, [fp, #-12]
      e0:	e2833001 	add	r3, r3, #1
      e4:	e50b300c 	str	r3, [fp, #-12]
      e8:	e51b3008 	ldr	r3, [fp, #-8]
      ec:	e5d33000 	ldrb	r3, [r3]
      f0:	e3530000 	cmp	r3, #0
      f4:	0a000005 	beq	110 <strcmp+0x58>
      f8:	e51b3008 	ldr	r3, [fp, #-8]
      fc:	e5d32000 	ldrb	r2, [r3]
     100:	e51b300c 	ldr	r3, [fp, #-12]
     104:	e5d33000 	ldrb	r3, [r3]
     108:	e1520003 	cmp	r2, r3
     10c:	0affffef 	beq	d0 <strcmp+0x18>
     110:	e51b3008 	ldr	r3, [fp, #-8]
     114:	e5d33000 	ldrb	r3, [r3]
     118:	e1a02003 	mov	r2, r3
     11c:	e51b300c 	ldr	r3, [fp, #-12]
     120:	e5d33000 	ldrb	r3, [r3]
     124:	e0423003 	sub	r3, r2, r3
     128:	e1a00003 	mov	r0, r3
     12c:	e28bd000 	add	sp, fp, #0
     130:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     134:	e12fff1e 	bx	lr

00000138 <strlen>:
     138:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     13c:	e28db000 	add	fp, sp, #0
     140:	e24dd014 	sub	sp, sp, #20
     144:	e50b0010 	str	r0, [fp, #-16]
     148:	e3a03000 	mov	r3, #0
     14c:	e50b3008 	str	r3, [fp, #-8]
     150:	ea000002 	b	160 <strlen+0x28>
     154:	e51b3008 	ldr	r3, [fp, #-8]
     158:	e2833001 	add	r3, r3, #1
     15c:	e50b3008 	str	r3, [fp, #-8]
     160:	e51b3008 	ldr	r3, [fp, #-8]
     164:	e51b2010 	ldr	r2, [fp, #-16]
     168:	e0823003 	add	r3, r2, r3
     16c:	e5d33000 	ldrb	r3, [r3]
     170:	e3530000 	cmp	r3, #0
     174:	1afffff6 	bne	154 <strlen+0x1c>
     178:	e51b3008 	ldr	r3, [fp, #-8]
     17c:	e1a00003 	mov	r0, r3
     180:	e28bd000 	add	sp, fp, #0
     184:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     188:	e12fff1e 	bx	lr

0000018c <memset>:
     18c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     190:	e28db000 	add	fp, sp, #0
     194:	e24dd024 	sub	sp, sp, #36	@ 0x24
     198:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     19c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     1a0:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     1a4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     1a8:	e50b3008 	str	r3, [fp, #-8]
     1ac:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     1b0:	e54b300d 	strb	r3, [fp, #-13]
     1b4:	e55b200d 	ldrb	r2, [fp, #-13]
     1b8:	e1a03002 	mov	r3, r2
     1bc:	e1a03403 	lsl	r3, r3, #8
     1c0:	e0833002 	add	r3, r3, r2
     1c4:	e1a03803 	lsl	r3, r3, #16
     1c8:	e1a02003 	mov	r2, r3
     1cc:	e55b300d 	ldrb	r3, [fp, #-13]
     1d0:	e1a03403 	lsl	r3, r3, #8
     1d4:	e1822003 	orr	r2, r2, r3
     1d8:	e55b300d 	ldrb	r3, [fp, #-13]
     1dc:	e1823003 	orr	r3, r2, r3
     1e0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     1e4:	ea000008 	b	20c <memset+0x80>
     1e8:	e51b3008 	ldr	r3, [fp, #-8]
     1ec:	e55b200d 	ldrb	r2, [fp, #-13]
     1f0:	e5c32000 	strb	r2, [r3]
     1f4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     1f8:	e2433001 	sub	r3, r3, #1
     1fc:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     200:	e51b3008 	ldr	r3, [fp, #-8]
     204:	e2833001 	add	r3, r3, #1
     208:	e50b3008 	str	r3, [fp, #-8]
     20c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     210:	e3530000 	cmp	r3, #0
     214:	0a000003 	beq	228 <memset+0x9c>
     218:	e51b3008 	ldr	r3, [fp, #-8]
     21c:	e2033003 	and	r3, r3, #3
     220:	e3530000 	cmp	r3, #0
     224:	1affffef 	bne	1e8 <memset+0x5c>
     228:	e51b3008 	ldr	r3, [fp, #-8]
     22c:	e50b300c 	str	r3, [fp, #-12]
     230:	ea000008 	b	258 <memset+0xcc>
     234:	e51b300c 	ldr	r3, [fp, #-12]
     238:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     23c:	e5832000 	str	r2, [r3]
     240:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     244:	e2433004 	sub	r3, r3, #4
     248:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     24c:	e51b300c 	ldr	r3, [fp, #-12]
     250:	e2833004 	add	r3, r3, #4
     254:	e50b300c 	str	r3, [fp, #-12]
     258:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     25c:	e3530003 	cmp	r3, #3
     260:	8afffff3 	bhi	234 <memset+0xa8>
     264:	e51b300c 	ldr	r3, [fp, #-12]
     268:	e50b3008 	str	r3, [fp, #-8]
     26c:	ea000008 	b	294 <memset+0x108>
     270:	e51b3008 	ldr	r3, [fp, #-8]
     274:	e55b200d 	ldrb	r2, [fp, #-13]
     278:	e5c32000 	strb	r2, [r3]
     27c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     280:	e2433001 	sub	r3, r3, #1
     284:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     288:	e51b3008 	ldr	r3, [fp, #-8]
     28c:	e2833001 	add	r3, r3, #1
     290:	e50b3008 	str	r3, [fp, #-8]
     294:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     298:	e3530000 	cmp	r3, #0
     29c:	1afffff3 	bne	270 <memset+0xe4>
     2a0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     2a4:	e1a00003 	mov	r0, r3
     2a8:	e28bd000 	add	sp, fp, #0
     2ac:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     2b0:	e12fff1e 	bx	lr

000002b4 <gets>:
     2b4:	e92d4800 	push	{fp, lr}
     2b8:	e28db004 	add	fp, sp, #4
     2bc:	e24dd018 	sub	sp, sp, #24
     2c0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     2c4:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     2c8:	e3a03000 	mov	r3, #0
     2cc:	e50b3008 	str	r3, [fp, #-8]
     2d0:	ea000016 	b	330 <gets+0x7c>
     2d4:	e24b300d 	sub	r3, fp, #13
     2d8:	e3a02001 	mov	r2, #1
     2dc:	e1a01003 	mov	r1, r3
     2e0:	e3a00000 	mov	r0, #0
     2e4:	eb0000e1 	bl	670 <read>
     2e8:	e50b000c 	str	r0, [fp, #-12]
     2ec:	e51b300c 	ldr	r3, [fp, #-12]
     2f0:	e3530000 	cmp	r3, #0
     2f4:	da000013 	ble	348 <gets+0x94>
     2f8:	e51b3008 	ldr	r3, [fp, #-8]
     2fc:	e2832001 	add	r2, r3, #1
     300:	e50b2008 	str	r2, [fp, #-8]
     304:	e1a02003 	mov	r2, r3
     308:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     30c:	e0833002 	add	r3, r3, r2
     310:	e55b200d 	ldrb	r2, [fp, #-13]
     314:	e5c32000 	strb	r2, [r3]
     318:	e55b300d 	ldrb	r3, [fp, #-13]
     31c:	e353000a 	cmp	r3, #10
     320:	0a000009 	beq	34c <gets+0x98>
     324:	e55b300d 	ldrb	r3, [fp, #-13]
     328:	e353000d 	cmp	r3, #13
     32c:	0a000006 	beq	34c <gets+0x98>
     330:	e51b3008 	ldr	r3, [fp, #-8]
     334:	e2833001 	add	r3, r3, #1
     338:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     33c:	e1520003 	cmp	r2, r3
     340:	caffffe3 	bgt	2d4 <gets+0x20>
     344:	ea000000 	b	34c <gets+0x98>
     348:	e1a00000 	nop			@ (mov r0, r0)
     34c:	e51b3008 	ldr	r3, [fp, #-8]
     350:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     354:	e0823003 	add	r3, r2, r3
     358:	e3a02000 	mov	r2, #0
     35c:	e5c32000 	strb	r2, [r3]
     360:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     364:	e1a00003 	mov	r0, r3
     368:	e24bd004 	sub	sp, fp, #4
     36c:	e8bd8800 	pop	{fp, pc}

00000370 <stat>:
     370:	e92d4800 	push	{fp, lr}
     374:	e28db004 	add	fp, sp, #4
     378:	e24dd010 	sub	sp, sp, #16
     37c:	e50b0010 	str	r0, [fp, #-16]
     380:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     384:	e3a01000 	mov	r1, #0
     388:	e51b0010 	ldr	r0, [fp, #-16]
     38c:	eb0000e4 	bl	724 <open>
     390:	e50b0008 	str	r0, [fp, #-8]
     394:	e51b3008 	ldr	r3, [fp, #-8]
     398:	e3530000 	cmp	r3, #0
     39c:	aa000001 	bge	3a8 <stat+0x38>
     3a0:	e3e03000 	mvn	r3, #0
     3a4:	ea000006 	b	3c4 <stat+0x54>
     3a8:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     3ac:	e51b0008 	ldr	r0, [fp, #-8]
     3b0:	eb0000f6 	bl	790 <fstat>
     3b4:	e50b000c 	str	r0, [fp, #-12]
     3b8:	e51b0008 	ldr	r0, [fp, #-8]
     3bc:	eb0000bd 	bl	6b8 <close>
     3c0:	e51b300c 	ldr	r3, [fp, #-12]
     3c4:	e1a00003 	mov	r0, r3
     3c8:	e24bd004 	sub	sp, fp, #4
     3cc:	e8bd8800 	pop	{fp, pc}

000003d0 <atoi>:
     3d0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3d4:	e28db000 	add	fp, sp, #0
     3d8:	e24dd014 	sub	sp, sp, #20
     3dc:	e50b0010 	str	r0, [fp, #-16]
     3e0:	e3a03000 	mov	r3, #0
     3e4:	e50b3008 	str	r3, [fp, #-8]
     3e8:	ea00000c 	b	420 <atoi+0x50>
     3ec:	e51b2008 	ldr	r2, [fp, #-8]
     3f0:	e1a03002 	mov	r3, r2
     3f4:	e1a03103 	lsl	r3, r3, #2
     3f8:	e0833002 	add	r3, r3, r2
     3fc:	e1a03083 	lsl	r3, r3, #1
     400:	e1a01003 	mov	r1, r3
     404:	e51b3010 	ldr	r3, [fp, #-16]
     408:	e2832001 	add	r2, r3, #1
     40c:	e50b2010 	str	r2, [fp, #-16]
     410:	e5d33000 	ldrb	r3, [r3]
     414:	e0813003 	add	r3, r1, r3
     418:	e2433030 	sub	r3, r3, #48	@ 0x30
     41c:	e50b3008 	str	r3, [fp, #-8]
     420:	e51b3010 	ldr	r3, [fp, #-16]
     424:	e5d33000 	ldrb	r3, [r3]
     428:	e353002f 	cmp	r3, #47	@ 0x2f
     42c:	9a000003 	bls	440 <atoi+0x70>
     430:	e51b3010 	ldr	r3, [fp, #-16]
     434:	e5d33000 	ldrb	r3, [r3]
     438:	e3530039 	cmp	r3, #57	@ 0x39
     43c:	9affffea 	bls	3ec <atoi+0x1c>
     440:	e51b3008 	ldr	r3, [fp, #-8]
     444:	e1a00003 	mov	r0, r3
     448:	e28bd000 	add	sp, fp, #0
     44c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     450:	e12fff1e 	bx	lr

00000454 <memmove>:
     454:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     458:	e28db000 	add	fp, sp, #0
     45c:	e24dd01c 	sub	sp, sp, #28
     460:	e50b0010 	str	r0, [fp, #-16]
     464:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     468:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     46c:	e51b3010 	ldr	r3, [fp, #-16]
     470:	e50b3008 	str	r3, [fp, #-8]
     474:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     478:	e50b300c 	str	r3, [fp, #-12]
     47c:	ea000007 	b	4a0 <memmove+0x4c>
     480:	e51b200c 	ldr	r2, [fp, #-12]
     484:	e2823001 	add	r3, r2, #1
     488:	e50b300c 	str	r3, [fp, #-12]
     48c:	e51b3008 	ldr	r3, [fp, #-8]
     490:	e2831001 	add	r1, r3, #1
     494:	e50b1008 	str	r1, [fp, #-8]
     498:	e5d22000 	ldrb	r2, [r2]
     49c:	e5c32000 	strb	r2, [r3]
     4a0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     4a4:	e2432001 	sub	r2, r3, #1
     4a8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     4ac:	e3530000 	cmp	r3, #0
     4b0:	cafffff2 	bgt	480 <memmove+0x2c>
     4b4:	e51b3010 	ldr	r3, [fp, #-16]
     4b8:	e1a00003 	mov	r0, r3
     4bc:	e28bd000 	add	sp, fp, #0
     4c0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     4c4:	e12fff1e 	bx	lr

000004c8 <strncmp>:
     4c8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4cc:	e28db000 	add	fp, sp, #0
     4d0:	e24dd014 	sub	sp, sp, #20
     4d4:	e50b0008 	str	r0, [fp, #-8]
     4d8:	e50b100c 	str	r1, [fp, #-12]
     4dc:	e50b2010 	str	r2, [fp, #-16]
     4e0:	ea000008 	b	508 <strncmp+0x40>
     4e4:	e51b3010 	ldr	r3, [fp, #-16]
     4e8:	e2433001 	sub	r3, r3, #1
     4ec:	e50b3010 	str	r3, [fp, #-16]
     4f0:	e51b3008 	ldr	r3, [fp, #-8]
     4f4:	e2833001 	add	r3, r3, #1
     4f8:	e50b3008 	str	r3, [fp, #-8]
     4fc:	e51b300c 	ldr	r3, [fp, #-12]
     500:	e2833001 	add	r3, r3, #1
     504:	e50b300c 	str	r3, [fp, #-12]
     508:	e51b3010 	ldr	r3, [fp, #-16]
     50c:	e3530000 	cmp	r3, #0
     510:	0a000009 	beq	53c <strncmp+0x74>
     514:	e51b3008 	ldr	r3, [fp, #-8]
     518:	e5d33000 	ldrb	r3, [r3]
     51c:	e3530000 	cmp	r3, #0
     520:	0a000005 	beq	53c <strncmp+0x74>
     524:	e51b3008 	ldr	r3, [fp, #-8]
     528:	e5d32000 	ldrb	r2, [r3]
     52c:	e51b300c 	ldr	r3, [fp, #-12]
     530:	e5d33000 	ldrb	r3, [r3]
     534:	e1520003 	cmp	r2, r3
     538:	0affffe9 	beq	4e4 <strncmp+0x1c>
     53c:	e51b3010 	ldr	r3, [fp, #-16]
     540:	e3530000 	cmp	r3, #0
     544:	1a000001 	bne	550 <strncmp+0x88>
     548:	e3a03000 	mov	r3, #0
     54c:	ea000005 	b	568 <strncmp+0xa0>
     550:	e51b3008 	ldr	r3, [fp, #-8]
     554:	e5d33000 	ldrb	r3, [r3]
     558:	e1a02003 	mov	r2, r3
     55c:	e51b300c 	ldr	r3, [fp, #-12]
     560:	e5d33000 	ldrb	r3, [r3]
     564:	e0423003 	sub	r3, r2, r3
     568:	e1a00003 	mov	r0, r3
     56c:	e28bd000 	add	sp, fp, #0
     570:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     574:	e12fff1e 	bx	lr

00000578 <strchr>:
     578:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     57c:	e28db000 	add	fp, sp, #0
     580:	e24dd00c 	sub	sp, sp, #12
     584:	e50b0008 	str	r0, [fp, #-8]
     588:	e1a03001 	mov	r3, r1
     58c:	e54b3009 	strb	r3, [fp, #-9]
     590:	ea000009 	b	5bc <strchr+0x44>
     594:	e51b3008 	ldr	r3, [fp, #-8]
     598:	e5d33000 	ldrb	r3, [r3]
     59c:	e55b2009 	ldrb	r2, [fp, #-9]
     5a0:	e1520003 	cmp	r2, r3
     5a4:	1a000001 	bne	5b0 <strchr+0x38>
     5a8:	e51b3008 	ldr	r3, [fp, #-8]
     5ac:	ea000007 	b	5d0 <strchr+0x58>
     5b0:	e51b3008 	ldr	r3, [fp, #-8]
     5b4:	e2833001 	add	r3, r3, #1
     5b8:	e50b3008 	str	r3, [fp, #-8]
     5bc:	e51b3008 	ldr	r3, [fp, #-8]
     5c0:	e5d33000 	ldrb	r3, [r3]
     5c4:	e3530000 	cmp	r3, #0
     5c8:	1afffff1 	bne	594 <strchr+0x1c>
     5cc:	e3a03000 	mov	r3, #0
     5d0:	e1a00003 	mov	r0, r3
     5d4:	e28bd000 	add	sp, fp, #0
     5d8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     5dc:	e12fff1e 	bx	lr

000005e0 <fork>:
     5e0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5e4:	e1a04003 	mov	r4, r3
     5e8:	e1a03002 	mov	r3, r2
     5ec:	e1a02001 	mov	r2, r1
     5f0:	e1a01000 	mov	r1, r0
     5f4:	e3a00001 	mov	r0, #1
     5f8:	ef000000 	svc	0x00000000
     5fc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     600:	e12fff1e 	bx	lr

00000604 <exit>:
     604:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     608:	e1a04003 	mov	r4, r3
     60c:	e1a03002 	mov	r3, r2
     610:	e1a02001 	mov	r2, r1
     614:	e1a01000 	mov	r1, r0
     618:	e3a00002 	mov	r0, #2
     61c:	ef000000 	svc	0x00000000
     620:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     624:	e12fff1e 	bx	lr

00000628 <wait>:
     628:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     62c:	e1a04003 	mov	r4, r3
     630:	e1a03002 	mov	r3, r2
     634:	e1a02001 	mov	r2, r1
     638:	e1a01000 	mov	r1, r0
     63c:	e3a00003 	mov	r0, #3
     640:	ef000000 	svc	0x00000000
     644:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     648:	e12fff1e 	bx	lr

0000064c <pipe>:
     64c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     650:	e1a04003 	mov	r4, r3
     654:	e1a03002 	mov	r3, r2
     658:	e1a02001 	mov	r2, r1
     65c:	e1a01000 	mov	r1, r0
     660:	e3a00004 	mov	r0, #4
     664:	ef000000 	svc	0x00000000
     668:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     66c:	e12fff1e 	bx	lr

00000670 <read>:
     670:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     674:	e1a04003 	mov	r4, r3
     678:	e1a03002 	mov	r3, r2
     67c:	e1a02001 	mov	r2, r1
     680:	e1a01000 	mov	r1, r0
     684:	e3a00005 	mov	r0, #5
     688:	ef000000 	svc	0x00000000
     68c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     690:	e12fff1e 	bx	lr

00000694 <write>:
     694:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     698:	e1a04003 	mov	r4, r3
     69c:	e1a03002 	mov	r3, r2
     6a0:	e1a02001 	mov	r2, r1
     6a4:	e1a01000 	mov	r1, r0
     6a8:	e3a00010 	mov	r0, #16
     6ac:	ef000000 	svc	0x00000000
     6b0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6b4:	e12fff1e 	bx	lr

000006b8 <close>:
     6b8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6bc:	e1a04003 	mov	r4, r3
     6c0:	e1a03002 	mov	r3, r2
     6c4:	e1a02001 	mov	r2, r1
     6c8:	e1a01000 	mov	r1, r0
     6cc:	e3a00015 	mov	r0, #21
     6d0:	ef000000 	svc	0x00000000
     6d4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6d8:	e12fff1e 	bx	lr

000006dc <kill>:
     6dc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6e0:	e1a04003 	mov	r4, r3
     6e4:	e1a03002 	mov	r3, r2
     6e8:	e1a02001 	mov	r2, r1
     6ec:	e1a01000 	mov	r1, r0
     6f0:	e3a00006 	mov	r0, #6
     6f4:	ef000000 	svc	0x00000000
     6f8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6fc:	e12fff1e 	bx	lr

00000700 <exec>:
     700:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     704:	e1a04003 	mov	r4, r3
     708:	e1a03002 	mov	r3, r2
     70c:	e1a02001 	mov	r2, r1
     710:	e1a01000 	mov	r1, r0
     714:	e3a00007 	mov	r0, #7
     718:	ef000000 	svc	0x00000000
     71c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     720:	e12fff1e 	bx	lr

00000724 <open>:
     724:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     728:	e1a04003 	mov	r4, r3
     72c:	e1a03002 	mov	r3, r2
     730:	e1a02001 	mov	r2, r1
     734:	e1a01000 	mov	r1, r0
     738:	e3a0000f 	mov	r0, #15
     73c:	ef000000 	svc	0x00000000
     740:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     744:	e12fff1e 	bx	lr

00000748 <mknod>:
     748:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     74c:	e1a04003 	mov	r4, r3
     750:	e1a03002 	mov	r3, r2
     754:	e1a02001 	mov	r2, r1
     758:	e1a01000 	mov	r1, r0
     75c:	e3a00011 	mov	r0, #17
     760:	ef000000 	svc	0x00000000
     764:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     768:	e12fff1e 	bx	lr

0000076c <unlink>:
     76c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     770:	e1a04003 	mov	r4, r3
     774:	e1a03002 	mov	r3, r2
     778:	e1a02001 	mov	r2, r1
     77c:	e1a01000 	mov	r1, r0
     780:	e3a00012 	mov	r0, #18
     784:	ef000000 	svc	0x00000000
     788:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     78c:	e12fff1e 	bx	lr

00000790 <fstat>:
     790:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     794:	e1a04003 	mov	r4, r3
     798:	e1a03002 	mov	r3, r2
     79c:	e1a02001 	mov	r2, r1
     7a0:	e1a01000 	mov	r1, r0
     7a4:	e3a00008 	mov	r0, #8
     7a8:	ef000000 	svc	0x00000000
     7ac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7b0:	e12fff1e 	bx	lr

000007b4 <link>:
     7b4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7b8:	e1a04003 	mov	r4, r3
     7bc:	e1a03002 	mov	r3, r2
     7c0:	e1a02001 	mov	r2, r1
     7c4:	e1a01000 	mov	r1, r0
     7c8:	e3a00013 	mov	r0, #19
     7cc:	ef000000 	svc	0x00000000
     7d0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7d4:	e12fff1e 	bx	lr

000007d8 <mkdir>:
     7d8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7dc:	e1a04003 	mov	r4, r3
     7e0:	e1a03002 	mov	r3, r2
     7e4:	e1a02001 	mov	r2, r1
     7e8:	e1a01000 	mov	r1, r0
     7ec:	e3a00014 	mov	r0, #20
     7f0:	ef000000 	svc	0x00000000
     7f4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7f8:	e12fff1e 	bx	lr

000007fc <chdir>:
     7fc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     800:	e1a04003 	mov	r4, r3
     804:	e1a03002 	mov	r3, r2
     808:	e1a02001 	mov	r2, r1
     80c:	e1a01000 	mov	r1, r0
     810:	e3a00009 	mov	r0, #9
     814:	ef000000 	svc	0x00000000
     818:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     81c:	e12fff1e 	bx	lr

00000820 <dup>:
     820:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     824:	e1a04003 	mov	r4, r3
     828:	e1a03002 	mov	r3, r2
     82c:	e1a02001 	mov	r2, r1
     830:	e1a01000 	mov	r1, r0
     834:	e3a0000a 	mov	r0, #10
     838:	ef000000 	svc	0x00000000
     83c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     840:	e12fff1e 	bx	lr

00000844 <getpid>:
     844:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     848:	e1a04003 	mov	r4, r3
     84c:	e1a03002 	mov	r3, r2
     850:	e1a02001 	mov	r2, r1
     854:	e1a01000 	mov	r1, r0
     858:	e3a0000b 	mov	r0, #11
     85c:	ef000000 	svc	0x00000000
     860:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     864:	e12fff1e 	bx	lr

00000868 <sbrk>:
     868:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     86c:	e1a04003 	mov	r4, r3
     870:	e1a03002 	mov	r3, r2
     874:	e1a02001 	mov	r2, r1
     878:	e1a01000 	mov	r1, r0
     87c:	e3a0000c 	mov	r0, #12
     880:	ef000000 	svc	0x00000000
     884:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     888:	e12fff1e 	bx	lr

0000088c <sleep>:
     88c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     890:	e1a04003 	mov	r4, r3
     894:	e1a03002 	mov	r3, r2
     898:	e1a02001 	mov	r2, r1
     89c:	e1a01000 	mov	r1, r0
     8a0:	e3a0000d 	mov	r0, #13
     8a4:	ef000000 	svc	0x00000000
     8a8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8ac:	e12fff1e 	bx	lr

000008b0 <uptime>:
     8b0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8b4:	e1a04003 	mov	r4, r3
     8b8:	e1a03002 	mov	r3, r2
     8bc:	e1a02001 	mov	r2, r1
     8c0:	e1a01000 	mov	r1, r0
     8c4:	e3a0000e 	mov	r0, #14
     8c8:	ef000000 	svc	0x00000000
     8cc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8d0:	e12fff1e 	bx	lr

000008d4 <getprocinfo>:
     8d4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8d8:	e1a04003 	mov	r4, r3
     8dc:	e1a03002 	mov	r3, r2
     8e0:	e1a02001 	mov	r2, r1
     8e4:	e1a01000 	mov	r1, r0
     8e8:	e3a00019 	mov	r0, #25
     8ec:	ef000000 	svc	0x00000000
     8f0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8f4:	e12fff1e 	bx	lr

000008f8 <settickets>:
     8f8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8fc:	e1a04003 	mov	r4, r3
     900:	e1a03002 	mov	r3, r2
     904:	e1a02001 	mov	r2, r1
     908:	e1a01000 	mov	r1, r0
     90c:	e3a00017 	mov	r0, #23
     910:	ef000000 	svc	0x00000000
     914:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     918:	e12fff1e 	bx	lr

0000091c <getpinfo>:
     91c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     920:	e1a04003 	mov	r4, r3
     924:	e1a03002 	mov	r3, r2
     928:	e1a02001 	mov	r2, r1
     92c:	e1a01000 	mov	r1, r0
     930:	e3a00016 	mov	r0, #22
     934:	ef000000 	svc	0x00000000
     938:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     93c:	e12fff1e 	bx	lr

00000940 <srand>:
     940:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     944:	e1a04003 	mov	r4, r3
     948:	e1a03002 	mov	r3, r2
     94c:	e1a02001 	mov	r2, r1
     950:	e1a01000 	mov	r1, r0
     954:	e3a00018 	mov	r0, #24
     958:	ef000000 	svc	0x00000000
     95c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     960:	e12fff1e 	bx	lr

00000964 <putc>:
     964:	e92d4800 	push	{fp, lr}
     968:	e28db004 	add	fp, sp, #4
     96c:	e24dd008 	sub	sp, sp, #8
     970:	e50b0008 	str	r0, [fp, #-8]
     974:	e1a03001 	mov	r3, r1
     978:	e54b3009 	strb	r3, [fp, #-9]
     97c:	e24b3009 	sub	r3, fp, #9
     980:	e3a02001 	mov	r2, #1
     984:	e1a01003 	mov	r1, r3
     988:	e51b0008 	ldr	r0, [fp, #-8]
     98c:	ebffff40 	bl	694 <write>
     990:	e1a00000 	nop			@ (mov r0, r0)
     994:	e24bd004 	sub	sp, fp, #4
     998:	e8bd8800 	pop	{fp, pc}

0000099c <printint>:
     99c:	e92d4800 	push	{fp, lr}
     9a0:	e28db004 	add	fp, sp, #4
     9a4:	e24dd030 	sub	sp, sp, #48	@ 0x30
     9a8:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     9ac:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     9b0:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     9b4:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     9b8:	e3a03000 	mov	r3, #0
     9bc:	e50b300c 	str	r3, [fp, #-12]
     9c0:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     9c4:	e3530000 	cmp	r3, #0
     9c8:	0a000008 	beq	9f0 <printint+0x54>
     9cc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     9d0:	e3530000 	cmp	r3, #0
     9d4:	aa000005 	bge	9f0 <printint+0x54>
     9d8:	e3a03001 	mov	r3, #1
     9dc:	e50b300c 	str	r3, [fp, #-12]
     9e0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     9e4:	e2633000 	rsb	r3, r3, #0
     9e8:	e50b3010 	str	r3, [fp, #-16]
     9ec:	ea000001 	b	9f8 <printint+0x5c>
     9f0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     9f4:	e50b3010 	str	r3, [fp, #-16]
     9f8:	e3a03000 	mov	r3, #0
     9fc:	e50b3008 	str	r3, [fp, #-8]
     a00:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     a04:	e51b3010 	ldr	r3, [fp, #-16]
     a08:	e1a01002 	mov	r1, r2
     a0c:	e1a00003 	mov	r0, r3
     a10:	eb0001d5 	bl	116c <__aeabi_uidivmod>
     a14:	e1a03001 	mov	r3, r1
     a18:	e1a01003 	mov	r1, r3
     a1c:	e51b3008 	ldr	r3, [fp, #-8]
     a20:	e2832001 	add	r2, r3, #1
     a24:	e50b2008 	str	r2, [fp, #-8]
     a28:	e59f20a0 	ldr	r2, [pc, #160]	@ ad0 <printint+0x134>
     a2c:	e7d22001 	ldrb	r2, [r2, r1]
     a30:	e2433004 	sub	r3, r3, #4
     a34:	e083300b 	add	r3, r3, fp
     a38:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     a3c:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     a40:	e1a01003 	mov	r1, r3
     a44:	e51b0010 	ldr	r0, [fp, #-16]
     a48:	eb00018a 	bl	1078 <__udivsi3>
     a4c:	e1a03000 	mov	r3, r0
     a50:	e50b3010 	str	r3, [fp, #-16]
     a54:	e51b3010 	ldr	r3, [fp, #-16]
     a58:	e3530000 	cmp	r3, #0
     a5c:	1affffe7 	bne	a00 <printint+0x64>
     a60:	e51b300c 	ldr	r3, [fp, #-12]
     a64:	e3530000 	cmp	r3, #0
     a68:	0a00000e 	beq	aa8 <printint+0x10c>
     a6c:	e51b3008 	ldr	r3, [fp, #-8]
     a70:	e2832001 	add	r2, r3, #1
     a74:	e50b2008 	str	r2, [fp, #-8]
     a78:	e2433004 	sub	r3, r3, #4
     a7c:	e083300b 	add	r3, r3, fp
     a80:	e3a0202d 	mov	r2, #45	@ 0x2d
     a84:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     a88:	ea000006 	b	aa8 <printint+0x10c>
     a8c:	e24b2020 	sub	r2, fp, #32
     a90:	e51b3008 	ldr	r3, [fp, #-8]
     a94:	e0823003 	add	r3, r2, r3
     a98:	e5d33000 	ldrb	r3, [r3]
     a9c:	e1a01003 	mov	r1, r3
     aa0:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     aa4:	ebffffae 	bl	964 <putc>
     aa8:	e51b3008 	ldr	r3, [fp, #-8]
     aac:	e2433001 	sub	r3, r3, #1
     ab0:	e50b3008 	str	r3, [fp, #-8]
     ab4:	e51b3008 	ldr	r3, [fp, #-8]
     ab8:	e3530000 	cmp	r3, #0
     abc:	aafffff2 	bge	a8c <printint+0xf0>
     ac0:	e1a00000 	nop			@ (mov r0, r0)
     ac4:	e1a00000 	nop			@ (mov r0, r0)
     ac8:	e24bd004 	sub	sp, fp, #4
     acc:	e8bd8800 	pop	{fp, pc}
     ad0:	000011b0 	.word	0x000011b0

00000ad4 <printf>:
     ad4:	e92d000e 	push	{r1, r2, r3}
     ad8:	e92d4800 	push	{fp, lr}
     adc:	e28db004 	add	fp, sp, #4
     ae0:	e24dd024 	sub	sp, sp, #36	@ 0x24
     ae4:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     ae8:	e3a03000 	mov	r3, #0
     aec:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     af0:	e28b3008 	add	r3, fp, #8
     af4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     af8:	e3a03000 	mov	r3, #0
     afc:	e50b3010 	str	r3, [fp, #-16]
     b00:	ea000074 	b	cd8 <printf+0x204>
     b04:	e59b2004 	ldr	r2, [fp, #4]
     b08:	e51b3010 	ldr	r3, [fp, #-16]
     b0c:	e0823003 	add	r3, r2, r3
     b10:	e5d33000 	ldrb	r3, [r3]
     b14:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     b18:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     b1c:	e3530000 	cmp	r3, #0
     b20:	1a00000b 	bne	b54 <printf+0x80>
     b24:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b28:	e3530025 	cmp	r3, #37	@ 0x25
     b2c:	1a000002 	bne	b3c <printf+0x68>
     b30:	e3a03025 	mov	r3, #37	@ 0x25
     b34:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     b38:	ea000063 	b	ccc <printf+0x1f8>
     b3c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b40:	e6ef3073 	uxtb	r3, r3
     b44:	e1a01003 	mov	r1, r3
     b48:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b4c:	ebffff84 	bl	964 <putc>
     b50:	ea00005d 	b	ccc <printf+0x1f8>
     b54:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     b58:	e3530025 	cmp	r3, #37	@ 0x25
     b5c:	1a00005a 	bne	ccc <printf+0x1f8>
     b60:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b64:	e3530064 	cmp	r3, #100	@ 0x64
     b68:	1a00000a 	bne	b98 <printf+0xc4>
     b6c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b70:	e5933000 	ldr	r3, [r3]
     b74:	e1a01003 	mov	r1, r3
     b78:	e3a03001 	mov	r3, #1
     b7c:	e3a0200a 	mov	r2, #10
     b80:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b84:	ebffff84 	bl	99c <printint>
     b88:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b8c:	e2833004 	add	r3, r3, #4
     b90:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b94:	ea00004a 	b	cc4 <printf+0x1f0>
     b98:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b9c:	e3530078 	cmp	r3, #120	@ 0x78
     ba0:	0a000002 	beq	bb0 <printf+0xdc>
     ba4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ba8:	e3530070 	cmp	r3, #112	@ 0x70
     bac:	1a00000a 	bne	bdc <printf+0x108>
     bb0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     bb4:	e5933000 	ldr	r3, [r3]
     bb8:	e1a01003 	mov	r1, r3
     bbc:	e3a03000 	mov	r3, #0
     bc0:	e3a02010 	mov	r2, #16
     bc4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     bc8:	ebffff73 	bl	99c <printint>
     bcc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     bd0:	e2833004 	add	r3, r3, #4
     bd4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     bd8:	ea000039 	b	cc4 <printf+0x1f0>
     bdc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     be0:	e3530073 	cmp	r3, #115	@ 0x73
     be4:	1a000018 	bne	c4c <printf+0x178>
     be8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     bec:	e5933000 	ldr	r3, [r3]
     bf0:	e50b300c 	str	r3, [fp, #-12]
     bf4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     bf8:	e2833004 	add	r3, r3, #4
     bfc:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c00:	e51b300c 	ldr	r3, [fp, #-12]
     c04:	e3530000 	cmp	r3, #0
     c08:	1a00000a 	bne	c38 <printf+0x164>
     c0c:	e59f30f4 	ldr	r3, [pc, #244]	@ d08 <printf+0x234>
     c10:	e50b300c 	str	r3, [fp, #-12]
     c14:	ea000007 	b	c38 <printf+0x164>
     c18:	e51b300c 	ldr	r3, [fp, #-12]
     c1c:	e5d33000 	ldrb	r3, [r3]
     c20:	e1a01003 	mov	r1, r3
     c24:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c28:	ebffff4d 	bl	964 <putc>
     c2c:	e51b300c 	ldr	r3, [fp, #-12]
     c30:	e2833001 	add	r3, r3, #1
     c34:	e50b300c 	str	r3, [fp, #-12]
     c38:	e51b300c 	ldr	r3, [fp, #-12]
     c3c:	e5d33000 	ldrb	r3, [r3]
     c40:	e3530000 	cmp	r3, #0
     c44:	1afffff3 	bne	c18 <printf+0x144>
     c48:	ea00001d 	b	cc4 <printf+0x1f0>
     c4c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c50:	e3530063 	cmp	r3, #99	@ 0x63
     c54:	1a000009 	bne	c80 <printf+0x1ac>
     c58:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c5c:	e5933000 	ldr	r3, [r3]
     c60:	e6ef3073 	uxtb	r3, r3
     c64:	e1a01003 	mov	r1, r3
     c68:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c6c:	ebffff3c 	bl	964 <putc>
     c70:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c74:	e2833004 	add	r3, r3, #4
     c78:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c7c:	ea000010 	b	cc4 <printf+0x1f0>
     c80:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c84:	e3530025 	cmp	r3, #37	@ 0x25
     c88:	1a000005 	bne	ca4 <printf+0x1d0>
     c8c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c90:	e6ef3073 	uxtb	r3, r3
     c94:	e1a01003 	mov	r1, r3
     c98:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c9c:	ebffff30 	bl	964 <putc>
     ca0:	ea000007 	b	cc4 <printf+0x1f0>
     ca4:	e3a01025 	mov	r1, #37	@ 0x25
     ca8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cac:	ebffff2c 	bl	964 <putc>
     cb0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cb4:	e6ef3073 	uxtb	r3, r3
     cb8:	e1a01003 	mov	r1, r3
     cbc:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cc0:	ebffff27 	bl	964 <putc>
     cc4:	e3a03000 	mov	r3, #0
     cc8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     ccc:	e51b3010 	ldr	r3, [fp, #-16]
     cd0:	e2833001 	add	r3, r3, #1
     cd4:	e50b3010 	str	r3, [fp, #-16]
     cd8:	e59b2004 	ldr	r2, [fp, #4]
     cdc:	e51b3010 	ldr	r3, [fp, #-16]
     ce0:	e0823003 	add	r3, r2, r3
     ce4:	e5d33000 	ldrb	r3, [r3]
     ce8:	e3530000 	cmp	r3, #0
     cec:	1affff84 	bne	b04 <printf+0x30>
     cf0:	e1a00000 	nop			@ (mov r0, r0)
     cf4:	e1a00000 	nop			@ (mov r0, r0)
     cf8:	e24bd004 	sub	sp, fp, #4
     cfc:	e8bd4800 	pop	{fp, lr}
     d00:	e28dd00c 	add	sp, sp, #12
     d04:	e12fff1e 	bx	lr
     d08:	000011a8 	.word	0x000011a8

00000d0c <free>:
     d0c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     d10:	e28db000 	add	fp, sp, #0
     d14:	e24dd014 	sub	sp, sp, #20
     d18:	e50b0010 	str	r0, [fp, #-16]
     d1c:	e51b3010 	ldr	r3, [fp, #-16]
     d20:	e2433008 	sub	r3, r3, #8
     d24:	e50b300c 	str	r3, [fp, #-12]
     d28:	e59f3154 	ldr	r3, [pc, #340]	@ e84 <free+0x178>
     d2c:	e5933000 	ldr	r3, [r3]
     d30:	e50b3008 	str	r3, [fp, #-8]
     d34:	ea000010 	b	d7c <free+0x70>
     d38:	e51b3008 	ldr	r3, [fp, #-8]
     d3c:	e5933000 	ldr	r3, [r3]
     d40:	e51b2008 	ldr	r2, [fp, #-8]
     d44:	e1520003 	cmp	r2, r3
     d48:	3a000008 	bcc	d70 <free+0x64>
     d4c:	e51b200c 	ldr	r2, [fp, #-12]
     d50:	e51b3008 	ldr	r3, [fp, #-8]
     d54:	e1520003 	cmp	r2, r3
     d58:	8a000010 	bhi	da0 <free+0x94>
     d5c:	e51b3008 	ldr	r3, [fp, #-8]
     d60:	e5933000 	ldr	r3, [r3]
     d64:	e51b200c 	ldr	r2, [fp, #-12]
     d68:	e1520003 	cmp	r2, r3
     d6c:	3a00000b 	bcc	da0 <free+0x94>
     d70:	e51b3008 	ldr	r3, [fp, #-8]
     d74:	e5933000 	ldr	r3, [r3]
     d78:	e50b3008 	str	r3, [fp, #-8]
     d7c:	e51b200c 	ldr	r2, [fp, #-12]
     d80:	e51b3008 	ldr	r3, [fp, #-8]
     d84:	e1520003 	cmp	r2, r3
     d88:	9affffea 	bls	d38 <free+0x2c>
     d8c:	e51b3008 	ldr	r3, [fp, #-8]
     d90:	e5933000 	ldr	r3, [r3]
     d94:	e51b200c 	ldr	r2, [fp, #-12]
     d98:	e1520003 	cmp	r2, r3
     d9c:	2affffe5 	bcs	d38 <free+0x2c>
     da0:	e51b300c 	ldr	r3, [fp, #-12]
     da4:	e5933004 	ldr	r3, [r3, #4]
     da8:	e1a03183 	lsl	r3, r3, #3
     dac:	e51b200c 	ldr	r2, [fp, #-12]
     db0:	e0822003 	add	r2, r2, r3
     db4:	e51b3008 	ldr	r3, [fp, #-8]
     db8:	e5933000 	ldr	r3, [r3]
     dbc:	e1520003 	cmp	r2, r3
     dc0:	1a00000d 	bne	dfc <free+0xf0>
     dc4:	e51b300c 	ldr	r3, [fp, #-12]
     dc8:	e5932004 	ldr	r2, [r3, #4]
     dcc:	e51b3008 	ldr	r3, [fp, #-8]
     dd0:	e5933000 	ldr	r3, [r3]
     dd4:	e5933004 	ldr	r3, [r3, #4]
     dd8:	e0822003 	add	r2, r2, r3
     ddc:	e51b300c 	ldr	r3, [fp, #-12]
     de0:	e5832004 	str	r2, [r3, #4]
     de4:	e51b3008 	ldr	r3, [fp, #-8]
     de8:	e5933000 	ldr	r3, [r3]
     dec:	e5932000 	ldr	r2, [r3]
     df0:	e51b300c 	ldr	r3, [fp, #-12]
     df4:	e5832000 	str	r2, [r3]
     df8:	ea000003 	b	e0c <free+0x100>
     dfc:	e51b3008 	ldr	r3, [fp, #-8]
     e00:	e5932000 	ldr	r2, [r3]
     e04:	e51b300c 	ldr	r3, [fp, #-12]
     e08:	e5832000 	str	r2, [r3]
     e0c:	e51b3008 	ldr	r3, [fp, #-8]
     e10:	e5933004 	ldr	r3, [r3, #4]
     e14:	e1a03183 	lsl	r3, r3, #3
     e18:	e51b2008 	ldr	r2, [fp, #-8]
     e1c:	e0823003 	add	r3, r2, r3
     e20:	e51b200c 	ldr	r2, [fp, #-12]
     e24:	e1520003 	cmp	r2, r3
     e28:	1a00000b 	bne	e5c <free+0x150>
     e2c:	e51b3008 	ldr	r3, [fp, #-8]
     e30:	e5932004 	ldr	r2, [r3, #4]
     e34:	e51b300c 	ldr	r3, [fp, #-12]
     e38:	e5933004 	ldr	r3, [r3, #4]
     e3c:	e0822003 	add	r2, r2, r3
     e40:	e51b3008 	ldr	r3, [fp, #-8]
     e44:	e5832004 	str	r2, [r3, #4]
     e48:	e51b300c 	ldr	r3, [fp, #-12]
     e4c:	e5932000 	ldr	r2, [r3]
     e50:	e51b3008 	ldr	r3, [fp, #-8]
     e54:	e5832000 	str	r2, [r3]
     e58:	ea000002 	b	e68 <free+0x15c>
     e5c:	e51b3008 	ldr	r3, [fp, #-8]
     e60:	e51b200c 	ldr	r2, [fp, #-12]
     e64:	e5832000 	str	r2, [r3]
     e68:	e59f2014 	ldr	r2, [pc, #20]	@ e84 <free+0x178>
     e6c:	e51b3008 	ldr	r3, [fp, #-8]
     e70:	e5823000 	str	r3, [r2]
     e74:	e1a00000 	nop			@ (mov r0, r0)
     e78:	e28bd000 	add	sp, fp, #0
     e7c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     e80:	e12fff1e 	bx	lr
     e84:	000011cc 	.word	0x000011cc

00000e88 <morecore>:
     e88:	e92d4800 	push	{fp, lr}
     e8c:	e28db004 	add	fp, sp, #4
     e90:	e24dd010 	sub	sp, sp, #16
     e94:	e50b0010 	str	r0, [fp, #-16]
     e98:	e51b3010 	ldr	r3, [fp, #-16]
     e9c:	e3530a01 	cmp	r3, #4096	@ 0x1000
     ea0:	2a000001 	bcs	eac <morecore+0x24>
     ea4:	e3a03a01 	mov	r3, #4096	@ 0x1000
     ea8:	e50b3010 	str	r3, [fp, #-16]
     eac:	e51b3010 	ldr	r3, [fp, #-16]
     eb0:	e1a03183 	lsl	r3, r3, #3
     eb4:	e1a00003 	mov	r0, r3
     eb8:	ebfffe6a 	bl	868 <sbrk>
     ebc:	e50b0008 	str	r0, [fp, #-8]
     ec0:	e51b3008 	ldr	r3, [fp, #-8]
     ec4:	e3730001 	cmn	r3, #1
     ec8:	1a000001 	bne	ed4 <morecore+0x4c>
     ecc:	e3a03000 	mov	r3, #0
     ed0:	ea00000a 	b	f00 <morecore+0x78>
     ed4:	e51b3008 	ldr	r3, [fp, #-8]
     ed8:	e50b300c 	str	r3, [fp, #-12]
     edc:	e51b300c 	ldr	r3, [fp, #-12]
     ee0:	e51b2010 	ldr	r2, [fp, #-16]
     ee4:	e5832004 	str	r2, [r3, #4]
     ee8:	e51b300c 	ldr	r3, [fp, #-12]
     eec:	e2833008 	add	r3, r3, #8
     ef0:	e1a00003 	mov	r0, r3
     ef4:	ebffff84 	bl	d0c <free>
     ef8:	e59f300c 	ldr	r3, [pc, #12]	@ f0c <morecore+0x84>
     efc:	e5933000 	ldr	r3, [r3]
     f00:	e1a00003 	mov	r0, r3
     f04:	e24bd004 	sub	sp, fp, #4
     f08:	e8bd8800 	pop	{fp, pc}
     f0c:	000011cc 	.word	0x000011cc

00000f10 <malloc>:
     f10:	e92d4800 	push	{fp, lr}
     f14:	e28db004 	add	fp, sp, #4
     f18:	e24dd018 	sub	sp, sp, #24
     f1c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     f20:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f24:	e2833007 	add	r3, r3, #7
     f28:	e1a031a3 	lsr	r3, r3, #3
     f2c:	e2833001 	add	r3, r3, #1
     f30:	e50b3010 	str	r3, [fp, #-16]
     f34:	e59f3134 	ldr	r3, [pc, #308]	@ 1070 <malloc+0x160>
     f38:	e5933000 	ldr	r3, [r3]
     f3c:	e50b300c 	str	r3, [fp, #-12]
     f40:	e51b300c 	ldr	r3, [fp, #-12]
     f44:	e3530000 	cmp	r3, #0
     f48:	1a00000b 	bne	f7c <malloc+0x6c>
     f4c:	e59f3120 	ldr	r3, [pc, #288]	@ 1074 <malloc+0x164>
     f50:	e50b300c 	str	r3, [fp, #-12]
     f54:	e59f2114 	ldr	r2, [pc, #276]	@ 1070 <malloc+0x160>
     f58:	e51b300c 	ldr	r3, [fp, #-12]
     f5c:	e5823000 	str	r3, [r2]
     f60:	e59f3108 	ldr	r3, [pc, #264]	@ 1070 <malloc+0x160>
     f64:	e5933000 	ldr	r3, [r3]
     f68:	e59f2104 	ldr	r2, [pc, #260]	@ 1074 <malloc+0x164>
     f6c:	e5823000 	str	r3, [r2]
     f70:	e59f30fc 	ldr	r3, [pc, #252]	@ 1074 <malloc+0x164>
     f74:	e3a02000 	mov	r2, #0
     f78:	e5832004 	str	r2, [r3, #4]
     f7c:	e51b300c 	ldr	r3, [fp, #-12]
     f80:	e5933000 	ldr	r3, [r3]
     f84:	e50b3008 	str	r3, [fp, #-8]
     f88:	e51b3008 	ldr	r3, [fp, #-8]
     f8c:	e5933004 	ldr	r3, [r3, #4]
     f90:	e51b2010 	ldr	r2, [fp, #-16]
     f94:	e1520003 	cmp	r2, r3
     f98:	8a00001e 	bhi	1018 <malloc+0x108>
     f9c:	e51b3008 	ldr	r3, [fp, #-8]
     fa0:	e5933004 	ldr	r3, [r3, #4]
     fa4:	e51b2010 	ldr	r2, [fp, #-16]
     fa8:	e1520003 	cmp	r2, r3
     fac:	1a000004 	bne	fc4 <malloc+0xb4>
     fb0:	e51b3008 	ldr	r3, [fp, #-8]
     fb4:	e5932000 	ldr	r2, [r3]
     fb8:	e51b300c 	ldr	r3, [fp, #-12]
     fbc:	e5832000 	str	r2, [r3]
     fc0:	ea00000e 	b	1000 <malloc+0xf0>
     fc4:	e51b3008 	ldr	r3, [fp, #-8]
     fc8:	e5932004 	ldr	r2, [r3, #4]
     fcc:	e51b3010 	ldr	r3, [fp, #-16]
     fd0:	e0422003 	sub	r2, r2, r3
     fd4:	e51b3008 	ldr	r3, [fp, #-8]
     fd8:	e5832004 	str	r2, [r3, #4]
     fdc:	e51b3008 	ldr	r3, [fp, #-8]
     fe0:	e5933004 	ldr	r3, [r3, #4]
     fe4:	e1a03183 	lsl	r3, r3, #3
     fe8:	e51b2008 	ldr	r2, [fp, #-8]
     fec:	e0823003 	add	r3, r2, r3
     ff0:	e50b3008 	str	r3, [fp, #-8]
     ff4:	e51b3008 	ldr	r3, [fp, #-8]
     ff8:	e51b2010 	ldr	r2, [fp, #-16]
     ffc:	e5832004 	str	r2, [r3, #4]
    1000:	e59f2068 	ldr	r2, [pc, #104]	@ 1070 <malloc+0x160>
    1004:	e51b300c 	ldr	r3, [fp, #-12]
    1008:	e5823000 	str	r3, [r2]
    100c:	e51b3008 	ldr	r3, [fp, #-8]
    1010:	e2833008 	add	r3, r3, #8
    1014:	ea000012 	b	1064 <malloc+0x154>
    1018:	e59f3050 	ldr	r3, [pc, #80]	@ 1070 <malloc+0x160>
    101c:	e5933000 	ldr	r3, [r3]
    1020:	e51b2008 	ldr	r2, [fp, #-8]
    1024:	e1520003 	cmp	r2, r3
    1028:	1a000007 	bne	104c <malloc+0x13c>
    102c:	e51b0010 	ldr	r0, [fp, #-16]
    1030:	ebffff94 	bl	e88 <morecore>
    1034:	e50b0008 	str	r0, [fp, #-8]
    1038:	e51b3008 	ldr	r3, [fp, #-8]
    103c:	e3530000 	cmp	r3, #0
    1040:	1a000001 	bne	104c <malloc+0x13c>
    1044:	e3a03000 	mov	r3, #0
    1048:	ea000005 	b	1064 <malloc+0x154>
    104c:	e51b3008 	ldr	r3, [fp, #-8]
    1050:	e50b300c 	str	r3, [fp, #-12]
    1054:	e51b3008 	ldr	r3, [fp, #-8]
    1058:	e5933000 	ldr	r3, [r3]
    105c:	e50b3008 	str	r3, [fp, #-8]
    1060:	eaffffc8 	b	f88 <malloc+0x78>
    1064:	e1a00003 	mov	r0, r3
    1068:	e24bd004 	sub	sp, fp, #4
    106c:	e8bd8800 	pop	{fp, pc}
    1070:	000011cc 	.word	0x000011cc
    1074:	000011c4 	.word	0x000011c4

00001078 <__udivsi3>:
    1078:	e2512001 	subs	r2, r1, #1
    107c:	012fff1e 	bxeq	lr
    1080:	3a000036 	bcc	1160 <__udivsi3+0xe8>
    1084:	e1500001 	cmp	r0, r1
    1088:	9a000022 	bls	1118 <__udivsi3+0xa0>
    108c:	e1110002 	tst	r1, r2
    1090:	0a000023 	beq	1124 <__udivsi3+0xac>
    1094:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    1098:	01a01181 	lsleq	r1, r1, #3
    109c:	03a03008 	moveq	r3, #8
    10a0:	13a03001 	movne	r3, #1
    10a4:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    10a8:	31510000 	cmpcc	r1, r0
    10ac:	31a01201 	lslcc	r1, r1, #4
    10b0:	31a03203 	lslcc	r3, r3, #4
    10b4:	3afffffa 	bcc	10a4 <__udivsi3+0x2c>
    10b8:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    10bc:	31510000 	cmpcc	r1, r0
    10c0:	31a01081 	lslcc	r1, r1, #1
    10c4:	31a03083 	lslcc	r3, r3, #1
    10c8:	3afffffa 	bcc	10b8 <__udivsi3+0x40>
    10cc:	e3a02000 	mov	r2, #0
    10d0:	e1500001 	cmp	r0, r1
    10d4:	20400001 	subcs	r0, r0, r1
    10d8:	21822003 	orrcs	r2, r2, r3
    10dc:	e15000a1 	cmp	r0, r1, lsr #1
    10e0:	204000a1 	subcs	r0, r0, r1, lsr #1
    10e4:	218220a3 	orrcs	r2, r2, r3, lsr #1
    10e8:	e1500121 	cmp	r0, r1, lsr #2
    10ec:	20400121 	subcs	r0, r0, r1, lsr #2
    10f0:	21822123 	orrcs	r2, r2, r3, lsr #2
    10f4:	e15001a1 	cmp	r0, r1, lsr #3
    10f8:	204001a1 	subcs	r0, r0, r1, lsr #3
    10fc:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1100:	e3500000 	cmp	r0, #0
    1104:	11b03223 	lsrsne	r3, r3, #4
    1108:	11a01221 	lsrne	r1, r1, #4
    110c:	1affffef 	bne	10d0 <__udivsi3+0x58>
    1110:	e1a00002 	mov	r0, r2
    1114:	e12fff1e 	bx	lr
    1118:	03a00001 	moveq	r0, #1
    111c:	13a00000 	movne	r0, #0
    1120:	e12fff1e 	bx	lr
    1124:	e3510801 	cmp	r1, #65536	@ 0x10000
    1128:	21a01821 	lsrcs	r1, r1, #16
    112c:	23a02010 	movcs	r2, #16
    1130:	33a02000 	movcc	r2, #0
    1134:	e3510c01 	cmp	r1, #256	@ 0x100
    1138:	21a01421 	lsrcs	r1, r1, #8
    113c:	22822008 	addcs	r2, r2, #8
    1140:	e3510010 	cmp	r1, #16
    1144:	21a01221 	lsrcs	r1, r1, #4
    1148:	22822004 	addcs	r2, r2, #4
    114c:	e3510004 	cmp	r1, #4
    1150:	82822003 	addhi	r2, r2, #3
    1154:	908220a1 	addls	r2, r2, r1, lsr #1
    1158:	e1a00230 	lsr	r0, r0, r2
    115c:	e12fff1e 	bx	lr
    1160:	e3500000 	cmp	r0, #0
    1164:	13e00000 	mvnne	r0, #0
    1168:	ea000007 	b	118c <__aeabi_idiv0>

0000116c <__aeabi_uidivmod>:
    116c:	e3510000 	cmp	r1, #0
    1170:	0afffffa 	beq	1160 <__udivsi3+0xe8>
    1174:	e92d4003 	push	{r0, r1, lr}
    1178:	ebffffbe 	bl	1078 <__udivsi3>
    117c:	e8bd4006 	pop	{r1, r2, lr}
    1180:	e0030092 	mul	r3, r2, r0
    1184:	e0411003 	sub	r1, r1, r3
    1188:	e12fff1e 	bx	lr

0000118c <__aeabi_idiv0>:
    118c:	e12fff1e 	bx	lr
