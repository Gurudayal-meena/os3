
_wc:     file format elf32-littlearm


Disassembly of section .text:

00000000 <wc>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd028 	sub	sp, sp, #40	@ 0x28
       c:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
      10:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
      14:	e3a03000 	mov	r3, #0
      18:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      1c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      20:	e50b3010 	str	r3, [fp, #-16]
      24:	e51b3010 	ldr	r3, [fp, #-16]
      28:	e50b300c 	str	r3, [fp, #-12]
      2c:	e3a03000 	mov	r3, #0
      30:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
      34:	ea00002a 	b	e4 <wc+0xe4>
      38:	e3a03000 	mov	r3, #0
      3c:	e50b3008 	str	r3, [fp, #-8]
      40:	ea000023 	b	d4 <wc+0xd4>
      44:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      48:	e2833001 	add	r3, r3, #1
      4c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      50:	e59f20f8 	ldr	r2, [pc, #248]	@ 150 <wc+0x150>
      54:	e51b3008 	ldr	r3, [fp, #-8]
      58:	e0823003 	add	r3, r2, r3
      5c:	e5d33000 	ldrb	r3, [r3]
      60:	e353000a 	cmp	r3, #10
      64:	1a000002 	bne	74 <wc+0x74>
      68:	e51b300c 	ldr	r3, [fp, #-12]
      6c:	e2833001 	add	r3, r3, #1
      70:	e50b300c 	str	r3, [fp, #-12]
      74:	e59f20d4 	ldr	r2, [pc, #212]	@ 150 <wc+0x150>
      78:	e51b3008 	ldr	r3, [fp, #-8]
      7c:	e0823003 	add	r3, r2, r3
      80:	e5d33000 	ldrb	r3, [r3]
      84:	e1a01003 	mov	r1, r3
      88:	e59f00c4 	ldr	r0, [pc, #196]	@ 154 <wc+0x154>
      8c:	eb0001b4 	bl	764 <strchr>
      90:	e1a03000 	mov	r3, r0
      94:	e3530000 	cmp	r3, #0
      98:	0a000002 	beq	a8 <wc+0xa8>
      9c:	e3a03000 	mov	r3, #0
      a0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
      a4:	ea000007 	b	c8 <wc+0xc8>
      a8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
      ac:	e3530000 	cmp	r3, #0
      b0:	1a000004 	bne	c8 <wc+0xc8>
      b4:	e51b3010 	ldr	r3, [fp, #-16]
      b8:	e2833001 	add	r3, r3, #1
      bc:	e50b3010 	str	r3, [fp, #-16]
      c0:	e3a03001 	mov	r3, #1
      c4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
      c8:	e51b3008 	ldr	r3, [fp, #-8]
      cc:	e2833001 	add	r3, r3, #1
      d0:	e50b3008 	str	r3, [fp, #-8]
      d4:	e51b2008 	ldr	r2, [fp, #-8]
      d8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
      dc:	e1520003 	cmp	r2, r3
      e0:	baffffd7 	blt	44 <wc+0x44>
      e4:	e3a02c02 	mov	r2, #512	@ 0x200
      e8:	e59f1060 	ldr	r1, [pc, #96]	@ 150 <wc+0x150>
      ec:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
      f0:	eb0001d9 	bl	85c <read>
      f4:	e50b001c 	str	r0, [fp, #-28]	@ 0xffffffe4
      f8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
      fc:	e3530000 	cmp	r3, #0
     100:	caffffcc 	bgt	38 <wc+0x38>
     104:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     108:	e3530000 	cmp	r3, #0
     10c:	aa000003 	bge	120 <wc+0x120>
     110:	e59f1040 	ldr	r1, [pc, #64]	@ 158 <wc+0x158>
     114:	e3a00001 	mov	r0, #1
     118:	eb0002e8 	bl	cc0 <printf>
     11c:	eb0001b3 	bl	7f0 <exit>
     120:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
     124:	e58d3004 	str	r3, [sp, #4]
     128:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     12c:	e58d3000 	str	r3, [sp]
     130:	e51b3010 	ldr	r3, [fp, #-16]
     134:	e51b200c 	ldr	r2, [fp, #-12]
     138:	e59f101c 	ldr	r1, [pc, #28]	@ 15c <wc+0x15c>
     13c:	e3a00001 	mov	r0, #1
     140:	eb0002de 	bl	cc0 <printf>
     144:	e1a00000 	nop			@ (mov r0, r0)
     148:	e24bd004 	sub	sp, fp, #4
     14c:	e8bd8800 	pop	{fp, pc}
     150:	000013d8 	.word	0x000013d8
     154:	0000137c 	.word	0x0000137c
     158:	00001384 	.word	0x00001384
     15c:	00001394 	.word	0x00001394

00000160 <main>:
     160:	e92d4800 	push	{fp, lr}
     164:	e28db004 	add	fp, sp, #4
     168:	e24dd010 	sub	sp, sp, #16
     16c:	e50b0010 	str	r0, [fp, #-16]
     170:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     174:	e51b3010 	ldr	r3, [fp, #-16]
     178:	e3530001 	cmp	r3, #1
     17c:	ca000003 	bgt	190 <main+0x30>
     180:	e59f10b4 	ldr	r1, [pc, #180]	@ 23c <main+0xdc>
     184:	e3a00000 	mov	r0, #0
     188:	ebffff9c 	bl	0 <wc>
     18c:	eb000197 	bl	7f0 <exit>
     190:	e3a03001 	mov	r3, #1
     194:	e50b3008 	str	r3, [fp, #-8]
     198:	ea000022 	b	228 <main+0xc8>
     19c:	e51b3008 	ldr	r3, [fp, #-8]
     1a0:	e1a03103 	lsl	r3, r3, #2
     1a4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     1a8:	e0823003 	add	r3, r2, r3
     1ac:	e5933000 	ldr	r3, [r3]
     1b0:	e3a01000 	mov	r1, #0
     1b4:	e1a00003 	mov	r0, r3
     1b8:	eb0001d4 	bl	910 <open>
     1bc:	e50b000c 	str	r0, [fp, #-12]
     1c0:	e51b300c 	ldr	r3, [fp, #-12]
     1c4:	e3530000 	cmp	r3, #0
     1c8:	aa000009 	bge	1f4 <main+0x94>
     1cc:	e51b3008 	ldr	r3, [fp, #-8]
     1d0:	e1a03103 	lsl	r3, r3, #2
     1d4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     1d8:	e0823003 	add	r3, r2, r3
     1dc:	e5933000 	ldr	r3, [r3]
     1e0:	e1a02003 	mov	r2, r3
     1e4:	e59f1054 	ldr	r1, [pc, #84]	@ 240 <main+0xe0>
     1e8:	e3a00001 	mov	r0, #1
     1ec:	eb0002b3 	bl	cc0 <printf>
     1f0:	eb00017e 	bl	7f0 <exit>
     1f4:	e51b3008 	ldr	r3, [fp, #-8]
     1f8:	e1a03103 	lsl	r3, r3, #2
     1fc:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     200:	e0823003 	add	r3, r2, r3
     204:	e5933000 	ldr	r3, [r3]
     208:	e1a01003 	mov	r1, r3
     20c:	e51b000c 	ldr	r0, [fp, #-12]
     210:	ebffff7a 	bl	0 <wc>
     214:	e51b000c 	ldr	r0, [fp, #-12]
     218:	eb0001a1 	bl	8a4 <close>
     21c:	e51b3008 	ldr	r3, [fp, #-8]
     220:	e2833001 	add	r3, r3, #1
     224:	e50b3008 	str	r3, [fp, #-8]
     228:	e51b2008 	ldr	r2, [fp, #-8]
     22c:	e51b3010 	ldr	r3, [fp, #-16]
     230:	e1520003 	cmp	r2, r3
     234:	baffffd8 	blt	19c <main+0x3c>
     238:	eb00016c 	bl	7f0 <exit>
     23c:	000013a4 	.word	0x000013a4
     240:	000013a8 	.word	0x000013a8

00000244 <strcpy>:
     244:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     248:	e28db000 	add	fp, sp, #0
     24c:	e24dd014 	sub	sp, sp, #20
     250:	e50b0010 	str	r0, [fp, #-16]
     254:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     258:	e51b3010 	ldr	r3, [fp, #-16]
     25c:	e50b3008 	str	r3, [fp, #-8]
     260:	e1a00000 	nop			@ (mov r0, r0)
     264:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     268:	e2823001 	add	r3, r2, #1
     26c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     270:	e51b3010 	ldr	r3, [fp, #-16]
     274:	e2831001 	add	r1, r3, #1
     278:	e50b1010 	str	r1, [fp, #-16]
     27c:	e5d22000 	ldrb	r2, [r2]
     280:	e5c32000 	strb	r2, [r3]
     284:	e5d33000 	ldrb	r3, [r3]
     288:	e3530000 	cmp	r3, #0
     28c:	1afffff4 	bne	264 <strcpy+0x20>
     290:	e51b3008 	ldr	r3, [fp, #-8]
     294:	e1a00003 	mov	r0, r3
     298:	e28bd000 	add	sp, fp, #0
     29c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     2a0:	e12fff1e 	bx	lr

000002a4 <strcmp>:
     2a4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     2a8:	e28db000 	add	fp, sp, #0
     2ac:	e24dd00c 	sub	sp, sp, #12
     2b0:	e50b0008 	str	r0, [fp, #-8]
     2b4:	e50b100c 	str	r1, [fp, #-12]
     2b8:	ea000005 	b	2d4 <strcmp+0x30>
     2bc:	e51b3008 	ldr	r3, [fp, #-8]
     2c0:	e2833001 	add	r3, r3, #1
     2c4:	e50b3008 	str	r3, [fp, #-8]
     2c8:	e51b300c 	ldr	r3, [fp, #-12]
     2cc:	e2833001 	add	r3, r3, #1
     2d0:	e50b300c 	str	r3, [fp, #-12]
     2d4:	e51b3008 	ldr	r3, [fp, #-8]
     2d8:	e5d33000 	ldrb	r3, [r3]
     2dc:	e3530000 	cmp	r3, #0
     2e0:	0a000005 	beq	2fc <strcmp+0x58>
     2e4:	e51b3008 	ldr	r3, [fp, #-8]
     2e8:	e5d32000 	ldrb	r2, [r3]
     2ec:	e51b300c 	ldr	r3, [fp, #-12]
     2f0:	e5d33000 	ldrb	r3, [r3]
     2f4:	e1520003 	cmp	r2, r3
     2f8:	0affffef 	beq	2bc <strcmp+0x18>
     2fc:	e51b3008 	ldr	r3, [fp, #-8]
     300:	e5d33000 	ldrb	r3, [r3]
     304:	e1a02003 	mov	r2, r3
     308:	e51b300c 	ldr	r3, [fp, #-12]
     30c:	e5d33000 	ldrb	r3, [r3]
     310:	e0423003 	sub	r3, r2, r3
     314:	e1a00003 	mov	r0, r3
     318:	e28bd000 	add	sp, fp, #0
     31c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     320:	e12fff1e 	bx	lr

00000324 <strlen>:
     324:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     328:	e28db000 	add	fp, sp, #0
     32c:	e24dd014 	sub	sp, sp, #20
     330:	e50b0010 	str	r0, [fp, #-16]
     334:	e3a03000 	mov	r3, #0
     338:	e50b3008 	str	r3, [fp, #-8]
     33c:	ea000002 	b	34c <strlen+0x28>
     340:	e51b3008 	ldr	r3, [fp, #-8]
     344:	e2833001 	add	r3, r3, #1
     348:	e50b3008 	str	r3, [fp, #-8]
     34c:	e51b3008 	ldr	r3, [fp, #-8]
     350:	e51b2010 	ldr	r2, [fp, #-16]
     354:	e0823003 	add	r3, r2, r3
     358:	e5d33000 	ldrb	r3, [r3]
     35c:	e3530000 	cmp	r3, #0
     360:	1afffff6 	bne	340 <strlen+0x1c>
     364:	e51b3008 	ldr	r3, [fp, #-8]
     368:	e1a00003 	mov	r0, r3
     36c:	e28bd000 	add	sp, fp, #0
     370:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     374:	e12fff1e 	bx	lr

00000378 <memset>:
     378:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     37c:	e28db000 	add	fp, sp, #0
     380:	e24dd024 	sub	sp, sp, #36	@ 0x24
     384:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     388:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     38c:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     390:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     394:	e50b3008 	str	r3, [fp, #-8]
     398:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     39c:	e54b300d 	strb	r3, [fp, #-13]
     3a0:	e55b200d 	ldrb	r2, [fp, #-13]
     3a4:	e1a03002 	mov	r3, r2
     3a8:	e1a03403 	lsl	r3, r3, #8
     3ac:	e0833002 	add	r3, r3, r2
     3b0:	e1a03803 	lsl	r3, r3, #16
     3b4:	e1a02003 	mov	r2, r3
     3b8:	e55b300d 	ldrb	r3, [fp, #-13]
     3bc:	e1a03403 	lsl	r3, r3, #8
     3c0:	e1822003 	orr	r2, r2, r3
     3c4:	e55b300d 	ldrb	r3, [fp, #-13]
     3c8:	e1823003 	orr	r3, r2, r3
     3cc:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     3d0:	ea000008 	b	3f8 <memset+0x80>
     3d4:	e51b3008 	ldr	r3, [fp, #-8]
     3d8:	e55b200d 	ldrb	r2, [fp, #-13]
     3dc:	e5c32000 	strb	r2, [r3]
     3e0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     3e4:	e2433001 	sub	r3, r3, #1
     3e8:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     3ec:	e51b3008 	ldr	r3, [fp, #-8]
     3f0:	e2833001 	add	r3, r3, #1
     3f4:	e50b3008 	str	r3, [fp, #-8]
     3f8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     3fc:	e3530000 	cmp	r3, #0
     400:	0a000003 	beq	414 <memset+0x9c>
     404:	e51b3008 	ldr	r3, [fp, #-8]
     408:	e2033003 	and	r3, r3, #3
     40c:	e3530000 	cmp	r3, #0
     410:	1affffef 	bne	3d4 <memset+0x5c>
     414:	e51b3008 	ldr	r3, [fp, #-8]
     418:	e50b300c 	str	r3, [fp, #-12]
     41c:	ea000008 	b	444 <memset+0xcc>
     420:	e51b300c 	ldr	r3, [fp, #-12]
     424:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     428:	e5832000 	str	r2, [r3]
     42c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     430:	e2433004 	sub	r3, r3, #4
     434:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     438:	e51b300c 	ldr	r3, [fp, #-12]
     43c:	e2833004 	add	r3, r3, #4
     440:	e50b300c 	str	r3, [fp, #-12]
     444:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     448:	e3530003 	cmp	r3, #3
     44c:	8afffff3 	bhi	420 <memset+0xa8>
     450:	e51b300c 	ldr	r3, [fp, #-12]
     454:	e50b3008 	str	r3, [fp, #-8]
     458:	ea000008 	b	480 <memset+0x108>
     45c:	e51b3008 	ldr	r3, [fp, #-8]
     460:	e55b200d 	ldrb	r2, [fp, #-13]
     464:	e5c32000 	strb	r2, [r3]
     468:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     46c:	e2433001 	sub	r3, r3, #1
     470:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     474:	e51b3008 	ldr	r3, [fp, #-8]
     478:	e2833001 	add	r3, r3, #1
     47c:	e50b3008 	str	r3, [fp, #-8]
     480:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     484:	e3530000 	cmp	r3, #0
     488:	1afffff3 	bne	45c <memset+0xe4>
     48c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     490:	e1a00003 	mov	r0, r3
     494:	e28bd000 	add	sp, fp, #0
     498:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     49c:	e12fff1e 	bx	lr

000004a0 <gets>:
     4a0:	e92d4800 	push	{fp, lr}
     4a4:	e28db004 	add	fp, sp, #4
     4a8:	e24dd018 	sub	sp, sp, #24
     4ac:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     4b0:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     4b4:	e3a03000 	mov	r3, #0
     4b8:	e50b3008 	str	r3, [fp, #-8]
     4bc:	ea000016 	b	51c <gets+0x7c>
     4c0:	e24b300d 	sub	r3, fp, #13
     4c4:	e3a02001 	mov	r2, #1
     4c8:	e1a01003 	mov	r1, r3
     4cc:	e3a00000 	mov	r0, #0
     4d0:	eb0000e1 	bl	85c <read>
     4d4:	e50b000c 	str	r0, [fp, #-12]
     4d8:	e51b300c 	ldr	r3, [fp, #-12]
     4dc:	e3530000 	cmp	r3, #0
     4e0:	da000013 	ble	534 <gets+0x94>
     4e4:	e51b3008 	ldr	r3, [fp, #-8]
     4e8:	e2832001 	add	r2, r3, #1
     4ec:	e50b2008 	str	r2, [fp, #-8]
     4f0:	e1a02003 	mov	r2, r3
     4f4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     4f8:	e0833002 	add	r3, r3, r2
     4fc:	e55b200d 	ldrb	r2, [fp, #-13]
     500:	e5c32000 	strb	r2, [r3]
     504:	e55b300d 	ldrb	r3, [fp, #-13]
     508:	e353000a 	cmp	r3, #10
     50c:	0a000009 	beq	538 <gets+0x98>
     510:	e55b300d 	ldrb	r3, [fp, #-13]
     514:	e353000d 	cmp	r3, #13
     518:	0a000006 	beq	538 <gets+0x98>
     51c:	e51b3008 	ldr	r3, [fp, #-8]
     520:	e2833001 	add	r3, r3, #1
     524:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     528:	e1520003 	cmp	r2, r3
     52c:	caffffe3 	bgt	4c0 <gets+0x20>
     530:	ea000000 	b	538 <gets+0x98>
     534:	e1a00000 	nop			@ (mov r0, r0)
     538:	e51b3008 	ldr	r3, [fp, #-8]
     53c:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     540:	e0823003 	add	r3, r2, r3
     544:	e3a02000 	mov	r2, #0
     548:	e5c32000 	strb	r2, [r3]
     54c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     550:	e1a00003 	mov	r0, r3
     554:	e24bd004 	sub	sp, fp, #4
     558:	e8bd8800 	pop	{fp, pc}

0000055c <stat>:
     55c:	e92d4800 	push	{fp, lr}
     560:	e28db004 	add	fp, sp, #4
     564:	e24dd010 	sub	sp, sp, #16
     568:	e50b0010 	str	r0, [fp, #-16]
     56c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     570:	e3a01000 	mov	r1, #0
     574:	e51b0010 	ldr	r0, [fp, #-16]
     578:	eb0000e4 	bl	910 <open>
     57c:	e50b0008 	str	r0, [fp, #-8]
     580:	e51b3008 	ldr	r3, [fp, #-8]
     584:	e3530000 	cmp	r3, #0
     588:	aa000001 	bge	594 <stat+0x38>
     58c:	e3e03000 	mvn	r3, #0
     590:	ea000006 	b	5b0 <stat+0x54>
     594:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     598:	e51b0008 	ldr	r0, [fp, #-8]
     59c:	eb0000f6 	bl	97c <fstat>
     5a0:	e50b000c 	str	r0, [fp, #-12]
     5a4:	e51b0008 	ldr	r0, [fp, #-8]
     5a8:	eb0000bd 	bl	8a4 <close>
     5ac:	e51b300c 	ldr	r3, [fp, #-12]
     5b0:	e1a00003 	mov	r0, r3
     5b4:	e24bd004 	sub	sp, fp, #4
     5b8:	e8bd8800 	pop	{fp, pc}

000005bc <atoi>:
     5bc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     5c0:	e28db000 	add	fp, sp, #0
     5c4:	e24dd014 	sub	sp, sp, #20
     5c8:	e50b0010 	str	r0, [fp, #-16]
     5cc:	e3a03000 	mov	r3, #0
     5d0:	e50b3008 	str	r3, [fp, #-8]
     5d4:	ea00000c 	b	60c <atoi+0x50>
     5d8:	e51b2008 	ldr	r2, [fp, #-8]
     5dc:	e1a03002 	mov	r3, r2
     5e0:	e1a03103 	lsl	r3, r3, #2
     5e4:	e0833002 	add	r3, r3, r2
     5e8:	e1a03083 	lsl	r3, r3, #1
     5ec:	e1a01003 	mov	r1, r3
     5f0:	e51b3010 	ldr	r3, [fp, #-16]
     5f4:	e2832001 	add	r2, r3, #1
     5f8:	e50b2010 	str	r2, [fp, #-16]
     5fc:	e5d33000 	ldrb	r3, [r3]
     600:	e0813003 	add	r3, r1, r3
     604:	e2433030 	sub	r3, r3, #48	@ 0x30
     608:	e50b3008 	str	r3, [fp, #-8]
     60c:	e51b3010 	ldr	r3, [fp, #-16]
     610:	e5d33000 	ldrb	r3, [r3]
     614:	e353002f 	cmp	r3, #47	@ 0x2f
     618:	9a000003 	bls	62c <atoi+0x70>
     61c:	e51b3010 	ldr	r3, [fp, #-16]
     620:	e5d33000 	ldrb	r3, [r3]
     624:	e3530039 	cmp	r3, #57	@ 0x39
     628:	9affffea 	bls	5d8 <atoi+0x1c>
     62c:	e51b3008 	ldr	r3, [fp, #-8]
     630:	e1a00003 	mov	r0, r3
     634:	e28bd000 	add	sp, fp, #0
     638:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     63c:	e12fff1e 	bx	lr

00000640 <memmove>:
     640:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     644:	e28db000 	add	fp, sp, #0
     648:	e24dd01c 	sub	sp, sp, #28
     64c:	e50b0010 	str	r0, [fp, #-16]
     650:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     654:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     658:	e51b3010 	ldr	r3, [fp, #-16]
     65c:	e50b3008 	str	r3, [fp, #-8]
     660:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     664:	e50b300c 	str	r3, [fp, #-12]
     668:	ea000007 	b	68c <memmove+0x4c>
     66c:	e51b200c 	ldr	r2, [fp, #-12]
     670:	e2823001 	add	r3, r2, #1
     674:	e50b300c 	str	r3, [fp, #-12]
     678:	e51b3008 	ldr	r3, [fp, #-8]
     67c:	e2831001 	add	r1, r3, #1
     680:	e50b1008 	str	r1, [fp, #-8]
     684:	e5d22000 	ldrb	r2, [r2]
     688:	e5c32000 	strb	r2, [r3]
     68c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     690:	e2432001 	sub	r2, r3, #1
     694:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     698:	e3530000 	cmp	r3, #0
     69c:	cafffff2 	bgt	66c <memmove+0x2c>
     6a0:	e51b3010 	ldr	r3, [fp, #-16]
     6a4:	e1a00003 	mov	r0, r3
     6a8:	e28bd000 	add	sp, fp, #0
     6ac:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     6b0:	e12fff1e 	bx	lr

000006b4 <strncmp>:
     6b4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     6b8:	e28db000 	add	fp, sp, #0
     6bc:	e24dd014 	sub	sp, sp, #20
     6c0:	e50b0008 	str	r0, [fp, #-8]
     6c4:	e50b100c 	str	r1, [fp, #-12]
     6c8:	e50b2010 	str	r2, [fp, #-16]
     6cc:	ea000008 	b	6f4 <strncmp+0x40>
     6d0:	e51b3010 	ldr	r3, [fp, #-16]
     6d4:	e2433001 	sub	r3, r3, #1
     6d8:	e50b3010 	str	r3, [fp, #-16]
     6dc:	e51b3008 	ldr	r3, [fp, #-8]
     6e0:	e2833001 	add	r3, r3, #1
     6e4:	e50b3008 	str	r3, [fp, #-8]
     6e8:	e51b300c 	ldr	r3, [fp, #-12]
     6ec:	e2833001 	add	r3, r3, #1
     6f0:	e50b300c 	str	r3, [fp, #-12]
     6f4:	e51b3010 	ldr	r3, [fp, #-16]
     6f8:	e3530000 	cmp	r3, #0
     6fc:	0a000009 	beq	728 <strncmp+0x74>
     700:	e51b3008 	ldr	r3, [fp, #-8]
     704:	e5d33000 	ldrb	r3, [r3]
     708:	e3530000 	cmp	r3, #0
     70c:	0a000005 	beq	728 <strncmp+0x74>
     710:	e51b3008 	ldr	r3, [fp, #-8]
     714:	e5d32000 	ldrb	r2, [r3]
     718:	e51b300c 	ldr	r3, [fp, #-12]
     71c:	e5d33000 	ldrb	r3, [r3]
     720:	e1520003 	cmp	r2, r3
     724:	0affffe9 	beq	6d0 <strncmp+0x1c>
     728:	e51b3010 	ldr	r3, [fp, #-16]
     72c:	e3530000 	cmp	r3, #0
     730:	1a000001 	bne	73c <strncmp+0x88>
     734:	e3a03000 	mov	r3, #0
     738:	ea000005 	b	754 <strncmp+0xa0>
     73c:	e51b3008 	ldr	r3, [fp, #-8]
     740:	e5d33000 	ldrb	r3, [r3]
     744:	e1a02003 	mov	r2, r3
     748:	e51b300c 	ldr	r3, [fp, #-12]
     74c:	e5d33000 	ldrb	r3, [r3]
     750:	e0423003 	sub	r3, r2, r3
     754:	e1a00003 	mov	r0, r3
     758:	e28bd000 	add	sp, fp, #0
     75c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     760:	e12fff1e 	bx	lr

00000764 <strchr>:
     764:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     768:	e28db000 	add	fp, sp, #0
     76c:	e24dd00c 	sub	sp, sp, #12
     770:	e50b0008 	str	r0, [fp, #-8]
     774:	e1a03001 	mov	r3, r1
     778:	e54b3009 	strb	r3, [fp, #-9]
     77c:	ea000009 	b	7a8 <strchr+0x44>
     780:	e51b3008 	ldr	r3, [fp, #-8]
     784:	e5d33000 	ldrb	r3, [r3]
     788:	e55b2009 	ldrb	r2, [fp, #-9]
     78c:	e1520003 	cmp	r2, r3
     790:	1a000001 	bne	79c <strchr+0x38>
     794:	e51b3008 	ldr	r3, [fp, #-8]
     798:	ea000007 	b	7bc <strchr+0x58>
     79c:	e51b3008 	ldr	r3, [fp, #-8]
     7a0:	e2833001 	add	r3, r3, #1
     7a4:	e50b3008 	str	r3, [fp, #-8]
     7a8:	e51b3008 	ldr	r3, [fp, #-8]
     7ac:	e5d33000 	ldrb	r3, [r3]
     7b0:	e3530000 	cmp	r3, #0
     7b4:	1afffff1 	bne	780 <strchr+0x1c>
     7b8:	e3a03000 	mov	r3, #0
     7bc:	e1a00003 	mov	r0, r3
     7c0:	e28bd000 	add	sp, fp, #0
     7c4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     7c8:	e12fff1e 	bx	lr

000007cc <fork>:
     7cc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7d0:	e1a04003 	mov	r4, r3
     7d4:	e1a03002 	mov	r3, r2
     7d8:	e1a02001 	mov	r2, r1
     7dc:	e1a01000 	mov	r1, r0
     7e0:	e3a00001 	mov	r0, #1
     7e4:	ef000000 	svc	0x00000000
     7e8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     7ec:	e12fff1e 	bx	lr

000007f0 <exit>:
     7f0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     7f4:	e1a04003 	mov	r4, r3
     7f8:	e1a03002 	mov	r3, r2
     7fc:	e1a02001 	mov	r2, r1
     800:	e1a01000 	mov	r1, r0
     804:	e3a00002 	mov	r0, #2
     808:	ef000000 	svc	0x00000000
     80c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     810:	e12fff1e 	bx	lr

00000814 <wait>:
     814:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     818:	e1a04003 	mov	r4, r3
     81c:	e1a03002 	mov	r3, r2
     820:	e1a02001 	mov	r2, r1
     824:	e1a01000 	mov	r1, r0
     828:	e3a00003 	mov	r0, #3
     82c:	ef000000 	svc	0x00000000
     830:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     834:	e12fff1e 	bx	lr

00000838 <pipe>:
     838:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     83c:	e1a04003 	mov	r4, r3
     840:	e1a03002 	mov	r3, r2
     844:	e1a02001 	mov	r2, r1
     848:	e1a01000 	mov	r1, r0
     84c:	e3a00004 	mov	r0, #4
     850:	ef000000 	svc	0x00000000
     854:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     858:	e12fff1e 	bx	lr

0000085c <read>:
     85c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     860:	e1a04003 	mov	r4, r3
     864:	e1a03002 	mov	r3, r2
     868:	e1a02001 	mov	r2, r1
     86c:	e1a01000 	mov	r1, r0
     870:	e3a00005 	mov	r0, #5
     874:	ef000000 	svc	0x00000000
     878:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     87c:	e12fff1e 	bx	lr

00000880 <write>:
     880:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     884:	e1a04003 	mov	r4, r3
     888:	e1a03002 	mov	r3, r2
     88c:	e1a02001 	mov	r2, r1
     890:	e1a01000 	mov	r1, r0
     894:	e3a00010 	mov	r0, #16
     898:	ef000000 	svc	0x00000000
     89c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8a0:	e12fff1e 	bx	lr

000008a4 <close>:
     8a4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8a8:	e1a04003 	mov	r4, r3
     8ac:	e1a03002 	mov	r3, r2
     8b0:	e1a02001 	mov	r2, r1
     8b4:	e1a01000 	mov	r1, r0
     8b8:	e3a00015 	mov	r0, #21
     8bc:	ef000000 	svc	0x00000000
     8c0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8c4:	e12fff1e 	bx	lr

000008c8 <kill>:
     8c8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8cc:	e1a04003 	mov	r4, r3
     8d0:	e1a03002 	mov	r3, r2
     8d4:	e1a02001 	mov	r2, r1
     8d8:	e1a01000 	mov	r1, r0
     8dc:	e3a00006 	mov	r0, #6
     8e0:	ef000000 	svc	0x00000000
     8e4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     8e8:	e12fff1e 	bx	lr

000008ec <exec>:
     8ec:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     8f0:	e1a04003 	mov	r4, r3
     8f4:	e1a03002 	mov	r3, r2
     8f8:	e1a02001 	mov	r2, r1
     8fc:	e1a01000 	mov	r1, r0
     900:	e3a00007 	mov	r0, #7
     904:	ef000000 	svc	0x00000000
     908:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     90c:	e12fff1e 	bx	lr

00000910 <open>:
     910:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     914:	e1a04003 	mov	r4, r3
     918:	e1a03002 	mov	r3, r2
     91c:	e1a02001 	mov	r2, r1
     920:	e1a01000 	mov	r1, r0
     924:	e3a0000f 	mov	r0, #15
     928:	ef000000 	svc	0x00000000
     92c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     930:	e12fff1e 	bx	lr

00000934 <mknod>:
     934:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     938:	e1a04003 	mov	r4, r3
     93c:	e1a03002 	mov	r3, r2
     940:	e1a02001 	mov	r2, r1
     944:	e1a01000 	mov	r1, r0
     948:	e3a00011 	mov	r0, #17
     94c:	ef000000 	svc	0x00000000
     950:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     954:	e12fff1e 	bx	lr

00000958 <unlink>:
     958:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     95c:	e1a04003 	mov	r4, r3
     960:	e1a03002 	mov	r3, r2
     964:	e1a02001 	mov	r2, r1
     968:	e1a01000 	mov	r1, r0
     96c:	e3a00012 	mov	r0, #18
     970:	ef000000 	svc	0x00000000
     974:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     978:	e12fff1e 	bx	lr

0000097c <fstat>:
     97c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     980:	e1a04003 	mov	r4, r3
     984:	e1a03002 	mov	r3, r2
     988:	e1a02001 	mov	r2, r1
     98c:	e1a01000 	mov	r1, r0
     990:	e3a00008 	mov	r0, #8
     994:	ef000000 	svc	0x00000000
     998:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     99c:	e12fff1e 	bx	lr

000009a0 <link>:
     9a0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9a4:	e1a04003 	mov	r4, r3
     9a8:	e1a03002 	mov	r3, r2
     9ac:	e1a02001 	mov	r2, r1
     9b0:	e1a01000 	mov	r1, r0
     9b4:	e3a00013 	mov	r0, #19
     9b8:	ef000000 	svc	0x00000000
     9bc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9c0:	e12fff1e 	bx	lr

000009c4 <mkdir>:
     9c4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9c8:	e1a04003 	mov	r4, r3
     9cc:	e1a03002 	mov	r3, r2
     9d0:	e1a02001 	mov	r2, r1
     9d4:	e1a01000 	mov	r1, r0
     9d8:	e3a00014 	mov	r0, #20
     9dc:	ef000000 	svc	0x00000000
     9e0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9e4:	e12fff1e 	bx	lr

000009e8 <chdir>:
     9e8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9ec:	e1a04003 	mov	r4, r3
     9f0:	e1a03002 	mov	r3, r2
     9f4:	e1a02001 	mov	r2, r1
     9f8:	e1a01000 	mov	r1, r0
     9fc:	e3a00009 	mov	r0, #9
     a00:	ef000000 	svc	0x00000000
     a04:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a08:	e12fff1e 	bx	lr

00000a0c <dup>:
     a0c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a10:	e1a04003 	mov	r4, r3
     a14:	e1a03002 	mov	r3, r2
     a18:	e1a02001 	mov	r2, r1
     a1c:	e1a01000 	mov	r1, r0
     a20:	e3a0000a 	mov	r0, #10
     a24:	ef000000 	svc	0x00000000
     a28:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a2c:	e12fff1e 	bx	lr

00000a30 <getpid>:
     a30:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a34:	e1a04003 	mov	r4, r3
     a38:	e1a03002 	mov	r3, r2
     a3c:	e1a02001 	mov	r2, r1
     a40:	e1a01000 	mov	r1, r0
     a44:	e3a0000b 	mov	r0, #11
     a48:	ef000000 	svc	0x00000000
     a4c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a50:	e12fff1e 	bx	lr

00000a54 <sbrk>:
     a54:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a58:	e1a04003 	mov	r4, r3
     a5c:	e1a03002 	mov	r3, r2
     a60:	e1a02001 	mov	r2, r1
     a64:	e1a01000 	mov	r1, r0
     a68:	e3a0000c 	mov	r0, #12
     a6c:	ef000000 	svc	0x00000000
     a70:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a74:	e12fff1e 	bx	lr

00000a78 <sleep>:
     a78:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a7c:	e1a04003 	mov	r4, r3
     a80:	e1a03002 	mov	r3, r2
     a84:	e1a02001 	mov	r2, r1
     a88:	e1a01000 	mov	r1, r0
     a8c:	e3a0000d 	mov	r0, #13
     a90:	ef000000 	svc	0x00000000
     a94:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a98:	e12fff1e 	bx	lr

00000a9c <uptime>:
     a9c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     aa0:	e1a04003 	mov	r4, r3
     aa4:	e1a03002 	mov	r3, r2
     aa8:	e1a02001 	mov	r2, r1
     aac:	e1a01000 	mov	r1, r0
     ab0:	e3a0000e 	mov	r0, #14
     ab4:	ef000000 	svc	0x00000000
     ab8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     abc:	e12fff1e 	bx	lr

00000ac0 <getprocinfo>:
     ac0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ac4:	e1a04003 	mov	r4, r3
     ac8:	e1a03002 	mov	r3, r2
     acc:	e1a02001 	mov	r2, r1
     ad0:	e1a01000 	mov	r1, r0
     ad4:	e3a00019 	mov	r0, #25
     ad8:	ef000000 	svc	0x00000000
     adc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ae0:	e12fff1e 	bx	lr

00000ae4 <settickets>:
     ae4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ae8:	e1a04003 	mov	r4, r3
     aec:	e1a03002 	mov	r3, r2
     af0:	e1a02001 	mov	r2, r1
     af4:	e1a01000 	mov	r1, r0
     af8:	e3a00017 	mov	r0, #23
     afc:	ef000000 	svc	0x00000000
     b00:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b04:	e12fff1e 	bx	lr

00000b08 <getpinfo>:
     b08:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b0c:	e1a04003 	mov	r4, r3
     b10:	e1a03002 	mov	r3, r2
     b14:	e1a02001 	mov	r2, r1
     b18:	e1a01000 	mov	r1, r0
     b1c:	e3a00016 	mov	r0, #22
     b20:	ef000000 	svc	0x00000000
     b24:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b28:	e12fff1e 	bx	lr

00000b2c <srand>:
     b2c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b30:	e1a04003 	mov	r4, r3
     b34:	e1a03002 	mov	r3, r2
     b38:	e1a02001 	mov	r2, r1
     b3c:	e1a01000 	mov	r1, r0
     b40:	e3a00018 	mov	r0, #24
     b44:	ef000000 	svc	0x00000000
     b48:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b4c:	e12fff1e 	bx	lr

00000b50 <putc>:
     b50:	e92d4800 	push	{fp, lr}
     b54:	e28db004 	add	fp, sp, #4
     b58:	e24dd008 	sub	sp, sp, #8
     b5c:	e50b0008 	str	r0, [fp, #-8]
     b60:	e1a03001 	mov	r3, r1
     b64:	e54b3009 	strb	r3, [fp, #-9]
     b68:	e24b3009 	sub	r3, fp, #9
     b6c:	e3a02001 	mov	r2, #1
     b70:	e1a01003 	mov	r1, r3
     b74:	e51b0008 	ldr	r0, [fp, #-8]
     b78:	ebffff40 	bl	880 <write>
     b7c:	e1a00000 	nop			@ (mov r0, r0)
     b80:	e24bd004 	sub	sp, fp, #4
     b84:	e8bd8800 	pop	{fp, pc}

00000b88 <printint>:
     b88:	e92d4800 	push	{fp, lr}
     b8c:	e28db004 	add	fp, sp, #4
     b90:	e24dd030 	sub	sp, sp, #48	@ 0x30
     b94:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     b98:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     b9c:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     ba0:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     ba4:	e3a03000 	mov	r3, #0
     ba8:	e50b300c 	str	r3, [fp, #-12]
     bac:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     bb0:	e3530000 	cmp	r3, #0
     bb4:	0a000008 	beq	bdc <printint+0x54>
     bb8:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     bbc:	e3530000 	cmp	r3, #0
     bc0:	aa000005 	bge	bdc <printint+0x54>
     bc4:	e3a03001 	mov	r3, #1
     bc8:	e50b300c 	str	r3, [fp, #-12]
     bcc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     bd0:	e2633000 	rsb	r3, r3, #0
     bd4:	e50b3010 	str	r3, [fp, #-16]
     bd8:	ea000001 	b	be4 <printint+0x5c>
     bdc:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     be0:	e50b3010 	str	r3, [fp, #-16]
     be4:	e3a03000 	mov	r3, #0
     be8:	e50b3008 	str	r3, [fp, #-8]
     bec:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     bf0:	e51b3010 	ldr	r3, [fp, #-16]
     bf4:	e1a01002 	mov	r1, r2
     bf8:	e1a00003 	mov	r0, r3
     bfc:	eb0001d5 	bl	1358 <__aeabi_uidivmod>
     c00:	e1a03001 	mov	r3, r1
     c04:	e1a01003 	mov	r1, r3
     c08:	e51b3008 	ldr	r3, [fp, #-8]
     c0c:	e2832001 	add	r2, r3, #1
     c10:	e50b2008 	str	r2, [fp, #-8]
     c14:	e59f20a0 	ldr	r2, [pc, #160]	@ cbc <printint+0x134>
     c18:	e7d22001 	ldrb	r2, [r2, r1]
     c1c:	e2433004 	sub	r3, r3, #4
     c20:	e083300b 	add	r3, r3, fp
     c24:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     c28:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     c2c:	e1a01003 	mov	r1, r3
     c30:	e51b0010 	ldr	r0, [fp, #-16]
     c34:	eb00018a 	bl	1264 <__udivsi3>
     c38:	e1a03000 	mov	r3, r0
     c3c:	e50b3010 	str	r3, [fp, #-16]
     c40:	e51b3010 	ldr	r3, [fp, #-16]
     c44:	e3530000 	cmp	r3, #0
     c48:	1affffe7 	bne	bec <printint+0x64>
     c4c:	e51b300c 	ldr	r3, [fp, #-12]
     c50:	e3530000 	cmp	r3, #0
     c54:	0a00000e 	beq	c94 <printint+0x10c>
     c58:	e51b3008 	ldr	r3, [fp, #-8]
     c5c:	e2832001 	add	r2, r3, #1
     c60:	e50b2008 	str	r2, [fp, #-8]
     c64:	e2433004 	sub	r3, r3, #4
     c68:	e083300b 	add	r3, r3, fp
     c6c:	e3a0202d 	mov	r2, #45	@ 0x2d
     c70:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     c74:	ea000006 	b	c94 <printint+0x10c>
     c78:	e24b2020 	sub	r2, fp, #32
     c7c:	e51b3008 	ldr	r3, [fp, #-8]
     c80:	e0823003 	add	r3, r2, r3
     c84:	e5d33000 	ldrb	r3, [r3]
     c88:	e1a01003 	mov	r1, r3
     c8c:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     c90:	ebffffae 	bl	b50 <putc>
     c94:	e51b3008 	ldr	r3, [fp, #-8]
     c98:	e2433001 	sub	r3, r3, #1
     c9c:	e50b3008 	str	r3, [fp, #-8]
     ca0:	e51b3008 	ldr	r3, [fp, #-8]
     ca4:	e3530000 	cmp	r3, #0
     ca8:	aafffff2 	bge	c78 <printint+0xf0>
     cac:	e1a00000 	nop			@ (mov r0, r0)
     cb0:	e1a00000 	nop			@ (mov r0, r0)
     cb4:	e24bd004 	sub	sp, fp, #4
     cb8:	e8bd8800 	pop	{fp, pc}
     cbc:	000013c4 	.word	0x000013c4

00000cc0 <printf>:
     cc0:	e92d000e 	push	{r1, r2, r3}
     cc4:	e92d4800 	push	{fp, lr}
     cc8:	e28db004 	add	fp, sp, #4
     ccc:	e24dd024 	sub	sp, sp, #36	@ 0x24
     cd0:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     cd4:	e3a03000 	mov	r3, #0
     cd8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     cdc:	e28b3008 	add	r3, fp, #8
     ce0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     ce4:	e3a03000 	mov	r3, #0
     ce8:	e50b3010 	str	r3, [fp, #-16]
     cec:	ea000074 	b	ec4 <printf+0x204>
     cf0:	e59b2004 	ldr	r2, [fp, #4]
     cf4:	e51b3010 	ldr	r3, [fp, #-16]
     cf8:	e0823003 	add	r3, r2, r3
     cfc:	e5d33000 	ldrb	r3, [r3]
     d00:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     d04:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     d08:	e3530000 	cmp	r3, #0
     d0c:	1a00000b 	bne	d40 <printf+0x80>
     d10:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d14:	e3530025 	cmp	r3, #37	@ 0x25
     d18:	1a000002 	bne	d28 <printf+0x68>
     d1c:	e3a03025 	mov	r3, #37	@ 0x25
     d20:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     d24:	ea000063 	b	eb8 <printf+0x1f8>
     d28:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d2c:	e6ef3073 	uxtb	r3, r3
     d30:	e1a01003 	mov	r1, r3
     d34:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d38:	ebffff84 	bl	b50 <putc>
     d3c:	ea00005d 	b	eb8 <printf+0x1f8>
     d40:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     d44:	e3530025 	cmp	r3, #37	@ 0x25
     d48:	1a00005a 	bne	eb8 <printf+0x1f8>
     d4c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d50:	e3530064 	cmp	r3, #100	@ 0x64
     d54:	1a00000a 	bne	d84 <printf+0xc4>
     d58:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d5c:	e5933000 	ldr	r3, [r3]
     d60:	e1a01003 	mov	r1, r3
     d64:	e3a03001 	mov	r3, #1
     d68:	e3a0200a 	mov	r2, #10
     d6c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     d70:	ebffff84 	bl	b88 <printint>
     d74:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     d78:	e2833004 	add	r3, r3, #4
     d7c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     d80:	ea00004a 	b	eb0 <printf+0x1f0>
     d84:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d88:	e3530078 	cmp	r3, #120	@ 0x78
     d8c:	0a000002 	beq	d9c <printf+0xdc>
     d90:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     d94:	e3530070 	cmp	r3, #112	@ 0x70
     d98:	1a00000a 	bne	dc8 <printf+0x108>
     d9c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     da0:	e5933000 	ldr	r3, [r3]
     da4:	e1a01003 	mov	r1, r3
     da8:	e3a03000 	mov	r3, #0
     dac:	e3a02010 	mov	r2, #16
     db0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     db4:	ebffff73 	bl	b88 <printint>
     db8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     dbc:	e2833004 	add	r3, r3, #4
     dc0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     dc4:	ea000039 	b	eb0 <printf+0x1f0>
     dc8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     dcc:	e3530073 	cmp	r3, #115	@ 0x73
     dd0:	1a000018 	bne	e38 <printf+0x178>
     dd4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     dd8:	e5933000 	ldr	r3, [r3]
     ddc:	e50b300c 	str	r3, [fp, #-12]
     de0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     de4:	e2833004 	add	r3, r3, #4
     de8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     dec:	e51b300c 	ldr	r3, [fp, #-12]
     df0:	e3530000 	cmp	r3, #0
     df4:	1a00000a 	bne	e24 <printf+0x164>
     df8:	e59f30f4 	ldr	r3, [pc, #244]	@ ef4 <printf+0x234>
     dfc:	e50b300c 	str	r3, [fp, #-12]
     e00:	ea000007 	b	e24 <printf+0x164>
     e04:	e51b300c 	ldr	r3, [fp, #-12]
     e08:	e5d33000 	ldrb	r3, [r3]
     e0c:	e1a01003 	mov	r1, r3
     e10:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e14:	ebffff4d 	bl	b50 <putc>
     e18:	e51b300c 	ldr	r3, [fp, #-12]
     e1c:	e2833001 	add	r3, r3, #1
     e20:	e50b300c 	str	r3, [fp, #-12]
     e24:	e51b300c 	ldr	r3, [fp, #-12]
     e28:	e5d33000 	ldrb	r3, [r3]
     e2c:	e3530000 	cmp	r3, #0
     e30:	1afffff3 	bne	e04 <printf+0x144>
     e34:	ea00001d 	b	eb0 <printf+0x1f0>
     e38:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e3c:	e3530063 	cmp	r3, #99	@ 0x63
     e40:	1a000009 	bne	e6c <printf+0x1ac>
     e44:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e48:	e5933000 	ldr	r3, [r3]
     e4c:	e6ef3073 	uxtb	r3, r3
     e50:	e1a01003 	mov	r1, r3
     e54:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e58:	ebffff3c 	bl	b50 <putc>
     e5c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e60:	e2833004 	add	r3, r3, #4
     e64:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     e68:	ea000010 	b	eb0 <printf+0x1f0>
     e6c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e70:	e3530025 	cmp	r3, #37	@ 0x25
     e74:	1a000005 	bne	e90 <printf+0x1d0>
     e78:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e7c:	e6ef3073 	uxtb	r3, r3
     e80:	e1a01003 	mov	r1, r3
     e84:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e88:	ebffff30 	bl	b50 <putc>
     e8c:	ea000007 	b	eb0 <printf+0x1f0>
     e90:	e3a01025 	mov	r1, #37	@ 0x25
     e94:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     e98:	ebffff2c 	bl	b50 <putc>
     e9c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ea0:	e6ef3073 	uxtb	r3, r3
     ea4:	e1a01003 	mov	r1, r3
     ea8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     eac:	ebffff27 	bl	b50 <putc>
     eb0:	e3a03000 	mov	r3, #0
     eb4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     eb8:	e51b3010 	ldr	r3, [fp, #-16]
     ebc:	e2833001 	add	r3, r3, #1
     ec0:	e50b3010 	str	r3, [fp, #-16]
     ec4:	e59b2004 	ldr	r2, [fp, #4]
     ec8:	e51b3010 	ldr	r3, [fp, #-16]
     ecc:	e0823003 	add	r3, r2, r3
     ed0:	e5d33000 	ldrb	r3, [r3]
     ed4:	e3530000 	cmp	r3, #0
     ed8:	1affff84 	bne	cf0 <printf+0x30>
     edc:	e1a00000 	nop			@ (mov r0, r0)
     ee0:	e1a00000 	nop			@ (mov r0, r0)
     ee4:	e24bd004 	sub	sp, fp, #4
     ee8:	e8bd4800 	pop	{fp, lr}
     eec:	e28dd00c 	add	sp, sp, #12
     ef0:	e12fff1e 	bx	lr
     ef4:	000013bc 	.word	0x000013bc

00000ef8 <free>:
     ef8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     efc:	e28db000 	add	fp, sp, #0
     f00:	e24dd014 	sub	sp, sp, #20
     f04:	e50b0010 	str	r0, [fp, #-16]
     f08:	e51b3010 	ldr	r3, [fp, #-16]
     f0c:	e2433008 	sub	r3, r3, #8
     f10:	e50b300c 	str	r3, [fp, #-12]
     f14:	e59f3154 	ldr	r3, [pc, #340]	@ 1070 <free+0x178>
     f18:	e5933000 	ldr	r3, [r3]
     f1c:	e50b3008 	str	r3, [fp, #-8]
     f20:	ea000010 	b	f68 <free+0x70>
     f24:	e51b3008 	ldr	r3, [fp, #-8]
     f28:	e5933000 	ldr	r3, [r3]
     f2c:	e51b2008 	ldr	r2, [fp, #-8]
     f30:	e1520003 	cmp	r2, r3
     f34:	3a000008 	bcc	f5c <free+0x64>
     f38:	e51b200c 	ldr	r2, [fp, #-12]
     f3c:	e51b3008 	ldr	r3, [fp, #-8]
     f40:	e1520003 	cmp	r2, r3
     f44:	8a000010 	bhi	f8c <free+0x94>
     f48:	e51b3008 	ldr	r3, [fp, #-8]
     f4c:	e5933000 	ldr	r3, [r3]
     f50:	e51b200c 	ldr	r2, [fp, #-12]
     f54:	e1520003 	cmp	r2, r3
     f58:	3a00000b 	bcc	f8c <free+0x94>
     f5c:	e51b3008 	ldr	r3, [fp, #-8]
     f60:	e5933000 	ldr	r3, [r3]
     f64:	e50b3008 	str	r3, [fp, #-8]
     f68:	e51b200c 	ldr	r2, [fp, #-12]
     f6c:	e51b3008 	ldr	r3, [fp, #-8]
     f70:	e1520003 	cmp	r2, r3
     f74:	9affffea 	bls	f24 <free+0x2c>
     f78:	e51b3008 	ldr	r3, [fp, #-8]
     f7c:	e5933000 	ldr	r3, [r3]
     f80:	e51b200c 	ldr	r2, [fp, #-12]
     f84:	e1520003 	cmp	r2, r3
     f88:	2affffe5 	bcs	f24 <free+0x2c>
     f8c:	e51b300c 	ldr	r3, [fp, #-12]
     f90:	e5933004 	ldr	r3, [r3, #4]
     f94:	e1a03183 	lsl	r3, r3, #3
     f98:	e51b200c 	ldr	r2, [fp, #-12]
     f9c:	e0822003 	add	r2, r2, r3
     fa0:	e51b3008 	ldr	r3, [fp, #-8]
     fa4:	e5933000 	ldr	r3, [r3]
     fa8:	e1520003 	cmp	r2, r3
     fac:	1a00000d 	bne	fe8 <free+0xf0>
     fb0:	e51b300c 	ldr	r3, [fp, #-12]
     fb4:	e5932004 	ldr	r2, [r3, #4]
     fb8:	e51b3008 	ldr	r3, [fp, #-8]
     fbc:	e5933000 	ldr	r3, [r3]
     fc0:	e5933004 	ldr	r3, [r3, #4]
     fc4:	e0822003 	add	r2, r2, r3
     fc8:	e51b300c 	ldr	r3, [fp, #-12]
     fcc:	e5832004 	str	r2, [r3, #4]
     fd0:	e51b3008 	ldr	r3, [fp, #-8]
     fd4:	e5933000 	ldr	r3, [r3]
     fd8:	e5932000 	ldr	r2, [r3]
     fdc:	e51b300c 	ldr	r3, [fp, #-12]
     fe0:	e5832000 	str	r2, [r3]
     fe4:	ea000003 	b	ff8 <free+0x100>
     fe8:	e51b3008 	ldr	r3, [fp, #-8]
     fec:	e5932000 	ldr	r2, [r3]
     ff0:	e51b300c 	ldr	r3, [fp, #-12]
     ff4:	e5832000 	str	r2, [r3]
     ff8:	e51b3008 	ldr	r3, [fp, #-8]
     ffc:	e5933004 	ldr	r3, [r3, #4]
    1000:	e1a03183 	lsl	r3, r3, #3
    1004:	e51b2008 	ldr	r2, [fp, #-8]
    1008:	e0823003 	add	r3, r2, r3
    100c:	e51b200c 	ldr	r2, [fp, #-12]
    1010:	e1520003 	cmp	r2, r3
    1014:	1a00000b 	bne	1048 <free+0x150>
    1018:	e51b3008 	ldr	r3, [fp, #-8]
    101c:	e5932004 	ldr	r2, [r3, #4]
    1020:	e51b300c 	ldr	r3, [fp, #-12]
    1024:	e5933004 	ldr	r3, [r3, #4]
    1028:	e0822003 	add	r2, r2, r3
    102c:	e51b3008 	ldr	r3, [fp, #-8]
    1030:	e5832004 	str	r2, [r3, #4]
    1034:	e51b300c 	ldr	r3, [fp, #-12]
    1038:	e5932000 	ldr	r2, [r3]
    103c:	e51b3008 	ldr	r3, [fp, #-8]
    1040:	e5832000 	str	r2, [r3]
    1044:	ea000002 	b	1054 <free+0x15c>
    1048:	e51b3008 	ldr	r3, [fp, #-8]
    104c:	e51b200c 	ldr	r2, [fp, #-12]
    1050:	e5832000 	str	r2, [r3]
    1054:	e59f2014 	ldr	r2, [pc, #20]	@ 1070 <free+0x178>
    1058:	e51b3008 	ldr	r3, [fp, #-8]
    105c:	e5823000 	str	r3, [r2]
    1060:	e1a00000 	nop			@ (mov r0, r0)
    1064:	e28bd000 	add	sp, fp, #0
    1068:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    106c:	e12fff1e 	bx	lr
    1070:	000015e0 	.word	0x000015e0

00001074 <morecore>:
    1074:	e92d4800 	push	{fp, lr}
    1078:	e28db004 	add	fp, sp, #4
    107c:	e24dd010 	sub	sp, sp, #16
    1080:	e50b0010 	str	r0, [fp, #-16]
    1084:	e51b3010 	ldr	r3, [fp, #-16]
    1088:	e3530a01 	cmp	r3, #4096	@ 0x1000
    108c:	2a000001 	bcs	1098 <morecore+0x24>
    1090:	e3a03a01 	mov	r3, #4096	@ 0x1000
    1094:	e50b3010 	str	r3, [fp, #-16]
    1098:	e51b3010 	ldr	r3, [fp, #-16]
    109c:	e1a03183 	lsl	r3, r3, #3
    10a0:	e1a00003 	mov	r0, r3
    10a4:	ebfffe6a 	bl	a54 <sbrk>
    10a8:	e50b0008 	str	r0, [fp, #-8]
    10ac:	e51b3008 	ldr	r3, [fp, #-8]
    10b0:	e3730001 	cmn	r3, #1
    10b4:	1a000001 	bne	10c0 <morecore+0x4c>
    10b8:	e3a03000 	mov	r3, #0
    10bc:	ea00000a 	b	10ec <morecore+0x78>
    10c0:	e51b3008 	ldr	r3, [fp, #-8]
    10c4:	e50b300c 	str	r3, [fp, #-12]
    10c8:	e51b300c 	ldr	r3, [fp, #-12]
    10cc:	e51b2010 	ldr	r2, [fp, #-16]
    10d0:	e5832004 	str	r2, [r3, #4]
    10d4:	e51b300c 	ldr	r3, [fp, #-12]
    10d8:	e2833008 	add	r3, r3, #8
    10dc:	e1a00003 	mov	r0, r3
    10e0:	ebffff84 	bl	ef8 <free>
    10e4:	e59f300c 	ldr	r3, [pc, #12]	@ 10f8 <morecore+0x84>
    10e8:	e5933000 	ldr	r3, [r3]
    10ec:	e1a00003 	mov	r0, r3
    10f0:	e24bd004 	sub	sp, fp, #4
    10f4:	e8bd8800 	pop	{fp, pc}
    10f8:	000015e0 	.word	0x000015e0

000010fc <malloc>:
    10fc:	e92d4800 	push	{fp, lr}
    1100:	e28db004 	add	fp, sp, #4
    1104:	e24dd018 	sub	sp, sp, #24
    1108:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    110c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1110:	e2833007 	add	r3, r3, #7
    1114:	e1a031a3 	lsr	r3, r3, #3
    1118:	e2833001 	add	r3, r3, #1
    111c:	e50b3010 	str	r3, [fp, #-16]
    1120:	e59f3134 	ldr	r3, [pc, #308]	@ 125c <malloc+0x160>
    1124:	e5933000 	ldr	r3, [r3]
    1128:	e50b300c 	str	r3, [fp, #-12]
    112c:	e51b300c 	ldr	r3, [fp, #-12]
    1130:	e3530000 	cmp	r3, #0
    1134:	1a00000b 	bne	1168 <malloc+0x6c>
    1138:	e59f3120 	ldr	r3, [pc, #288]	@ 1260 <malloc+0x164>
    113c:	e50b300c 	str	r3, [fp, #-12]
    1140:	e59f2114 	ldr	r2, [pc, #276]	@ 125c <malloc+0x160>
    1144:	e51b300c 	ldr	r3, [fp, #-12]
    1148:	e5823000 	str	r3, [r2]
    114c:	e59f3108 	ldr	r3, [pc, #264]	@ 125c <malloc+0x160>
    1150:	e5933000 	ldr	r3, [r3]
    1154:	e59f2104 	ldr	r2, [pc, #260]	@ 1260 <malloc+0x164>
    1158:	e5823000 	str	r3, [r2]
    115c:	e59f30fc 	ldr	r3, [pc, #252]	@ 1260 <malloc+0x164>
    1160:	e3a02000 	mov	r2, #0
    1164:	e5832004 	str	r2, [r3, #4]
    1168:	e51b300c 	ldr	r3, [fp, #-12]
    116c:	e5933000 	ldr	r3, [r3]
    1170:	e50b3008 	str	r3, [fp, #-8]
    1174:	e51b3008 	ldr	r3, [fp, #-8]
    1178:	e5933004 	ldr	r3, [r3, #4]
    117c:	e51b2010 	ldr	r2, [fp, #-16]
    1180:	e1520003 	cmp	r2, r3
    1184:	8a00001e 	bhi	1204 <malloc+0x108>
    1188:	e51b3008 	ldr	r3, [fp, #-8]
    118c:	e5933004 	ldr	r3, [r3, #4]
    1190:	e51b2010 	ldr	r2, [fp, #-16]
    1194:	e1520003 	cmp	r2, r3
    1198:	1a000004 	bne	11b0 <malloc+0xb4>
    119c:	e51b3008 	ldr	r3, [fp, #-8]
    11a0:	e5932000 	ldr	r2, [r3]
    11a4:	e51b300c 	ldr	r3, [fp, #-12]
    11a8:	e5832000 	str	r2, [r3]
    11ac:	ea00000e 	b	11ec <malloc+0xf0>
    11b0:	e51b3008 	ldr	r3, [fp, #-8]
    11b4:	e5932004 	ldr	r2, [r3, #4]
    11b8:	e51b3010 	ldr	r3, [fp, #-16]
    11bc:	e0422003 	sub	r2, r2, r3
    11c0:	e51b3008 	ldr	r3, [fp, #-8]
    11c4:	e5832004 	str	r2, [r3, #4]
    11c8:	e51b3008 	ldr	r3, [fp, #-8]
    11cc:	e5933004 	ldr	r3, [r3, #4]
    11d0:	e1a03183 	lsl	r3, r3, #3
    11d4:	e51b2008 	ldr	r2, [fp, #-8]
    11d8:	e0823003 	add	r3, r2, r3
    11dc:	e50b3008 	str	r3, [fp, #-8]
    11e0:	e51b3008 	ldr	r3, [fp, #-8]
    11e4:	e51b2010 	ldr	r2, [fp, #-16]
    11e8:	e5832004 	str	r2, [r3, #4]
    11ec:	e59f2068 	ldr	r2, [pc, #104]	@ 125c <malloc+0x160>
    11f0:	e51b300c 	ldr	r3, [fp, #-12]
    11f4:	e5823000 	str	r3, [r2]
    11f8:	e51b3008 	ldr	r3, [fp, #-8]
    11fc:	e2833008 	add	r3, r3, #8
    1200:	ea000012 	b	1250 <malloc+0x154>
    1204:	e59f3050 	ldr	r3, [pc, #80]	@ 125c <malloc+0x160>
    1208:	e5933000 	ldr	r3, [r3]
    120c:	e51b2008 	ldr	r2, [fp, #-8]
    1210:	e1520003 	cmp	r2, r3
    1214:	1a000007 	bne	1238 <malloc+0x13c>
    1218:	e51b0010 	ldr	r0, [fp, #-16]
    121c:	ebffff94 	bl	1074 <morecore>
    1220:	e50b0008 	str	r0, [fp, #-8]
    1224:	e51b3008 	ldr	r3, [fp, #-8]
    1228:	e3530000 	cmp	r3, #0
    122c:	1a000001 	bne	1238 <malloc+0x13c>
    1230:	e3a03000 	mov	r3, #0
    1234:	ea000005 	b	1250 <malloc+0x154>
    1238:	e51b3008 	ldr	r3, [fp, #-8]
    123c:	e50b300c 	str	r3, [fp, #-12]
    1240:	e51b3008 	ldr	r3, [fp, #-8]
    1244:	e5933000 	ldr	r3, [r3]
    1248:	e50b3008 	str	r3, [fp, #-8]
    124c:	eaffffc8 	b	1174 <malloc+0x78>
    1250:	e1a00003 	mov	r0, r3
    1254:	e24bd004 	sub	sp, fp, #4
    1258:	e8bd8800 	pop	{fp, pc}
    125c:	000015e0 	.word	0x000015e0
    1260:	000015d8 	.word	0x000015d8

00001264 <__udivsi3>:
    1264:	e2512001 	subs	r2, r1, #1
    1268:	012fff1e 	bxeq	lr
    126c:	3a000036 	bcc	134c <__udivsi3+0xe8>
    1270:	e1500001 	cmp	r0, r1
    1274:	9a000022 	bls	1304 <__udivsi3+0xa0>
    1278:	e1110002 	tst	r1, r2
    127c:	0a000023 	beq	1310 <__udivsi3+0xac>
    1280:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    1284:	01a01181 	lsleq	r1, r1, #3
    1288:	03a03008 	moveq	r3, #8
    128c:	13a03001 	movne	r3, #1
    1290:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    1294:	31510000 	cmpcc	r1, r0
    1298:	31a01201 	lslcc	r1, r1, #4
    129c:	31a03203 	lslcc	r3, r3, #4
    12a0:	3afffffa 	bcc	1290 <__udivsi3+0x2c>
    12a4:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    12a8:	31510000 	cmpcc	r1, r0
    12ac:	31a01081 	lslcc	r1, r1, #1
    12b0:	31a03083 	lslcc	r3, r3, #1
    12b4:	3afffffa 	bcc	12a4 <__udivsi3+0x40>
    12b8:	e3a02000 	mov	r2, #0
    12bc:	e1500001 	cmp	r0, r1
    12c0:	20400001 	subcs	r0, r0, r1
    12c4:	21822003 	orrcs	r2, r2, r3
    12c8:	e15000a1 	cmp	r0, r1, lsr #1
    12cc:	204000a1 	subcs	r0, r0, r1, lsr #1
    12d0:	218220a3 	orrcs	r2, r2, r3, lsr #1
    12d4:	e1500121 	cmp	r0, r1, lsr #2
    12d8:	20400121 	subcs	r0, r0, r1, lsr #2
    12dc:	21822123 	orrcs	r2, r2, r3, lsr #2
    12e0:	e15001a1 	cmp	r0, r1, lsr #3
    12e4:	204001a1 	subcs	r0, r0, r1, lsr #3
    12e8:	218221a3 	orrcs	r2, r2, r3, lsr #3
    12ec:	e3500000 	cmp	r0, #0
    12f0:	11b03223 	lsrsne	r3, r3, #4
    12f4:	11a01221 	lsrne	r1, r1, #4
    12f8:	1affffef 	bne	12bc <__udivsi3+0x58>
    12fc:	e1a00002 	mov	r0, r2
    1300:	e12fff1e 	bx	lr
    1304:	03a00001 	moveq	r0, #1
    1308:	13a00000 	movne	r0, #0
    130c:	e12fff1e 	bx	lr
    1310:	e3510801 	cmp	r1, #65536	@ 0x10000
    1314:	21a01821 	lsrcs	r1, r1, #16
    1318:	23a02010 	movcs	r2, #16
    131c:	33a02000 	movcc	r2, #0
    1320:	e3510c01 	cmp	r1, #256	@ 0x100
    1324:	21a01421 	lsrcs	r1, r1, #8
    1328:	22822008 	addcs	r2, r2, #8
    132c:	e3510010 	cmp	r1, #16
    1330:	21a01221 	lsrcs	r1, r1, #4
    1334:	22822004 	addcs	r2, r2, #4
    1338:	e3510004 	cmp	r1, #4
    133c:	82822003 	addhi	r2, r2, #3
    1340:	908220a1 	addls	r2, r2, r1, lsr #1
    1344:	e1a00230 	lsr	r0, r0, r2
    1348:	e12fff1e 	bx	lr
    134c:	e3500000 	cmp	r0, #0
    1350:	13e00000 	mvnne	r0, #0
    1354:	ea000007 	b	1378 <__aeabi_idiv0>

00001358 <__aeabi_uidivmod>:
    1358:	e3510000 	cmp	r1, #0
    135c:	0afffffa 	beq	134c <__udivsi3+0xe8>
    1360:	e92d4003 	push	{r0, r1, lr}
    1364:	ebffffbe 	bl	1264 <__udivsi3>
    1368:	e8bd4006 	pop	{r1, r2, lr}
    136c:	e0030092 	mul	r3, r2, r0
    1370:	e0411003 	sub	r1, r1, r3
    1374:	e12fff1e 	bx	lr

00001378 <__aeabi_idiv0>:
    1378:	e12fff1e 	bx	lr
