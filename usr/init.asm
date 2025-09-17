
_init:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd008 	sub	sp, sp, #8
       c:	e3a01002 	mov	r1, #2
      10:	e59f00c4 	ldr	r0, [pc, #196]	@ dc <main+0xdc>
      14:	eb0001ea 	bl	7c4 <open>
      18:	e1a03000 	mov	r3, r0
      1c:	e3530000 	cmp	r3, #0
      20:	aa000006 	bge	40 <main+0x40>
      24:	e3a02001 	mov	r2, #1
      28:	e3a01001 	mov	r1, #1
      2c:	e59f00a8 	ldr	r0, [pc, #168]	@ dc <main+0xdc>
      30:	eb0001ec 	bl	7e8 <mknod>
      34:	e3a01002 	mov	r1, #2
      38:	e59f009c 	ldr	r0, [pc, #156]	@ dc <main+0xdc>
      3c:	eb0001e0 	bl	7c4 <open>
      40:	e3a00000 	mov	r0, #0
      44:	eb00021d 	bl	8c0 <dup>
      48:	e3a00000 	mov	r0, #0
      4c:	eb00021b 	bl	8c0 <dup>
      50:	e59f1088 	ldr	r1, [pc, #136]	@ e0 <main+0xe0>
      54:	e3a00001 	mov	r0, #1
      58:	eb0002c5 	bl	b74 <printf>
      5c:	eb000187 	bl	680 <fork>
      60:	e50b0008 	str	r0, [fp, #-8]
      64:	e51b3008 	ldr	r3, [fp, #-8]
      68:	e3530000 	cmp	r3, #0
      6c:	aa000003 	bge	80 <main+0x80>
      70:	e59f106c 	ldr	r1, [pc, #108]	@ e4 <main+0xe4>
      74:	e3a00001 	mov	r0, #1
      78:	eb0002bd 	bl	b74 <printf>
      7c:	eb000188 	bl	6a4 <exit>
      80:	e51b3008 	ldr	r3, [fp, #-8]
      84:	e3530000 	cmp	r3, #0
      88:	1a000009 	bne	b4 <main+0xb4>
      8c:	e59f1054 	ldr	r1, [pc, #84]	@ e8 <main+0xe8>
      90:	e59f0054 	ldr	r0, [pc, #84]	@ ec <main+0xec>
      94:	eb0001c1 	bl	7a0 <exec>
      98:	e59f1050 	ldr	r1, [pc, #80]	@ f0 <main+0xf0>
      9c:	e3a00001 	mov	r0, #1
      a0:	eb0002b3 	bl	b74 <printf>
      a4:	eb00017e 	bl	6a4 <exit>
      a8:	e59f1044 	ldr	r1, [pc, #68]	@ f4 <main+0xf4>
      ac:	e3a00001 	mov	r0, #1
      b0:	eb0002af 	bl	b74 <printf>
      b4:	eb000183 	bl	6c8 <wait>
      b8:	e50b000c 	str	r0, [fp, #-12]
      bc:	e51b300c 	ldr	r3, [fp, #-12]
      c0:	e3530000 	cmp	r3, #0
      c4:	baffffe1 	blt	50 <main+0x50>
      c8:	e51b200c 	ldr	r2, [fp, #-12]
      cc:	e51b3008 	ldr	r3, [fp, #-8]
      d0:	e1520003 	cmp	r2, r3
      d4:	1afffff3 	bne	a8 <main+0xa8>
      d8:	eaffffdc 	b	50 <main+0x50>
      dc:	00001234 	.word	0x00001234
      e0:	0000123c 	.word	0x0000123c
      e4:	00001250 	.word	0x00001250
      e8:	00001290 	.word	0x00001290
      ec:	00001230 	.word	0x00001230
      f0:	00001264 	.word	0x00001264
      f4:	0000127c 	.word	0x0000127c

000000f8 <strcpy>:
      f8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
      fc:	e28db000 	add	fp, sp, #0
     100:	e24dd014 	sub	sp, sp, #20
     104:	e50b0010 	str	r0, [fp, #-16]
     108:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     10c:	e51b3010 	ldr	r3, [fp, #-16]
     110:	e50b3008 	str	r3, [fp, #-8]
     114:	e1a00000 	nop			@ (mov r0, r0)
     118:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     11c:	e2823001 	add	r3, r2, #1
     120:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     124:	e51b3010 	ldr	r3, [fp, #-16]
     128:	e2831001 	add	r1, r3, #1
     12c:	e50b1010 	str	r1, [fp, #-16]
     130:	e5d22000 	ldrb	r2, [r2]
     134:	e5c32000 	strb	r2, [r3]
     138:	e5d33000 	ldrb	r3, [r3]
     13c:	e3530000 	cmp	r3, #0
     140:	1afffff4 	bne	118 <strcpy+0x20>
     144:	e51b3008 	ldr	r3, [fp, #-8]
     148:	e1a00003 	mov	r0, r3
     14c:	e28bd000 	add	sp, fp, #0
     150:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     154:	e12fff1e 	bx	lr

00000158 <strcmp>:
     158:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     15c:	e28db000 	add	fp, sp, #0
     160:	e24dd00c 	sub	sp, sp, #12
     164:	e50b0008 	str	r0, [fp, #-8]
     168:	e50b100c 	str	r1, [fp, #-12]
     16c:	ea000005 	b	188 <strcmp+0x30>
     170:	e51b3008 	ldr	r3, [fp, #-8]
     174:	e2833001 	add	r3, r3, #1
     178:	e50b3008 	str	r3, [fp, #-8]
     17c:	e51b300c 	ldr	r3, [fp, #-12]
     180:	e2833001 	add	r3, r3, #1
     184:	e50b300c 	str	r3, [fp, #-12]
     188:	e51b3008 	ldr	r3, [fp, #-8]
     18c:	e5d33000 	ldrb	r3, [r3]
     190:	e3530000 	cmp	r3, #0
     194:	0a000005 	beq	1b0 <strcmp+0x58>
     198:	e51b3008 	ldr	r3, [fp, #-8]
     19c:	e5d32000 	ldrb	r2, [r3]
     1a0:	e51b300c 	ldr	r3, [fp, #-12]
     1a4:	e5d33000 	ldrb	r3, [r3]
     1a8:	e1520003 	cmp	r2, r3
     1ac:	0affffef 	beq	170 <strcmp+0x18>
     1b0:	e51b3008 	ldr	r3, [fp, #-8]
     1b4:	e5d33000 	ldrb	r3, [r3]
     1b8:	e1a02003 	mov	r2, r3
     1bc:	e51b300c 	ldr	r3, [fp, #-12]
     1c0:	e5d33000 	ldrb	r3, [r3]
     1c4:	e0423003 	sub	r3, r2, r3
     1c8:	e1a00003 	mov	r0, r3
     1cc:	e28bd000 	add	sp, fp, #0
     1d0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     1d4:	e12fff1e 	bx	lr

000001d8 <strlen>:
     1d8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     1dc:	e28db000 	add	fp, sp, #0
     1e0:	e24dd014 	sub	sp, sp, #20
     1e4:	e50b0010 	str	r0, [fp, #-16]
     1e8:	e3a03000 	mov	r3, #0
     1ec:	e50b3008 	str	r3, [fp, #-8]
     1f0:	ea000002 	b	200 <strlen+0x28>
     1f4:	e51b3008 	ldr	r3, [fp, #-8]
     1f8:	e2833001 	add	r3, r3, #1
     1fc:	e50b3008 	str	r3, [fp, #-8]
     200:	e51b3008 	ldr	r3, [fp, #-8]
     204:	e51b2010 	ldr	r2, [fp, #-16]
     208:	e0823003 	add	r3, r2, r3
     20c:	e5d33000 	ldrb	r3, [r3]
     210:	e3530000 	cmp	r3, #0
     214:	1afffff6 	bne	1f4 <strlen+0x1c>
     218:	e51b3008 	ldr	r3, [fp, #-8]
     21c:	e1a00003 	mov	r0, r3
     220:	e28bd000 	add	sp, fp, #0
     224:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     228:	e12fff1e 	bx	lr

0000022c <memset>:
     22c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     230:	e28db000 	add	fp, sp, #0
     234:	e24dd024 	sub	sp, sp, #36	@ 0x24
     238:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     23c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     240:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     244:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     248:	e50b3008 	str	r3, [fp, #-8]
     24c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     250:	e54b300d 	strb	r3, [fp, #-13]
     254:	e55b200d 	ldrb	r2, [fp, #-13]
     258:	e1a03002 	mov	r3, r2
     25c:	e1a03403 	lsl	r3, r3, #8
     260:	e0833002 	add	r3, r3, r2
     264:	e1a03803 	lsl	r3, r3, #16
     268:	e1a02003 	mov	r2, r3
     26c:	e55b300d 	ldrb	r3, [fp, #-13]
     270:	e1a03403 	lsl	r3, r3, #8
     274:	e1822003 	orr	r2, r2, r3
     278:	e55b300d 	ldrb	r3, [fp, #-13]
     27c:	e1823003 	orr	r3, r2, r3
     280:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     284:	ea000008 	b	2ac <memset+0x80>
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
     2b4:	0a000003 	beq	2c8 <memset+0x9c>
     2b8:	e51b3008 	ldr	r3, [fp, #-8]
     2bc:	e2033003 	and	r3, r3, #3
     2c0:	e3530000 	cmp	r3, #0
     2c4:	1affffef 	bne	288 <memset+0x5c>
     2c8:	e51b3008 	ldr	r3, [fp, #-8]
     2cc:	e50b300c 	str	r3, [fp, #-12]
     2d0:	ea000008 	b	2f8 <memset+0xcc>
     2d4:	e51b300c 	ldr	r3, [fp, #-12]
     2d8:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     2dc:	e5832000 	str	r2, [r3]
     2e0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2e4:	e2433004 	sub	r3, r3, #4
     2e8:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     2ec:	e51b300c 	ldr	r3, [fp, #-12]
     2f0:	e2833004 	add	r3, r3, #4
     2f4:	e50b300c 	str	r3, [fp, #-12]
     2f8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     2fc:	e3530003 	cmp	r3, #3
     300:	8afffff3 	bhi	2d4 <memset+0xa8>
     304:	e51b300c 	ldr	r3, [fp, #-12]
     308:	e50b3008 	str	r3, [fp, #-8]
     30c:	ea000008 	b	334 <memset+0x108>
     310:	e51b3008 	ldr	r3, [fp, #-8]
     314:	e55b200d 	ldrb	r2, [fp, #-13]
     318:	e5c32000 	strb	r2, [r3]
     31c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     320:	e2433001 	sub	r3, r3, #1
     324:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     328:	e51b3008 	ldr	r3, [fp, #-8]
     32c:	e2833001 	add	r3, r3, #1
     330:	e50b3008 	str	r3, [fp, #-8]
     334:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     338:	e3530000 	cmp	r3, #0
     33c:	1afffff3 	bne	310 <memset+0xe4>
     340:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     344:	e1a00003 	mov	r0, r3
     348:	e28bd000 	add	sp, fp, #0
     34c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     350:	e12fff1e 	bx	lr

00000354 <gets>:
     354:	e92d4800 	push	{fp, lr}
     358:	e28db004 	add	fp, sp, #4
     35c:	e24dd018 	sub	sp, sp, #24
     360:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     364:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     368:	e3a03000 	mov	r3, #0
     36c:	e50b3008 	str	r3, [fp, #-8]
     370:	ea000016 	b	3d0 <gets+0x7c>
     374:	e24b300d 	sub	r3, fp, #13
     378:	e3a02001 	mov	r2, #1
     37c:	e1a01003 	mov	r1, r3
     380:	e3a00000 	mov	r0, #0
     384:	eb0000e1 	bl	710 <read>
     388:	e50b000c 	str	r0, [fp, #-12]
     38c:	e51b300c 	ldr	r3, [fp, #-12]
     390:	e3530000 	cmp	r3, #0
     394:	da000013 	ble	3e8 <gets+0x94>
     398:	e51b3008 	ldr	r3, [fp, #-8]
     39c:	e2832001 	add	r2, r3, #1
     3a0:	e50b2008 	str	r2, [fp, #-8]
     3a4:	e1a02003 	mov	r2, r3
     3a8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3ac:	e0833002 	add	r3, r3, r2
     3b0:	e55b200d 	ldrb	r2, [fp, #-13]
     3b4:	e5c32000 	strb	r2, [r3]
     3b8:	e55b300d 	ldrb	r3, [fp, #-13]
     3bc:	e353000a 	cmp	r3, #10
     3c0:	0a000009 	beq	3ec <gets+0x98>
     3c4:	e55b300d 	ldrb	r3, [fp, #-13]
     3c8:	e353000d 	cmp	r3, #13
     3cc:	0a000006 	beq	3ec <gets+0x98>
     3d0:	e51b3008 	ldr	r3, [fp, #-8]
     3d4:	e2833001 	add	r3, r3, #1
     3d8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     3dc:	e1520003 	cmp	r2, r3
     3e0:	caffffe3 	bgt	374 <gets+0x20>
     3e4:	ea000000 	b	3ec <gets+0x98>
     3e8:	e1a00000 	nop			@ (mov r0, r0)
     3ec:	e51b3008 	ldr	r3, [fp, #-8]
     3f0:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     3f4:	e0823003 	add	r3, r2, r3
     3f8:	e3a02000 	mov	r2, #0
     3fc:	e5c32000 	strb	r2, [r3]
     400:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     404:	e1a00003 	mov	r0, r3
     408:	e24bd004 	sub	sp, fp, #4
     40c:	e8bd8800 	pop	{fp, pc}

00000410 <stat>:
     410:	e92d4800 	push	{fp, lr}
     414:	e28db004 	add	fp, sp, #4
     418:	e24dd010 	sub	sp, sp, #16
     41c:	e50b0010 	str	r0, [fp, #-16]
     420:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     424:	e3a01000 	mov	r1, #0
     428:	e51b0010 	ldr	r0, [fp, #-16]
     42c:	eb0000e4 	bl	7c4 <open>
     430:	e50b0008 	str	r0, [fp, #-8]
     434:	e51b3008 	ldr	r3, [fp, #-8]
     438:	e3530000 	cmp	r3, #0
     43c:	aa000001 	bge	448 <stat+0x38>
     440:	e3e03000 	mvn	r3, #0
     444:	ea000006 	b	464 <stat+0x54>
     448:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     44c:	e51b0008 	ldr	r0, [fp, #-8]
     450:	eb0000f6 	bl	830 <fstat>
     454:	e50b000c 	str	r0, [fp, #-12]
     458:	e51b0008 	ldr	r0, [fp, #-8]
     45c:	eb0000bd 	bl	758 <close>
     460:	e51b300c 	ldr	r3, [fp, #-12]
     464:	e1a00003 	mov	r0, r3
     468:	e24bd004 	sub	sp, fp, #4
     46c:	e8bd8800 	pop	{fp, pc}

00000470 <atoi>:
     470:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     474:	e28db000 	add	fp, sp, #0
     478:	e24dd014 	sub	sp, sp, #20
     47c:	e50b0010 	str	r0, [fp, #-16]
     480:	e3a03000 	mov	r3, #0
     484:	e50b3008 	str	r3, [fp, #-8]
     488:	ea00000c 	b	4c0 <atoi+0x50>
     48c:	e51b2008 	ldr	r2, [fp, #-8]
     490:	e1a03002 	mov	r3, r2
     494:	e1a03103 	lsl	r3, r3, #2
     498:	e0833002 	add	r3, r3, r2
     49c:	e1a03083 	lsl	r3, r3, #1
     4a0:	e1a01003 	mov	r1, r3
     4a4:	e51b3010 	ldr	r3, [fp, #-16]
     4a8:	e2832001 	add	r2, r3, #1
     4ac:	e50b2010 	str	r2, [fp, #-16]
     4b0:	e5d33000 	ldrb	r3, [r3]
     4b4:	e0813003 	add	r3, r1, r3
     4b8:	e2433030 	sub	r3, r3, #48	@ 0x30
     4bc:	e50b3008 	str	r3, [fp, #-8]
     4c0:	e51b3010 	ldr	r3, [fp, #-16]
     4c4:	e5d33000 	ldrb	r3, [r3]
     4c8:	e353002f 	cmp	r3, #47	@ 0x2f
     4cc:	9a000003 	bls	4e0 <atoi+0x70>
     4d0:	e51b3010 	ldr	r3, [fp, #-16]
     4d4:	e5d33000 	ldrb	r3, [r3]
     4d8:	e3530039 	cmp	r3, #57	@ 0x39
     4dc:	9affffea 	bls	48c <atoi+0x1c>
     4e0:	e51b3008 	ldr	r3, [fp, #-8]
     4e4:	e1a00003 	mov	r0, r3
     4e8:	e28bd000 	add	sp, fp, #0
     4ec:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     4f0:	e12fff1e 	bx	lr

000004f4 <memmove>:
     4f4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4f8:	e28db000 	add	fp, sp, #0
     4fc:	e24dd01c 	sub	sp, sp, #28
     500:	e50b0010 	str	r0, [fp, #-16]
     504:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     508:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     50c:	e51b3010 	ldr	r3, [fp, #-16]
     510:	e50b3008 	str	r3, [fp, #-8]
     514:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     518:	e50b300c 	str	r3, [fp, #-12]
     51c:	ea000007 	b	540 <memmove+0x4c>
     520:	e51b200c 	ldr	r2, [fp, #-12]
     524:	e2823001 	add	r3, r2, #1
     528:	e50b300c 	str	r3, [fp, #-12]
     52c:	e51b3008 	ldr	r3, [fp, #-8]
     530:	e2831001 	add	r1, r3, #1
     534:	e50b1008 	str	r1, [fp, #-8]
     538:	e5d22000 	ldrb	r2, [r2]
     53c:	e5c32000 	strb	r2, [r3]
     540:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     544:	e2432001 	sub	r2, r3, #1
     548:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     54c:	e3530000 	cmp	r3, #0
     550:	cafffff2 	bgt	520 <memmove+0x2c>
     554:	e51b3010 	ldr	r3, [fp, #-16]
     558:	e1a00003 	mov	r0, r3
     55c:	e28bd000 	add	sp, fp, #0
     560:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     564:	e12fff1e 	bx	lr

00000568 <strncmp>:
     568:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     56c:	e28db000 	add	fp, sp, #0
     570:	e24dd014 	sub	sp, sp, #20
     574:	e50b0008 	str	r0, [fp, #-8]
     578:	e50b100c 	str	r1, [fp, #-12]
     57c:	e50b2010 	str	r2, [fp, #-16]
     580:	ea000008 	b	5a8 <strncmp+0x40>
     584:	e51b3010 	ldr	r3, [fp, #-16]
     588:	e2433001 	sub	r3, r3, #1
     58c:	e50b3010 	str	r3, [fp, #-16]
     590:	e51b3008 	ldr	r3, [fp, #-8]
     594:	e2833001 	add	r3, r3, #1
     598:	e50b3008 	str	r3, [fp, #-8]
     59c:	e51b300c 	ldr	r3, [fp, #-12]
     5a0:	e2833001 	add	r3, r3, #1
     5a4:	e50b300c 	str	r3, [fp, #-12]
     5a8:	e51b3010 	ldr	r3, [fp, #-16]
     5ac:	e3530000 	cmp	r3, #0
     5b0:	0a000009 	beq	5dc <strncmp+0x74>
     5b4:	e51b3008 	ldr	r3, [fp, #-8]
     5b8:	e5d33000 	ldrb	r3, [r3]
     5bc:	e3530000 	cmp	r3, #0
     5c0:	0a000005 	beq	5dc <strncmp+0x74>
     5c4:	e51b3008 	ldr	r3, [fp, #-8]
     5c8:	e5d32000 	ldrb	r2, [r3]
     5cc:	e51b300c 	ldr	r3, [fp, #-12]
     5d0:	e5d33000 	ldrb	r3, [r3]
     5d4:	e1520003 	cmp	r2, r3
     5d8:	0affffe9 	beq	584 <strncmp+0x1c>
     5dc:	e51b3010 	ldr	r3, [fp, #-16]
     5e0:	e3530000 	cmp	r3, #0
     5e4:	1a000001 	bne	5f0 <strncmp+0x88>
     5e8:	e3a03000 	mov	r3, #0
     5ec:	ea000005 	b	608 <strncmp+0xa0>
     5f0:	e51b3008 	ldr	r3, [fp, #-8]
     5f4:	e5d33000 	ldrb	r3, [r3]
     5f8:	e1a02003 	mov	r2, r3
     5fc:	e51b300c 	ldr	r3, [fp, #-12]
     600:	e5d33000 	ldrb	r3, [r3]
     604:	e0423003 	sub	r3, r2, r3
     608:	e1a00003 	mov	r0, r3
     60c:	e28bd000 	add	sp, fp, #0
     610:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     614:	e12fff1e 	bx	lr

00000618 <strchr>:
     618:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     61c:	e28db000 	add	fp, sp, #0
     620:	e24dd00c 	sub	sp, sp, #12
     624:	e50b0008 	str	r0, [fp, #-8]
     628:	e1a03001 	mov	r3, r1
     62c:	e54b3009 	strb	r3, [fp, #-9]
     630:	ea000009 	b	65c <strchr+0x44>
     634:	e51b3008 	ldr	r3, [fp, #-8]
     638:	e5d33000 	ldrb	r3, [r3]
     63c:	e55b2009 	ldrb	r2, [fp, #-9]
     640:	e1520003 	cmp	r2, r3
     644:	1a000001 	bne	650 <strchr+0x38>
     648:	e51b3008 	ldr	r3, [fp, #-8]
     64c:	ea000007 	b	670 <strchr+0x58>
     650:	e51b3008 	ldr	r3, [fp, #-8]
     654:	e2833001 	add	r3, r3, #1
     658:	e50b3008 	str	r3, [fp, #-8]
     65c:	e51b3008 	ldr	r3, [fp, #-8]
     660:	e5d33000 	ldrb	r3, [r3]
     664:	e3530000 	cmp	r3, #0
     668:	1afffff1 	bne	634 <strchr+0x1c>
     66c:	e3a03000 	mov	r3, #0
     670:	e1a00003 	mov	r0, r3
     674:	e28bd000 	add	sp, fp, #0
     678:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     67c:	e12fff1e 	bx	lr

00000680 <fork>:
     680:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     684:	e1a04003 	mov	r4, r3
     688:	e1a03002 	mov	r3, r2
     68c:	e1a02001 	mov	r2, r1
     690:	e1a01000 	mov	r1, r0
     694:	e3a00001 	mov	r0, #1
     698:	ef000000 	svc	0x00000000
     69c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6a0:	e12fff1e 	bx	lr

000006a4 <exit>:
     6a4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6a8:	e1a04003 	mov	r4, r3
     6ac:	e1a03002 	mov	r3, r2
     6b0:	e1a02001 	mov	r2, r1
     6b4:	e1a01000 	mov	r1, r0
     6b8:	e3a00002 	mov	r0, #2
     6bc:	ef000000 	svc	0x00000000
     6c0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6c4:	e12fff1e 	bx	lr

000006c8 <wait>:
     6c8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6cc:	e1a04003 	mov	r4, r3
     6d0:	e1a03002 	mov	r3, r2
     6d4:	e1a02001 	mov	r2, r1
     6d8:	e1a01000 	mov	r1, r0
     6dc:	e3a00003 	mov	r0, #3
     6e0:	ef000000 	svc	0x00000000
     6e4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     6e8:	e12fff1e 	bx	lr

000006ec <pipe>:
     6ec:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     6f0:	e1a04003 	mov	r4, r3
     6f4:	e1a03002 	mov	r3, r2
     6f8:	e1a02001 	mov	r2, r1
     6fc:	e1a01000 	mov	r1, r0
     700:	e3a00004 	mov	r0, #4
     704:	ef000000 	svc	0x00000000
     708:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     70c:	e12fff1e 	bx	lr

00000710 <read>:
     710:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     714:	e1a04003 	mov	r4, r3
     718:	e1a03002 	mov	r3, r2
     71c:	e1a02001 	mov	r2, r1
     720:	e1a01000 	mov	r1, r0
     724:	e3a00005 	mov	r0, #5
     728:	ef000000 	svc	0x00000000
     72c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     730:	e12fff1e 	bx	lr

00000734 <write>:
     734:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     738:	e1a04003 	mov	r4, r3
     73c:	e1a03002 	mov	r3, r2
     740:	e1a02001 	mov	r2, r1
     744:	e1a01000 	mov	r1, r0
     748:	e3a00010 	mov	r0, #16
     74c:	ef000000 	svc	0x00000000
     750:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     754:	e12fff1e 	bx	lr

00000758 <close>:
     758:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     75c:	e1a04003 	mov	r4, r3
     760:	e1a03002 	mov	r3, r2
     764:	e1a02001 	mov	r2, r1
     768:	e1a01000 	mov	r1, r0
     76c:	e3a00015 	mov	r0, #21
     770:	ef000000 	svc	0x00000000
     774:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     778:	e12fff1e 	bx	lr

0000077c <kill>:
     77c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     780:	e1a04003 	mov	r4, r3
     784:	e1a03002 	mov	r3, r2
     788:	e1a02001 	mov	r2, r1
     78c:	e1a01000 	mov	r1, r0
     790:	e3a00006 	mov	r0, #6
     794:	ef000000 	svc	0x00000000
     798:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     79c:	e12fff1e 	bx	lr

000007a0 <exec>:
     7a0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7a4:	e1a04003 	mov	r4, r3
     7a8:	e1a03002 	mov	r3, r2
     7ac:	e1a02001 	mov	r2, r1
     7b0:	e1a01000 	mov	r1, r0
     7b4:	e3a00007 	mov	r0, #7
     7b8:	ef000000 	svc	0x00000000
     7bc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7c0:	e12fff1e 	bx	lr

000007c4 <open>:
     7c4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7c8:	e1a04003 	mov	r4, r3
     7cc:	e1a03002 	mov	r3, r2
     7d0:	e1a02001 	mov	r2, r1
     7d4:	e1a01000 	mov	r1, r0
     7d8:	e3a0000f 	mov	r0, #15
     7dc:	ef000000 	svc	0x00000000
     7e0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7e4:	e12fff1e 	bx	lr

000007e8 <mknod>:
     7e8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7ec:	e1a04003 	mov	r4, r3
     7f0:	e1a03002 	mov	r3, r2
     7f4:	e1a02001 	mov	r2, r1
     7f8:	e1a01000 	mov	r1, r0
     7fc:	e3a00011 	mov	r0, #17
     800:	ef000000 	svc	0x00000000
     804:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     808:	e12fff1e 	bx	lr

0000080c <unlink>:
     80c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     810:	e1a04003 	mov	r4, r3
     814:	e1a03002 	mov	r3, r2
     818:	e1a02001 	mov	r2, r1
     81c:	e1a01000 	mov	r1, r0
     820:	e3a00012 	mov	r0, #18
     824:	ef000000 	svc	0x00000000
     828:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     82c:	e12fff1e 	bx	lr

00000830 <fstat>:
     830:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     834:	e1a04003 	mov	r4, r3
     838:	e1a03002 	mov	r3, r2
     83c:	e1a02001 	mov	r2, r1
     840:	e1a01000 	mov	r1, r0
     844:	e3a00008 	mov	r0, #8
     848:	ef000000 	svc	0x00000000
     84c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     850:	e12fff1e 	bx	lr

00000854 <link>:
     854:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     858:	e1a04003 	mov	r4, r3
     85c:	e1a03002 	mov	r3, r2
     860:	e1a02001 	mov	r2, r1
     864:	e1a01000 	mov	r1, r0
     868:	e3a00013 	mov	r0, #19
     86c:	ef000000 	svc	0x00000000
     870:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     874:	e12fff1e 	bx	lr

00000878 <mkdir>:
     878:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     87c:	e1a04003 	mov	r4, r3
     880:	e1a03002 	mov	r3, r2
     884:	e1a02001 	mov	r2, r1
     888:	e1a01000 	mov	r1, r0
     88c:	e3a00014 	mov	r0, #20
     890:	ef000000 	svc	0x00000000
     894:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     898:	e12fff1e 	bx	lr

0000089c <chdir>:
     89c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8a0:	e1a04003 	mov	r4, r3
     8a4:	e1a03002 	mov	r3, r2
     8a8:	e1a02001 	mov	r2, r1
     8ac:	e1a01000 	mov	r1, r0
     8b0:	e3a00009 	mov	r0, #9
     8b4:	ef000000 	svc	0x00000000
     8b8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8bc:	e12fff1e 	bx	lr

000008c0 <dup>:
     8c0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8c4:	e1a04003 	mov	r4, r3
     8c8:	e1a03002 	mov	r3, r2
     8cc:	e1a02001 	mov	r2, r1
     8d0:	e1a01000 	mov	r1, r0
     8d4:	e3a0000a 	mov	r0, #10
     8d8:	ef000000 	svc	0x00000000
     8dc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8e0:	e12fff1e 	bx	lr

000008e4 <getpid>:
     8e4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8e8:	e1a04003 	mov	r4, r3
     8ec:	e1a03002 	mov	r3, r2
     8f0:	e1a02001 	mov	r2, r1
     8f4:	e1a01000 	mov	r1, r0
     8f8:	e3a0000b 	mov	r0, #11
     8fc:	ef000000 	svc	0x00000000
     900:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     904:	e12fff1e 	bx	lr

00000908 <sbrk>:
     908:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     90c:	e1a04003 	mov	r4, r3
     910:	e1a03002 	mov	r3, r2
     914:	e1a02001 	mov	r2, r1
     918:	e1a01000 	mov	r1, r0
     91c:	e3a0000c 	mov	r0, #12
     920:	ef000000 	svc	0x00000000
     924:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     928:	e12fff1e 	bx	lr

0000092c <sleep>:
     92c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     930:	e1a04003 	mov	r4, r3
     934:	e1a03002 	mov	r3, r2
     938:	e1a02001 	mov	r2, r1
     93c:	e1a01000 	mov	r1, r0
     940:	e3a0000d 	mov	r0, #13
     944:	ef000000 	svc	0x00000000
     948:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     94c:	e12fff1e 	bx	lr

00000950 <uptime>:
     950:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     954:	e1a04003 	mov	r4, r3
     958:	e1a03002 	mov	r3, r2
     95c:	e1a02001 	mov	r2, r1
     960:	e1a01000 	mov	r1, r0
     964:	e3a0000e 	mov	r0, #14
     968:	ef000000 	svc	0x00000000
     96c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     970:	e12fff1e 	bx	lr

00000974 <getprocinfo>:
     974:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     978:	e1a04003 	mov	r4, r3
     97c:	e1a03002 	mov	r3, r2
     980:	e1a02001 	mov	r2, r1
     984:	e1a01000 	mov	r1, r0
     988:	e3a00019 	mov	r0, #25
     98c:	ef000000 	svc	0x00000000
     990:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     994:	e12fff1e 	bx	lr

00000998 <settickets>:
     998:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     99c:	e1a04003 	mov	r4, r3
     9a0:	e1a03002 	mov	r3, r2
     9a4:	e1a02001 	mov	r2, r1
     9a8:	e1a01000 	mov	r1, r0
     9ac:	e3a00017 	mov	r0, #23
     9b0:	ef000000 	svc	0x00000000
     9b4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9b8:	e12fff1e 	bx	lr

000009bc <getpinfo>:
     9bc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9c0:	e1a04003 	mov	r4, r3
     9c4:	e1a03002 	mov	r3, r2
     9c8:	e1a02001 	mov	r2, r1
     9cc:	e1a01000 	mov	r1, r0
     9d0:	e3a00016 	mov	r0, #22
     9d4:	ef000000 	svc	0x00000000
     9d8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9dc:	e12fff1e 	bx	lr

000009e0 <srand>:
     9e0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9e4:	e1a04003 	mov	r4, r3
     9e8:	e1a03002 	mov	r3, r2
     9ec:	e1a02001 	mov	r2, r1
     9f0:	e1a01000 	mov	r1, r0
     9f4:	e3a00018 	mov	r0, #24
     9f8:	ef000000 	svc	0x00000000
     9fc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a00:	e12fff1e 	bx	lr

00000a04 <putc>:
     a04:	e92d4800 	push	{fp, lr}
     a08:	e28db004 	add	fp, sp, #4
     a0c:	e24dd008 	sub	sp, sp, #8
     a10:	e50b0008 	str	r0, [fp, #-8]
     a14:	e1a03001 	mov	r3, r1
     a18:	e54b3009 	strb	r3, [fp, #-9]
     a1c:	e24b3009 	sub	r3, fp, #9
     a20:	e3a02001 	mov	r2, #1
     a24:	e1a01003 	mov	r1, r3
     a28:	e51b0008 	ldr	r0, [fp, #-8]
     a2c:	ebffff40 	bl	734 <write>
     a30:	e1a00000 	nop			@ (mov r0, r0)
     a34:	e24bd004 	sub	sp, fp, #4
     a38:	e8bd8800 	pop	{fp, pc}

00000a3c <printint>:
     a3c:	e92d4800 	push	{fp, lr}
     a40:	e28db004 	add	fp, sp, #4
     a44:	e24dd030 	sub	sp, sp, #48	@ 0x30
     a48:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     a4c:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     a50:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     a54:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     a58:	e3a03000 	mov	r3, #0
     a5c:	e50b300c 	str	r3, [fp, #-12]
     a60:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     a64:	e3530000 	cmp	r3, #0
     a68:	0a000008 	beq	a90 <printint+0x54>
     a6c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a70:	e3530000 	cmp	r3, #0
     a74:	aa000005 	bge	a90 <printint+0x54>
     a78:	e3a03001 	mov	r3, #1
     a7c:	e50b300c 	str	r3, [fp, #-12]
     a80:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a84:	e2633000 	rsb	r3, r3, #0
     a88:	e50b3010 	str	r3, [fp, #-16]
     a8c:	ea000001 	b	a98 <printint+0x5c>
     a90:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     a94:	e50b3010 	str	r3, [fp, #-16]
     a98:	e3a03000 	mov	r3, #0
     a9c:	e50b3008 	str	r3, [fp, #-8]
     aa0:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     aa4:	e51b3010 	ldr	r3, [fp, #-16]
     aa8:	e1a01002 	mov	r1, r2
     aac:	e1a00003 	mov	r0, r3
     ab0:	eb0001d5 	bl	120c <__aeabi_uidivmod>
     ab4:	e1a03001 	mov	r3, r1
     ab8:	e1a01003 	mov	r1, r3
     abc:	e51b3008 	ldr	r3, [fp, #-8]
     ac0:	e2832001 	add	r2, r3, #1
     ac4:	e50b2008 	str	r2, [fp, #-8]
     ac8:	e59f20a0 	ldr	r2, [pc, #160]	@ b70 <printint+0x134>
     acc:	e7d22001 	ldrb	r2, [r2, r1]
     ad0:	e2433004 	sub	r3, r3, #4
     ad4:	e083300b 	add	r3, r3, fp
     ad8:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     adc:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     ae0:	e1a01003 	mov	r1, r3
     ae4:	e51b0010 	ldr	r0, [fp, #-16]
     ae8:	eb00018a 	bl	1118 <__udivsi3>
     aec:	e1a03000 	mov	r3, r0
     af0:	e50b3010 	str	r3, [fp, #-16]
     af4:	e51b3010 	ldr	r3, [fp, #-16]
     af8:	e3530000 	cmp	r3, #0
     afc:	1affffe7 	bne	aa0 <printint+0x64>
     b00:	e51b300c 	ldr	r3, [fp, #-12]
     b04:	e3530000 	cmp	r3, #0
     b08:	0a00000e 	beq	b48 <printint+0x10c>
     b0c:	e51b3008 	ldr	r3, [fp, #-8]
     b10:	e2832001 	add	r2, r3, #1
     b14:	e50b2008 	str	r2, [fp, #-8]
     b18:	e2433004 	sub	r3, r3, #4
     b1c:	e083300b 	add	r3, r3, fp
     b20:	e3a0202d 	mov	r2, #45	@ 0x2d
     b24:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     b28:	ea000006 	b	b48 <printint+0x10c>
     b2c:	e24b2020 	sub	r2, fp, #32
     b30:	e51b3008 	ldr	r3, [fp, #-8]
     b34:	e0823003 	add	r3, r2, r3
     b38:	e5d33000 	ldrb	r3, [r3]
     b3c:	e1a01003 	mov	r1, r3
     b40:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     b44:	ebffffae 	bl	a04 <putc>
     b48:	e51b3008 	ldr	r3, [fp, #-8]
     b4c:	e2433001 	sub	r3, r3, #1
     b50:	e50b3008 	str	r3, [fp, #-8]
     b54:	e51b3008 	ldr	r3, [fp, #-8]
     b58:	e3530000 	cmp	r3, #0
     b5c:	aafffff2 	bge	b2c <printint+0xf0>
     b60:	e1a00000 	nop			@ (mov r0, r0)
     b64:	e1a00000 	nop			@ (mov r0, r0)
     b68:	e24bd004 	sub	sp, fp, #4
     b6c:	e8bd8800 	pop	{fp, pc}
     b70:	00001298 	.word	0x00001298

00000b74 <printf>:
     b74:	e92d000e 	push	{r1, r2, r3}
     b78:	e92d4800 	push	{fp, lr}
     b7c:	e28db004 	add	fp, sp, #4
     b80:	e24dd024 	sub	sp, sp, #36	@ 0x24
     b84:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     b88:	e3a03000 	mov	r3, #0
     b8c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     b90:	e28b3008 	add	r3, fp, #8
     b94:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     b98:	e3a03000 	mov	r3, #0
     b9c:	e50b3010 	str	r3, [fp, #-16]
     ba0:	ea000074 	b	d78 <printf+0x204>
     ba4:	e59b2004 	ldr	r2, [fp, #4]
     ba8:	e51b3010 	ldr	r3, [fp, #-16]
     bac:	e0823003 	add	r3, r2, r3
     bb0:	e5d33000 	ldrb	r3, [r3]
     bb4:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     bb8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     bbc:	e3530000 	cmp	r3, #0
     bc0:	1a00000b 	bne	bf4 <printf+0x80>
     bc4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     bc8:	e3530025 	cmp	r3, #37	@ 0x25
     bcc:	1a000002 	bne	bdc <printf+0x68>
     bd0:	e3a03025 	mov	r3, #37	@ 0x25
     bd4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     bd8:	ea000063 	b	d6c <printf+0x1f8>
     bdc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     be0:	e6ef3073 	uxtb	r3, r3
     be4:	e1a01003 	mov	r1, r3
     be8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     bec:	ebffff84 	bl	a04 <putc>
     bf0:	ea00005d 	b	d6c <printf+0x1f8>
     bf4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     bf8:	e3530025 	cmp	r3, #37	@ 0x25
     bfc:	1a00005a 	bne	d6c <printf+0x1f8>
     c00:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c04:	e3530064 	cmp	r3, #100	@ 0x64
     c08:	1a00000a 	bne	c38 <printf+0xc4>
     c0c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c10:	e5933000 	ldr	r3, [r3]
     c14:	e1a01003 	mov	r1, r3
     c18:	e3a03001 	mov	r3, #1
     c1c:	e3a0200a 	mov	r2, #10
     c20:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c24:	ebffff84 	bl	a3c <printint>
     c28:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c2c:	e2833004 	add	r3, r3, #4
     c30:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c34:	ea00004a 	b	d64 <printf+0x1f0>
     c38:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c3c:	e3530078 	cmp	r3, #120	@ 0x78
     c40:	0a000002 	beq	c50 <printf+0xdc>
     c44:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c48:	e3530070 	cmp	r3, #112	@ 0x70
     c4c:	1a00000a 	bne	c7c <printf+0x108>
     c50:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c54:	e5933000 	ldr	r3, [r3]
     c58:	e1a01003 	mov	r1, r3
     c5c:	e3a03000 	mov	r3, #0
     c60:	e3a02010 	mov	r2, #16
     c64:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     c68:	ebffff73 	bl	a3c <printint>
     c6c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c70:	e2833004 	add	r3, r3, #4
     c74:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c78:	ea000039 	b	d64 <printf+0x1f0>
     c7c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     c80:	e3530073 	cmp	r3, #115	@ 0x73
     c84:	1a000018 	bne	cec <printf+0x178>
     c88:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c8c:	e5933000 	ldr	r3, [r3]
     c90:	e50b300c 	str	r3, [fp, #-12]
     c94:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c98:	e2833004 	add	r3, r3, #4
     c9c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ca0:	e51b300c 	ldr	r3, [fp, #-12]
     ca4:	e3530000 	cmp	r3, #0
     ca8:	1a00000a 	bne	cd8 <printf+0x164>
     cac:	e59f30f4 	ldr	r3, [pc, #244]	@ da8 <printf+0x234>
     cb0:	e50b300c 	str	r3, [fp, #-12]
     cb4:	ea000007 	b	cd8 <printf+0x164>
     cb8:	e51b300c 	ldr	r3, [fp, #-12]
     cbc:	e5d33000 	ldrb	r3, [r3]
     cc0:	e1a01003 	mov	r1, r3
     cc4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cc8:	ebffff4d 	bl	a04 <putc>
     ccc:	e51b300c 	ldr	r3, [fp, #-12]
     cd0:	e2833001 	add	r3, r3, #1
     cd4:	e50b300c 	str	r3, [fp, #-12]
     cd8:	e51b300c 	ldr	r3, [fp, #-12]
     cdc:	e5d33000 	ldrb	r3, [r3]
     ce0:	e3530000 	cmp	r3, #0
     ce4:	1afffff3 	bne	cb8 <printf+0x144>
     ce8:	ea00001d 	b	d64 <printf+0x1f0>
     cec:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cf0:	e3530063 	cmp	r3, #99	@ 0x63
     cf4:	1a000009 	bne	d20 <printf+0x1ac>
     cf8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     cfc:	e5933000 	ldr	r3, [r3]
     d00:	e6ef3073 	uxtb	r3, r3
     d04:	e1a01003 	mov	r1, r3
     d08:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d0c:	ebffff3c 	bl	a04 <putc>
     d10:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d14:	e2833004 	add	r3, r3, #4
     d18:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d1c:	ea000010 	b	d64 <printf+0x1f0>
     d20:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d24:	e3530025 	cmp	r3, #37	@ 0x25
     d28:	1a000005 	bne	d44 <printf+0x1d0>
     d2c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d30:	e6ef3073 	uxtb	r3, r3
     d34:	e1a01003 	mov	r1, r3
     d38:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d3c:	ebffff30 	bl	a04 <putc>
     d40:	ea000007 	b	d64 <printf+0x1f0>
     d44:	e3a01025 	mov	r1, #37	@ 0x25
     d48:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d4c:	ebffff2c 	bl	a04 <putc>
     d50:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d54:	e6ef3073 	uxtb	r3, r3
     d58:	e1a01003 	mov	r1, r3
     d5c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d60:	ebffff27 	bl	a04 <putc>
     d64:	e3a03000 	mov	r3, #0
     d68:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     d6c:	e51b3010 	ldr	r3, [fp, #-16]
     d70:	e2833001 	add	r3, r3, #1
     d74:	e50b3010 	str	r3, [fp, #-16]
     d78:	e59b2004 	ldr	r2, [fp, #4]
     d7c:	e51b3010 	ldr	r3, [fp, #-16]
     d80:	e0823003 	add	r3, r2, r3
     d84:	e5d33000 	ldrb	r3, [r3]
     d88:	e3530000 	cmp	r3, #0
     d8c:	1affff84 	bne	ba4 <printf+0x30>
     d90:	e1a00000 	nop			@ (mov r0, r0)
     d94:	e1a00000 	nop			@ (mov r0, r0)
     d98:	e24bd004 	sub	sp, fp, #4
     d9c:	e8bd4800 	pop	{fp, lr}
     da0:	e28dd00c 	add	sp, sp, #12
     da4:	e12fff1e 	bx	lr
     da8:	00001288 	.word	0x00001288

00000dac <free>:
     dac:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     db0:	e28db000 	add	fp, sp, #0
     db4:	e24dd014 	sub	sp, sp, #20
     db8:	e50b0010 	str	r0, [fp, #-16]
     dbc:	e51b3010 	ldr	r3, [fp, #-16]
     dc0:	e2433008 	sub	r3, r3, #8
     dc4:	e50b300c 	str	r3, [fp, #-12]
     dc8:	e59f3154 	ldr	r3, [pc, #340]	@ f24 <free+0x178>
     dcc:	e5933000 	ldr	r3, [r3]
     dd0:	e50b3008 	str	r3, [fp, #-8]
     dd4:	ea000010 	b	e1c <free+0x70>
     dd8:	e51b3008 	ldr	r3, [fp, #-8]
     ddc:	e5933000 	ldr	r3, [r3]
     de0:	e51b2008 	ldr	r2, [fp, #-8]
     de4:	e1520003 	cmp	r2, r3
     de8:	3a000008 	bcc	e10 <free+0x64>
     dec:	e51b200c 	ldr	r2, [fp, #-12]
     df0:	e51b3008 	ldr	r3, [fp, #-8]
     df4:	e1520003 	cmp	r2, r3
     df8:	8a000010 	bhi	e40 <free+0x94>
     dfc:	e51b3008 	ldr	r3, [fp, #-8]
     e00:	e5933000 	ldr	r3, [r3]
     e04:	e51b200c 	ldr	r2, [fp, #-12]
     e08:	e1520003 	cmp	r2, r3
     e0c:	3a00000b 	bcc	e40 <free+0x94>
     e10:	e51b3008 	ldr	r3, [fp, #-8]
     e14:	e5933000 	ldr	r3, [r3]
     e18:	e50b3008 	str	r3, [fp, #-8]
     e1c:	e51b200c 	ldr	r2, [fp, #-12]
     e20:	e51b3008 	ldr	r3, [fp, #-8]
     e24:	e1520003 	cmp	r2, r3
     e28:	9affffea 	bls	dd8 <free+0x2c>
     e2c:	e51b3008 	ldr	r3, [fp, #-8]
     e30:	e5933000 	ldr	r3, [r3]
     e34:	e51b200c 	ldr	r2, [fp, #-12]
     e38:	e1520003 	cmp	r2, r3
     e3c:	2affffe5 	bcs	dd8 <free+0x2c>
     e40:	e51b300c 	ldr	r3, [fp, #-12]
     e44:	e5933004 	ldr	r3, [r3, #4]
     e48:	e1a03183 	lsl	r3, r3, #3
     e4c:	e51b200c 	ldr	r2, [fp, #-12]
     e50:	e0822003 	add	r2, r2, r3
     e54:	e51b3008 	ldr	r3, [fp, #-8]
     e58:	e5933000 	ldr	r3, [r3]
     e5c:	e1520003 	cmp	r2, r3
     e60:	1a00000d 	bne	e9c <free+0xf0>
     e64:	e51b300c 	ldr	r3, [fp, #-12]
     e68:	e5932004 	ldr	r2, [r3, #4]
     e6c:	e51b3008 	ldr	r3, [fp, #-8]
     e70:	e5933000 	ldr	r3, [r3]
     e74:	e5933004 	ldr	r3, [r3, #4]
     e78:	e0822003 	add	r2, r2, r3
     e7c:	e51b300c 	ldr	r3, [fp, #-12]
     e80:	e5832004 	str	r2, [r3, #4]
     e84:	e51b3008 	ldr	r3, [fp, #-8]
     e88:	e5933000 	ldr	r3, [r3]
     e8c:	e5932000 	ldr	r2, [r3]
     e90:	e51b300c 	ldr	r3, [fp, #-12]
     e94:	e5832000 	str	r2, [r3]
     e98:	ea000003 	b	eac <free+0x100>
     e9c:	e51b3008 	ldr	r3, [fp, #-8]
     ea0:	e5932000 	ldr	r2, [r3]
     ea4:	e51b300c 	ldr	r3, [fp, #-12]
     ea8:	e5832000 	str	r2, [r3]
     eac:	e51b3008 	ldr	r3, [fp, #-8]
     eb0:	e5933004 	ldr	r3, [r3, #4]
     eb4:	e1a03183 	lsl	r3, r3, #3
     eb8:	e51b2008 	ldr	r2, [fp, #-8]
     ebc:	e0823003 	add	r3, r2, r3
     ec0:	e51b200c 	ldr	r2, [fp, #-12]
     ec4:	e1520003 	cmp	r2, r3
     ec8:	1a00000b 	bne	efc <free+0x150>
     ecc:	e51b3008 	ldr	r3, [fp, #-8]
     ed0:	e5932004 	ldr	r2, [r3, #4]
     ed4:	e51b300c 	ldr	r3, [fp, #-12]
     ed8:	e5933004 	ldr	r3, [r3, #4]
     edc:	e0822003 	add	r2, r2, r3
     ee0:	e51b3008 	ldr	r3, [fp, #-8]
     ee4:	e5832004 	str	r2, [r3, #4]
     ee8:	e51b300c 	ldr	r3, [fp, #-12]
     eec:	e5932000 	ldr	r2, [r3]
     ef0:	e51b3008 	ldr	r3, [fp, #-8]
     ef4:	e5832000 	str	r2, [r3]
     ef8:	ea000002 	b	f08 <free+0x15c>
     efc:	e51b3008 	ldr	r3, [fp, #-8]
     f00:	e51b200c 	ldr	r2, [fp, #-12]
     f04:	e5832000 	str	r2, [r3]
     f08:	e59f2014 	ldr	r2, [pc, #20]	@ f24 <free+0x178>
     f0c:	e51b3008 	ldr	r3, [fp, #-8]
     f10:	e5823000 	str	r3, [r2]
     f14:	e1a00000 	nop			@ (mov r0, r0)
     f18:	e28bd000 	add	sp, fp, #0
     f1c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     f20:	e12fff1e 	bx	lr
     f24:	000012b4 	.word	0x000012b4

00000f28 <morecore>:
     f28:	e92d4800 	push	{fp, lr}
     f2c:	e28db004 	add	fp, sp, #4
     f30:	e24dd010 	sub	sp, sp, #16
     f34:	e50b0010 	str	r0, [fp, #-16]
     f38:	e51b3010 	ldr	r3, [fp, #-16]
     f3c:	e3530a01 	cmp	r3, #4096	@ 0x1000
     f40:	2a000001 	bcs	f4c <morecore+0x24>
     f44:	e3a03a01 	mov	r3, #4096	@ 0x1000
     f48:	e50b3010 	str	r3, [fp, #-16]
     f4c:	e51b3010 	ldr	r3, [fp, #-16]
     f50:	e1a03183 	lsl	r3, r3, #3
     f54:	e1a00003 	mov	r0, r3
     f58:	ebfffe6a 	bl	908 <sbrk>
     f5c:	e50b0008 	str	r0, [fp, #-8]
     f60:	e51b3008 	ldr	r3, [fp, #-8]
     f64:	e3730001 	cmn	r3, #1
     f68:	1a000001 	bne	f74 <morecore+0x4c>
     f6c:	e3a03000 	mov	r3, #0
     f70:	ea00000a 	b	fa0 <morecore+0x78>
     f74:	e51b3008 	ldr	r3, [fp, #-8]
     f78:	e50b300c 	str	r3, [fp, #-12]
     f7c:	e51b300c 	ldr	r3, [fp, #-12]
     f80:	e51b2010 	ldr	r2, [fp, #-16]
     f84:	e5832004 	str	r2, [r3, #4]
     f88:	e51b300c 	ldr	r3, [fp, #-12]
     f8c:	e2833008 	add	r3, r3, #8
     f90:	e1a00003 	mov	r0, r3
     f94:	ebffff84 	bl	dac <free>
     f98:	e59f300c 	ldr	r3, [pc, #12]	@ fac <morecore+0x84>
     f9c:	e5933000 	ldr	r3, [r3]
     fa0:	e1a00003 	mov	r0, r3
     fa4:	e24bd004 	sub	sp, fp, #4
     fa8:	e8bd8800 	pop	{fp, pc}
     fac:	000012b4 	.word	0x000012b4

00000fb0 <malloc>:
     fb0:	e92d4800 	push	{fp, lr}
     fb4:	e28db004 	add	fp, sp, #4
     fb8:	e24dd018 	sub	sp, sp, #24
     fbc:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     fc0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     fc4:	e2833007 	add	r3, r3, #7
     fc8:	e1a031a3 	lsr	r3, r3, #3
     fcc:	e2833001 	add	r3, r3, #1
     fd0:	e50b3010 	str	r3, [fp, #-16]
     fd4:	e59f3134 	ldr	r3, [pc, #308]	@ 1110 <malloc+0x160>
     fd8:	e5933000 	ldr	r3, [r3]
     fdc:	e50b300c 	str	r3, [fp, #-12]
     fe0:	e51b300c 	ldr	r3, [fp, #-12]
     fe4:	e3530000 	cmp	r3, #0
     fe8:	1a00000b 	bne	101c <malloc+0x6c>
     fec:	e59f3120 	ldr	r3, [pc, #288]	@ 1114 <malloc+0x164>
     ff0:	e50b300c 	str	r3, [fp, #-12]
     ff4:	e59f2114 	ldr	r2, [pc, #276]	@ 1110 <malloc+0x160>
     ff8:	e51b300c 	ldr	r3, [fp, #-12]
     ffc:	e5823000 	str	r3, [r2]
    1000:	e59f3108 	ldr	r3, [pc, #264]	@ 1110 <malloc+0x160>
    1004:	e5933000 	ldr	r3, [r3]
    1008:	e59f2104 	ldr	r2, [pc, #260]	@ 1114 <malloc+0x164>
    100c:	e5823000 	str	r3, [r2]
    1010:	e59f30fc 	ldr	r3, [pc, #252]	@ 1114 <malloc+0x164>
    1014:	e3a02000 	mov	r2, #0
    1018:	e5832004 	str	r2, [r3, #4]
    101c:	e51b300c 	ldr	r3, [fp, #-12]
    1020:	e5933000 	ldr	r3, [r3]
    1024:	e50b3008 	str	r3, [fp, #-8]
    1028:	e51b3008 	ldr	r3, [fp, #-8]
    102c:	e5933004 	ldr	r3, [r3, #4]
    1030:	e51b2010 	ldr	r2, [fp, #-16]
    1034:	e1520003 	cmp	r2, r3
    1038:	8a00001e 	bhi	10b8 <malloc+0x108>
    103c:	e51b3008 	ldr	r3, [fp, #-8]
    1040:	e5933004 	ldr	r3, [r3, #4]
    1044:	e51b2010 	ldr	r2, [fp, #-16]
    1048:	e1520003 	cmp	r2, r3
    104c:	1a000004 	bne	1064 <malloc+0xb4>
    1050:	e51b3008 	ldr	r3, [fp, #-8]
    1054:	e5932000 	ldr	r2, [r3]
    1058:	e51b300c 	ldr	r3, [fp, #-12]
    105c:	e5832000 	str	r2, [r3]
    1060:	ea00000e 	b	10a0 <malloc+0xf0>
    1064:	e51b3008 	ldr	r3, [fp, #-8]
    1068:	e5932004 	ldr	r2, [r3, #4]
    106c:	e51b3010 	ldr	r3, [fp, #-16]
    1070:	e0422003 	sub	r2, r2, r3
    1074:	e51b3008 	ldr	r3, [fp, #-8]
    1078:	e5832004 	str	r2, [r3, #4]
    107c:	e51b3008 	ldr	r3, [fp, #-8]
    1080:	e5933004 	ldr	r3, [r3, #4]
    1084:	e1a03183 	lsl	r3, r3, #3
    1088:	e51b2008 	ldr	r2, [fp, #-8]
    108c:	e0823003 	add	r3, r2, r3
    1090:	e50b3008 	str	r3, [fp, #-8]
    1094:	e51b3008 	ldr	r3, [fp, #-8]
    1098:	e51b2010 	ldr	r2, [fp, #-16]
    109c:	e5832004 	str	r2, [r3, #4]
    10a0:	e59f2068 	ldr	r2, [pc, #104]	@ 1110 <malloc+0x160>
    10a4:	e51b300c 	ldr	r3, [fp, #-12]
    10a8:	e5823000 	str	r3, [r2]
    10ac:	e51b3008 	ldr	r3, [fp, #-8]
    10b0:	e2833008 	add	r3, r3, #8
    10b4:	ea000012 	b	1104 <malloc+0x154>
    10b8:	e59f3050 	ldr	r3, [pc, #80]	@ 1110 <malloc+0x160>
    10bc:	e5933000 	ldr	r3, [r3]
    10c0:	e51b2008 	ldr	r2, [fp, #-8]
    10c4:	e1520003 	cmp	r2, r3
    10c8:	1a000007 	bne	10ec <malloc+0x13c>
    10cc:	e51b0010 	ldr	r0, [fp, #-16]
    10d0:	ebffff94 	bl	f28 <morecore>
    10d4:	e50b0008 	str	r0, [fp, #-8]
    10d8:	e51b3008 	ldr	r3, [fp, #-8]
    10dc:	e3530000 	cmp	r3, #0
    10e0:	1a000001 	bne	10ec <malloc+0x13c>
    10e4:	e3a03000 	mov	r3, #0
    10e8:	ea000005 	b	1104 <malloc+0x154>
    10ec:	e51b3008 	ldr	r3, [fp, #-8]
    10f0:	e50b300c 	str	r3, [fp, #-12]
    10f4:	e51b3008 	ldr	r3, [fp, #-8]
    10f8:	e5933000 	ldr	r3, [r3]
    10fc:	e50b3008 	str	r3, [fp, #-8]
    1100:	eaffffc8 	b	1028 <malloc+0x78>
    1104:	e1a00003 	mov	r0, r3
    1108:	e24bd004 	sub	sp, fp, #4
    110c:	e8bd8800 	pop	{fp, pc}
    1110:	000012b4 	.word	0x000012b4
    1114:	000012ac 	.word	0x000012ac

00001118 <__udivsi3>:
    1118:	e2512001 	subs	r2, r1, #1
    111c:	012fff1e 	bxeq	lr
    1120:	3a000036 	bcc	1200 <__udivsi3+0xe8>
    1124:	e1500001 	cmp	r0, r1
    1128:	9a000022 	bls	11b8 <__udivsi3+0xa0>
    112c:	e1110002 	tst	r1, r2
    1130:	0a000023 	beq	11c4 <__udivsi3+0xac>
    1134:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    1138:	01a01181 	lsleq	r1, r1, #3
    113c:	03a03008 	moveq	r3, #8
    1140:	13a03001 	movne	r3, #1
    1144:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    1148:	31510000 	cmpcc	r1, r0
    114c:	31a01201 	lslcc	r1, r1, #4
    1150:	31a03203 	lslcc	r3, r3, #4
    1154:	3afffffa 	bcc	1144 <__udivsi3+0x2c>
    1158:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    115c:	31510000 	cmpcc	r1, r0
    1160:	31a01081 	lslcc	r1, r1, #1
    1164:	31a03083 	lslcc	r3, r3, #1
    1168:	3afffffa 	bcc	1158 <__udivsi3+0x40>
    116c:	e3a02000 	mov	r2, #0
    1170:	e1500001 	cmp	r0, r1
    1174:	20400001 	subcs	r0, r0, r1
    1178:	21822003 	orrcs	r2, r2, r3
    117c:	e15000a1 	cmp	r0, r1, lsr #1
    1180:	204000a1 	subcs	r0, r0, r1, lsr #1
    1184:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1188:	e1500121 	cmp	r0, r1, lsr #2
    118c:	20400121 	subcs	r0, r0, r1, lsr #2
    1190:	21822123 	orrcs	r2, r2, r3, lsr #2
    1194:	e15001a1 	cmp	r0, r1, lsr #3
    1198:	204001a1 	subcs	r0, r0, r1, lsr #3
    119c:	218221a3 	orrcs	r2, r2, r3, lsr #3
    11a0:	e3500000 	cmp	r0, #0
    11a4:	11b03223 	lsrsne	r3, r3, #4
    11a8:	11a01221 	lsrne	r1, r1, #4
    11ac:	1affffef 	bne	1170 <__udivsi3+0x58>
    11b0:	e1a00002 	mov	r0, r2
    11b4:	e12fff1e 	bx	lr
    11b8:	03a00001 	moveq	r0, #1
    11bc:	13a00000 	movne	r0, #0
    11c0:	e12fff1e 	bx	lr
    11c4:	e3510801 	cmp	r1, #65536	@ 0x10000
    11c8:	21a01821 	lsrcs	r1, r1, #16
    11cc:	23a02010 	movcs	r2, #16
    11d0:	33a02000 	movcc	r2, #0
    11d4:	e3510c01 	cmp	r1, #256	@ 0x100
    11d8:	21a01421 	lsrcs	r1, r1, #8
    11dc:	22822008 	addcs	r2, r2, #8
    11e0:	e3510010 	cmp	r1, #16
    11e4:	21a01221 	lsrcs	r1, r1, #4
    11e8:	22822004 	addcs	r2, r2, #4
    11ec:	e3510004 	cmp	r1, #4
    11f0:	82822003 	addhi	r2, r2, #3
    11f4:	908220a1 	addls	r2, r2, r1, lsr #1
    11f8:	e1a00230 	lsr	r0, r0, r2
    11fc:	e12fff1e 	bx	lr
    1200:	e3500000 	cmp	r0, #0
    1204:	13e00000 	mvnne	r0, #0
    1208:	ea000007 	b	122c <__aeabi_idiv0>

0000120c <__aeabi_uidivmod>:
    120c:	e3510000 	cmp	r1, #0
    1210:	0afffffa 	beq	1200 <__udivsi3+0xe8>
    1214:	e92d4003 	push	{r0, r1, lr}
    1218:	ebffffbe 	bl	1118 <__udivsi3>
    121c:	e8bd4006 	pop	{r1, r2, lr}
    1220:	e0030092 	mul	r3, r2, r0
    1224:	e0411003 	sub	r1, r1, r3
    1228:	e12fff1e 	bx	lr

0000122c <__aeabi_idiv0>:
    122c:	e12fff1e 	bx	lr
