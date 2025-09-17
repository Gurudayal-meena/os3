
_stressfs:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dde22 	sub	sp, sp, #544	@ 0x220
       c:	e50b0220 	str	r0, [fp, #-544]	@ 0xfffffde0
      10:	e50b1224 	str	r1, [fp, #-548]	@ 0xfffffddc
      14:	e59f214c 	ldr	r2, [pc, #332]	@ 168 <main+0x168>
      18:	e24b3018 	sub	r3, fp, #24
      1c:	e8920007 	ldm	r2, {r0, r1, r2}
      20:	e8a30003 	stmia	r3!, {r0, r1}
      24:	e1c320b0 	strh	r2, [r3]
      28:	e59f113c 	ldr	r1, [pc, #316]	@ 16c <main+0x16c>
      2c:	e3a00001 	mov	r0, #1
      30:	eb0002f0 	bl	bf8 <printf>
      34:	e24b3f86 	sub	r3, fp, #536	@ 0x218
      38:	e3a02c02 	mov	r2, #512	@ 0x200
      3c:	e3a01061 	mov	r1, #97	@ 0x61
      40:	e1a00003 	mov	r0, r3
      44:	eb000099 	bl	2b0 <memset>
      48:	e3a03000 	mov	r3, #0
      4c:	e50b3008 	str	r3, [fp, #-8]
      50:	ea000006 	b	70 <main+0x70>
      54:	eb0001aa 	bl	704 <fork>
      58:	e1a03000 	mov	r3, r0
      5c:	e3530000 	cmp	r3, #0
      60:	ca000006 	bgt	80 <main+0x80>
      64:	e51b3008 	ldr	r3, [fp, #-8]
      68:	e2833001 	add	r3, r3, #1
      6c:	e50b3008 	str	r3, [fp, #-8]
      70:	e51b3008 	ldr	r3, [fp, #-8]
      74:	e3530003 	cmp	r3, #3
      78:	dafffff5 	ble	54 <main+0x54>
      7c:	ea000000 	b	84 <main+0x84>
      80:	e1a00000 	nop			@ (mov r0, r0)
      84:	e51b2008 	ldr	r2, [fp, #-8]
      88:	e59f10e0 	ldr	r1, [pc, #224]	@ 170 <main+0x170>
      8c:	e3a00001 	mov	r0, #1
      90:	eb0002d8 	bl	bf8 <printf>
      94:	e55b2010 	ldrb	r2, [fp, #-16]
      98:	e51b3008 	ldr	r3, [fp, #-8]
      9c:	e6ef3073 	uxtb	r3, r3
      a0:	e0823003 	add	r3, r2, r3
      a4:	e6ef3073 	uxtb	r3, r3
      a8:	e54b3010 	strb	r3, [fp, #-16]
      ac:	e24b3018 	sub	r3, fp, #24
      b0:	e59f10bc 	ldr	r1, [pc, #188]	@ 174 <main+0x174>
      b4:	e1a00003 	mov	r0, r3
      b8:	eb0001e2 	bl	848 <open>
      bc:	e50b000c 	str	r0, [fp, #-12]
      c0:	e3a03000 	mov	r3, #0
      c4:	e50b3008 	str	r3, [fp, #-8]
      c8:	ea000007 	b	ec <main+0xec>
      cc:	e24b3f86 	sub	r3, fp, #536	@ 0x218
      d0:	e3a02c02 	mov	r2, #512	@ 0x200
      d4:	e1a01003 	mov	r1, r3
      d8:	e51b000c 	ldr	r0, [fp, #-12]
      dc:	eb0001b5 	bl	7b8 <write>
      e0:	e51b3008 	ldr	r3, [fp, #-8]
      e4:	e2833001 	add	r3, r3, #1
      e8:	e50b3008 	str	r3, [fp, #-8]
      ec:	e51b3008 	ldr	r3, [fp, #-8]
      f0:	e3530013 	cmp	r3, #19
      f4:	dafffff4 	ble	cc <main+0xcc>
      f8:	e51b000c 	ldr	r0, [fp, #-12]
      fc:	eb0001b6 	bl	7dc <close>
     100:	e59f1070 	ldr	r1, [pc, #112]	@ 178 <main+0x178>
     104:	e3a00001 	mov	r0, #1
     108:	eb0002ba 	bl	bf8 <printf>
     10c:	e24b3018 	sub	r3, fp, #24
     110:	e3a01000 	mov	r1, #0
     114:	e1a00003 	mov	r0, r3
     118:	eb0001ca 	bl	848 <open>
     11c:	e50b000c 	str	r0, [fp, #-12]
     120:	e3a03000 	mov	r3, #0
     124:	e50b3008 	str	r3, [fp, #-8]
     128:	ea000007 	b	14c <main+0x14c>
     12c:	e24b3f86 	sub	r3, fp, #536	@ 0x218
     130:	e3a02c02 	mov	r2, #512	@ 0x200
     134:	e1a01003 	mov	r1, r3
     138:	e51b000c 	ldr	r0, [fp, #-12]
     13c:	eb000194 	bl	794 <read>
     140:	e51b3008 	ldr	r3, [fp, #-8]
     144:	e2833001 	add	r3, r3, #1
     148:	e50b3008 	str	r3, [fp, #-8]
     14c:	e51b3008 	ldr	r3, [fp, #-8]
     150:	e3530013 	cmp	r3, #19
     154:	dafffff4 	ble	12c <main+0x12c>
     158:	e51b000c 	ldr	r0, [fp, #-12]
     15c:	eb00019e 	bl	7dc <close>
     160:	eb000179 	bl	74c <wait>
     164:	eb00016f 	bl	728 <exit>
     168:	000012dc 	.word	0x000012dc
     16c:	000012b4 	.word	0x000012b4
     170:	000012c8 	.word	0x000012c8
     174:	00000202 	.word	0x00000202
     178:	000012d4 	.word	0x000012d4

0000017c <strcpy>:
     17c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     180:	e28db000 	add	fp, sp, #0
     184:	e24dd014 	sub	sp, sp, #20
     188:	e50b0010 	str	r0, [fp, #-16]
     18c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     190:	e51b3010 	ldr	r3, [fp, #-16]
     194:	e50b3008 	str	r3, [fp, #-8]
     198:	e1a00000 	nop			@ (mov r0, r0)
     19c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     1a0:	e2823001 	add	r3, r2, #1
     1a4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     1a8:	e51b3010 	ldr	r3, [fp, #-16]
     1ac:	e2831001 	add	r1, r3, #1
     1b0:	e50b1010 	str	r1, [fp, #-16]
     1b4:	e5d22000 	ldrb	r2, [r2]
     1b8:	e5c32000 	strb	r2, [r3]
     1bc:	e5d33000 	ldrb	r3, [r3]
     1c0:	e3530000 	cmp	r3, #0
     1c4:	1afffff4 	bne	19c <strcpy+0x20>
     1c8:	e51b3008 	ldr	r3, [fp, #-8]
     1cc:	e1a00003 	mov	r0, r3
     1d0:	e28bd000 	add	sp, fp, #0
     1d4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     1d8:	e12fff1e 	bx	lr

000001dc <strcmp>:
     1dc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     1e0:	e28db000 	add	fp, sp, #0
     1e4:	e24dd00c 	sub	sp, sp, #12
     1e8:	e50b0008 	str	r0, [fp, #-8]
     1ec:	e50b100c 	str	r1, [fp, #-12]
     1f0:	ea000005 	b	20c <strcmp+0x30>
     1f4:	e51b3008 	ldr	r3, [fp, #-8]
     1f8:	e2833001 	add	r3, r3, #1
     1fc:	e50b3008 	str	r3, [fp, #-8]
     200:	e51b300c 	ldr	r3, [fp, #-12]
     204:	e2833001 	add	r3, r3, #1
     208:	e50b300c 	str	r3, [fp, #-12]
     20c:	e51b3008 	ldr	r3, [fp, #-8]
     210:	e5d33000 	ldrb	r3, [r3]
     214:	e3530000 	cmp	r3, #0
     218:	0a000005 	beq	234 <strcmp+0x58>
     21c:	e51b3008 	ldr	r3, [fp, #-8]
     220:	e5d32000 	ldrb	r2, [r3]
     224:	e51b300c 	ldr	r3, [fp, #-12]
     228:	e5d33000 	ldrb	r3, [r3]
     22c:	e1520003 	cmp	r2, r3
     230:	0affffef 	beq	1f4 <strcmp+0x18>
     234:	e51b3008 	ldr	r3, [fp, #-8]
     238:	e5d33000 	ldrb	r3, [r3]
     23c:	e1a02003 	mov	r2, r3
     240:	e51b300c 	ldr	r3, [fp, #-12]
     244:	e5d33000 	ldrb	r3, [r3]
     248:	e0423003 	sub	r3, r2, r3
     24c:	e1a00003 	mov	r0, r3
     250:	e28bd000 	add	sp, fp, #0
     254:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     258:	e12fff1e 	bx	lr

0000025c <strlen>:
     25c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     260:	e28db000 	add	fp, sp, #0
     264:	e24dd014 	sub	sp, sp, #20
     268:	e50b0010 	str	r0, [fp, #-16]
     26c:	e3a03000 	mov	r3, #0
     270:	e50b3008 	str	r3, [fp, #-8]
     274:	ea000002 	b	284 <strlen+0x28>
     278:	e51b3008 	ldr	r3, [fp, #-8]
     27c:	e2833001 	add	r3, r3, #1
     280:	e50b3008 	str	r3, [fp, #-8]
     284:	e51b3008 	ldr	r3, [fp, #-8]
     288:	e51b2010 	ldr	r2, [fp, #-16]
     28c:	e0823003 	add	r3, r2, r3
     290:	e5d33000 	ldrb	r3, [r3]
     294:	e3530000 	cmp	r3, #0
     298:	1afffff6 	bne	278 <strlen+0x1c>
     29c:	e51b3008 	ldr	r3, [fp, #-8]
     2a0:	e1a00003 	mov	r0, r3
     2a4:	e28bd000 	add	sp, fp, #0
     2a8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     2ac:	e12fff1e 	bx	lr

000002b0 <memset>:
     2b0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     2b4:	e28db000 	add	fp, sp, #0
     2b8:	e24dd024 	sub	sp, sp, #36	@ 0x24
     2bc:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     2c0:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     2c4:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     2c8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     2cc:	e50b3008 	str	r3, [fp, #-8]
     2d0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     2d4:	e54b300d 	strb	r3, [fp, #-13]
     2d8:	e55b200d 	ldrb	r2, [fp, #-13]
     2dc:	e1a03002 	mov	r3, r2
     2e0:	e1a03403 	lsl	r3, r3, #8
     2e4:	e0833002 	add	r3, r3, r2
     2e8:	e1a03803 	lsl	r3, r3, #16
     2ec:	e1a02003 	mov	r2, r3
     2f0:	e55b300d 	ldrb	r3, [fp, #-13]
     2f4:	e1a03403 	lsl	r3, r3, #8
     2f8:	e1822003 	orr	r2, r2, r3
     2fc:	e55b300d 	ldrb	r3, [fp, #-13]
     300:	e1823003 	orr	r3, r2, r3
     304:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     308:	ea000008 	b	330 <memset+0x80>
     30c:	e51b3008 	ldr	r3, [fp, #-8]
     310:	e55b200d 	ldrb	r2, [fp, #-13]
     314:	e5c32000 	strb	r2, [r3]
     318:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     31c:	e2433001 	sub	r3, r3, #1
     320:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     324:	e51b3008 	ldr	r3, [fp, #-8]
     328:	e2833001 	add	r3, r3, #1
     32c:	e50b3008 	str	r3, [fp, #-8]
     330:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     334:	e3530000 	cmp	r3, #0
     338:	0a000003 	beq	34c <memset+0x9c>
     33c:	e51b3008 	ldr	r3, [fp, #-8]
     340:	e2033003 	and	r3, r3, #3
     344:	e3530000 	cmp	r3, #0
     348:	1affffef 	bne	30c <memset+0x5c>
     34c:	e51b3008 	ldr	r3, [fp, #-8]
     350:	e50b300c 	str	r3, [fp, #-12]
     354:	ea000008 	b	37c <memset+0xcc>
     358:	e51b300c 	ldr	r3, [fp, #-12]
     35c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     360:	e5832000 	str	r2, [r3]
     364:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     368:	e2433004 	sub	r3, r3, #4
     36c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     370:	e51b300c 	ldr	r3, [fp, #-12]
     374:	e2833004 	add	r3, r3, #4
     378:	e50b300c 	str	r3, [fp, #-12]
     37c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     380:	e3530003 	cmp	r3, #3
     384:	8afffff3 	bhi	358 <memset+0xa8>
     388:	e51b300c 	ldr	r3, [fp, #-12]
     38c:	e50b3008 	str	r3, [fp, #-8]
     390:	ea000008 	b	3b8 <memset+0x108>
     394:	e51b3008 	ldr	r3, [fp, #-8]
     398:	e55b200d 	ldrb	r2, [fp, #-13]
     39c:	e5c32000 	strb	r2, [r3]
     3a0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     3a4:	e2433001 	sub	r3, r3, #1
     3a8:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     3ac:	e51b3008 	ldr	r3, [fp, #-8]
     3b0:	e2833001 	add	r3, r3, #1
     3b4:	e50b3008 	str	r3, [fp, #-8]
     3b8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     3bc:	e3530000 	cmp	r3, #0
     3c0:	1afffff3 	bne	394 <memset+0xe4>
     3c4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3c8:	e1a00003 	mov	r0, r3
     3cc:	e28bd000 	add	sp, fp, #0
     3d0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     3d4:	e12fff1e 	bx	lr

000003d8 <gets>:
     3d8:	e92d4800 	push	{fp, lr}
     3dc:	e28db004 	add	fp, sp, #4
     3e0:	e24dd018 	sub	sp, sp, #24
     3e4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     3e8:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     3ec:	e3a03000 	mov	r3, #0
     3f0:	e50b3008 	str	r3, [fp, #-8]
     3f4:	ea000016 	b	454 <gets+0x7c>
     3f8:	e24b300d 	sub	r3, fp, #13
     3fc:	e3a02001 	mov	r2, #1
     400:	e1a01003 	mov	r1, r3
     404:	e3a00000 	mov	r0, #0
     408:	eb0000e1 	bl	794 <read>
     40c:	e50b000c 	str	r0, [fp, #-12]
     410:	e51b300c 	ldr	r3, [fp, #-12]
     414:	e3530000 	cmp	r3, #0
     418:	da000013 	ble	46c <gets+0x94>
     41c:	e51b3008 	ldr	r3, [fp, #-8]
     420:	e2832001 	add	r2, r3, #1
     424:	e50b2008 	str	r2, [fp, #-8]
     428:	e1a02003 	mov	r2, r3
     42c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     430:	e0833002 	add	r3, r3, r2
     434:	e55b200d 	ldrb	r2, [fp, #-13]
     438:	e5c32000 	strb	r2, [r3]
     43c:	e55b300d 	ldrb	r3, [fp, #-13]
     440:	e353000a 	cmp	r3, #10
     444:	0a000009 	beq	470 <gets+0x98>
     448:	e55b300d 	ldrb	r3, [fp, #-13]
     44c:	e353000d 	cmp	r3, #13
     450:	0a000006 	beq	470 <gets+0x98>
     454:	e51b3008 	ldr	r3, [fp, #-8]
     458:	e2833001 	add	r3, r3, #1
     45c:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     460:	e1520003 	cmp	r2, r3
     464:	caffffe3 	bgt	3f8 <gets+0x20>
     468:	ea000000 	b	470 <gets+0x98>
     46c:	e1a00000 	nop			@ (mov r0, r0)
     470:	e51b3008 	ldr	r3, [fp, #-8]
     474:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     478:	e0823003 	add	r3, r2, r3
     47c:	e3a02000 	mov	r2, #0
     480:	e5c32000 	strb	r2, [r3]
     484:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     488:	e1a00003 	mov	r0, r3
     48c:	e24bd004 	sub	sp, fp, #4
     490:	e8bd8800 	pop	{fp, pc}

00000494 <stat>:
     494:	e92d4800 	push	{fp, lr}
     498:	e28db004 	add	fp, sp, #4
     49c:	e24dd010 	sub	sp, sp, #16
     4a0:	e50b0010 	str	r0, [fp, #-16]
     4a4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     4a8:	e3a01000 	mov	r1, #0
     4ac:	e51b0010 	ldr	r0, [fp, #-16]
     4b0:	eb0000e4 	bl	848 <open>
     4b4:	e50b0008 	str	r0, [fp, #-8]
     4b8:	e51b3008 	ldr	r3, [fp, #-8]
     4bc:	e3530000 	cmp	r3, #0
     4c0:	aa000001 	bge	4cc <stat+0x38>
     4c4:	e3e03000 	mvn	r3, #0
     4c8:	ea000006 	b	4e8 <stat+0x54>
     4cc:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     4d0:	e51b0008 	ldr	r0, [fp, #-8]
     4d4:	eb0000f6 	bl	8b4 <fstat>
     4d8:	e50b000c 	str	r0, [fp, #-12]
     4dc:	e51b0008 	ldr	r0, [fp, #-8]
     4e0:	eb0000bd 	bl	7dc <close>
     4e4:	e51b300c 	ldr	r3, [fp, #-12]
     4e8:	e1a00003 	mov	r0, r3
     4ec:	e24bd004 	sub	sp, fp, #4
     4f0:	e8bd8800 	pop	{fp, pc}

000004f4 <atoi>:
     4f4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4f8:	e28db000 	add	fp, sp, #0
     4fc:	e24dd014 	sub	sp, sp, #20
     500:	e50b0010 	str	r0, [fp, #-16]
     504:	e3a03000 	mov	r3, #0
     508:	e50b3008 	str	r3, [fp, #-8]
     50c:	ea00000c 	b	544 <atoi+0x50>
     510:	e51b2008 	ldr	r2, [fp, #-8]
     514:	e1a03002 	mov	r3, r2
     518:	e1a03103 	lsl	r3, r3, #2
     51c:	e0833002 	add	r3, r3, r2
     520:	e1a03083 	lsl	r3, r3, #1
     524:	e1a01003 	mov	r1, r3
     528:	e51b3010 	ldr	r3, [fp, #-16]
     52c:	e2832001 	add	r2, r3, #1
     530:	e50b2010 	str	r2, [fp, #-16]
     534:	e5d33000 	ldrb	r3, [r3]
     538:	e0813003 	add	r3, r1, r3
     53c:	e2433030 	sub	r3, r3, #48	@ 0x30
     540:	e50b3008 	str	r3, [fp, #-8]
     544:	e51b3010 	ldr	r3, [fp, #-16]
     548:	e5d33000 	ldrb	r3, [r3]
     54c:	e353002f 	cmp	r3, #47	@ 0x2f
     550:	9a000003 	bls	564 <atoi+0x70>
     554:	e51b3010 	ldr	r3, [fp, #-16]
     558:	e5d33000 	ldrb	r3, [r3]
     55c:	e3530039 	cmp	r3, #57	@ 0x39
     560:	9affffea 	bls	510 <atoi+0x1c>
     564:	e51b3008 	ldr	r3, [fp, #-8]
     568:	e1a00003 	mov	r0, r3
     56c:	e28bd000 	add	sp, fp, #0
     570:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     574:	e12fff1e 	bx	lr

00000578 <memmove>:
     578:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     57c:	e28db000 	add	fp, sp, #0
     580:	e24dd01c 	sub	sp, sp, #28
     584:	e50b0010 	str	r0, [fp, #-16]
     588:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     58c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     590:	e51b3010 	ldr	r3, [fp, #-16]
     594:	e50b3008 	str	r3, [fp, #-8]
     598:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     59c:	e50b300c 	str	r3, [fp, #-12]
     5a0:	ea000007 	b	5c4 <memmove+0x4c>
     5a4:	e51b200c 	ldr	r2, [fp, #-12]
     5a8:	e2823001 	add	r3, r2, #1
     5ac:	e50b300c 	str	r3, [fp, #-12]
     5b0:	e51b3008 	ldr	r3, [fp, #-8]
     5b4:	e2831001 	add	r1, r3, #1
     5b8:	e50b1008 	str	r1, [fp, #-8]
     5bc:	e5d22000 	ldrb	r2, [r2]
     5c0:	e5c32000 	strb	r2, [r3]
     5c4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     5c8:	e2432001 	sub	r2, r3, #1
     5cc:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     5d0:	e3530000 	cmp	r3, #0
     5d4:	cafffff2 	bgt	5a4 <memmove+0x2c>
     5d8:	e51b3010 	ldr	r3, [fp, #-16]
     5dc:	e1a00003 	mov	r0, r3
     5e0:	e28bd000 	add	sp, fp, #0
     5e4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     5e8:	e12fff1e 	bx	lr

000005ec <strncmp>:
     5ec:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     5f0:	e28db000 	add	fp, sp, #0
     5f4:	e24dd014 	sub	sp, sp, #20
     5f8:	e50b0008 	str	r0, [fp, #-8]
     5fc:	e50b100c 	str	r1, [fp, #-12]
     600:	e50b2010 	str	r2, [fp, #-16]
     604:	ea000008 	b	62c <strncmp+0x40>
     608:	e51b3010 	ldr	r3, [fp, #-16]
     60c:	e2433001 	sub	r3, r3, #1
     610:	e50b3010 	str	r3, [fp, #-16]
     614:	e51b3008 	ldr	r3, [fp, #-8]
     618:	e2833001 	add	r3, r3, #1
     61c:	e50b3008 	str	r3, [fp, #-8]
     620:	e51b300c 	ldr	r3, [fp, #-12]
     624:	e2833001 	add	r3, r3, #1
     628:	e50b300c 	str	r3, [fp, #-12]
     62c:	e51b3010 	ldr	r3, [fp, #-16]
     630:	e3530000 	cmp	r3, #0
     634:	0a000009 	beq	660 <strncmp+0x74>
     638:	e51b3008 	ldr	r3, [fp, #-8]
     63c:	e5d33000 	ldrb	r3, [r3]
     640:	e3530000 	cmp	r3, #0
     644:	0a000005 	beq	660 <strncmp+0x74>
     648:	e51b3008 	ldr	r3, [fp, #-8]
     64c:	e5d32000 	ldrb	r2, [r3]
     650:	e51b300c 	ldr	r3, [fp, #-12]
     654:	e5d33000 	ldrb	r3, [r3]
     658:	e1520003 	cmp	r2, r3
     65c:	0affffe9 	beq	608 <strncmp+0x1c>
     660:	e51b3010 	ldr	r3, [fp, #-16]
     664:	e3530000 	cmp	r3, #0
     668:	1a000001 	bne	674 <strncmp+0x88>
     66c:	e3a03000 	mov	r3, #0
     670:	ea000005 	b	68c <strncmp+0xa0>
     674:	e51b3008 	ldr	r3, [fp, #-8]
     678:	e5d33000 	ldrb	r3, [r3]
     67c:	e1a02003 	mov	r2, r3
     680:	e51b300c 	ldr	r3, [fp, #-12]
     684:	e5d33000 	ldrb	r3, [r3]
     688:	e0423003 	sub	r3, r2, r3
     68c:	e1a00003 	mov	r0, r3
     690:	e28bd000 	add	sp, fp, #0
     694:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     698:	e12fff1e 	bx	lr

0000069c <strchr>:
     69c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     6a0:	e28db000 	add	fp, sp, #0
     6a4:	e24dd00c 	sub	sp, sp, #12
     6a8:	e50b0008 	str	r0, [fp, #-8]
     6ac:	e1a03001 	mov	r3, r1
     6b0:	e54b3009 	strb	r3, [fp, #-9]
     6b4:	ea000009 	b	6e0 <strchr+0x44>
     6b8:	e51b3008 	ldr	r3, [fp, #-8]
     6bc:	e5d33000 	ldrb	r3, [r3]
     6c0:	e55b2009 	ldrb	r2, [fp, #-9]
     6c4:	e1520003 	cmp	r2, r3
     6c8:	1a000001 	bne	6d4 <strchr+0x38>
     6cc:	e51b3008 	ldr	r3, [fp, #-8]
     6d0:	ea000007 	b	6f4 <strchr+0x58>
     6d4:	e51b3008 	ldr	r3, [fp, #-8]
     6d8:	e2833001 	add	r3, r3, #1
     6dc:	e50b3008 	str	r3, [fp, #-8]
     6e0:	e51b3008 	ldr	r3, [fp, #-8]
     6e4:	e5d33000 	ldrb	r3, [r3]
     6e8:	e3530000 	cmp	r3, #0
     6ec:	1afffff1 	bne	6b8 <strchr+0x1c>
     6f0:	e3a03000 	mov	r3, #0
     6f4:	e1a00003 	mov	r0, r3
     6f8:	e28bd000 	add	sp, fp, #0
     6fc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     700:	e12fff1e 	bx	lr

00000704 <fork>:
     704:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     708:	e1a04003 	mov	r4, r3
     70c:	e1a03002 	mov	r3, r2
     710:	e1a02001 	mov	r2, r1
     714:	e1a01000 	mov	r1, r0
     718:	e3a00001 	mov	r0, #1
     71c:	ef000000 	svc	0x00000000
     720:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     724:	e12fff1e 	bx	lr

00000728 <exit>:
     728:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     72c:	e1a04003 	mov	r4, r3
     730:	e1a03002 	mov	r3, r2
     734:	e1a02001 	mov	r2, r1
     738:	e1a01000 	mov	r1, r0
     73c:	e3a00002 	mov	r0, #2
     740:	ef000000 	svc	0x00000000
     744:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     748:	e12fff1e 	bx	lr

0000074c <wait>:
     74c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     750:	e1a04003 	mov	r4, r3
     754:	e1a03002 	mov	r3, r2
     758:	e1a02001 	mov	r2, r1
     75c:	e1a01000 	mov	r1, r0
     760:	e3a00003 	mov	r0, #3
     764:	ef000000 	svc	0x00000000
     768:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     76c:	e12fff1e 	bx	lr

00000770 <pipe>:
     770:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     774:	e1a04003 	mov	r4, r3
     778:	e1a03002 	mov	r3, r2
     77c:	e1a02001 	mov	r2, r1
     780:	e1a01000 	mov	r1, r0
     784:	e3a00004 	mov	r0, #4
     788:	ef000000 	svc	0x00000000
     78c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     790:	e12fff1e 	bx	lr

00000794 <read>:
     794:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     798:	e1a04003 	mov	r4, r3
     79c:	e1a03002 	mov	r3, r2
     7a0:	e1a02001 	mov	r2, r1
     7a4:	e1a01000 	mov	r1, r0
     7a8:	e3a00005 	mov	r0, #5
     7ac:	ef000000 	svc	0x00000000
     7b0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7b4:	e12fff1e 	bx	lr

000007b8 <write>:
     7b8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7bc:	e1a04003 	mov	r4, r3
     7c0:	e1a03002 	mov	r3, r2
     7c4:	e1a02001 	mov	r2, r1
     7c8:	e1a01000 	mov	r1, r0
     7cc:	e3a00010 	mov	r0, #16
     7d0:	ef000000 	svc	0x00000000
     7d4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7d8:	e12fff1e 	bx	lr

000007dc <close>:
     7dc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7e0:	e1a04003 	mov	r4, r3
     7e4:	e1a03002 	mov	r3, r2
     7e8:	e1a02001 	mov	r2, r1
     7ec:	e1a01000 	mov	r1, r0
     7f0:	e3a00015 	mov	r0, #21
     7f4:	ef000000 	svc	0x00000000
     7f8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7fc:	e12fff1e 	bx	lr

00000800 <kill>:
     800:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     804:	e1a04003 	mov	r4, r3
     808:	e1a03002 	mov	r3, r2
     80c:	e1a02001 	mov	r2, r1
     810:	e1a01000 	mov	r1, r0
     814:	e3a00006 	mov	r0, #6
     818:	ef000000 	svc	0x00000000
     81c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     820:	e12fff1e 	bx	lr

00000824 <exec>:
     824:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     828:	e1a04003 	mov	r4, r3
     82c:	e1a03002 	mov	r3, r2
     830:	e1a02001 	mov	r2, r1
     834:	e1a01000 	mov	r1, r0
     838:	e3a00007 	mov	r0, #7
     83c:	ef000000 	svc	0x00000000
     840:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     844:	e12fff1e 	bx	lr

00000848 <open>:
     848:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     84c:	e1a04003 	mov	r4, r3
     850:	e1a03002 	mov	r3, r2
     854:	e1a02001 	mov	r2, r1
     858:	e1a01000 	mov	r1, r0
     85c:	e3a0000f 	mov	r0, #15
     860:	ef000000 	svc	0x00000000
     864:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     868:	e12fff1e 	bx	lr

0000086c <mknod>:
     86c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     870:	e1a04003 	mov	r4, r3
     874:	e1a03002 	mov	r3, r2
     878:	e1a02001 	mov	r2, r1
     87c:	e1a01000 	mov	r1, r0
     880:	e3a00011 	mov	r0, #17
     884:	ef000000 	svc	0x00000000
     888:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     88c:	e12fff1e 	bx	lr

00000890 <unlink>:
     890:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     894:	e1a04003 	mov	r4, r3
     898:	e1a03002 	mov	r3, r2
     89c:	e1a02001 	mov	r2, r1
     8a0:	e1a01000 	mov	r1, r0
     8a4:	e3a00012 	mov	r0, #18
     8a8:	ef000000 	svc	0x00000000
     8ac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8b0:	e12fff1e 	bx	lr

000008b4 <fstat>:
     8b4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8b8:	e1a04003 	mov	r4, r3
     8bc:	e1a03002 	mov	r3, r2
     8c0:	e1a02001 	mov	r2, r1
     8c4:	e1a01000 	mov	r1, r0
     8c8:	e3a00008 	mov	r0, #8
     8cc:	ef000000 	svc	0x00000000
     8d0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8d4:	e12fff1e 	bx	lr

000008d8 <link>:
     8d8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8dc:	e1a04003 	mov	r4, r3
     8e0:	e1a03002 	mov	r3, r2
     8e4:	e1a02001 	mov	r2, r1
     8e8:	e1a01000 	mov	r1, r0
     8ec:	e3a00013 	mov	r0, #19
     8f0:	ef000000 	svc	0x00000000
     8f4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8f8:	e12fff1e 	bx	lr

000008fc <mkdir>:
     8fc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     900:	e1a04003 	mov	r4, r3
     904:	e1a03002 	mov	r3, r2
     908:	e1a02001 	mov	r2, r1
     90c:	e1a01000 	mov	r1, r0
     910:	e3a00014 	mov	r0, #20
     914:	ef000000 	svc	0x00000000
     918:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     91c:	e12fff1e 	bx	lr

00000920 <chdir>:
     920:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     924:	e1a04003 	mov	r4, r3
     928:	e1a03002 	mov	r3, r2
     92c:	e1a02001 	mov	r2, r1
     930:	e1a01000 	mov	r1, r0
     934:	e3a00009 	mov	r0, #9
     938:	ef000000 	svc	0x00000000
     93c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     940:	e12fff1e 	bx	lr

00000944 <dup>:
     944:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     948:	e1a04003 	mov	r4, r3
     94c:	e1a03002 	mov	r3, r2
     950:	e1a02001 	mov	r2, r1
     954:	e1a01000 	mov	r1, r0
     958:	e3a0000a 	mov	r0, #10
     95c:	ef000000 	svc	0x00000000
     960:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     964:	e12fff1e 	bx	lr

00000968 <getpid>:
     968:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     96c:	e1a04003 	mov	r4, r3
     970:	e1a03002 	mov	r3, r2
     974:	e1a02001 	mov	r2, r1
     978:	e1a01000 	mov	r1, r0
     97c:	e3a0000b 	mov	r0, #11
     980:	ef000000 	svc	0x00000000
     984:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     988:	e12fff1e 	bx	lr

0000098c <sbrk>:
     98c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     990:	e1a04003 	mov	r4, r3
     994:	e1a03002 	mov	r3, r2
     998:	e1a02001 	mov	r2, r1
     99c:	e1a01000 	mov	r1, r0
     9a0:	e3a0000c 	mov	r0, #12
     9a4:	ef000000 	svc	0x00000000
     9a8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9ac:	e12fff1e 	bx	lr

000009b0 <sleep>:
     9b0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9b4:	e1a04003 	mov	r4, r3
     9b8:	e1a03002 	mov	r3, r2
     9bc:	e1a02001 	mov	r2, r1
     9c0:	e1a01000 	mov	r1, r0
     9c4:	e3a0000d 	mov	r0, #13
     9c8:	ef000000 	svc	0x00000000
     9cc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9d0:	e12fff1e 	bx	lr

000009d4 <uptime>:
     9d4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9d8:	e1a04003 	mov	r4, r3
     9dc:	e1a03002 	mov	r3, r2
     9e0:	e1a02001 	mov	r2, r1
     9e4:	e1a01000 	mov	r1, r0
     9e8:	e3a0000e 	mov	r0, #14
     9ec:	ef000000 	svc	0x00000000
     9f0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9f4:	e12fff1e 	bx	lr

000009f8 <getprocinfo>:
     9f8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9fc:	e1a04003 	mov	r4, r3
     a00:	e1a03002 	mov	r3, r2
     a04:	e1a02001 	mov	r2, r1
     a08:	e1a01000 	mov	r1, r0
     a0c:	e3a00019 	mov	r0, #25
     a10:	ef000000 	svc	0x00000000
     a14:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a18:	e12fff1e 	bx	lr

00000a1c <settickets>:
     a1c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a20:	e1a04003 	mov	r4, r3
     a24:	e1a03002 	mov	r3, r2
     a28:	e1a02001 	mov	r2, r1
     a2c:	e1a01000 	mov	r1, r0
     a30:	e3a00017 	mov	r0, #23
     a34:	ef000000 	svc	0x00000000
     a38:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a3c:	e12fff1e 	bx	lr

00000a40 <getpinfo>:
     a40:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a44:	e1a04003 	mov	r4, r3
     a48:	e1a03002 	mov	r3, r2
     a4c:	e1a02001 	mov	r2, r1
     a50:	e1a01000 	mov	r1, r0
     a54:	e3a00016 	mov	r0, #22
     a58:	ef000000 	svc	0x00000000
     a5c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a60:	e12fff1e 	bx	lr

00000a64 <srand>:
     a64:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a68:	e1a04003 	mov	r4, r3
     a6c:	e1a03002 	mov	r3, r2
     a70:	e1a02001 	mov	r2, r1
     a74:	e1a01000 	mov	r1, r0
     a78:	e3a00018 	mov	r0, #24
     a7c:	ef000000 	svc	0x00000000
     a80:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a84:	e12fff1e 	bx	lr

00000a88 <putc>:
     a88:	e92d4800 	push	{fp, lr}
     a8c:	e28db004 	add	fp, sp, #4
     a90:	e24dd008 	sub	sp, sp, #8
     a94:	e50b0008 	str	r0, [fp, #-8]
     a98:	e1a03001 	mov	r3, r1
     a9c:	e54b3009 	strb	r3, [fp, #-9]
     aa0:	e24b3009 	sub	r3, fp, #9
     aa4:	e3a02001 	mov	r2, #1
     aa8:	e1a01003 	mov	r1, r3
     aac:	e51b0008 	ldr	r0, [fp, #-8]
     ab0:	ebffff40 	bl	7b8 <write>
     ab4:	e1a00000 	nop			@ (mov r0, r0)
     ab8:	e24bd004 	sub	sp, fp, #4
     abc:	e8bd8800 	pop	{fp, pc}

00000ac0 <printint>:
     ac0:	e92d4800 	push	{fp, lr}
     ac4:	e28db004 	add	fp, sp, #4
     ac8:	e24dd030 	sub	sp, sp, #48	@ 0x30
     acc:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     ad0:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     ad4:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     ad8:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     adc:	e3a03000 	mov	r3, #0
     ae0:	e50b300c 	str	r3, [fp, #-12]
     ae4:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     ae8:	e3530000 	cmp	r3, #0
     aec:	0a000008 	beq	b14 <printint+0x54>
     af0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     af4:	e3530000 	cmp	r3, #0
     af8:	aa000005 	bge	b14 <printint+0x54>
     afc:	e3a03001 	mov	r3, #1
     b00:	e50b300c 	str	r3, [fp, #-12]
     b04:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b08:	e2633000 	rsb	r3, r3, #0
     b0c:	e50b3010 	str	r3, [fp, #-16]
     b10:	ea000001 	b	b1c <printint+0x5c>
     b14:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b18:	e50b3010 	str	r3, [fp, #-16]
     b1c:	e3a03000 	mov	r3, #0
     b20:	e50b3008 	str	r3, [fp, #-8]
     b24:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     b28:	e51b3010 	ldr	r3, [fp, #-16]
     b2c:	e1a01002 	mov	r1, r2
     b30:	e1a00003 	mov	r0, r3
     b34:	eb0001d5 	bl	1290 <__aeabi_uidivmod>
     b38:	e1a03001 	mov	r3, r1
     b3c:	e1a01003 	mov	r1, r3
     b40:	e51b3008 	ldr	r3, [fp, #-8]
     b44:	e2832001 	add	r2, r3, #1
     b48:	e50b2008 	str	r2, [fp, #-8]
     b4c:	e59f20a0 	ldr	r2, [pc, #160]	@ bf4 <printint+0x134>
     b50:	e7d22001 	ldrb	r2, [r2, r1]
     b54:	e2433004 	sub	r3, r3, #4
     b58:	e083300b 	add	r3, r3, fp
     b5c:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     b60:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     b64:	e1a01003 	mov	r1, r3
     b68:	e51b0010 	ldr	r0, [fp, #-16]
     b6c:	eb00018a 	bl	119c <__udivsi3>
     b70:	e1a03000 	mov	r3, r0
     b74:	e50b3010 	str	r3, [fp, #-16]
     b78:	e51b3010 	ldr	r3, [fp, #-16]
     b7c:	e3530000 	cmp	r3, #0
     b80:	1affffe7 	bne	b24 <printint+0x64>
     b84:	e51b300c 	ldr	r3, [fp, #-12]
     b88:	e3530000 	cmp	r3, #0
     b8c:	0a00000e 	beq	bcc <printint+0x10c>
     b90:	e51b3008 	ldr	r3, [fp, #-8]
     b94:	e2832001 	add	r2, r3, #1
     b98:	e50b2008 	str	r2, [fp, #-8]
     b9c:	e2433004 	sub	r3, r3, #4
     ba0:	e083300b 	add	r3, r3, fp
     ba4:	e3a0202d 	mov	r2, #45	@ 0x2d
     ba8:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     bac:	ea000006 	b	bcc <printint+0x10c>
     bb0:	e24b2020 	sub	r2, fp, #32
     bb4:	e51b3008 	ldr	r3, [fp, #-8]
     bb8:	e0823003 	add	r3, r2, r3
     bbc:	e5d33000 	ldrb	r3, [r3]
     bc0:	e1a01003 	mov	r1, r3
     bc4:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     bc8:	ebffffae 	bl	a88 <putc>
     bcc:	e51b3008 	ldr	r3, [fp, #-8]
     bd0:	e2433001 	sub	r3, r3, #1
     bd4:	e50b3008 	str	r3, [fp, #-8]
     bd8:	e51b3008 	ldr	r3, [fp, #-8]
     bdc:	e3530000 	cmp	r3, #0
     be0:	aafffff2 	bge	bb0 <printint+0xf0>
     be4:	e1a00000 	nop			@ (mov r0, r0)
     be8:	e1a00000 	nop			@ (mov r0, r0)
     bec:	e24bd004 	sub	sp, fp, #4
     bf0:	e8bd8800 	pop	{fp, pc}
     bf4:	000012f0 	.word	0x000012f0

00000bf8 <printf>:
     bf8:	e92d000e 	push	{r1, r2, r3}
     bfc:	e92d4800 	push	{fp, lr}
     c00:	e28db004 	add	fp, sp, #4
     c04:	e24dd024 	sub	sp, sp, #36	@ 0x24
     c08:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     c0c:	e3a03000 	mov	r3, #0
     c10:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     c14:	e28b3008 	add	r3, fp, #8
     c18:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c1c:	e3a03000 	mov	r3, #0
     c20:	e50b3010 	str	r3, [fp, #-16]
     c24:	ea000074 	b	dfc <printf+0x204>
     c28:	e59b2004 	ldr	r2, [fp, #4]
     c2c:	e51b3010 	ldr	r3, [fp, #-16]
     c30:	e0823003 	add	r3, r2, r3
     c34:	e5d33000 	ldrb	r3, [r3]
     c38:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     c3c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     c40:	e3530000 	cmp	r3, #0
     c44:	1a00000b 	bne	c78 <printf+0x80>
     c48:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c4c:	e3530025 	cmp	r3, #37	@ 0x25
     c50:	1a000002 	bne	c60 <printf+0x68>
     c54:	e3a03025 	mov	r3, #37	@ 0x25
     c58:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     c5c:	ea000063 	b	df0 <printf+0x1f8>
     c60:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c64:	e6ef3073 	uxtb	r3, r3
     c68:	e1a01003 	mov	r1, r3
     c6c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c70:	ebffff84 	bl	a88 <putc>
     c74:	ea00005d 	b	df0 <printf+0x1f8>
     c78:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     c7c:	e3530025 	cmp	r3, #37	@ 0x25
     c80:	1a00005a 	bne	df0 <printf+0x1f8>
     c84:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c88:	e3530064 	cmp	r3, #100	@ 0x64
     c8c:	1a00000a 	bne	cbc <printf+0xc4>
     c90:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c94:	e5933000 	ldr	r3, [r3]
     c98:	e1a01003 	mov	r1, r3
     c9c:	e3a03001 	mov	r3, #1
     ca0:	e3a0200a 	mov	r2, #10
     ca4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ca8:	ebffff84 	bl	ac0 <printint>
     cac:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cb0:	e2833004 	add	r3, r3, #4
     cb4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     cb8:	ea00004a 	b	de8 <printf+0x1f0>
     cbc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cc0:	e3530078 	cmp	r3, #120	@ 0x78
     cc4:	0a000002 	beq	cd4 <printf+0xdc>
     cc8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ccc:	e3530070 	cmp	r3, #112	@ 0x70
     cd0:	1a00000a 	bne	d00 <printf+0x108>
     cd4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cd8:	e5933000 	ldr	r3, [r3]
     cdc:	e1a01003 	mov	r1, r3
     ce0:	e3a03000 	mov	r3, #0
     ce4:	e3a02010 	mov	r2, #16
     ce8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cec:	ebffff73 	bl	ac0 <printint>
     cf0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cf4:	e2833004 	add	r3, r3, #4
     cf8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     cfc:	ea000039 	b	de8 <printf+0x1f0>
     d00:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d04:	e3530073 	cmp	r3, #115	@ 0x73
     d08:	1a000018 	bne	d70 <printf+0x178>
     d0c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d10:	e5933000 	ldr	r3, [r3]
     d14:	e50b300c 	str	r3, [fp, #-12]
     d18:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d1c:	e2833004 	add	r3, r3, #4
     d20:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d24:	e51b300c 	ldr	r3, [fp, #-12]
     d28:	e3530000 	cmp	r3, #0
     d2c:	1a00000a 	bne	d5c <printf+0x164>
     d30:	e59f30f4 	ldr	r3, [pc, #244]	@ e2c <printf+0x234>
     d34:	e50b300c 	str	r3, [fp, #-12]
     d38:	ea000007 	b	d5c <printf+0x164>
     d3c:	e51b300c 	ldr	r3, [fp, #-12]
     d40:	e5d33000 	ldrb	r3, [r3]
     d44:	e1a01003 	mov	r1, r3
     d48:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d4c:	ebffff4d 	bl	a88 <putc>
     d50:	e51b300c 	ldr	r3, [fp, #-12]
     d54:	e2833001 	add	r3, r3, #1
     d58:	e50b300c 	str	r3, [fp, #-12]
     d5c:	e51b300c 	ldr	r3, [fp, #-12]
     d60:	e5d33000 	ldrb	r3, [r3]
     d64:	e3530000 	cmp	r3, #0
     d68:	1afffff3 	bne	d3c <printf+0x144>
     d6c:	ea00001d 	b	de8 <printf+0x1f0>
     d70:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d74:	e3530063 	cmp	r3, #99	@ 0x63
     d78:	1a000009 	bne	da4 <printf+0x1ac>
     d7c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d80:	e5933000 	ldr	r3, [r3]
     d84:	e6ef3073 	uxtb	r3, r3
     d88:	e1a01003 	mov	r1, r3
     d8c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d90:	ebffff3c 	bl	a88 <putc>
     d94:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d98:	e2833004 	add	r3, r3, #4
     d9c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     da0:	ea000010 	b	de8 <printf+0x1f0>
     da4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     da8:	e3530025 	cmp	r3, #37	@ 0x25
     dac:	1a000005 	bne	dc8 <printf+0x1d0>
     db0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     db4:	e6ef3073 	uxtb	r3, r3
     db8:	e1a01003 	mov	r1, r3
     dbc:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     dc0:	ebffff30 	bl	a88 <putc>
     dc4:	ea000007 	b	de8 <printf+0x1f0>
     dc8:	e3a01025 	mov	r1, #37	@ 0x25
     dcc:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     dd0:	ebffff2c 	bl	a88 <putc>
     dd4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     dd8:	e6ef3073 	uxtb	r3, r3
     ddc:	e1a01003 	mov	r1, r3
     de0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     de4:	ebffff27 	bl	a88 <putc>
     de8:	e3a03000 	mov	r3, #0
     dec:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     df0:	e51b3010 	ldr	r3, [fp, #-16]
     df4:	e2833001 	add	r3, r3, #1
     df8:	e50b3010 	str	r3, [fp, #-16]
     dfc:	e59b2004 	ldr	r2, [fp, #4]
     e00:	e51b3010 	ldr	r3, [fp, #-16]
     e04:	e0823003 	add	r3, r2, r3
     e08:	e5d33000 	ldrb	r3, [r3]
     e0c:	e3530000 	cmp	r3, #0
     e10:	1affff84 	bne	c28 <printf+0x30>
     e14:	e1a00000 	nop			@ (mov r0, r0)
     e18:	e1a00000 	nop			@ (mov r0, r0)
     e1c:	e24bd004 	sub	sp, fp, #4
     e20:	e8bd4800 	pop	{fp, lr}
     e24:	e28dd00c 	add	sp, sp, #12
     e28:	e12fff1e 	bx	lr
     e2c:	000012e8 	.word	0x000012e8

00000e30 <free>:
     e30:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     e34:	e28db000 	add	fp, sp, #0
     e38:	e24dd014 	sub	sp, sp, #20
     e3c:	e50b0010 	str	r0, [fp, #-16]
     e40:	e51b3010 	ldr	r3, [fp, #-16]
     e44:	e2433008 	sub	r3, r3, #8
     e48:	e50b300c 	str	r3, [fp, #-12]
     e4c:	e59f3154 	ldr	r3, [pc, #340]	@ fa8 <free+0x178>
     e50:	e5933000 	ldr	r3, [r3]
     e54:	e50b3008 	str	r3, [fp, #-8]
     e58:	ea000010 	b	ea0 <free+0x70>
     e5c:	e51b3008 	ldr	r3, [fp, #-8]
     e60:	e5933000 	ldr	r3, [r3]
     e64:	e51b2008 	ldr	r2, [fp, #-8]
     e68:	e1520003 	cmp	r2, r3
     e6c:	3a000008 	bcc	e94 <free+0x64>
     e70:	e51b200c 	ldr	r2, [fp, #-12]
     e74:	e51b3008 	ldr	r3, [fp, #-8]
     e78:	e1520003 	cmp	r2, r3
     e7c:	8a000010 	bhi	ec4 <free+0x94>
     e80:	e51b3008 	ldr	r3, [fp, #-8]
     e84:	e5933000 	ldr	r3, [r3]
     e88:	e51b200c 	ldr	r2, [fp, #-12]
     e8c:	e1520003 	cmp	r2, r3
     e90:	3a00000b 	bcc	ec4 <free+0x94>
     e94:	e51b3008 	ldr	r3, [fp, #-8]
     e98:	e5933000 	ldr	r3, [r3]
     e9c:	e50b3008 	str	r3, [fp, #-8]
     ea0:	e51b200c 	ldr	r2, [fp, #-12]
     ea4:	e51b3008 	ldr	r3, [fp, #-8]
     ea8:	e1520003 	cmp	r2, r3
     eac:	9affffea 	bls	e5c <free+0x2c>
     eb0:	e51b3008 	ldr	r3, [fp, #-8]
     eb4:	e5933000 	ldr	r3, [r3]
     eb8:	e51b200c 	ldr	r2, [fp, #-12]
     ebc:	e1520003 	cmp	r2, r3
     ec0:	2affffe5 	bcs	e5c <free+0x2c>
     ec4:	e51b300c 	ldr	r3, [fp, #-12]
     ec8:	e5933004 	ldr	r3, [r3, #4]
     ecc:	e1a03183 	lsl	r3, r3, #3
     ed0:	e51b200c 	ldr	r2, [fp, #-12]
     ed4:	e0822003 	add	r2, r2, r3
     ed8:	e51b3008 	ldr	r3, [fp, #-8]
     edc:	e5933000 	ldr	r3, [r3]
     ee0:	e1520003 	cmp	r2, r3
     ee4:	1a00000d 	bne	f20 <free+0xf0>
     ee8:	e51b300c 	ldr	r3, [fp, #-12]
     eec:	e5932004 	ldr	r2, [r3, #4]
     ef0:	e51b3008 	ldr	r3, [fp, #-8]
     ef4:	e5933000 	ldr	r3, [r3]
     ef8:	e5933004 	ldr	r3, [r3, #4]
     efc:	e0822003 	add	r2, r2, r3
     f00:	e51b300c 	ldr	r3, [fp, #-12]
     f04:	e5832004 	str	r2, [r3, #4]
     f08:	e51b3008 	ldr	r3, [fp, #-8]
     f0c:	e5933000 	ldr	r3, [r3]
     f10:	e5932000 	ldr	r2, [r3]
     f14:	e51b300c 	ldr	r3, [fp, #-12]
     f18:	e5832000 	str	r2, [r3]
     f1c:	ea000003 	b	f30 <free+0x100>
     f20:	e51b3008 	ldr	r3, [fp, #-8]
     f24:	e5932000 	ldr	r2, [r3]
     f28:	e51b300c 	ldr	r3, [fp, #-12]
     f2c:	e5832000 	str	r2, [r3]
     f30:	e51b3008 	ldr	r3, [fp, #-8]
     f34:	e5933004 	ldr	r3, [r3, #4]
     f38:	e1a03183 	lsl	r3, r3, #3
     f3c:	e51b2008 	ldr	r2, [fp, #-8]
     f40:	e0823003 	add	r3, r2, r3
     f44:	e51b200c 	ldr	r2, [fp, #-12]
     f48:	e1520003 	cmp	r2, r3
     f4c:	1a00000b 	bne	f80 <free+0x150>
     f50:	e51b3008 	ldr	r3, [fp, #-8]
     f54:	e5932004 	ldr	r2, [r3, #4]
     f58:	e51b300c 	ldr	r3, [fp, #-12]
     f5c:	e5933004 	ldr	r3, [r3, #4]
     f60:	e0822003 	add	r2, r2, r3
     f64:	e51b3008 	ldr	r3, [fp, #-8]
     f68:	e5832004 	str	r2, [r3, #4]
     f6c:	e51b300c 	ldr	r3, [fp, #-12]
     f70:	e5932000 	ldr	r2, [r3]
     f74:	e51b3008 	ldr	r3, [fp, #-8]
     f78:	e5832000 	str	r2, [r3]
     f7c:	ea000002 	b	f8c <free+0x15c>
     f80:	e51b3008 	ldr	r3, [fp, #-8]
     f84:	e51b200c 	ldr	r2, [fp, #-12]
     f88:	e5832000 	str	r2, [r3]
     f8c:	e59f2014 	ldr	r2, [pc, #20]	@ fa8 <free+0x178>
     f90:	e51b3008 	ldr	r3, [fp, #-8]
     f94:	e5823000 	str	r3, [r2]
     f98:	e1a00000 	nop			@ (mov r0, r0)
     f9c:	e28bd000 	add	sp, fp, #0
     fa0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     fa4:	e12fff1e 	bx	lr
     fa8:	0000130c 	.word	0x0000130c

00000fac <morecore>:
     fac:	e92d4800 	push	{fp, lr}
     fb0:	e28db004 	add	fp, sp, #4
     fb4:	e24dd010 	sub	sp, sp, #16
     fb8:	e50b0010 	str	r0, [fp, #-16]
     fbc:	e51b3010 	ldr	r3, [fp, #-16]
     fc0:	e3530a01 	cmp	r3, #4096	@ 0x1000
     fc4:	2a000001 	bcs	fd0 <morecore+0x24>
     fc8:	e3a03a01 	mov	r3, #4096	@ 0x1000
     fcc:	e50b3010 	str	r3, [fp, #-16]
     fd0:	e51b3010 	ldr	r3, [fp, #-16]
     fd4:	e1a03183 	lsl	r3, r3, #3
     fd8:	e1a00003 	mov	r0, r3
     fdc:	ebfffe6a 	bl	98c <sbrk>
     fe0:	e50b0008 	str	r0, [fp, #-8]
     fe4:	e51b3008 	ldr	r3, [fp, #-8]
     fe8:	e3730001 	cmn	r3, #1
     fec:	1a000001 	bne	ff8 <morecore+0x4c>
     ff0:	e3a03000 	mov	r3, #0
     ff4:	ea00000a 	b	1024 <morecore+0x78>
     ff8:	e51b3008 	ldr	r3, [fp, #-8]
     ffc:	e50b300c 	str	r3, [fp, #-12]
    1000:	e51b300c 	ldr	r3, [fp, #-12]
    1004:	e51b2010 	ldr	r2, [fp, #-16]
    1008:	e5832004 	str	r2, [r3, #4]
    100c:	e51b300c 	ldr	r3, [fp, #-12]
    1010:	e2833008 	add	r3, r3, #8
    1014:	e1a00003 	mov	r0, r3
    1018:	ebffff84 	bl	e30 <free>
    101c:	e59f300c 	ldr	r3, [pc, #12]	@ 1030 <morecore+0x84>
    1020:	e5933000 	ldr	r3, [r3]
    1024:	e1a00003 	mov	r0, r3
    1028:	e24bd004 	sub	sp, fp, #4
    102c:	e8bd8800 	pop	{fp, pc}
    1030:	0000130c 	.word	0x0000130c

00001034 <malloc>:
    1034:	e92d4800 	push	{fp, lr}
    1038:	e28db004 	add	fp, sp, #4
    103c:	e24dd018 	sub	sp, sp, #24
    1040:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1044:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1048:	e2833007 	add	r3, r3, #7
    104c:	e1a031a3 	lsr	r3, r3, #3
    1050:	e2833001 	add	r3, r3, #1
    1054:	e50b3010 	str	r3, [fp, #-16]
    1058:	e59f3134 	ldr	r3, [pc, #308]	@ 1194 <malloc+0x160>
    105c:	e5933000 	ldr	r3, [r3]
    1060:	e50b300c 	str	r3, [fp, #-12]
    1064:	e51b300c 	ldr	r3, [fp, #-12]
    1068:	e3530000 	cmp	r3, #0
    106c:	1a00000b 	bne	10a0 <malloc+0x6c>
    1070:	e59f3120 	ldr	r3, [pc, #288]	@ 1198 <malloc+0x164>
    1074:	e50b300c 	str	r3, [fp, #-12]
    1078:	e59f2114 	ldr	r2, [pc, #276]	@ 1194 <malloc+0x160>
    107c:	e51b300c 	ldr	r3, [fp, #-12]
    1080:	e5823000 	str	r3, [r2]
    1084:	e59f3108 	ldr	r3, [pc, #264]	@ 1194 <malloc+0x160>
    1088:	e5933000 	ldr	r3, [r3]
    108c:	e59f2104 	ldr	r2, [pc, #260]	@ 1198 <malloc+0x164>
    1090:	e5823000 	str	r3, [r2]
    1094:	e59f30fc 	ldr	r3, [pc, #252]	@ 1198 <malloc+0x164>
    1098:	e3a02000 	mov	r2, #0
    109c:	e5832004 	str	r2, [r3, #4]
    10a0:	e51b300c 	ldr	r3, [fp, #-12]
    10a4:	e5933000 	ldr	r3, [r3]
    10a8:	e50b3008 	str	r3, [fp, #-8]
    10ac:	e51b3008 	ldr	r3, [fp, #-8]
    10b0:	e5933004 	ldr	r3, [r3, #4]
    10b4:	e51b2010 	ldr	r2, [fp, #-16]
    10b8:	e1520003 	cmp	r2, r3
    10bc:	8a00001e 	bhi	113c <malloc+0x108>
    10c0:	e51b3008 	ldr	r3, [fp, #-8]
    10c4:	e5933004 	ldr	r3, [r3, #4]
    10c8:	e51b2010 	ldr	r2, [fp, #-16]
    10cc:	e1520003 	cmp	r2, r3
    10d0:	1a000004 	bne	10e8 <malloc+0xb4>
    10d4:	e51b3008 	ldr	r3, [fp, #-8]
    10d8:	e5932000 	ldr	r2, [r3]
    10dc:	e51b300c 	ldr	r3, [fp, #-12]
    10e0:	e5832000 	str	r2, [r3]
    10e4:	ea00000e 	b	1124 <malloc+0xf0>
    10e8:	e51b3008 	ldr	r3, [fp, #-8]
    10ec:	e5932004 	ldr	r2, [r3, #4]
    10f0:	e51b3010 	ldr	r3, [fp, #-16]
    10f4:	e0422003 	sub	r2, r2, r3
    10f8:	e51b3008 	ldr	r3, [fp, #-8]
    10fc:	e5832004 	str	r2, [r3, #4]
    1100:	e51b3008 	ldr	r3, [fp, #-8]
    1104:	e5933004 	ldr	r3, [r3, #4]
    1108:	e1a03183 	lsl	r3, r3, #3
    110c:	e51b2008 	ldr	r2, [fp, #-8]
    1110:	e0823003 	add	r3, r2, r3
    1114:	e50b3008 	str	r3, [fp, #-8]
    1118:	e51b3008 	ldr	r3, [fp, #-8]
    111c:	e51b2010 	ldr	r2, [fp, #-16]
    1120:	e5832004 	str	r2, [r3, #4]
    1124:	e59f2068 	ldr	r2, [pc, #104]	@ 1194 <malloc+0x160>
    1128:	e51b300c 	ldr	r3, [fp, #-12]
    112c:	e5823000 	str	r3, [r2]
    1130:	e51b3008 	ldr	r3, [fp, #-8]
    1134:	e2833008 	add	r3, r3, #8
    1138:	ea000012 	b	1188 <malloc+0x154>
    113c:	e59f3050 	ldr	r3, [pc, #80]	@ 1194 <malloc+0x160>
    1140:	e5933000 	ldr	r3, [r3]
    1144:	e51b2008 	ldr	r2, [fp, #-8]
    1148:	e1520003 	cmp	r2, r3
    114c:	1a000007 	bne	1170 <malloc+0x13c>
    1150:	e51b0010 	ldr	r0, [fp, #-16]
    1154:	ebffff94 	bl	fac <morecore>
    1158:	e50b0008 	str	r0, [fp, #-8]
    115c:	e51b3008 	ldr	r3, [fp, #-8]
    1160:	e3530000 	cmp	r3, #0
    1164:	1a000001 	bne	1170 <malloc+0x13c>
    1168:	e3a03000 	mov	r3, #0
    116c:	ea000005 	b	1188 <malloc+0x154>
    1170:	e51b3008 	ldr	r3, [fp, #-8]
    1174:	e50b300c 	str	r3, [fp, #-12]
    1178:	e51b3008 	ldr	r3, [fp, #-8]
    117c:	e5933000 	ldr	r3, [r3]
    1180:	e50b3008 	str	r3, [fp, #-8]
    1184:	eaffffc8 	b	10ac <malloc+0x78>
    1188:	e1a00003 	mov	r0, r3
    118c:	e24bd004 	sub	sp, fp, #4
    1190:	e8bd8800 	pop	{fp, pc}
    1194:	0000130c 	.word	0x0000130c
    1198:	00001304 	.word	0x00001304

0000119c <__udivsi3>:
    119c:	e2512001 	subs	r2, r1, #1
    11a0:	012fff1e 	bxeq	lr
    11a4:	3a000036 	bcc	1284 <__udivsi3+0xe8>
    11a8:	e1500001 	cmp	r0, r1
    11ac:	9a000022 	bls	123c <__udivsi3+0xa0>
    11b0:	e1110002 	tst	r1, r2
    11b4:	0a000023 	beq	1248 <__udivsi3+0xac>
    11b8:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    11bc:	01a01181 	lsleq	r1, r1, #3
    11c0:	03a03008 	moveq	r3, #8
    11c4:	13a03001 	movne	r3, #1
    11c8:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    11cc:	31510000 	cmpcc	r1, r0
    11d0:	31a01201 	lslcc	r1, r1, #4
    11d4:	31a03203 	lslcc	r3, r3, #4
    11d8:	3afffffa 	bcc	11c8 <__udivsi3+0x2c>
    11dc:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    11e0:	31510000 	cmpcc	r1, r0
    11e4:	31a01081 	lslcc	r1, r1, #1
    11e8:	31a03083 	lslcc	r3, r3, #1
    11ec:	3afffffa 	bcc	11dc <__udivsi3+0x40>
    11f0:	e3a02000 	mov	r2, #0
    11f4:	e1500001 	cmp	r0, r1
    11f8:	20400001 	subcs	r0, r0, r1
    11fc:	21822003 	orrcs	r2, r2, r3
    1200:	e15000a1 	cmp	r0, r1, lsr #1
    1204:	204000a1 	subcs	r0, r0, r1, lsr #1
    1208:	218220a3 	orrcs	r2, r2, r3, lsr #1
    120c:	e1500121 	cmp	r0, r1, lsr #2
    1210:	20400121 	subcs	r0, r0, r1, lsr #2
    1214:	21822123 	orrcs	r2, r2, r3, lsr #2
    1218:	e15001a1 	cmp	r0, r1, lsr #3
    121c:	204001a1 	subcs	r0, r0, r1, lsr #3
    1220:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1224:	e3500000 	cmp	r0, #0
    1228:	11b03223 	lsrsne	r3, r3, #4
    122c:	11a01221 	lsrne	r1, r1, #4
    1230:	1affffef 	bne	11f4 <__udivsi3+0x58>
    1234:	e1a00002 	mov	r0, r2
    1238:	e12fff1e 	bx	lr
    123c:	03a00001 	moveq	r0, #1
    1240:	13a00000 	movne	r0, #0
    1244:	e12fff1e 	bx	lr
    1248:	e3510801 	cmp	r1, #65536	@ 0x10000
    124c:	21a01821 	lsrcs	r1, r1, #16
    1250:	23a02010 	movcs	r2, #16
    1254:	33a02000 	movcc	r2, #0
    1258:	e3510c01 	cmp	r1, #256	@ 0x100
    125c:	21a01421 	lsrcs	r1, r1, #8
    1260:	22822008 	addcs	r2, r2, #8
    1264:	e3510010 	cmp	r1, #16
    1268:	21a01221 	lsrcs	r1, r1, #4
    126c:	22822004 	addcs	r2, r2, #4
    1270:	e3510004 	cmp	r1, #4
    1274:	82822003 	addhi	r2, r2, #3
    1278:	908220a1 	addls	r2, r2, r1, lsr #1
    127c:	e1a00230 	lsr	r0, r0, r2
    1280:	e12fff1e 	bx	lr
    1284:	e3500000 	cmp	r0, #0
    1288:	13e00000 	mvnne	r0, #0
    128c:	ea000007 	b	12b0 <__aeabi_idiv0>

00001290 <__aeabi_uidivmod>:
    1290:	e3510000 	cmp	r1, #0
    1294:	0afffffa 	beq	1284 <__udivsi3+0xe8>
    1298:	e92d4003 	push	{r0, r1, lr}
    129c:	ebffffbe 	bl	119c <__udivsi3>
    12a0:	e8bd4006 	pop	{r1, r2, lr}
    12a4:	e0030092 	mul	r3, r2, r0
    12a8:	e0411003 	sub	r1, r1, r3
    12ac:	e12fff1e 	bx	lr

000012b0 <__aeabi_idiv0>:
    12b0:	e12fff1e 	bx	lr
