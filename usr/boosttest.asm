
_boosttest:     file format elf32-littlearm


Disassembly of section .text:

00000000 <main>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd018 	sub	sp, sp, #24
       c:	e3a03000 	mov	r3, #0
      10:	e50b3008 	str	r3, [fp, #-8]
      14:	ea00005b 	b	188 <main+0x188>
      18:	eb0001d4 	bl	770 <fork>
      1c:	e50b0010 	str	r0, [fp, #-16]
      20:	e51b3010 	ldr	r3, [fp, #-16]
      24:	e3530000 	cmp	r3, #0
      28:	1a000053 	bne	17c <main+0x17c>
      2c:	e51b3008 	ldr	r3, [fp, #-8]
      30:	e3530000 	cmp	r3, #0
      34:	1a000004 	bne	4c <main+0x4c>
      38:	eb000265 	bl	9d4 <getpid>
      3c:	e1a03000 	mov	r3, r0
      40:	e3a01005 	mov	r1, #5
      44:	e1a00003 	mov	r0, r3
      48:	eb00028e 	bl	a88 <settickets>
      4c:	e51b3008 	ldr	r3, [fp, #-8]
      50:	e3530001 	cmp	r3, #1
      54:	1a000004 	bne	6c <main+0x6c>
      58:	eb00025d 	bl	9d4 <getpid>
      5c:	e1a03000 	mov	r3, r0
      60:	e3a0100a 	mov	r1, #10
      64:	e1a00003 	mov	r0, r3
      68:	eb000286 	bl	a88 <settickets>
      6c:	e51b3008 	ldr	r3, [fp, #-8]
      70:	e3530002 	cmp	r3, #2
      74:	1a000012 	bne	c4 <main+0xc4>
      78:	eb000255 	bl	9d4 <getpid>
      7c:	e1a03000 	mov	r3, r0
      80:	e3a01001 	mov	r1, #1
      84:	e1a00003 	mov	r0, r3
      88:	eb00027e 	bl	a88 <settickets>
      8c:	eb000250 	bl	9d4 <getpid>
      90:	e1a03000 	mov	r3, r0
      94:	e1a02003 	mov	r2, r3
      98:	e59f112c 	ldr	r1, [pc, #300]	@ 1cc <main+0x1cc>
      9c:	e3a00001 	mov	r0, #1
      a0:	eb0002ef 	bl	c64 <printf>
      a4:	e3a000c8 	mov	r0, #200	@ 0xc8
      a8:	eb00025b 	bl	a1c <sleep>
      ac:	eb000248 	bl	9d4 <getpid>
      b0:	e1a03000 	mov	r3, r0
      b4:	e1a02003 	mov	r2, r3
      b8:	e59f1110 	ldr	r1, [pc, #272]	@ 1d0 <main+0x1d0>
      bc:	e3a00001 	mov	r0, #1
      c0:	eb0002e7 	bl	c64 <printf>
      c4:	e51b3008 	ldr	r3, [fp, #-8]
      c8:	e3530002 	cmp	r3, #2
      cc:	1a00000a 	bne	fc <main+0xfc>
      d0:	e3a03000 	mov	r3, #0
      d4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      d8:	ea000002 	b	e8 <main+0xe8>
      dc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      e0:	e2833001 	add	r3, r3, #1
      e4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      e8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      ec:	e59f20e0 	ldr	r2, [pc, #224]	@ 1d4 <main+0x1d4>
      f0:	e1530002 	cmp	r3, r2
      f4:	bafffff8 	blt	dc <main+0xdc>
      f8:	ea000009 	b	124 <main+0x124>
      fc:	e3a03000 	mov	r3, #0
     100:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     104:	ea000002 	b	114 <main+0x114>
     108:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     10c:	e2833001 	add	r3, r3, #1
     110:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     114:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     118:	e59f20b8 	ldr	r2, [pc, #184]	@ 1d8 <main+0x1d8>
     11c:	e1530002 	cmp	r3, r2
     120:	bafffff8 	blt	108 <main+0x108>
     124:	e51b3008 	ldr	r3, [fp, #-8]
     128:	e3530002 	cmp	r3, #2
     12c:	1a000006 	bne	14c <main+0x14c>
     130:	eb000227 	bl	9d4 <getpid>
     134:	e1a03000 	mov	r3, r0
     138:	e1a02003 	mov	r2, r3
     13c:	e59f1098 	ldr	r1, [pc, #152]	@ 1dc <main+0x1dc>
     140:	e3a00001 	mov	r0, #1
     144:	eb0002c6 	bl	c64 <printf>
     148:	ea00000a 	b	178 <main+0x178>
     14c:	eb000220 	bl	9d4 <getpid>
     150:	e1a02000 	mov	r2, r0
     154:	e51b3008 	ldr	r3, [fp, #-8]
     158:	e3530000 	cmp	r3, #0
     15c:	1a000001 	bne	168 <main+0x168>
     160:	e3a03005 	mov	r3, #5
     164:	ea000000 	b	16c <main+0x16c>
     168:	e3a0300a 	mov	r3, #10
     16c:	e59f106c 	ldr	r1, [pc, #108]	@ 1e0 <main+0x1e0>
     170:	e3a00001 	mov	r0, #1
     174:	eb0002ba 	bl	c64 <printf>
     178:	eb000185 	bl	794 <exit>
     17c:	e51b3008 	ldr	r3, [fp, #-8]
     180:	e2833001 	add	r3, r3, #1
     184:	e50b3008 	str	r3, [fp, #-8]
     188:	e51b3008 	ldr	r3, [fp, #-8]
     18c:	e3530002 	cmp	r3, #2
     190:	daffffa0 	ble	18 <main+0x18>
     194:	e3a03000 	mov	r3, #0
     198:	e50b300c 	str	r3, [fp, #-12]
     19c:	ea000003 	b	1b0 <main+0x1b0>
     1a0:	eb000184 	bl	7b8 <wait>
     1a4:	e51b300c 	ldr	r3, [fp, #-12]
     1a8:	e2833001 	add	r3, r3, #1
     1ac:	e50b300c 	str	r3, [fp, #-12]
     1b0:	e51b300c 	ldr	r3, [fp, #-12]
     1b4:	e3530002 	cmp	r3, #2
     1b8:	dafffff8 	ble	1a0 <main+0x1a0>
     1bc:	e59f1020 	ldr	r1, [pc, #32]	@ 1e4 <main+0x1e4>
     1c0:	e3a00001 	mov	r0, #1
     1c4:	eb0002a6 	bl	c64 <printf>
     1c8:	eb000171 	bl	794 <exit>
     1cc:	00001320 	.word	0x00001320
     1d0:	0000134c 	.word	0x0000134c
     1d4:	000186a0 	.word	0x000186a0
     1d8:	0007a120 	.word	0x0007a120
     1dc:	00001384 	.word	0x00001384
     1e0:	000013ac 	.word	0x000013ac
     1e4:	000013d0 	.word	0x000013d0

000001e8 <strcpy>:
     1e8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     1ec:	e28db000 	add	fp, sp, #0
     1f0:	e24dd014 	sub	sp, sp, #20
     1f4:	e50b0010 	str	r0, [fp, #-16]
     1f8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     1fc:	e51b3010 	ldr	r3, [fp, #-16]
     200:	e50b3008 	str	r3, [fp, #-8]
     204:	e1a00000 	nop			@ (mov r0, r0)
     208:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     20c:	e2823001 	add	r3, r2, #1
     210:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     214:	e51b3010 	ldr	r3, [fp, #-16]
     218:	e2831001 	add	r1, r3, #1
     21c:	e50b1010 	str	r1, [fp, #-16]
     220:	e5d22000 	ldrb	r2, [r2]
     224:	e5c32000 	strb	r2, [r3]
     228:	e5d33000 	ldrb	r3, [r3]
     22c:	e3530000 	cmp	r3, #0
     230:	1afffff4 	bne	208 <strcpy+0x20>
     234:	e51b3008 	ldr	r3, [fp, #-8]
     238:	e1a00003 	mov	r0, r3
     23c:	e28bd000 	add	sp, fp, #0
     240:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     244:	e12fff1e 	bx	lr

00000248 <strcmp>:
     248:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     24c:	e28db000 	add	fp, sp, #0
     250:	e24dd00c 	sub	sp, sp, #12
     254:	e50b0008 	str	r0, [fp, #-8]
     258:	e50b100c 	str	r1, [fp, #-12]
     25c:	ea000005 	b	278 <strcmp+0x30>
     260:	e51b3008 	ldr	r3, [fp, #-8]
     264:	e2833001 	add	r3, r3, #1
     268:	e50b3008 	str	r3, [fp, #-8]
     26c:	e51b300c 	ldr	r3, [fp, #-12]
     270:	e2833001 	add	r3, r3, #1
     274:	e50b300c 	str	r3, [fp, #-12]
     278:	e51b3008 	ldr	r3, [fp, #-8]
     27c:	e5d33000 	ldrb	r3, [r3]
     280:	e3530000 	cmp	r3, #0
     284:	0a000005 	beq	2a0 <strcmp+0x58>
     288:	e51b3008 	ldr	r3, [fp, #-8]
     28c:	e5d32000 	ldrb	r2, [r3]
     290:	e51b300c 	ldr	r3, [fp, #-12]
     294:	e5d33000 	ldrb	r3, [r3]
     298:	e1520003 	cmp	r2, r3
     29c:	0affffef 	beq	260 <strcmp+0x18>
     2a0:	e51b3008 	ldr	r3, [fp, #-8]
     2a4:	e5d33000 	ldrb	r3, [r3]
     2a8:	e1a02003 	mov	r2, r3
     2ac:	e51b300c 	ldr	r3, [fp, #-12]
     2b0:	e5d33000 	ldrb	r3, [r3]
     2b4:	e0423003 	sub	r3, r2, r3
     2b8:	e1a00003 	mov	r0, r3
     2bc:	e28bd000 	add	sp, fp, #0
     2c0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     2c4:	e12fff1e 	bx	lr

000002c8 <strlen>:
     2c8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     2cc:	e28db000 	add	fp, sp, #0
     2d0:	e24dd014 	sub	sp, sp, #20
     2d4:	e50b0010 	str	r0, [fp, #-16]
     2d8:	e3a03000 	mov	r3, #0
     2dc:	e50b3008 	str	r3, [fp, #-8]
     2e0:	ea000002 	b	2f0 <strlen+0x28>
     2e4:	e51b3008 	ldr	r3, [fp, #-8]
     2e8:	e2833001 	add	r3, r3, #1
     2ec:	e50b3008 	str	r3, [fp, #-8]
     2f0:	e51b3008 	ldr	r3, [fp, #-8]
     2f4:	e51b2010 	ldr	r2, [fp, #-16]
     2f8:	e0823003 	add	r3, r2, r3
     2fc:	e5d33000 	ldrb	r3, [r3]
     300:	e3530000 	cmp	r3, #0
     304:	1afffff6 	bne	2e4 <strlen+0x1c>
     308:	e51b3008 	ldr	r3, [fp, #-8]
     30c:	e1a00003 	mov	r0, r3
     310:	e28bd000 	add	sp, fp, #0
     314:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     318:	e12fff1e 	bx	lr

0000031c <memset>:
     31c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     320:	e28db000 	add	fp, sp, #0
     324:	e24dd024 	sub	sp, sp, #36	@ 0x24
     328:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     32c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     330:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     334:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     338:	e50b3008 	str	r3, [fp, #-8]
     33c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     340:	e54b300d 	strb	r3, [fp, #-13]
     344:	e55b200d 	ldrb	r2, [fp, #-13]
     348:	e1a03002 	mov	r3, r2
     34c:	e1a03403 	lsl	r3, r3, #8
     350:	e0833002 	add	r3, r3, r2
     354:	e1a03803 	lsl	r3, r3, #16
     358:	e1a02003 	mov	r2, r3
     35c:	e55b300d 	ldrb	r3, [fp, #-13]
     360:	e1a03403 	lsl	r3, r3, #8
     364:	e1822003 	orr	r2, r2, r3
     368:	e55b300d 	ldrb	r3, [fp, #-13]
     36c:	e1823003 	orr	r3, r2, r3
     370:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     374:	ea000008 	b	39c <memset+0x80>
     378:	e51b3008 	ldr	r3, [fp, #-8]
     37c:	e55b200d 	ldrb	r2, [fp, #-13]
     380:	e5c32000 	strb	r2, [r3]
     384:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     388:	e2433001 	sub	r3, r3, #1
     38c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     390:	e51b3008 	ldr	r3, [fp, #-8]
     394:	e2833001 	add	r3, r3, #1
     398:	e50b3008 	str	r3, [fp, #-8]
     39c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     3a0:	e3530000 	cmp	r3, #0
     3a4:	0a000003 	beq	3b8 <memset+0x9c>
     3a8:	e51b3008 	ldr	r3, [fp, #-8]
     3ac:	e2033003 	and	r3, r3, #3
     3b0:	e3530000 	cmp	r3, #0
     3b4:	1affffef 	bne	378 <memset+0x5c>
     3b8:	e51b3008 	ldr	r3, [fp, #-8]
     3bc:	e50b300c 	str	r3, [fp, #-12]
     3c0:	ea000008 	b	3e8 <memset+0xcc>
     3c4:	e51b300c 	ldr	r3, [fp, #-12]
     3c8:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     3cc:	e5832000 	str	r2, [r3]
     3d0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     3d4:	e2433004 	sub	r3, r3, #4
     3d8:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     3dc:	e51b300c 	ldr	r3, [fp, #-12]
     3e0:	e2833004 	add	r3, r3, #4
     3e4:	e50b300c 	str	r3, [fp, #-12]
     3e8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     3ec:	e3530003 	cmp	r3, #3
     3f0:	8afffff3 	bhi	3c4 <memset+0xa8>
     3f4:	e51b300c 	ldr	r3, [fp, #-12]
     3f8:	e50b3008 	str	r3, [fp, #-8]
     3fc:	ea000008 	b	424 <memset+0x108>
     400:	e51b3008 	ldr	r3, [fp, #-8]
     404:	e55b200d 	ldrb	r2, [fp, #-13]
     408:	e5c32000 	strb	r2, [r3]
     40c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     410:	e2433001 	sub	r3, r3, #1
     414:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     418:	e51b3008 	ldr	r3, [fp, #-8]
     41c:	e2833001 	add	r3, r3, #1
     420:	e50b3008 	str	r3, [fp, #-8]
     424:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     428:	e3530000 	cmp	r3, #0
     42c:	1afffff3 	bne	400 <memset+0xe4>
     430:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     434:	e1a00003 	mov	r0, r3
     438:	e28bd000 	add	sp, fp, #0
     43c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     440:	e12fff1e 	bx	lr

00000444 <gets>:
     444:	e92d4800 	push	{fp, lr}
     448:	e28db004 	add	fp, sp, #4
     44c:	e24dd018 	sub	sp, sp, #24
     450:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     454:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     458:	e3a03000 	mov	r3, #0
     45c:	e50b3008 	str	r3, [fp, #-8]
     460:	ea000016 	b	4c0 <gets+0x7c>
     464:	e24b300d 	sub	r3, fp, #13
     468:	e3a02001 	mov	r2, #1
     46c:	e1a01003 	mov	r1, r3
     470:	e3a00000 	mov	r0, #0
     474:	eb0000e1 	bl	800 <read>
     478:	e50b000c 	str	r0, [fp, #-12]
     47c:	e51b300c 	ldr	r3, [fp, #-12]
     480:	e3530000 	cmp	r3, #0
     484:	da000013 	ble	4d8 <gets+0x94>
     488:	e51b3008 	ldr	r3, [fp, #-8]
     48c:	e2832001 	add	r2, r3, #1
     490:	e50b2008 	str	r2, [fp, #-8]
     494:	e1a02003 	mov	r2, r3
     498:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     49c:	e0833002 	add	r3, r3, r2
     4a0:	e55b200d 	ldrb	r2, [fp, #-13]
     4a4:	e5c32000 	strb	r2, [r3]
     4a8:	e55b300d 	ldrb	r3, [fp, #-13]
     4ac:	e353000a 	cmp	r3, #10
     4b0:	0a000009 	beq	4dc <gets+0x98>
     4b4:	e55b300d 	ldrb	r3, [fp, #-13]
     4b8:	e353000d 	cmp	r3, #13
     4bc:	0a000006 	beq	4dc <gets+0x98>
     4c0:	e51b3008 	ldr	r3, [fp, #-8]
     4c4:	e2833001 	add	r3, r3, #1
     4c8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     4cc:	e1520003 	cmp	r2, r3
     4d0:	caffffe3 	bgt	464 <gets+0x20>
     4d4:	ea000000 	b	4dc <gets+0x98>
     4d8:	e1a00000 	nop			@ (mov r0, r0)
     4dc:	e51b3008 	ldr	r3, [fp, #-8]
     4e0:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     4e4:	e0823003 	add	r3, r2, r3
     4e8:	e3a02000 	mov	r2, #0
     4ec:	e5c32000 	strb	r2, [r3]
     4f0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     4f4:	e1a00003 	mov	r0, r3
     4f8:	e24bd004 	sub	sp, fp, #4
     4fc:	e8bd8800 	pop	{fp, pc}

00000500 <stat>:
     500:	e92d4800 	push	{fp, lr}
     504:	e28db004 	add	fp, sp, #4
     508:	e24dd010 	sub	sp, sp, #16
     50c:	e50b0010 	str	r0, [fp, #-16]
     510:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     514:	e3a01000 	mov	r1, #0
     518:	e51b0010 	ldr	r0, [fp, #-16]
     51c:	eb0000e4 	bl	8b4 <open>
     520:	e50b0008 	str	r0, [fp, #-8]
     524:	e51b3008 	ldr	r3, [fp, #-8]
     528:	e3530000 	cmp	r3, #0
     52c:	aa000001 	bge	538 <stat+0x38>
     530:	e3e03000 	mvn	r3, #0
     534:	ea000006 	b	554 <stat+0x54>
     538:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     53c:	e51b0008 	ldr	r0, [fp, #-8]
     540:	eb0000f6 	bl	920 <fstat>
     544:	e50b000c 	str	r0, [fp, #-12]
     548:	e51b0008 	ldr	r0, [fp, #-8]
     54c:	eb0000bd 	bl	848 <close>
     550:	e51b300c 	ldr	r3, [fp, #-12]
     554:	e1a00003 	mov	r0, r3
     558:	e24bd004 	sub	sp, fp, #4
     55c:	e8bd8800 	pop	{fp, pc}

00000560 <atoi>:
     560:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     564:	e28db000 	add	fp, sp, #0
     568:	e24dd014 	sub	sp, sp, #20
     56c:	e50b0010 	str	r0, [fp, #-16]
     570:	e3a03000 	mov	r3, #0
     574:	e50b3008 	str	r3, [fp, #-8]
     578:	ea00000c 	b	5b0 <atoi+0x50>
     57c:	e51b2008 	ldr	r2, [fp, #-8]
     580:	e1a03002 	mov	r3, r2
     584:	e1a03103 	lsl	r3, r3, #2
     588:	e0833002 	add	r3, r3, r2
     58c:	e1a03083 	lsl	r3, r3, #1
     590:	e1a01003 	mov	r1, r3
     594:	e51b3010 	ldr	r3, [fp, #-16]
     598:	e2832001 	add	r2, r3, #1
     59c:	e50b2010 	str	r2, [fp, #-16]
     5a0:	e5d33000 	ldrb	r3, [r3]
     5a4:	e0813003 	add	r3, r1, r3
     5a8:	e2433030 	sub	r3, r3, #48	@ 0x30
     5ac:	e50b3008 	str	r3, [fp, #-8]
     5b0:	e51b3010 	ldr	r3, [fp, #-16]
     5b4:	e5d33000 	ldrb	r3, [r3]
     5b8:	e353002f 	cmp	r3, #47	@ 0x2f
     5bc:	9a000003 	bls	5d0 <atoi+0x70>
     5c0:	e51b3010 	ldr	r3, [fp, #-16]
     5c4:	e5d33000 	ldrb	r3, [r3]
     5c8:	e3530039 	cmp	r3, #57	@ 0x39
     5cc:	9affffea 	bls	57c <atoi+0x1c>
     5d0:	e51b3008 	ldr	r3, [fp, #-8]
     5d4:	e1a00003 	mov	r0, r3
     5d8:	e28bd000 	add	sp, fp, #0
     5dc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     5e0:	e12fff1e 	bx	lr

000005e4 <memmove>:
     5e4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     5e8:	e28db000 	add	fp, sp, #0
     5ec:	e24dd01c 	sub	sp, sp, #28
     5f0:	e50b0010 	str	r0, [fp, #-16]
     5f4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     5f8:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     5fc:	e51b3010 	ldr	r3, [fp, #-16]
     600:	e50b3008 	str	r3, [fp, #-8]
     604:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     608:	e50b300c 	str	r3, [fp, #-12]
     60c:	ea000007 	b	630 <memmove+0x4c>
     610:	e51b200c 	ldr	r2, [fp, #-12]
     614:	e2823001 	add	r3, r2, #1
     618:	e50b300c 	str	r3, [fp, #-12]
     61c:	e51b3008 	ldr	r3, [fp, #-8]
     620:	e2831001 	add	r1, r3, #1
     624:	e50b1008 	str	r1, [fp, #-8]
     628:	e5d22000 	ldrb	r2, [r2]
     62c:	e5c32000 	strb	r2, [r3]
     630:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     634:	e2432001 	sub	r2, r3, #1
     638:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     63c:	e3530000 	cmp	r3, #0
     640:	cafffff2 	bgt	610 <memmove+0x2c>
     644:	e51b3010 	ldr	r3, [fp, #-16]
     648:	e1a00003 	mov	r0, r3
     64c:	e28bd000 	add	sp, fp, #0
     650:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     654:	e12fff1e 	bx	lr

00000658 <strncmp>:
     658:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     65c:	e28db000 	add	fp, sp, #0
     660:	e24dd014 	sub	sp, sp, #20
     664:	e50b0008 	str	r0, [fp, #-8]
     668:	e50b100c 	str	r1, [fp, #-12]
     66c:	e50b2010 	str	r2, [fp, #-16]
     670:	ea000008 	b	698 <strncmp+0x40>
     674:	e51b3010 	ldr	r3, [fp, #-16]
     678:	e2433001 	sub	r3, r3, #1
     67c:	e50b3010 	str	r3, [fp, #-16]
     680:	e51b3008 	ldr	r3, [fp, #-8]
     684:	e2833001 	add	r3, r3, #1
     688:	e50b3008 	str	r3, [fp, #-8]
     68c:	e51b300c 	ldr	r3, [fp, #-12]
     690:	e2833001 	add	r3, r3, #1
     694:	e50b300c 	str	r3, [fp, #-12]
     698:	e51b3010 	ldr	r3, [fp, #-16]
     69c:	e3530000 	cmp	r3, #0
     6a0:	0a000009 	beq	6cc <strncmp+0x74>
     6a4:	e51b3008 	ldr	r3, [fp, #-8]
     6a8:	e5d33000 	ldrb	r3, [r3]
     6ac:	e3530000 	cmp	r3, #0
     6b0:	0a000005 	beq	6cc <strncmp+0x74>
     6b4:	e51b3008 	ldr	r3, [fp, #-8]
     6b8:	e5d32000 	ldrb	r2, [r3]
     6bc:	e51b300c 	ldr	r3, [fp, #-12]
     6c0:	e5d33000 	ldrb	r3, [r3]
     6c4:	e1520003 	cmp	r2, r3
     6c8:	0affffe9 	beq	674 <strncmp+0x1c>
     6cc:	e51b3010 	ldr	r3, [fp, #-16]
     6d0:	e3530000 	cmp	r3, #0
     6d4:	1a000001 	bne	6e0 <strncmp+0x88>
     6d8:	e3a03000 	mov	r3, #0
     6dc:	ea000005 	b	6f8 <strncmp+0xa0>
     6e0:	e51b3008 	ldr	r3, [fp, #-8]
     6e4:	e5d33000 	ldrb	r3, [r3]
     6e8:	e1a02003 	mov	r2, r3
     6ec:	e51b300c 	ldr	r3, [fp, #-12]
     6f0:	e5d33000 	ldrb	r3, [r3]
     6f4:	e0423003 	sub	r3, r2, r3
     6f8:	e1a00003 	mov	r0, r3
     6fc:	e28bd000 	add	sp, fp, #0
     700:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     704:	e12fff1e 	bx	lr

00000708 <strchr>:
     708:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     70c:	e28db000 	add	fp, sp, #0
     710:	e24dd00c 	sub	sp, sp, #12
     714:	e50b0008 	str	r0, [fp, #-8]
     718:	e1a03001 	mov	r3, r1
     71c:	e54b3009 	strb	r3, [fp, #-9]
     720:	ea000009 	b	74c <strchr+0x44>
     724:	e51b3008 	ldr	r3, [fp, #-8]
     728:	e5d33000 	ldrb	r3, [r3]
     72c:	e55b2009 	ldrb	r2, [fp, #-9]
     730:	e1520003 	cmp	r2, r3
     734:	1a000001 	bne	740 <strchr+0x38>
     738:	e51b3008 	ldr	r3, [fp, #-8]
     73c:	ea000007 	b	760 <strchr+0x58>
     740:	e51b3008 	ldr	r3, [fp, #-8]
     744:	e2833001 	add	r3, r3, #1
     748:	e50b3008 	str	r3, [fp, #-8]
     74c:	e51b3008 	ldr	r3, [fp, #-8]
     750:	e5d33000 	ldrb	r3, [r3]
     754:	e3530000 	cmp	r3, #0
     758:	1afffff1 	bne	724 <strchr+0x1c>
     75c:	e3a03000 	mov	r3, #0
     760:	e1a00003 	mov	r0, r3
     764:	e28bd000 	add	sp, fp, #0
     768:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     76c:	e12fff1e 	bx	lr

00000770 <fork>:
     770:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     774:	e1a04003 	mov	r4, r3
     778:	e1a03002 	mov	r3, r2
     77c:	e1a02001 	mov	r2, r1
     780:	e1a01000 	mov	r1, r0
     784:	e3a00001 	mov	r0, #1
     788:	ef000000 	svc	0x00000000
     78c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     790:	e12fff1e 	bx	lr

00000794 <exit>:
     794:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     798:	e1a04003 	mov	r4, r3
     79c:	e1a03002 	mov	r3, r2
     7a0:	e1a02001 	mov	r2, r1
     7a4:	e1a01000 	mov	r1, r0
     7a8:	e3a00002 	mov	r0, #2
     7ac:	ef000000 	svc	0x00000000
     7b0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7b4:	e12fff1e 	bx	lr

000007b8 <wait>:
     7b8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7bc:	e1a04003 	mov	r4, r3
     7c0:	e1a03002 	mov	r3, r2
     7c4:	e1a02001 	mov	r2, r1
     7c8:	e1a01000 	mov	r1, r0
     7cc:	e3a00003 	mov	r0, #3
     7d0:	ef000000 	svc	0x00000000
     7d4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7d8:	e12fff1e 	bx	lr

000007dc <pipe>:
     7dc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7e0:	e1a04003 	mov	r4, r3
     7e4:	e1a03002 	mov	r3, r2
     7e8:	e1a02001 	mov	r2, r1
     7ec:	e1a01000 	mov	r1, r0
     7f0:	e3a00004 	mov	r0, #4
     7f4:	ef000000 	svc	0x00000000
     7f8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7fc:	e12fff1e 	bx	lr

00000800 <read>:
     800:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     804:	e1a04003 	mov	r4, r3
     808:	e1a03002 	mov	r3, r2
     80c:	e1a02001 	mov	r2, r1
     810:	e1a01000 	mov	r1, r0
     814:	e3a00005 	mov	r0, #5
     818:	ef000000 	svc	0x00000000
     81c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     820:	e12fff1e 	bx	lr

00000824 <write>:
     824:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     828:	e1a04003 	mov	r4, r3
     82c:	e1a03002 	mov	r3, r2
     830:	e1a02001 	mov	r2, r1
     834:	e1a01000 	mov	r1, r0
     838:	e3a00010 	mov	r0, #16
     83c:	ef000000 	svc	0x00000000
     840:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     844:	e12fff1e 	bx	lr

00000848 <close>:
     848:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     84c:	e1a04003 	mov	r4, r3
     850:	e1a03002 	mov	r3, r2
     854:	e1a02001 	mov	r2, r1
     858:	e1a01000 	mov	r1, r0
     85c:	e3a00015 	mov	r0, #21
     860:	ef000000 	svc	0x00000000
     864:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     868:	e12fff1e 	bx	lr

0000086c <kill>:
     86c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     870:	e1a04003 	mov	r4, r3
     874:	e1a03002 	mov	r3, r2
     878:	e1a02001 	mov	r2, r1
     87c:	e1a01000 	mov	r1, r0
     880:	e3a00006 	mov	r0, #6
     884:	ef000000 	svc	0x00000000
     888:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     88c:	e12fff1e 	bx	lr

00000890 <exec>:
     890:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     894:	e1a04003 	mov	r4, r3
     898:	e1a03002 	mov	r3, r2
     89c:	e1a02001 	mov	r2, r1
     8a0:	e1a01000 	mov	r1, r0
     8a4:	e3a00007 	mov	r0, #7
     8a8:	ef000000 	svc	0x00000000
     8ac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8b0:	e12fff1e 	bx	lr

000008b4 <open>:
     8b4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8b8:	e1a04003 	mov	r4, r3
     8bc:	e1a03002 	mov	r3, r2
     8c0:	e1a02001 	mov	r2, r1
     8c4:	e1a01000 	mov	r1, r0
     8c8:	e3a0000f 	mov	r0, #15
     8cc:	ef000000 	svc	0x00000000
     8d0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8d4:	e12fff1e 	bx	lr

000008d8 <mknod>:
     8d8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8dc:	e1a04003 	mov	r4, r3
     8e0:	e1a03002 	mov	r3, r2
     8e4:	e1a02001 	mov	r2, r1
     8e8:	e1a01000 	mov	r1, r0
     8ec:	e3a00011 	mov	r0, #17
     8f0:	ef000000 	svc	0x00000000
     8f4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8f8:	e12fff1e 	bx	lr

000008fc <unlink>:
     8fc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     900:	e1a04003 	mov	r4, r3
     904:	e1a03002 	mov	r3, r2
     908:	e1a02001 	mov	r2, r1
     90c:	e1a01000 	mov	r1, r0
     910:	e3a00012 	mov	r0, #18
     914:	ef000000 	svc	0x00000000
     918:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     91c:	e12fff1e 	bx	lr

00000920 <fstat>:
     920:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     924:	e1a04003 	mov	r4, r3
     928:	e1a03002 	mov	r3, r2
     92c:	e1a02001 	mov	r2, r1
     930:	e1a01000 	mov	r1, r0
     934:	e3a00008 	mov	r0, #8
     938:	ef000000 	svc	0x00000000
     93c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     940:	e12fff1e 	bx	lr

00000944 <link>:
     944:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     948:	e1a04003 	mov	r4, r3
     94c:	e1a03002 	mov	r3, r2
     950:	e1a02001 	mov	r2, r1
     954:	e1a01000 	mov	r1, r0
     958:	e3a00013 	mov	r0, #19
     95c:	ef000000 	svc	0x00000000
     960:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     964:	e12fff1e 	bx	lr

00000968 <mkdir>:
     968:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     96c:	e1a04003 	mov	r4, r3
     970:	e1a03002 	mov	r3, r2
     974:	e1a02001 	mov	r2, r1
     978:	e1a01000 	mov	r1, r0
     97c:	e3a00014 	mov	r0, #20
     980:	ef000000 	svc	0x00000000
     984:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     988:	e12fff1e 	bx	lr

0000098c <chdir>:
     98c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     990:	e1a04003 	mov	r4, r3
     994:	e1a03002 	mov	r3, r2
     998:	e1a02001 	mov	r2, r1
     99c:	e1a01000 	mov	r1, r0
     9a0:	e3a00009 	mov	r0, #9
     9a4:	ef000000 	svc	0x00000000
     9a8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9ac:	e12fff1e 	bx	lr

000009b0 <dup>:
     9b0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9b4:	e1a04003 	mov	r4, r3
     9b8:	e1a03002 	mov	r3, r2
     9bc:	e1a02001 	mov	r2, r1
     9c0:	e1a01000 	mov	r1, r0
     9c4:	e3a0000a 	mov	r0, #10
     9c8:	ef000000 	svc	0x00000000
     9cc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9d0:	e12fff1e 	bx	lr

000009d4 <getpid>:
     9d4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9d8:	e1a04003 	mov	r4, r3
     9dc:	e1a03002 	mov	r3, r2
     9e0:	e1a02001 	mov	r2, r1
     9e4:	e1a01000 	mov	r1, r0
     9e8:	e3a0000b 	mov	r0, #11
     9ec:	ef000000 	svc	0x00000000
     9f0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9f4:	e12fff1e 	bx	lr

000009f8 <sbrk>:
     9f8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9fc:	e1a04003 	mov	r4, r3
     a00:	e1a03002 	mov	r3, r2
     a04:	e1a02001 	mov	r2, r1
     a08:	e1a01000 	mov	r1, r0
     a0c:	e3a0000c 	mov	r0, #12
     a10:	ef000000 	svc	0x00000000
     a14:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a18:	e12fff1e 	bx	lr

00000a1c <sleep>:
     a1c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a20:	e1a04003 	mov	r4, r3
     a24:	e1a03002 	mov	r3, r2
     a28:	e1a02001 	mov	r2, r1
     a2c:	e1a01000 	mov	r1, r0
     a30:	e3a0000d 	mov	r0, #13
     a34:	ef000000 	svc	0x00000000
     a38:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a3c:	e12fff1e 	bx	lr

00000a40 <uptime>:
     a40:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a44:	e1a04003 	mov	r4, r3
     a48:	e1a03002 	mov	r3, r2
     a4c:	e1a02001 	mov	r2, r1
     a50:	e1a01000 	mov	r1, r0
     a54:	e3a0000e 	mov	r0, #14
     a58:	ef000000 	svc	0x00000000
     a5c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a60:	e12fff1e 	bx	lr

00000a64 <getprocinfo>:
     a64:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a68:	e1a04003 	mov	r4, r3
     a6c:	e1a03002 	mov	r3, r2
     a70:	e1a02001 	mov	r2, r1
     a74:	e1a01000 	mov	r1, r0
     a78:	e3a00019 	mov	r0, #25
     a7c:	ef000000 	svc	0x00000000
     a80:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a84:	e12fff1e 	bx	lr

00000a88 <settickets>:
     a88:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a8c:	e1a04003 	mov	r4, r3
     a90:	e1a03002 	mov	r3, r2
     a94:	e1a02001 	mov	r2, r1
     a98:	e1a01000 	mov	r1, r0
     a9c:	e3a00017 	mov	r0, #23
     aa0:	ef000000 	svc	0x00000000
     aa4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     aa8:	e12fff1e 	bx	lr

00000aac <getpinfo>:
     aac:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ab0:	e1a04003 	mov	r4, r3
     ab4:	e1a03002 	mov	r3, r2
     ab8:	e1a02001 	mov	r2, r1
     abc:	e1a01000 	mov	r1, r0
     ac0:	e3a00016 	mov	r0, #22
     ac4:	ef000000 	svc	0x00000000
     ac8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     acc:	e12fff1e 	bx	lr

00000ad0 <srand>:
     ad0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ad4:	e1a04003 	mov	r4, r3
     ad8:	e1a03002 	mov	r3, r2
     adc:	e1a02001 	mov	r2, r1
     ae0:	e1a01000 	mov	r1, r0
     ae4:	e3a00018 	mov	r0, #24
     ae8:	ef000000 	svc	0x00000000
     aec:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     af0:	e12fff1e 	bx	lr

00000af4 <putc>:
     af4:	e92d4800 	push	{fp, lr}
     af8:	e28db004 	add	fp, sp, #4
     afc:	e24dd008 	sub	sp, sp, #8
     b00:	e50b0008 	str	r0, [fp, #-8]
     b04:	e1a03001 	mov	r3, r1
     b08:	e54b3009 	strb	r3, [fp, #-9]
     b0c:	e24b3009 	sub	r3, fp, #9
     b10:	e3a02001 	mov	r2, #1
     b14:	e1a01003 	mov	r1, r3
     b18:	e51b0008 	ldr	r0, [fp, #-8]
     b1c:	ebffff40 	bl	824 <write>
     b20:	e1a00000 	nop			@ (mov r0, r0)
     b24:	e24bd004 	sub	sp, fp, #4
     b28:	e8bd8800 	pop	{fp, pc}

00000b2c <printint>:
     b2c:	e92d4800 	push	{fp, lr}
     b30:	e28db004 	add	fp, sp, #4
     b34:	e24dd030 	sub	sp, sp, #48	@ 0x30
     b38:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     b3c:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     b40:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     b44:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     b48:	e3a03000 	mov	r3, #0
     b4c:	e50b300c 	str	r3, [fp, #-12]
     b50:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     b54:	e3530000 	cmp	r3, #0
     b58:	0a000008 	beq	b80 <printint+0x54>
     b5c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b60:	e3530000 	cmp	r3, #0
     b64:	aa000005 	bge	b80 <printint+0x54>
     b68:	e3a03001 	mov	r3, #1
     b6c:	e50b300c 	str	r3, [fp, #-12]
     b70:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b74:	e2633000 	rsb	r3, r3, #0
     b78:	e50b3010 	str	r3, [fp, #-16]
     b7c:	ea000001 	b	b88 <printint+0x5c>
     b80:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     b84:	e50b3010 	str	r3, [fp, #-16]
     b88:	e3a03000 	mov	r3, #0
     b8c:	e50b3008 	str	r3, [fp, #-8]
     b90:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     b94:	e51b3010 	ldr	r3, [fp, #-16]
     b98:	e1a01002 	mov	r1, r2
     b9c:	e1a00003 	mov	r0, r3
     ba0:	eb0001d5 	bl	12fc <__aeabi_uidivmod>
     ba4:	e1a03001 	mov	r3, r1
     ba8:	e1a01003 	mov	r1, r3
     bac:	e51b3008 	ldr	r3, [fp, #-8]
     bb0:	e2832001 	add	r2, r3, #1
     bb4:	e50b2008 	str	r2, [fp, #-8]
     bb8:	e59f20a0 	ldr	r2, [pc, #160]	@ c60 <printint+0x134>
     bbc:	e7d22001 	ldrb	r2, [r2, r1]
     bc0:	e2433004 	sub	r3, r3, #4
     bc4:	e083300b 	add	r3, r3, fp
     bc8:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     bcc:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     bd0:	e1a01003 	mov	r1, r3
     bd4:	e51b0010 	ldr	r0, [fp, #-16]
     bd8:	eb00018a 	bl	1208 <__udivsi3>
     bdc:	e1a03000 	mov	r3, r0
     be0:	e50b3010 	str	r3, [fp, #-16]
     be4:	e51b3010 	ldr	r3, [fp, #-16]
     be8:	e3530000 	cmp	r3, #0
     bec:	1affffe7 	bne	b90 <printint+0x64>
     bf0:	e51b300c 	ldr	r3, [fp, #-12]
     bf4:	e3530000 	cmp	r3, #0
     bf8:	0a00000e 	beq	c38 <printint+0x10c>
     bfc:	e51b3008 	ldr	r3, [fp, #-8]
     c00:	e2832001 	add	r2, r3, #1
     c04:	e50b2008 	str	r2, [fp, #-8]
     c08:	e2433004 	sub	r3, r3, #4
     c0c:	e083300b 	add	r3, r3, fp
     c10:	e3a0202d 	mov	r2, #45	@ 0x2d
     c14:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     c18:	ea000006 	b	c38 <printint+0x10c>
     c1c:	e24b2020 	sub	r2, fp, #32
     c20:	e51b3008 	ldr	r3, [fp, #-8]
     c24:	e0823003 	add	r3, r2, r3
     c28:	e5d33000 	ldrb	r3, [r3]
     c2c:	e1a01003 	mov	r1, r3
     c30:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     c34:	ebffffae 	bl	af4 <putc>
     c38:	e51b3008 	ldr	r3, [fp, #-8]
     c3c:	e2433001 	sub	r3, r3, #1
     c40:	e50b3008 	str	r3, [fp, #-8]
     c44:	e51b3008 	ldr	r3, [fp, #-8]
     c48:	e3530000 	cmp	r3, #0
     c4c:	aafffff2 	bge	c1c <printint+0xf0>
     c50:	e1a00000 	nop			@ (mov r0, r0)
     c54:	e1a00000 	nop			@ (mov r0, r0)
     c58:	e24bd004 	sub	sp, fp, #4
     c5c:	e8bd8800 	pop	{fp, pc}
     c60:	000013fc 	.word	0x000013fc

00000c64 <printf>:
     c64:	e92d000e 	push	{r1, r2, r3}
     c68:	e92d4800 	push	{fp, lr}
     c6c:	e28db004 	add	fp, sp, #4
     c70:	e24dd024 	sub	sp, sp, #36	@ 0x24
     c74:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     c78:	e3a03000 	mov	r3, #0
     c7c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     c80:	e28b3008 	add	r3, fp, #8
     c84:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     c88:	e3a03000 	mov	r3, #0
     c8c:	e50b3010 	str	r3, [fp, #-16]
     c90:	ea000074 	b	e68 <printf+0x204>
     c94:	e59b2004 	ldr	r2, [fp, #4]
     c98:	e51b3010 	ldr	r3, [fp, #-16]
     c9c:	e0823003 	add	r3, r2, r3
     ca0:	e5d33000 	ldrb	r3, [r3]
     ca4:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     ca8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     cac:	e3530000 	cmp	r3, #0
     cb0:	1a00000b 	bne	ce4 <printf+0x80>
     cb4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cb8:	e3530025 	cmp	r3, #37	@ 0x25
     cbc:	1a000002 	bne	ccc <printf+0x68>
     cc0:	e3a03025 	mov	r3, #37	@ 0x25
     cc4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     cc8:	ea000063 	b	e5c <printf+0x1f8>
     ccc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cd0:	e6ef3073 	uxtb	r3, r3
     cd4:	e1a01003 	mov	r1, r3
     cd8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     cdc:	ebffff84 	bl	af4 <putc>
     ce0:	ea00005d 	b	e5c <printf+0x1f8>
     ce4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     ce8:	e3530025 	cmp	r3, #37	@ 0x25
     cec:	1a00005a 	bne	e5c <printf+0x1f8>
     cf0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     cf4:	e3530064 	cmp	r3, #100	@ 0x64
     cf8:	1a00000a 	bne	d28 <printf+0xc4>
     cfc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d00:	e5933000 	ldr	r3, [r3]
     d04:	e1a01003 	mov	r1, r3
     d08:	e3a03001 	mov	r3, #1
     d0c:	e3a0200a 	mov	r2, #10
     d10:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d14:	ebffff84 	bl	b2c <printint>
     d18:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d1c:	e2833004 	add	r3, r3, #4
     d20:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d24:	ea00004a 	b	e54 <printf+0x1f0>
     d28:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d2c:	e3530078 	cmp	r3, #120	@ 0x78
     d30:	0a000002 	beq	d40 <printf+0xdc>
     d34:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d38:	e3530070 	cmp	r3, #112	@ 0x70
     d3c:	1a00000a 	bne	d6c <printf+0x108>
     d40:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d44:	e5933000 	ldr	r3, [r3]
     d48:	e1a01003 	mov	r1, r3
     d4c:	e3a03000 	mov	r3, #0
     d50:	e3a02010 	mov	r2, #16
     d54:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d58:	ebffff73 	bl	b2c <printint>
     d5c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d60:	e2833004 	add	r3, r3, #4
     d64:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d68:	ea000039 	b	e54 <printf+0x1f0>
     d6c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d70:	e3530073 	cmp	r3, #115	@ 0x73
     d74:	1a000018 	bne	ddc <printf+0x178>
     d78:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d7c:	e5933000 	ldr	r3, [r3]
     d80:	e50b300c 	str	r3, [fp, #-12]
     d84:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d88:	e2833004 	add	r3, r3, #4
     d8c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d90:	e51b300c 	ldr	r3, [fp, #-12]
     d94:	e3530000 	cmp	r3, #0
     d98:	1a00000a 	bne	dc8 <printf+0x164>
     d9c:	e59f30f4 	ldr	r3, [pc, #244]	@ e98 <printf+0x234>
     da0:	e50b300c 	str	r3, [fp, #-12]
     da4:	ea000007 	b	dc8 <printf+0x164>
     da8:	e51b300c 	ldr	r3, [fp, #-12]
     dac:	e5d33000 	ldrb	r3, [r3]
     db0:	e1a01003 	mov	r1, r3
     db4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     db8:	ebffff4d 	bl	af4 <putc>
     dbc:	e51b300c 	ldr	r3, [fp, #-12]
     dc0:	e2833001 	add	r3, r3, #1
     dc4:	e50b300c 	str	r3, [fp, #-12]
     dc8:	e51b300c 	ldr	r3, [fp, #-12]
     dcc:	e5d33000 	ldrb	r3, [r3]
     dd0:	e3530000 	cmp	r3, #0
     dd4:	1afffff3 	bne	da8 <printf+0x144>
     dd8:	ea00001d 	b	e54 <printf+0x1f0>
     ddc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     de0:	e3530063 	cmp	r3, #99	@ 0x63
     de4:	1a000009 	bne	e10 <printf+0x1ac>
     de8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     dec:	e5933000 	ldr	r3, [r3]
     df0:	e6ef3073 	uxtb	r3, r3
     df4:	e1a01003 	mov	r1, r3
     df8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     dfc:	ebffff3c 	bl	af4 <putc>
     e00:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e04:	e2833004 	add	r3, r3, #4
     e08:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     e0c:	ea000010 	b	e54 <printf+0x1f0>
     e10:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e14:	e3530025 	cmp	r3, #37	@ 0x25
     e18:	1a000005 	bne	e34 <printf+0x1d0>
     e1c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e20:	e6ef3073 	uxtb	r3, r3
     e24:	e1a01003 	mov	r1, r3
     e28:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e2c:	ebffff30 	bl	af4 <putc>
     e30:	ea000007 	b	e54 <printf+0x1f0>
     e34:	e3a01025 	mov	r1, #37	@ 0x25
     e38:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e3c:	ebffff2c 	bl	af4 <putc>
     e40:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e44:	e6ef3073 	uxtb	r3, r3
     e48:	e1a01003 	mov	r1, r3
     e4c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e50:	ebffff27 	bl	af4 <putc>
     e54:	e3a03000 	mov	r3, #0
     e58:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     e5c:	e51b3010 	ldr	r3, [fp, #-16]
     e60:	e2833001 	add	r3, r3, #1
     e64:	e50b3010 	str	r3, [fp, #-16]
     e68:	e59b2004 	ldr	r2, [fp, #4]
     e6c:	e51b3010 	ldr	r3, [fp, #-16]
     e70:	e0823003 	add	r3, r2, r3
     e74:	e5d33000 	ldrb	r3, [r3]
     e78:	e3530000 	cmp	r3, #0
     e7c:	1affff84 	bne	c94 <printf+0x30>
     e80:	e1a00000 	nop			@ (mov r0, r0)
     e84:	e1a00000 	nop			@ (mov r0, r0)
     e88:	e24bd004 	sub	sp, fp, #4
     e8c:	e8bd4800 	pop	{fp, lr}
     e90:	e28dd00c 	add	sp, sp, #12
     e94:	e12fff1e 	bx	lr
     e98:	000013f4 	.word	0x000013f4

00000e9c <free>:
     e9c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     ea0:	e28db000 	add	fp, sp, #0
     ea4:	e24dd014 	sub	sp, sp, #20
     ea8:	e50b0010 	str	r0, [fp, #-16]
     eac:	e51b3010 	ldr	r3, [fp, #-16]
     eb0:	e2433008 	sub	r3, r3, #8
     eb4:	e50b300c 	str	r3, [fp, #-12]
     eb8:	e59f3154 	ldr	r3, [pc, #340]	@ 1014 <free+0x178>
     ebc:	e5933000 	ldr	r3, [r3]
     ec0:	e50b3008 	str	r3, [fp, #-8]
     ec4:	ea000010 	b	f0c <free+0x70>
     ec8:	e51b3008 	ldr	r3, [fp, #-8]
     ecc:	e5933000 	ldr	r3, [r3]
     ed0:	e51b2008 	ldr	r2, [fp, #-8]
     ed4:	e1520003 	cmp	r2, r3
     ed8:	3a000008 	bcc	f00 <free+0x64>
     edc:	e51b200c 	ldr	r2, [fp, #-12]
     ee0:	e51b3008 	ldr	r3, [fp, #-8]
     ee4:	e1520003 	cmp	r2, r3
     ee8:	8a000010 	bhi	f30 <free+0x94>
     eec:	e51b3008 	ldr	r3, [fp, #-8]
     ef0:	e5933000 	ldr	r3, [r3]
     ef4:	e51b200c 	ldr	r2, [fp, #-12]
     ef8:	e1520003 	cmp	r2, r3
     efc:	3a00000b 	bcc	f30 <free+0x94>
     f00:	e51b3008 	ldr	r3, [fp, #-8]
     f04:	e5933000 	ldr	r3, [r3]
     f08:	e50b3008 	str	r3, [fp, #-8]
     f0c:	e51b200c 	ldr	r2, [fp, #-12]
     f10:	e51b3008 	ldr	r3, [fp, #-8]
     f14:	e1520003 	cmp	r2, r3
     f18:	9affffea 	bls	ec8 <free+0x2c>
     f1c:	e51b3008 	ldr	r3, [fp, #-8]
     f20:	e5933000 	ldr	r3, [r3]
     f24:	e51b200c 	ldr	r2, [fp, #-12]
     f28:	e1520003 	cmp	r2, r3
     f2c:	2affffe5 	bcs	ec8 <free+0x2c>
     f30:	e51b300c 	ldr	r3, [fp, #-12]
     f34:	e5933004 	ldr	r3, [r3, #4]
     f38:	e1a03183 	lsl	r3, r3, #3
     f3c:	e51b200c 	ldr	r2, [fp, #-12]
     f40:	e0822003 	add	r2, r2, r3
     f44:	e51b3008 	ldr	r3, [fp, #-8]
     f48:	e5933000 	ldr	r3, [r3]
     f4c:	e1520003 	cmp	r2, r3
     f50:	1a00000d 	bne	f8c <free+0xf0>
     f54:	e51b300c 	ldr	r3, [fp, #-12]
     f58:	e5932004 	ldr	r2, [r3, #4]
     f5c:	e51b3008 	ldr	r3, [fp, #-8]
     f60:	e5933000 	ldr	r3, [r3]
     f64:	e5933004 	ldr	r3, [r3, #4]
     f68:	e0822003 	add	r2, r2, r3
     f6c:	e51b300c 	ldr	r3, [fp, #-12]
     f70:	e5832004 	str	r2, [r3, #4]
     f74:	e51b3008 	ldr	r3, [fp, #-8]
     f78:	e5933000 	ldr	r3, [r3]
     f7c:	e5932000 	ldr	r2, [r3]
     f80:	e51b300c 	ldr	r3, [fp, #-12]
     f84:	e5832000 	str	r2, [r3]
     f88:	ea000003 	b	f9c <free+0x100>
     f8c:	e51b3008 	ldr	r3, [fp, #-8]
     f90:	e5932000 	ldr	r2, [r3]
     f94:	e51b300c 	ldr	r3, [fp, #-12]
     f98:	e5832000 	str	r2, [r3]
     f9c:	e51b3008 	ldr	r3, [fp, #-8]
     fa0:	e5933004 	ldr	r3, [r3, #4]
     fa4:	e1a03183 	lsl	r3, r3, #3
     fa8:	e51b2008 	ldr	r2, [fp, #-8]
     fac:	e0823003 	add	r3, r2, r3
     fb0:	e51b200c 	ldr	r2, [fp, #-12]
     fb4:	e1520003 	cmp	r2, r3
     fb8:	1a00000b 	bne	fec <free+0x150>
     fbc:	e51b3008 	ldr	r3, [fp, #-8]
     fc0:	e5932004 	ldr	r2, [r3, #4]
     fc4:	e51b300c 	ldr	r3, [fp, #-12]
     fc8:	e5933004 	ldr	r3, [r3, #4]
     fcc:	e0822003 	add	r2, r2, r3
     fd0:	e51b3008 	ldr	r3, [fp, #-8]
     fd4:	e5832004 	str	r2, [r3, #4]
     fd8:	e51b300c 	ldr	r3, [fp, #-12]
     fdc:	e5932000 	ldr	r2, [r3]
     fe0:	e51b3008 	ldr	r3, [fp, #-8]
     fe4:	e5832000 	str	r2, [r3]
     fe8:	ea000002 	b	ff8 <free+0x15c>
     fec:	e51b3008 	ldr	r3, [fp, #-8]
     ff0:	e51b200c 	ldr	r2, [fp, #-12]
     ff4:	e5832000 	str	r2, [r3]
     ff8:	e59f2014 	ldr	r2, [pc, #20]	@ 1014 <free+0x178>
     ffc:	e51b3008 	ldr	r3, [fp, #-8]
    1000:	e5823000 	str	r3, [r2]
    1004:	e1a00000 	nop			@ (mov r0, r0)
    1008:	e28bd000 	add	sp, fp, #0
    100c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1010:	e12fff1e 	bx	lr
    1014:	00001418 	.word	0x00001418

00001018 <morecore>:
    1018:	e92d4800 	push	{fp, lr}
    101c:	e28db004 	add	fp, sp, #4
    1020:	e24dd010 	sub	sp, sp, #16
    1024:	e50b0010 	str	r0, [fp, #-16]
    1028:	e51b3010 	ldr	r3, [fp, #-16]
    102c:	e3530a01 	cmp	r3, #4096	@ 0x1000
    1030:	2a000001 	bcs	103c <morecore+0x24>
    1034:	e3a03a01 	mov	r3, #4096	@ 0x1000
    1038:	e50b3010 	str	r3, [fp, #-16]
    103c:	e51b3010 	ldr	r3, [fp, #-16]
    1040:	e1a03183 	lsl	r3, r3, #3
    1044:	e1a00003 	mov	r0, r3
    1048:	ebfffe6a 	bl	9f8 <sbrk>
    104c:	e50b0008 	str	r0, [fp, #-8]
    1050:	e51b3008 	ldr	r3, [fp, #-8]
    1054:	e3730001 	cmn	r3, #1
    1058:	1a000001 	bne	1064 <morecore+0x4c>
    105c:	e3a03000 	mov	r3, #0
    1060:	ea00000a 	b	1090 <morecore+0x78>
    1064:	e51b3008 	ldr	r3, [fp, #-8]
    1068:	e50b300c 	str	r3, [fp, #-12]
    106c:	e51b300c 	ldr	r3, [fp, #-12]
    1070:	e51b2010 	ldr	r2, [fp, #-16]
    1074:	e5832004 	str	r2, [r3, #4]
    1078:	e51b300c 	ldr	r3, [fp, #-12]
    107c:	e2833008 	add	r3, r3, #8
    1080:	e1a00003 	mov	r0, r3
    1084:	ebffff84 	bl	e9c <free>
    1088:	e59f300c 	ldr	r3, [pc, #12]	@ 109c <morecore+0x84>
    108c:	e5933000 	ldr	r3, [r3]
    1090:	e1a00003 	mov	r0, r3
    1094:	e24bd004 	sub	sp, fp, #4
    1098:	e8bd8800 	pop	{fp, pc}
    109c:	00001418 	.word	0x00001418

000010a0 <malloc>:
    10a0:	e92d4800 	push	{fp, lr}
    10a4:	e28db004 	add	fp, sp, #4
    10a8:	e24dd018 	sub	sp, sp, #24
    10ac:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    10b0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    10b4:	e2833007 	add	r3, r3, #7
    10b8:	e1a031a3 	lsr	r3, r3, #3
    10bc:	e2833001 	add	r3, r3, #1
    10c0:	e50b3010 	str	r3, [fp, #-16]
    10c4:	e59f3134 	ldr	r3, [pc, #308]	@ 1200 <malloc+0x160>
    10c8:	e5933000 	ldr	r3, [r3]
    10cc:	e50b300c 	str	r3, [fp, #-12]
    10d0:	e51b300c 	ldr	r3, [fp, #-12]
    10d4:	e3530000 	cmp	r3, #0
    10d8:	1a00000b 	bne	110c <malloc+0x6c>
    10dc:	e59f3120 	ldr	r3, [pc, #288]	@ 1204 <malloc+0x164>
    10e0:	e50b300c 	str	r3, [fp, #-12]
    10e4:	e59f2114 	ldr	r2, [pc, #276]	@ 1200 <malloc+0x160>
    10e8:	e51b300c 	ldr	r3, [fp, #-12]
    10ec:	e5823000 	str	r3, [r2]
    10f0:	e59f3108 	ldr	r3, [pc, #264]	@ 1200 <malloc+0x160>
    10f4:	e5933000 	ldr	r3, [r3]
    10f8:	e59f2104 	ldr	r2, [pc, #260]	@ 1204 <malloc+0x164>
    10fc:	e5823000 	str	r3, [r2]
    1100:	e59f30fc 	ldr	r3, [pc, #252]	@ 1204 <malloc+0x164>
    1104:	e3a02000 	mov	r2, #0
    1108:	e5832004 	str	r2, [r3, #4]
    110c:	e51b300c 	ldr	r3, [fp, #-12]
    1110:	e5933000 	ldr	r3, [r3]
    1114:	e50b3008 	str	r3, [fp, #-8]
    1118:	e51b3008 	ldr	r3, [fp, #-8]
    111c:	e5933004 	ldr	r3, [r3, #4]
    1120:	e51b2010 	ldr	r2, [fp, #-16]
    1124:	e1520003 	cmp	r2, r3
    1128:	8a00001e 	bhi	11a8 <malloc+0x108>
    112c:	e51b3008 	ldr	r3, [fp, #-8]
    1130:	e5933004 	ldr	r3, [r3, #4]
    1134:	e51b2010 	ldr	r2, [fp, #-16]
    1138:	e1520003 	cmp	r2, r3
    113c:	1a000004 	bne	1154 <malloc+0xb4>
    1140:	e51b3008 	ldr	r3, [fp, #-8]
    1144:	e5932000 	ldr	r2, [r3]
    1148:	e51b300c 	ldr	r3, [fp, #-12]
    114c:	e5832000 	str	r2, [r3]
    1150:	ea00000e 	b	1190 <malloc+0xf0>
    1154:	e51b3008 	ldr	r3, [fp, #-8]
    1158:	e5932004 	ldr	r2, [r3, #4]
    115c:	e51b3010 	ldr	r3, [fp, #-16]
    1160:	e0422003 	sub	r2, r2, r3
    1164:	e51b3008 	ldr	r3, [fp, #-8]
    1168:	e5832004 	str	r2, [r3, #4]
    116c:	e51b3008 	ldr	r3, [fp, #-8]
    1170:	e5933004 	ldr	r3, [r3, #4]
    1174:	e1a03183 	lsl	r3, r3, #3
    1178:	e51b2008 	ldr	r2, [fp, #-8]
    117c:	e0823003 	add	r3, r2, r3
    1180:	e50b3008 	str	r3, [fp, #-8]
    1184:	e51b3008 	ldr	r3, [fp, #-8]
    1188:	e51b2010 	ldr	r2, [fp, #-16]
    118c:	e5832004 	str	r2, [r3, #4]
    1190:	e59f2068 	ldr	r2, [pc, #104]	@ 1200 <malloc+0x160>
    1194:	e51b300c 	ldr	r3, [fp, #-12]
    1198:	e5823000 	str	r3, [r2]
    119c:	e51b3008 	ldr	r3, [fp, #-8]
    11a0:	e2833008 	add	r3, r3, #8
    11a4:	ea000012 	b	11f4 <malloc+0x154>
    11a8:	e59f3050 	ldr	r3, [pc, #80]	@ 1200 <malloc+0x160>
    11ac:	e5933000 	ldr	r3, [r3]
    11b0:	e51b2008 	ldr	r2, [fp, #-8]
    11b4:	e1520003 	cmp	r2, r3
    11b8:	1a000007 	bne	11dc <malloc+0x13c>
    11bc:	e51b0010 	ldr	r0, [fp, #-16]
    11c0:	ebffff94 	bl	1018 <morecore>
    11c4:	e50b0008 	str	r0, [fp, #-8]
    11c8:	e51b3008 	ldr	r3, [fp, #-8]
    11cc:	e3530000 	cmp	r3, #0
    11d0:	1a000001 	bne	11dc <malloc+0x13c>
    11d4:	e3a03000 	mov	r3, #0
    11d8:	ea000005 	b	11f4 <malloc+0x154>
    11dc:	e51b3008 	ldr	r3, [fp, #-8]
    11e0:	e50b300c 	str	r3, [fp, #-12]
    11e4:	e51b3008 	ldr	r3, [fp, #-8]
    11e8:	e5933000 	ldr	r3, [r3]
    11ec:	e50b3008 	str	r3, [fp, #-8]
    11f0:	eaffffc8 	b	1118 <malloc+0x78>
    11f4:	e1a00003 	mov	r0, r3
    11f8:	e24bd004 	sub	sp, fp, #4
    11fc:	e8bd8800 	pop	{fp, pc}
    1200:	00001418 	.word	0x00001418
    1204:	00001410 	.word	0x00001410

00001208 <__udivsi3>:
    1208:	e2512001 	subs	r2, r1, #1
    120c:	012fff1e 	bxeq	lr
    1210:	3a000036 	bcc	12f0 <__udivsi3+0xe8>
    1214:	e1500001 	cmp	r0, r1
    1218:	9a000022 	bls	12a8 <__udivsi3+0xa0>
    121c:	e1110002 	tst	r1, r2
    1220:	0a000023 	beq	12b4 <__udivsi3+0xac>
    1224:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    1228:	01a01181 	lsleq	r1, r1, #3
    122c:	03a03008 	moveq	r3, #8
    1230:	13a03001 	movne	r3, #1
    1234:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    1238:	31510000 	cmpcc	r1, r0
    123c:	31a01201 	lslcc	r1, r1, #4
    1240:	31a03203 	lslcc	r3, r3, #4
    1244:	3afffffa 	bcc	1234 <__udivsi3+0x2c>
    1248:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    124c:	31510000 	cmpcc	r1, r0
    1250:	31a01081 	lslcc	r1, r1, #1
    1254:	31a03083 	lslcc	r3, r3, #1
    1258:	3afffffa 	bcc	1248 <__udivsi3+0x40>
    125c:	e3a02000 	mov	r2, #0
    1260:	e1500001 	cmp	r0, r1
    1264:	20400001 	subcs	r0, r0, r1
    1268:	21822003 	orrcs	r2, r2, r3
    126c:	e15000a1 	cmp	r0, r1, lsr #1
    1270:	204000a1 	subcs	r0, r0, r1, lsr #1
    1274:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1278:	e1500121 	cmp	r0, r1, lsr #2
    127c:	20400121 	subcs	r0, r0, r1, lsr #2
    1280:	21822123 	orrcs	r2, r2, r3, lsr #2
    1284:	e15001a1 	cmp	r0, r1, lsr #3
    1288:	204001a1 	subcs	r0, r0, r1, lsr #3
    128c:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1290:	e3500000 	cmp	r0, #0
    1294:	11b03223 	lsrsne	r3, r3, #4
    1298:	11a01221 	lsrne	r1, r1, #4
    129c:	1affffef 	bne	1260 <__udivsi3+0x58>
    12a0:	e1a00002 	mov	r0, r2
    12a4:	e12fff1e 	bx	lr
    12a8:	03a00001 	moveq	r0, #1
    12ac:	13a00000 	movne	r0, #0
    12b0:	e12fff1e 	bx	lr
    12b4:	e3510801 	cmp	r1, #65536	@ 0x10000
    12b8:	21a01821 	lsrcs	r1, r1, #16
    12bc:	23a02010 	movcs	r2, #16
    12c0:	33a02000 	movcc	r2, #0
    12c4:	e3510c01 	cmp	r1, #256	@ 0x100
    12c8:	21a01421 	lsrcs	r1, r1, #8
    12cc:	22822008 	addcs	r2, r2, #8
    12d0:	e3510010 	cmp	r1, #16
    12d4:	21a01221 	lsrcs	r1, r1, #4
    12d8:	22822004 	addcs	r2, r2, #4
    12dc:	e3510004 	cmp	r1, #4
    12e0:	82822003 	addhi	r2, r2, #3
    12e4:	908220a1 	addls	r2, r2, r1, lsr #1
    12e8:	e1a00230 	lsr	r0, r0, r2
    12ec:	e12fff1e 	bx	lr
    12f0:	e3500000 	cmp	r0, #0
    12f4:	13e00000 	mvnne	r0, #0
    12f8:	ea000007 	b	131c <__aeabi_idiv0>

000012fc <__aeabi_uidivmod>:
    12fc:	e3510000 	cmp	r1, #0
    1300:	0afffffa 	beq	12f0 <__udivsi3+0xe8>
    1304:	e92d4003 	push	{r0, r1, lr}
    1308:	ebffffbe 	bl	1208 <__udivsi3>
    130c:	e8bd4006 	pop	{r1, r2, lr}
    1310:	e0030092 	mul	r3, r2, r0
    1314:	e0411003 	sub	r1, r1, r3
    1318:	e12fff1e 	bx	lr

0000131c <__aeabi_idiv0>:
    131c:	e12fff1e 	bx	lr
