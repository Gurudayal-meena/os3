
_ls:     file format elf32-littlearm


Disassembly of section .text:

00000000 <fmtname>:
       0:	e92d4810 	push	{r4, fp, lr}
       4:	e28db008 	add	fp, sp, #8
       8:	e24dd014 	sub	sp, sp, #20
       c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
      10:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
      14:	eb00011d 	bl	490 <strlen>
      18:	e1a03000 	mov	r3, r0
      1c:	e1a02003 	mov	r2, r3
      20:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
      24:	e0833002 	add	r3, r3, r2
      28:	e50b3010 	str	r3, [fp, #-16]
      2c:	ea000002 	b	3c <fmtname+0x3c>
      30:	e51b3010 	ldr	r3, [fp, #-16]
      34:	e2433001 	sub	r3, r3, #1
      38:	e50b3010 	str	r3, [fp, #-16]
      3c:	e51b2010 	ldr	r2, [fp, #-16]
      40:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
      44:	e1520003 	cmp	r2, r3
      48:	3a000003 	bcc	5c <fmtname+0x5c>
      4c:	e51b3010 	ldr	r3, [fp, #-16]
      50:	e5d33000 	ldrb	r3, [r3]
      54:	e353002f 	cmp	r3, #47	@ 0x2f
      58:	1afffff4 	bne	30 <fmtname+0x30>
      5c:	e51b3010 	ldr	r3, [fp, #-16]
      60:	e2833001 	add	r3, r3, #1
      64:	e50b3010 	str	r3, [fp, #-16]
      68:	e51b0010 	ldr	r0, [fp, #-16]
      6c:	eb000107 	bl	490 <strlen>
      70:	e1a03000 	mov	r3, r0
      74:	e353000d 	cmp	r3, #13
      78:	da000001 	ble	84 <fmtname+0x84>
      7c:	e51b3010 	ldr	r3, [fp, #-16]
      80:	ea000015 	b	dc <fmtname+0xdc>
      84:	e51b0010 	ldr	r0, [fp, #-16]
      88:	eb000100 	bl	490 <strlen>
      8c:	e1a03000 	mov	r3, r0
      90:	e1a02003 	mov	r2, r3
      94:	e51b1010 	ldr	r1, [fp, #-16]
      98:	e59f0048 	ldr	r0, [pc, #72]	@ e8 <fmtname+0xe8>
      9c:	eb0001c2 	bl	7ac <memmove>
      a0:	e51b0010 	ldr	r0, [fp, #-16]
      a4:	eb0000f9 	bl	490 <strlen>
      a8:	e1a03000 	mov	r3, r0
      ac:	e1a02003 	mov	r2, r3
      b0:	e59f3030 	ldr	r3, [pc, #48]	@ e8 <fmtname+0xe8>
      b4:	e0824003 	add	r4, r2, r3
      b8:	e51b0010 	ldr	r0, [fp, #-16]
      bc:	eb0000f3 	bl	490 <strlen>
      c0:	e1a03000 	mov	r3, r0
      c4:	e263300e 	rsb	r3, r3, #14
      c8:	e1a02003 	mov	r2, r3
      cc:	e3a01020 	mov	r1, #32
      d0:	e1a00004 	mov	r0, r4
      d4:	eb000102 	bl	4e4 <memset>
      d8:	e59f3008 	ldr	r3, [pc, #8]	@ e8 <fmtname+0xe8>
      dc:	e1a00003 	mov	r0, r3
      e0:	e24bd008 	sub	sp, fp, #8
      e4:	e8bd8810 	pop	{r4, fp, pc}
      e8:	00001554 	.word	0x00001554

000000ec <ls>:
      ec:	e92d4800 	push	{fp, lr}
      f0:	e28db004 	add	fp, sp, #4
      f4:	e24ddd09 	sub	sp, sp, #576	@ 0x240
      f8:	e50b0238 	str	r0, [fp, #-568]	@ 0xfffffdc8
      fc:	e3a01000 	mov	r1, #0
     100:	e51b0238 	ldr	r0, [fp, #-568]	@ 0xfffffdc8
     104:	eb00025c 	bl	a7c <open>
     108:	e50b0008 	str	r0, [fp, #-8]
     10c:	e51b3008 	ldr	r3, [fp, #-8]
     110:	e3530000 	cmp	r3, #0
     114:	aa000004 	bge	12c <ls+0x40>
     118:	e51b2238 	ldr	r2, [fp, #-568]	@ 0xfffffdc8
     11c:	e59f1204 	ldr	r1, [pc, #516]	@ 328 <ls+0x23c>
     120:	e3a00002 	mov	r0, #2
     124:	eb000340 	bl	e2c <printf>
     128:	ea00007c 	b	320 <ls+0x234>
     12c:	e24b3e23 	sub	r3, fp, #560	@ 0x230
     130:	e1a01003 	mov	r1, r3
     134:	e51b0008 	ldr	r0, [fp, #-8]
     138:	eb00026a 	bl	ae8 <fstat>
     13c:	e1a03000 	mov	r3, r0
     140:	e3530000 	cmp	r3, #0
     144:	aa000006 	bge	164 <ls+0x78>
     148:	e51b2238 	ldr	r2, [fp, #-568]	@ 0xfffffdc8
     14c:	e59f11d8 	ldr	r1, [pc, #472]	@ 32c <ls+0x240>
     150:	e3a00002 	mov	r0, #2
     154:	eb000334 	bl	e2c <printf>
     158:	e51b0008 	ldr	r0, [fp, #-8]
     15c:	eb00022b 	bl	a10 <close>
     160:	ea00006e 	b	320 <ls+0x234>
     164:	e24b3004 	sub	r3, fp, #4
     168:	e2433f8b 	sub	r3, r3, #556	@ 0x22c
     16c:	e1d330f0 	ldrsh	r3, [r3]
     170:	e3530001 	cmp	r3, #1
     174:	0a000012 	beq	1c4 <ls+0xd8>
     178:	e3530002 	cmp	r3, #2
     17c:	1a000065 	bne	318 <ls+0x22c>
     180:	e51b0238 	ldr	r0, [fp, #-568]	@ 0xfffffdc8
     184:	ebffff9d 	bl	0 <fmtname>
     188:	e1a01000 	mov	r1, r0
     18c:	e24b3004 	sub	r3, fp, #4
     190:	e2433f8b 	sub	r3, r3, #556	@ 0x22c
     194:	e1d330f0 	ldrsh	r3, [r3]
     198:	e1a00003 	mov	r0, r3
     19c:	e51b3228 	ldr	r3, [fp, #-552]	@ 0xfffffdd8
     1a0:	e51b2220 	ldr	r2, [fp, #-544]	@ 0xfffffde0
     1a4:	e58d2004 	str	r2, [sp, #4]
     1a8:	e58d3000 	str	r3, [sp]
     1ac:	e1a03000 	mov	r3, r0
     1b0:	e1a02001 	mov	r2, r1
     1b4:	e59f1174 	ldr	r1, [pc, #372]	@ 330 <ls+0x244>
     1b8:	e3a00001 	mov	r0, #1
     1bc:	eb00031a 	bl	e2c <printf>
     1c0:	ea000054 	b	318 <ls+0x22c>
     1c4:	e51b0238 	ldr	r0, [fp, #-568]	@ 0xfffffdc8
     1c8:	eb0000b0 	bl	490 <strlen>
     1cc:	e1a03000 	mov	r3, r0
     1d0:	e2833010 	add	r3, r3, #16
     1d4:	e3530c02 	cmp	r3, #512	@ 0x200
     1d8:	9a000003 	bls	1ec <ls+0x100>
     1dc:	e59f1150 	ldr	r1, [pc, #336]	@ 334 <ls+0x248>
     1e0:	e3a00001 	mov	r0, #1
     1e4:	eb000310 	bl	e2c <printf>
     1e8:	ea00004a 	b	318 <ls+0x22c>
     1ec:	e24b3f83 	sub	r3, fp, #524	@ 0x20c
     1f0:	e51b1238 	ldr	r1, [fp, #-568]	@ 0xfffffdc8
     1f4:	e1a00003 	mov	r0, r3
     1f8:	eb00006c 	bl	3b0 <strcpy>
     1fc:	e24b3f83 	sub	r3, fp, #524	@ 0x20c
     200:	e1a00003 	mov	r0, r3
     204:	eb0000a1 	bl	490 <strlen>
     208:	e1a03000 	mov	r3, r0
     20c:	e1a02003 	mov	r2, r3
     210:	e24b3f83 	sub	r3, fp, #524	@ 0x20c
     214:	e0833002 	add	r3, r3, r2
     218:	e50b300c 	str	r3, [fp, #-12]
     21c:	e51b300c 	ldr	r3, [fp, #-12]
     220:	e2832001 	add	r2, r3, #1
     224:	e50b200c 	str	r2, [fp, #-12]
     228:	e3a0202f 	mov	r2, #47	@ 0x2f
     22c:	e5c32000 	strb	r2, [r3]
     230:	ea00002f 	b	2f4 <ls+0x208>
     234:	e24b3004 	sub	r3, fp, #4
     238:	e2433f86 	sub	r3, r3, #536	@ 0x218
     23c:	e1d330b0 	ldrh	r3, [r3]
     240:	e3530000 	cmp	r3, #0
     244:	0a000029 	beq	2f0 <ls+0x204>
     248:	e24b3f87 	sub	r3, fp, #540	@ 0x21c
     24c:	e2833002 	add	r3, r3, #2
     250:	e3a0200e 	mov	r2, #14
     254:	e1a01003 	mov	r1, r3
     258:	e51b000c 	ldr	r0, [fp, #-12]
     25c:	eb000152 	bl	7ac <memmove>
     260:	e51b300c 	ldr	r3, [fp, #-12]
     264:	e283300e 	add	r3, r3, #14
     268:	e3a02000 	mov	r2, #0
     26c:	e5c32000 	strb	r2, [r3]
     270:	e24b2e23 	sub	r2, fp, #560	@ 0x230
     274:	e24b3f83 	sub	r3, fp, #524	@ 0x20c
     278:	e1a01002 	mov	r1, r2
     27c:	e1a00003 	mov	r0, r3
     280:	eb000110 	bl	6c8 <stat>
     284:	e1a03000 	mov	r3, r0
     288:	e3530000 	cmp	r3, #0
     28c:	aa000005 	bge	2a8 <ls+0x1bc>
     290:	e24b3f83 	sub	r3, fp, #524	@ 0x20c
     294:	e1a02003 	mov	r2, r3
     298:	e59f108c 	ldr	r1, [pc, #140]	@ 32c <ls+0x240>
     29c:	e3a00001 	mov	r0, #1
     2a0:	eb0002e1 	bl	e2c <printf>
     2a4:	ea000012 	b	2f4 <ls+0x208>
     2a8:	e24b3f83 	sub	r3, fp, #524	@ 0x20c
     2ac:	e1a00003 	mov	r0, r3
     2b0:	ebffff52 	bl	0 <fmtname>
     2b4:	e1a01000 	mov	r1, r0
     2b8:	e24b3004 	sub	r3, fp, #4
     2bc:	e2433f8b 	sub	r3, r3, #556	@ 0x22c
     2c0:	e1d330f0 	ldrsh	r3, [r3]
     2c4:	e1a00003 	mov	r0, r3
     2c8:	e51b3228 	ldr	r3, [fp, #-552]	@ 0xfffffdd8
     2cc:	e51b2220 	ldr	r2, [fp, #-544]	@ 0xfffffde0
     2d0:	e58d2004 	str	r2, [sp, #4]
     2d4:	e58d3000 	str	r3, [sp]
     2d8:	e1a03000 	mov	r3, r0
     2dc:	e1a02001 	mov	r2, r1
     2e0:	e59f1048 	ldr	r1, [pc, #72]	@ 330 <ls+0x244>
     2e4:	e3a00001 	mov	r0, #1
     2e8:	eb0002cf 	bl	e2c <printf>
     2ec:	ea000000 	b	2f4 <ls+0x208>
     2f0:	e1a00000 	nop			@ (mov r0, r0)
     2f4:	e24b3f87 	sub	r3, fp, #540	@ 0x21c
     2f8:	e3a02010 	mov	r2, #16
     2fc:	e1a01003 	mov	r1, r3
     300:	e51b0008 	ldr	r0, [fp, #-8]
     304:	eb0001af 	bl	9c8 <read>
     308:	e1a03000 	mov	r3, r0
     30c:	e3530010 	cmp	r3, #16
     310:	0affffc7 	beq	234 <ls+0x148>
     314:	e1a00000 	nop			@ (mov r0, r0)
     318:	e51b0008 	ldr	r0, [fp, #-8]
     31c:	eb0001bb 	bl	a10 <close>
     320:	e24bd004 	sub	sp, fp, #4
     324:	e8bd8800 	pop	{fp, pc}
     328:	000014e8 	.word	0x000014e8
     32c:	000014fc 	.word	0x000014fc
     330:	00001510 	.word	0x00001510
     334:	00001520 	.word	0x00001520

00000338 <main>:
     338:	e92d4800 	push	{fp, lr}
     33c:	e28db004 	add	fp, sp, #4
     340:	e24dd010 	sub	sp, sp, #16
     344:	e50b0010 	str	r0, [fp, #-16]
     348:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     34c:	e51b3010 	ldr	r3, [fp, #-16]
     350:	e3530001 	cmp	r3, #1
     354:	ca000002 	bgt	364 <main+0x2c>
     358:	e59f004c 	ldr	r0, [pc, #76]	@ 3ac <main+0x74>
     35c:	ebffff62 	bl	ec <ls>
     360:	eb00017d 	bl	95c <exit>
     364:	e3a03001 	mov	r3, #1
     368:	e50b3008 	str	r3, [fp, #-8]
     36c:	ea000009 	b	398 <main+0x60>
     370:	e51b3008 	ldr	r3, [fp, #-8]
     374:	e1a03103 	lsl	r3, r3, #2
     378:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     37c:	e0823003 	add	r3, r2, r3
     380:	e5933000 	ldr	r3, [r3]
     384:	e1a00003 	mov	r0, r3
     388:	ebffff57 	bl	ec <ls>
     38c:	e51b3008 	ldr	r3, [fp, #-8]
     390:	e2833001 	add	r3, r3, #1
     394:	e50b3008 	str	r3, [fp, #-8]
     398:	e51b2008 	ldr	r2, [fp, #-8]
     39c:	e51b3010 	ldr	r3, [fp, #-16]
     3a0:	e1520003 	cmp	r2, r3
     3a4:	bafffff1 	blt	370 <main+0x38>
     3a8:	eb00016b 	bl	95c <exit>
     3ac:	00001534 	.word	0x00001534

000003b0 <strcpy>:
     3b0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     3b4:	e28db000 	add	fp, sp, #0
     3b8:	e24dd014 	sub	sp, sp, #20
     3bc:	e50b0010 	str	r0, [fp, #-16]
     3c0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     3c4:	e51b3010 	ldr	r3, [fp, #-16]
     3c8:	e50b3008 	str	r3, [fp, #-8]
     3cc:	e1a00000 	nop			@ (mov r0, r0)
     3d0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     3d4:	e2823001 	add	r3, r2, #1
     3d8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     3dc:	e51b3010 	ldr	r3, [fp, #-16]
     3e0:	e2831001 	add	r1, r3, #1
     3e4:	e50b1010 	str	r1, [fp, #-16]
     3e8:	e5d22000 	ldrb	r2, [r2]
     3ec:	e5c32000 	strb	r2, [r3]
     3f0:	e5d33000 	ldrb	r3, [r3]
     3f4:	e3530000 	cmp	r3, #0
     3f8:	1afffff4 	bne	3d0 <strcpy+0x20>
     3fc:	e51b3008 	ldr	r3, [fp, #-8]
     400:	e1a00003 	mov	r0, r3
     404:	e28bd000 	add	sp, fp, #0
     408:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     40c:	e12fff1e 	bx	lr

00000410 <strcmp>:
     410:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     414:	e28db000 	add	fp, sp, #0
     418:	e24dd00c 	sub	sp, sp, #12
     41c:	e50b0008 	str	r0, [fp, #-8]
     420:	e50b100c 	str	r1, [fp, #-12]
     424:	ea000005 	b	440 <strcmp+0x30>
     428:	e51b3008 	ldr	r3, [fp, #-8]
     42c:	e2833001 	add	r3, r3, #1
     430:	e50b3008 	str	r3, [fp, #-8]
     434:	e51b300c 	ldr	r3, [fp, #-12]
     438:	e2833001 	add	r3, r3, #1
     43c:	e50b300c 	str	r3, [fp, #-12]
     440:	e51b3008 	ldr	r3, [fp, #-8]
     444:	e5d33000 	ldrb	r3, [r3]
     448:	e3530000 	cmp	r3, #0
     44c:	0a000005 	beq	468 <strcmp+0x58>
     450:	e51b3008 	ldr	r3, [fp, #-8]
     454:	e5d32000 	ldrb	r2, [r3]
     458:	e51b300c 	ldr	r3, [fp, #-12]
     45c:	e5d33000 	ldrb	r3, [r3]
     460:	e1520003 	cmp	r2, r3
     464:	0affffef 	beq	428 <strcmp+0x18>
     468:	e51b3008 	ldr	r3, [fp, #-8]
     46c:	e5d33000 	ldrb	r3, [r3]
     470:	e1a02003 	mov	r2, r3
     474:	e51b300c 	ldr	r3, [fp, #-12]
     478:	e5d33000 	ldrb	r3, [r3]
     47c:	e0423003 	sub	r3, r2, r3
     480:	e1a00003 	mov	r0, r3
     484:	e28bd000 	add	sp, fp, #0
     488:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     48c:	e12fff1e 	bx	lr

00000490 <strlen>:
     490:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     494:	e28db000 	add	fp, sp, #0
     498:	e24dd014 	sub	sp, sp, #20
     49c:	e50b0010 	str	r0, [fp, #-16]
     4a0:	e3a03000 	mov	r3, #0
     4a4:	e50b3008 	str	r3, [fp, #-8]
     4a8:	ea000002 	b	4b8 <strlen+0x28>
     4ac:	e51b3008 	ldr	r3, [fp, #-8]
     4b0:	e2833001 	add	r3, r3, #1
     4b4:	e50b3008 	str	r3, [fp, #-8]
     4b8:	e51b3008 	ldr	r3, [fp, #-8]
     4bc:	e51b2010 	ldr	r2, [fp, #-16]
     4c0:	e0823003 	add	r3, r2, r3
     4c4:	e5d33000 	ldrb	r3, [r3]
     4c8:	e3530000 	cmp	r3, #0
     4cc:	1afffff6 	bne	4ac <strlen+0x1c>
     4d0:	e51b3008 	ldr	r3, [fp, #-8]
     4d4:	e1a00003 	mov	r0, r3
     4d8:	e28bd000 	add	sp, fp, #0
     4dc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     4e0:	e12fff1e 	bx	lr

000004e4 <memset>:
     4e4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     4e8:	e28db000 	add	fp, sp, #0
     4ec:	e24dd024 	sub	sp, sp, #36	@ 0x24
     4f0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     4f4:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     4f8:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     4fc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     500:	e50b3008 	str	r3, [fp, #-8]
     504:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     508:	e54b300d 	strb	r3, [fp, #-13]
     50c:	e55b200d 	ldrb	r2, [fp, #-13]
     510:	e1a03002 	mov	r3, r2
     514:	e1a03403 	lsl	r3, r3, #8
     518:	e0833002 	add	r3, r3, r2
     51c:	e1a03803 	lsl	r3, r3, #16
     520:	e1a02003 	mov	r2, r3
     524:	e55b300d 	ldrb	r3, [fp, #-13]
     528:	e1a03403 	lsl	r3, r3, #8
     52c:	e1822003 	orr	r2, r2, r3
     530:	e55b300d 	ldrb	r3, [fp, #-13]
     534:	e1823003 	orr	r3, r2, r3
     538:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     53c:	ea000008 	b	564 <memset+0x80>
     540:	e51b3008 	ldr	r3, [fp, #-8]
     544:	e55b200d 	ldrb	r2, [fp, #-13]
     548:	e5c32000 	strb	r2, [r3]
     54c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     550:	e2433001 	sub	r3, r3, #1
     554:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     558:	e51b3008 	ldr	r3, [fp, #-8]
     55c:	e2833001 	add	r3, r3, #1
     560:	e50b3008 	str	r3, [fp, #-8]
     564:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     568:	e3530000 	cmp	r3, #0
     56c:	0a000003 	beq	580 <memset+0x9c>
     570:	e51b3008 	ldr	r3, [fp, #-8]
     574:	e2033003 	and	r3, r3, #3
     578:	e3530000 	cmp	r3, #0
     57c:	1affffef 	bne	540 <memset+0x5c>
     580:	e51b3008 	ldr	r3, [fp, #-8]
     584:	e50b300c 	str	r3, [fp, #-12]
     588:	ea000008 	b	5b0 <memset+0xcc>
     58c:	e51b300c 	ldr	r3, [fp, #-12]
     590:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     594:	e5832000 	str	r2, [r3]
     598:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     59c:	e2433004 	sub	r3, r3, #4
     5a0:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     5a4:	e51b300c 	ldr	r3, [fp, #-12]
     5a8:	e2833004 	add	r3, r3, #4
     5ac:	e50b300c 	str	r3, [fp, #-12]
     5b0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     5b4:	e3530003 	cmp	r3, #3
     5b8:	8afffff3 	bhi	58c <memset+0xa8>
     5bc:	e51b300c 	ldr	r3, [fp, #-12]
     5c0:	e50b3008 	str	r3, [fp, #-8]
     5c4:	ea000008 	b	5ec <memset+0x108>
     5c8:	e51b3008 	ldr	r3, [fp, #-8]
     5cc:	e55b200d 	ldrb	r2, [fp, #-13]
     5d0:	e5c32000 	strb	r2, [r3]
     5d4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     5d8:	e2433001 	sub	r3, r3, #1
     5dc:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
     5e0:	e51b3008 	ldr	r3, [fp, #-8]
     5e4:	e2833001 	add	r3, r3, #1
     5e8:	e50b3008 	str	r3, [fp, #-8]
     5ec:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     5f0:	e3530000 	cmp	r3, #0
     5f4:	1afffff3 	bne	5c8 <memset+0xe4>
     5f8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     5fc:	e1a00003 	mov	r0, r3
     600:	e28bd000 	add	sp, fp, #0
     604:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     608:	e12fff1e 	bx	lr

0000060c <gets>:
     60c:	e92d4800 	push	{fp, lr}
     610:	e28db004 	add	fp, sp, #4
     614:	e24dd018 	sub	sp, sp, #24
     618:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     61c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     620:	e3a03000 	mov	r3, #0
     624:	e50b3008 	str	r3, [fp, #-8]
     628:	ea000016 	b	688 <gets+0x7c>
     62c:	e24b300d 	sub	r3, fp, #13
     630:	e3a02001 	mov	r2, #1
     634:	e1a01003 	mov	r1, r3
     638:	e3a00000 	mov	r0, #0
     63c:	eb0000e1 	bl	9c8 <read>
     640:	e50b000c 	str	r0, [fp, #-12]
     644:	e51b300c 	ldr	r3, [fp, #-12]
     648:	e3530000 	cmp	r3, #0
     64c:	da000013 	ble	6a0 <gets+0x94>
     650:	e51b3008 	ldr	r3, [fp, #-8]
     654:	e2832001 	add	r2, r3, #1
     658:	e50b2008 	str	r2, [fp, #-8]
     65c:	e1a02003 	mov	r2, r3
     660:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     664:	e0833002 	add	r3, r3, r2
     668:	e55b200d 	ldrb	r2, [fp, #-13]
     66c:	e5c32000 	strb	r2, [r3]
     670:	e55b300d 	ldrb	r3, [fp, #-13]
     674:	e353000a 	cmp	r3, #10
     678:	0a000009 	beq	6a4 <gets+0x98>
     67c:	e55b300d 	ldrb	r3, [fp, #-13]
     680:	e353000d 	cmp	r3, #13
     684:	0a000006 	beq	6a4 <gets+0x98>
     688:	e51b3008 	ldr	r3, [fp, #-8]
     68c:	e2833001 	add	r3, r3, #1
     690:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     694:	e1520003 	cmp	r2, r3
     698:	caffffe3 	bgt	62c <gets+0x20>
     69c:	ea000000 	b	6a4 <gets+0x98>
     6a0:	e1a00000 	nop			@ (mov r0, r0)
     6a4:	e51b3008 	ldr	r3, [fp, #-8]
     6a8:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     6ac:	e0823003 	add	r3, r2, r3
     6b0:	e3a02000 	mov	r2, #0
     6b4:	e5c32000 	strb	r2, [r3]
     6b8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     6bc:	e1a00003 	mov	r0, r3
     6c0:	e24bd004 	sub	sp, fp, #4
     6c4:	e8bd8800 	pop	{fp, pc}

000006c8 <stat>:
     6c8:	e92d4800 	push	{fp, lr}
     6cc:	e28db004 	add	fp, sp, #4
     6d0:	e24dd010 	sub	sp, sp, #16
     6d4:	e50b0010 	str	r0, [fp, #-16]
     6d8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     6dc:	e3a01000 	mov	r1, #0
     6e0:	e51b0010 	ldr	r0, [fp, #-16]
     6e4:	eb0000e4 	bl	a7c <open>
     6e8:	e50b0008 	str	r0, [fp, #-8]
     6ec:	e51b3008 	ldr	r3, [fp, #-8]
     6f0:	e3530000 	cmp	r3, #0
     6f4:	aa000001 	bge	700 <stat+0x38>
     6f8:	e3e03000 	mvn	r3, #0
     6fc:	ea000006 	b	71c <stat+0x54>
     700:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     704:	e51b0008 	ldr	r0, [fp, #-8]
     708:	eb0000f6 	bl	ae8 <fstat>
     70c:	e50b000c 	str	r0, [fp, #-12]
     710:	e51b0008 	ldr	r0, [fp, #-8]
     714:	eb0000bd 	bl	a10 <close>
     718:	e51b300c 	ldr	r3, [fp, #-12]
     71c:	e1a00003 	mov	r0, r3
     720:	e24bd004 	sub	sp, fp, #4
     724:	e8bd8800 	pop	{fp, pc}

00000728 <atoi>:
     728:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     72c:	e28db000 	add	fp, sp, #0
     730:	e24dd014 	sub	sp, sp, #20
     734:	e50b0010 	str	r0, [fp, #-16]
     738:	e3a03000 	mov	r3, #0
     73c:	e50b3008 	str	r3, [fp, #-8]
     740:	ea00000c 	b	778 <atoi+0x50>
     744:	e51b2008 	ldr	r2, [fp, #-8]
     748:	e1a03002 	mov	r3, r2
     74c:	e1a03103 	lsl	r3, r3, #2
     750:	e0833002 	add	r3, r3, r2
     754:	e1a03083 	lsl	r3, r3, #1
     758:	e1a01003 	mov	r1, r3
     75c:	e51b3010 	ldr	r3, [fp, #-16]
     760:	e2832001 	add	r2, r3, #1
     764:	e50b2010 	str	r2, [fp, #-16]
     768:	e5d33000 	ldrb	r3, [r3]
     76c:	e0813003 	add	r3, r1, r3
     770:	e2433030 	sub	r3, r3, #48	@ 0x30
     774:	e50b3008 	str	r3, [fp, #-8]
     778:	e51b3010 	ldr	r3, [fp, #-16]
     77c:	e5d33000 	ldrb	r3, [r3]
     780:	e353002f 	cmp	r3, #47	@ 0x2f
     784:	9a000003 	bls	798 <atoi+0x70>
     788:	e51b3010 	ldr	r3, [fp, #-16]
     78c:	e5d33000 	ldrb	r3, [r3]
     790:	e3530039 	cmp	r3, #57	@ 0x39
     794:	9affffea 	bls	744 <atoi+0x1c>
     798:	e51b3008 	ldr	r3, [fp, #-8]
     79c:	e1a00003 	mov	r0, r3
     7a0:	e28bd000 	add	sp, fp, #0
     7a4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     7a8:	e12fff1e 	bx	lr

000007ac <memmove>:
     7ac:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     7b0:	e28db000 	add	fp, sp, #0
     7b4:	e24dd01c 	sub	sp, sp, #28
     7b8:	e50b0010 	str	r0, [fp, #-16]
     7bc:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     7c0:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     7c4:	e51b3010 	ldr	r3, [fp, #-16]
     7c8:	e50b3008 	str	r3, [fp, #-8]
     7cc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     7d0:	e50b300c 	str	r3, [fp, #-12]
     7d4:	ea000007 	b	7f8 <memmove+0x4c>
     7d8:	e51b200c 	ldr	r2, [fp, #-12]
     7dc:	e2823001 	add	r3, r2, #1
     7e0:	e50b300c 	str	r3, [fp, #-12]
     7e4:	e51b3008 	ldr	r3, [fp, #-8]
     7e8:	e2831001 	add	r1, r3, #1
     7ec:	e50b1008 	str	r1, [fp, #-8]
     7f0:	e5d22000 	ldrb	r2, [r2]
     7f4:	e5c32000 	strb	r2, [r3]
     7f8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     7fc:	e2432001 	sub	r2, r3, #1
     800:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     804:	e3530000 	cmp	r3, #0
     808:	cafffff2 	bgt	7d8 <memmove+0x2c>
     80c:	e51b3010 	ldr	r3, [fp, #-16]
     810:	e1a00003 	mov	r0, r3
     814:	e28bd000 	add	sp, fp, #0
     818:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     81c:	e12fff1e 	bx	lr

00000820 <strncmp>:
     820:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     824:	e28db000 	add	fp, sp, #0
     828:	e24dd014 	sub	sp, sp, #20
     82c:	e50b0008 	str	r0, [fp, #-8]
     830:	e50b100c 	str	r1, [fp, #-12]
     834:	e50b2010 	str	r2, [fp, #-16]
     838:	ea000008 	b	860 <strncmp+0x40>
     83c:	e51b3010 	ldr	r3, [fp, #-16]
     840:	e2433001 	sub	r3, r3, #1
     844:	e50b3010 	str	r3, [fp, #-16]
     848:	e51b3008 	ldr	r3, [fp, #-8]
     84c:	e2833001 	add	r3, r3, #1
     850:	e50b3008 	str	r3, [fp, #-8]
     854:	e51b300c 	ldr	r3, [fp, #-12]
     858:	e2833001 	add	r3, r3, #1
     85c:	e50b300c 	str	r3, [fp, #-12]
     860:	e51b3010 	ldr	r3, [fp, #-16]
     864:	e3530000 	cmp	r3, #0
     868:	0a000009 	beq	894 <strncmp+0x74>
     86c:	e51b3008 	ldr	r3, [fp, #-8]
     870:	e5d33000 	ldrb	r3, [r3]
     874:	e3530000 	cmp	r3, #0
     878:	0a000005 	beq	894 <strncmp+0x74>
     87c:	e51b3008 	ldr	r3, [fp, #-8]
     880:	e5d32000 	ldrb	r2, [r3]
     884:	e51b300c 	ldr	r3, [fp, #-12]
     888:	e5d33000 	ldrb	r3, [r3]
     88c:	e1520003 	cmp	r2, r3
     890:	0affffe9 	beq	83c <strncmp+0x1c>
     894:	e51b3010 	ldr	r3, [fp, #-16]
     898:	e3530000 	cmp	r3, #0
     89c:	1a000001 	bne	8a8 <strncmp+0x88>
     8a0:	e3a03000 	mov	r3, #0
     8a4:	ea000005 	b	8c0 <strncmp+0xa0>
     8a8:	e51b3008 	ldr	r3, [fp, #-8]
     8ac:	e5d33000 	ldrb	r3, [r3]
     8b0:	e1a02003 	mov	r2, r3
     8b4:	e51b300c 	ldr	r3, [fp, #-12]
     8b8:	e5d33000 	ldrb	r3, [r3]
     8bc:	e0423003 	sub	r3, r2, r3
     8c0:	e1a00003 	mov	r0, r3
     8c4:	e28bd000 	add	sp, fp, #0
     8c8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     8cc:	e12fff1e 	bx	lr

000008d0 <strchr>:
     8d0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
     8d4:	e28db000 	add	fp, sp, #0
     8d8:	e24dd00c 	sub	sp, sp, #12
     8dc:	e50b0008 	str	r0, [fp, #-8]
     8e0:	e1a03001 	mov	r3, r1
     8e4:	e54b3009 	strb	r3, [fp, #-9]
     8e8:	ea000009 	b	914 <strchr+0x44>
     8ec:	e51b3008 	ldr	r3, [fp, #-8]
     8f0:	e5d33000 	ldrb	r3, [r3]
     8f4:	e55b2009 	ldrb	r2, [fp, #-9]
     8f8:	e1520003 	cmp	r2, r3
     8fc:	1a000001 	bne	908 <strchr+0x38>
     900:	e51b3008 	ldr	r3, [fp, #-8]
     904:	ea000007 	b	928 <strchr+0x58>
     908:	e51b3008 	ldr	r3, [fp, #-8]
     90c:	e2833001 	add	r3, r3, #1
     910:	e50b3008 	str	r3, [fp, #-8]
     914:	e51b3008 	ldr	r3, [fp, #-8]
     918:	e5d33000 	ldrb	r3, [r3]
     91c:	e3530000 	cmp	r3, #0
     920:	1afffff1 	bne	8ec <strchr+0x1c>
     924:	e3a03000 	mov	r3, #0
     928:	e1a00003 	mov	r0, r3
     92c:	e28bd000 	add	sp, fp, #0
     930:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
     934:	e12fff1e 	bx	lr

00000938 <fork>:
     938:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     93c:	e1a04003 	mov	r4, r3
     940:	e1a03002 	mov	r3, r2
     944:	e1a02001 	mov	r2, r1
     948:	e1a01000 	mov	r1, r0
     94c:	e3a00001 	mov	r0, #1
     950:	ef000000 	svc	0x00000000
     954:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     958:	e12fff1e 	bx	lr

0000095c <exit>:
     95c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     960:	e1a04003 	mov	r4, r3
     964:	e1a03002 	mov	r3, r2
     968:	e1a02001 	mov	r2, r1
     96c:	e1a01000 	mov	r1, r0
     970:	e3a00002 	mov	r0, #2
     974:	ef000000 	svc	0x00000000
     978:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     97c:	e12fff1e 	bx	lr

00000980 <wait>:
     980:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     984:	e1a04003 	mov	r4, r3
     988:	e1a03002 	mov	r3, r2
     98c:	e1a02001 	mov	r2, r1
     990:	e1a01000 	mov	r1, r0
     994:	e3a00003 	mov	r0, #3
     998:	ef000000 	svc	0x00000000
     99c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9a0:	e12fff1e 	bx	lr

000009a4 <pipe>:
     9a4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9a8:	e1a04003 	mov	r4, r3
     9ac:	e1a03002 	mov	r3, r2
     9b0:	e1a02001 	mov	r2, r1
     9b4:	e1a01000 	mov	r1, r0
     9b8:	e3a00004 	mov	r0, #4
     9bc:	ef000000 	svc	0x00000000
     9c0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9c4:	e12fff1e 	bx	lr

000009c8 <read>:
     9c8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9cc:	e1a04003 	mov	r4, r3
     9d0:	e1a03002 	mov	r3, r2
     9d4:	e1a02001 	mov	r2, r1
     9d8:	e1a01000 	mov	r1, r0
     9dc:	e3a00005 	mov	r0, #5
     9e0:	ef000000 	svc	0x00000000
     9e4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     9e8:	e12fff1e 	bx	lr

000009ec <write>:
     9ec:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     9f0:	e1a04003 	mov	r4, r3
     9f4:	e1a03002 	mov	r3, r2
     9f8:	e1a02001 	mov	r2, r1
     9fc:	e1a01000 	mov	r1, r0
     a00:	e3a00010 	mov	r0, #16
     a04:	ef000000 	svc	0x00000000
     a08:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a0c:	e12fff1e 	bx	lr

00000a10 <close>:
     a10:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a14:	e1a04003 	mov	r4, r3
     a18:	e1a03002 	mov	r3, r2
     a1c:	e1a02001 	mov	r2, r1
     a20:	e1a01000 	mov	r1, r0
     a24:	e3a00015 	mov	r0, #21
     a28:	ef000000 	svc	0x00000000
     a2c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a30:	e12fff1e 	bx	lr

00000a34 <kill>:
     a34:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a38:	e1a04003 	mov	r4, r3
     a3c:	e1a03002 	mov	r3, r2
     a40:	e1a02001 	mov	r2, r1
     a44:	e1a01000 	mov	r1, r0
     a48:	e3a00006 	mov	r0, #6
     a4c:	ef000000 	svc	0x00000000
     a50:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a54:	e12fff1e 	bx	lr

00000a58 <exec>:
     a58:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a5c:	e1a04003 	mov	r4, r3
     a60:	e1a03002 	mov	r3, r2
     a64:	e1a02001 	mov	r2, r1
     a68:	e1a01000 	mov	r1, r0
     a6c:	e3a00007 	mov	r0, #7
     a70:	ef000000 	svc	0x00000000
     a74:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a78:	e12fff1e 	bx	lr

00000a7c <open>:
     a7c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     a80:	e1a04003 	mov	r4, r3
     a84:	e1a03002 	mov	r3, r2
     a88:	e1a02001 	mov	r2, r1
     a8c:	e1a01000 	mov	r1, r0
     a90:	e3a0000f 	mov	r0, #15
     a94:	ef000000 	svc	0x00000000
     a98:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     a9c:	e12fff1e 	bx	lr

00000aa0 <mknod>:
     aa0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     aa4:	e1a04003 	mov	r4, r3
     aa8:	e1a03002 	mov	r3, r2
     aac:	e1a02001 	mov	r2, r1
     ab0:	e1a01000 	mov	r1, r0
     ab4:	e3a00011 	mov	r0, #17
     ab8:	ef000000 	svc	0x00000000
     abc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ac0:	e12fff1e 	bx	lr

00000ac4 <unlink>:
     ac4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ac8:	e1a04003 	mov	r4, r3
     acc:	e1a03002 	mov	r3, r2
     ad0:	e1a02001 	mov	r2, r1
     ad4:	e1a01000 	mov	r1, r0
     ad8:	e3a00012 	mov	r0, #18
     adc:	ef000000 	svc	0x00000000
     ae0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     ae4:	e12fff1e 	bx	lr

00000ae8 <fstat>:
     ae8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     aec:	e1a04003 	mov	r4, r3
     af0:	e1a03002 	mov	r3, r2
     af4:	e1a02001 	mov	r2, r1
     af8:	e1a01000 	mov	r1, r0
     afc:	e3a00008 	mov	r0, #8
     b00:	ef000000 	svc	0x00000000
     b04:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b08:	e12fff1e 	bx	lr

00000b0c <link>:
     b0c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b10:	e1a04003 	mov	r4, r3
     b14:	e1a03002 	mov	r3, r2
     b18:	e1a02001 	mov	r2, r1
     b1c:	e1a01000 	mov	r1, r0
     b20:	e3a00013 	mov	r0, #19
     b24:	ef000000 	svc	0x00000000
     b28:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b2c:	e12fff1e 	bx	lr

00000b30 <mkdir>:
     b30:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b34:	e1a04003 	mov	r4, r3
     b38:	e1a03002 	mov	r3, r2
     b3c:	e1a02001 	mov	r2, r1
     b40:	e1a01000 	mov	r1, r0
     b44:	e3a00014 	mov	r0, #20
     b48:	ef000000 	svc	0x00000000
     b4c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b50:	e12fff1e 	bx	lr

00000b54 <chdir>:
     b54:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b58:	e1a04003 	mov	r4, r3
     b5c:	e1a03002 	mov	r3, r2
     b60:	e1a02001 	mov	r2, r1
     b64:	e1a01000 	mov	r1, r0
     b68:	e3a00009 	mov	r0, #9
     b6c:	ef000000 	svc	0x00000000
     b70:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b74:	e12fff1e 	bx	lr

00000b78 <dup>:
     b78:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     b7c:	e1a04003 	mov	r4, r3
     b80:	e1a03002 	mov	r3, r2
     b84:	e1a02001 	mov	r2, r1
     b88:	e1a01000 	mov	r1, r0
     b8c:	e3a0000a 	mov	r0, #10
     b90:	ef000000 	svc	0x00000000
     b94:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     b98:	e12fff1e 	bx	lr

00000b9c <getpid>:
     b9c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     ba0:	e1a04003 	mov	r4, r3
     ba4:	e1a03002 	mov	r3, r2
     ba8:	e1a02001 	mov	r2, r1
     bac:	e1a01000 	mov	r1, r0
     bb0:	e3a0000b 	mov	r0, #11
     bb4:	ef000000 	svc	0x00000000
     bb8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     bbc:	e12fff1e 	bx	lr

00000bc0 <sbrk>:
     bc0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     bc4:	e1a04003 	mov	r4, r3
     bc8:	e1a03002 	mov	r3, r2
     bcc:	e1a02001 	mov	r2, r1
     bd0:	e1a01000 	mov	r1, r0
     bd4:	e3a0000c 	mov	r0, #12
     bd8:	ef000000 	svc	0x00000000
     bdc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     be0:	e12fff1e 	bx	lr

00000be4 <sleep>:
     be4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     be8:	e1a04003 	mov	r4, r3
     bec:	e1a03002 	mov	r3, r2
     bf0:	e1a02001 	mov	r2, r1
     bf4:	e1a01000 	mov	r1, r0
     bf8:	e3a0000d 	mov	r0, #13
     bfc:	ef000000 	svc	0x00000000
     c00:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     c04:	e12fff1e 	bx	lr

00000c08 <uptime>:
     c08:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     c0c:	e1a04003 	mov	r4, r3
     c10:	e1a03002 	mov	r3, r2
     c14:	e1a02001 	mov	r2, r1
     c18:	e1a01000 	mov	r1, r0
     c1c:	e3a0000e 	mov	r0, #14
     c20:	ef000000 	svc	0x00000000
     c24:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     c28:	e12fff1e 	bx	lr

00000c2c <getprocinfo>:
     c2c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     c30:	e1a04003 	mov	r4, r3
     c34:	e1a03002 	mov	r3, r2
     c38:	e1a02001 	mov	r2, r1
     c3c:	e1a01000 	mov	r1, r0
     c40:	e3a00019 	mov	r0, #25
     c44:	ef000000 	svc	0x00000000
     c48:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     c4c:	e12fff1e 	bx	lr

00000c50 <settickets>:
     c50:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     c54:	e1a04003 	mov	r4, r3
     c58:	e1a03002 	mov	r3, r2
     c5c:	e1a02001 	mov	r2, r1
     c60:	e1a01000 	mov	r1, r0
     c64:	e3a00017 	mov	r0, #23
     c68:	ef000000 	svc	0x00000000
     c6c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     c70:	e12fff1e 	bx	lr

00000c74 <getpinfo>:
     c74:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     c78:	e1a04003 	mov	r4, r3
     c7c:	e1a03002 	mov	r3, r2
     c80:	e1a02001 	mov	r2, r1
     c84:	e1a01000 	mov	r1, r0
     c88:	e3a00016 	mov	r0, #22
     c8c:	ef000000 	svc	0x00000000
     c90:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     c94:	e12fff1e 	bx	lr

00000c98 <srand>:
     c98:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
     c9c:	e1a04003 	mov	r4, r3
     ca0:	e1a03002 	mov	r3, r2
     ca4:	e1a02001 	mov	r2, r1
     ca8:	e1a01000 	mov	r1, r0
     cac:	e3a00018 	mov	r0, #24
     cb0:	ef000000 	svc	0x00000000
     cb4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
     cb8:	e12fff1e 	bx	lr

00000cbc <putc>:
     cbc:	e92d4800 	push	{fp, lr}
     cc0:	e28db004 	add	fp, sp, #4
     cc4:	e24dd008 	sub	sp, sp, #8
     cc8:	e50b0008 	str	r0, [fp, #-8]
     ccc:	e1a03001 	mov	r3, r1
     cd0:	e54b3009 	strb	r3, [fp, #-9]
     cd4:	e24b3009 	sub	r3, fp, #9
     cd8:	e3a02001 	mov	r2, #1
     cdc:	e1a01003 	mov	r1, r3
     ce0:	e51b0008 	ldr	r0, [fp, #-8]
     ce4:	ebffff40 	bl	9ec <write>
     ce8:	e1a00000 	nop			@ (mov r0, r0)
     cec:	e24bd004 	sub	sp, fp, #4
     cf0:	e8bd8800 	pop	{fp, pc}

00000cf4 <printint>:
     cf4:	e92d4800 	push	{fp, lr}
     cf8:	e28db004 	add	fp, sp, #4
     cfc:	e24dd030 	sub	sp, sp, #48	@ 0x30
     d00:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
     d04:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
     d08:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
     d0c:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
     d10:	e3a03000 	mov	r3, #0
     d14:	e50b300c 	str	r3, [fp, #-12]
     d18:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
     d1c:	e3530000 	cmp	r3, #0
     d20:	0a000008 	beq	d48 <printint+0x54>
     d24:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     d28:	e3530000 	cmp	r3, #0
     d2c:	aa000005 	bge	d48 <printint+0x54>
     d30:	e3a03001 	mov	r3, #1
     d34:	e50b300c 	str	r3, [fp, #-12]
     d38:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     d3c:	e2633000 	rsb	r3, r3, #0
     d40:	e50b3010 	str	r3, [fp, #-16]
     d44:	ea000001 	b	d50 <printint+0x5c>
     d48:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
     d4c:	e50b3010 	str	r3, [fp, #-16]
     d50:	e3a03000 	mov	r3, #0
     d54:	e50b3008 	str	r3, [fp, #-8]
     d58:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
     d5c:	e51b3010 	ldr	r3, [fp, #-16]
     d60:	e1a01002 	mov	r1, r2
     d64:	e1a00003 	mov	r0, r3
     d68:	eb0001d5 	bl	14c4 <__aeabi_uidivmod>
     d6c:	e1a03001 	mov	r3, r1
     d70:	e1a01003 	mov	r1, r3
     d74:	e51b3008 	ldr	r3, [fp, #-8]
     d78:	e2832001 	add	r2, r3, #1
     d7c:	e50b2008 	str	r2, [fp, #-8]
     d80:	e59f20a0 	ldr	r2, [pc, #160]	@ e28 <printint+0x134>
     d84:	e7d22001 	ldrb	r2, [r2, r1]
     d88:	e2433004 	sub	r3, r3, #4
     d8c:	e083300b 	add	r3, r3, fp
     d90:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     d94:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
     d98:	e1a01003 	mov	r1, r3
     d9c:	e51b0010 	ldr	r0, [fp, #-16]
     da0:	eb00018a 	bl	13d0 <__udivsi3>
     da4:	e1a03000 	mov	r3, r0
     da8:	e50b3010 	str	r3, [fp, #-16]
     dac:	e51b3010 	ldr	r3, [fp, #-16]
     db0:	e3530000 	cmp	r3, #0
     db4:	1affffe7 	bne	d58 <printint+0x64>
     db8:	e51b300c 	ldr	r3, [fp, #-12]
     dbc:	e3530000 	cmp	r3, #0
     dc0:	0a00000e 	beq	e00 <printint+0x10c>
     dc4:	e51b3008 	ldr	r3, [fp, #-8]
     dc8:	e2832001 	add	r2, r3, #1
     dcc:	e50b2008 	str	r2, [fp, #-8]
     dd0:	e2433004 	sub	r3, r3, #4
     dd4:	e083300b 	add	r3, r3, fp
     dd8:	e3a0202d 	mov	r2, #45	@ 0x2d
     ddc:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
     de0:	ea000006 	b	e00 <printint+0x10c>
     de4:	e24b2020 	sub	r2, fp, #32
     de8:	e51b3008 	ldr	r3, [fp, #-8]
     dec:	e0823003 	add	r3, r2, r3
     df0:	e5d33000 	ldrb	r3, [r3]
     df4:	e1a01003 	mov	r1, r3
     df8:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
     dfc:	ebffffae 	bl	cbc <putc>
     e00:	e51b3008 	ldr	r3, [fp, #-8]
     e04:	e2433001 	sub	r3, r3, #1
     e08:	e50b3008 	str	r3, [fp, #-8]
     e0c:	e51b3008 	ldr	r3, [fp, #-8]
     e10:	e3530000 	cmp	r3, #0
     e14:	aafffff2 	bge	de4 <printint+0xf0>
     e18:	e1a00000 	nop			@ (mov r0, r0)
     e1c:	e1a00000 	nop			@ (mov r0, r0)
     e20:	e24bd004 	sub	sp, fp, #4
     e24:	e8bd8800 	pop	{fp, pc}
     e28:	00001540 	.word	0x00001540

00000e2c <printf>:
     e2c:	e92d000e 	push	{r1, r2, r3}
     e30:	e92d4800 	push	{fp, lr}
     e34:	e28db004 	add	fp, sp, #4
     e38:	e24dd024 	sub	sp, sp, #36	@ 0x24
     e3c:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
     e40:	e3a03000 	mov	r3, #0
     e44:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     e48:	e28b3008 	add	r3, fp, #8
     e4c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     e50:	e3a03000 	mov	r3, #0
     e54:	e50b3010 	str	r3, [fp, #-16]
     e58:	ea000074 	b	1030 <printf+0x204>
     e5c:	e59b2004 	ldr	r2, [fp, #4]
     e60:	e51b3010 	ldr	r3, [fp, #-16]
     e64:	e0823003 	add	r3, r2, r3
     e68:	e5d33000 	ldrb	r3, [r3]
     e6c:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     e70:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     e74:	e3530000 	cmp	r3, #0
     e78:	1a00000b 	bne	eac <printf+0x80>
     e7c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e80:	e3530025 	cmp	r3, #37	@ 0x25
     e84:	1a000002 	bne	e94 <printf+0x68>
     e88:	e3a03025 	mov	r3, #37	@ 0x25
     e8c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     e90:	ea000063 	b	1024 <printf+0x1f8>
     e94:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     e98:	e6ef3073 	uxtb	r3, r3
     e9c:	e1a01003 	mov	r1, r3
     ea0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ea4:	ebffff84 	bl	cbc <putc>
     ea8:	ea00005d 	b	1024 <printf+0x1f8>
     eac:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     eb0:	e3530025 	cmp	r3, #37	@ 0x25
     eb4:	1a00005a 	bne	1024 <printf+0x1f8>
     eb8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ebc:	e3530064 	cmp	r3, #100	@ 0x64
     ec0:	1a00000a 	bne	ef0 <printf+0xc4>
     ec4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ec8:	e5933000 	ldr	r3, [r3]
     ecc:	e1a01003 	mov	r1, r3
     ed0:	e3a03001 	mov	r3, #1
     ed4:	e3a0200a 	mov	r2, #10
     ed8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     edc:	ebffff84 	bl	cf4 <printint>
     ee0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ee4:	e2833004 	add	r3, r3, #4
     ee8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     eec:	ea00004a 	b	101c <printf+0x1f0>
     ef0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ef4:	e3530078 	cmp	r3, #120	@ 0x78
     ef8:	0a000002 	beq	f08 <printf+0xdc>
     efc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f00:	e3530070 	cmp	r3, #112	@ 0x70
     f04:	1a00000a 	bne	f34 <printf+0x108>
     f08:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f0c:	e5933000 	ldr	r3, [r3]
     f10:	e1a01003 	mov	r1, r3
     f14:	e3a03000 	mov	r3, #0
     f18:	e3a02010 	mov	r2, #16
     f1c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     f20:	ebffff73 	bl	cf4 <printint>
     f24:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f28:	e2833004 	add	r3, r3, #4
     f2c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     f30:	ea000039 	b	101c <printf+0x1f0>
     f34:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f38:	e3530073 	cmp	r3, #115	@ 0x73
     f3c:	1a000018 	bne	fa4 <printf+0x178>
     f40:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f44:	e5933000 	ldr	r3, [r3]
     f48:	e50b300c 	str	r3, [fp, #-12]
     f4c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f50:	e2833004 	add	r3, r3, #4
     f54:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     f58:	e51b300c 	ldr	r3, [fp, #-12]
     f5c:	e3530000 	cmp	r3, #0
     f60:	1a00000a 	bne	f90 <printf+0x164>
     f64:	e59f30f4 	ldr	r3, [pc, #244]	@ 1060 <printf+0x234>
     f68:	e50b300c 	str	r3, [fp, #-12]
     f6c:	ea000007 	b	f90 <printf+0x164>
     f70:	e51b300c 	ldr	r3, [fp, #-12]
     f74:	e5d33000 	ldrb	r3, [r3]
     f78:	e1a01003 	mov	r1, r3
     f7c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     f80:	ebffff4d 	bl	cbc <putc>
     f84:	e51b300c 	ldr	r3, [fp, #-12]
     f88:	e2833001 	add	r3, r3, #1
     f8c:	e50b300c 	str	r3, [fp, #-12]
     f90:	e51b300c 	ldr	r3, [fp, #-12]
     f94:	e5d33000 	ldrb	r3, [r3]
     f98:	e3530000 	cmp	r3, #0
     f9c:	1afffff3 	bne	f70 <printf+0x144>
     fa0:	ea00001d 	b	101c <printf+0x1f0>
     fa4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     fa8:	e3530063 	cmp	r3, #99	@ 0x63
     fac:	1a000009 	bne	fd8 <printf+0x1ac>
     fb0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     fb4:	e5933000 	ldr	r3, [r3]
     fb8:	e6ef3073 	uxtb	r3, r3
     fbc:	e1a01003 	mov	r1, r3
     fc0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     fc4:	ebffff3c 	bl	cbc <putc>
     fc8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     fcc:	e2833004 	add	r3, r3, #4
     fd0:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     fd4:	ea000010 	b	101c <printf+0x1f0>
     fd8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     fdc:	e3530025 	cmp	r3, #37	@ 0x25
     fe0:	1a000005 	bne	ffc <printf+0x1d0>
     fe4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     fe8:	e6ef3073 	uxtb	r3, r3
     fec:	e1a01003 	mov	r1, r3
     ff0:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
     ff4:	ebffff30 	bl	cbc <putc>
     ff8:	ea000007 	b	101c <printf+0x1f0>
     ffc:	e3a01025 	mov	r1, #37	@ 0x25
    1000:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    1004:	ebffff2c 	bl	cbc <putc>
    1008:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    100c:	e6ef3073 	uxtb	r3, r3
    1010:	e1a01003 	mov	r1, r3
    1014:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    1018:	ebffff27 	bl	cbc <putc>
    101c:	e3a03000 	mov	r3, #0
    1020:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    1024:	e51b3010 	ldr	r3, [fp, #-16]
    1028:	e2833001 	add	r3, r3, #1
    102c:	e50b3010 	str	r3, [fp, #-16]
    1030:	e59b2004 	ldr	r2, [fp, #4]
    1034:	e51b3010 	ldr	r3, [fp, #-16]
    1038:	e0823003 	add	r3, r2, r3
    103c:	e5d33000 	ldrb	r3, [r3]
    1040:	e3530000 	cmp	r3, #0
    1044:	1affff84 	bne	e5c <printf+0x30>
    1048:	e1a00000 	nop			@ (mov r0, r0)
    104c:	e1a00000 	nop			@ (mov r0, r0)
    1050:	e24bd004 	sub	sp, fp, #4
    1054:	e8bd4800 	pop	{fp, lr}
    1058:	e28dd00c 	add	sp, sp, #12
    105c:	e12fff1e 	bx	lr
    1060:	00001538 	.word	0x00001538

00001064 <free>:
    1064:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1068:	e28db000 	add	fp, sp, #0
    106c:	e24dd014 	sub	sp, sp, #20
    1070:	e50b0010 	str	r0, [fp, #-16]
    1074:	e51b3010 	ldr	r3, [fp, #-16]
    1078:	e2433008 	sub	r3, r3, #8
    107c:	e50b300c 	str	r3, [fp, #-12]
    1080:	e59f3154 	ldr	r3, [pc, #340]	@ 11dc <free+0x178>
    1084:	e5933000 	ldr	r3, [r3]
    1088:	e50b3008 	str	r3, [fp, #-8]
    108c:	ea000010 	b	10d4 <free+0x70>
    1090:	e51b3008 	ldr	r3, [fp, #-8]
    1094:	e5933000 	ldr	r3, [r3]
    1098:	e51b2008 	ldr	r2, [fp, #-8]
    109c:	e1520003 	cmp	r2, r3
    10a0:	3a000008 	bcc	10c8 <free+0x64>
    10a4:	e51b200c 	ldr	r2, [fp, #-12]
    10a8:	e51b3008 	ldr	r3, [fp, #-8]
    10ac:	e1520003 	cmp	r2, r3
    10b0:	8a000010 	bhi	10f8 <free+0x94>
    10b4:	e51b3008 	ldr	r3, [fp, #-8]
    10b8:	e5933000 	ldr	r3, [r3]
    10bc:	e51b200c 	ldr	r2, [fp, #-12]
    10c0:	e1520003 	cmp	r2, r3
    10c4:	3a00000b 	bcc	10f8 <free+0x94>
    10c8:	e51b3008 	ldr	r3, [fp, #-8]
    10cc:	e5933000 	ldr	r3, [r3]
    10d0:	e50b3008 	str	r3, [fp, #-8]
    10d4:	e51b200c 	ldr	r2, [fp, #-12]
    10d8:	e51b3008 	ldr	r3, [fp, #-8]
    10dc:	e1520003 	cmp	r2, r3
    10e0:	9affffea 	bls	1090 <free+0x2c>
    10e4:	e51b3008 	ldr	r3, [fp, #-8]
    10e8:	e5933000 	ldr	r3, [r3]
    10ec:	e51b200c 	ldr	r2, [fp, #-12]
    10f0:	e1520003 	cmp	r2, r3
    10f4:	2affffe5 	bcs	1090 <free+0x2c>
    10f8:	e51b300c 	ldr	r3, [fp, #-12]
    10fc:	e5933004 	ldr	r3, [r3, #4]
    1100:	e1a03183 	lsl	r3, r3, #3
    1104:	e51b200c 	ldr	r2, [fp, #-12]
    1108:	e0822003 	add	r2, r2, r3
    110c:	e51b3008 	ldr	r3, [fp, #-8]
    1110:	e5933000 	ldr	r3, [r3]
    1114:	e1520003 	cmp	r2, r3
    1118:	1a00000d 	bne	1154 <free+0xf0>
    111c:	e51b300c 	ldr	r3, [fp, #-12]
    1120:	e5932004 	ldr	r2, [r3, #4]
    1124:	e51b3008 	ldr	r3, [fp, #-8]
    1128:	e5933000 	ldr	r3, [r3]
    112c:	e5933004 	ldr	r3, [r3, #4]
    1130:	e0822003 	add	r2, r2, r3
    1134:	e51b300c 	ldr	r3, [fp, #-12]
    1138:	e5832004 	str	r2, [r3, #4]
    113c:	e51b3008 	ldr	r3, [fp, #-8]
    1140:	e5933000 	ldr	r3, [r3]
    1144:	e5932000 	ldr	r2, [r3]
    1148:	e51b300c 	ldr	r3, [fp, #-12]
    114c:	e5832000 	str	r2, [r3]
    1150:	ea000003 	b	1164 <free+0x100>
    1154:	e51b3008 	ldr	r3, [fp, #-8]
    1158:	e5932000 	ldr	r2, [r3]
    115c:	e51b300c 	ldr	r3, [fp, #-12]
    1160:	e5832000 	str	r2, [r3]
    1164:	e51b3008 	ldr	r3, [fp, #-8]
    1168:	e5933004 	ldr	r3, [r3, #4]
    116c:	e1a03183 	lsl	r3, r3, #3
    1170:	e51b2008 	ldr	r2, [fp, #-8]
    1174:	e0823003 	add	r3, r2, r3
    1178:	e51b200c 	ldr	r2, [fp, #-12]
    117c:	e1520003 	cmp	r2, r3
    1180:	1a00000b 	bne	11b4 <free+0x150>
    1184:	e51b3008 	ldr	r3, [fp, #-8]
    1188:	e5932004 	ldr	r2, [r3, #4]
    118c:	e51b300c 	ldr	r3, [fp, #-12]
    1190:	e5933004 	ldr	r3, [r3, #4]
    1194:	e0822003 	add	r2, r2, r3
    1198:	e51b3008 	ldr	r3, [fp, #-8]
    119c:	e5832004 	str	r2, [r3, #4]
    11a0:	e51b300c 	ldr	r3, [fp, #-12]
    11a4:	e5932000 	ldr	r2, [r3]
    11a8:	e51b3008 	ldr	r3, [fp, #-8]
    11ac:	e5832000 	str	r2, [r3]
    11b0:	ea000002 	b	11c0 <free+0x15c>
    11b4:	e51b3008 	ldr	r3, [fp, #-8]
    11b8:	e51b200c 	ldr	r2, [fp, #-12]
    11bc:	e5832000 	str	r2, [r3]
    11c0:	e59f2014 	ldr	r2, [pc, #20]	@ 11dc <free+0x178>
    11c4:	e51b3008 	ldr	r3, [fp, #-8]
    11c8:	e5823000 	str	r3, [r2]
    11cc:	e1a00000 	nop			@ (mov r0, r0)
    11d0:	e28bd000 	add	sp, fp, #0
    11d4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    11d8:	e12fff1e 	bx	lr
    11dc:	0000156c 	.word	0x0000156c

000011e0 <morecore>:
    11e0:	e92d4800 	push	{fp, lr}
    11e4:	e28db004 	add	fp, sp, #4
    11e8:	e24dd010 	sub	sp, sp, #16
    11ec:	e50b0010 	str	r0, [fp, #-16]
    11f0:	e51b3010 	ldr	r3, [fp, #-16]
    11f4:	e3530a01 	cmp	r3, #4096	@ 0x1000
    11f8:	2a000001 	bcs	1204 <morecore+0x24>
    11fc:	e3a03a01 	mov	r3, #4096	@ 0x1000
    1200:	e50b3010 	str	r3, [fp, #-16]
    1204:	e51b3010 	ldr	r3, [fp, #-16]
    1208:	e1a03183 	lsl	r3, r3, #3
    120c:	e1a00003 	mov	r0, r3
    1210:	ebfffe6a 	bl	bc0 <sbrk>
    1214:	e50b0008 	str	r0, [fp, #-8]
    1218:	e51b3008 	ldr	r3, [fp, #-8]
    121c:	e3730001 	cmn	r3, #1
    1220:	1a000001 	bne	122c <morecore+0x4c>
    1224:	e3a03000 	mov	r3, #0
    1228:	ea00000a 	b	1258 <morecore+0x78>
    122c:	e51b3008 	ldr	r3, [fp, #-8]
    1230:	e50b300c 	str	r3, [fp, #-12]
    1234:	e51b300c 	ldr	r3, [fp, #-12]
    1238:	e51b2010 	ldr	r2, [fp, #-16]
    123c:	e5832004 	str	r2, [r3, #4]
    1240:	e51b300c 	ldr	r3, [fp, #-12]
    1244:	e2833008 	add	r3, r3, #8
    1248:	e1a00003 	mov	r0, r3
    124c:	ebffff84 	bl	1064 <free>
    1250:	e59f300c 	ldr	r3, [pc, #12]	@ 1264 <morecore+0x84>
    1254:	e5933000 	ldr	r3, [r3]
    1258:	e1a00003 	mov	r0, r3
    125c:	e24bd004 	sub	sp, fp, #4
    1260:	e8bd8800 	pop	{fp, pc}
    1264:	0000156c 	.word	0x0000156c

00001268 <malloc>:
    1268:	e92d4800 	push	{fp, lr}
    126c:	e28db004 	add	fp, sp, #4
    1270:	e24dd018 	sub	sp, sp, #24
    1274:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1278:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    127c:	e2833007 	add	r3, r3, #7
    1280:	e1a031a3 	lsr	r3, r3, #3
    1284:	e2833001 	add	r3, r3, #1
    1288:	e50b3010 	str	r3, [fp, #-16]
    128c:	e59f3134 	ldr	r3, [pc, #308]	@ 13c8 <malloc+0x160>
    1290:	e5933000 	ldr	r3, [r3]
    1294:	e50b300c 	str	r3, [fp, #-12]
    1298:	e51b300c 	ldr	r3, [fp, #-12]
    129c:	e3530000 	cmp	r3, #0
    12a0:	1a00000b 	bne	12d4 <malloc+0x6c>
    12a4:	e59f3120 	ldr	r3, [pc, #288]	@ 13cc <malloc+0x164>
    12a8:	e50b300c 	str	r3, [fp, #-12]
    12ac:	e59f2114 	ldr	r2, [pc, #276]	@ 13c8 <malloc+0x160>
    12b0:	e51b300c 	ldr	r3, [fp, #-12]
    12b4:	e5823000 	str	r3, [r2]
    12b8:	e59f3108 	ldr	r3, [pc, #264]	@ 13c8 <malloc+0x160>
    12bc:	e5933000 	ldr	r3, [r3]
    12c0:	e59f2104 	ldr	r2, [pc, #260]	@ 13cc <malloc+0x164>
    12c4:	e5823000 	str	r3, [r2]
    12c8:	e59f30fc 	ldr	r3, [pc, #252]	@ 13cc <malloc+0x164>
    12cc:	e3a02000 	mov	r2, #0
    12d0:	e5832004 	str	r2, [r3, #4]
    12d4:	e51b300c 	ldr	r3, [fp, #-12]
    12d8:	e5933000 	ldr	r3, [r3]
    12dc:	e50b3008 	str	r3, [fp, #-8]
    12e0:	e51b3008 	ldr	r3, [fp, #-8]
    12e4:	e5933004 	ldr	r3, [r3, #4]
    12e8:	e51b2010 	ldr	r2, [fp, #-16]
    12ec:	e1520003 	cmp	r2, r3
    12f0:	8a00001e 	bhi	1370 <malloc+0x108>
    12f4:	e51b3008 	ldr	r3, [fp, #-8]
    12f8:	e5933004 	ldr	r3, [r3, #4]
    12fc:	e51b2010 	ldr	r2, [fp, #-16]
    1300:	e1520003 	cmp	r2, r3
    1304:	1a000004 	bne	131c <malloc+0xb4>
    1308:	e51b3008 	ldr	r3, [fp, #-8]
    130c:	e5932000 	ldr	r2, [r3]
    1310:	e51b300c 	ldr	r3, [fp, #-12]
    1314:	e5832000 	str	r2, [r3]
    1318:	ea00000e 	b	1358 <malloc+0xf0>
    131c:	e51b3008 	ldr	r3, [fp, #-8]
    1320:	e5932004 	ldr	r2, [r3, #4]
    1324:	e51b3010 	ldr	r3, [fp, #-16]
    1328:	e0422003 	sub	r2, r2, r3
    132c:	e51b3008 	ldr	r3, [fp, #-8]
    1330:	e5832004 	str	r2, [r3, #4]
    1334:	e51b3008 	ldr	r3, [fp, #-8]
    1338:	e5933004 	ldr	r3, [r3, #4]
    133c:	e1a03183 	lsl	r3, r3, #3
    1340:	e51b2008 	ldr	r2, [fp, #-8]
    1344:	e0823003 	add	r3, r2, r3
    1348:	e50b3008 	str	r3, [fp, #-8]
    134c:	e51b3008 	ldr	r3, [fp, #-8]
    1350:	e51b2010 	ldr	r2, [fp, #-16]
    1354:	e5832004 	str	r2, [r3, #4]
    1358:	e59f2068 	ldr	r2, [pc, #104]	@ 13c8 <malloc+0x160>
    135c:	e51b300c 	ldr	r3, [fp, #-12]
    1360:	e5823000 	str	r3, [r2]
    1364:	e51b3008 	ldr	r3, [fp, #-8]
    1368:	e2833008 	add	r3, r3, #8
    136c:	ea000012 	b	13bc <malloc+0x154>
    1370:	e59f3050 	ldr	r3, [pc, #80]	@ 13c8 <malloc+0x160>
    1374:	e5933000 	ldr	r3, [r3]
    1378:	e51b2008 	ldr	r2, [fp, #-8]
    137c:	e1520003 	cmp	r2, r3
    1380:	1a000007 	bne	13a4 <malloc+0x13c>
    1384:	e51b0010 	ldr	r0, [fp, #-16]
    1388:	ebffff94 	bl	11e0 <morecore>
    138c:	e50b0008 	str	r0, [fp, #-8]
    1390:	e51b3008 	ldr	r3, [fp, #-8]
    1394:	e3530000 	cmp	r3, #0
    1398:	1a000001 	bne	13a4 <malloc+0x13c>
    139c:	e3a03000 	mov	r3, #0
    13a0:	ea000005 	b	13bc <malloc+0x154>
    13a4:	e51b3008 	ldr	r3, [fp, #-8]
    13a8:	e50b300c 	str	r3, [fp, #-12]
    13ac:	e51b3008 	ldr	r3, [fp, #-8]
    13b0:	e5933000 	ldr	r3, [r3]
    13b4:	e50b3008 	str	r3, [fp, #-8]
    13b8:	eaffffc8 	b	12e0 <malloc+0x78>
    13bc:	e1a00003 	mov	r0, r3
    13c0:	e24bd004 	sub	sp, fp, #4
    13c4:	e8bd8800 	pop	{fp, pc}
    13c8:	0000156c 	.word	0x0000156c
    13cc:	00001564 	.word	0x00001564

000013d0 <__udivsi3>:
    13d0:	e2512001 	subs	r2, r1, #1
    13d4:	012fff1e 	bxeq	lr
    13d8:	3a000036 	bcc	14b8 <__udivsi3+0xe8>
    13dc:	e1500001 	cmp	r0, r1
    13e0:	9a000022 	bls	1470 <__udivsi3+0xa0>
    13e4:	e1110002 	tst	r1, r2
    13e8:	0a000023 	beq	147c <__udivsi3+0xac>
    13ec:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    13f0:	01a01181 	lsleq	r1, r1, #3
    13f4:	03a03008 	moveq	r3, #8
    13f8:	13a03001 	movne	r3, #1
    13fc:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    1400:	31510000 	cmpcc	r1, r0
    1404:	31a01201 	lslcc	r1, r1, #4
    1408:	31a03203 	lslcc	r3, r3, #4
    140c:	3afffffa 	bcc	13fc <__udivsi3+0x2c>
    1410:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    1414:	31510000 	cmpcc	r1, r0
    1418:	31a01081 	lslcc	r1, r1, #1
    141c:	31a03083 	lslcc	r3, r3, #1
    1420:	3afffffa 	bcc	1410 <__udivsi3+0x40>
    1424:	e3a02000 	mov	r2, #0
    1428:	e1500001 	cmp	r0, r1
    142c:	20400001 	subcs	r0, r0, r1
    1430:	21822003 	orrcs	r2, r2, r3
    1434:	e15000a1 	cmp	r0, r1, lsr #1
    1438:	204000a1 	subcs	r0, r0, r1, lsr #1
    143c:	218220a3 	orrcs	r2, r2, r3, lsr #1
    1440:	e1500121 	cmp	r0, r1, lsr #2
    1444:	20400121 	subcs	r0, r0, r1, lsr #2
    1448:	21822123 	orrcs	r2, r2, r3, lsr #2
    144c:	e15001a1 	cmp	r0, r1, lsr #3
    1450:	204001a1 	subcs	r0, r0, r1, lsr #3
    1454:	218221a3 	orrcs	r2, r2, r3, lsr #3
    1458:	e3500000 	cmp	r0, #0
    145c:	11b03223 	lsrsne	r3, r3, #4
    1460:	11a01221 	lsrne	r1, r1, #4
    1464:	1affffef 	bne	1428 <__udivsi3+0x58>
    1468:	e1a00002 	mov	r0, r2
    146c:	e12fff1e 	bx	lr
    1470:	03a00001 	moveq	r0, #1
    1474:	13a00000 	movne	r0, #0
    1478:	e12fff1e 	bx	lr
    147c:	e3510801 	cmp	r1, #65536	@ 0x10000
    1480:	21a01821 	lsrcs	r1, r1, #16
    1484:	23a02010 	movcs	r2, #16
    1488:	33a02000 	movcc	r2, #0
    148c:	e3510c01 	cmp	r1, #256	@ 0x100
    1490:	21a01421 	lsrcs	r1, r1, #8
    1494:	22822008 	addcs	r2, r2, #8
    1498:	e3510010 	cmp	r1, #16
    149c:	21a01221 	lsrcs	r1, r1, #4
    14a0:	22822004 	addcs	r2, r2, #4
    14a4:	e3510004 	cmp	r1, #4
    14a8:	82822003 	addhi	r2, r2, #3
    14ac:	908220a1 	addls	r2, r2, r1, lsr #1
    14b0:	e1a00230 	lsr	r0, r0, r2
    14b4:	e12fff1e 	bx	lr
    14b8:	e3500000 	cmp	r0, #0
    14bc:	13e00000 	mvnne	r0, #0
    14c0:	ea000007 	b	14e4 <__aeabi_idiv0>

000014c4 <__aeabi_uidivmod>:
    14c4:	e3510000 	cmp	r1, #0
    14c8:	0afffffa 	beq	14b8 <__udivsi3+0xe8>
    14cc:	e92d4003 	push	{r0, r1, lr}
    14d0:	ebffffbe 	bl	13d0 <__udivsi3>
    14d4:	e8bd4006 	pop	{r1, r2, lr}
    14d8:	e0030092 	mul	r3, r2, r0
    14dc:	e0411003 	sub	r1, r1, r3
    14e0:	e12fff1e 	bx	lr

000014e4 <__aeabi_idiv0>:
    14e4:	e12fff1e 	bx	lr
