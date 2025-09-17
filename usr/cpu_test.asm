
_cpu_test:     file format elf32-littlearm


Disassembly of section .text:

00000000 <spin>:
       0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
       4:	e28db000 	add	fp, sp, #0
       8:	e24dd014 	sub	sp, sp, #20
       c:	e50b0010 	str	r0, [fp, #-16]
      10:	e3a03000 	mov	r3, #0
      14:	e50b3008 	str	r3, [fp, #-8]
      18:	e3a03000 	mov	r3, #0
      1c:	e50b3008 	str	r3, [fp, #-8]
      20:	ea000005 	b	3c <spin+0x3c>
      24:	e51b3008 	ldr	r3, [fp, #-8]
      28:	e2833001 	add	r3, r3, #1
      2c:	e50b3008 	str	r3, [fp, #-8]
      30:	e51b3008 	ldr	r3, [fp, #-8]
      34:	e2833001 	add	r3, r3, #1
      38:	e50b3008 	str	r3, [fp, #-8]
      3c:	e51b1010 	ldr	r1, [fp, #-16]
      40:	e1a02001 	mov	r2, r1
      44:	e1a02282 	lsl	r2, r2, #5
      48:	e0422001 	sub	r2, r2, r1
      4c:	e1a03302 	lsl	r3, r2, #6
      50:	e0433002 	sub	r3, r3, r2
      54:	e1a03183 	lsl	r3, r3, #3
      58:	e0833001 	add	r3, r3, r1
      5c:	e1a03303 	lsl	r3, r3, #6
      60:	e1a02003 	mov	r2, r3
      64:	e51b3008 	ldr	r3, [fp, #-8]
      68:	e1520003 	cmp	r2, r3
      6c:	caffffec 	bgt	24 <spin+0x24>
      70:	e1a00000 	nop			@ (mov r0, r0)
      74:	e1a00000 	nop			@ (mov r0, r0)
      78:	e28bd000 	add	sp, fp, #0
      7c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
      80:	e12fff1e 	bx	lr

00000084 <main>:
      84:	e92d4800 	push	{fp, lr}
      88:	e28db004 	add	fp, sp, #4
      8c:	e24dd018 	sub	sp, sp, #24
      90:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
      94:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
      98:	eb000185 	bl	6b4 <fork>
      9c:	e50b0010 	str	r0, [fp, #-16]
      a0:	e51b3010 	ldr	r3, [fp, #-16]
      a4:	e3530000 	cmp	r3, #0
      a8:	1a00000b 	bne	dc <main+0x58>
      ac:	e3a03000 	mov	r3, #0
      b0:	e50b3008 	str	r3, [fp, #-8]
      b4:	ea000004 	b	cc <main+0x48>
      b8:	e3a00001 	mov	r0, #1
      bc:	ebffffcf 	bl	0 <spin>
      c0:	e51b3008 	ldr	r3, [fp, #-8]
      c4:	e2833001 	add	r3, r3, #1
      c8:	e50b3008 	str	r3, [fp, #-8]
      cc:	e51b3008 	ldr	r3, [fp, #-8]
      d0:	e3530031 	cmp	r3, #49	@ 0x31
      d4:	dafffff7 	ble	b8 <main+0x34>
      d8:	eb00017e 	bl	6d8 <exit>
      dc:	eb000174 	bl	6b4 <fork>
      e0:	e50b0010 	str	r0, [fp, #-16]
      e4:	e51b3010 	ldr	r3, [fp, #-16]
      e8:	e3530000 	cmp	r3, #0
      ec:	1a00000b 	bne	120 <main+0x9c>
      f0:	e3a03000 	mov	r3, #0
      f4:	e50b300c 	str	r3, [fp, #-12]
      f8:	ea000004 	b	110 <main+0x8c>
      fc:	e3a00001 	mov	r0, #1
     100:	ebffffbe 	bl	0 <spin>
     104:	e51b300c 	ldr	r3, [fp, #-12]
     108:	e2833001 	add	r3, r3, #1
     10c:	e50b300c 	str	r3, [fp, #-12]
     110:	e51b300c 	ldr	r3, [fp, #-12]
     114:	e3530031 	cmp	r3, #49	@ 0x31
     118:	dafffff7 	ble	fc <main+0x78>
     11c:	eb00016d 	bl	6d8 <exit>
     120:	eb000175 	bl	6fc <wait>
     124:	eb000174 	bl	6fc <wait>
     128:	eb00016a 	bl	6d8 <exit>

0000012c <strcpy>:
     12c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     130:	e28db000 	add	fp, sp, #0
     134:	e24dd014 	sub	sp, sp, #20
     138:	e50b0010 	str	r0, [fp, #-16]
     13c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     140:	e51b3010 	ldr	r3, [fp, #-16]
     144:	e50b3008 	str	r3, [fp, #-8]
     148:	e1a00000 	nop			@ (mov r0, r0)
     14c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     150:	e2823001 	add	r3, r2, #1
     154:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     158:	e51b3010 	ldr	r3, [fp, #-16]
     15c:	e2831001 	add	r1, r3, #1
     160:	e50b1010 	str	r1, [fp, #-16]
     164:	e5d22000 	ldrb	r2, [r2]
     168:	e5c32000 	strb	r2, [r3]
     16c:	e5d33000 	ldrb	r3, [r3]
     170:	e3530000 	cmp	r3, #0
     174:	1afffff4 	bne	14c <strcpy+0x20>
     178:	e51b3008 	ldr	r3, [fp, #-8]
     17c:	e1a00003 	mov	r0, r3
     180:	e28bd000 	add	sp, fp, #0
     184:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     188:	e12fff1e 	bx	lr

0000018c <strcmp>:
     18c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     190:	e28db000 	add	fp, sp, #0
     194:	e24dd00c 	sub	sp, sp, #12
     198:	e50b0008 	str	r0, [fp, #-8]
     19c:	e50b100c 	str	r1, [fp, #-12]
     1a0:	ea000005 	b	1bc <strcmp+0x30>
     1a4:	e51b3008 	ldr	r3, [fp, #-8]
     1a8:	e2833001 	add	r3, r3, #1
     1ac:	e50b3008 	str	r3, [fp, #-8]
     1b0:	e51b300c 	ldr	r3, [fp, #-12]
     1b4:	e2833001 	add	r3, r3, #1
     1b8:	e50b300c 	str	r3, [fp, #-12]
     1bc:	e51b3008 	ldr	r3, [fp, #-8]
     1c0:	e5d33000 	ldrb	r3, [r3]
     1c4:	e3530000 	cmp	r3, #0
     1c8:	0a000005 	beq	1e4 <strcmp+0x58>
     1cc:	e51b3008 	ldr	r3, [fp, #-8]
     1d0:	e5d32000 	ldrb	r2, [r3]
     1d4:	e51b300c 	ldr	r3, [fp, #-12]
     1d8:	e5d33000 	ldrb	r3, [r3]
     1dc:	e1520003 	cmp	r2, r3
     1e0:	0affffef 	beq	1a4 <strcmp+0x18>
     1e4:	e51b3008 	ldr	r3, [fp, #-8]
     1e8:	e5d33000 	ldrb	r3, [r3]
     1ec:	e1a02003 	mov	r2, r3
     1f0:	e51b300c 	ldr	r3, [fp, #-12]
     1f4:	e5d33000 	ldrb	r3, [r3]
     1f8:	e0423003 	sub	r3, r2, r3
     1fc:	e1a00003 	mov	r0, r3
     200:	e28bd000 	add	sp, fp, #0
     204:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     208:	e12fff1e 	bx	lr

0000020c <strlen>:
     20c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     210:	e28db000 	add	fp, sp, #0
     214:	e24dd014 	sub	sp, sp, #20
     218:	e50b0010 	str	r0, [fp, #-16]
     21c:	e3a03000 	mov	r3, #0
     220:	e50b3008 	str	r3, [fp, #-8]
     224:	ea000002 	b	234 <strlen+0x28>
     228:	e51b3008 	ldr	r3, [fp, #-8]
     22c:	e2833001 	add	r3, r3, #1
     230:	e50b3008 	str	r3, [fp, #-8]
     234:	e51b3008 	ldr	r3, [fp, #-8]
     238:	e51b2010 	ldr	r2, [fp, #-16]
     23c:	e0823003 	add	r3, r2, r3
     240:	e5d33000 	ldrb	r3, [r3]
     244:	e3530000 	cmp	r3, #0
     248:	1afffff6 	bne	228 <strlen+0x1c>
     24c:	e51b3008 	ldr	r3, [fp, #-8]
     250:	e1a00003 	mov	r0, r3
     254:	e28bd000 	add	sp, fp, #0
     258:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     25c:	e12fff1e 	bx	lr

00000260 <memset>:
     260:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     264:	e28db000 	add	fp, sp, #0
     268:	e24dd024 	sub	sp, sp, #36	@ 0x24
     26c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     270:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     274:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     278:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     27c:	e50b3008 	str	r3, [fp, #-8]
     280:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     284:	e54b300d 	strb	r3, [fp, #-13]
     288:	e55b200d 	ldrb	r2, [fp, #-13]
     28c:	e1a03002 	mov	r3, r2
     290:	e1a03403 	lsl	r3, r3, #8
     294:	e0833002 	add	r3, r3, r2
     298:	e1a03803 	lsl	r3, r3, #16
     29c:	e1a02003 	mov	r2, r3
     2a0:	e55b300d 	ldrb	r3, [fp, #-13]
     2a4:	e1a03403 	lsl	r3, r3, #8
     2a8:	e1822003 	orr	r2, r2, r3
     2ac:	e55b300d 	ldrb	r3, [fp, #-13]
     2b0:	e1823003 	orr	r3, r2, r3
     2b4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     2b8:	ea000008 	b	2e0 <memset+0x80>
     2bc:	e51b3008 	ldr	r3, [fp, #-8]
     2c0:	e55b200d 	ldrb	r2, [fp, #-13]
     2c4:	e5c32000 	strb	r2, [r3]
     2c8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2cc:	e2433001 	sub	r3, r3, #1
     2d0:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     2d4:	e51b3008 	ldr	r3, [fp, #-8]
     2d8:	e2833001 	add	r3, r3, #1
     2dc:	e50b3008 	str	r3, [fp, #-8]
     2e0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2e4:	e3530000 	cmp	r3, #0
     2e8:	0a000003 	beq	2fc <memset+0x9c>
     2ec:	e51b3008 	ldr	r3, [fp, #-8]
     2f0:	e2033003 	and	r3, r3, #3
     2f4:	e3530000 	cmp	r3, #0
     2f8:	1affffef 	bne	2bc <memset+0x5c>
     2fc:	e51b3008 	ldr	r3, [fp, #-8]
     300:	e50b300c 	str	r3, [fp, #-12]
     304:	ea000008 	b	32c <memset+0xcc>
     308:	e51b300c 	ldr	r3, [fp, #-12]
     30c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     310:	e5832000 	str	r2, [r3]
     314:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     318:	e2433004 	sub	r3, r3, #4
     31c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     320:	e51b300c 	ldr	r3, [fp, #-12]
     324:	e2833004 	add	r3, r3, #4
     328:	e50b300c 	str	r3, [fp, #-12]
     32c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     330:	e3530003 	cmp	r3, #3
     334:	8afffff3 	bhi	308 <memset+0xa8>
     338:	e51b300c 	ldr	r3, [fp, #-12]
     33c:	e50b3008 	str	r3, [fp, #-8]
     340:	ea000008 	b	368 <memset+0x108>
     344:	e51b3008 	ldr	r3, [fp, #-8]
     348:	e55b200d 	ldrb	r2, [fp, #-13]
     34c:	e5c32000 	strb	r2, [r3]
     350:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     354:	e2433001 	sub	r3, r3, #1
     358:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     35c:	e51b3008 	ldr	r3, [fp, #-8]
     360:	e2833001 	add	r3, r3, #1
     364:	e50b3008 	str	r3, [fp, #-8]
     368:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     36c:	e3530000 	cmp	r3, #0
     370:	1afffff3 	bne	344 <memset+0xe4>
     374:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     378:	e1a00003 	mov	r0, r3
     37c:	e28bd000 	add	sp, fp, #0
     380:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     384:	e12fff1e 	bx	lr

00000388 <gets>:
     388:	e92d4800 	push	{fp, lr}
     38c:	e28db004 	add	fp, sp, #4
     390:	e24dd018 	sub	sp, sp, #24
     394:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     398:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     39c:	e3a03000 	mov	r3, #0
     3a0:	e50b3008 	str	r3, [fp, #-8]
     3a4:	ea000016 	b	404 <gets+0x7c>
     3a8:	e24b300d 	sub	r3, fp, #13
     3ac:	e3a02001 	mov	r2, #1
     3b0:	e1a01003 	mov	r1, r3
     3b4:	e3a00000 	mov	r0, #0
     3b8:	eb0000e1 	bl	744 <read>
     3bc:	e50b000c 	str	r0, [fp, #-12]
     3c0:	e51b300c 	ldr	r3, [fp, #-12]
     3c4:	e3530000 	cmp	r3, #0
     3c8:	da000013 	ble	41c <gets+0x94>
     3cc:	e51b3008 	ldr	r3, [fp, #-8]
     3d0:	e2832001 	add	r2, r3, #1
     3d4:	e50b2008 	str	r2, [fp, #-8]
     3d8:	e1a02003 	mov	r2, r3
     3dc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3e0:	e0833002 	add	r3, r3, r2
     3e4:	e55b200d 	ldrb	r2, [fp, #-13]
     3e8:	e5c32000 	strb	r2, [r3]
     3ec:	e55b300d 	ldrb	r3, [fp, #-13]
     3f0:	e353000a 	cmp	r3, #10
     3f4:	0a000009 	beq	420 <gets+0x98>
     3f8:	e55b300d 	ldrb	r3, [fp, #-13]
     3fc:	e353000d 	cmp	r3, #13
     400:	0a000006 	beq	420 <gets+0x98>
     404:	e51b3008 	ldr	r3, [fp, #-8]
     408:	e2833001 	add	r3, r3, #1
     40c:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     410:	e1520003 	cmp	r2, r3
     414:	caffffe3 	bgt	3a8 <gets+0x20>
     418:	ea000000 	b	420 <gets+0x98>
     41c:	e1a00000 	nop			@ (mov r0, r0)
     420:	e51b3008 	ldr	r3, [fp, #-8]
     424:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     428:	e0823003 	add	r3, r2, r3
     42c:	e3a02000 	mov	r2, #0
     430:	e5c32000 	strb	r2, [r3]
     434:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     438:	e1a00003 	mov	r0, r3
     43c:	e24bd004 	sub	sp, fp, #4
     440:	e8bd8800 	pop	{fp, pc}

00000444 <stat>:
     444:	e92d4800 	push	{fp, lr}
     448:	e28db004 	add	fp, sp, #4
     44c:	e24dd010 	sub	sp, sp, #16
     450:	e50b0010 	str	r0, [fp, #-16]
     454:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     458:	e3a01000 	mov	r1, #0
     45c:	e51b0010 	ldr	r0, [fp, #-16]
     460:	eb0000e4 	bl	7f8 <open>
     464:	e50b0008 	str	r0, [fp, #-8]
     468:	e51b3008 	ldr	r3, [fp, #-8]
     46c:	e3530000 	cmp	r3, #0
     470:	aa000001 	bge	47c <stat+0x38>
     474:	e3e03000 	mvn	r3, #0
     478:	ea000006 	b	498 <stat+0x54>
     47c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     480:	e51b0008 	ldr	r0, [fp, #-8]
     484:	eb0000f6 	bl	864 <fstat>
     488:	e50b000c 	str	r0, [fp, #-12]
     48c:	e51b0008 	ldr	r0, [fp, #-8]
     490:	eb0000bd 	bl	78c <close>
     494:	e51b300c 	ldr	r3, [fp, #-12]
     498:	e1a00003 	mov	r0, r3
     49c:	e24bd004 	sub	sp, fp, #4
     4a0:	e8bd8800 	pop	{fp, pc}

000004a4 <atoi>:
     4a4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4a8:	e28db000 	add	fp, sp, #0
     4ac:	e24dd014 	sub	sp, sp, #20
     4b0:	e50b0010 	str	r0, [fp, #-16]
     4b4:	e3a03000 	mov	r3, #0
     4b8:	e50b3008 	str	r3, [fp, #-8]
     4bc:	ea00000c 	b	4f4 <atoi+0x50>
     4c0:	e51b2008 	ldr	r2, [fp, #-8]
     4c4:	e1a03002 	mov	r3, r2
     4c8:	e1a03103 	lsl	r3, r3, #2
     4cc:	e0833002 	add	r3, r3, r2
     4d0:	e1a03083 	lsl	r3, r3, #1
     4d4:	e1a01003 	mov	r1, r3
     4d8:	e51b3010 	ldr	r3, [fp, #-16]
     4dc:	e2832001 	add	r2, r3, #1
     4e0:	e50b2010 	str	r2, [fp, #-16]
     4e4:	e5d33000 	ldrb	r3, [r3]
     4e8:	e0813003 	add	r3, r1, r3
     4ec:	e2433030 	sub	r3, r3, #48	@ 0x30
     4f0:	e50b3008 	str	r3, [fp, #-8]
     4f4:	e51b3010 	ldr	r3, [fp, #-16]
     4f8:	e5d33000 	ldrb	r3, [r3]
     4fc:	e353002f 	cmp	r3, #47	@ 0x2f
     500:	9a000003 	bls	514 <atoi+0x70>
     504:	e51b3010 	ldr	r3, [fp, #-16]
     508:	e5d33000 	ldrb	r3, [r3]
     50c:	e3530039 	cmp	r3, #57	@ 0x39
     510:	9affffea 	bls	4c0 <atoi+0x1c>
     514:	e51b3008 	ldr	r3, [fp, #-8]
     518:	e1a00003 	mov	r0, r3
     51c:	e28bd000 	add	sp, fp, #0
     520:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     524:	e12fff1e 	bx	lr

00000528 <memmove>:
     528:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     52c:	e28db000 	add	fp, sp, #0
     530:	e24dd01c 	sub	sp, sp, #28
     534:	e50b0010 	str	r0, [fp, #-16]
     538:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     53c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     540:	e51b3010 	ldr	r3, [fp, #-16]
     544:	e50b3008 	str	r3, [fp, #-8]
     548:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     54c:	e50b300c 	str	r3, [fp, #-12]
     550:	ea000007 	b	574 <memmove+0x4c>
     554:	e51b200c 	ldr	r2, [fp, #-12]
     558:	e2823001 	add	r3, r2, #1
     55c:	e50b300c 	str	r3, [fp, #-12]
     560:	e51b3008 	ldr	r3, [fp, #-8]
     564:	e2831001 	add	r1, r3, #1
     568:	e50b1008 	str	r1, [fp, #-8]
     56c:	e5d22000 	ldrb	r2, [r2]
     570:	e5c32000 	strb	r2, [r3]
     574:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     578:	e2432001 	sub	r2, r3, #1
     57c:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     580:	e3530000 	cmp	r3, #0
     584:	cafffff2 	bgt	554 <memmove+0x2c>
     588:	e51b3010 	ldr	r3, [fp, #-16]
     58c:	e1a00003 	mov	r0, r3
     590:	e28bd000 	add	sp, fp, #0
     594:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     598:	e12fff1e 	bx	lr

0000059c <strncmp>:
     59c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     5a0:	e28db000 	add	fp, sp, #0
     5a4:	e24dd014 	sub	sp, sp, #20
     5a8:	e50b0008 	str	r0, [fp, #-8]
     5ac:	e50b100c 	str	r1, [fp, #-12]
     5b0:	e50b2010 	str	r2, [fp, #-16]
     5b4:	ea000008 	b	5dc <strncmp+0x40>
     5b8:	e51b3010 	ldr	r3, [fp, #-16]
     5bc:	e2433001 	sub	r3, r3, #1
     5c0:	e50b3010 	str	r3, [fp, #-16]
     5c4:	e51b3008 	ldr	r3, [fp, #-8]
     5c8:	e2833001 	add	r3, r3, #1
     5cc:	e50b3008 	str	r3, [fp, #-8]
     5d0:	e51b300c 	ldr	r3, [fp, #-12]
     5d4:	e2833001 	add	r3, r3, #1
     5d8:	e50b300c 	str	r3, [fp, #-12]
     5dc:	e51b3010 	ldr	r3, [fp, #-16]
     5e0:	e3530000 	cmp	r3, #0
     5e4:	0a000009 	beq	610 <strncmp+0x74>
     5e8:	e51b3008 	ldr	r3, [fp, #-8]
     5ec:	e5d33000 	ldrb	r3, [r3]
     5f0:	e3530000 	cmp	r3, #0
     5f4:	0a000005 	beq	610 <strncmp+0x74>
     5f8:	e51b3008 	ldr	r3, [fp, #-8]
     5fc:	e5d32000 	ldrb	r2, [r3]
     600:	e51b300c 	ldr	r3, [fp, #-12]
     604:	e5d33000 	ldrb	r3, [r3]
     608:	e1520003 	cmp	r2, r3
     60c:	0affffe9 	beq	5b8 <strncmp+0x1c>
     610:	e51b3010 	ldr	r3, [fp, #-16]
     614:	e3530000 	cmp	r3, #0
     618:	1a000001 	bne	624 <strncmp+0x88>
     61c:	e3a03000 	mov	r3, #0
     620:	ea000005 	b	63c <strncmp+0xa0>
     624:	e51b3008 	ldr	r3, [fp, #-8]
     628:	e5d33000 	ldrb	r3, [r3]
     62c:	e1a02003 	mov	r2, r3
     630:	e51b300c 	ldr	r3, [fp, #-12]
     634:	e5d33000 	ldrb	r3, [r3]
     638:	e0423003 	sub	r3, r2, r3
     63c:	e1a00003 	mov	r0, r3
     640:	e28bd000 	add	sp, fp, #0
     644:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     648:	e12fff1e 	bx	lr

0000064c <strchr>:
     64c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     650:	e28db000 	add	fp, sp, #0
     654:	e24dd00c 	sub	sp, sp, #12
     658:	e50b0008 	str	r0, [fp, #-8]
     65c:	e1a03001 	mov	r3, r1
     660:	e54b3009 	strb	r3, [fp, #-9]
     664:	ea000009 	b	690 <strchr+0x44>
     668:	e51b3008 	ldr	r3, [fp, #-8]
     66c:	e5d33000 	ldrb	r3, [r3]
     670:	e55b2009 	ldrb	r2, [fp, #-9]
     674:	e1520003 	cmp	r2, r3
     678:	1a000001 	bne	684 <strchr+0x38>
     67c:	e51b3008 	ldr	r3, [fp, #-8]
     680:	ea000007 	b	6a4 <strchr+0x58>
     684:	e51b3008 	ldr	r3, [fp, #-8]
     688:	e2833001 	add	r3, r3, #1
     68c:	e50b3008 	str	r3, [fp, #-8]
     690:	e51b3008 	ldr	r3, [fp, #-8]
     694:	e5d33000 	ldrb	r3, [r3]
     698:	e3530000 	cmp	r3, #0
     69c:	1afffff1 	bne	668 <strchr+0x1c>
     6a0:	e3a03000 	mov	r3, #0
     6a4:	e1a00003 	mov	r0, r3
     6a8:	e28bd000 	add	sp, fp, #0
     6ac:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     6b0:	e12fff1e 	bx	lr

000006b4 <fork>:
     6b4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6b8:	e1a04003 	mov	r4, r3
     6bc:	e1a03002 	mov	r3, r2
     6c0:	e1a02001 	mov	r2, r1
     6c4:	e1a01000 	mov	r1, r0
     6c8:	e3a00001 	mov	r0, #1
     6cc:	ef000000 	svc	0x00000000
     6d0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6d4:	e12fff1e 	bx	lr

000006d8 <exit>:
     6d8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6dc:	e1a04003 	mov	r4, r3
     6e0:	e1a03002 	mov	r3, r2
     6e4:	e1a02001 	mov	r2, r1
     6e8:	e1a01000 	mov	r1, r0
     6ec:	e3a00002 	mov	r0, #2
     6f0:	ef000000 	svc	0x00000000
     6f4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6f8:	e12fff1e 	bx	lr

000006fc <wait>:
     6fc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     700:	e1a04003 	mov	r4, r3
     704:	e1a03002 	mov	r3, r2
     708:	e1a02001 	mov	r2, r1
     70c:	e1a01000 	mov	r1, r0
     710:	e3a00003 	mov	r0, #3
     714:	ef000000 	svc	0x00000000
     718:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     71c:	e12fff1e 	bx	lr

00000720 <pipe>:
     720:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     724:	e1a04003 	mov	r4, r3
     728:	e1a03002 	mov	r3, r2
     72c:	e1a02001 	mov	r2, r1
     730:	e1a01000 	mov	r1, r0
     734:	e3a00004 	mov	r0, #4
     738:	ef000000 	svc	0x00000000
     73c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     740:	e12fff1e 	bx	lr

00000744 <read>:
     744:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     748:	e1a04003 	mov	r4, r3
     74c:	e1a03002 	mov	r3, r2
     750:	e1a02001 	mov	r2, r1
     754:	e1a01000 	mov	r1, r0
     758:	e3a00005 	mov	r0, #5
     75c:	ef000000 	svc	0x00000000
     760:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     764:	e12fff1e 	bx	lr

00000768 <write>:
     768:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     76c:	e1a04003 	mov	r4, r3
     770:	e1a03002 	mov	r3, r2
     774:	e1a02001 	mov	r2, r1
     778:	e1a01000 	mov	r1, r0
     77c:	e3a00010 	mov	r0, #16
     780:	ef000000 	svc	0x00000000
     784:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     788:	e12fff1e 	bx	lr

0000078c <close>:
     78c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     790:	e1a04003 	mov	r4, r3
     794:	e1a03002 	mov	r3, r2
     798:	e1a02001 	mov	r2, r1
     79c:	e1a01000 	mov	r1, r0
     7a0:	e3a00015 	mov	r0, #21
     7a4:	ef000000 	svc	0x00000000
     7a8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7ac:	e12fff1e 	bx	lr

000007b0 <kill>:
     7b0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7b4:	e1a04003 	mov	r4, r3
     7b8:	e1a03002 	mov	r3, r2
     7bc:	e1a02001 	mov	r2, r1
     7c0:	e1a01000 	mov	r1, r0
     7c4:	e3a00006 	mov	r0, #6
     7c8:	ef000000 	svc	0x00000000
     7cc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7d0:	e12fff1e 	bx	lr

000007d4 <exec>:
     7d4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7d8:	e1a04003 	mov	r4, r3
     7dc:	e1a03002 	mov	r3, r2
     7e0:	e1a02001 	mov	r2, r1
     7e4:	e1a01000 	mov	r1, r0
     7e8:	e3a00007 	mov	r0, #7
     7ec:	ef000000 	svc	0x00000000
     7f0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7f4:	e12fff1e 	bx	lr

000007f8 <open>:
     7f8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7fc:	e1a04003 	mov	r4, r3
     800:	e1a03002 	mov	r3, r2
     804:	e1a02001 	mov	r2, r1
     808:	e1a01000 	mov	r1, r0
     80c:	e3a0000f 	mov	r0, #15
     810:	ef000000 	svc	0x00000000
     814:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     818:	e12fff1e 	bx	lr

0000081c <mknod>:
     81c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     820:	e1a04003 	mov	r4, r3
     824:	e1a03002 	mov	r3, r2
     828:	e1a02001 	mov	r2, r1
     82c:	e1a01000 	mov	r1, r0
     830:	e3a00011 	mov	r0, #17
     834:	ef000000 	svc	0x00000000
     838:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     83c:	e12fff1e 	bx	lr

00000840 <unlink>:
     840:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     844:	e1a04003 	mov	r4, r3
     848:	e1a03002 	mov	r3, r2
     84c:	e1a02001 	mov	r2, r1
     850:	e1a01000 	mov	r1, r0
     854:	e3a00012 	mov	r0, #18
     858:	ef000000 	svc	0x00000000
     85c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     860:	e12fff1e 	bx	lr

00000864 <fstat>:
     864:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     868:	e1a04003 	mov	r4, r3
     86c:	e1a03002 	mov	r3, r2
     870:	e1a02001 	mov	r2, r1
     874:	e1a01000 	mov	r1, r0
     878:	e3a00008 	mov	r0, #8
     87c:	ef000000 	svc	0x00000000
     880:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     884:	e12fff1e 	bx	lr

00000888 <link>:
     888:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     88c:	e1a04003 	mov	r4, r3
     890:	e1a03002 	mov	r3, r2
     894:	e1a02001 	mov	r2, r1
     898:	e1a01000 	mov	r1, r0
     89c:	e3a00013 	mov	r0, #19
     8a0:	ef000000 	svc	0x00000000
     8a4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8a8:	e12fff1e 	bx	lr

000008ac <mkdir>:
     8ac:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8b0:	e1a04003 	mov	r4, r3
     8b4:	e1a03002 	mov	r3, r2
     8b8:	e1a02001 	mov	r2, r1
     8bc:	e1a01000 	mov	r1, r0
     8c0:	e3a00014 	mov	r0, #20
     8c4:	ef000000 	svc	0x00000000
     8c8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8cc:	e12fff1e 	bx	lr

000008d0 <chdir>:
     8d0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8d4:	e1a04003 	mov	r4, r3
     8d8:	e1a03002 	mov	r3, r2
     8dc:	e1a02001 	mov	r2, r1
     8e0:	e1a01000 	mov	r1, r0
     8e4:	e3a00009 	mov	r0, #9
     8e8:	ef000000 	svc	0x00000000
     8ec:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8f0:	e12fff1e 	bx	lr

000008f4 <dup>:
     8f4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8f8:	e1a04003 	mov	r4, r3
     8fc:	e1a03002 	mov	r3, r2
     900:	e1a02001 	mov	r2, r1
     904:	e1a01000 	mov	r1, r0
     908:	e3a0000a 	mov	r0, #10
     90c:	ef000000 	svc	0x00000000
     910:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     914:	e12fff1e 	bx	lr

00000918 <getpid>:
     918:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     91c:	e1a04003 	mov	r4, r3
     920:	e1a03002 	mov	r3, r2
     924:	e1a02001 	mov	r2, r1
     928:	e1a01000 	mov	r1, r0
     92c:	e3a0000b 	mov	r0, #11
     930:	ef000000 	svc	0x00000000
     934:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     938:	e12fff1e 	bx	lr

0000093c <sbrk>:
     93c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     940:	e1a04003 	mov	r4, r3
     944:	e1a03002 	mov	r3, r2
     948:	e1a02001 	mov	r2, r1
     94c:	e1a01000 	mov	r1, r0
     950:	e3a0000c 	mov	r0, #12
     954:	ef000000 	svc	0x00000000
     958:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     95c:	e12fff1e 	bx	lr

00000960 <sleep>:
     960:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     964:	e1a04003 	mov	r4, r3
     968:	e1a03002 	mov	r3, r2
     96c:	e1a02001 	mov	r2, r1
     970:	e1a01000 	mov	r1, r0
     974:	e3a0000d 	mov	r0, #13
     978:	ef000000 	svc	0x00000000
     97c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     980:	e12fff1e 	bx	lr

00000984 <uptime>:
     984:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     988:	e1a04003 	mov	r4, r3
     98c:	e1a03002 	mov	r3, r2
     990:	e1a02001 	mov	r2, r1
     994:	e1a01000 	mov	r1, r0
     998:	e3a0000e 	mov	r0, #14
     99c:	ef000000 	svc	0x00000000
     9a0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9a4:	e12fff1e 	bx	lr

000009a8 <getprocinfo>:
     9a8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9ac:	e1a04003 	mov	r4, r3
     9b0:	e1a03002 	mov	r3, r2
     9b4:	e1a02001 	mov	r2, r1
     9b8:	e1a01000 	mov	r1, r0
     9bc:	e3a00019 	mov	r0, #25
     9c0:	ef000000 	svc	0x00000000
     9c4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9c8:	e12fff1e 	bx	lr

000009cc <settickets>:
     9cc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9d0:	e1a04003 	mov	r4, r3
     9d4:	e1a03002 	mov	r3, r2
     9d8:	e1a02001 	mov	r2, r1
     9dc:	e1a01000 	mov	r1, r0
     9e0:	e3a00017 	mov	r0, #23
     9e4:	ef000000 	svc	0x00000000
     9e8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9ec:	e12fff1e 	bx	lr

000009f0 <getpinfo>:
     9f0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9f4:	e1a04003 	mov	r4, r3
     9f8:	e1a03002 	mov	r3, r2
     9fc:	e1a02001 	mov	r2, r1
     a00:	e1a01000 	mov	r1, r0
     a04:	e3a00016 	mov	r0, #22
     a08:	ef000000 	svc	0x00000000
     a0c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a10:	e12fff1e 	bx	lr

00000a14 <srand>:
     a14:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a18:	e1a04003 	mov	r4, r3
     a1c:	e1a03002 	mov	r3, r2
     a20:	e1a02001 	mov	r2, r1
     a24:	e1a01000 	mov	r1, r0
     a28:	e3a00018 	mov	r0, #24
     a2c:	ef000000 	svc	0x00000000
     a30:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a34:	e12fff1e 	bx	lr

00000a38 <putc>:
     a38:	e92d4800 	push	{fp, lr}
     a3c:	e28db004 	add	fp, sp, #4
     a40:	e24dd008 	sub	sp, sp, #8
     a44:	e50b0008 	str	r0, [fp, #-8]
     a48:	e1a03001 	mov	r3, r1
     a4c:	e54b3009 	strb	r3, [fp, #-9]
     a50:	e24b3009 	sub	r3, fp, #9
     a54:	e3a02001 	mov	r2, #1
     a58:	e1a01003 	mov	r1, r3
     a5c:	e51b0008 	ldr	r0, [fp, #-8]
     a60:	ebffff40 	bl	768 <write>
     a64:	e1a00000 	nop			@ (mov r0, r0)
     a68:	e24bd004 	sub	sp, fp, #4
     a6c:	e8bd8800 	pop	{fp, pc}

00000a70 <printint>:
     a70:	e92d4800 	push	{fp, lr}
     a74:	e28db004 	add	fp, sp, #4
     a78:	e24dd030 	sub	sp, sp, #48	@ 0x30
     a7c:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     a80:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     a84:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     a88:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     a8c:	e3a03000 	mov	r3, #0
     a90:	e50b300c 	str	r3, [fp, #-12]
     a94:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     a98:	e3530000 	cmp	r3, #0
     a9c:	0a000008 	beq	ac4 <printint+0x54>
     aa0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     aa4:	e3530000 	cmp	r3, #0
     aa8:	aa000005 	bge	ac4 <printint+0x54>
     aac:	e3a03001 	mov	r3, #1
     ab0:	e50b300c 	str	r3, [fp, #-12]
     ab4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     ab8:	e2633000 	rsb	r3, r3, #0
     abc:	e50b3010 	str	r3, [fp, #-16]
     ac0:	ea000001 	b	acc <printint+0x5c>
     ac4:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     ac8:	e50b3010 	str	r3, [fp, #-16]
     acc:	e3a03000 	mov	r3, #0
     ad0:	e50b3008 	str	r3, [fp, #-8]
     ad4:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     ad8:	e51b3010 	ldr	r3, [fp, #-16]
     adc:	e1a01002 	mov	r1, r2
     ae0:	e1a00003 	mov	r0, r3
     ae4:	eb0001d5 	bl	1240 <__aeabi_uidivmod>
     ae8:	e1a03001 	mov	r3, r1
     aec:	e1a01003 	mov	r1, r3
     af0:	e51b3008 	ldr	r3, [fp, #-8]
     af4:	e2832001 	add	r2, r3, #1
     af8:	e50b2008 	str	r2, [fp, #-8]
     afc:	e59f20a0 	ldr	r2, [pc, #160]	@ ba4 <printint+0x134>
     b00:	e7d22001 	ldrb	r2, [r2, r1]
     b04:	e2433004 	sub	r3, r3, #4
     b08:	e083300b 	add	r3, r3, fp
     b0c:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     b10:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     b14:	e1a01003 	mov	r1, r3
     b18:	e51b0010 	ldr	r0, [fp, #-16]
     b1c:	eb00018a 	bl	114c <__udivsi3>
     b20:	e1a03000 	mov	r3, r0
     b24:	e50b3010 	str	r3, [fp, #-16]
     b28:	e51b3010 	ldr	r3, [fp, #-16]
     b2c:	e3530000 	cmp	r3, #0
     b30:	1affffe7 	bne	ad4 <printint+0x64>
     b34:	e51b300c 	ldr	r3, [fp, #-12]
     b38:	e3530000 	cmp	r3, #0
     b3c:	0a00000e 	beq	b7c <printint+0x10c>
     b40:	e51b3008 	ldr	r3, [fp, #-8]
     b44:	e2832001 	add	r2, r3, #1
     b48:	e50b2008 	str	r2, [fp, #-8]
     b4c:	e2433004 	sub	r3, r3, #4
     b50:	e083300b 	add	r3, r3, fp
     b54:	e3a0202d 	mov	r2, #45	@ 0x2d
     b58:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     b5c:	ea000006 	b	b7c <printint+0x10c>
     b60:	e24b2020 	sub	r2, fp, #32
     b64:	e51b3008 	ldr	r3, [fp, #-8]
     b68:	e0823003 	add	r3, r2, r3
     b6c:	e5d33000 	ldrb	r3, [r3]
     b70:	e1a01003 	mov	r1, r3
     b74:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     b78:	ebffffae 	bl	a38 <putc>
     b7c:	e51b3008 	ldr	r3, [fp, #-8]
     b80:	e2433001 	sub	r3, r3, #1
     b84:	e50b3008 	str	r3, [fp, #-8]
     b88:	e51b3008 	ldr	r3, [fp, #-8]
     b8c:	e3530000 	cmp	r3, #0
     b90:	aafffff2 	bge	b60 <printint+0xf0>
     b94:	e1a00000 	nop			@ (mov r0, r0)
     b98:	e1a00000 	nop			@ (mov r0, r0)
     b9c:	e24bd004 	sub	sp, fp, #4
     ba0:	e8bd8800 	pop	{fp, pc}
     ba4:	0000126c 	.word	0x0000126c

00000ba8 <printf>:
     ba8:	e92d000e 	push	{r1, r2, r3}
     bac:	e92d4800 	push	{fp, lr}
     bb0:	e28db004 	add	fp, sp, #4
     bb4:	e24dd024 	sub	sp, sp, #36	@ 0x24
     bb8:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     bbc:	e3a03000 	mov	r3, #0
     bc0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     bc4:	e28b3008 	add	r3, fp, #8
     bc8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     bcc:	e3a03000 	mov	r3, #0
     bd0:	e50b3010 	str	r3, [fp, #-16]
     bd4:	ea000074 	b	dac <printf+0x204>
     bd8:	e59b2004 	ldr	r2, [fp, #4]
     bdc:	e51b3010 	ldr	r3, [fp, #-16]
     be0:	e0823003 	add	r3, r2, r3
     be4:	e5d33000 	ldrb	r3, [r3]
     be8:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     bec:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     bf0:	e3530000 	cmp	r3, #0
     bf4:	1a00000b 	bne	c28 <printf+0x80>
     bf8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bfc:	e3530025 	cmp	r3, #37	@ 0x25
     c00:	1a000002 	bne	c10 <printf+0x68>
     c04:	e3a03025 	mov	r3, #37	@ 0x25
     c08:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     c0c:	ea000063 	b	da0 <printf+0x1f8>
     c10:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c14:	e6ef3073 	uxtb	r3, r3
     c18:	e1a01003 	mov	r1, r3
     c1c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c20:	ebffff84 	bl	a38 <putc>
     c24:	ea00005d 	b	da0 <printf+0x1f8>
     c28:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     c2c:	e3530025 	cmp	r3, #37	@ 0x25
     c30:	1a00005a 	bne	da0 <printf+0x1f8>
     c34:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c38:	e3530064 	cmp	r3, #100	@ 0x64
     c3c:	1a00000a 	bne	c6c <printf+0xc4>
     c40:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c44:	e5933000 	ldr	r3, [r3]
     c48:	e1a01003 	mov	r1, r3
     c4c:	e3a03001 	mov	r3, #1
     c50:	e3a0200a 	mov	r2, #10
     c54:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c58:	ebffff84 	bl	a70 <printint>
     c5c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c60:	e2833004 	add	r3, r3, #4
     c64:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c68:	ea00004a 	b	d98 <printf+0x1f0>
     c6c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c70:	e3530078 	cmp	r3, #120	@ 0x78
     c74:	0a000002 	beq	c84 <printf+0xdc>
     c78:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c7c:	e3530070 	cmp	r3, #112	@ 0x70
     c80:	1a00000a 	bne	cb0 <printf+0x108>
     c84:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c88:	e5933000 	ldr	r3, [r3]
     c8c:	e1a01003 	mov	r1, r3
     c90:	e3a03000 	mov	r3, #0
     c94:	e3a02010 	mov	r2, #16
     c98:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c9c:	ebffff73 	bl	a70 <printint>
     ca0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ca4:	e2833004 	add	r3, r3, #4
     ca8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     cac:	ea000039 	b	d98 <printf+0x1f0>
     cb0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cb4:	e3530073 	cmp	r3, #115	@ 0x73
     cb8:	1a000018 	bne	d20 <printf+0x178>
     cbc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cc0:	e5933000 	ldr	r3, [r3]
     cc4:	e50b300c 	str	r3, [fp, #-12]
     cc8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ccc:	e2833004 	add	r3, r3, #4
     cd0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     cd4:	e51b300c 	ldr	r3, [fp, #-12]
     cd8:	e3530000 	cmp	r3, #0
     cdc:	1a00000a 	bne	d0c <printf+0x164>
     ce0:	e59f30f4 	ldr	r3, [pc, #244]	@ ddc <printf+0x234>
     ce4:	e50b300c 	str	r3, [fp, #-12]
     ce8:	ea000007 	b	d0c <printf+0x164>
     cec:	e51b300c 	ldr	r3, [fp, #-12]
     cf0:	e5d33000 	ldrb	r3, [r3]
     cf4:	e1a01003 	mov	r1, r3
     cf8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cfc:	ebffff4d 	bl	a38 <putc>
     d00:	e51b300c 	ldr	r3, [fp, #-12]
     d04:	e2833001 	add	r3, r3, #1
     d08:	e50b300c 	str	r3, [fp, #-12]
     d0c:	e51b300c 	ldr	r3, [fp, #-12]
     d10:	e5d33000 	ldrb	r3, [r3]
     d14:	e3530000 	cmp	r3, #0
     d18:	1afffff3 	bne	cec <printf+0x144>
     d1c:	ea00001d 	b	d98 <printf+0x1f0>
     d20:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d24:	e3530063 	cmp	r3, #99	@ 0x63
     d28:	1a000009 	bne	d54 <printf+0x1ac>
     d2c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d30:	e5933000 	ldr	r3, [r3]
     d34:	e6ef3073 	uxtb	r3, r3
     d38:	e1a01003 	mov	r1, r3
     d3c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d40:	ebffff3c 	bl	a38 <putc>
     d44:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d48:	e2833004 	add	r3, r3, #4
     d4c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d50:	ea000010 	b	d98 <printf+0x1f0>
     d54:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d58:	e3530025 	cmp	r3, #37	@ 0x25
     d5c:	1a000005 	bne	d78 <printf+0x1d0>
     d60:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d64:	e6ef3073 	uxtb	r3, r3
     d68:	e1a01003 	mov	r1, r3
     d6c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d70:	ebffff30 	bl	a38 <putc>
     d74:	ea000007 	b	d98 <printf+0x1f0>
     d78:	e3a01025 	mov	r1, #37	@ 0x25
     d7c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d80:	ebffff2c 	bl	a38 <putc>
     d84:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d88:	e6ef3073 	uxtb	r3, r3
     d8c:	e1a01003 	mov	r1, r3
     d90:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d94:	ebffff27 	bl	a38 <putc>
     d98:	e3a03000 	mov	r3, #0
     d9c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     da0:	e51b3010 	ldr	r3, [fp, #-16]
     da4:	e2833001 	add	r3, r3, #1
     da8:	e50b3010 	str	r3, [fp, #-16]
     dac:	e59b2004 	ldr	r2, [fp, #4]
     db0:	e51b3010 	ldr	r3, [fp, #-16]
     db4:	e0823003 	add	r3, r2, r3
     db8:	e5d33000 	ldrb	r3, [r3]
     dbc:	e3530000 	cmp	r3, #0
     dc0:	1affff84 	bne	bd8 <printf+0x30>
     dc4:	e1a00000 	nop			@ (mov r0, r0)
     dc8:	e1a00000 	nop			@ (mov r0, r0)
     dcc:	e24bd004 	sub	sp, fp, #4
     dd0:	e8bd4800 	pop	{fp, lr}
     dd4:	e28dd00c 	add	sp, sp, #12
     dd8:	e12fff1e 	bx	lr
     ddc:	00001264 	.word	0x00001264

00000de0 <free>:
     de0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     de4:	e28db000 	add	fp, sp, #0
     de8:	e24dd014 	sub	sp, sp, #20
     dec:	e50b0010 	str	r0, [fp, #-16]
     df0:	e51b3010 	ldr	r3, [fp, #-16]
     df4:	e2433008 	sub	r3, r3, #8
     df8:	e50b300c 	str	r3, [fp, #-12]
     dfc:	e59f3154 	ldr	r3, [pc, #340]	@ f58 <free+0x178>
     e00:	e5933000 	ldr	r3, [r3]
     e04:	e50b3008 	str	r3, [fp, #-8]
     e08:	ea000010 	b	e50 <free+0x70>
     e0c:	e51b3008 	ldr	r3, [fp, #-8]
     e10:	e5933000 	ldr	r3, [r3]
     e14:	e51b2008 	ldr	r2, [fp, #-8]
     e18:	e1520003 	cmp	r2, r3
     e1c:	3a000008 	bcc	e44 <free+0x64>
     e20:	e51b200c 	ldr	r2, [fp, #-12]
     e24:	e51b3008 	ldr	r3, [fp, #-8]
     e28:	e1520003 	cmp	r2, r3
     e2c:	8a000010 	bhi	e74 <free+0x94>
     e30:	e51b3008 	ldr	r3, [fp, #-8]
     e34:	e5933000 	ldr	r3, [r3]
     e38:	e51b200c 	ldr	r2, [fp, #-12]
     e3c:	e1520003 	cmp	r2, r3
     e40:	3a00000b 	bcc	e74 <free+0x94>
     e44:	e51b3008 	ldr	r3, [fp, #-8]
     e48:	e5933000 	ldr	r3, [r3]
     e4c:	e50b3008 	str	r3, [fp, #-8]
     e50:	e51b200c 	ldr	r2, [fp, #-12]
     e54:	e51b3008 	ldr	r3, [fp, #-8]
     e58:	e1520003 	cmp	r2, r3
     e5c:	9affffea 	bls	e0c <free+0x2c>
     e60:	e51b3008 	ldr	r3, [fp, #-8]
     e64:	e5933000 	ldr	r3, [r3]
     e68:	e51b200c 	ldr	r2, [fp, #-12]
     e6c:	e1520003 	cmp	r2, r3
     e70:	2affffe5 	bcs	e0c <free+0x2c>
     e74:	e51b300c 	ldr	r3, [fp, #-12]
     e78:	e5933004 	ldr	r3, [r3, #4]
     e7c:	e1a03183 	lsl	r3, r3, #3
     e80:	e51b200c 	ldr	r2, [fp, #-12]
     e84:	e0822003 	add	r2, r2, r3
     e88:	e51b3008 	ldr	r3, [fp, #-8]
     e8c:	e5933000 	ldr	r3, [r3]
     e90:	e1520003 	cmp	r2, r3
     e94:	1a00000d 	bne	ed0 <free+0xf0>
     e98:	e51b300c 	ldr	r3, [fp, #-12]
     e9c:	e5932004 	ldr	r2, [r3, #4]
     ea0:	e51b3008 	ldr	r3, [fp, #-8]
     ea4:	e5933000 	ldr	r3, [r3]
     ea8:	e5933004 	ldr	r3, [r3, #4]
     eac:	e0822003 	add	r2, r2, r3
     eb0:	e51b300c 	ldr	r3, [fp, #-12]
     eb4:	e5832004 	str	r2, [r3, #4]
     eb8:	e51b3008 	ldr	r3, [fp, #-8]
     ebc:	e5933000 	ldr	r3, [r3]
     ec0:	e5932000 	ldr	r2, [r3]
     ec4:	e51b300c 	ldr	r3, [fp, #-12]
     ec8:	e5832000 	str	r2, [r3]
     ecc:	ea000003 	b	ee0 <free+0x100>
     ed0:	e51b3008 	ldr	r3, [fp, #-8]
     ed4:	e5932000 	ldr	r2, [r3]
     ed8:	e51b300c 	ldr	r3, [fp, #-12]
     edc:	e5832000 	str	r2, [r3]
     ee0:	e51b3008 	ldr	r3, [fp, #-8]
     ee4:	e5933004 	ldr	r3, [r3, #4]
     ee8:	e1a03183 	lsl	r3, r3, #3
     eec:	e51b2008 	ldr	r2, [fp, #-8]
     ef0:	e0823003 	add	r3, r2, r3
     ef4:	e51b200c 	ldr	r2, [fp, #-12]
     ef8:	e1520003 	cmp	r2, r3
     efc:	1a00000b 	bne	f30 <free+0x150>
     f00:	e51b3008 	ldr	r3, [fp, #-8]
     f04:	e5932004 	ldr	r2, [r3, #4]
     f08:	e51b300c 	ldr	r3, [fp, #-12]
     f0c:	e5933004 	ldr	r3, [r3, #4]
     f10:	e0822003 	add	r2, r2, r3
     f14:	e51b3008 	ldr	r3, [fp, #-8]
     f18:	e5832004 	str	r2, [r3, #4]
     f1c:	e51b300c 	ldr	r3, [fp, #-12]
     f20:	e5932000 	ldr	r2, [r3]
     f24:	e51b3008 	ldr	r3, [fp, #-8]
     f28:	e5832000 	str	r2, [r3]
     f2c:	ea000002 	b	f3c <free+0x15c>
     f30:	e51b3008 	ldr	r3, [fp, #-8]
     f34:	e51b200c 	ldr	r2, [fp, #-12]
     f38:	e5832000 	str	r2, [r3]
     f3c:	e59f2014 	ldr	r2, [pc, #20]	@ f58 <free+0x178>
     f40:	e51b3008 	ldr	r3, [fp, #-8]
     f44:	e5823000 	str	r3, [r2]
     f48:	e1a00000 	nop			@ (mov r0, r0)
     f4c:	e28bd000 	add	sp, fp, #0
     f50:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     f54:	e12fff1e 	bx	lr
     f58:	00001288 	.word	0x00001288

00000f5c <morecore>:
     f5c:	e92d4800 	push	{fp, lr}
     f60:	e28db004 	add	fp, sp, #4
     f64:	e24dd010 	sub	sp, sp, #16
     f68:	e50b0010 	str	r0, [fp, #-16]
     f6c:	e51b3010 	ldr	r3, [fp, #-16]
     f70:	e3530a01 	cmp	r3, #4096	@ 0x1000
     f74:	2a000001 	bcs	f80 <morecore+0x24>
     f78:	e3a03a01 	mov	r3, #4096	@ 0x1000
     f7c:	e50b3010 	str	r3, [fp, #-16]
     f80:	e51b3010 	ldr	r3, [fp, #-16]
     f84:	e1a03183 	lsl	r3, r3, #3
     f88:	e1a00003 	mov	r0, r3
     f8c:	ebfffe6a 	bl	93c <sbrk>
     f90:	e50b0008 	str	r0, [fp, #-8]
     f94:	e51b3008 	ldr	r3, [fp, #-8]
     f98:	e3730001 	cmn	r3, #1
     f9c:	1a000001 	bne	fa8 <morecore+0x4c>
     fa0:	e3a03000 	mov	r3, #0
     fa4:	ea00000a 	b	fd4 <morecore+0x78>
     fa8:	e51b3008 	ldr	r3, [fp, #-8]
     fac:	e50b300c 	str	r3, [fp, #-12]
     fb0:	e51b300c 	ldr	r3, [fp, #-12]
     fb4:	e51b2010 	ldr	r2, [fp, #-16]
     fb8:	e5832004 	str	r2, [r3, #4]
     fbc:	e51b300c 	ldr	r3, [fp, #-12]
     fc0:	e2833008 	add	r3, r3, #8
     fc4:	e1a00003 	mov	r0, r3
     fc8:	ebffff84 	bl	de0 <free>
     fcc:	e59f300c 	ldr	r3, [pc, #12]	@ fe0 <morecore+0x84>
     fd0:	e5933000 	ldr	r3, [r3]
     fd4:	e1a00003 	mov	r0, r3
     fd8:	e24bd004 	sub	sp, fp, #4
     fdc:	e8bd8800 	pop	{fp, pc}
     fe0:	00001288 	.word	0x00001288

00000fe4 <malloc>:
     fe4:	e92d4800 	push	{fp, lr}
     fe8:	e28db004 	add	fp, sp, #4
     fec:	e24dd018 	sub	sp, sp, #24
     ff0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     ff4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ff8:	e2833007 	add	r3, r3, #7
     ffc:	e1a031a3 	lsr	r3, r3, #3
    1000:	e2833001 	add	r3, r3, #1
    1004:	e50b3010 	str	r3, [fp, #-16]
    1008:	e59f3134 	ldr	r3, [pc, #308]	@ 1144 <malloc+0x160>
    100c:	e5933000 	ldr	r3, [r3]
    1010:	e50b300c 	str	r3, [fp, #-12]
    1014:	e51b300c 	ldr	r3, [fp, #-12]
    1018:	e3530000 	cmp	r3, #0
    101c:	1a00000b 	bne	1050 <malloc+0x6c>
    1020:	e59f3120 	ldr	r3, [pc, #288]	@ 1148 <malloc+0x164>
    1024:	e50b300c 	str	r3, [fp, #-12]
    1028:	e59f2114 	ldr	r2, [pc, #276]	@ 1144 <malloc+0x160>
    102c:	e51b300c 	ldr	r3, [fp, #-12]
    1030:	e5823000 	str	r3, [r2]
    1034:	e59f3108 	ldr	r3, [pc, #264]	@ 1144 <malloc+0x160>
    1038:	e5933000 	ldr	r3, [r3]
    103c:	e59f2104 	ldr	r2, [pc, #260]	@ 1148 <malloc+0x164>
    1040:	e5823000 	str	r3, [r2]
    1044:	e59f30fc 	ldr	r3, [pc, #252]	@ 1148 <malloc+0x164>
    1048:	e3a02000 	mov	r2, #0
    104c:	e5832004 	str	r2, [r3, #4]
    1050:	e51b300c 	ldr	r3, [fp, #-12]
    1054:	e5933000 	ldr	r3, [r3]
    1058:	e50b3008 	str	r3, [fp, #-8]
    105c:	e51b3008 	ldr	r3, [fp, #-8]
    1060:	e5933004 	ldr	r3, [r3, #4]
    1064:	e51b2010 	ldr	r2, [fp, #-16]
    1068:	e1520003 	cmp	r2, r3
    106c:	8a00001e 	bhi	10ec <malloc+0x108>
    1070:	e51b3008 	ldr	r3, [fp, #-8]
    1074:	e5933004 	ldr	r3, [r3, #4]
    1078:	e51b2010 	ldr	r2, [fp, #-16]
    107c:	e1520003 	cmp	r2, r3
    1080:	1a000004 	bne	1098 <malloc+0xb4>
    1084:	e51b3008 	ldr	r3, [fp, #-8]
    1088:	e5932000 	ldr	r2, [r3]
    108c:	e51b300c 	ldr	r3, [fp, #-12]
    1090:	e5832000 	str	r2, [r3]
    1094:	ea00000e 	b	10d4 <malloc+0xf0>
    1098:	e51b3008 	ldr	r3, [fp, #-8]
    109c:	e5932004 	ldr	r2, [r3, #4]
    10a0:	e51b3010 	ldr	r3, [fp, #-16]
    10a4:	e0422003 	sub	r2, r2, r3
    10a8:	e51b3008 	ldr	r3, [fp, #-8]
    10ac:	e5832004 	str	r2, [r3, #4]
    10b0:	e51b3008 	ldr	r3, [fp, #-8]
    10b4:	e5933004 	ldr	r3, [r3, #4]
    10b8:	e1a03183 	lsl	r3, r3, #3
    10bc:	e51b2008 	ldr	r2, [fp, #-8]
    10c0:	e0823003 	add	r3, r2, r3
    10c4:	e50b3008 	str	r3, [fp, #-8]
    10c8:	e51b3008 	ldr	r3, [fp, #-8]
    10cc:	e51b2010 	ldr	r2, [fp, #-16]
    10d0:	e5832004 	str	r2, [r3, #4]
    10d4:	e59f2068 	ldr	r2, [pc, #104]	@ 1144 <malloc+0x160>
    10d8:	e51b300c 	ldr	r3, [fp, #-12]
    10dc:	e5823000 	str	r3, [r2]
    10e0:	e51b3008 	ldr	r3, [fp, #-8]
    10e4:	e2833008 	add	r3, r3, #8
    10e8:	ea000012 	b	1138 <malloc+0x154>
    10ec:	e59f3050 	ldr	r3, [pc, #80]	@ 1144 <malloc+0x160>
    10f0:	e5933000 	ldr	r3, [r3]
    10f4:	e51b2008 	ldr	r2, [fp, #-8]
    10f8:	e1520003 	cmp	r2, r3
    10fc:	1a000007 	bne	1120 <malloc+0x13c>
    1100:	e51b0010 	ldr	r0, [fp, #-16]
    1104:	ebffff94 	bl	f5c <morecore>
    1108:	e50b0008 	str	r0, [fp, #-8]
    110c:	e51b3008 	ldr	r3, [fp, #-8]
    1110:	e3530000 	cmp	r3, #0
    1114:	1a000001 	bne	1120 <malloc+0x13c>
    1118:	e3a03000 	mov	r3, #0
    111c:	ea000005 	b	1138 <malloc+0x154>
    1120:	e51b3008 	ldr	r3, [fp, #-8]
    1124:	e50b300c 	str	r3, [fp, #-12]
    1128:	e51b3008 	ldr	r3, [fp, #-8]
    112c:	e5933000 	ldr	r3, [r3]
    1130:	e50b3008 	str	r3, [fp, #-8]
    1134:	eaffffc8 	b	105c <malloc+0x78>
    1138:	e1a00003 	mov	r0, r3
    113c:	e24bd004 	sub	sp, fp, #4
    1140:	e8bd8800 	pop	{fp, pc}
    1144:	00001288 	.word	0x00001288
    1148:	00001280 	.word	0x00001280

0000114c <__udivsi3>:
    114c:	e2512001 	subs	r2, r1, #1
    1150:	012fff1e 	bxeq	lr
    1154:	3a000036 	bcc	1234 <__udivsi3+0xe8>
    1158:	e1500001 	cmp	r0, r1
    115c:	9a000022 	bls	11ec <__udivsi3+0xa0>
    1160:	e1110002 	tst	r1, r2
    1164:	0a000023 	beq	11f8 <__udivsi3+0xac>
    1168:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    116c:	01a01181 	lsleq	r1, r1, #3
    1170:	03a03008 	moveq	r3, #8
    1174:	13a03001 	movne	r3, #1
    1178:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    117c:	31510000 	cmpcc	r1, r0
    1180:	31a01201 	lslcc	r1, r1, #4
    1184:	31a03203 	lslcc	r3, r3, #4
    1188:	3afffffa 	bcc	1178 <__udivsi3+0x2c>
    118c:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1190:	31510000 	cmpcc	r1, r0
    1194:	31a01081 	lslcc	r1, r1, #1
    1198:	31a03083 	lslcc	r3, r3, #1
    119c:	3afffffa 	bcc	118c <__udivsi3+0x40>
    11a0:	e3a02000 	mov	r2, #0
    11a4:	e1500001 	cmp	r0, r1
    11a8:	20400001 	subcs	r0, r0, r1
    11ac:	21822003 	orrcs	r2, r2, r3
    11b0:	e15000a1 	cmp	r0, r1, lsr #1
    11b4:	204000a1 	subcs	r0, r0, r1, lsr #1
    11b8:	218220a3 	orrcs	r2, r2, r3, lsr #1
    11bc:	e1500121 	cmp	r0, r1, lsr #2
    11c0:	20400121 	subcs	r0, r0, r1, lsr #2
    11c4:	21822123 	orrcs	r2, r2, r3, lsr #2
    11c8:	e15001a1 	cmp	r0, r1, lsr #3
    11cc:	204001a1 	subcs	r0, r0, r1, lsr #3
    11d0:	218221a3 	orrcs	r2, r2, r3, lsr #3
    11d4:	e3500000 	cmp	r0, #0
    11d8:	11b03223 	lsrsne	r3, r3, #4
    11dc:	11a01221 	lsrne	r1, r1, #4
    11e0:	1affffef 	bne	11a4 <__udivsi3+0x58>
    11e4:	e1a00002 	mov	r0, r2
    11e8:	e12fff1e 	bx	lr
    11ec:	03a00001 	moveq	r0, #1
    11f0:	13a00000 	movne	r0, #0
    11f4:	e12fff1e 	bx	lr
    11f8:	e3510801 	cmp	r1, #65536	@ 0x10000
    11fc:	21a01821 	lsrcs	r1, r1, #16
    1200:	23a02010 	movcs	r2, #16
    1204:	33a02000 	movcc	r2, #0
    1208:	e3510c01 	cmp	r1, #256	@ 0x100
    120c:	21a01421 	lsrcs	r1, r1, #8
    1210:	22822008 	addcs	r2, r2, #8
    1214:	e3510010 	cmp	r1, #16
    1218:	21a01221 	lsrcs	r1, r1, #4
    121c:	22822004 	addcs	r2, r2, #4
    1220:	e3510004 	cmp	r1, #4
    1224:	82822003 	addhi	r2, r2, #3
    1228:	908220a1 	addls	r2, r2, r1, lsr #1
    122c:	e1a00230 	lsr	r0, r0, r2
    1230:	e12fff1e 	bx	lr
    1234:	e3500000 	cmp	r0, #0
    1238:	13e00000 	mvnne	r0, #0
    123c:	ea000007 	b	1260 <__aeabi_idiv0>

00001240 <__aeabi_uidivmod>:
    1240:	e3510000 	cmp	r1, #0
    1244:	0afffffa 	beq	1234 <__udivsi3+0xe8>
    1248:	e92d4003 	push	{r0, r1, lr}
    124c:	ebffffbe 	bl	114c <__udivsi3>
    1250:	e8bd4006 	pop	{r1, r2, lr}
    1254:	e0030092 	mul	r3, r2, r0
    1258:	e0411003 	sub	r1, r1, r3
    125c:	e12fff1e 	bx	lr

00001260 <__aeabi_idiv0>:
    1260:	e12fff1e 	bx	lr
