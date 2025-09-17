
_cat:     file format elf32-littlearm


Disassembly of section .text:

00000000 <cat>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd010 	sub	sp, sp, #16
       c:	e50b0010 	str	r0, [fp, #-16]
      10:	ea000003 	b	24 <cat+0x24>
      14:	e51b2008 	ldr	r2, [fp, #-8]
      18:	e59f104c 	ldr	r1, [pc, #76]	@ 6c <cat+0x6c>
      1c:	e3a00001 	mov	r0, #1
      20:	eb0001d3 	bl	774 <write>
      24:	e3a02c02 	mov	r2, #512	@ 0x200
      28:	e59f103c 	ldr	r1, [pc, #60]	@ 6c <cat+0x6c>
      2c:	e51b0010 	ldr	r0, [fp, #-16]
      30:	eb0001c6 	bl	750 <read>
      34:	e50b0008 	str	r0, [fp, #-8]
      38:	e51b3008 	ldr	r3, [fp, #-8]
      3c:	e3530000 	cmp	r3, #0
      40:	cafffff3 	bgt	14 <cat+0x14>
      44:	e51b3008 	ldr	r3, [fp, #-8]
      48:	e3530000 	cmp	r3, #0
      4c:	aa000003 	bge	60 <cat+0x60>
      50:	e59f1018 	ldr	r1, [pc, #24]	@ 70 <cat+0x70>
      54:	e3a00001 	mov	r0, #1
      58:	eb0002d5 	bl	bb4 <printf>
      5c:	eb0001a0 	bl	6e4 <exit>
      60:	e1a00000 	nop			@ (mov r0, r0)
      64:	e24bd004 	sub	sp, fp, #4
      68:	e8bd8800 	pop	{fp, pc}
      6c:	000012b8 	.word	0x000012b8
      70:	00001270 	.word	0x00001270

00000074 <main>:
      74:	e92d4800 	push	{fp, lr}
      78:	e28db004 	add	fp, sp, #4
      7c:	e24dd010 	sub	sp, sp, #16
      80:	e50b0010 	str	r0, [fp, #-16]
      84:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
      88:	e51b3010 	ldr	r3, [fp, #-16]
      8c:	e3530001 	cmp	r3, #1
      90:	ca000002 	bgt	a0 <main+0x2c>
      94:	e3a00000 	mov	r0, #0
      98:	ebffffd8 	bl	0 <cat>
      9c:	eb000190 	bl	6e4 <exit>
      a0:	e3a03001 	mov	r3, #1
      a4:	e50b3008 	str	r3, [fp, #-8]
      a8:	ea00001c 	b	120 <main+0xac>
      ac:	e51b3008 	ldr	r3, [fp, #-8]
      b0:	e1a03103 	lsl	r3, r3, #2
      b4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
      b8:	e0823003 	add	r3, r2, r3
      bc:	e5933000 	ldr	r3, [r3]
      c0:	e3a01000 	mov	r1, #0
      c4:	e1a00003 	mov	r0, r3
      c8:	eb0001cd 	bl	804 <open>
      cc:	e50b000c 	str	r0, [fp, #-12]
      d0:	e51b300c 	ldr	r3, [fp, #-12]
      d4:	e3530000 	cmp	r3, #0
      d8:	aa000009 	bge	104 <main+0x90>
      dc:	e51b3008 	ldr	r3, [fp, #-8]
      e0:	e1a03103 	lsl	r3, r3, #2
      e4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
      e8:	e0823003 	add	r3, r2, r3
      ec:	e5933000 	ldr	r3, [r3]
      f0:	e1a02003 	mov	r2, r3
      f4:	e59f1038 	ldr	r1, [pc, #56]	@ 134 <main+0xc0>
      f8:	e3a00001 	mov	r0, #1
      fc:	eb0002ac 	bl	bb4 <printf>
     100:	eb000177 	bl	6e4 <exit>
     104:	e51b000c 	ldr	r0, [fp, #-12]
     108:	ebffffbc 	bl	0 <cat>
     10c:	e51b000c 	ldr	r0, [fp, #-12]
     110:	eb0001a0 	bl	798 <close>
     114:	e51b3008 	ldr	r3, [fp, #-8]
     118:	e2833001 	add	r3, r3, #1
     11c:	e50b3008 	str	r3, [fp, #-8]
     120:	e51b2008 	ldr	r2, [fp, #-8]
     124:	e51b3010 	ldr	r3, [fp, #-16]
     128:	e1520003 	cmp	r2, r3
     12c:	baffffde 	blt	ac <main+0x38>
     130:	eb00016b 	bl	6e4 <exit>
     134:	00001284 	.word	0x00001284

00000138 <strcpy>:
     138:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     13c:	e28db000 	add	fp, sp, #0
     140:	e24dd014 	sub	sp, sp, #20
     144:	e50b0010 	str	r0, [fp, #-16]
     148:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     14c:	e51b3010 	ldr	r3, [fp, #-16]
     150:	e50b3008 	str	r3, [fp, #-8]
     154:	e1a00000 	nop			@ (mov r0, r0)
     158:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     15c:	e2823001 	add	r3, r2, #1
     160:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     164:	e51b3010 	ldr	r3, [fp, #-16]
     168:	e2831001 	add	r1, r3, #1
     16c:	e50b1010 	str	r1, [fp, #-16]
     170:	e5d22000 	ldrb	r2, [r2]
     174:	e5c32000 	strb	r2, [r3]
     178:	e5d33000 	ldrb	r3, [r3]
     17c:	e3530000 	cmp	r3, #0
     180:	1afffff4 	bne	158 <strcpy+0x20>
     184:	e51b3008 	ldr	r3, [fp, #-8]
     188:	e1a00003 	mov	r0, r3
     18c:	e28bd000 	add	sp, fp, #0
     190:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     194:	e12fff1e 	bx	lr

00000198 <strcmp>:
     198:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     19c:	e28db000 	add	fp, sp, #0
     1a0:	e24dd00c 	sub	sp, sp, #12
     1a4:	e50b0008 	str	r0, [fp, #-8]
     1a8:	e50b100c 	str	r1, [fp, #-12]
     1ac:	ea000005 	b	1c8 <strcmp+0x30>
     1b0:	e51b3008 	ldr	r3, [fp, #-8]
     1b4:	e2833001 	add	r3, r3, #1
     1b8:	e50b3008 	str	r3, [fp, #-8]
     1bc:	e51b300c 	ldr	r3, [fp, #-12]
     1c0:	e2833001 	add	r3, r3, #1
     1c4:	e50b300c 	str	r3, [fp, #-12]
     1c8:	e51b3008 	ldr	r3, [fp, #-8]
     1cc:	e5d33000 	ldrb	r3, [r3]
     1d0:	e3530000 	cmp	r3, #0
     1d4:	0a000005 	beq	1f0 <strcmp+0x58>
     1d8:	e51b3008 	ldr	r3, [fp, #-8]
     1dc:	e5d32000 	ldrb	r2, [r3]
     1e0:	e51b300c 	ldr	r3, [fp, #-12]
     1e4:	e5d33000 	ldrb	r3, [r3]
     1e8:	e1520003 	cmp	r2, r3
     1ec:	0affffef 	beq	1b0 <strcmp+0x18>
     1f0:	e51b3008 	ldr	r3, [fp, #-8]
     1f4:	e5d33000 	ldrb	r3, [r3]
     1f8:	e1a02003 	mov	r2, r3
     1fc:	e51b300c 	ldr	r3, [fp, #-12]
     200:	e5d33000 	ldrb	r3, [r3]
     204:	e0423003 	sub	r3, r2, r3
     208:	e1a00003 	mov	r0, r3
     20c:	e28bd000 	add	sp, fp, #0
     210:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     214:	e12fff1e 	bx	lr

00000218 <strlen>:
     218:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     21c:	e28db000 	add	fp, sp, #0
     220:	e24dd014 	sub	sp, sp, #20
     224:	e50b0010 	str	r0, [fp, #-16]
     228:	e3a03000 	mov	r3, #0
     22c:	e50b3008 	str	r3, [fp, #-8]
     230:	ea000002 	b	240 <strlen+0x28>
     234:	e51b3008 	ldr	r3, [fp, #-8]
     238:	e2833001 	add	r3, r3, #1
     23c:	e50b3008 	str	r3, [fp, #-8]
     240:	e51b3008 	ldr	r3, [fp, #-8]
     244:	e51b2010 	ldr	r2, [fp, #-16]
     248:	e0823003 	add	r3, r2, r3
     24c:	e5d33000 	ldrb	r3, [r3]
     250:	e3530000 	cmp	r3, #0
     254:	1afffff6 	bne	234 <strlen+0x1c>
     258:	e51b3008 	ldr	r3, [fp, #-8]
     25c:	e1a00003 	mov	r0, r3
     260:	e28bd000 	add	sp, fp, #0
     264:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     268:	e12fff1e 	bx	lr

0000026c <memset>:
     26c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     270:	e28db000 	add	fp, sp, #0
     274:	e24dd024 	sub	sp, sp, #36	@ 0x24
     278:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     27c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     280:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     284:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     288:	e50b3008 	str	r3, [fp, #-8]
     28c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     290:	e54b300d 	strb	r3, [fp, #-13]
     294:	e55b200d 	ldrb	r2, [fp, #-13]
     298:	e1a03002 	mov	r3, r2
     29c:	e1a03403 	lsl	r3, r3, #8
     2a0:	e0833002 	add	r3, r3, r2
     2a4:	e1a03803 	lsl	r3, r3, #16
     2a8:	e1a02003 	mov	r2, r3
     2ac:	e55b300d 	ldrb	r3, [fp, #-13]
     2b0:	e1a03403 	lsl	r3, r3, #8
     2b4:	e1822003 	orr	r2, r2, r3
     2b8:	e55b300d 	ldrb	r3, [fp, #-13]
     2bc:	e1823003 	orr	r3, r2, r3
     2c0:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     2c4:	ea000008 	b	2ec <memset+0x80>
     2c8:	e51b3008 	ldr	r3, [fp, #-8]
     2cc:	e55b200d 	ldrb	r2, [fp, #-13]
     2d0:	e5c32000 	strb	r2, [r3]
     2d4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2d8:	e2433001 	sub	r3, r3, #1
     2dc:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     2e0:	e51b3008 	ldr	r3, [fp, #-8]
     2e4:	e2833001 	add	r3, r3, #1
     2e8:	e50b3008 	str	r3, [fp, #-8]
     2ec:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2f0:	e3530000 	cmp	r3, #0
     2f4:	0a000003 	beq	308 <memset+0x9c>
     2f8:	e51b3008 	ldr	r3, [fp, #-8]
     2fc:	e2033003 	and	r3, r3, #3
     300:	e3530000 	cmp	r3, #0
     304:	1affffef 	bne	2c8 <memset+0x5c>
     308:	e51b3008 	ldr	r3, [fp, #-8]
     30c:	e50b300c 	str	r3, [fp, #-12]
     310:	ea000008 	b	338 <memset+0xcc>
     314:	e51b300c 	ldr	r3, [fp, #-12]
     318:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     31c:	e5832000 	str	r2, [r3]
     320:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     324:	e2433004 	sub	r3, r3, #4
     328:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     32c:	e51b300c 	ldr	r3, [fp, #-12]
     330:	e2833004 	add	r3, r3, #4
     334:	e50b300c 	str	r3, [fp, #-12]
     338:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     33c:	e3530003 	cmp	r3, #3
     340:	8afffff3 	bhi	314 <memset+0xa8>
     344:	e51b300c 	ldr	r3, [fp, #-12]
     348:	e50b3008 	str	r3, [fp, #-8]
     34c:	ea000008 	b	374 <memset+0x108>
     350:	e51b3008 	ldr	r3, [fp, #-8]
     354:	e55b200d 	ldrb	r2, [fp, #-13]
     358:	e5c32000 	strb	r2, [r3]
     35c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     360:	e2433001 	sub	r3, r3, #1
     364:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     368:	e51b3008 	ldr	r3, [fp, #-8]
     36c:	e2833001 	add	r3, r3, #1
     370:	e50b3008 	str	r3, [fp, #-8]
     374:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     378:	e3530000 	cmp	r3, #0
     37c:	1afffff3 	bne	350 <memset+0xe4>
     380:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     384:	e1a00003 	mov	r0, r3
     388:	e28bd000 	add	sp, fp, #0
     38c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     390:	e12fff1e 	bx	lr

00000394 <gets>:
     394:	e92d4800 	push	{fp, lr}
     398:	e28db004 	add	fp, sp, #4
     39c:	e24dd018 	sub	sp, sp, #24
     3a0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     3a4:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     3a8:	e3a03000 	mov	r3, #0
     3ac:	e50b3008 	str	r3, [fp, #-8]
     3b0:	ea000016 	b	410 <gets+0x7c>
     3b4:	e24b300d 	sub	r3, fp, #13
     3b8:	e3a02001 	mov	r2, #1
     3bc:	e1a01003 	mov	r1, r3
     3c0:	e3a00000 	mov	r0, #0
     3c4:	eb0000e1 	bl	750 <read>
     3c8:	e50b000c 	str	r0, [fp, #-12]
     3cc:	e51b300c 	ldr	r3, [fp, #-12]
     3d0:	e3530000 	cmp	r3, #0
     3d4:	da000013 	ble	428 <gets+0x94>
     3d8:	e51b3008 	ldr	r3, [fp, #-8]
     3dc:	e2832001 	add	r2, r3, #1
     3e0:	e50b2008 	str	r2, [fp, #-8]
     3e4:	e1a02003 	mov	r2, r3
     3e8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3ec:	e0833002 	add	r3, r3, r2
     3f0:	e55b200d 	ldrb	r2, [fp, #-13]
     3f4:	e5c32000 	strb	r2, [r3]
     3f8:	e55b300d 	ldrb	r3, [fp, #-13]
     3fc:	e353000a 	cmp	r3, #10
     400:	0a000009 	beq	42c <gets+0x98>
     404:	e55b300d 	ldrb	r3, [fp, #-13]
     408:	e353000d 	cmp	r3, #13
     40c:	0a000006 	beq	42c <gets+0x98>
     410:	e51b3008 	ldr	r3, [fp, #-8]
     414:	e2833001 	add	r3, r3, #1
     418:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     41c:	e1520003 	cmp	r2, r3
     420:	caffffe3 	bgt	3b4 <gets+0x20>
     424:	ea000000 	b	42c <gets+0x98>
     428:	e1a00000 	nop			@ (mov r0, r0)
     42c:	e51b3008 	ldr	r3, [fp, #-8]
     430:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     434:	e0823003 	add	r3, r2, r3
     438:	e3a02000 	mov	r2, #0
     43c:	e5c32000 	strb	r2, [r3]
     440:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     444:	e1a00003 	mov	r0, r3
     448:	e24bd004 	sub	sp, fp, #4
     44c:	e8bd8800 	pop	{fp, pc}

00000450 <stat>:
     450:	e92d4800 	push	{fp, lr}
     454:	e28db004 	add	fp, sp, #4
     458:	e24dd010 	sub	sp, sp, #16
     45c:	e50b0010 	str	r0, [fp, #-16]
     460:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     464:	e3a01000 	mov	r1, #0
     468:	e51b0010 	ldr	r0, [fp, #-16]
     46c:	eb0000e4 	bl	804 <open>
     470:	e50b0008 	str	r0, [fp, #-8]
     474:	e51b3008 	ldr	r3, [fp, #-8]
     478:	e3530000 	cmp	r3, #0
     47c:	aa000001 	bge	488 <stat+0x38>
     480:	e3e03000 	mvn	r3, #0
     484:	ea000006 	b	4a4 <stat+0x54>
     488:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     48c:	e51b0008 	ldr	r0, [fp, #-8]
     490:	eb0000f6 	bl	870 <fstat>
     494:	e50b000c 	str	r0, [fp, #-12]
     498:	e51b0008 	ldr	r0, [fp, #-8]
     49c:	eb0000bd 	bl	798 <close>
     4a0:	e51b300c 	ldr	r3, [fp, #-12]
     4a4:	e1a00003 	mov	r0, r3
     4a8:	e24bd004 	sub	sp, fp, #4
     4ac:	e8bd8800 	pop	{fp, pc}

000004b0 <atoi>:
     4b0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4b4:	e28db000 	add	fp, sp, #0
     4b8:	e24dd014 	sub	sp, sp, #20
     4bc:	e50b0010 	str	r0, [fp, #-16]
     4c0:	e3a03000 	mov	r3, #0
     4c4:	e50b3008 	str	r3, [fp, #-8]
     4c8:	ea00000c 	b	500 <atoi+0x50>
     4cc:	e51b2008 	ldr	r2, [fp, #-8]
     4d0:	e1a03002 	mov	r3, r2
     4d4:	e1a03103 	lsl	r3, r3, #2
     4d8:	e0833002 	add	r3, r3, r2
     4dc:	e1a03083 	lsl	r3, r3, #1
     4e0:	e1a01003 	mov	r1, r3
     4e4:	e51b3010 	ldr	r3, [fp, #-16]
     4e8:	e2832001 	add	r2, r3, #1
     4ec:	e50b2010 	str	r2, [fp, #-16]
     4f0:	e5d33000 	ldrb	r3, [r3]
     4f4:	e0813003 	add	r3, r1, r3
     4f8:	e2433030 	sub	r3, r3, #48	@ 0x30
     4fc:	e50b3008 	str	r3, [fp, #-8]
     500:	e51b3010 	ldr	r3, [fp, #-16]
     504:	e5d33000 	ldrb	r3, [r3]
     508:	e353002f 	cmp	r3, #47	@ 0x2f
     50c:	9a000003 	bls	520 <atoi+0x70>
     510:	e51b3010 	ldr	r3, [fp, #-16]
     514:	e5d33000 	ldrb	r3, [r3]
     518:	e3530039 	cmp	r3, #57	@ 0x39
     51c:	9affffea 	bls	4cc <atoi+0x1c>
     520:	e51b3008 	ldr	r3, [fp, #-8]
     524:	e1a00003 	mov	r0, r3
     528:	e28bd000 	add	sp, fp, #0
     52c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     530:	e12fff1e 	bx	lr

00000534 <memmove>:
     534:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     538:	e28db000 	add	fp, sp, #0
     53c:	e24dd01c 	sub	sp, sp, #28
     540:	e50b0010 	str	r0, [fp, #-16]
     544:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     548:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     54c:	e51b3010 	ldr	r3, [fp, #-16]
     550:	e50b3008 	str	r3, [fp, #-8]
     554:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     558:	e50b300c 	str	r3, [fp, #-12]
     55c:	ea000007 	b	580 <memmove+0x4c>
     560:	e51b200c 	ldr	r2, [fp, #-12]
     564:	e2823001 	add	r3, r2, #1
     568:	e50b300c 	str	r3, [fp, #-12]
     56c:	e51b3008 	ldr	r3, [fp, #-8]
     570:	e2831001 	add	r1, r3, #1
     574:	e50b1008 	str	r1, [fp, #-8]
     578:	e5d22000 	ldrb	r2, [r2]
     57c:	e5c32000 	strb	r2, [r3]
     580:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     584:	e2432001 	sub	r2, r3, #1
     588:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     58c:	e3530000 	cmp	r3, #0
     590:	cafffff2 	bgt	560 <memmove+0x2c>
     594:	e51b3010 	ldr	r3, [fp, #-16]
     598:	e1a00003 	mov	r0, r3
     59c:	e28bd000 	add	sp, fp, #0
     5a0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     5a4:	e12fff1e 	bx	lr

000005a8 <strncmp>:
     5a8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     5ac:	e28db000 	add	fp, sp, #0
     5b0:	e24dd014 	sub	sp, sp, #20
     5b4:	e50b0008 	str	r0, [fp, #-8]
     5b8:	e50b100c 	str	r1, [fp, #-12]
     5bc:	e50b2010 	str	r2, [fp, #-16]
     5c0:	ea000008 	b	5e8 <strncmp+0x40>
     5c4:	e51b3010 	ldr	r3, [fp, #-16]
     5c8:	e2433001 	sub	r3, r3, #1
     5cc:	e50b3010 	str	r3, [fp, #-16]
     5d0:	e51b3008 	ldr	r3, [fp, #-8]
     5d4:	e2833001 	add	r3, r3, #1
     5d8:	e50b3008 	str	r3, [fp, #-8]
     5dc:	e51b300c 	ldr	r3, [fp, #-12]
     5e0:	e2833001 	add	r3, r3, #1
     5e4:	e50b300c 	str	r3, [fp, #-12]
     5e8:	e51b3010 	ldr	r3, [fp, #-16]
     5ec:	e3530000 	cmp	r3, #0
     5f0:	0a000009 	beq	61c <strncmp+0x74>
     5f4:	e51b3008 	ldr	r3, [fp, #-8]
     5f8:	e5d33000 	ldrb	r3, [r3]
     5fc:	e3530000 	cmp	r3, #0
     600:	0a000005 	beq	61c <strncmp+0x74>
     604:	e51b3008 	ldr	r3, [fp, #-8]
     608:	e5d32000 	ldrb	r2, [r3]
     60c:	e51b300c 	ldr	r3, [fp, #-12]
     610:	e5d33000 	ldrb	r3, [r3]
     614:	e1520003 	cmp	r2, r3
     618:	0affffe9 	beq	5c4 <strncmp+0x1c>
     61c:	e51b3010 	ldr	r3, [fp, #-16]
     620:	e3530000 	cmp	r3, #0
     624:	1a000001 	bne	630 <strncmp+0x88>
     628:	e3a03000 	mov	r3, #0
     62c:	ea000005 	b	648 <strncmp+0xa0>
     630:	e51b3008 	ldr	r3, [fp, #-8]
     634:	e5d33000 	ldrb	r3, [r3]
     638:	e1a02003 	mov	r2, r3
     63c:	e51b300c 	ldr	r3, [fp, #-12]
     640:	e5d33000 	ldrb	r3, [r3]
     644:	e0423003 	sub	r3, r2, r3
     648:	e1a00003 	mov	r0, r3
     64c:	e28bd000 	add	sp, fp, #0
     650:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     654:	e12fff1e 	bx	lr

00000658 <strchr>:
     658:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     65c:	e28db000 	add	fp, sp, #0
     660:	e24dd00c 	sub	sp, sp, #12
     664:	e50b0008 	str	r0, [fp, #-8]
     668:	e1a03001 	mov	r3, r1
     66c:	e54b3009 	strb	r3, [fp, #-9]
     670:	ea000009 	b	69c <strchr+0x44>
     674:	e51b3008 	ldr	r3, [fp, #-8]
     678:	e5d33000 	ldrb	r3, [r3]
     67c:	e55b2009 	ldrb	r2, [fp, #-9]
     680:	e1520003 	cmp	r2, r3
     684:	1a000001 	bne	690 <strchr+0x38>
     688:	e51b3008 	ldr	r3, [fp, #-8]
     68c:	ea000007 	b	6b0 <strchr+0x58>
     690:	e51b3008 	ldr	r3, [fp, #-8]
     694:	e2833001 	add	r3, r3, #1
     698:	e50b3008 	str	r3, [fp, #-8]
     69c:	e51b3008 	ldr	r3, [fp, #-8]
     6a0:	e5d33000 	ldrb	r3, [r3]
     6a4:	e3530000 	cmp	r3, #0
     6a8:	1afffff1 	bne	674 <strchr+0x1c>
     6ac:	e3a03000 	mov	r3, #0
     6b0:	e1a00003 	mov	r0, r3
     6b4:	e28bd000 	add	sp, fp, #0
     6b8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     6bc:	e12fff1e 	bx	lr

000006c0 <fork>:
     6c0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6c4:	e1a04003 	mov	r4, r3
     6c8:	e1a03002 	mov	r3, r2
     6cc:	e1a02001 	mov	r2, r1
     6d0:	e1a01000 	mov	r1, r0
     6d4:	e3a00001 	mov	r0, #1
     6d8:	ef000000 	svc	0x00000000
     6dc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6e0:	e12fff1e 	bx	lr

000006e4 <exit>:
     6e4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6e8:	e1a04003 	mov	r4, r3
     6ec:	e1a03002 	mov	r3, r2
     6f0:	e1a02001 	mov	r2, r1
     6f4:	e1a01000 	mov	r1, r0
     6f8:	e3a00002 	mov	r0, #2
     6fc:	ef000000 	svc	0x00000000
     700:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     704:	e12fff1e 	bx	lr

00000708 <wait>:
     708:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     70c:	e1a04003 	mov	r4, r3
     710:	e1a03002 	mov	r3, r2
     714:	e1a02001 	mov	r2, r1
     718:	e1a01000 	mov	r1, r0
     71c:	e3a00003 	mov	r0, #3
     720:	ef000000 	svc	0x00000000
     724:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     728:	e12fff1e 	bx	lr

0000072c <pipe>:
     72c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     730:	e1a04003 	mov	r4, r3
     734:	e1a03002 	mov	r3, r2
     738:	e1a02001 	mov	r2, r1
     73c:	e1a01000 	mov	r1, r0
     740:	e3a00004 	mov	r0, #4
     744:	ef000000 	svc	0x00000000
     748:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     74c:	e12fff1e 	bx	lr

00000750 <read>:
     750:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     754:	e1a04003 	mov	r4, r3
     758:	e1a03002 	mov	r3, r2
     75c:	e1a02001 	mov	r2, r1
     760:	e1a01000 	mov	r1, r0
     764:	e3a00005 	mov	r0, #5
     768:	ef000000 	svc	0x00000000
     76c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     770:	e12fff1e 	bx	lr

00000774 <write>:
     774:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     778:	e1a04003 	mov	r4, r3
     77c:	e1a03002 	mov	r3, r2
     780:	e1a02001 	mov	r2, r1
     784:	e1a01000 	mov	r1, r0
     788:	e3a00010 	mov	r0, #16
     78c:	ef000000 	svc	0x00000000
     790:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     794:	e12fff1e 	bx	lr

00000798 <close>:
     798:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     79c:	e1a04003 	mov	r4, r3
     7a0:	e1a03002 	mov	r3, r2
     7a4:	e1a02001 	mov	r2, r1
     7a8:	e1a01000 	mov	r1, r0
     7ac:	e3a00015 	mov	r0, #21
     7b0:	ef000000 	svc	0x00000000
     7b4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7b8:	e12fff1e 	bx	lr

000007bc <kill>:
     7bc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7c0:	e1a04003 	mov	r4, r3
     7c4:	e1a03002 	mov	r3, r2
     7c8:	e1a02001 	mov	r2, r1
     7cc:	e1a01000 	mov	r1, r0
     7d0:	e3a00006 	mov	r0, #6
     7d4:	ef000000 	svc	0x00000000
     7d8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7dc:	e12fff1e 	bx	lr

000007e0 <exec>:
     7e0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7e4:	e1a04003 	mov	r4, r3
     7e8:	e1a03002 	mov	r3, r2
     7ec:	e1a02001 	mov	r2, r1
     7f0:	e1a01000 	mov	r1, r0
     7f4:	e3a00007 	mov	r0, #7
     7f8:	ef000000 	svc	0x00000000
     7fc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     800:	e12fff1e 	bx	lr

00000804 <open>:
     804:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     808:	e1a04003 	mov	r4, r3
     80c:	e1a03002 	mov	r3, r2
     810:	e1a02001 	mov	r2, r1
     814:	e1a01000 	mov	r1, r0
     818:	e3a0000f 	mov	r0, #15
     81c:	ef000000 	svc	0x00000000
     820:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     824:	e12fff1e 	bx	lr

00000828 <mknod>:
     828:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     82c:	e1a04003 	mov	r4, r3
     830:	e1a03002 	mov	r3, r2
     834:	e1a02001 	mov	r2, r1
     838:	e1a01000 	mov	r1, r0
     83c:	e3a00011 	mov	r0, #17
     840:	ef000000 	svc	0x00000000
     844:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     848:	e12fff1e 	bx	lr

0000084c <unlink>:
     84c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     850:	e1a04003 	mov	r4, r3
     854:	e1a03002 	mov	r3, r2
     858:	e1a02001 	mov	r2, r1
     85c:	e1a01000 	mov	r1, r0
     860:	e3a00012 	mov	r0, #18
     864:	ef000000 	svc	0x00000000
     868:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     86c:	e12fff1e 	bx	lr

00000870 <fstat>:
     870:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     874:	e1a04003 	mov	r4, r3
     878:	e1a03002 	mov	r3, r2
     87c:	e1a02001 	mov	r2, r1
     880:	e1a01000 	mov	r1, r0
     884:	e3a00008 	mov	r0, #8
     888:	ef000000 	svc	0x00000000
     88c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     890:	e12fff1e 	bx	lr

00000894 <link>:
     894:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     898:	e1a04003 	mov	r4, r3
     89c:	e1a03002 	mov	r3, r2
     8a0:	e1a02001 	mov	r2, r1
     8a4:	e1a01000 	mov	r1, r0
     8a8:	e3a00013 	mov	r0, #19
     8ac:	ef000000 	svc	0x00000000
     8b0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8b4:	e12fff1e 	bx	lr

000008b8 <mkdir>:
     8b8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8bc:	e1a04003 	mov	r4, r3
     8c0:	e1a03002 	mov	r3, r2
     8c4:	e1a02001 	mov	r2, r1
     8c8:	e1a01000 	mov	r1, r0
     8cc:	e3a00014 	mov	r0, #20
     8d0:	ef000000 	svc	0x00000000
     8d4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8d8:	e12fff1e 	bx	lr

000008dc <chdir>:
     8dc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8e0:	e1a04003 	mov	r4, r3
     8e4:	e1a03002 	mov	r3, r2
     8e8:	e1a02001 	mov	r2, r1
     8ec:	e1a01000 	mov	r1, r0
     8f0:	e3a00009 	mov	r0, #9
     8f4:	ef000000 	svc	0x00000000
     8f8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8fc:	e12fff1e 	bx	lr

00000900 <dup>:
     900:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     904:	e1a04003 	mov	r4, r3
     908:	e1a03002 	mov	r3, r2
     90c:	e1a02001 	mov	r2, r1
     910:	e1a01000 	mov	r1, r0
     914:	e3a0000a 	mov	r0, #10
     918:	ef000000 	svc	0x00000000
     91c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     920:	e12fff1e 	bx	lr

00000924 <getpid>:
     924:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     928:	e1a04003 	mov	r4, r3
     92c:	e1a03002 	mov	r3, r2
     930:	e1a02001 	mov	r2, r1
     934:	e1a01000 	mov	r1, r0
     938:	e3a0000b 	mov	r0, #11
     93c:	ef000000 	svc	0x00000000
     940:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     944:	e12fff1e 	bx	lr

00000948 <sbrk>:
     948:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     94c:	e1a04003 	mov	r4, r3
     950:	e1a03002 	mov	r3, r2
     954:	e1a02001 	mov	r2, r1
     958:	e1a01000 	mov	r1, r0
     95c:	e3a0000c 	mov	r0, #12
     960:	ef000000 	svc	0x00000000
     964:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     968:	e12fff1e 	bx	lr

0000096c <sleep>:
     96c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     970:	e1a04003 	mov	r4, r3
     974:	e1a03002 	mov	r3, r2
     978:	e1a02001 	mov	r2, r1
     97c:	e1a01000 	mov	r1, r0
     980:	e3a0000d 	mov	r0, #13
     984:	ef000000 	svc	0x00000000
     988:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     98c:	e12fff1e 	bx	lr

00000990 <uptime>:
     990:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     994:	e1a04003 	mov	r4, r3
     998:	e1a03002 	mov	r3, r2
     99c:	e1a02001 	mov	r2, r1
     9a0:	e1a01000 	mov	r1, r0
     9a4:	e3a0000e 	mov	r0, #14
     9a8:	ef000000 	svc	0x00000000
     9ac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9b0:	e12fff1e 	bx	lr

000009b4 <getprocinfo>:
     9b4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9b8:	e1a04003 	mov	r4, r3
     9bc:	e1a03002 	mov	r3, r2
     9c0:	e1a02001 	mov	r2, r1
     9c4:	e1a01000 	mov	r1, r0
     9c8:	e3a00019 	mov	r0, #25
     9cc:	ef000000 	svc	0x00000000
     9d0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9d4:	e12fff1e 	bx	lr

000009d8 <settickets>:
     9d8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9dc:	e1a04003 	mov	r4, r3
     9e0:	e1a03002 	mov	r3, r2
     9e4:	e1a02001 	mov	r2, r1
     9e8:	e1a01000 	mov	r1, r0
     9ec:	e3a00017 	mov	r0, #23
     9f0:	ef000000 	svc	0x00000000
     9f4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9f8:	e12fff1e 	bx	lr

000009fc <getpinfo>:
     9fc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a00:	e1a04003 	mov	r4, r3
     a04:	e1a03002 	mov	r3, r2
     a08:	e1a02001 	mov	r2, r1
     a0c:	e1a01000 	mov	r1, r0
     a10:	e3a00016 	mov	r0, #22
     a14:	ef000000 	svc	0x00000000
     a18:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a1c:	e12fff1e 	bx	lr

00000a20 <srand>:
     a20:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a24:	e1a04003 	mov	r4, r3
     a28:	e1a03002 	mov	r3, r2
     a2c:	e1a02001 	mov	r2, r1
     a30:	e1a01000 	mov	r1, r0
     a34:	e3a00018 	mov	r0, #24
     a38:	ef000000 	svc	0x00000000
     a3c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a40:	e12fff1e 	bx	lr

00000a44 <putc>:
     a44:	e92d4800 	push	{fp, lr}
     a48:	e28db004 	add	fp, sp, #4
     a4c:	e24dd008 	sub	sp, sp, #8
     a50:	e50b0008 	str	r0, [fp, #-8]
     a54:	e1a03001 	mov	r3, r1
     a58:	e54b3009 	strb	r3, [fp, #-9]
     a5c:	e24b3009 	sub	r3, fp, #9
     a60:	e3a02001 	mov	r2, #1
     a64:	e1a01003 	mov	r1, r3
     a68:	e51b0008 	ldr	r0, [fp, #-8]
     a6c:	ebffff40 	bl	774 <write>
     a70:	e1a00000 	nop			@ (mov r0, r0)
     a74:	e24bd004 	sub	sp, fp, #4
     a78:	e8bd8800 	pop	{fp, pc}

00000a7c <printint>:
     a7c:	e92d4800 	push	{fp, lr}
     a80:	e28db004 	add	fp, sp, #4
     a84:	e24dd030 	sub	sp, sp, #48	@ 0x30
     a88:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     a8c:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     a90:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     a94:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     a98:	e3a03000 	mov	r3, #0
     a9c:	e50b300c 	str	r3, [fp, #-12]
     aa0:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     aa4:	e3530000 	cmp	r3, #0
     aa8:	0a000008 	beq	ad0 <printint+0x54>
     aac:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     ab0:	e3530000 	cmp	r3, #0
     ab4:	aa000005 	bge	ad0 <printint+0x54>
     ab8:	e3a03001 	mov	r3, #1
     abc:	e50b300c 	str	r3, [fp, #-12]
     ac0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     ac4:	e2633000 	rsb	r3, r3, #0
     ac8:	e50b3010 	str	r3, [fp, #-16]
     acc:	ea000001 	b	ad8 <printint+0x5c>
     ad0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     ad4:	e50b3010 	str	r3, [fp, #-16]
     ad8:	e3a03000 	mov	r3, #0
     adc:	e50b3008 	str	r3, [fp, #-8]
     ae0:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     ae4:	e51b3010 	ldr	r3, [fp, #-16]
     ae8:	e1a01002 	mov	r1, r2
     aec:	e1a00003 	mov	r0, r3
     af0:	eb0001d5 	bl	124c <__aeabi_uidivmod>
     af4:	e1a03001 	mov	r3, r1
     af8:	e1a01003 	mov	r1, r3
     afc:	e51b3008 	ldr	r3, [fp, #-8]
     b00:	e2832001 	add	r2, r3, #1
     b04:	e50b2008 	str	r2, [fp, #-8]
     b08:	e59f20a0 	ldr	r2, [pc, #160]	@ bb0 <printint+0x134>
     b0c:	e7d22001 	ldrb	r2, [r2, r1]
     b10:	e2433004 	sub	r3, r3, #4
     b14:	e083300b 	add	r3, r3, fp
     b18:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     b1c:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     b20:	e1a01003 	mov	r1, r3
     b24:	e51b0010 	ldr	r0, [fp, #-16]
     b28:	eb00018a 	bl	1158 <__udivsi3>
     b2c:	e1a03000 	mov	r3, r0
     b30:	e50b3010 	str	r3, [fp, #-16]
     b34:	e51b3010 	ldr	r3, [fp, #-16]
     b38:	e3530000 	cmp	r3, #0
     b3c:	1affffe7 	bne	ae0 <printint+0x64>
     b40:	e51b300c 	ldr	r3, [fp, #-12]
     b44:	e3530000 	cmp	r3, #0
     b48:	0a00000e 	beq	b88 <printint+0x10c>
     b4c:	e51b3008 	ldr	r3, [fp, #-8]
     b50:	e2832001 	add	r2, r3, #1
     b54:	e50b2008 	str	r2, [fp, #-8]
     b58:	e2433004 	sub	r3, r3, #4
     b5c:	e083300b 	add	r3, r3, fp
     b60:	e3a0202d 	mov	r2, #45	@ 0x2d
     b64:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     b68:	ea000006 	b	b88 <printint+0x10c>
     b6c:	e24b2020 	sub	r2, fp, #32
     b70:	e51b3008 	ldr	r3, [fp, #-8]
     b74:	e0823003 	add	r3, r2, r3
     b78:	e5d33000 	ldrb	r3, [r3]
     b7c:	e1a01003 	mov	r1, r3
     b80:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     b84:	ebffffae 	bl	a44 <putc>
     b88:	e51b3008 	ldr	r3, [fp, #-8]
     b8c:	e2433001 	sub	r3, r3, #1
     b90:	e50b3008 	str	r3, [fp, #-8]
     b94:	e51b3008 	ldr	r3, [fp, #-8]
     b98:	e3530000 	cmp	r3, #0
     b9c:	aafffff2 	bge	b6c <printint+0xf0>
     ba0:	e1a00000 	nop			@ (mov r0, r0)
     ba4:	e1a00000 	nop			@ (mov r0, r0)
     ba8:	e24bd004 	sub	sp, fp, #4
     bac:	e8bd8800 	pop	{fp, pc}
     bb0:	000012a4 	.word	0x000012a4

00000bb4 <printf>:
     bb4:	e92d000e 	push	{r1, r2, r3}
     bb8:	e92d4800 	push	{fp, lr}
     bbc:	e28db004 	add	fp, sp, #4
     bc0:	e24dd024 	sub	sp, sp, #36	@ 0x24
     bc4:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     bc8:	e3a03000 	mov	r3, #0
     bcc:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     bd0:	e28b3008 	add	r3, fp, #8
     bd4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     bd8:	e3a03000 	mov	r3, #0
     bdc:	e50b3010 	str	r3, [fp, #-16]
     be0:	ea000074 	b	db8 <printf+0x204>
     be4:	e59b2004 	ldr	r2, [fp, #4]
     be8:	e51b3010 	ldr	r3, [fp, #-16]
     bec:	e0823003 	add	r3, r2, r3
     bf0:	e5d33000 	ldrb	r3, [r3]
     bf4:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     bf8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     bfc:	e3530000 	cmp	r3, #0
     c00:	1a00000b 	bne	c34 <printf+0x80>
     c04:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c08:	e3530025 	cmp	r3, #37	@ 0x25
     c0c:	1a000002 	bne	c1c <printf+0x68>
     c10:	e3a03025 	mov	r3, #37	@ 0x25
     c14:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     c18:	ea000063 	b	dac <printf+0x1f8>
     c1c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c20:	e6ef3073 	uxtb	r3, r3
     c24:	e1a01003 	mov	r1, r3
     c28:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c2c:	ebffff84 	bl	a44 <putc>
     c30:	ea00005d 	b	dac <printf+0x1f8>
     c34:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     c38:	e3530025 	cmp	r3, #37	@ 0x25
     c3c:	1a00005a 	bne	dac <printf+0x1f8>
     c40:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c44:	e3530064 	cmp	r3, #100	@ 0x64
     c48:	1a00000a 	bne	c78 <printf+0xc4>
     c4c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c50:	e5933000 	ldr	r3, [r3]
     c54:	e1a01003 	mov	r1, r3
     c58:	e3a03001 	mov	r3, #1
     c5c:	e3a0200a 	mov	r2, #10
     c60:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c64:	ebffff84 	bl	a7c <printint>
     c68:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c6c:	e2833004 	add	r3, r3, #4
     c70:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c74:	ea00004a 	b	da4 <printf+0x1f0>
     c78:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c7c:	e3530078 	cmp	r3, #120	@ 0x78
     c80:	0a000002 	beq	c90 <printf+0xdc>
     c84:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c88:	e3530070 	cmp	r3, #112	@ 0x70
     c8c:	1a00000a 	bne	cbc <printf+0x108>
     c90:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c94:	e5933000 	ldr	r3, [r3]
     c98:	e1a01003 	mov	r1, r3
     c9c:	e3a03000 	mov	r3, #0
     ca0:	e3a02010 	mov	r2, #16
     ca4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ca8:	ebffff73 	bl	a7c <printint>
     cac:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cb0:	e2833004 	add	r3, r3, #4
     cb4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     cb8:	ea000039 	b	da4 <printf+0x1f0>
     cbc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cc0:	e3530073 	cmp	r3, #115	@ 0x73
     cc4:	1a000018 	bne	d2c <printf+0x178>
     cc8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ccc:	e5933000 	ldr	r3, [r3]
     cd0:	e50b300c 	str	r3, [fp, #-12]
     cd4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cd8:	e2833004 	add	r3, r3, #4
     cdc:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ce0:	e51b300c 	ldr	r3, [fp, #-12]
     ce4:	e3530000 	cmp	r3, #0
     ce8:	1a00000a 	bne	d18 <printf+0x164>
     cec:	e59f30f4 	ldr	r3, [pc, #244]	@ de8 <printf+0x234>
     cf0:	e50b300c 	str	r3, [fp, #-12]
     cf4:	ea000007 	b	d18 <printf+0x164>
     cf8:	e51b300c 	ldr	r3, [fp, #-12]
     cfc:	e5d33000 	ldrb	r3, [r3]
     d00:	e1a01003 	mov	r1, r3
     d04:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d08:	ebffff4d 	bl	a44 <putc>
     d0c:	e51b300c 	ldr	r3, [fp, #-12]
     d10:	e2833001 	add	r3, r3, #1
     d14:	e50b300c 	str	r3, [fp, #-12]
     d18:	e51b300c 	ldr	r3, [fp, #-12]
     d1c:	e5d33000 	ldrb	r3, [r3]
     d20:	e3530000 	cmp	r3, #0
     d24:	1afffff3 	bne	cf8 <printf+0x144>
     d28:	ea00001d 	b	da4 <printf+0x1f0>
     d2c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d30:	e3530063 	cmp	r3, #99	@ 0x63
     d34:	1a000009 	bne	d60 <printf+0x1ac>
     d38:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d3c:	e5933000 	ldr	r3, [r3]
     d40:	e6ef3073 	uxtb	r3, r3
     d44:	e1a01003 	mov	r1, r3
     d48:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d4c:	ebffff3c 	bl	a44 <putc>
     d50:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d54:	e2833004 	add	r3, r3, #4
     d58:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d5c:	ea000010 	b	da4 <printf+0x1f0>
     d60:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d64:	e3530025 	cmp	r3, #37	@ 0x25
     d68:	1a000005 	bne	d84 <printf+0x1d0>
     d6c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d70:	e6ef3073 	uxtb	r3, r3
     d74:	e1a01003 	mov	r1, r3
     d78:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d7c:	ebffff30 	bl	a44 <putc>
     d80:	ea000007 	b	da4 <printf+0x1f0>
     d84:	e3a01025 	mov	r1, #37	@ 0x25
     d88:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d8c:	ebffff2c 	bl	a44 <putc>
     d90:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d94:	e6ef3073 	uxtb	r3, r3
     d98:	e1a01003 	mov	r1, r3
     d9c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     da0:	ebffff27 	bl	a44 <putc>
     da4:	e3a03000 	mov	r3, #0
     da8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     dac:	e51b3010 	ldr	r3, [fp, #-16]
     db0:	e2833001 	add	r3, r3, #1
     db4:	e50b3010 	str	r3, [fp, #-16]
     db8:	e59b2004 	ldr	r2, [fp, #4]
     dbc:	e51b3010 	ldr	r3, [fp, #-16]
     dc0:	e0823003 	add	r3, r2, r3
     dc4:	e5d33000 	ldrb	r3, [r3]
     dc8:	e3530000 	cmp	r3, #0
     dcc:	1affff84 	bne	be4 <printf+0x30>
     dd0:	e1a00000 	nop			@ (mov r0, r0)
     dd4:	e1a00000 	nop			@ (mov r0, r0)
     dd8:	e24bd004 	sub	sp, fp, #4
     ddc:	e8bd4800 	pop	{fp, lr}
     de0:	e28dd00c 	add	sp, sp, #12
     de4:	e12fff1e 	bx	lr
     de8:	0000129c 	.word	0x0000129c

00000dec <free>:
     dec:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     df0:	e28db000 	add	fp, sp, #0
     df4:	e24dd014 	sub	sp, sp, #20
     df8:	e50b0010 	str	r0, [fp, #-16]
     dfc:	e51b3010 	ldr	r3, [fp, #-16]
     e00:	e2433008 	sub	r3, r3, #8
     e04:	e50b300c 	str	r3, [fp, #-12]
     e08:	e59f3154 	ldr	r3, [pc, #340]	@ f64 <free+0x178>
     e0c:	e5933000 	ldr	r3, [r3]
     e10:	e50b3008 	str	r3, [fp, #-8]
     e14:	ea000010 	b	e5c <free+0x70>
     e18:	e51b3008 	ldr	r3, [fp, #-8]
     e1c:	e5933000 	ldr	r3, [r3]
     e20:	e51b2008 	ldr	r2, [fp, #-8]
     e24:	e1520003 	cmp	r2, r3
     e28:	3a000008 	bcc	e50 <free+0x64>
     e2c:	e51b200c 	ldr	r2, [fp, #-12]
     e30:	e51b3008 	ldr	r3, [fp, #-8]
     e34:	e1520003 	cmp	r2, r3
     e38:	8a000010 	bhi	e80 <free+0x94>
     e3c:	e51b3008 	ldr	r3, [fp, #-8]
     e40:	e5933000 	ldr	r3, [r3]
     e44:	e51b200c 	ldr	r2, [fp, #-12]
     e48:	e1520003 	cmp	r2, r3
     e4c:	3a00000b 	bcc	e80 <free+0x94>
     e50:	e51b3008 	ldr	r3, [fp, #-8]
     e54:	e5933000 	ldr	r3, [r3]
     e58:	e50b3008 	str	r3, [fp, #-8]
     e5c:	e51b200c 	ldr	r2, [fp, #-12]
     e60:	e51b3008 	ldr	r3, [fp, #-8]
     e64:	e1520003 	cmp	r2, r3
     e68:	9affffea 	bls	e18 <free+0x2c>
     e6c:	e51b3008 	ldr	r3, [fp, #-8]
     e70:	e5933000 	ldr	r3, [r3]
     e74:	e51b200c 	ldr	r2, [fp, #-12]
     e78:	e1520003 	cmp	r2, r3
     e7c:	2affffe5 	bcs	e18 <free+0x2c>
     e80:	e51b300c 	ldr	r3, [fp, #-12]
     e84:	e5933004 	ldr	r3, [r3, #4]
     e88:	e1a03183 	lsl	r3, r3, #3
     e8c:	e51b200c 	ldr	r2, [fp, #-12]
     e90:	e0822003 	add	r2, r2, r3
     e94:	e51b3008 	ldr	r3, [fp, #-8]
     e98:	e5933000 	ldr	r3, [r3]
     e9c:	e1520003 	cmp	r2, r3
     ea0:	1a00000d 	bne	edc <free+0xf0>
     ea4:	e51b300c 	ldr	r3, [fp, #-12]
     ea8:	e5932004 	ldr	r2, [r3, #4]
     eac:	e51b3008 	ldr	r3, [fp, #-8]
     eb0:	e5933000 	ldr	r3, [r3]
     eb4:	e5933004 	ldr	r3, [r3, #4]
     eb8:	e0822003 	add	r2, r2, r3
     ebc:	e51b300c 	ldr	r3, [fp, #-12]
     ec0:	e5832004 	str	r2, [r3, #4]
     ec4:	e51b3008 	ldr	r3, [fp, #-8]
     ec8:	e5933000 	ldr	r3, [r3]
     ecc:	e5932000 	ldr	r2, [r3]
     ed0:	e51b300c 	ldr	r3, [fp, #-12]
     ed4:	e5832000 	str	r2, [r3]
     ed8:	ea000003 	b	eec <free+0x100>
     edc:	e51b3008 	ldr	r3, [fp, #-8]
     ee0:	e5932000 	ldr	r2, [r3]
     ee4:	e51b300c 	ldr	r3, [fp, #-12]
     ee8:	e5832000 	str	r2, [r3]
     eec:	e51b3008 	ldr	r3, [fp, #-8]
     ef0:	e5933004 	ldr	r3, [r3, #4]
     ef4:	e1a03183 	lsl	r3, r3, #3
     ef8:	e51b2008 	ldr	r2, [fp, #-8]
     efc:	e0823003 	add	r3, r2, r3
     f00:	e51b200c 	ldr	r2, [fp, #-12]
     f04:	e1520003 	cmp	r2, r3
     f08:	1a00000b 	bne	f3c <free+0x150>
     f0c:	e51b3008 	ldr	r3, [fp, #-8]
     f10:	e5932004 	ldr	r2, [r3, #4]
     f14:	e51b300c 	ldr	r3, [fp, #-12]
     f18:	e5933004 	ldr	r3, [r3, #4]
     f1c:	e0822003 	add	r2, r2, r3
     f20:	e51b3008 	ldr	r3, [fp, #-8]
     f24:	e5832004 	str	r2, [r3, #4]
     f28:	e51b300c 	ldr	r3, [fp, #-12]
     f2c:	e5932000 	ldr	r2, [r3]
     f30:	e51b3008 	ldr	r3, [fp, #-8]
     f34:	e5832000 	str	r2, [r3]
     f38:	ea000002 	b	f48 <free+0x15c>
     f3c:	e51b3008 	ldr	r3, [fp, #-8]
     f40:	e51b200c 	ldr	r2, [fp, #-12]
     f44:	e5832000 	str	r2, [r3]
     f48:	e59f2014 	ldr	r2, [pc, #20]	@ f64 <free+0x178>
     f4c:	e51b3008 	ldr	r3, [fp, #-8]
     f50:	e5823000 	str	r3, [r2]
     f54:	e1a00000 	nop			@ (mov r0, r0)
     f58:	e28bd000 	add	sp, fp, #0
     f5c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     f60:	e12fff1e 	bx	lr
     f64:	000014c0 	.word	0x000014c0

00000f68 <morecore>:
     f68:	e92d4800 	push	{fp, lr}
     f6c:	e28db004 	add	fp, sp, #4
     f70:	e24dd010 	sub	sp, sp, #16
     f74:	e50b0010 	str	r0, [fp, #-16]
     f78:	e51b3010 	ldr	r3, [fp, #-16]
     f7c:	e3530a01 	cmp	r3, #4096	@ 0x1000
     f80:	2a000001 	bcs	f8c <morecore+0x24>
     f84:	e3a03a01 	mov	r3, #4096	@ 0x1000
     f88:	e50b3010 	str	r3, [fp, #-16]
     f8c:	e51b3010 	ldr	r3, [fp, #-16]
     f90:	e1a03183 	lsl	r3, r3, #3
     f94:	e1a00003 	mov	r0, r3
     f98:	ebfffe6a 	bl	948 <sbrk>
     f9c:	e50b0008 	str	r0, [fp, #-8]
     fa0:	e51b3008 	ldr	r3, [fp, #-8]
     fa4:	e3730001 	cmn	r3, #1
     fa8:	1a000001 	bne	fb4 <morecore+0x4c>
     fac:	e3a03000 	mov	r3, #0
     fb0:	ea00000a 	b	fe0 <morecore+0x78>
     fb4:	e51b3008 	ldr	r3, [fp, #-8]
     fb8:	e50b300c 	str	r3, [fp, #-12]
     fbc:	e51b300c 	ldr	r3, [fp, #-12]
     fc0:	e51b2010 	ldr	r2, [fp, #-16]
     fc4:	e5832004 	str	r2, [r3, #4]
     fc8:	e51b300c 	ldr	r3, [fp, #-12]
     fcc:	e2833008 	add	r3, r3, #8
     fd0:	e1a00003 	mov	r0, r3
     fd4:	ebffff84 	bl	dec <free>
     fd8:	e59f300c 	ldr	r3, [pc, #12]	@ fec <morecore+0x84>
     fdc:	e5933000 	ldr	r3, [r3]
     fe0:	e1a00003 	mov	r0, r3
     fe4:	e24bd004 	sub	sp, fp, #4
     fe8:	e8bd8800 	pop	{fp, pc}
     fec:	000014c0 	.word	0x000014c0

00000ff0 <malloc>:
     ff0:	e92d4800 	push	{fp, lr}
     ff4:	e28db004 	add	fp, sp, #4
     ff8:	e24dd018 	sub	sp, sp, #24
     ffc:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1000:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1004:	e2833007 	add	r3, r3, #7
    1008:	e1a031a3 	lsr	r3, r3, #3
    100c:	e2833001 	add	r3, r3, #1
    1010:	e50b3010 	str	r3, [fp, #-16]
    1014:	e59f3134 	ldr	r3, [pc, #308]	@ 1150 <malloc+0x160>
    1018:	e5933000 	ldr	r3, [r3]
    101c:	e50b300c 	str	r3, [fp, #-12]
    1020:	e51b300c 	ldr	r3, [fp, #-12]
    1024:	e3530000 	cmp	r3, #0
    1028:	1a00000b 	bne	105c <malloc+0x6c>
    102c:	e59f3120 	ldr	r3, [pc, #288]	@ 1154 <malloc+0x164>
    1030:	e50b300c 	str	r3, [fp, #-12]
    1034:	e59f2114 	ldr	r2, [pc, #276]	@ 1150 <malloc+0x160>
    1038:	e51b300c 	ldr	r3, [fp, #-12]
    103c:	e5823000 	str	r3, [r2]
    1040:	e59f3108 	ldr	r3, [pc, #264]	@ 1150 <malloc+0x160>
    1044:	e5933000 	ldr	r3, [r3]
    1048:	e59f2104 	ldr	r2, [pc, #260]	@ 1154 <malloc+0x164>
    104c:	e5823000 	str	r3, [r2]
    1050:	e59f30fc 	ldr	r3, [pc, #252]	@ 1154 <malloc+0x164>
    1054:	e3a02000 	mov	r2, #0
    1058:	e5832004 	str	r2, [r3, #4]
    105c:	e51b300c 	ldr	r3, [fp, #-12]
    1060:	e5933000 	ldr	r3, [r3]
    1064:	e50b3008 	str	r3, [fp, #-8]
    1068:	e51b3008 	ldr	r3, [fp, #-8]
    106c:	e5933004 	ldr	r3, [r3, #4]
    1070:	e51b2010 	ldr	r2, [fp, #-16]
    1074:	e1520003 	cmp	r2, r3
    1078:	8a00001e 	bhi	10f8 <malloc+0x108>
    107c:	e51b3008 	ldr	r3, [fp, #-8]
    1080:	e5933004 	ldr	r3, [r3, #4]
    1084:	e51b2010 	ldr	r2, [fp, #-16]
    1088:	e1520003 	cmp	r2, r3
    108c:	1a000004 	bne	10a4 <malloc+0xb4>
    1090:	e51b3008 	ldr	r3, [fp, #-8]
    1094:	e5932000 	ldr	r2, [r3]
    1098:	e51b300c 	ldr	r3, [fp, #-12]
    109c:	e5832000 	str	r2, [r3]
    10a0:	ea00000e 	b	10e0 <malloc+0xf0>
    10a4:	e51b3008 	ldr	r3, [fp, #-8]
    10a8:	e5932004 	ldr	r2, [r3, #4]
    10ac:	e51b3010 	ldr	r3, [fp, #-16]
    10b0:	e0422003 	sub	r2, r2, r3
    10b4:	e51b3008 	ldr	r3, [fp, #-8]
    10b8:	e5832004 	str	r2, [r3, #4]
    10bc:	e51b3008 	ldr	r3, [fp, #-8]
    10c0:	e5933004 	ldr	r3, [r3, #4]
    10c4:	e1a03183 	lsl	r3, r3, #3
    10c8:	e51b2008 	ldr	r2, [fp, #-8]
    10cc:	e0823003 	add	r3, r2, r3
    10d0:	e50b3008 	str	r3, [fp, #-8]
    10d4:	e51b3008 	ldr	r3, [fp, #-8]
    10d8:	e51b2010 	ldr	r2, [fp, #-16]
    10dc:	e5832004 	str	r2, [r3, #4]
    10e0:	e59f2068 	ldr	r2, [pc, #104]	@ 1150 <malloc+0x160>
    10e4:	e51b300c 	ldr	r3, [fp, #-12]
    10e8:	e5823000 	str	r3, [r2]
    10ec:	e51b3008 	ldr	r3, [fp, #-8]
    10f0:	e2833008 	add	r3, r3, #8
    10f4:	ea000012 	b	1144 <malloc+0x154>
    10f8:	e59f3050 	ldr	r3, [pc, #80]	@ 1150 <malloc+0x160>
    10fc:	e5933000 	ldr	r3, [r3]
    1100:	e51b2008 	ldr	r2, [fp, #-8]
    1104:	e1520003 	cmp	r2, r3
    1108:	1a000007 	bne	112c <malloc+0x13c>
    110c:	e51b0010 	ldr	r0, [fp, #-16]
    1110:	ebffff94 	bl	f68 <morecore>
    1114:	e50b0008 	str	r0, [fp, #-8]
    1118:	e51b3008 	ldr	r3, [fp, #-8]
    111c:	e3530000 	cmp	r3, #0
    1120:	1a000001 	bne	112c <malloc+0x13c>
    1124:	e3a03000 	mov	r3, #0
    1128:	ea000005 	b	1144 <malloc+0x154>
    112c:	e51b3008 	ldr	r3, [fp, #-8]
    1130:	e50b300c 	str	r3, [fp, #-12]
    1134:	e51b3008 	ldr	r3, [fp, #-8]
    1138:	e5933000 	ldr	r3, [r3]
    113c:	e50b3008 	str	r3, [fp, #-8]
    1140:	eaffffc8 	b	1068 <malloc+0x78>
    1144:	e1a00003 	mov	r0, r3
    1148:	e24bd004 	sub	sp, fp, #4
    114c:	e8bd8800 	pop	{fp, pc}
    1150:	000014c0 	.word	0x000014c0
    1154:	000014b8 	.word	0x000014b8

00001158 <__udivsi3>:
    1158:	e2512001 	subs	r2, r1, #1
    115c:	012fff1e 	bxeq	lr
    1160:	3a000036 	bcc	1240 <__udivsi3+0xe8>
    1164:	e1500001 	cmp	r0, r1
    1168:	9a000022 	bls	11f8 <__udivsi3+0xa0>
    116c:	e1110002 	tst	r1, r2
    1170:	0a000023 	beq	1204 <__udivsi3+0xac>
    1174:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    1178:	01a01181 	lsleq	r1, r1, #3
    117c:	03a03008 	moveq	r3, #8
    1180:	13a03001 	movne	r3, #1
    1184:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    1188:	31510000 	cmpcc	r1, r0
    118c:	31a01201 	lslcc	r1, r1, #4
    1190:	31a03203 	lslcc	r3, r3, #4
    1194:	3afffffa 	bcc	1184 <__udivsi3+0x2c>
    1198:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    119c:	31510000 	cmpcc	r1, r0
    11a0:	31a01081 	lslcc	r1, r1, #1
    11a4:	31a03083 	lslcc	r3, r3, #1
    11a8:	3afffffa 	bcc	1198 <__udivsi3+0x40>
    11ac:	e3a02000 	mov	r2, #0
    11b0:	e1500001 	cmp	r0, r1
    11b4:	20400001 	subcs	r0, r0, r1
    11b8:	21822003 	orrcs	r2, r2, r3
    11bc:	e15000a1 	cmp	r0, r1, lsr #1
    11c0:	204000a1 	subcs	r0, r0, r1, lsr #1
    11c4:	218220a3 	orrcs	r2, r2, r3, lsr #1
    11c8:	e1500121 	cmp	r0, r1, lsr #2
    11cc:	20400121 	subcs	r0, r0, r1, lsr #2
    11d0:	21822123 	orrcs	r2, r2, r3, lsr #2
    11d4:	e15001a1 	cmp	r0, r1, lsr #3
    11d8:	204001a1 	subcs	r0, r0, r1, lsr #3
    11dc:	218221a3 	orrcs	r2, r2, r3, lsr #3
    11e0:	e3500000 	cmp	r0, #0
    11e4:	11b03223 	lsrsne	r3, r3, #4
    11e8:	11a01221 	lsrne	r1, r1, #4
    11ec:	1affffef 	bne	11b0 <__udivsi3+0x58>
    11f0:	e1a00002 	mov	r0, r2
    11f4:	e12fff1e 	bx	lr
    11f8:	03a00001 	moveq	r0, #1
    11fc:	13a00000 	movne	r0, #0
    1200:	e12fff1e 	bx	lr
    1204:	e3510801 	cmp	r1, #65536	@ 0x10000
    1208:	21a01821 	lsrcs	r1, r1, #16
    120c:	23a02010 	movcs	r2, #16
    1210:	33a02000 	movcc	r2, #0
    1214:	e3510c01 	cmp	r1, #256	@ 0x100
    1218:	21a01421 	lsrcs	r1, r1, #8
    121c:	22822008 	addcs	r2, r2, #8
    1220:	e3510010 	cmp	r1, #16
    1224:	21a01221 	lsrcs	r1, r1, #4
    1228:	22822004 	addcs	r2, r2, #4
    122c:	e3510004 	cmp	r1, #4
    1230:	82822003 	addhi	r2, r2, #3
    1234:	908220a1 	addls	r2, r2, r1, lsr #1
    1238:	e1a00230 	lsr	r0, r0, r2
    123c:	e12fff1e 	bx	lr
    1240:	e3500000 	cmp	r0, #0
    1244:	13e00000 	mvnne	r0, #0
    1248:	ea000007 	b	126c <__aeabi_idiv0>

0000124c <__aeabi_uidivmod>:
    124c:	e3510000 	cmp	r1, #0
    1250:	0afffffa 	beq	1240 <__udivsi3+0xe8>
    1254:	e92d4003 	push	{r0, r1, lr}
    1258:	ebffffbe 	bl	1158 <__udivsi3>
    125c:	e8bd4006 	pop	{r1, r2, lr}
    1260:	e0030092 	mul	r3, r2, r0
    1264:	e0411003 	sub	r1, r1, r3
    1268:	e12fff1e 	bx	lr

0000126c <__aeabi_idiv0>:
    126c:	e12fff1e 	bx	lr
