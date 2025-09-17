
_srand:     file format elf32-littlearm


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
      20:	e59f1040 	ldr	r1, [pc, #64]	@ 68 <main+0x68>
      24:	e3a00001 	mov	r0, #1
      28:	eb0002af 	bl	aec <printf>
      2c:	eb00017a 	bl	61c <exit>
      30:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      34:	e2833004 	add	r3, r3, #4
      38:	e5933000 	ldr	r3, [r3]
      3c:	e1a00003 	mov	r0, r3
      40:	eb0000e8 	bl	3e8 <atoi>
      44:	e50b0008 	str	r0, [fp, #-8]
      48:	e51b3008 	ldr	r3, [fp, #-8]
      4c:	e1a00003 	mov	r0, r3
      50:	eb000240 	bl	958 <srand>
      54:	e51b2008 	ldr	r2, [fp, #-8]
      58:	e59f100c 	ldr	r1, [pc, #12]	@ 6c <main+0x6c>
      5c:	e3a00001 	mov	r0, #1
      60:	eb0002a1 	bl	aec <printf>
      64:	eb00016c 	bl	61c <exit>
      68:	000011a8 	.word	0x000011a8
      6c:	000011c0 	.word	0x000011c0

00000070 <strcpy>:
      70:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      74:	e28db000 	add	fp, sp, #0
      78:	e24dd014 	sub	sp, sp, #20
      7c:	e50b0010 	str	r0, [fp, #-16]
      80:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      84:	e51b3010 	ldr	r3, [fp, #-16]
      88:	e50b3008 	str	r3, [fp, #-8]
      8c:	e1a00000 	nop			@ (mov r0, r0)
      90:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
      94:	e2823001 	add	r3, r2, #1
      98:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      9c:	e51b3010 	ldr	r3, [fp, #-16]
      a0:	e2831001 	add	r1, r3, #1
      a4:	e50b1010 	str	r1, [fp, #-16]
      a8:	e5d22000 	ldrb	r2, [r2]
      ac:	e5c32000 	strb	r2, [r3]
      b0:	e5d33000 	ldrb	r3, [r3]
      b4:	e3530000 	cmp	r3, #0
      b8:	1afffff4 	bne	90 <strcpy+0x20>
      bc:	e51b3008 	ldr	r3, [fp, #-8]
      c0:	e1a00003 	mov	r0, r3
      c4:	e28bd000 	add	sp, fp, #0
      c8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
      cc:	e12fff1e 	bx	lr

000000d0 <strcmp>:
      d0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      d4:	e28db000 	add	fp, sp, #0
      d8:	e24dd00c 	sub	sp, sp, #12
      dc:	e50b0008 	str	r0, [fp, #-8]
      e0:	e50b100c 	str	r1, [fp, #-12]
      e4:	ea000005 	b	100 <strcmp+0x30>
      e8:	e51b3008 	ldr	r3, [fp, #-8]
      ec:	e2833001 	add	r3, r3, #1
      f0:	e50b3008 	str	r3, [fp, #-8]
      f4:	e51b300c 	ldr	r3, [fp, #-12]
      f8:	e2833001 	add	r3, r3, #1
      fc:	e50b300c 	str	r3, [fp, #-12]
     100:	e51b3008 	ldr	r3, [fp, #-8]
     104:	e5d33000 	ldrb	r3, [r3]
     108:	e3530000 	cmp	r3, #0
     10c:	0a000005 	beq	128 <strcmp+0x58>
     110:	e51b3008 	ldr	r3, [fp, #-8]
     114:	e5d32000 	ldrb	r2, [r3]
     118:	e51b300c 	ldr	r3, [fp, #-12]
     11c:	e5d33000 	ldrb	r3, [r3]
     120:	e1520003 	cmp	r2, r3
     124:	0affffef 	beq	e8 <strcmp+0x18>
     128:	e51b3008 	ldr	r3, [fp, #-8]
     12c:	e5d33000 	ldrb	r3, [r3]
     130:	e1a02003 	mov	r2, r3
     134:	e51b300c 	ldr	r3, [fp, #-12]
     138:	e5d33000 	ldrb	r3, [r3]
     13c:	e0423003 	sub	r3, r2, r3
     140:	e1a00003 	mov	r0, r3
     144:	e28bd000 	add	sp, fp, #0
     148:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     14c:	e12fff1e 	bx	lr

00000150 <strlen>:
     150:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     154:	e28db000 	add	fp, sp, #0
     158:	e24dd014 	sub	sp, sp, #20
     15c:	e50b0010 	str	r0, [fp, #-16]
     160:	e3a03000 	mov	r3, #0
     164:	e50b3008 	str	r3, [fp, #-8]
     168:	ea000002 	b	178 <strlen+0x28>
     16c:	e51b3008 	ldr	r3, [fp, #-8]
     170:	e2833001 	add	r3, r3, #1
     174:	e50b3008 	str	r3, [fp, #-8]
     178:	e51b3008 	ldr	r3, [fp, #-8]
     17c:	e51b2010 	ldr	r2, [fp, #-16]
     180:	e0823003 	add	r3, r2, r3
     184:	e5d33000 	ldrb	r3, [r3]
     188:	e3530000 	cmp	r3, #0
     18c:	1afffff6 	bne	16c <strlen+0x1c>
     190:	e51b3008 	ldr	r3, [fp, #-8]
     194:	e1a00003 	mov	r0, r3
     198:	e28bd000 	add	sp, fp, #0
     19c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     1a0:	e12fff1e 	bx	lr

000001a4 <memset>:
     1a4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     1a8:	e28db000 	add	fp, sp, #0
     1ac:	e24dd024 	sub	sp, sp, #36	@ 0x24
     1b0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     1b4:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     1b8:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     1bc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     1c0:	e50b3008 	str	r3, [fp, #-8]
     1c4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     1c8:	e54b300d 	strb	r3, [fp, #-13]
     1cc:	e55b200d 	ldrb	r2, [fp, #-13]
     1d0:	e1a03002 	mov	r3, r2
     1d4:	e1a03403 	lsl	r3, r3, #8
     1d8:	e0833002 	add	r3, r3, r2
     1dc:	e1a03803 	lsl	r3, r3, #16
     1e0:	e1a02003 	mov	r2, r3
     1e4:	e55b300d 	ldrb	r3, [fp, #-13]
     1e8:	e1a03403 	lsl	r3, r3, #8
     1ec:	e1822003 	orr	r2, r2, r3
     1f0:	e55b300d 	ldrb	r3, [fp, #-13]
     1f4:	e1823003 	orr	r3, r2, r3
     1f8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     1fc:	ea000008 	b	224 <memset+0x80>
     200:	e51b3008 	ldr	r3, [fp, #-8]
     204:	e55b200d 	ldrb	r2, [fp, #-13]
     208:	e5c32000 	strb	r2, [r3]
     20c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     210:	e2433001 	sub	r3, r3, #1
     214:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     218:	e51b3008 	ldr	r3, [fp, #-8]
     21c:	e2833001 	add	r3, r3, #1
     220:	e50b3008 	str	r3, [fp, #-8]
     224:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     228:	e3530000 	cmp	r3, #0
     22c:	0a000003 	beq	240 <memset+0x9c>
     230:	e51b3008 	ldr	r3, [fp, #-8]
     234:	e2033003 	and	r3, r3, #3
     238:	e3530000 	cmp	r3, #0
     23c:	1affffef 	bne	200 <memset+0x5c>
     240:	e51b3008 	ldr	r3, [fp, #-8]
     244:	e50b300c 	str	r3, [fp, #-12]
     248:	ea000008 	b	270 <memset+0xcc>
     24c:	e51b300c 	ldr	r3, [fp, #-12]
     250:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     254:	e5832000 	str	r2, [r3]
     258:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     25c:	e2433004 	sub	r3, r3, #4
     260:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     264:	e51b300c 	ldr	r3, [fp, #-12]
     268:	e2833004 	add	r3, r3, #4
     26c:	e50b300c 	str	r3, [fp, #-12]
     270:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     274:	e3530003 	cmp	r3, #3
     278:	8afffff3 	bhi	24c <memset+0xa8>
     27c:	e51b300c 	ldr	r3, [fp, #-12]
     280:	e50b3008 	str	r3, [fp, #-8]
     284:	ea000008 	b	2ac <memset+0x108>
     288:	e51b3008 	ldr	r3, [fp, #-8]
     28c:	e55b200d 	ldrb	r2, [fp, #-13]
     290:	e5c32000 	strb	r2, [r3]
     294:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     298:	e2433001 	sub	r3, r3, #1
     29c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     2a0:	e51b3008 	ldr	r3, [fp, #-8]
     2a4:	e2833001 	add	r3, r3, #1
     2a8:	e50b3008 	str	r3, [fp, #-8]
     2ac:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2b0:	e3530000 	cmp	r3, #0
     2b4:	1afffff3 	bne	288 <memset+0xe4>
     2b8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     2bc:	e1a00003 	mov	r0, r3
     2c0:	e28bd000 	add	sp, fp, #0
     2c4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     2c8:	e12fff1e 	bx	lr

000002cc <gets>:
     2cc:	e92d4800 	push	{fp, lr}
     2d0:	e28db004 	add	fp, sp, #4
     2d4:	e24dd018 	sub	sp, sp, #24
     2d8:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     2dc:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     2e0:	e3a03000 	mov	r3, #0
     2e4:	e50b3008 	str	r3, [fp, #-8]
     2e8:	ea000016 	b	348 <gets+0x7c>
     2ec:	e24b300d 	sub	r3, fp, #13
     2f0:	e3a02001 	mov	r2, #1
     2f4:	e1a01003 	mov	r1, r3
     2f8:	e3a00000 	mov	r0, #0
     2fc:	eb0000e1 	bl	688 <read>
     300:	e50b000c 	str	r0, [fp, #-12]
     304:	e51b300c 	ldr	r3, [fp, #-12]
     308:	e3530000 	cmp	r3, #0
     30c:	da000013 	ble	360 <gets+0x94>
     310:	e51b3008 	ldr	r3, [fp, #-8]
     314:	e2832001 	add	r2, r3, #1
     318:	e50b2008 	str	r2, [fp, #-8]
     31c:	e1a02003 	mov	r2, r3
     320:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     324:	e0833002 	add	r3, r3, r2
     328:	e55b200d 	ldrb	r2, [fp, #-13]
     32c:	e5c32000 	strb	r2, [r3]
     330:	e55b300d 	ldrb	r3, [fp, #-13]
     334:	e353000a 	cmp	r3, #10
     338:	0a000009 	beq	364 <gets+0x98>
     33c:	e55b300d 	ldrb	r3, [fp, #-13]
     340:	e353000d 	cmp	r3, #13
     344:	0a000006 	beq	364 <gets+0x98>
     348:	e51b3008 	ldr	r3, [fp, #-8]
     34c:	e2833001 	add	r3, r3, #1
     350:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     354:	e1520003 	cmp	r2, r3
     358:	caffffe3 	bgt	2ec <gets+0x20>
     35c:	ea000000 	b	364 <gets+0x98>
     360:	e1a00000 	nop			@ (mov r0, r0)
     364:	e51b3008 	ldr	r3, [fp, #-8]
     368:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     36c:	e0823003 	add	r3, r2, r3
     370:	e3a02000 	mov	r2, #0
     374:	e5c32000 	strb	r2, [r3]
     378:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     37c:	e1a00003 	mov	r0, r3
     380:	e24bd004 	sub	sp, fp, #4
     384:	e8bd8800 	pop	{fp, pc}

00000388 <stat>:
     388:	e92d4800 	push	{fp, lr}
     38c:	e28db004 	add	fp, sp, #4
     390:	e24dd010 	sub	sp, sp, #16
     394:	e50b0010 	str	r0, [fp, #-16]
     398:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     39c:	e3a01000 	mov	r1, #0
     3a0:	e51b0010 	ldr	r0, [fp, #-16]
     3a4:	eb0000e4 	bl	73c <open>
     3a8:	e50b0008 	str	r0, [fp, #-8]
     3ac:	e51b3008 	ldr	r3, [fp, #-8]
     3b0:	e3530000 	cmp	r3, #0
     3b4:	aa000001 	bge	3c0 <stat+0x38>
     3b8:	e3e03000 	mvn	r3, #0
     3bc:	ea000006 	b	3dc <stat+0x54>
     3c0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     3c4:	e51b0008 	ldr	r0, [fp, #-8]
     3c8:	eb0000f6 	bl	7a8 <fstat>
     3cc:	e50b000c 	str	r0, [fp, #-12]
     3d0:	e51b0008 	ldr	r0, [fp, #-8]
     3d4:	eb0000bd 	bl	6d0 <close>
     3d8:	e51b300c 	ldr	r3, [fp, #-12]
     3dc:	e1a00003 	mov	r0, r3
     3e0:	e24bd004 	sub	sp, fp, #4
     3e4:	e8bd8800 	pop	{fp, pc}

000003e8 <atoi>:
     3e8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3ec:	e28db000 	add	fp, sp, #0
     3f0:	e24dd014 	sub	sp, sp, #20
     3f4:	e50b0010 	str	r0, [fp, #-16]
     3f8:	e3a03000 	mov	r3, #0
     3fc:	e50b3008 	str	r3, [fp, #-8]
     400:	ea00000c 	b	438 <atoi+0x50>
     404:	e51b2008 	ldr	r2, [fp, #-8]
     408:	e1a03002 	mov	r3, r2
     40c:	e1a03103 	lsl	r3, r3, #2
     410:	e0833002 	add	r3, r3, r2
     414:	e1a03083 	lsl	r3, r3, #1
     418:	e1a01003 	mov	r1, r3
     41c:	e51b3010 	ldr	r3, [fp, #-16]
     420:	e2832001 	add	r2, r3, #1
     424:	e50b2010 	str	r2, [fp, #-16]
     428:	e5d33000 	ldrb	r3, [r3]
     42c:	e0813003 	add	r3, r1, r3
     430:	e2433030 	sub	r3, r3, #48	@ 0x30
     434:	e50b3008 	str	r3, [fp, #-8]
     438:	e51b3010 	ldr	r3, [fp, #-16]
     43c:	e5d33000 	ldrb	r3, [r3]
     440:	e353002f 	cmp	r3, #47	@ 0x2f
     444:	9a000003 	bls	458 <atoi+0x70>
     448:	e51b3010 	ldr	r3, [fp, #-16]
     44c:	e5d33000 	ldrb	r3, [r3]
     450:	e3530039 	cmp	r3, #57	@ 0x39
     454:	9affffea 	bls	404 <atoi+0x1c>
     458:	e51b3008 	ldr	r3, [fp, #-8]
     45c:	e1a00003 	mov	r0, r3
     460:	e28bd000 	add	sp, fp, #0
     464:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     468:	e12fff1e 	bx	lr

0000046c <memmove>:
     46c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     470:	e28db000 	add	fp, sp, #0
     474:	e24dd01c 	sub	sp, sp, #28
     478:	e50b0010 	str	r0, [fp, #-16]
     47c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     480:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     484:	e51b3010 	ldr	r3, [fp, #-16]
     488:	e50b3008 	str	r3, [fp, #-8]
     48c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     490:	e50b300c 	str	r3, [fp, #-12]
     494:	ea000007 	b	4b8 <memmove+0x4c>
     498:	e51b200c 	ldr	r2, [fp, #-12]
     49c:	e2823001 	add	r3, r2, #1
     4a0:	e50b300c 	str	r3, [fp, #-12]
     4a4:	e51b3008 	ldr	r3, [fp, #-8]
     4a8:	e2831001 	add	r1, r3, #1
     4ac:	e50b1008 	str	r1, [fp, #-8]
     4b0:	e5d22000 	ldrb	r2, [r2]
     4b4:	e5c32000 	strb	r2, [r3]
     4b8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     4bc:	e2432001 	sub	r2, r3, #1
     4c0:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     4c4:	e3530000 	cmp	r3, #0
     4c8:	cafffff2 	bgt	498 <memmove+0x2c>
     4cc:	e51b3010 	ldr	r3, [fp, #-16]
     4d0:	e1a00003 	mov	r0, r3
     4d4:	e28bd000 	add	sp, fp, #0
     4d8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     4dc:	e12fff1e 	bx	lr

000004e0 <strncmp>:
     4e0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4e4:	e28db000 	add	fp, sp, #0
     4e8:	e24dd014 	sub	sp, sp, #20
     4ec:	e50b0008 	str	r0, [fp, #-8]
     4f0:	e50b100c 	str	r1, [fp, #-12]
     4f4:	e50b2010 	str	r2, [fp, #-16]
     4f8:	ea000008 	b	520 <strncmp+0x40>
     4fc:	e51b3010 	ldr	r3, [fp, #-16]
     500:	e2433001 	sub	r3, r3, #1
     504:	e50b3010 	str	r3, [fp, #-16]
     508:	e51b3008 	ldr	r3, [fp, #-8]
     50c:	e2833001 	add	r3, r3, #1
     510:	e50b3008 	str	r3, [fp, #-8]
     514:	e51b300c 	ldr	r3, [fp, #-12]
     518:	e2833001 	add	r3, r3, #1
     51c:	e50b300c 	str	r3, [fp, #-12]
     520:	e51b3010 	ldr	r3, [fp, #-16]
     524:	e3530000 	cmp	r3, #0
     528:	0a000009 	beq	554 <strncmp+0x74>
     52c:	e51b3008 	ldr	r3, [fp, #-8]
     530:	e5d33000 	ldrb	r3, [r3]
     534:	e3530000 	cmp	r3, #0
     538:	0a000005 	beq	554 <strncmp+0x74>
     53c:	e51b3008 	ldr	r3, [fp, #-8]
     540:	e5d32000 	ldrb	r2, [r3]
     544:	e51b300c 	ldr	r3, [fp, #-12]
     548:	e5d33000 	ldrb	r3, [r3]
     54c:	e1520003 	cmp	r2, r3
     550:	0affffe9 	beq	4fc <strncmp+0x1c>
     554:	e51b3010 	ldr	r3, [fp, #-16]
     558:	e3530000 	cmp	r3, #0
     55c:	1a000001 	bne	568 <strncmp+0x88>
     560:	e3a03000 	mov	r3, #0
     564:	ea000005 	b	580 <strncmp+0xa0>
     568:	e51b3008 	ldr	r3, [fp, #-8]
     56c:	e5d33000 	ldrb	r3, [r3]
     570:	e1a02003 	mov	r2, r3
     574:	e51b300c 	ldr	r3, [fp, #-12]
     578:	e5d33000 	ldrb	r3, [r3]
     57c:	e0423003 	sub	r3, r2, r3
     580:	e1a00003 	mov	r0, r3
     584:	e28bd000 	add	sp, fp, #0
     588:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     58c:	e12fff1e 	bx	lr

00000590 <strchr>:
     590:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     594:	e28db000 	add	fp, sp, #0
     598:	e24dd00c 	sub	sp, sp, #12
     59c:	e50b0008 	str	r0, [fp, #-8]
     5a0:	e1a03001 	mov	r3, r1
     5a4:	e54b3009 	strb	r3, [fp, #-9]
     5a8:	ea000009 	b	5d4 <strchr+0x44>
     5ac:	e51b3008 	ldr	r3, [fp, #-8]
     5b0:	e5d33000 	ldrb	r3, [r3]
     5b4:	e55b2009 	ldrb	r2, [fp, #-9]
     5b8:	e1520003 	cmp	r2, r3
     5bc:	1a000001 	bne	5c8 <strchr+0x38>
     5c0:	e51b3008 	ldr	r3, [fp, #-8]
     5c4:	ea000007 	b	5e8 <strchr+0x58>
     5c8:	e51b3008 	ldr	r3, [fp, #-8]
     5cc:	e2833001 	add	r3, r3, #1
     5d0:	e50b3008 	str	r3, [fp, #-8]
     5d4:	e51b3008 	ldr	r3, [fp, #-8]
     5d8:	e5d33000 	ldrb	r3, [r3]
     5dc:	e3530000 	cmp	r3, #0
     5e0:	1afffff1 	bne	5ac <strchr+0x1c>
     5e4:	e3a03000 	mov	r3, #0
     5e8:	e1a00003 	mov	r0, r3
     5ec:	e28bd000 	add	sp, fp, #0
     5f0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     5f4:	e12fff1e 	bx	lr

000005f8 <fork>:
     5f8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     5fc:	e1a04003 	mov	r4, r3
     600:	e1a03002 	mov	r3, r2
     604:	e1a02001 	mov	r2, r1
     608:	e1a01000 	mov	r1, r0
     60c:	e3a00001 	mov	r0, #1
     610:	ef000000 	svc	0x00000000
     614:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     618:	e12fff1e 	bx	lr

0000061c <exit>:
     61c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     620:	e1a04003 	mov	r4, r3
     624:	e1a03002 	mov	r3, r2
     628:	e1a02001 	mov	r2, r1
     62c:	e1a01000 	mov	r1, r0
     630:	e3a00002 	mov	r0, #2
     634:	ef000000 	svc	0x00000000
     638:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     63c:	e12fff1e 	bx	lr

00000640 <wait>:
     640:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     644:	e1a04003 	mov	r4, r3
     648:	e1a03002 	mov	r3, r2
     64c:	e1a02001 	mov	r2, r1
     650:	e1a01000 	mov	r1, r0
     654:	e3a00003 	mov	r0, #3
     658:	ef000000 	svc	0x00000000
     65c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     660:	e12fff1e 	bx	lr

00000664 <pipe>:
     664:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     668:	e1a04003 	mov	r4, r3
     66c:	e1a03002 	mov	r3, r2
     670:	e1a02001 	mov	r2, r1
     674:	e1a01000 	mov	r1, r0
     678:	e3a00004 	mov	r0, #4
     67c:	ef000000 	svc	0x00000000
     680:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     684:	e12fff1e 	bx	lr

00000688 <read>:
     688:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     68c:	e1a04003 	mov	r4, r3
     690:	e1a03002 	mov	r3, r2
     694:	e1a02001 	mov	r2, r1
     698:	e1a01000 	mov	r1, r0
     69c:	e3a00005 	mov	r0, #5
     6a0:	ef000000 	svc	0x00000000
     6a4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6a8:	e12fff1e 	bx	lr

000006ac <write>:
     6ac:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6b0:	e1a04003 	mov	r4, r3
     6b4:	e1a03002 	mov	r3, r2
     6b8:	e1a02001 	mov	r2, r1
     6bc:	e1a01000 	mov	r1, r0
     6c0:	e3a00010 	mov	r0, #16
     6c4:	ef000000 	svc	0x00000000
     6c8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6cc:	e12fff1e 	bx	lr

000006d0 <close>:
     6d0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6d4:	e1a04003 	mov	r4, r3
     6d8:	e1a03002 	mov	r3, r2
     6dc:	e1a02001 	mov	r2, r1
     6e0:	e1a01000 	mov	r1, r0
     6e4:	e3a00015 	mov	r0, #21
     6e8:	ef000000 	svc	0x00000000
     6ec:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6f0:	e12fff1e 	bx	lr

000006f4 <kill>:
     6f4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6f8:	e1a04003 	mov	r4, r3
     6fc:	e1a03002 	mov	r3, r2
     700:	e1a02001 	mov	r2, r1
     704:	e1a01000 	mov	r1, r0
     708:	e3a00006 	mov	r0, #6
     70c:	ef000000 	svc	0x00000000
     710:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     714:	e12fff1e 	bx	lr

00000718 <exec>:
     718:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     71c:	e1a04003 	mov	r4, r3
     720:	e1a03002 	mov	r3, r2
     724:	e1a02001 	mov	r2, r1
     728:	e1a01000 	mov	r1, r0
     72c:	e3a00007 	mov	r0, #7
     730:	ef000000 	svc	0x00000000
     734:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     738:	e12fff1e 	bx	lr

0000073c <open>:
     73c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     740:	e1a04003 	mov	r4, r3
     744:	e1a03002 	mov	r3, r2
     748:	e1a02001 	mov	r2, r1
     74c:	e1a01000 	mov	r1, r0
     750:	e3a0000f 	mov	r0, #15
     754:	ef000000 	svc	0x00000000
     758:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     75c:	e12fff1e 	bx	lr

00000760 <mknod>:
     760:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     764:	e1a04003 	mov	r4, r3
     768:	e1a03002 	mov	r3, r2
     76c:	e1a02001 	mov	r2, r1
     770:	e1a01000 	mov	r1, r0
     774:	e3a00011 	mov	r0, #17
     778:	ef000000 	svc	0x00000000
     77c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     780:	e12fff1e 	bx	lr

00000784 <unlink>:
     784:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     788:	e1a04003 	mov	r4, r3
     78c:	e1a03002 	mov	r3, r2
     790:	e1a02001 	mov	r2, r1
     794:	e1a01000 	mov	r1, r0
     798:	e3a00012 	mov	r0, #18
     79c:	ef000000 	svc	0x00000000
     7a0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7a4:	e12fff1e 	bx	lr

000007a8 <fstat>:
     7a8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7ac:	e1a04003 	mov	r4, r3
     7b0:	e1a03002 	mov	r3, r2
     7b4:	e1a02001 	mov	r2, r1
     7b8:	e1a01000 	mov	r1, r0
     7bc:	e3a00008 	mov	r0, #8
     7c0:	ef000000 	svc	0x00000000
     7c4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7c8:	e12fff1e 	bx	lr

000007cc <link>:
     7cc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7d0:	e1a04003 	mov	r4, r3
     7d4:	e1a03002 	mov	r3, r2
     7d8:	e1a02001 	mov	r2, r1
     7dc:	e1a01000 	mov	r1, r0
     7e0:	e3a00013 	mov	r0, #19
     7e4:	ef000000 	svc	0x00000000
     7e8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7ec:	e12fff1e 	bx	lr

000007f0 <mkdir>:
     7f0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7f4:	e1a04003 	mov	r4, r3
     7f8:	e1a03002 	mov	r3, r2
     7fc:	e1a02001 	mov	r2, r1
     800:	e1a01000 	mov	r1, r0
     804:	e3a00014 	mov	r0, #20
     808:	ef000000 	svc	0x00000000
     80c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     810:	e12fff1e 	bx	lr

00000814 <chdir>:
     814:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     818:	e1a04003 	mov	r4, r3
     81c:	e1a03002 	mov	r3, r2
     820:	e1a02001 	mov	r2, r1
     824:	e1a01000 	mov	r1, r0
     828:	e3a00009 	mov	r0, #9
     82c:	ef000000 	svc	0x00000000
     830:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     834:	e12fff1e 	bx	lr

00000838 <dup>:
     838:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     83c:	e1a04003 	mov	r4, r3
     840:	e1a03002 	mov	r3, r2
     844:	e1a02001 	mov	r2, r1
     848:	e1a01000 	mov	r1, r0
     84c:	e3a0000a 	mov	r0, #10
     850:	ef000000 	svc	0x00000000
     854:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     858:	e12fff1e 	bx	lr

0000085c <getpid>:
     85c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     860:	e1a04003 	mov	r4, r3
     864:	e1a03002 	mov	r3, r2
     868:	e1a02001 	mov	r2, r1
     86c:	e1a01000 	mov	r1, r0
     870:	e3a0000b 	mov	r0, #11
     874:	ef000000 	svc	0x00000000
     878:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     87c:	e12fff1e 	bx	lr

00000880 <sbrk>:
     880:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     884:	e1a04003 	mov	r4, r3
     888:	e1a03002 	mov	r3, r2
     88c:	e1a02001 	mov	r2, r1
     890:	e1a01000 	mov	r1, r0
     894:	e3a0000c 	mov	r0, #12
     898:	ef000000 	svc	0x00000000
     89c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8a0:	e12fff1e 	bx	lr

000008a4 <sleep>:
     8a4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8a8:	e1a04003 	mov	r4, r3
     8ac:	e1a03002 	mov	r3, r2
     8b0:	e1a02001 	mov	r2, r1
     8b4:	e1a01000 	mov	r1, r0
     8b8:	e3a0000d 	mov	r0, #13
     8bc:	ef000000 	svc	0x00000000
     8c0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8c4:	e12fff1e 	bx	lr

000008c8 <uptime>:
     8c8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8cc:	e1a04003 	mov	r4, r3
     8d0:	e1a03002 	mov	r3, r2
     8d4:	e1a02001 	mov	r2, r1
     8d8:	e1a01000 	mov	r1, r0
     8dc:	e3a0000e 	mov	r0, #14
     8e0:	ef000000 	svc	0x00000000
     8e4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8e8:	e12fff1e 	bx	lr

000008ec <getprocinfo>:
     8ec:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8f0:	e1a04003 	mov	r4, r3
     8f4:	e1a03002 	mov	r3, r2
     8f8:	e1a02001 	mov	r2, r1
     8fc:	e1a01000 	mov	r1, r0
     900:	e3a00019 	mov	r0, #25
     904:	ef000000 	svc	0x00000000
     908:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     90c:	e12fff1e 	bx	lr

00000910 <settickets>:
     910:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     914:	e1a04003 	mov	r4, r3
     918:	e1a03002 	mov	r3, r2
     91c:	e1a02001 	mov	r2, r1
     920:	e1a01000 	mov	r1, r0
     924:	e3a00017 	mov	r0, #23
     928:	ef000000 	svc	0x00000000
     92c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     930:	e12fff1e 	bx	lr

00000934 <getpinfo>:
     934:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     938:	e1a04003 	mov	r4, r3
     93c:	e1a03002 	mov	r3, r2
     940:	e1a02001 	mov	r2, r1
     944:	e1a01000 	mov	r1, r0
     948:	e3a00016 	mov	r0, #22
     94c:	ef000000 	svc	0x00000000
     950:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     954:	e12fff1e 	bx	lr

00000958 <srand>:
     958:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     95c:	e1a04003 	mov	r4, r3
     960:	e1a03002 	mov	r3, r2
     964:	e1a02001 	mov	r2, r1
     968:	e1a01000 	mov	r1, r0
     96c:	e3a00018 	mov	r0, #24
     970:	ef000000 	svc	0x00000000
     974:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     978:	e12fff1e 	bx	lr

0000097c <putc>:
     97c:	e92d4800 	push	{fp, lr}
     980:	e28db004 	add	fp, sp, #4
     984:	e24dd008 	sub	sp, sp, #8
     988:	e50b0008 	str	r0, [fp, #-8]
     98c:	e1a03001 	mov	r3, r1
     990:	e54b3009 	strb	r3, [fp, #-9]
     994:	e24b3009 	sub	r3, fp, #9
     998:	e3a02001 	mov	r2, #1
     99c:	e1a01003 	mov	r1, r3
     9a0:	e51b0008 	ldr	r0, [fp, #-8]
     9a4:	ebffff40 	bl	6ac <write>
     9a8:	e1a00000 	nop			@ (mov r0, r0)
     9ac:	e24bd004 	sub	sp, fp, #4
     9b0:	e8bd8800 	pop	{fp, pc}

000009b4 <printint>:
     9b4:	e92d4800 	push	{fp, lr}
     9b8:	e28db004 	add	fp, sp, #4
     9bc:	e24dd030 	sub	sp, sp, #48	@ 0x30
     9c0:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     9c4:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     9c8:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     9cc:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     9d0:	e3a03000 	mov	r3, #0
     9d4:	e50b300c 	str	r3, [fp, #-12]
     9d8:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     9dc:	e3530000 	cmp	r3, #0
     9e0:	0a000008 	beq	a08 <printint+0x54>
     9e4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     9e8:	e3530000 	cmp	r3, #0
     9ec:	aa000005 	bge	a08 <printint+0x54>
     9f0:	e3a03001 	mov	r3, #1
     9f4:	e50b300c 	str	r3, [fp, #-12]
     9f8:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     9fc:	e2633000 	rsb	r3, r3, #0
     a00:	e50b3010 	str	r3, [fp, #-16]
     a04:	ea000001 	b	a10 <printint+0x5c>
     a08:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a0c:	e50b3010 	str	r3, [fp, #-16]
     a10:	e3a03000 	mov	r3, #0
     a14:	e50b3008 	str	r3, [fp, #-8]
     a18:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     a1c:	e51b3010 	ldr	r3, [fp, #-16]
     a20:	e1a01002 	mov	r1, r2
     a24:	e1a00003 	mov	r0, r3
     a28:	eb0001d5 	bl	1184 <__aeabi_uidivmod>
     a2c:	e1a03001 	mov	r3, r1
     a30:	e1a01003 	mov	r1, r3
     a34:	e51b3008 	ldr	r3, [fp, #-8]
     a38:	e2832001 	add	r2, r3, #1
     a3c:	e50b2008 	str	r2, [fp, #-8]
     a40:	e59f20a0 	ldr	r2, [pc, #160]	@ ae8 <printint+0x134>
     a44:	e7d22001 	ldrb	r2, [r2, r1]
     a48:	e2433004 	sub	r3, r3, #4
     a4c:	e083300b 	add	r3, r3, fp
     a50:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     a54:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     a58:	e1a01003 	mov	r1, r3
     a5c:	e51b0010 	ldr	r0, [fp, #-16]
     a60:	eb00018a 	bl	1090 <__udivsi3>
     a64:	e1a03000 	mov	r3, r0
     a68:	e50b3010 	str	r3, [fp, #-16]
     a6c:	e51b3010 	ldr	r3, [fp, #-16]
     a70:	e3530000 	cmp	r3, #0
     a74:	1affffe7 	bne	a18 <printint+0x64>
     a78:	e51b300c 	ldr	r3, [fp, #-12]
     a7c:	e3530000 	cmp	r3, #0
     a80:	0a00000e 	beq	ac0 <printint+0x10c>
     a84:	e51b3008 	ldr	r3, [fp, #-8]
     a88:	e2832001 	add	r2, r3, #1
     a8c:	e50b2008 	str	r2, [fp, #-8]
     a90:	e2433004 	sub	r3, r3, #4
     a94:	e083300b 	add	r3, r3, fp
     a98:	e3a0202d 	mov	r2, #45	@ 0x2d
     a9c:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     aa0:	ea000006 	b	ac0 <printint+0x10c>
     aa4:	e24b2020 	sub	r2, fp, #32
     aa8:	e51b3008 	ldr	r3, [fp, #-8]
     aac:	e0823003 	add	r3, r2, r3
     ab0:	e5d33000 	ldrb	r3, [r3]
     ab4:	e1a01003 	mov	r1, r3
     ab8:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     abc:	ebffffae 	bl	97c <putc>
     ac0:	e51b3008 	ldr	r3, [fp, #-8]
     ac4:	e2433001 	sub	r3, r3, #1
     ac8:	e50b3008 	str	r3, [fp, #-8]
     acc:	e51b3008 	ldr	r3, [fp, #-8]
     ad0:	e3530000 	cmp	r3, #0
     ad4:	aafffff2 	bge	aa4 <printint+0xf0>
     ad8:	e1a00000 	nop			@ (mov r0, r0)
     adc:	e1a00000 	nop			@ (mov r0, r0)
     ae0:	e24bd004 	sub	sp, fp, #4
     ae4:	e8bd8800 	pop	{fp, pc}
     ae8:	000011e0 	.word	0x000011e0

00000aec <printf>:
     aec:	e92d000e 	push	{r1, r2, r3}
     af0:	e92d4800 	push	{fp, lr}
     af4:	e28db004 	add	fp, sp, #4
     af8:	e24dd024 	sub	sp, sp, #36	@ 0x24
     afc:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     b00:	e3a03000 	mov	r3, #0
     b04:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     b08:	e28b3008 	add	r3, fp, #8
     b0c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b10:	e3a03000 	mov	r3, #0
     b14:	e50b3010 	str	r3, [fp, #-16]
     b18:	ea000074 	b	cf0 <printf+0x204>
     b1c:	e59b2004 	ldr	r2, [fp, #4]
     b20:	e51b3010 	ldr	r3, [fp, #-16]
     b24:	e0823003 	add	r3, r2, r3
     b28:	e5d33000 	ldrb	r3, [r3]
     b2c:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     b30:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     b34:	e3530000 	cmp	r3, #0
     b38:	1a00000b 	bne	b6c <printf+0x80>
     b3c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b40:	e3530025 	cmp	r3, #37	@ 0x25
     b44:	1a000002 	bne	b54 <printf+0x68>
     b48:	e3a03025 	mov	r3, #37	@ 0x25
     b4c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     b50:	ea000063 	b	ce4 <printf+0x1f8>
     b54:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b58:	e6ef3073 	uxtb	r3, r3
     b5c:	e1a01003 	mov	r1, r3
     b60:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b64:	ebffff84 	bl	97c <putc>
     b68:	ea00005d 	b	ce4 <printf+0x1f8>
     b6c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     b70:	e3530025 	cmp	r3, #37	@ 0x25
     b74:	1a00005a 	bne	ce4 <printf+0x1f8>
     b78:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     b7c:	e3530064 	cmp	r3, #100	@ 0x64
     b80:	1a00000a 	bne	bb0 <printf+0xc4>
     b84:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b88:	e5933000 	ldr	r3, [r3]
     b8c:	e1a01003 	mov	r1, r3
     b90:	e3a03001 	mov	r3, #1
     b94:	e3a0200a 	mov	r2, #10
     b98:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     b9c:	ebffff84 	bl	9b4 <printint>
     ba0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ba4:	e2833004 	add	r3, r3, #4
     ba8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     bac:	ea00004a 	b	cdc <printf+0x1f0>
     bb0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bb4:	e3530078 	cmp	r3, #120	@ 0x78
     bb8:	0a000002 	beq	bc8 <printf+0xdc>
     bbc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bc0:	e3530070 	cmp	r3, #112	@ 0x70
     bc4:	1a00000a 	bne	bf4 <printf+0x108>
     bc8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     bcc:	e5933000 	ldr	r3, [r3]
     bd0:	e1a01003 	mov	r1, r3
     bd4:	e3a03000 	mov	r3, #0
     bd8:	e3a02010 	mov	r2, #16
     bdc:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     be0:	ebffff73 	bl	9b4 <printint>
     be4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     be8:	e2833004 	add	r3, r3, #4
     bec:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     bf0:	ea000039 	b	cdc <printf+0x1f0>
     bf4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bf8:	e3530073 	cmp	r3, #115	@ 0x73
     bfc:	1a000018 	bne	c64 <printf+0x178>
     c00:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c04:	e5933000 	ldr	r3, [r3]
     c08:	e50b300c 	str	r3, [fp, #-12]
     c0c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c10:	e2833004 	add	r3, r3, #4
     c14:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c18:	e51b300c 	ldr	r3, [fp, #-12]
     c1c:	e3530000 	cmp	r3, #0
     c20:	1a00000a 	bne	c50 <printf+0x164>
     c24:	e59f30f4 	ldr	r3, [pc, #244]	@ d20 <printf+0x234>
     c28:	e50b300c 	str	r3, [fp, #-12]
     c2c:	ea000007 	b	c50 <printf+0x164>
     c30:	e51b300c 	ldr	r3, [fp, #-12]
     c34:	e5d33000 	ldrb	r3, [r3]
     c38:	e1a01003 	mov	r1, r3
     c3c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c40:	ebffff4d 	bl	97c <putc>
     c44:	e51b300c 	ldr	r3, [fp, #-12]
     c48:	e2833001 	add	r3, r3, #1
     c4c:	e50b300c 	str	r3, [fp, #-12]
     c50:	e51b300c 	ldr	r3, [fp, #-12]
     c54:	e5d33000 	ldrb	r3, [r3]
     c58:	e3530000 	cmp	r3, #0
     c5c:	1afffff3 	bne	c30 <printf+0x144>
     c60:	ea00001d 	b	cdc <printf+0x1f0>
     c64:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c68:	e3530063 	cmp	r3, #99	@ 0x63
     c6c:	1a000009 	bne	c98 <printf+0x1ac>
     c70:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c74:	e5933000 	ldr	r3, [r3]
     c78:	e6ef3073 	uxtb	r3, r3
     c7c:	e1a01003 	mov	r1, r3
     c80:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c84:	ebffff3c 	bl	97c <putc>
     c88:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c8c:	e2833004 	add	r3, r3, #4
     c90:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c94:	ea000010 	b	cdc <printf+0x1f0>
     c98:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c9c:	e3530025 	cmp	r3, #37	@ 0x25
     ca0:	1a000005 	bne	cbc <printf+0x1d0>
     ca4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ca8:	e6ef3073 	uxtb	r3, r3
     cac:	e1a01003 	mov	r1, r3
     cb0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cb4:	ebffff30 	bl	97c <putc>
     cb8:	ea000007 	b	cdc <printf+0x1f0>
     cbc:	e3a01025 	mov	r1, #37	@ 0x25
     cc0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cc4:	ebffff2c 	bl	97c <putc>
     cc8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ccc:	e6ef3073 	uxtb	r3, r3
     cd0:	e1a01003 	mov	r1, r3
     cd4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cd8:	ebffff27 	bl	97c <putc>
     cdc:	e3a03000 	mov	r3, #0
     ce0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     ce4:	e51b3010 	ldr	r3, [fp, #-16]
     ce8:	e2833001 	add	r3, r3, #1
     cec:	e50b3010 	str	r3, [fp, #-16]
     cf0:	e59b2004 	ldr	r2, [fp, #4]
     cf4:	e51b3010 	ldr	r3, [fp, #-16]
     cf8:	e0823003 	add	r3, r2, r3
     cfc:	e5d33000 	ldrb	r3, [r3]
     d00:	e3530000 	cmp	r3, #0
     d04:	1affff84 	bne	b1c <printf+0x30>
     d08:	e1a00000 	nop			@ (mov r0, r0)
     d0c:	e1a00000 	nop			@ (mov r0, r0)
     d10:	e24bd004 	sub	sp, fp, #4
     d14:	e8bd4800 	pop	{fp, lr}
     d18:	e28dd00c 	add	sp, sp, #12
     d1c:	e12fff1e 	bx	lr
     d20:	000011d8 	.word	0x000011d8

00000d24 <free>:
     d24:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     d28:	e28db000 	add	fp, sp, #0
     d2c:	e24dd014 	sub	sp, sp, #20
     d30:	e50b0010 	str	r0, [fp, #-16]
     d34:	e51b3010 	ldr	r3, [fp, #-16]
     d38:	e2433008 	sub	r3, r3, #8
     d3c:	e50b300c 	str	r3, [fp, #-12]
     d40:	e59f3154 	ldr	r3, [pc, #340]	@ e9c <free+0x178>
     d44:	e5933000 	ldr	r3, [r3]
     d48:	e50b3008 	str	r3, [fp, #-8]
     d4c:	ea000010 	b	d94 <free+0x70>
     d50:	e51b3008 	ldr	r3, [fp, #-8]
     d54:	e5933000 	ldr	r3, [r3]
     d58:	e51b2008 	ldr	r2, [fp, #-8]
     d5c:	e1520003 	cmp	r2, r3
     d60:	3a000008 	bcc	d88 <free+0x64>
     d64:	e51b200c 	ldr	r2, [fp, #-12]
     d68:	e51b3008 	ldr	r3, [fp, #-8]
     d6c:	e1520003 	cmp	r2, r3
     d70:	8a000010 	bhi	db8 <free+0x94>
     d74:	e51b3008 	ldr	r3, [fp, #-8]
     d78:	e5933000 	ldr	r3, [r3]
     d7c:	e51b200c 	ldr	r2, [fp, #-12]
     d80:	e1520003 	cmp	r2, r3
     d84:	3a00000b 	bcc	db8 <free+0x94>
     d88:	e51b3008 	ldr	r3, [fp, #-8]
     d8c:	e5933000 	ldr	r3, [r3]
     d90:	e50b3008 	str	r3, [fp, #-8]
     d94:	e51b200c 	ldr	r2, [fp, #-12]
     d98:	e51b3008 	ldr	r3, [fp, #-8]
     d9c:	e1520003 	cmp	r2, r3
     da0:	9affffea 	bls	d50 <free+0x2c>
     da4:	e51b3008 	ldr	r3, [fp, #-8]
     da8:	e5933000 	ldr	r3, [r3]
     dac:	e51b200c 	ldr	r2, [fp, #-12]
     db0:	e1520003 	cmp	r2, r3
     db4:	2affffe5 	bcs	d50 <free+0x2c>
     db8:	e51b300c 	ldr	r3, [fp, #-12]
     dbc:	e5933004 	ldr	r3, [r3, #4]
     dc0:	e1a03183 	lsl	r3, r3, #3
     dc4:	e51b200c 	ldr	r2, [fp, #-12]
     dc8:	e0822003 	add	r2, r2, r3
     dcc:	e51b3008 	ldr	r3, [fp, #-8]
     dd0:	e5933000 	ldr	r3, [r3]
     dd4:	e1520003 	cmp	r2, r3
     dd8:	1a00000d 	bne	e14 <free+0xf0>
     ddc:	e51b300c 	ldr	r3, [fp, #-12]
     de0:	e5932004 	ldr	r2, [r3, #4]
     de4:	e51b3008 	ldr	r3, [fp, #-8]
     de8:	e5933000 	ldr	r3, [r3]
     dec:	e5933004 	ldr	r3, [r3, #4]
     df0:	e0822003 	add	r2, r2, r3
     df4:	e51b300c 	ldr	r3, [fp, #-12]
     df8:	e5832004 	str	r2, [r3, #4]
     dfc:	e51b3008 	ldr	r3, [fp, #-8]
     e00:	e5933000 	ldr	r3, [r3]
     e04:	e5932000 	ldr	r2, [r3]
     e08:	e51b300c 	ldr	r3, [fp, #-12]
     e0c:	e5832000 	str	r2, [r3]
     e10:	ea000003 	b	e24 <free+0x100>
     e14:	e51b3008 	ldr	r3, [fp, #-8]
     e18:	e5932000 	ldr	r2, [r3]
     e1c:	e51b300c 	ldr	r3, [fp, #-12]
     e20:	e5832000 	str	r2, [r3]
     e24:	e51b3008 	ldr	r3, [fp, #-8]
     e28:	e5933004 	ldr	r3, [r3, #4]
     e2c:	e1a03183 	lsl	r3, r3, #3
     e30:	e51b2008 	ldr	r2, [fp, #-8]
     e34:	e0823003 	add	r3, r2, r3
     e38:	e51b200c 	ldr	r2, [fp, #-12]
     e3c:	e1520003 	cmp	r2, r3
     e40:	1a00000b 	bne	e74 <free+0x150>
     e44:	e51b3008 	ldr	r3, [fp, #-8]
     e48:	e5932004 	ldr	r2, [r3, #4]
     e4c:	e51b300c 	ldr	r3, [fp, #-12]
     e50:	e5933004 	ldr	r3, [r3, #4]
     e54:	e0822003 	add	r2, r2, r3
     e58:	e51b3008 	ldr	r3, [fp, #-8]
     e5c:	e5832004 	str	r2, [r3, #4]
     e60:	e51b300c 	ldr	r3, [fp, #-12]
     e64:	e5932000 	ldr	r2, [r3]
     e68:	e51b3008 	ldr	r3, [fp, #-8]
     e6c:	e5832000 	str	r2, [r3]
     e70:	ea000002 	b	e80 <free+0x15c>
     e74:	e51b3008 	ldr	r3, [fp, #-8]
     e78:	e51b200c 	ldr	r2, [fp, #-12]
     e7c:	e5832000 	str	r2, [r3]
     e80:	e59f2014 	ldr	r2, [pc, #20]	@ e9c <free+0x178>
     e84:	e51b3008 	ldr	r3, [fp, #-8]
     e88:	e5823000 	str	r3, [r2]
     e8c:	e1a00000 	nop			@ (mov r0, r0)
     e90:	e28bd000 	add	sp, fp, #0
     e94:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     e98:	e12fff1e 	bx	lr
     e9c:	000011fc 	.word	0x000011fc

00000ea0 <morecore>:
     ea0:	e92d4800 	push	{fp, lr}
     ea4:	e28db004 	add	fp, sp, #4
     ea8:	e24dd010 	sub	sp, sp, #16
     eac:	e50b0010 	str	r0, [fp, #-16]
     eb0:	e51b3010 	ldr	r3, [fp, #-16]
     eb4:	e3530a01 	cmp	r3, #4096	@ 0x1000
     eb8:	2a000001 	bcs	ec4 <morecore+0x24>
     ebc:	e3a03a01 	mov	r3, #4096	@ 0x1000
     ec0:	e50b3010 	str	r3, [fp, #-16]
     ec4:	e51b3010 	ldr	r3, [fp, #-16]
     ec8:	e1a03183 	lsl	r3, r3, #3
     ecc:	e1a00003 	mov	r0, r3
     ed0:	ebfffe6a 	bl	880 <sbrk>
     ed4:	e50b0008 	str	r0, [fp, #-8]
     ed8:	e51b3008 	ldr	r3, [fp, #-8]
     edc:	e3730001 	cmn	r3, #1
     ee0:	1a000001 	bne	eec <morecore+0x4c>
     ee4:	e3a03000 	mov	r3, #0
     ee8:	ea00000a 	b	f18 <morecore+0x78>
     eec:	e51b3008 	ldr	r3, [fp, #-8]
     ef0:	e50b300c 	str	r3, [fp, #-12]
     ef4:	e51b300c 	ldr	r3, [fp, #-12]
     ef8:	e51b2010 	ldr	r2, [fp, #-16]
     efc:	e5832004 	str	r2, [r3, #4]
     f00:	e51b300c 	ldr	r3, [fp, #-12]
     f04:	e2833008 	add	r3, r3, #8
     f08:	e1a00003 	mov	r0, r3
     f0c:	ebffff84 	bl	d24 <free>
     f10:	e59f300c 	ldr	r3, [pc, #12]	@ f24 <morecore+0x84>
     f14:	e5933000 	ldr	r3, [r3]
     f18:	e1a00003 	mov	r0, r3
     f1c:	e24bd004 	sub	sp, fp, #4
     f20:	e8bd8800 	pop	{fp, pc}
     f24:	000011fc 	.word	0x000011fc

00000f28 <malloc>:
     f28:	e92d4800 	push	{fp, lr}
     f2c:	e28db004 	add	fp, sp, #4
     f30:	e24dd018 	sub	sp, sp, #24
     f34:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     f38:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f3c:	e2833007 	add	r3, r3, #7
     f40:	e1a031a3 	lsr	r3, r3, #3
     f44:	e2833001 	add	r3, r3, #1
     f48:	e50b3010 	str	r3, [fp, #-16]
     f4c:	e59f3134 	ldr	r3, [pc, #308]	@ 1088 <malloc+0x160>
     f50:	e5933000 	ldr	r3, [r3]
     f54:	e50b300c 	str	r3, [fp, #-12]
     f58:	e51b300c 	ldr	r3, [fp, #-12]
     f5c:	e3530000 	cmp	r3, #0
     f60:	1a00000b 	bne	f94 <malloc+0x6c>
     f64:	e59f3120 	ldr	r3, [pc, #288]	@ 108c <malloc+0x164>
     f68:	e50b300c 	str	r3, [fp, #-12]
     f6c:	e59f2114 	ldr	r2, [pc, #276]	@ 1088 <malloc+0x160>
     f70:	e51b300c 	ldr	r3, [fp, #-12]
     f74:	e5823000 	str	r3, [r2]
     f78:	e59f3108 	ldr	r3, [pc, #264]	@ 1088 <malloc+0x160>
     f7c:	e5933000 	ldr	r3, [r3]
     f80:	e59f2104 	ldr	r2, [pc, #260]	@ 108c <malloc+0x164>
     f84:	e5823000 	str	r3, [r2]
     f88:	e59f30fc 	ldr	r3, [pc, #252]	@ 108c <malloc+0x164>
     f8c:	e3a02000 	mov	r2, #0
     f90:	e5832004 	str	r2, [r3, #4]
     f94:	e51b300c 	ldr	r3, [fp, #-12]
     f98:	e5933000 	ldr	r3, [r3]
     f9c:	e50b3008 	str	r3, [fp, #-8]
     fa0:	e51b3008 	ldr	r3, [fp, #-8]
     fa4:	e5933004 	ldr	r3, [r3, #4]
     fa8:	e51b2010 	ldr	r2, [fp, #-16]
     fac:	e1520003 	cmp	r2, r3
     fb0:	8a00001e 	bhi	1030 <malloc+0x108>
     fb4:	e51b3008 	ldr	r3, [fp, #-8]
     fb8:	e5933004 	ldr	r3, [r3, #4]
     fbc:	e51b2010 	ldr	r2, [fp, #-16]
     fc0:	e1520003 	cmp	r2, r3
     fc4:	1a000004 	bne	fdc <malloc+0xb4>
     fc8:	e51b3008 	ldr	r3, [fp, #-8]
     fcc:	e5932000 	ldr	r2, [r3]
     fd0:	e51b300c 	ldr	r3, [fp, #-12]
     fd4:	e5832000 	str	r2, [r3]
     fd8:	ea00000e 	b	1018 <malloc+0xf0>
     fdc:	e51b3008 	ldr	r3, [fp, #-8]
     fe0:	e5932004 	ldr	r2, [r3, #4]
     fe4:	e51b3010 	ldr	r3, [fp, #-16]
     fe8:	e0422003 	sub	r2, r2, r3
     fec:	e51b3008 	ldr	r3, [fp, #-8]
     ff0:	e5832004 	str	r2, [r3, #4]
     ff4:	e51b3008 	ldr	r3, [fp, #-8]
     ff8:	e5933004 	ldr	r3, [r3, #4]
     ffc:	e1a03183 	lsl	r3, r3, #3
    1000:	e51b2008 	ldr	r2, [fp, #-8]
    1004:	e0823003 	add	r3, r2, r3
    1008:	e50b3008 	str	r3, [fp, #-8]
    100c:	e51b3008 	ldr	r3, [fp, #-8]
    1010:	e51b2010 	ldr	r2, [fp, #-16]
    1014:	e5832004 	str	r2, [r3, #4]
    1018:	e59f2068 	ldr	r2, [pc, #104]	@ 1088 <malloc+0x160>
    101c:	e51b300c 	ldr	r3, [fp, #-12]
    1020:	e5823000 	str	r3, [r2]
    1024:	e51b3008 	ldr	r3, [fp, #-8]
    1028:	e2833008 	add	r3, r3, #8
    102c:	ea000012 	b	107c <malloc+0x154>
    1030:	e59f3050 	ldr	r3, [pc, #80]	@ 1088 <malloc+0x160>
    1034:	e5933000 	ldr	r3, [r3]
    1038:	e51b2008 	ldr	r2, [fp, #-8]
    103c:	e1520003 	cmp	r2, r3
    1040:	1a000007 	bne	1064 <malloc+0x13c>
    1044:	e51b0010 	ldr	r0, [fp, #-16]
    1048:	ebffff94 	bl	ea0 <morecore>
    104c:	e50b0008 	str	r0, [fp, #-8]
    1050:	e51b3008 	ldr	r3, [fp, #-8]
    1054:	e3530000 	cmp	r3, #0
    1058:	1a000001 	bne	1064 <malloc+0x13c>
    105c:	e3a03000 	mov	r3, #0
    1060:	ea000005 	b	107c <malloc+0x154>
    1064:	e51b3008 	ldr	r3, [fp, #-8]
    1068:	e50b300c 	str	r3, [fp, #-12]
    106c:	e51b3008 	ldr	r3, [fp, #-8]
    1070:	e5933000 	ldr	r3, [r3]
    1074:	e50b3008 	str	r3, [fp, #-8]
    1078:	eaffffc8 	b	fa0 <malloc+0x78>
    107c:	e1a00003 	mov	r0, r3
    1080:	e24bd004 	sub	sp, fp, #4
    1084:	e8bd8800 	pop	{fp, pc}
    1088:	000011fc 	.word	0x000011fc
    108c:	000011f4 	.word	0x000011f4

00001090 <__udivsi3>:
    1090:	e2512001 	subs	r2, r1, #1
    1094:	012fff1e 	bxeq	lr
    1098:	3a000036 	bcc	1178 <__udivsi3+0xe8>
    109c:	e1500001 	cmp	r0, r1
    10a0:	9a000022 	bls	1130 <__udivsi3+0xa0>
    10a4:	e1110002 	tst	r1, r2
    10a8:	0a000023 	beq	113c <__udivsi3+0xac>
    10ac:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    10b0:	01a01181 	lsleq	r1, r1, #3
    10b4:	03a03008 	moveq	r3, #8
    10b8:	13a03001 	movne	r3, #1
    10bc:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    10c0:	31510000 	cmpcc	r1, r0
    10c4:	31a01201 	lslcc	r1, r1, #4
    10c8:	31a03203 	lslcc	r3, r3, #4
    10cc:	3afffffa 	bcc	10bc <__udivsi3+0x2c>
    10d0:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    10d4:	31510000 	cmpcc	r1, r0
    10d8:	31a01081 	lslcc	r1, r1, #1
    10dc:	31a03083 	lslcc	r3, r3, #1
    10e0:	3afffffa 	bcc	10d0 <__udivsi3+0x40>
    10e4:	e3a02000 	mov	r2, #0
    10e8:	e1500001 	cmp	r0, r1
    10ec:	20400001 	subcs	r0, r0, r1
    10f0:	21822003 	orrcs	r2, r2, r3
    10f4:	e15000a1 	cmp	r0, r1, lsr #1
    10f8:	204000a1 	subcs	r0, r0, r1, lsr #1
    10fc:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1100:	e1500121 	cmp	r0, r1, lsr #2
    1104:	20400121 	subcs	r0, r0, r1, lsr #2
    1108:	21822123 	orrcs	r2, r2, r3, lsr #2
    110c:	e15001a1 	cmp	r0, r1, lsr #3
    1110:	204001a1 	subcs	r0, r0, r1, lsr #3
    1114:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1118:	e3500000 	cmp	r0, #0
    111c:	11b03223 	lsrsne	r3, r3, #4
    1120:	11a01221 	lsrne	r1, r1, #4
    1124:	1affffef 	bne	10e8 <__udivsi3+0x58>
    1128:	e1a00002 	mov	r0, r2
    112c:	e12fff1e 	bx	lr
    1130:	03a00001 	moveq	r0, #1
    1134:	13a00000 	movne	r0, #0
    1138:	e12fff1e 	bx	lr
    113c:	e3510801 	cmp	r1, #65536	@ 0x10000
    1140:	21a01821 	lsrcs	r1, r1, #16
    1144:	23a02010 	movcs	r2, #16
    1148:	33a02000 	movcc	r2, #0
    114c:	e3510c01 	cmp	r1, #256	@ 0x100
    1150:	21a01421 	lsrcs	r1, r1, #8
    1154:	22822008 	addcs	r2, r2, #8
    1158:	e3510010 	cmp	r1, #16
    115c:	21a01221 	lsrcs	r1, r1, #4
    1160:	22822004 	addcs	r2, r2, #4
    1164:	e3510004 	cmp	r1, #4
    1168:	82822003 	addhi	r2, r2, #3
    116c:	908220a1 	addls	r2, r2, r1, lsr #1
    1170:	e1a00230 	lsr	r0, r0, r2
    1174:	e12fff1e 	bx	lr
    1178:	e3500000 	cmp	r0, #0
    117c:	13e00000 	mvnne	r0, #0
    1180:	ea000007 	b	11a4 <__aeabi_idiv0>

00001184 <__aeabi_uidivmod>:
    1184:	e3510000 	cmp	r1, #0
    1188:	0afffffa 	beq	1178 <__udivsi3+0xe8>
    118c:	e92d4003 	push	{r0, r1, lr}
    1190:	ebffffbe 	bl	1090 <__udivsi3>
    1194:	e8bd4006 	pop	{r1, r2, lr}
    1198:	e0030092 	mul	r3, r2, r0
    119c:	e0411003 	sub	r1, r1, r3
    11a0:	e12fff1e 	bx	lr

000011a4 <__aeabi_idiv0>:
    11a4:	e12fff1e 	bx	lr
