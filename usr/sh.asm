
_sh:     file format elf32-littlearm


Disassembly of section .text:

00000000 <runcmd>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd028 	sub	sp, sp, #40	@ 0x28
       c:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
      10:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
      14:	e3530000 	cmp	r3, #0
      18:	1a000000 	bne	20 <runcmd+0x20>
      1c:	eb000624 	bl	18b4 <exit>
      20:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
      24:	e5933000 	ldr	r3, [r3]
      28:	e3530005 	cmp	r3, #5
      2c:	0a000087 	beq	250 <runcmd+0x250>
      30:	e3530005 	cmp	r3, #5
      34:	ca00000b 	bgt	68 <runcmd+0x68>
      38:	e3530004 	cmp	r3, #4
      3c:	0a00003b 	beq	130 <runcmd+0x130>
      40:	e3530004 	cmp	r3, #4
      44:	ca000007 	bgt	68 <runcmd+0x68>
      48:	e3530003 	cmp	r3, #3
      4c:	0a000046 	beq	16c <runcmd+0x16c>
      50:	e3530003 	cmp	r3, #3
      54:	ca000003 	bgt	68 <runcmd+0x68>
      58:	e3530001 	cmp	r3, #1
      5c:	0a000003 	beq	70 <runcmd+0x70>
      60:	e3530002 	cmp	r3, #2
      64:	0a000016 	beq	c4 <runcmd+0xc4>
      68:	e59f0210 	ldr	r0, [pc, #528]	@ 280 <runcmd+0x280>
      6c:	eb000199 	bl	6d8 <panic>
      70:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
      74:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
      78:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
      7c:	e5933004 	ldr	r3, [r3, #4]
      80:	e3530000 	cmp	r3, #0
      84:	1a000000 	bne	8c <runcmd+0x8c>
      88:	eb000609 	bl	18b4 <exit>
      8c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
      90:	e5932004 	ldr	r2, [r3, #4]
      94:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
      98:	e2833004 	add	r3, r3, #4
      9c:	e1a01003 	mov	r1, r3
      a0:	e1a00002 	mov	r0, r2
      a4:	eb000641 	bl	19b0 <exec>
      a8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
      ac:	e5933004 	ldr	r3, [r3, #4]
      b0:	e1a02003 	mov	r2, r3
      b4:	e59f11c8 	ldr	r1, [pc, #456]	@ 284 <runcmd+0x284>
      b8:	e3a00002 	mov	r0, #2
      bc:	eb000730 	bl	1d84 <printf>
      c0:	ea00006d 	b	27c <runcmd+0x27c>
      c4:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
      c8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
      cc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      d0:	e5933014 	ldr	r3, [r3, #20]
      d4:	e1a00003 	mov	r0, r3
      d8:	eb000622 	bl	1968 <close>
      dc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      e0:	e5932008 	ldr	r2, [r3, #8]
      e4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
      e8:	e5933010 	ldr	r3, [r3, #16]
      ec:	e1a01003 	mov	r1, r3
      f0:	e1a00002 	mov	r0, r2
      f4:	eb000636 	bl	19d4 <open>
      f8:	e1a03000 	mov	r3, r0
      fc:	e3530000 	cmp	r3, #0
     100:	aa000006 	bge	120 <runcmd+0x120>
     104:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     108:	e5933008 	ldr	r3, [r3, #8]
     10c:	e1a02003 	mov	r2, r3
     110:	e59f1170 	ldr	r1, [pc, #368]	@ 288 <runcmd+0x288>
     114:	e3a00002 	mov	r0, #2
     118:	eb000719 	bl	1d84 <printf>
     11c:	eb0005e4 	bl	18b4 <exit>
     120:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     124:	e5933004 	ldr	r3, [r3, #4]
     128:	e1a00003 	mov	r0, r3
     12c:	ebffffb3 	bl	0 <runcmd>
     130:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     134:	e50b300c 	str	r3, [fp, #-12]
     138:	eb000170 	bl	700 <fork1>
     13c:	e1a03000 	mov	r3, r0
     140:	e3530000 	cmp	r3, #0
     144:	1a000003 	bne	158 <runcmd+0x158>
     148:	e51b300c 	ldr	r3, [fp, #-12]
     14c:	e5933004 	ldr	r3, [r3, #4]
     150:	e1a00003 	mov	r0, r3
     154:	ebffffa9 	bl	0 <runcmd>
     158:	eb0005de 	bl	18d8 <wait>
     15c:	e51b300c 	ldr	r3, [fp, #-12]
     160:	e5933008 	ldr	r3, [r3, #8]
     164:	e1a00003 	mov	r0, r3
     168:	ebffffa4 	bl	0 <runcmd>
     16c:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     170:	e50b3010 	str	r3, [fp, #-16]
     174:	e24b3020 	sub	r3, fp, #32
     178:	e1a00003 	mov	r0, r3
     17c:	eb0005de 	bl	18fc <pipe>
     180:	e1a03000 	mov	r3, r0
     184:	e3530000 	cmp	r3, #0
     188:	aa000001 	bge	194 <runcmd+0x194>
     18c:	e59f00f8 	ldr	r0, [pc, #248]	@ 28c <runcmd+0x28c>
     190:	eb000150 	bl	6d8 <panic>
     194:	eb000159 	bl	700 <fork1>
     198:	e1a03000 	mov	r3, r0
     19c:	e3530000 	cmp	r3, #0
     1a0:	1a00000e 	bne	1e0 <runcmd+0x1e0>
     1a4:	e3a00001 	mov	r0, #1
     1a8:	eb0005ee 	bl	1968 <close>
     1ac:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     1b0:	e1a00003 	mov	r0, r3
     1b4:	eb000645 	bl	1ad0 <dup>
     1b8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     1bc:	e1a00003 	mov	r0, r3
     1c0:	eb0005e8 	bl	1968 <close>
     1c4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     1c8:	e1a00003 	mov	r0, r3
     1cc:	eb0005e5 	bl	1968 <close>
     1d0:	e51b3010 	ldr	r3, [fp, #-16]
     1d4:	e5933004 	ldr	r3, [r3, #4]
     1d8:	e1a00003 	mov	r0, r3
     1dc:	ebffff87 	bl	0 <runcmd>
     1e0:	eb000146 	bl	700 <fork1>
     1e4:	e1a03000 	mov	r3, r0
     1e8:	e3530000 	cmp	r3, #0
     1ec:	1a00000e 	bne	22c <runcmd+0x22c>
     1f0:	e3a00000 	mov	r0, #0
     1f4:	eb0005db 	bl	1968 <close>
     1f8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     1fc:	e1a00003 	mov	r0, r3
     200:	eb000632 	bl	1ad0 <dup>
     204:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     208:	e1a00003 	mov	r0, r3
     20c:	eb0005d5 	bl	1968 <close>
     210:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     214:	e1a00003 	mov	r0, r3
     218:	eb0005d2 	bl	1968 <close>
     21c:	e51b3010 	ldr	r3, [fp, #-16]
     220:	e5933008 	ldr	r3, [r3, #8]
     224:	e1a00003 	mov	r0, r3
     228:	ebffff74 	bl	0 <runcmd>
     22c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     230:	e1a00003 	mov	r0, r3
     234:	eb0005cb 	bl	1968 <close>
     238:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     23c:	e1a00003 	mov	r0, r3
     240:	eb0005c8 	bl	1968 <close>
     244:	eb0005a3 	bl	18d8 <wait>
     248:	eb0005a2 	bl	18d8 <wait>
     24c:	ea00000a 	b	27c <runcmd+0x27c>
     250:	e51b3028 	ldr	r3, [fp, #-40]	@ 0xffffffd8
     254:	e50b3008 	str	r3, [fp, #-8]
     258:	eb000128 	bl	700 <fork1>
     25c:	e1a03000 	mov	r3, r0
     260:	e3530000 	cmp	r3, #0
     264:	1a000003 	bne	278 <runcmd+0x278>
     268:	e51b3008 	ldr	r3, [fp, #-8]
     26c:	e5933004 	ldr	r3, [r3, #4]
     270:	e1a00003 	mov	r0, r3
     274:	ebffff61 	bl	0 <runcmd>
     278:	e1a00000 	nop			@ (mov r0, r0)
     27c:	eb00058c 	bl	18b4 <exit>
     280:	000024b0 	.word	0x000024b0
     284:	000024b8 	.word	0x000024b8
     288:	000024c8 	.word	0x000024c8
     28c:	000024d8 	.word	0x000024d8

00000290 <getcmd>:
     290:	e92d4810 	push	{r4, fp, lr}
     294:	e28db008 	add	fp, sp, #8
     298:	e24dd09c 	sub	sp, sp, #156	@ 0x9c
     29c:	e50b00a0 	str	r0, [fp, #-160]	@ 0xffffff60
     2a0:	e50b10a4 	str	r1, [fp, #-164]	@ 0xffffff5c
     2a4:	e51b30a0 	ldr	r3, [fp, #-160]	@ 0xffffff60
     2a8:	e50b3010 	str	r3, [fp, #-16]
     2ac:	e59f12e8 	ldr	r1, [pc, #744]	@ 59c <getcmd+0x30c>
     2b0:	e3a00002 	mov	r0, #2
     2b4:	eb0006b2 	bl	1d84 <printf>
     2b8:	e51b30a4 	ldr	r3, [fp, #-164]	@ 0xffffff5c
     2bc:	e1a02003 	mov	r2, r3
     2c0:	e3a01000 	mov	r1, #0
     2c4:	e51b00a0 	ldr	r0, [fp, #-160]	@ 0xffffff60
     2c8:	eb00045b 	bl	143c <memset>
     2cc:	ea00009c 	b	544 <getcmd+0x2b4>
     2d0:	e24b301d 	sub	r3, fp, #29
     2d4:	e3a02001 	mov	r2, #1
     2d8:	e1a01003 	mov	r1, r3
     2dc:	e3a00000 	mov	r0, #0
     2e0:	eb00058e 	bl	1920 <read>
     2e4:	e1a03000 	mov	r3, r0
     2e8:	e3530001 	cmp	r3, #1
     2ec:	1a00009c 	bne	564 <getcmd+0x2d4>
     2f0:	e55b301d 	ldrb	r3, [fp, #-29]	@ 0xffffffe3
     2f4:	e3530009 	cmp	r3, #9
     2f8:	1a000069 	bne	4a4 <getcmd+0x214>
     2fc:	e51b3010 	ldr	r3, [fp, #-16]
     300:	e3a02000 	mov	r2, #0
     304:	e5c32000 	strb	r2, [r3]
     308:	e3a03000 	mov	r3, #0
     30c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     310:	e3a03000 	mov	r3, #0
     314:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     318:	ea00001a 	b	388 <getcmd+0xf8>
     31c:	e59f227c 	ldr	r2, [pc, #636]	@ 5a0 <getcmd+0x310>
     320:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     324:	e7924103 	ldr	r4, [r2, r3, lsl #2]
     328:	e51b00a0 	ldr	r0, [fp, #-160]	@ 0xffffff60
     32c:	eb00042d 	bl	13e8 <strlen>
     330:	e1a03000 	mov	r3, r0
     334:	e1a02003 	mov	r2, r3
     338:	e1a01004 	mov	r1, r4
     33c:	e51b00a0 	ldr	r0, [fp, #-160]	@ 0xffffff60
     340:	eb00050c 	bl	1778 <strncmp>
     344:	e1a03000 	mov	r3, r0
     348:	e3530000 	cmp	r3, #0
     34c:	1a00000a 	bne	37c <getcmd+0xec>
     350:	e59f2248 	ldr	r2, [pc, #584]	@ 5a0 <getcmd+0x310>
     354:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     358:	e7922103 	ldr	r2, [r2, r3, lsl #2]
     35c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     360:	e1a03103 	lsl	r3, r3, #2
     364:	e243300c 	sub	r3, r3, #12
     368:	e083300b 	add	r3, r3, fp
     36c:	e503208c 	str	r2, [r3, #-140]	@ 0xffffff74
     370:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     374:	e2833001 	add	r3, r3, #1
     378:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     37c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     380:	e2833001 	add	r3, r3, #1
     384:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     388:	e59f3214 	ldr	r3, [pc, #532]	@ 5a4 <getcmd+0x314>
     38c:	e5933000 	ldr	r3, [r3]
     390:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     394:	e1520003 	cmp	r2, r3
     398:	baffffdf 	blt	31c <getcmd+0x8c>
     39c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     3a0:	e3530001 	cmp	r3, #1
     3a4:	1a000020 	bne	42c <getcmd+0x19c>
     3a8:	e51b2010 	ldr	r2, [fp, #-16]
     3ac:	e51b30a0 	ldr	r3, [fp, #-160]	@ 0xffffff60
     3b0:	e0423003 	sub	r3, r2, r3
     3b4:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     3b8:	e3a03000 	mov	r3, #0
     3bc:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     3c0:	ea000005 	b	3dc <getcmd+0x14c>
     3c4:	e59f11dc 	ldr	r1, [pc, #476]	@ 5a8 <getcmd+0x318>
     3c8:	e3a00001 	mov	r0, #1
     3cc:	eb00066c 	bl	1d84 <printf>
     3d0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     3d4:	e2833001 	add	r3, r3, #1
     3d8:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     3dc:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     3e0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     3e4:	e1520003 	cmp	r2, r3
     3e8:	bafffff5 	blt	3c4 <getcmd+0x134>
     3ec:	e51b3098 	ldr	r3, [fp, #-152]	@ 0xffffff68
     3f0:	e1a01003 	mov	r1, r3
     3f4:	e51b00a0 	ldr	r0, [fp, #-160]	@ 0xffffff60
     3f8:	eb0003c2 	bl	1308 <strcpy>
     3fc:	e51b00a0 	ldr	r0, [fp, #-160]	@ 0xffffff60
     400:	eb0003f8 	bl	13e8 <strlen>
     404:	e1a03000 	mov	r3, r0
     408:	e1a02003 	mov	r2, r3
     40c:	e51b30a0 	ldr	r3, [fp, #-160]	@ 0xffffff60
     410:	e0833002 	add	r3, r3, r2
     414:	e50b3010 	str	r3, [fp, #-16]
     418:	e51b20a0 	ldr	r2, [fp, #-160]	@ 0xffffff60
     41c:	e59f1188 	ldr	r1, [pc, #392]	@ 5ac <getcmd+0x31c>
     420:	e3a00001 	mov	r0, #1
     424:	eb000656 	bl	1d84 <printf>
     428:	ea000042 	b	538 <getcmd+0x2a8>
     42c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     430:	e3530001 	cmp	r3, #1
     434:	da00003f 	ble	538 <getcmd+0x2a8>
     438:	e59f1170 	ldr	r1, [pc, #368]	@ 5b0 <getcmd+0x320>
     43c:	e3a00001 	mov	r0, #1
     440:	eb00064f 	bl	1d84 <printf>
     444:	e3a03000 	mov	r3, #0
     448:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     44c:	ea00000b 	b	480 <getcmd+0x1f0>
     450:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     454:	e1a03103 	lsl	r3, r3, #2
     458:	e243300c 	sub	r3, r3, #12
     45c:	e083300b 	add	r3, r3, fp
     460:	e513308c 	ldr	r3, [r3, #-140]	@ 0xffffff74
     464:	e1a02003 	mov	r2, r3
     468:	e59f113c 	ldr	r1, [pc, #316]	@ 5ac <getcmd+0x31c>
     46c:	e3a00001 	mov	r0, #1
     470:	eb000643 	bl	1d84 <printf>
     474:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     478:	e2833001 	add	r3, r3, #1
     47c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     480:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     484:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     488:	e1520003 	cmp	r2, r3
     48c:	baffffef 	blt	450 <getcmd+0x1c0>
     490:	e51b20a0 	ldr	r2, [fp, #-160]	@ 0xffffff60
     494:	e59f1118 	ldr	r1, [pc, #280]	@ 5b4 <getcmd+0x324>
     498:	e3a00001 	mov	r0, #1
     49c:	eb000638 	bl	1d84 <printf>
     4a0:	ea000024 	b	538 <getcmd+0x2a8>
     4a4:	e55b301d 	ldrb	r3, [fp, #-29]	@ 0xffffffe3
     4a8:	e3530008 	cmp	r3, #8
     4ac:	1a00000a 	bne	4dc <getcmd+0x24c>
     4b0:	e51b2010 	ldr	r2, [fp, #-16]
     4b4:	e51b30a0 	ldr	r3, [fp, #-160]	@ 0xffffff60
     4b8:	e1520003 	cmp	r2, r3
     4bc:	9a00001f 	bls	540 <getcmd+0x2b0>
     4c0:	e51b3010 	ldr	r3, [fp, #-16]
     4c4:	e2433001 	sub	r3, r3, #1
     4c8:	e50b3010 	str	r3, [fp, #-16]
     4cc:	e59f10d4 	ldr	r1, [pc, #212]	@ 5a8 <getcmd+0x318>
     4d0:	e3a00001 	mov	r0, #1
     4d4:	eb00062a 	bl	1d84 <printf>
     4d8:	ea000018 	b	540 <getcmd+0x2b0>
     4dc:	e55b301d 	ldrb	r3, [fp, #-29]	@ 0xffffffe3
     4e0:	e353000a 	cmp	r3, #10
     4e4:	0a000002 	beq	4f4 <getcmd+0x264>
     4e8:	e55b301d 	ldrb	r3, [fp, #-29]	@ 0xffffffe3
     4ec:	e353000d 	cmp	r3, #13
     4f0:	1a00000a 	bne	520 <getcmd+0x290>
     4f4:	e51b3010 	ldr	r3, [fp, #-16]
     4f8:	e3a02000 	mov	r2, #0
     4fc:	e5c32000 	strb	r2, [r3]
     500:	e51b30a0 	ldr	r3, [fp, #-160]	@ 0xffffff60
     504:	e5d33000 	ldrb	r3, [r3]
     508:	e3530000 	cmp	r3, #0
     50c:	1a000001 	bne	518 <getcmd+0x288>
     510:	e3e03000 	mvn	r3, #0
     514:	ea00001d 	b	590 <getcmd+0x300>
     518:	e3a03000 	mov	r3, #0
     51c:	ea00001b 	b	590 <getcmd+0x300>
     520:	e51b3010 	ldr	r3, [fp, #-16]
     524:	e2832001 	add	r2, r3, #1
     528:	e50b2010 	str	r2, [fp, #-16]
     52c:	e55b201d 	ldrb	r2, [fp, #-29]	@ 0xffffffe3
     530:	e5c32000 	strb	r2, [r3]
     534:	ea000002 	b	544 <getcmd+0x2b4>
     538:	e1a00000 	nop			@ (mov r0, r0)
     53c:	ea000000 	b	544 <getcmd+0x2b4>
     540:	e1a00000 	nop			@ (mov r0, r0)
     544:	e51b30a4 	ldr	r3, [fp, #-164]	@ 0xffffff5c
     548:	e2433001 	sub	r3, r3, #1
     54c:	e51b20a0 	ldr	r2, [fp, #-160]	@ 0xffffff60
     550:	e0823003 	add	r3, r2, r3
     554:	e51b2010 	ldr	r2, [fp, #-16]
     558:	e1520003 	cmp	r2, r3
     55c:	3affff5b 	bcc	2d0 <getcmd+0x40>
     560:	ea000000 	b	568 <getcmd+0x2d8>
     564:	e1a00000 	nop			@ (mov r0, r0)
     568:	e51b3010 	ldr	r3, [fp, #-16]
     56c:	e3a02000 	mov	r2, #0
     570:	e5c32000 	strb	r2, [r3]
     574:	e51b30a0 	ldr	r3, [fp, #-160]	@ 0xffffff60
     578:	e5d33000 	ldrb	r3, [r3]
     57c:	e3530000 	cmp	r3, #0
     580:	1a000001 	bne	58c <getcmd+0x2fc>
     584:	e3e03000 	mvn	r3, #0
     588:	ea000000 	b	590 <getcmd+0x300>
     58c:	e3a03000 	mov	r3, #0
     590:	e1a00003 	mov	r0, r3
     594:	e24bd008 	sub	sp, fp, #8
     598:	e8bd8810 	pop	{r4, fp, pc}
     59c:	000024e0 	.word	0x000024e0
     5a0:	000025b0 	.word	0x000025b0
     5a4:	000025f0 	.word	0x000025f0
     5a8:	000024e4 	.word	0x000024e4
     5ac:	000024e8 	.word	0x000024e8
     5b0:	000024ec 	.word	0x000024ec
     5b4:	000024f0 	.word	0x000024f0

000005b8 <main>:
     5b8:	e92d4800 	push	{fp, lr}
     5bc:	e28db004 	add	fp, sp, #4
     5c0:	e24dd008 	sub	sp, sp, #8
     5c4:	ea000005 	b	5e0 <main+0x28>
     5c8:	e51b3008 	ldr	r3, [fp, #-8]
     5cc:	e3530002 	cmp	r3, #2
     5d0:	da000002 	ble	5e0 <main+0x28>
     5d4:	e51b0008 	ldr	r0, [fp, #-8]
     5d8:	eb0004e2 	bl	1968 <close>
     5dc:	ea000006 	b	5fc <main+0x44>
     5e0:	e3a01002 	mov	r1, #2
     5e4:	e59f00dc 	ldr	r0, [pc, #220]	@ 6c8 <main+0x110>
     5e8:	eb0004f9 	bl	19d4 <open>
     5ec:	e50b0008 	str	r0, [fp, #-8]
     5f0:	e51b3008 	ldr	r3, [fp, #-8]
     5f4:	e3530000 	cmp	r3, #0
     5f8:	aafffff2 	bge	5c8 <main+0x10>
     5fc:	ea00002a 	b	6ac <main+0xf4>
     600:	e59f30c4 	ldr	r3, [pc, #196]	@ 6cc <main+0x114>
     604:	e5d33000 	ldrb	r3, [r3]
     608:	e3530063 	cmp	r3, #99	@ 0x63
     60c:	1a00001a 	bne	67c <main+0xc4>
     610:	e59f30b4 	ldr	r3, [pc, #180]	@ 6cc <main+0x114>
     614:	e5d33001 	ldrb	r3, [r3, #1]
     618:	e3530064 	cmp	r3, #100	@ 0x64
     61c:	1a000016 	bne	67c <main+0xc4>
     620:	e59f30a4 	ldr	r3, [pc, #164]	@ 6cc <main+0x114>
     624:	e5d33002 	ldrb	r3, [r3, #2]
     628:	e3530020 	cmp	r3, #32
     62c:	1a000012 	bne	67c <main+0xc4>
     630:	e59f0094 	ldr	r0, [pc, #148]	@ 6cc <main+0x114>
     634:	eb00036b 	bl	13e8 <strlen>
     638:	e1a03000 	mov	r3, r0
     63c:	e2433001 	sub	r3, r3, #1
     640:	e59f2084 	ldr	r2, [pc, #132]	@ 6cc <main+0x114>
     644:	e3a01000 	mov	r1, #0
     648:	e7c21003 	strb	r1, [r2, r3]
     64c:	e59f307c 	ldr	r3, [pc, #124]	@ 6d0 <main+0x118>
     650:	e1a00003 	mov	r0, r3
     654:	eb000514 	bl	1aac <chdir>
     658:	e1a03000 	mov	r3, r0
     65c:	e3530000 	cmp	r3, #0
     660:	aa000010 	bge	6a8 <main+0xf0>
     664:	e59f3064 	ldr	r3, [pc, #100]	@ 6d0 <main+0x118>
     668:	e1a02003 	mov	r2, r3
     66c:	e59f1060 	ldr	r1, [pc, #96]	@ 6d4 <main+0x11c>
     670:	e3a00002 	mov	r0, #2
     674:	eb0005c2 	bl	1d84 <printf>
     678:	ea00000a 	b	6a8 <main+0xf0>
     67c:	eb00001f 	bl	700 <fork1>
     680:	e1a03000 	mov	r3, r0
     684:	e3530000 	cmp	r3, #0
     688:	1a000004 	bne	6a0 <main+0xe8>
     68c:	e59f0038 	ldr	r0, [pc, #56]	@ 6cc <main+0x114>
     690:	eb00015d 	bl	c0c <parsecmd>
     694:	e1a03000 	mov	r3, r0
     698:	e1a00003 	mov	r0, r3
     69c:	ebfffe57 	bl	0 <runcmd>
     6a0:	eb00048c 	bl	18d8 <wait>
     6a4:	ea000000 	b	6ac <main+0xf4>
     6a8:	e1a00000 	nop			@ (mov r0, r0)
     6ac:	e3a01064 	mov	r1, #100	@ 0x64
     6b0:	e59f0014 	ldr	r0, [pc, #20]	@ 6cc <main+0x114>
     6b4:	ebfffef5 	bl	290 <getcmd>
     6b8:	e1a03000 	mov	r3, r0
     6bc:	e3530000 	cmp	r3, #0
     6c0:	aaffffce 	bge	600 <main+0x48>
     6c4:	eb00047a 	bl	18b4 <exit>
     6c8:	000024f8 	.word	0x000024f8
     6cc:	00002618 	.word	0x00002618
     6d0:	0000261b 	.word	0x0000261b
     6d4:	00002500 	.word	0x00002500

000006d8 <panic>:
     6d8:	e92d4800 	push	{fp, lr}
     6dc:	e28db004 	add	fp, sp, #4
     6e0:	e24dd008 	sub	sp, sp, #8
     6e4:	e50b0008 	str	r0, [fp, #-8]
     6e8:	e51b2008 	ldr	r2, [fp, #-8]
     6ec:	e59f1008 	ldr	r1, [pc, #8]	@ 6fc <panic+0x24>
     6f0:	e3a00002 	mov	r0, #2
     6f4:	eb0005a2 	bl	1d84 <printf>
     6f8:	eb00046d 	bl	18b4 <exit>
     6fc:	00002510 	.word	0x00002510

00000700 <fork1>:
     700:	e92d4800 	push	{fp, lr}
     704:	e28db004 	add	fp, sp, #4
     708:	e24dd008 	sub	sp, sp, #8
     70c:	eb00045f 	bl	1890 <fork>
     710:	e50b0008 	str	r0, [fp, #-8]
     714:	e51b3008 	ldr	r3, [fp, #-8]
     718:	e3730001 	cmn	r3, #1
     71c:	1a000001 	bne	728 <fork1+0x28>
     720:	e59f0010 	ldr	r0, [pc, #16]	@ 738 <fork1+0x38>
     724:	ebffffeb 	bl	6d8 <panic>
     728:	e51b3008 	ldr	r3, [fp, #-8]
     72c:	e1a00003 	mov	r0, r3
     730:	e24bd004 	sub	sp, fp, #4
     734:	e8bd8800 	pop	{fp, pc}
     738:	00002514 	.word	0x00002514

0000073c <execcmd>:
     73c:	e92d4800 	push	{fp, lr}
     740:	e28db004 	add	fp, sp, #4
     744:	e24dd008 	sub	sp, sp, #8
     748:	e3a00054 	mov	r0, #84	@ 0x54
     74c:	eb00069b 	bl	21c0 <malloc>
     750:	e50b0008 	str	r0, [fp, #-8]
     754:	e3a02054 	mov	r2, #84	@ 0x54
     758:	e3a01000 	mov	r1, #0
     75c:	e51b0008 	ldr	r0, [fp, #-8]
     760:	eb000335 	bl	143c <memset>
     764:	e51b3008 	ldr	r3, [fp, #-8]
     768:	e3a02001 	mov	r2, #1
     76c:	e5832000 	str	r2, [r3]
     770:	e51b3008 	ldr	r3, [fp, #-8]
     774:	e1a00003 	mov	r0, r3
     778:	e24bd004 	sub	sp, fp, #4
     77c:	e8bd8800 	pop	{fp, pc}

00000780 <redircmd>:
     780:	e92d4800 	push	{fp, lr}
     784:	e28db004 	add	fp, sp, #4
     788:	e24dd018 	sub	sp, sp, #24
     78c:	e50b0010 	str	r0, [fp, #-16]
     790:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     794:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     798:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     79c:	e3a00018 	mov	r0, #24
     7a0:	eb000686 	bl	21c0 <malloc>
     7a4:	e50b0008 	str	r0, [fp, #-8]
     7a8:	e3a02018 	mov	r2, #24
     7ac:	e3a01000 	mov	r1, #0
     7b0:	e51b0008 	ldr	r0, [fp, #-8]
     7b4:	eb000320 	bl	143c <memset>
     7b8:	e51b3008 	ldr	r3, [fp, #-8]
     7bc:	e3a02002 	mov	r2, #2
     7c0:	e5832000 	str	r2, [r3]
     7c4:	e51b3008 	ldr	r3, [fp, #-8]
     7c8:	e51b2010 	ldr	r2, [fp, #-16]
     7cc:	e5832004 	str	r2, [r3, #4]
     7d0:	e51b3008 	ldr	r3, [fp, #-8]
     7d4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     7d8:	e5832008 	str	r2, [r3, #8]
     7dc:	e51b3008 	ldr	r3, [fp, #-8]
     7e0:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     7e4:	e583200c 	str	r2, [r3, #12]
     7e8:	e51b3008 	ldr	r3, [fp, #-8]
     7ec:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
     7f0:	e5832010 	str	r2, [r3, #16]
     7f4:	e51b3008 	ldr	r3, [fp, #-8]
     7f8:	e59b2004 	ldr	r2, [fp, #4]
     7fc:	e5832014 	str	r2, [r3, #20]
     800:	e51b3008 	ldr	r3, [fp, #-8]
     804:	e1a00003 	mov	r0, r3
     808:	e24bd004 	sub	sp, fp, #4
     80c:	e8bd8800 	pop	{fp, pc}

00000810 <pipecmd>:
     810:	e92d4800 	push	{fp, lr}
     814:	e28db004 	add	fp, sp, #4
     818:	e24dd010 	sub	sp, sp, #16
     81c:	e50b0010 	str	r0, [fp, #-16]
     820:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     824:	e3a0000c 	mov	r0, #12
     828:	eb000664 	bl	21c0 <malloc>
     82c:	e50b0008 	str	r0, [fp, #-8]
     830:	e3a0200c 	mov	r2, #12
     834:	e3a01000 	mov	r1, #0
     838:	e51b0008 	ldr	r0, [fp, #-8]
     83c:	eb0002fe 	bl	143c <memset>
     840:	e51b3008 	ldr	r3, [fp, #-8]
     844:	e3a02003 	mov	r2, #3
     848:	e5832000 	str	r2, [r3]
     84c:	e51b3008 	ldr	r3, [fp, #-8]
     850:	e51b2010 	ldr	r2, [fp, #-16]
     854:	e5832004 	str	r2, [r3, #4]
     858:	e51b3008 	ldr	r3, [fp, #-8]
     85c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     860:	e5832008 	str	r2, [r3, #8]
     864:	e51b3008 	ldr	r3, [fp, #-8]
     868:	e1a00003 	mov	r0, r3
     86c:	e24bd004 	sub	sp, fp, #4
     870:	e8bd8800 	pop	{fp, pc}

00000874 <listcmd>:
     874:	e92d4800 	push	{fp, lr}
     878:	e28db004 	add	fp, sp, #4
     87c:	e24dd010 	sub	sp, sp, #16
     880:	e50b0010 	str	r0, [fp, #-16]
     884:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     888:	e3a0000c 	mov	r0, #12
     88c:	eb00064b 	bl	21c0 <malloc>
     890:	e50b0008 	str	r0, [fp, #-8]
     894:	e3a0200c 	mov	r2, #12
     898:	e3a01000 	mov	r1, #0
     89c:	e51b0008 	ldr	r0, [fp, #-8]
     8a0:	eb0002e5 	bl	143c <memset>
     8a4:	e51b3008 	ldr	r3, [fp, #-8]
     8a8:	e3a02004 	mov	r2, #4
     8ac:	e5832000 	str	r2, [r3]
     8b0:	e51b3008 	ldr	r3, [fp, #-8]
     8b4:	e51b2010 	ldr	r2, [fp, #-16]
     8b8:	e5832004 	str	r2, [r3, #4]
     8bc:	e51b3008 	ldr	r3, [fp, #-8]
     8c0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     8c4:	e5832008 	str	r2, [r3, #8]
     8c8:	e51b3008 	ldr	r3, [fp, #-8]
     8cc:	e1a00003 	mov	r0, r3
     8d0:	e24bd004 	sub	sp, fp, #4
     8d4:	e8bd8800 	pop	{fp, pc}

000008d8 <backcmd>:
     8d8:	e92d4800 	push	{fp, lr}
     8dc:	e28db004 	add	fp, sp, #4
     8e0:	e24dd010 	sub	sp, sp, #16
     8e4:	e50b0010 	str	r0, [fp, #-16]
     8e8:	e3a00008 	mov	r0, #8
     8ec:	eb000633 	bl	21c0 <malloc>
     8f0:	e50b0008 	str	r0, [fp, #-8]
     8f4:	e3a02008 	mov	r2, #8
     8f8:	e3a01000 	mov	r1, #0
     8fc:	e51b0008 	ldr	r0, [fp, #-8]
     900:	eb0002cd 	bl	143c <memset>
     904:	e51b3008 	ldr	r3, [fp, #-8]
     908:	e3a02005 	mov	r2, #5
     90c:	e5832000 	str	r2, [r3]
     910:	e51b3008 	ldr	r3, [fp, #-8]
     914:	e51b2010 	ldr	r2, [fp, #-16]
     918:	e5832004 	str	r2, [r3, #4]
     91c:	e51b3008 	ldr	r3, [fp, #-8]
     920:	e1a00003 	mov	r0, r3
     924:	e24bd004 	sub	sp, fp, #4
     928:	e8bd8800 	pop	{fp, pc}

0000092c <gettoken>:
     92c:	e92d4800 	push	{fp, lr}
     930:	e28db004 	add	fp, sp, #4
     934:	e24dd018 	sub	sp, sp, #24
     938:	e50b0010 	str	r0, [fp, #-16]
     93c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     940:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     944:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
     948:	e51b3010 	ldr	r3, [fp, #-16]
     94c:	e5933000 	ldr	r3, [r3]
     950:	e50b3008 	str	r3, [fp, #-8]
     954:	ea000002 	b	964 <gettoken+0x38>
     958:	e51b3008 	ldr	r3, [fp, #-8]
     95c:	e2833001 	add	r3, r3, #1
     960:	e50b3008 	str	r3, [fp, #-8]
     964:	e51b2008 	ldr	r2, [fp, #-8]
     968:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     96c:	e1520003 	cmp	r2, r3
     970:	2a000007 	bcs	994 <gettoken+0x68>
     974:	e51b3008 	ldr	r3, [fp, #-8]
     978:	e5d33000 	ldrb	r3, [r3]
     97c:	e1a01003 	mov	r1, r3
     980:	e59f01c0 	ldr	r0, [pc, #448]	@ b48 <gettoken+0x21c>
     984:	eb0003a7 	bl	1828 <strchr>
     988:	e1a03000 	mov	r3, r0
     98c:	e3530000 	cmp	r3, #0
     990:	1afffff0 	bne	958 <gettoken+0x2c>
     994:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     998:	e3530000 	cmp	r3, #0
     99c:	0a000002 	beq	9ac <gettoken+0x80>
     9a0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     9a4:	e51b2008 	ldr	r2, [fp, #-8]
     9a8:	e5832000 	str	r2, [r3]
     9ac:	e51b3008 	ldr	r3, [fp, #-8]
     9b0:	e5d33000 	ldrb	r3, [r3]
     9b4:	e50b300c 	str	r3, [fp, #-12]
     9b8:	e51b3008 	ldr	r3, [fp, #-8]
     9bc:	e5d33000 	ldrb	r3, [r3]
     9c0:	e353007c 	cmp	r3, #124	@ 0x7c
     9c4:	0a000011 	beq	a10 <gettoken+0xe4>
     9c8:	e353007c 	cmp	r3, #124	@ 0x7c
     9cc:	ca000020 	bgt	a54 <gettoken+0x128>
     9d0:	e353003e 	cmp	r3, #62	@ 0x3e
     9d4:	0a000011 	beq	a20 <gettoken+0xf4>
     9d8:	e353003e 	cmp	r3, #62	@ 0x3e
     9dc:	ca00001c 	bgt	a54 <gettoken+0x128>
     9e0:	e353003c 	cmp	r3, #60	@ 0x3c
     9e4:	ca00001a 	bgt	a54 <gettoken+0x128>
     9e8:	e353003b 	cmp	r3, #59	@ 0x3b
     9ec:	aa000007 	bge	a10 <gettoken+0xe4>
     9f0:	e3530029 	cmp	r3, #41	@ 0x29
     9f4:	ca000016 	bgt	a54 <gettoken+0x128>
     9f8:	e3530028 	cmp	r3, #40	@ 0x28
     9fc:	aa000003 	bge	a10 <gettoken+0xe4>
     a00:	e3530000 	cmp	r3, #0
     a04:	0a00002d 	beq	ac0 <gettoken+0x194>
     a08:	e3530026 	cmp	r3, #38	@ 0x26
     a0c:	1a000010 	bne	a54 <gettoken+0x128>
     a10:	e51b3008 	ldr	r3, [fp, #-8]
     a14:	e2833001 	add	r3, r3, #1
     a18:	e50b3008 	str	r3, [fp, #-8]
     a1c:	ea00002c 	b	ad4 <gettoken+0x1a8>
     a20:	e51b3008 	ldr	r3, [fp, #-8]
     a24:	e2833001 	add	r3, r3, #1
     a28:	e50b3008 	str	r3, [fp, #-8]
     a2c:	e51b3008 	ldr	r3, [fp, #-8]
     a30:	e5d33000 	ldrb	r3, [r3]
     a34:	e353003e 	cmp	r3, #62	@ 0x3e
     a38:	1a000022 	bne	ac8 <gettoken+0x19c>
     a3c:	e3a0302b 	mov	r3, #43	@ 0x2b
     a40:	e50b300c 	str	r3, [fp, #-12]
     a44:	e51b3008 	ldr	r3, [fp, #-8]
     a48:	e2833001 	add	r3, r3, #1
     a4c:	e50b3008 	str	r3, [fp, #-8]
     a50:	ea00001c 	b	ac8 <gettoken+0x19c>
     a54:	e3a03061 	mov	r3, #97	@ 0x61
     a58:	e50b300c 	str	r3, [fp, #-12]
     a5c:	ea000002 	b	a6c <gettoken+0x140>
     a60:	e51b3008 	ldr	r3, [fp, #-8]
     a64:	e2833001 	add	r3, r3, #1
     a68:	e50b3008 	str	r3, [fp, #-8]
     a6c:	e51b2008 	ldr	r2, [fp, #-8]
     a70:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     a74:	e1520003 	cmp	r2, r3
     a78:	2a000014 	bcs	ad0 <gettoken+0x1a4>
     a7c:	e51b3008 	ldr	r3, [fp, #-8]
     a80:	e5d33000 	ldrb	r3, [r3]
     a84:	e1a01003 	mov	r1, r3
     a88:	e59f00b8 	ldr	r0, [pc, #184]	@ b48 <gettoken+0x21c>
     a8c:	eb000365 	bl	1828 <strchr>
     a90:	e1a03000 	mov	r3, r0
     a94:	e3530000 	cmp	r3, #0
     a98:	1a00000c 	bne	ad0 <gettoken+0x1a4>
     a9c:	e51b3008 	ldr	r3, [fp, #-8]
     aa0:	e5d33000 	ldrb	r3, [r3]
     aa4:	e1a01003 	mov	r1, r3
     aa8:	e59f009c 	ldr	r0, [pc, #156]	@ b4c <gettoken+0x220>
     aac:	eb00035d 	bl	1828 <strchr>
     ab0:	e1a03000 	mov	r3, r0
     ab4:	e3530000 	cmp	r3, #0
     ab8:	0affffe8 	beq	a60 <gettoken+0x134>
     abc:	ea000003 	b	ad0 <gettoken+0x1a4>
     ac0:	e1a00000 	nop			@ (mov r0, r0)
     ac4:	ea000002 	b	ad4 <gettoken+0x1a8>
     ac8:	e1a00000 	nop			@ (mov r0, r0)
     acc:	ea000000 	b	ad4 <gettoken+0x1a8>
     ad0:	e1a00000 	nop			@ (mov r0, r0)
     ad4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ad8:	e3530000 	cmp	r3, #0
     adc:	0a000006 	beq	afc <gettoken+0x1d0>
     ae0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     ae4:	e51b2008 	ldr	r2, [fp, #-8]
     ae8:	e5832000 	str	r2, [r3]
     aec:	ea000002 	b	afc <gettoken+0x1d0>
     af0:	e51b3008 	ldr	r3, [fp, #-8]
     af4:	e2833001 	add	r3, r3, #1
     af8:	e50b3008 	str	r3, [fp, #-8]
     afc:	e51b2008 	ldr	r2, [fp, #-8]
     b00:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     b04:	e1520003 	cmp	r2, r3
     b08:	2a000007 	bcs	b2c <gettoken+0x200>
     b0c:	e51b3008 	ldr	r3, [fp, #-8]
     b10:	e5d33000 	ldrb	r3, [r3]
     b14:	e1a01003 	mov	r1, r3
     b18:	e59f0028 	ldr	r0, [pc, #40]	@ b48 <gettoken+0x21c>
     b1c:	eb000341 	bl	1828 <strchr>
     b20:	e1a03000 	mov	r3, r0
     b24:	e3530000 	cmp	r3, #0
     b28:	1afffff0 	bne	af0 <gettoken+0x1c4>
     b2c:	e51b3010 	ldr	r3, [fp, #-16]
     b30:	e51b2008 	ldr	r2, [fp, #-8]
     b34:	e5832000 	str	r2, [r3]
     b38:	e51b300c 	ldr	r3, [fp, #-12]
     b3c:	e1a00003 	mov	r0, r3
     b40:	e24bd004 	sub	sp, fp, #4
     b44:	e8bd8800 	pop	{fp, pc}
     b48:	000025f4 	.word	0x000025f4
     b4c:	000025fc 	.word	0x000025fc

00000b50 <peek>:
     b50:	e92d4800 	push	{fp, lr}
     b54:	e28db004 	add	fp, sp, #4
     b58:	e24dd018 	sub	sp, sp, #24
     b5c:	e50b0010 	str	r0, [fp, #-16]
     b60:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     b64:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
     b68:	e51b3010 	ldr	r3, [fp, #-16]
     b6c:	e5933000 	ldr	r3, [r3]
     b70:	e50b3008 	str	r3, [fp, #-8]
     b74:	ea000002 	b	b84 <peek+0x34>
     b78:	e51b3008 	ldr	r3, [fp, #-8]
     b7c:	e2833001 	add	r3, r3, #1
     b80:	e50b3008 	str	r3, [fp, #-8]
     b84:	e51b2008 	ldr	r2, [fp, #-8]
     b88:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     b8c:	e1520003 	cmp	r2, r3
     b90:	2a000007 	bcs	bb4 <peek+0x64>
     b94:	e51b3008 	ldr	r3, [fp, #-8]
     b98:	e5d33000 	ldrb	r3, [r3]
     b9c:	e1a01003 	mov	r1, r3
     ba0:	e59f0060 	ldr	r0, [pc, #96]	@ c08 <peek+0xb8>
     ba4:	eb00031f 	bl	1828 <strchr>
     ba8:	e1a03000 	mov	r3, r0
     bac:	e3530000 	cmp	r3, #0
     bb0:	1afffff0 	bne	b78 <peek+0x28>
     bb4:	e51b3010 	ldr	r3, [fp, #-16]
     bb8:	e51b2008 	ldr	r2, [fp, #-8]
     bbc:	e5832000 	str	r2, [r3]
     bc0:	e51b3008 	ldr	r3, [fp, #-8]
     bc4:	e5d33000 	ldrb	r3, [r3]
     bc8:	e3530000 	cmp	r3, #0
     bcc:	0a000009 	beq	bf8 <peek+0xa8>
     bd0:	e51b3008 	ldr	r3, [fp, #-8]
     bd4:	e5d33000 	ldrb	r3, [r3]
     bd8:	e1a01003 	mov	r1, r3
     bdc:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
     be0:	eb000310 	bl	1828 <strchr>
     be4:	e1a03000 	mov	r3, r0
     be8:	e3530000 	cmp	r3, #0
     bec:	0a000001 	beq	bf8 <peek+0xa8>
     bf0:	e3a03001 	mov	r3, #1
     bf4:	ea000000 	b	bfc <peek+0xac>
     bf8:	e3a03000 	mov	r3, #0
     bfc:	e1a00003 	mov	r0, r3
     c00:	e24bd004 	sub	sp, fp, #4
     c04:	e8bd8800 	pop	{fp, pc}
     c08:	000025f4 	.word	0x000025f4

00000c0c <parsecmd>:
     c0c:	e92d4810 	push	{r4, fp, lr}
     c10:	e28db008 	add	fp, sp, #8
     c14:	e24dd014 	sub	sp, sp, #20
     c18:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     c1c:	e51b4018 	ldr	r4, [fp, #-24]	@ 0xffffffe8
     c20:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c24:	e1a00003 	mov	r0, r3
     c28:	eb0001ee 	bl	13e8 <strlen>
     c2c:	e1a03000 	mov	r3, r0
     c30:	e0843003 	add	r3, r4, r3
     c34:	e50b3010 	str	r3, [fp, #-16]
     c38:	e24b3018 	sub	r3, fp, #24
     c3c:	e51b1010 	ldr	r1, [fp, #-16]
     c40:	e1a00003 	mov	r0, r3
     c44:	eb000019 	bl	cb0 <parseline>
     c48:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
     c4c:	e24b3018 	sub	r3, fp, #24
     c50:	e59f204c 	ldr	r2, [pc, #76]	@ ca4 <parsecmd+0x98>
     c54:	e51b1010 	ldr	r1, [fp, #-16]
     c58:	e1a00003 	mov	r0, r3
     c5c:	ebffffbb 	bl	b50 <peek>
     c60:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c64:	e51b2010 	ldr	r2, [fp, #-16]
     c68:	e1520003 	cmp	r2, r3
     c6c:	0a000006 	beq	c8c <parsecmd+0x80>
     c70:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     c74:	e1a02003 	mov	r2, r3
     c78:	e59f1028 	ldr	r1, [pc, #40]	@ ca8 <parsecmd+0x9c>
     c7c:	e3a00002 	mov	r0, #2
     c80:	eb00043f 	bl	1d84 <printf>
     c84:	e59f0020 	ldr	r0, [pc, #32]	@ cac <parsecmd+0xa0>
     c88:	ebfffe92 	bl	6d8 <panic>
     c8c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
     c90:	eb00013c 	bl	1188 <nulterminate>
     c94:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     c98:	e1a00003 	mov	r0, r3
     c9c:	e24bd008 	sub	sp, fp, #8
     ca0:	e8bd8810 	pop	{r4, fp, pc}
     ca4:	0000251c 	.word	0x0000251c
     ca8:	00002520 	.word	0x00002520
     cac:	00002530 	.word	0x00002530

00000cb0 <parseline>:
     cb0:	e92d4800 	push	{fp, lr}
     cb4:	e28db004 	add	fp, sp, #4
     cb8:	e24dd010 	sub	sp, sp, #16
     cbc:	e50b0010 	str	r0, [fp, #-16]
     cc0:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     cc4:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     cc8:	e51b0010 	ldr	r0, [fp, #-16]
     ccc:	eb00002a 	bl	d7c <parsepipe>
     cd0:	e50b0008 	str	r0, [fp, #-8]
     cd4:	ea000007 	b	cf8 <parseline+0x48>
     cd8:	e3a03000 	mov	r3, #0
     cdc:	e3a02000 	mov	r2, #0
     ce0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     ce4:	e51b0010 	ldr	r0, [fp, #-16]
     ce8:	ebffff0f 	bl	92c <gettoken>
     cec:	e51b0008 	ldr	r0, [fp, #-8]
     cf0:	ebfffef8 	bl	8d8 <backcmd>
     cf4:	e50b0008 	str	r0, [fp, #-8]
     cf8:	e59f2074 	ldr	r2, [pc, #116]	@ d74 <parseline+0xc4>
     cfc:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     d00:	e51b0010 	ldr	r0, [fp, #-16]
     d04:	ebffff91 	bl	b50 <peek>
     d08:	e1a03000 	mov	r3, r0
     d0c:	e3530000 	cmp	r3, #0
     d10:	1afffff0 	bne	cd8 <parseline+0x28>
     d14:	e59f205c 	ldr	r2, [pc, #92]	@ d78 <parseline+0xc8>
     d18:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     d1c:	e51b0010 	ldr	r0, [fp, #-16]
     d20:	ebffff8a 	bl	b50 <peek>
     d24:	e1a03000 	mov	r3, r0
     d28:	e3530000 	cmp	r3, #0
     d2c:	0a00000c 	beq	d64 <parseline+0xb4>
     d30:	e3a03000 	mov	r3, #0
     d34:	e3a02000 	mov	r2, #0
     d38:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     d3c:	e51b0010 	ldr	r0, [fp, #-16]
     d40:	ebfffef9 	bl	92c <gettoken>
     d44:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     d48:	e51b0010 	ldr	r0, [fp, #-16]
     d4c:	ebffffd7 	bl	cb0 <parseline>
     d50:	e1a03000 	mov	r3, r0
     d54:	e1a01003 	mov	r1, r3
     d58:	e51b0008 	ldr	r0, [fp, #-8]
     d5c:	ebfffec4 	bl	874 <listcmd>
     d60:	e50b0008 	str	r0, [fp, #-8]
     d64:	e51b3008 	ldr	r3, [fp, #-8]
     d68:	e1a00003 	mov	r0, r3
     d6c:	e24bd004 	sub	sp, fp, #4
     d70:	e8bd8800 	pop	{fp, pc}
     d74:	00002538 	.word	0x00002538
     d78:	0000253c 	.word	0x0000253c

00000d7c <parsepipe>:
     d7c:	e92d4800 	push	{fp, lr}
     d80:	e28db004 	add	fp, sp, #4
     d84:	e24dd010 	sub	sp, sp, #16
     d88:	e50b0010 	str	r0, [fp, #-16]
     d8c:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     d90:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     d94:	e51b0010 	ldr	r0, [fp, #-16]
     d98:	eb000097 	bl	ffc <parseexec>
     d9c:	e50b0008 	str	r0, [fp, #-8]
     da0:	e59f2058 	ldr	r2, [pc, #88]	@ e00 <parsepipe+0x84>
     da4:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     da8:	e51b0010 	ldr	r0, [fp, #-16]
     dac:	ebffff67 	bl	b50 <peek>
     db0:	e1a03000 	mov	r3, r0
     db4:	e3530000 	cmp	r3, #0
     db8:	0a00000c 	beq	df0 <parsepipe+0x74>
     dbc:	e3a03000 	mov	r3, #0
     dc0:	e3a02000 	mov	r2, #0
     dc4:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     dc8:	e51b0010 	ldr	r0, [fp, #-16]
     dcc:	ebfffed6 	bl	92c <gettoken>
     dd0:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     dd4:	e51b0010 	ldr	r0, [fp, #-16]
     dd8:	ebffffe7 	bl	d7c <parsepipe>
     ddc:	e1a03000 	mov	r3, r0
     de0:	e1a01003 	mov	r1, r3
     de4:	e51b0008 	ldr	r0, [fp, #-8]
     de8:	ebfffe88 	bl	810 <pipecmd>
     dec:	e50b0008 	str	r0, [fp, #-8]
     df0:	e51b3008 	ldr	r3, [fp, #-8]
     df4:	e1a00003 	mov	r0, r3
     df8:	e24bd004 	sub	sp, fp, #4
     dfc:	e8bd8800 	pop	{fp, pc}
     e00:	00002540 	.word	0x00002540

00000e04 <parseredirs>:
     e04:	e92d4800 	push	{fp, lr}
     e08:	e28db004 	add	fp, sp, #4
     e0c:	e24dd028 	sub	sp, sp, #40	@ 0x28
     e10:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     e14:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
     e18:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
     e1c:	ea000036 	b	efc <parseredirs+0xf8>
     e20:	e3a03000 	mov	r3, #0
     e24:	e3a02000 	mov	r2, #0
     e28:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
     e2c:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
     e30:	ebfffebd 	bl	92c <gettoken>
     e34:	e50b0008 	str	r0, [fp, #-8]
     e38:	e24b3010 	sub	r3, fp, #16
     e3c:	e24b200c 	sub	r2, fp, #12
     e40:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
     e44:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
     e48:	ebfffeb7 	bl	92c <gettoken>
     e4c:	e1a03000 	mov	r3, r0
     e50:	e3530061 	cmp	r3, #97	@ 0x61
     e54:	0a000001 	beq	e60 <parseredirs+0x5c>
     e58:	e59f00c8 	ldr	r0, [pc, #200]	@ f28 <parseredirs+0x124>
     e5c:	ebfffe1d 	bl	6d8 <panic>
     e60:	e51b3008 	ldr	r3, [fp, #-8]
     e64:	e353003e 	cmp	r3, #62	@ 0x3e
     e68:	0a000011 	beq	eb4 <parseredirs+0xb0>
     e6c:	e51b3008 	ldr	r3, [fp, #-8]
     e70:	e353003e 	cmp	r3, #62	@ 0x3e
     e74:	ca000020 	bgt	efc <parseredirs+0xf8>
     e78:	e51b3008 	ldr	r3, [fp, #-8]
     e7c:	e353002b 	cmp	r3, #43	@ 0x2b
     e80:	0a000014 	beq	ed8 <parseredirs+0xd4>
     e84:	e51b3008 	ldr	r3, [fp, #-8]
     e88:	e353003c 	cmp	r3, #60	@ 0x3c
     e8c:	1a00001a 	bne	efc <parseredirs+0xf8>
     e90:	e51b100c 	ldr	r1, [fp, #-12]
     e94:	e51b2010 	ldr	r2, [fp, #-16]
     e98:	e3a03000 	mov	r3, #0
     e9c:	e58d3000 	str	r3, [sp]
     ea0:	e3a03000 	mov	r3, #0
     ea4:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
     ea8:	ebfffe34 	bl	780 <redircmd>
     eac:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     eb0:	ea000011 	b	efc <parseredirs+0xf8>
     eb4:	e51b100c 	ldr	r1, [fp, #-12]
     eb8:	e51b2010 	ldr	r2, [fp, #-16]
     ebc:	e3a03001 	mov	r3, #1
     ec0:	e58d3000 	str	r3, [sp]
     ec4:	e59f3060 	ldr	r3, [pc, #96]	@ f2c <parseredirs+0x128>
     ec8:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
     ecc:	ebfffe2b 	bl	780 <redircmd>
     ed0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     ed4:	ea000008 	b	efc <parseredirs+0xf8>
     ed8:	e51b100c 	ldr	r1, [fp, #-12]
     edc:	e51b2010 	ldr	r2, [fp, #-16]
     ee0:	e3a03001 	mov	r3, #1
     ee4:	e58d3000 	str	r3, [sp]
     ee8:	e59f303c 	ldr	r3, [pc, #60]	@ f2c <parseredirs+0x128>
     eec:	e51b0018 	ldr	r0, [fp, #-24]	@ 0xffffffe8
     ef0:	ebfffe22 	bl	780 <redircmd>
     ef4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     ef8:	e1a00000 	nop			@ (mov r0, r0)
     efc:	e59f202c 	ldr	r2, [pc, #44]	@ f30 <parseredirs+0x12c>
     f00:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
     f04:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
     f08:	ebffff10 	bl	b50 <peek>
     f0c:	e1a03000 	mov	r3, r0
     f10:	e3530000 	cmp	r3, #0
     f14:	1affffc1 	bne	e20 <parseredirs+0x1c>
     f18:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     f1c:	e1a00003 	mov	r0, r3
     f20:	e24bd004 	sub	sp, fp, #4
     f24:	e8bd8800 	pop	{fp, pc}
     f28:	00002544 	.word	0x00002544
     f2c:	00000201 	.word	0x00000201
     f30:	00002564 	.word	0x00002564

00000f34 <parseblock>:
     f34:	e92d4800 	push	{fp, lr}
     f38:	e28db004 	add	fp, sp, #4
     f3c:	e24dd010 	sub	sp, sp, #16
     f40:	e50b0010 	str	r0, [fp, #-16]
     f44:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
     f48:	e59f209c 	ldr	r2, [pc, #156]	@ fec <parseblock+0xb8>
     f4c:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     f50:	e51b0010 	ldr	r0, [fp, #-16]
     f54:	ebfffefd 	bl	b50 <peek>
     f58:	e1a03000 	mov	r3, r0
     f5c:	e3530000 	cmp	r3, #0
     f60:	1a000001 	bne	f6c <parseblock+0x38>
     f64:	e59f0084 	ldr	r0, [pc, #132]	@ ff0 <parseblock+0xbc>
     f68:	ebfffdda 	bl	6d8 <panic>
     f6c:	e3a03000 	mov	r3, #0
     f70:	e3a02000 	mov	r2, #0
     f74:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     f78:	e51b0010 	ldr	r0, [fp, #-16]
     f7c:	ebfffe6a 	bl	92c <gettoken>
     f80:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     f84:	e51b0010 	ldr	r0, [fp, #-16]
     f88:	ebffff48 	bl	cb0 <parseline>
     f8c:	e50b0008 	str	r0, [fp, #-8]
     f90:	e59f205c 	ldr	r2, [pc, #92]	@ ff4 <parseblock+0xc0>
     f94:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     f98:	e51b0010 	ldr	r0, [fp, #-16]
     f9c:	ebfffeeb 	bl	b50 <peek>
     fa0:	e1a03000 	mov	r3, r0
     fa4:	e3530000 	cmp	r3, #0
     fa8:	1a000001 	bne	fb4 <parseblock+0x80>
     fac:	e59f0044 	ldr	r0, [pc, #68]	@ ff8 <parseblock+0xc4>
     fb0:	ebfffdc8 	bl	6d8 <panic>
     fb4:	e3a03000 	mov	r3, #0
     fb8:	e3a02000 	mov	r2, #0
     fbc:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
     fc0:	e51b0010 	ldr	r0, [fp, #-16]
     fc4:	ebfffe58 	bl	92c <gettoken>
     fc8:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     fcc:	e51b1010 	ldr	r1, [fp, #-16]
     fd0:	e51b0008 	ldr	r0, [fp, #-8]
     fd4:	ebffff8a 	bl	e04 <parseredirs>
     fd8:	e50b0008 	str	r0, [fp, #-8]
     fdc:	e51b3008 	ldr	r3, [fp, #-8]
     fe0:	e1a00003 	mov	r0, r3
     fe4:	e24bd004 	sub	sp, fp, #4
     fe8:	e8bd8800 	pop	{fp, pc}
     fec:	00002568 	.word	0x00002568
     ff0:	0000256c 	.word	0x0000256c
     ff4:	00002578 	.word	0x00002578
     ff8:	0000257c 	.word	0x0000257c

00000ffc <parseexec>:
     ffc:	e92d4800 	push	{fp, lr}
    1000:	e28db004 	add	fp, sp, #4
    1004:	e24dd020 	sub	sp, sp, #32
    1008:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
    100c:	e50b1024 	str	r1, [fp, #-36]	@ 0xffffffdc
    1010:	e59f2160 	ldr	r2, [pc, #352]	@ 1178 <parseexec+0x17c>
    1014:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
    1018:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
    101c:	ebfffecb 	bl	b50 <peek>
    1020:	e1a03000 	mov	r3, r0
    1024:	e3530000 	cmp	r3, #0
    1028:	0a000004 	beq	1040 <parseexec+0x44>
    102c:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
    1030:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
    1034:	ebffffbe 	bl	f34 <parseblock>
    1038:	e1a03000 	mov	r3, r0
    103c:	ea00004a 	b	116c <parseexec+0x170>
    1040:	ebfffdbd 	bl	73c <execcmd>
    1044:	e50b000c 	str	r0, [fp, #-12]
    1048:	e51b300c 	ldr	r3, [fp, #-12]
    104c:	e50b3010 	str	r3, [fp, #-16]
    1050:	e3a03000 	mov	r3, #0
    1054:	e50b3008 	str	r3, [fp, #-8]
    1058:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
    105c:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
    1060:	e51b000c 	ldr	r0, [fp, #-12]
    1064:	ebffff66 	bl	e04 <parseredirs>
    1068:	e50b000c 	str	r0, [fp, #-12]
    106c:	ea000027 	b	1110 <parseexec+0x114>
    1070:	e24b301c 	sub	r3, fp, #28
    1074:	e24b2018 	sub	r2, fp, #24
    1078:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
    107c:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
    1080:	ebfffe29 	bl	92c <gettoken>
    1084:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
    1088:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    108c:	e3530000 	cmp	r3, #0
    1090:	0a000026 	beq	1130 <parseexec+0x134>
    1094:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1098:	e3530061 	cmp	r3, #97	@ 0x61
    109c:	0a000001 	beq	10a8 <parseexec+0xac>
    10a0:	e59f00d4 	ldr	r0, [pc, #212]	@ 117c <parseexec+0x180>
    10a4:	ebfffd8b 	bl	6d8 <panic>
    10a8:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
    10ac:	e51b1010 	ldr	r1, [fp, #-16]
    10b0:	e51b3008 	ldr	r3, [fp, #-8]
    10b4:	e1a03103 	lsl	r3, r3, #2
    10b8:	e0813003 	add	r3, r1, r3
    10bc:	e5832004 	str	r2, [r3, #4]
    10c0:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
    10c4:	e51b1010 	ldr	r1, [fp, #-16]
    10c8:	e51b3008 	ldr	r3, [fp, #-8]
    10cc:	e283300a 	add	r3, r3, #10
    10d0:	e1a03103 	lsl	r3, r3, #2
    10d4:	e0813003 	add	r3, r1, r3
    10d8:	e5832004 	str	r2, [r3, #4]
    10dc:	e51b3008 	ldr	r3, [fp, #-8]
    10e0:	e2833001 	add	r3, r3, #1
    10e4:	e50b3008 	str	r3, [fp, #-8]
    10e8:	e51b3008 	ldr	r3, [fp, #-8]
    10ec:	e3530009 	cmp	r3, #9
    10f0:	da000001 	ble	10fc <parseexec+0x100>
    10f4:	e59f0084 	ldr	r0, [pc, #132]	@ 1180 <parseexec+0x184>
    10f8:	ebfffd76 	bl	6d8 <panic>
    10fc:	e51b2024 	ldr	r2, [fp, #-36]	@ 0xffffffdc
    1100:	e51b1020 	ldr	r1, [fp, #-32]	@ 0xffffffe0
    1104:	e51b000c 	ldr	r0, [fp, #-12]
    1108:	ebffff3d 	bl	e04 <parseredirs>
    110c:	e50b000c 	str	r0, [fp, #-12]
    1110:	e59f206c 	ldr	r2, [pc, #108]	@ 1184 <parseexec+0x188>
    1114:	e51b1024 	ldr	r1, [fp, #-36]	@ 0xffffffdc
    1118:	e51b0020 	ldr	r0, [fp, #-32]	@ 0xffffffe0
    111c:	ebfffe8b 	bl	b50 <peek>
    1120:	e1a03000 	mov	r3, r0
    1124:	e3530000 	cmp	r3, #0
    1128:	0affffd0 	beq	1070 <parseexec+0x74>
    112c:	ea000000 	b	1134 <parseexec+0x138>
    1130:	e1a00000 	nop			@ (mov r0, r0)
    1134:	e51b2010 	ldr	r2, [fp, #-16]
    1138:	e51b3008 	ldr	r3, [fp, #-8]
    113c:	e1a03103 	lsl	r3, r3, #2
    1140:	e0823003 	add	r3, r2, r3
    1144:	e3a02000 	mov	r2, #0
    1148:	e5832004 	str	r2, [r3, #4]
    114c:	e51b2010 	ldr	r2, [fp, #-16]
    1150:	e51b3008 	ldr	r3, [fp, #-8]
    1154:	e283300a 	add	r3, r3, #10
    1158:	e1a03103 	lsl	r3, r3, #2
    115c:	e0823003 	add	r3, r2, r3
    1160:	e3a02000 	mov	r2, #0
    1164:	e5832004 	str	r2, [r3, #4]
    1168:	e51b300c 	ldr	r3, [fp, #-12]
    116c:	e1a00003 	mov	r0, r3
    1170:	e24bd004 	sub	sp, fp, #4
    1174:	e8bd8800 	pop	{fp, pc}
    1178:	00002568 	.word	0x00002568
    117c:	00002530 	.word	0x00002530
    1180:	00002590 	.word	0x00002590
    1184:	000025a0 	.word	0x000025a0

00001188 <nulterminate>:
    1188:	e92d4800 	push	{fp, lr}
    118c:	e28db004 	add	fp, sp, #4
    1190:	e24dd020 	sub	sp, sp, #32
    1194:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
    1198:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    119c:	e3530000 	cmp	r3, #0
    11a0:	1a000001 	bne	11ac <nulterminate+0x24>
    11a4:	e3a03000 	mov	r3, #0
    11a8:	ea000053 	b	12fc <nulterminate+0x174>
    11ac:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    11b0:	e5933000 	ldr	r3, [r3]
    11b4:	e3530005 	cmp	r3, #5
    11b8:	0a000047 	beq	12dc <nulterminate+0x154>
    11bc:	e3530005 	cmp	r3, #5
    11c0:	ca00004c 	bgt	12f8 <nulterminate+0x170>
    11c4:	e3530004 	cmp	r3, #4
    11c8:	0a000038 	beq	12b0 <nulterminate+0x128>
    11cc:	e3530004 	cmp	r3, #4
    11d0:	ca000048 	bgt	12f8 <nulterminate+0x170>
    11d4:	e3530003 	cmp	r3, #3
    11d8:	0a000029 	beq	1284 <nulterminate+0xfc>
    11dc:	e3530003 	cmp	r3, #3
    11e0:	ca000044 	bgt	12f8 <nulterminate+0x170>
    11e4:	e3530001 	cmp	r3, #1
    11e8:	0a000002 	beq	11f8 <nulterminate+0x70>
    11ec:	e3530002 	cmp	r3, #2
    11f0:	0a000018 	beq	1258 <nulterminate+0xd0>
    11f4:	ea00003f 	b	12f8 <nulterminate+0x170>
    11f8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    11fc:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
    1200:	e3a03000 	mov	r3, #0
    1204:	e50b3008 	str	r3, [fp, #-8]
    1208:	ea00000a 	b	1238 <nulterminate+0xb0>
    120c:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
    1210:	e51b3008 	ldr	r3, [fp, #-8]
    1214:	e283300a 	add	r3, r3, #10
    1218:	e1a03103 	lsl	r3, r3, #2
    121c:	e0823003 	add	r3, r2, r3
    1220:	e5933004 	ldr	r3, [r3, #4]
    1224:	e3a02000 	mov	r2, #0
    1228:	e5c32000 	strb	r2, [r3]
    122c:	e51b3008 	ldr	r3, [fp, #-8]
    1230:	e2833001 	add	r3, r3, #1
    1234:	e50b3008 	str	r3, [fp, #-8]
    1238:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
    123c:	e51b3008 	ldr	r3, [fp, #-8]
    1240:	e1a03103 	lsl	r3, r3, #2
    1244:	e0823003 	add	r3, r2, r3
    1248:	e5933004 	ldr	r3, [r3, #4]
    124c:	e3530000 	cmp	r3, #0
    1250:	1affffed 	bne	120c <nulterminate+0x84>
    1254:	ea000027 	b	12f8 <nulterminate+0x170>
    1258:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    125c:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    1260:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1264:	e5933004 	ldr	r3, [r3, #4]
    1268:	e1a00003 	mov	r0, r3
    126c:	ebffffc5 	bl	1188 <nulterminate>
    1270:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1274:	e593300c 	ldr	r3, [r3, #12]
    1278:	e3a02000 	mov	r2, #0
    127c:	e5c32000 	strb	r2, [r3]
    1280:	ea00001c 	b	12f8 <nulterminate+0x170>
    1284:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1288:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    128c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1290:	e5933004 	ldr	r3, [r3, #4]
    1294:	e1a00003 	mov	r0, r3
    1298:	ebffffba 	bl	1188 <nulterminate>
    129c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    12a0:	e5933008 	ldr	r3, [r3, #8]
    12a4:	e1a00003 	mov	r0, r3
    12a8:	ebffffb6 	bl	1188 <nulterminate>
    12ac:	ea000011 	b	12f8 <nulterminate+0x170>
    12b0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    12b4:	e50b3010 	str	r3, [fp, #-16]
    12b8:	e51b3010 	ldr	r3, [fp, #-16]
    12bc:	e5933004 	ldr	r3, [r3, #4]
    12c0:	e1a00003 	mov	r0, r3
    12c4:	ebffffaf 	bl	1188 <nulterminate>
    12c8:	e51b3010 	ldr	r3, [fp, #-16]
    12cc:	e5933008 	ldr	r3, [r3, #8]
    12d0:	e1a00003 	mov	r0, r3
    12d4:	ebffffab 	bl	1188 <nulterminate>
    12d8:	ea000006 	b	12f8 <nulterminate+0x170>
    12dc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    12e0:	e50b300c 	str	r3, [fp, #-12]
    12e4:	e51b300c 	ldr	r3, [fp, #-12]
    12e8:	e5933004 	ldr	r3, [r3, #4]
    12ec:	e1a00003 	mov	r0, r3
    12f0:	ebffffa4 	bl	1188 <nulterminate>
    12f4:	e1a00000 	nop			@ (mov r0, r0)
    12f8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    12fc:	e1a00003 	mov	r0, r3
    1300:	e24bd004 	sub	sp, fp, #4
    1304:	e8bd8800 	pop	{fp, pc}

00001308 <strcpy>:
    1308:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    130c:	e28db000 	add	fp, sp, #0
    1310:	e24dd014 	sub	sp, sp, #20
    1314:	e50b0010 	str	r0, [fp, #-16]
    1318:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    131c:	e51b3010 	ldr	r3, [fp, #-16]
    1320:	e50b3008 	str	r3, [fp, #-8]
    1324:	e1a00000 	nop			@ (mov r0, r0)
    1328:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
    132c:	e2823001 	add	r3, r2, #1
    1330:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    1334:	e51b3010 	ldr	r3, [fp, #-16]
    1338:	e2831001 	add	r1, r3, #1
    133c:	e50b1010 	str	r1, [fp, #-16]
    1340:	e5d22000 	ldrb	r2, [r2]
    1344:	e5c32000 	strb	r2, [r3]
    1348:	e5d33000 	ldrb	r3, [r3]
    134c:	e3530000 	cmp	r3, #0
    1350:	1afffff4 	bne	1328 <strcpy+0x20>
    1354:	e51b3008 	ldr	r3, [fp, #-8]
    1358:	e1a00003 	mov	r0, r3
    135c:	e28bd000 	add	sp, fp, #0
    1360:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1364:	e12fff1e 	bx	lr

00001368 <strcmp>:
    1368:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    136c:	e28db000 	add	fp, sp, #0
    1370:	e24dd00c 	sub	sp, sp, #12
    1374:	e50b0008 	str	r0, [fp, #-8]
    1378:	e50b100c 	str	r1, [fp, #-12]
    137c:	ea000005 	b	1398 <strcmp+0x30>
    1380:	e51b3008 	ldr	r3, [fp, #-8]
    1384:	e2833001 	add	r3, r3, #1
    1388:	e50b3008 	str	r3, [fp, #-8]
    138c:	e51b300c 	ldr	r3, [fp, #-12]
    1390:	e2833001 	add	r3, r3, #1
    1394:	e50b300c 	str	r3, [fp, #-12]
    1398:	e51b3008 	ldr	r3, [fp, #-8]
    139c:	e5d33000 	ldrb	r3, [r3]
    13a0:	e3530000 	cmp	r3, #0
    13a4:	0a000005 	beq	13c0 <strcmp+0x58>
    13a8:	e51b3008 	ldr	r3, [fp, #-8]
    13ac:	e5d32000 	ldrb	r2, [r3]
    13b0:	e51b300c 	ldr	r3, [fp, #-12]
    13b4:	e5d33000 	ldrb	r3, [r3]
    13b8:	e1520003 	cmp	r2, r3
    13bc:	0affffef 	beq	1380 <strcmp+0x18>
    13c0:	e51b3008 	ldr	r3, [fp, #-8]
    13c4:	e5d33000 	ldrb	r3, [r3]
    13c8:	e1a02003 	mov	r2, r3
    13cc:	e51b300c 	ldr	r3, [fp, #-12]
    13d0:	e5d33000 	ldrb	r3, [r3]
    13d4:	e0423003 	sub	r3, r2, r3
    13d8:	e1a00003 	mov	r0, r3
    13dc:	e28bd000 	add	sp, fp, #0
    13e0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    13e4:	e12fff1e 	bx	lr

000013e8 <strlen>:
    13e8:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    13ec:	e28db000 	add	fp, sp, #0
    13f0:	e24dd014 	sub	sp, sp, #20
    13f4:	e50b0010 	str	r0, [fp, #-16]
    13f8:	e3a03000 	mov	r3, #0
    13fc:	e50b3008 	str	r3, [fp, #-8]
    1400:	ea000002 	b	1410 <strlen+0x28>
    1404:	e51b3008 	ldr	r3, [fp, #-8]
    1408:	e2833001 	add	r3, r3, #1
    140c:	e50b3008 	str	r3, [fp, #-8]
    1410:	e51b3008 	ldr	r3, [fp, #-8]
    1414:	e51b2010 	ldr	r2, [fp, #-16]
    1418:	e0823003 	add	r3, r2, r3
    141c:	e5d33000 	ldrb	r3, [r3]
    1420:	e3530000 	cmp	r3, #0
    1424:	1afffff6 	bne	1404 <strlen+0x1c>
    1428:	e51b3008 	ldr	r3, [fp, #-8]
    142c:	e1a00003 	mov	r0, r3
    1430:	e28bd000 	add	sp, fp, #0
    1434:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1438:	e12fff1e 	bx	lr

0000143c <memset>:
    143c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1440:	e28db000 	add	fp, sp, #0
    1444:	e24dd024 	sub	sp, sp, #36	@ 0x24
    1448:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    144c:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
    1450:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
    1454:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1458:	e50b3008 	str	r3, [fp, #-8]
    145c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1460:	e54b300d 	strb	r3, [fp, #-13]
    1464:	e55b200d 	ldrb	r2, [fp, #-13]
    1468:	e1a03002 	mov	r3, r2
    146c:	e1a03403 	lsl	r3, r3, #8
    1470:	e0833002 	add	r3, r3, r2
    1474:	e1a03803 	lsl	r3, r3, #16
    1478:	e1a02003 	mov	r2, r3
    147c:	e55b300d 	ldrb	r3, [fp, #-13]
    1480:	e1a03403 	lsl	r3, r3, #8
    1484:	e1822003 	orr	r2, r2, r3
    1488:	e55b300d 	ldrb	r3, [fp, #-13]
    148c:	e1823003 	orr	r3, r2, r3
    1490:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    1494:	ea000008 	b	14bc <memset+0x80>
    1498:	e51b3008 	ldr	r3, [fp, #-8]
    149c:	e55b200d 	ldrb	r2, [fp, #-13]
    14a0:	e5c32000 	strb	r2, [r3]
    14a4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    14a8:	e2433001 	sub	r3, r3, #1
    14ac:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
    14b0:	e51b3008 	ldr	r3, [fp, #-8]
    14b4:	e2833001 	add	r3, r3, #1
    14b8:	e50b3008 	str	r3, [fp, #-8]
    14bc:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    14c0:	e3530000 	cmp	r3, #0
    14c4:	0a000003 	beq	14d8 <memset+0x9c>
    14c8:	e51b3008 	ldr	r3, [fp, #-8]
    14cc:	e2033003 	and	r3, r3, #3
    14d0:	e3530000 	cmp	r3, #0
    14d4:	1affffef 	bne	1498 <memset+0x5c>
    14d8:	e51b3008 	ldr	r3, [fp, #-8]
    14dc:	e50b300c 	str	r3, [fp, #-12]
    14e0:	ea000008 	b	1508 <memset+0xcc>
    14e4:	e51b300c 	ldr	r3, [fp, #-12]
    14e8:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
    14ec:	e5832000 	str	r2, [r3]
    14f0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    14f4:	e2433004 	sub	r3, r3, #4
    14f8:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
    14fc:	e51b300c 	ldr	r3, [fp, #-12]
    1500:	e2833004 	add	r3, r3, #4
    1504:	e50b300c 	str	r3, [fp, #-12]
    1508:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    150c:	e3530003 	cmp	r3, #3
    1510:	8afffff3 	bhi	14e4 <memset+0xa8>
    1514:	e51b300c 	ldr	r3, [fp, #-12]
    1518:	e50b3008 	str	r3, [fp, #-8]
    151c:	ea000008 	b	1544 <memset+0x108>
    1520:	e51b3008 	ldr	r3, [fp, #-8]
    1524:	e55b200d 	ldrb	r2, [fp, #-13]
    1528:	e5c32000 	strb	r2, [r3]
    152c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1530:	e2433001 	sub	r3, r3, #1
    1534:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
    1538:	e51b3008 	ldr	r3, [fp, #-8]
    153c:	e2833001 	add	r3, r3, #1
    1540:	e50b3008 	str	r3, [fp, #-8]
    1544:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1548:	e3530000 	cmp	r3, #0
    154c:	1afffff3 	bne	1520 <memset+0xe4>
    1550:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1554:	e1a00003 	mov	r0, r3
    1558:	e28bd000 	add	sp, fp, #0
    155c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1560:	e12fff1e 	bx	lr

00001564 <gets>:
    1564:	e92d4800 	push	{fp, lr}
    1568:	e28db004 	add	fp, sp, #4
    156c:	e24dd018 	sub	sp, sp, #24
    1570:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    1574:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
    1578:	e3a03000 	mov	r3, #0
    157c:	e50b3008 	str	r3, [fp, #-8]
    1580:	ea000016 	b	15e0 <gets+0x7c>
    1584:	e24b300d 	sub	r3, fp, #13
    1588:	e3a02001 	mov	r2, #1
    158c:	e1a01003 	mov	r1, r3
    1590:	e3a00000 	mov	r0, #0
    1594:	eb0000e1 	bl	1920 <read>
    1598:	e50b000c 	str	r0, [fp, #-12]
    159c:	e51b300c 	ldr	r3, [fp, #-12]
    15a0:	e3530000 	cmp	r3, #0
    15a4:	da000013 	ble	15f8 <gets+0x94>
    15a8:	e51b3008 	ldr	r3, [fp, #-8]
    15ac:	e2832001 	add	r2, r3, #1
    15b0:	e50b2008 	str	r2, [fp, #-8]
    15b4:	e1a02003 	mov	r2, r3
    15b8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    15bc:	e0833002 	add	r3, r3, r2
    15c0:	e55b200d 	ldrb	r2, [fp, #-13]
    15c4:	e5c32000 	strb	r2, [r3]
    15c8:	e55b300d 	ldrb	r3, [fp, #-13]
    15cc:	e353000a 	cmp	r3, #10
    15d0:	0a000009 	beq	15fc <gets+0x98>
    15d4:	e55b300d 	ldrb	r3, [fp, #-13]
    15d8:	e353000d 	cmp	r3, #13
    15dc:	0a000006 	beq	15fc <gets+0x98>
    15e0:	e51b3008 	ldr	r3, [fp, #-8]
    15e4:	e2833001 	add	r3, r3, #1
    15e8:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
    15ec:	e1520003 	cmp	r2, r3
    15f0:	caffffe3 	bgt	1584 <gets+0x20>
    15f4:	ea000000 	b	15fc <gets+0x98>
    15f8:	e1a00000 	nop			@ (mov r0, r0)
    15fc:	e51b3008 	ldr	r3, [fp, #-8]
    1600:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
    1604:	e0823003 	add	r3, r2, r3
    1608:	e3a02000 	mov	r2, #0
    160c:	e5c32000 	strb	r2, [r3]
    1610:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1614:	e1a00003 	mov	r0, r3
    1618:	e24bd004 	sub	sp, fp, #4
    161c:	e8bd8800 	pop	{fp, pc}

00001620 <stat>:
    1620:	e92d4800 	push	{fp, lr}
    1624:	e28db004 	add	fp, sp, #4
    1628:	e24dd010 	sub	sp, sp, #16
    162c:	e50b0010 	str	r0, [fp, #-16]
    1630:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    1634:	e3a01000 	mov	r1, #0
    1638:	e51b0010 	ldr	r0, [fp, #-16]
    163c:	eb0000e4 	bl	19d4 <open>
    1640:	e50b0008 	str	r0, [fp, #-8]
    1644:	e51b3008 	ldr	r3, [fp, #-8]
    1648:	e3530000 	cmp	r3, #0
    164c:	aa000001 	bge	1658 <stat+0x38>
    1650:	e3e03000 	mvn	r3, #0
    1654:	ea000006 	b	1674 <stat+0x54>
    1658:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    165c:	e51b0008 	ldr	r0, [fp, #-8]
    1660:	eb0000f6 	bl	1a40 <fstat>
    1664:	e50b000c 	str	r0, [fp, #-12]
    1668:	e51b0008 	ldr	r0, [fp, #-8]
    166c:	eb0000bd 	bl	1968 <close>
    1670:	e51b300c 	ldr	r3, [fp, #-12]
    1674:	e1a00003 	mov	r0, r3
    1678:	e24bd004 	sub	sp, fp, #4
    167c:	e8bd8800 	pop	{fp, pc}

00001680 <atoi>:
    1680:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1684:	e28db000 	add	fp, sp, #0
    1688:	e24dd014 	sub	sp, sp, #20
    168c:	e50b0010 	str	r0, [fp, #-16]
    1690:	e3a03000 	mov	r3, #0
    1694:	e50b3008 	str	r3, [fp, #-8]
    1698:	ea00000c 	b	16d0 <atoi+0x50>
    169c:	e51b2008 	ldr	r2, [fp, #-8]
    16a0:	e1a03002 	mov	r3, r2
    16a4:	e1a03103 	lsl	r3, r3, #2
    16a8:	e0833002 	add	r3, r3, r2
    16ac:	e1a03083 	lsl	r3, r3, #1
    16b0:	e1a01003 	mov	r1, r3
    16b4:	e51b3010 	ldr	r3, [fp, #-16]
    16b8:	e2832001 	add	r2, r3, #1
    16bc:	e50b2010 	str	r2, [fp, #-16]
    16c0:	e5d33000 	ldrb	r3, [r3]
    16c4:	e0813003 	add	r3, r1, r3
    16c8:	e2433030 	sub	r3, r3, #48	@ 0x30
    16cc:	e50b3008 	str	r3, [fp, #-8]
    16d0:	e51b3010 	ldr	r3, [fp, #-16]
    16d4:	e5d33000 	ldrb	r3, [r3]
    16d8:	e353002f 	cmp	r3, #47	@ 0x2f
    16dc:	9a000003 	bls	16f0 <atoi+0x70>
    16e0:	e51b3010 	ldr	r3, [fp, #-16]
    16e4:	e5d33000 	ldrb	r3, [r3]
    16e8:	e3530039 	cmp	r3, #57	@ 0x39
    16ec:	9affffea 	bls	169c <atoi+0x1c>
    16f0:	e51b3008 	ldr	r3, [fp, #-8]
    16f4:	e1a00003 	mov	r0, r3
    16f8:	e28bd000 	add	sp, fp, #0
    16fc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1700:	e12fff1e 	bx	lr

00001704 <memmove>:
    1704:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1708:	e28db000 	add	fp, sp, #0
    170c:	e24dd01c 	sub	sp, sp, #28
    1710:	e50b0010 	str	r0, [fp, #-16]
    1714:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    1718:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
    171c:	e51b3010 	ldr	r3, [fp, #-16]
    1720:	e50b3008 	str	r3, [fp, #-8]
    1724:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1728:	e50b300c 	str	r3, [fp, #-12]
    172c:	ea000007 	b	1750 <memmove+0x4c>
    1730:	e51b200c 	ldr	r2, [fp, #-12]
    1734:	e2823001 	add	r3, r2, #1
    1738:	e50b300c 	str	r3, [fp, #-12]
    173c:	e51b3008 	ldr	r3, [fp, #-8]
    1740:	e2831001 	add	r1, r3, #1
    1744:	e50b1008 	str	r1, [fp, #-8]
    1748:	e5d22000 	ldrb	r2, [r2]
    174c:	e5c32000 	strb	r2, [r3]
    1750:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1754:	e2432001 	sub	r2, r3, #1
    1758:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
    175c:	e3530000 	cmp	r3, #0
    1760:	cafffff2 	bgt	1730 <memmove+0x2c>
    1764:	e51b3010 	ldr	r3, [fp, #-16]
    1768:	e1a00003 	mov	r0, r3
    176c:	e28bd000 	add	sp, fp, #0
    1770:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1774:	e12fff1e 	bx	lr

00001778 <strncmp>:
    1778:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    177c:	e28db000 	add	fp, sp, #0
    1780:	e24dd014 	sub	sp, sp, #20
    1784:	e50b0008 	str	r0, [fp, #-8]
    1788:	e50b100c 	str	r1, [fp, #-12]
    178c:	e50b2010 	str	r2, [fp, #-16]
    1790:	ea000008 	b	17b8 <strncmp+0x40>
    1794:	e51b3010 	ldr	r3, [fp, #-16]
    1798:	e2433001 	sub	r3, r3, #1
    179c:	e50b3010 	str	r3, [fp, #-16]
    17a0:	e51b3008 	ldr	r3, [fp, #-8]
    17a4:	e2833001 	add	r3, r3, #1
    17a8:	e50b3008 	str	r3, [fp, #-8]
    17ac:	e51b300c 	ldr	r3, [fp, #-12]
    17b0:	e2833001 	add	r3, r3, #1
    17b4:	e50b300c 	str	r3, [fp, #-12]
    17b8:	e51b3010 	ldr	r3, [fp, #-16]
    17bc:	e3530000 	cmp	r3, #0
    17c0:	0a000009 	beq	17ec <strncmp+0x74>
    17c4:	e51b3008 	ldr	r3, [fp, #-8]
    17c8:	e5d33000 	ldrb	r3, [r3]
    17cc:	e3530000 	cmp	r3, #0
    17d0:	0a000005 	beq	17ec <strncmp+0x74>
    17d4:	e51b3008 	ldr	r3, [fp, #-8]
    17d8:	e5d32000 	ldrb	r2, [r3]
    17dc:	e51b300c 	ldr	r3, [fp, #-12]
    17e0:	e5d33000 	ldrb	r3, [r3]
    17e4:	e1520003 	cmp	r2, r3
    17e8:	0affffe9 	beq	1794 <strncmp+0x1c>
    17ec:	e51b3010 	ldr	r3, [fp, #-16]
    17f0:	e3530000 	cmp	r3, #0
    17f4:	1a000001 	bne	1800 <strncmp+0x88>
    17f8:	e3a03000 	mov	r3, #0
    17fc:	ea000005 	b	1818 <strncmp+0xa0>
    1800:	e51b3008 	ldr	r3, [fp, #-8]
    1804:	e5d33000 	ldrb	r3, [r3]
    1808:	e1a02003 	mov	r2, r3
    180c:	e51b300c 	ldr	r3, [fp, #-12]
    1810:	e5d33000 	ldrb	r3, [r3]
    1814:	e0423003 	sub	r3, r2, r3
    1818:	e1a00003 	mov	r0, r3
    181c:	e28bd000 	add	sp, fp, #0
    1820:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    1824:	e12fff1e 	bx	lr

00001828 <strchr>:
    1828:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    182c:	e28db000 	add	fp, sp, #0
    1830:	e24dd00c 	sub	sp, sp, #12
    1834:	e50b0008 	str	r0, [fp, #-8]
    1838:	e1a03001 	mov	r3, r1
    183c:	e54b3009 	strb	r3, [fp, #-9]
    1840:	ea000009 	b	186c <strchr+0x44>
    1844:	e51b3008 	ldr	r3, [fp, #-8]
    1848:	e5d33000 	ldrb	r3, [r3]
    184c:	e55b2009 	ldrb	r2, [fp, #-9]
    1850:	e1520003 	cmp	r2, r3
    1854:	1a000001 	bne	1860 <strchr+0x38>
    1858:	e51b3008 	ldr	r3, [fp, #-8]
    185c:	ea000007 	b	1880 <strchr+0x58>
    1860:	e51b3008 	ldr	r3, [fp, #-8]
    1864:	e2833001 	add	r3, r3, #1
    1868:	e50b3008 	str	r3, [fp, #-8]
    186c:	e51b3008 	ldr	r3, [fp, #-8]
    1870:	e5d33000 	ldrb	r3, [r3]
    1874:	e3530000 	cmp	r3, #0
    1878:	1afffff1 	bne	1844 <strchr+0x1c>
    187c:	e3a03000 	mov	r3, #0
    1880:	e1a00003 	mov	r0, r3
    1884:	e28bd000 	add	sp, fp, #0
    1888:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    188c:	e12fff1e 	bx	lr

00001890 <fork>:
    1890:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1894:	e1a04003 	mov	r4, r3
    1898:	e1a03002 	mov	r3, r2
    189c:	e1a02001 	mov	r2, r1
    18a0:	e1a01000 	mov	r1, r0
    18a4:	e3a00001 	mov	r0, #1
    18a8:	ef000000 	svc	0x00000000
    18ac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    18b0:	e12fff1e 	bx	lr

000018b4 <exit>:
    18b4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    18b8:	e1a04003 	mov	r4, r3
    18bc:	e1a03002 	mov	r3, r2
    18c0:	e1a02001 	mov	r2, r1
    18c4:	e1a01000 	mov	r1, r0
    18c8:	e3a00002 	mov	r0, #2
    18cc:	ef000000 	svc	0x00000000
    18d0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    18d4:	e12fff1e 	bx	lr

000018d8 <wait>:
    18d8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    18dc:	e1a04003 	mov	r4, r3
    18e0:	e1a03002 	mov	r3, r2
    18e4:	e1a02001 	mov	r2, r1
    18e8:	e1a01000 	mov	r1, r0
    18ec:	e3a00003 	mov	r0, #3
    18f0:	ef000000 	svc	0x00000000
    18f4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    18f8:	e12fff1e 	bx	lr

000018fc <pipe>:
    18fc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1900:	e1a04003 	mov	r4, r3
    1904:	e1a03002 	mov	r3, r2
    1908:	e1a02001 	mov	r2, r1
    190c:	e1a01000 	mov	r1, r0
    1910:	e3a00004 	mov	r0, #4
    1914:	ef000000 	svc	0x00000000
    1918:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    191c:	e12fff1e 	bx	lr

00001920 <read>:
    1920:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1924:	e1a04003 	mov	r4, r3
    1928:	e1a03002 	mov	r3, r2
    192c:	e1a02001 	mov	r2, r1
    1930:	e1a01000 	mov	r1, r0
    1934:	e3a00005 	mov	r0, #5
    1938:	ef000000 	svc	0x00000000
    193c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1940:	e12fff1e 	bx	lr

00001944 <write>:
    1944:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1948:	e1a04003 	mov	r4, r3
    194c:	e1a03002 	mov	r3, r2
    1950:	e1a02001 	mov	r2, r1
    1954:	e1a01000 	mov	r1, r0
    1958:	e3a00010 	mov	r0, #16
    195c:	ef000000 	svc	0x00000000
    1960:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1964:	e12fff1e 	bx	lr

00001968 <close>:
    1968:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    196c:	e1a04003 	mov	r4, r3
    1970:	e1a03002 	mov	r3, r2
    1974:	e1a02001 	mov	r2, r1
    1978:	e1a01000 	mov	r1, r0
    197c:	e3a00015 	mov	r0, #21
    1980:	ef000000 	svc	0x00000000
    1984:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1988:	e12fff1e 	bx	lr

0000198c <kill>:
    198c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1990:	e1a04003 	mov	r4, r3
    1994:	e1a03002 	mov	r3, r2
    1998:	e1a02001 	mov	r2, r1
    199c:	e1a01000 	mov	r1, r0
    19a0:	e3a00006 	mov	r0, #6
    19a4:	ef000000 	svc	0x00000000
    19a8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    19ac:	e12fff1e 	bx	lr

000019b0 <exec>:
    19b0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    19b4:	e1a04003 	mov	r4, r3
    19b8:	e1a03002 	mov	r3, r2
    19bc:	e1a02001 	mov	r2, r1
    19c0:	e1a01000 	mov	r1, r0
    19c4:	e3a00007 	mov	r0, #7
    19c8:	ef000000 	svc	0x00000000
    19cc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    19d0:	e12fff1e 	bx	lr

000019d4 <open>:
    19d4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    19d8:	e1a04003 	mov	r4, r3
    19dc:	e1a03002 	mov	r3, r2
    19e0:	e1a02001 	mov	r2, r1
    19e4:	e1a01000 	mov	r1, r0
    19e8:	e3a0000f 	mov	r0, #15
    19ec:	ef000000 	svc	0x00000000
    19f0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    19f4:	e12fff1e 	bx	lr

000019f8 <mknod>:
    19f8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    19fc:	e1a04003 	mov	r4, r3
    1a00:	e1a03002 	mov	r3, r2
    1a04:	e1a02001 	mov	r2, r1
    1a08:	e1a01000 	mov	r1, r0
    1a0c:	e3a00011 	mov	r0, #17
    1a10:	ef000000 	svc	0x00000000
    1a14:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1a18:	e12fff1e 	bx	lr

00001a1c <unlink>:
    1a1c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1a20:	e1a04003 	mov	r4, r3
    1a24:	e1a03002 	mov	r3, r2
    1a28:	e1a02001 	mov	r2, r1
    1a2c:	e1a01000 	mov	r1, r0
    1a30:	e3a00012 	mov	r0, #18
    1a34:	ef000000 	svc	0x00000000
    1a38:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1a3c:	e12fff1e 	bx	lr

00001a40 <fstat>:
    1a40:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1a44:	e1a04003 	mov	r4, r3
    1a48:	e1a03002 	mov	r3, r2
    1a4c:	e1a02001 	mov	r2, r1
    1a50:	e1a01000 	mov	r1, r0
    1a54:	e3a00008 	mov	r0, #8
    1a58:	ef000000 	svc	0x00000000
    1a5c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1a60:	e12fff1e 	bx	lr

00001a64 <link>:
    1a64:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1a68:	e1a04003 	mov	r4, r3
    1a6c:	e1a03002 	mov	r3, r2
    1a70:	e1a02001 	mov	r2, r1
    1a74:	e1a01000 	mov	r1, r0
    1a78:	e3a00013 	mov	r0, #19
    1a7c:	ef000000 	svc	0x00000000
    1a80:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1a84:	e12fff1e 	bx	lr

00001a88 <mkdir>:
    1a88:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1a8c:	e1a04003 	mov	r4, r3
    1a90:	e1a03002 	mov	r3, r2
    1a94:	e1a02001 	mov	r2, r1
    1a98:	e1a01000 	mov	r1, r0
    1a9c:	e3a00014 	mov	r0, #20
    1aa0:	ef000000 	svc	0x00000000
    1aa4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1aa8:	e12fff1e 	bx	lr

00001aac <chdir>:
    1aac:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1ab0:	e1a04003 	mov	r4, r3
    1ab4:	e1a03002 	mov	r3, r2
    1ab8:	e1a02001 	mov	r2, r1
    1abc:	e1a01000 	mov	r1, r0
    1ac0:	e3a00009 	mov	r0, #9
    1ac4:	ef000000 	svc	0x00000000
    1ac8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1acc:	e12fff1e 	bx	lr

00001ad0 <dup>:
    1ad0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1ad4:	e1a04003 	mov	r4, r3
    1ad8:	e1a03002 	mov	r3, r2
    1adc:	e1a02001 	mov	r2, r1
    1ae0:	e1a01000 	mov	r1, r0
    1ae4:	e3a0000a 	mov	r0, #10
    1ae8:	ef000000 	svc	0x00000000
    1aec:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1af0:	e12fff1e 	bx	lr

00001af4 <getpid>:
    1af4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1af8:	e1a04003 	mov	r4, r3
    1afc:	e1a03002 	mov	r3, r2
    1b00:	e1a02001 	mov	r2, r1
    1b04:	e1a01000 	mov	r1, r0
    1b08:	e3a0000b 	mov	r0, #11
    1b0c:	ef000000 	svc	0x00000000
    1b10:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1b14:	e12fff1e 	bx	lr

00001b18 <sbrk>:
    1b18:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1b1c:	e1a04003 	mov	r4, r3
    1b20:	e1a03002 	mov	r3, r2
    1b24:	e1a02001 	mov	r2, r1
    1b28:	e1a01000 	mov	r1, r0
    1b2c:	e3a0000c 	mov	r0, #12
    1b30:	ef000000 	svc	0x00000000
    1b34:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1b38:	e12fff1e 	bx	lr

00001b3c <sleep>:
    1b3c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1b40:	e1a04003 	mov	r4, r3
    1b44:	e1a03002 	mov	r3, r2
    1b48:	e1a02001 	mov	r2, r1
    1b4c:	e1a01000 	mov	r1, r0
    1b50:	e3a0000d 	mov	r0, #13
    1b54:	ef000000 	svc	0x00000000
    1b58:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1b5c:	e12fff1e 	bx	lr

00001b60 <uptime>:
    1b60:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1b64:	e1a04003 	mov	r4, r3
    1b68:	e1a03002 	mov	r3, r2
    1b6c:	e1a02001 	mov	r2, r1
    1b70:	e1a01000 	mov	r1, r0
    1b74:	e3a0000e 	mov	r0, #14
    1b78:	ef000000 	svc	0x00000000
    1b7c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1b80:	e12fff1e 	bx	lr

00001b84 <getprocinfo>:
    1b84:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1b88:	e1a04003 	mov	r4, r3
    1b8c:	e1a03002 	mov	r3, r2
    1b90:	e1a02001 	mov	r2, r1
    1b94:	e1a01000 	mov	r1, r0
    1b98:	e3a00019 	mov	r0, #25
    1b9c:	ef000000 	svc	0x00000000
    1ba0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1ba4:	e12fff1e 	bx	lr

00001ba8 <settickets>:
    1ba8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1bac:	e1a04003 	mov	r4, r3
    1bb0:	e1a03002 	mov	r3, r2
    1bb4:	e1a02001 	mov	r2, r1
    1bb8:	e1a01000 	mov	r1, r0
    1bbc:	e3a00017 	mov	r0, #23
    1bc0:	ef000000 	svc	0x00000000
    1bc4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1bc8:	e12fff1e 	bx	lr

00001bcc <getpinfo>:
    1bcc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1bd0:	e1a04003 	mov	r4, r3
    1bd4:	e1a03002 	mov	r3, r2
    1bd8:	e1a02001 	mov	r2, r1
    1bdc:	e1a01000 	mov	r1, r0
    1be0:	e3a00016 	mov	r0, #22
    1be4:	ef000000 	svc	0x00000000
    1be8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1bec:	e12fff1e 	bx	lr

00001bf0 <srand>:
    1bf0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    1bf4:	e1a04003 	mov	r4, r3
    1bf8:	e1a03002 	mov	r3, r2
    1bfc:	e1a02001 	mov	r2, r1
    1c00:	e1a01000 	mov	r1, r0
    1c04:	e3a00018 	mov	r0, #24
    1c08:	ef000000 	svc	0x00000000
    1c0c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    1c10:	e12fff1e 	bx	lr

00001c14 <putc>:
    1c14:	e92d4800 	push	{fp, lr}
    1c18:	e28db004 	add	fp, sp, #4
    1c1c:	e24dd008 	sub	sp, sp, #8
    1c20:	e50b0008 	str	r0, [fp, #-8]
    1c24:	e1a03001 	mov	r3, r1
    1c28:	e54b3009 	strb	r3, [fp, #-9]
    1c2c:	e24b3009 	sub	r3, fp, #9
    1c30:	e3a02001 	mov	r2, #1
    1c34:	e1a01003 	mov	r1, r3
    1c38:	e51b0008 	ldr	r0, [fp, #-8]
    1c3c:	ebffff40 	bl	1944 <write>
    1c40:	e1a00000 	nop			@ (mov r0, r0)
    1c44:	e24bd004 	sub	sp, fp, #4
    1c48:	e8bd8800 	pop	{fp, pc}

00001c4c <printint>:
    1c4c:	e92d4800 	push	{fp, lr}
    1c50:	e28db004 	add	fp, sp, #4
    1c54:	e24dd030 	sub	sp, sp, #48	@ 0x30
    1c58:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
    1c5c:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
    1c60:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
    1c64:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
    1c68:	e3a03000 	mov	r3, #0
    1c6c:	e50b300c 	str	r3, [fp, #-12]
    1c70:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
    1c74:	e3530000 	cmp	r3, #0
    1c78:	0a000008 	beq	1ca0 <printint+0x54>
    1c7c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    1c80:	e3530000 	cmp	r3, #0
    1c84:	aa000005 	bge	1ca0 <printint+0x54>
    1c88:	e3a03001 	mov	r3, #1
    1c8c:	e50b300c 	str	r3, [fp, #-12]
    1c90:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    1c94:	e2633000 	rsb	r3, r3, #0
    1c98:	e50b3010 	str	r3, [fp, #-16]
    1c9c:	ea000001 	b	1ca8 <printint+0x5c>
    1ca0:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    1ca4:	e50b3010 	str	r3, [fp, #-16]
    1ca8:	e3a03000 	mov	r3, #0
    1cac:	e50b3008 	str	r3, [fp, #-8]
    1cb0:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
    1cb4:	e51b3010 	ldr	r3, [fp, #-16]
    1cb8:	e1a01002 	mov	r1, r2
    1cbc:	e1a00003 	mov	r0, r3
    1cc0:	eb0001d5 	bl	241c <__aeabi_uidivmod>
    1cc4:	e1a03001 	mov	r3, r1
    1cc8:	e1a01003 	mov	r1, r3
    1ccc:	e51b3008 	ldr	r3, [fp, #-8]
    1cd0:	e2832001 	add	r2, r3, #1
    1cd4:	e50b2008 	str	r2, [fp, #-8]
    1cd8:	e59f20a0 	ldr	r2, [pc, #160]	@ 1d80 <printint+0x134>
    1cdc:	e7d22001 	ldrb	r2, [r2, r1]
    1ce0:	e2433004 	sub	r3, r3, #4
    1ce4:	e083300b 	add	r3, r3, fp
    1ce8:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
    1cec:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
    1cf0:	e1a01003 	mov	r1, r3
    1cf4:	e51b0010 	ldr	r0, [fp, #-16]
    1cf8:	eb00018a 	bl	2328 <__udivsi3>
    1cfc:	e1a03000 	mov	r3, r0
    1d00:	e50b3010 	str	r3, [fp, #-16]
    1d04:	e51b3010 	ldr	r3, [fp, #-16]
    1d08:	e3530000 	cmp	r3, #0
    1d0c:	1affffe7 	bne	1cb0 <printint+0x64>
    1d10:	e51b300c 	ldr	r3, [fp, #-12]
    1d14:	e3530000 	cmp	r3, #0
    1d18:	0a00000e 	beq	1d58 <printint+0x10c>
    1d1c:	e51b3008 	ldr	r3, [fp, #-8]
    1d20:	e2832001 	add	r2, r3, #1
    1d24:	e50b2008 	str	r2, [fp, #-8]
    1d28:	e2433004 	sub	r3, r3, #4
    1d2c:	e083300b 	add	r3, r3, fp
    1d30:	e3a0202d 	mov	r2, #45	@ 0x2d
    1d34:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
    1d38:	ea000006 	b	1d58 <printint+0x10c>
    1d3c:	e24b2020 	sub	r2, fp, #32
    1d40:	e51b3008 	ldr	r3, [fp, #-8]
    1d44:	e0823003 	add	r3, r2, r3
    1d48:	e5d33000 	ldrb	r3, [r3]
    1d4c:	e1a01003 	mov	r1, r3
    1d50:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
    1d54:	ebffffae 	bl	1c14 <putc>
    1d58:	e51b3008 	ldr	r3, [fp, #-8]
    1d5c:	e2433001 	sub	r3, r3, #1
    1d60:	e50b3008 	str	r3, [fp, #-8]
    1d64:	e51b3008 	ldr	r3, [fp, #-8]
    1d68:	e3530000 	cmp	r3, #0
    1d6c:	aafffff2 	bge	1d3c <printint+0xf0>
    1d70:	e1a00000 	nop			@ (mov r0, r0)
    1d74:	e1a00000 	nop			@ (mov r0, r0)
    1d78:	e24bd004 	sub	sp, fp, #4
    1d7c:	e8bd8800 	pop	{fp, pc}
    1d80:	00002604 	.word	0x00002604

00001d84 <printf>:
    1d84:	e92d000e 	push	{r1, r2, r3}
    1d88:	e92d4800 	push	{fp, lr}
    1d8c:	e28db004 	add	fp, sp, #4
    1d90:	e24dd024 	sub	sp, sp, #36	@ 0x24
    1d94:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
    1d98:	e3a03000 	mov	r3, #0
    1d9c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    1da0:	e28b3008 	add	r3, fp, #8
    1da4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    1da8:	e3a03000 	mov	r3, #0
    1dac:	e50b3010 	str	r3, [fp, #-16]
    1db0:	ea000074 	b	1f88 <printf+0x204>
    1db4:	e59b2004 	ldr	r2, [fp, #4]
    1db8:	e51b3010 	ldr	r3, [fp, #-16]
    1dbc:	e0823003 	add	r3, r2, r3
    1dc0:	e5d33000 	ldrb	r3, [r3]
    1dc4:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
    1dc8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1dcc:	e3530000 	cmp	r3, #0
    1dd0:	1a00000b 	bne	1e04 <printf+0x80>
    1dd4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1dd8:	e3530025 	cmp	r3, #37	@ 0x25
    1ddc:	1a000002 	bne	1dec <printf+0x68>
    1de0:	e3a03025 	mov	r3, #37	@ 0x25
    1de4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    1de8:	ea000063 	b	1f7c <printf+0x1f8>
    1dec:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1df0:	e6ef3073 	uxtb	r3, r3
    1df4:	e1a01003 	mov	r1, r3
    1df8:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    1dfc:	ebffff84 	bl	1c14 <putc>
    1e00:	ea00005d 	b	1f7c <printf+0x1f8>
    1e04:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1e08:	e3530025 	cmp	r3, #37	@ 0x25
    1e0c:	1a00005a 	bne	1f7c <printf+0x1f8>
    1e10:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1e14:	e3530064 	cmp	r3, #100	@ 0x64
    1e18:	1a00000a 	bne	1e48 <printf+0xc4>
    1e1c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1e20:	e5933000 	ldr	r3, [r3]
    1e24:	e1a01003 	mov	r1, r3
    1e28:	e3a03001 	mov	r3, #1
    1e2c:	e3a0200a 	mov	r2, #10
    1e30:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    1e34:	ebffff84 	bl	1c4c <printint>
    1e38:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1e3c:	e2833004 	add	r3, r3, #4
    1e40:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    1e44:	ea00004a 	b	1f74 <printf+0x1f0>
    1e48:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1e4c:	e3530078 	cmp	r3, #120	@ 0x78
    1e50:	0a000002 	beq	1e60 <printf+0xdc>
    1e54:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1e58:	e3530070 	cmp	r3, #112	@ 0x70
    1e5c:	1a00000a 	bne	1e8c <printf+0x108>
    1e60:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1e64:	e5933000 	ldr	r3, [r3]
    1e68:	e1a01003 	mov	r1, r3
    1e6c:	e3a03000 	mov	r3, #0
    1e70:	e3a02010 	mov	r2, #16
    1e74:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    1e78:	ebffff73 	bl	1c4c <printint>
    1e7c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1e80:	e2833004 	add	r3, r3, #4
    1e84:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    1e88:	ea000039 	b	1f74 <printf+0x1f0>
    1e8c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1e90:	e3530073 	cmp	r3, #115	@ 0x73
    1e94:	1a000018 	bne	1efc <printf+0x178>
    1e98:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1e9c:	e5933000 	ldr	r3, [r3]
    1ea0:	e50b300c 	str	r3, [fp, #-12]
    1ea4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1ea8:	e2833004 	add	r3, r3, #4
    1eac:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    1eb0:	e51b300c 	ldr	r3, [fp, #-12]
    1eb4:	e3530000 	cmp	r3, #0
    1eb8:	1a00000a 	bne	1ee8 <printf+0x164>
    1ebc:	e59f30f4 	ldr	r3, [pc, #244]	@ 1fb8 <printf+0x234>
    1ec0:	e50b300c 	str	r3, [fp, #-12]
    1ec4:	ea000007 	b	1ee8 <printf+0x164>
    1ec8:	e51b300c 	ldr	r3, [fp, #-12]
    1ecc:	e5d33000 	ldrb	r3, [r3]
    1ed0:	e1a01003 	mov	r1, r3
    1ed4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    1ed8:	ebffff4d 	bl	1c14 <putc>
    1edc:	e51b300c 	ldr	r3, [fp, #-12]
    1ee0:	e2833001 	add	r3, r3, #1
    1ee4:	e50b300c 	str	r3, [fp, #-12]
    1ee8:	e51b300c 	ldr	r3, [fp, #-12]
    1eec:	e5d33000 	ldrb	r3, [r3]
    1ef0:	e3530000 	cmp	r3, #0
    1ef4:	1afffff3 	bne	1ec8 <printf+0x144>
    1ef8:	ea00001d 	b	1f74 <printf+0x1f0>
    1efc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1f00:	e3530063 	cmp	r3, #99	@ 0x63
    1f04:	1a000009 	bne	1f30 <printf+0x1ac>
    1f08:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1f0c:	e5933000 	ldr	r3, [r3]
    1f10:	e6ef3073 	uxtb	r3, r3
    1f14:	e1a01003 	mov	r1, r3
    1f18:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    1f1c:	ebffff3c 	bl	1c14 <putc>
    1f20:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1f24:	e2833004 	add	r3, r3, #4
    1f28:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    1f2c:	ea000010 	b	1f74 <printf+0x1f0>
    1f30:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1f34:	e3530025 	cmp	r3, #37	@ 0x25
    1f38:	1a000005 	bne	1f54 <printf+0x1d0>
    1f3c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1f40:	e6ef3073 	uxtb	r3, r3
    1f44:	e1a01003 	mov	r1, r3
    1f48:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    1f4c:	ebffff30 	bl	1c14 <putc>
    1f50:	ea000007 	b	1f74 <printf+0x1f0>
    1f54:	e3a01025 	mov	r1, #37	@ 0x25
    1f58:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    1f5c:	ebffff2c 	bl	1c14 <putc>
    1f60:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1f64:	e6ef3073 	uxtb	r3, r3
    1f68:	e1a01003 	mov	r1, r3
    1f6c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    1f70:	ebffff27 	bl	1c14 <putc>
    1f74:	e3a03000 	mov	r3, #0
    1f78:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    1f7c:	e51b3010 	ldr	r3, [fp, #-16]
    1f80:	e2833001 	add	r3, r3, #1
    1f84:	e50b3010 	str	r3, [fp, #-16]
    1f88:	e59b2004 	ldr	r2, [fp, #4]
    1f8c:	e51b3010 	ldr	r3, [fp, #-16]
    1f90:	e0823003 	add	r3, r2, r3
    1f94:	e5d33000 	ldrb	r3, [r3]
    1f98:	e3530000 	cmp	r3, #0
    1f9c:	1affff84 	bne	1db4 <printf+0x30>
    1fa0:	e1a00000 	nop			@ (mov r0, r0)
    1fa4:	e1a00000 	nop			@ (mov r0, r0)
    1fa8:	e24bd004 	sub	sp, fp, #4
    1fac:	e8bd4800 	pop	{fp, lr}
    1fb0:	e28dd00c 	add	sp, sp, #12
    1fb4:	e12fff1e 	bx	lr
    1fb8:	000025a8 	.word	0x000025a8

00001fbc <free>:
    1fbc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    1fc0:	e28db000 	add	fp, sp, #0
    1fc4:	e24dd014 	sub	sp, sp, #20
    1fc8:	e50b0010 	str	r0, [fp, #-16]
    1fcc:	e51b3010 	ldr	r3, [fp, #-16]
    1fd0:	e2433008 	sub	r3, r3, #8
    1fd4:	e50b300c 	str	r3, [fp, #-12]
    1fd8:	e59f3154 	ldr	r3, [pc, #340]	@ 2134 <free+0x178>
    1fdc:	e5933000 	ldr	r3, [r3]
    1fe0:	e50b3008 	str	r3, [fp, #-8]
    1fe4:	ea000010 	b	202c <free+0x70>
    1fe8:	e51b3008 	ldr	r3, [fp, #-8]
    1fec:	e5933000 	ldr	r3, [r3]
    1ff0:	e51b2008 	ldr	r2, [fp, #-8]
    1ff4:	e1520003 	cmp	r2, r3
    1ff8:	3a000008 	bcc	2020 <free+0x64>
    1ffc:	e51b200c 	ldr	r2, [fp, #-12]
    2000:	e51b3008 	ldr	r3, [fp, #-8]
    2004:	e1520003 	cmp	r2, r3
    2008:	8a000010 	bhi	2050 <free+0x94>
    200c:	e51b3008 	ldr	r3, [fp, #-8]
    2010:	e5933000 	ldr	r3, [r3]
    2014:	e51b200c 	ldr	r2, [fp, #-12]
    2018:	e1520003 	cmp	r2, r3
    201c:	3a00000b 	bcc	2050 <free+0x94>
    2020:	e51b3008 	ldr	r3, [fp, #-8]
    2024:	e5933000 	ldr	r3, [r3]
    2028:	e50b3008 	str	r3, [fp, #-8]
    202c:	e51b200c 	ldr	r2, [fp, #-12]
    2030:	e51b3008 	ldr	r3, [fp, #-8]
    2034:	e1520003 	cmp	r2, r3
    2038:	9affffea 	bls	1fe8 <free+0x2c>
    203c:	e51b3008 	ldr	r3, [fp, #-8]
    2040:	e5933000 	ldr	r3, [r3]
    2044:	e51b200c 	ldr	r2, [fp, #-12]
    2048:	e1520003 	cmp	r2, r3
    204c:	2affffe5 	bcs	1fe8 <free+0x2c>
    2050:	e51b300c 	ldr	r3, [fp, #-12]
    2054:	e5933004 	ldr	r3, [r3, #4]
    2058:	e1a03183 	lsl	r3, r3, #3
    205c:	e51b200c 	ldr	r2, [fp, #-12]
    2060:	e0822003 	add	r2, r2, r3
    2064:	e51b3008 	ldr	r3, [fp, #-8]
    2068:	e5933000 	ldr	r3, [r3]
    206c:	e1520003 	cmp	r2, r3
    2070:	1a00000d 	bne	20ac <free+0xf0>
    2074:	e51b300c 	ldr	r3, [fp, #-12]
    2078:	e5932004 	ldr	r2, [r3, #4]
    207c:	e51b3008 	ldr	r3, [fp, #-8]
    2080:	e5933000 	ldr	r3, [r3]
    2084:	e5933004 	ldr	r3, [r3, #4]
    2088:	e0822003 	add	r2, r2, r3
    208c:	e51b300c 	ldr	r3, [fp, #-12]
    2090:	e5832004 	str	r2, [r3, #4]
    2094:	e51b3008 	ldr	r3, [fp, #-8]
    2098:	e5933000 	ldr	r3, [r3]
    209c:	e5932000 	ldr	r2, [r3]
    20a0:	e51b300c 	ldr	r3, [fp, #-12]
    20a4:	e5832000 	str	r2, [r3]
    20a8:	ea000003 	b	20bc <free+0x100>
    20ac:	e51b3008 	ldr	r3, [fp, #-8]
    20b0:	e5932000 	ldr	r2, [r3]
    20b4:	e51b300c 	ldr	r3, [fp, #-12]
    20b8:	e5832000 	str	r2, [r3]
    20bc:	e51b3008 	ldr	r3, [fp, #-8]
    20c0:	e5933004 	ldr	r3, [r3, #4]
    20c4:	e1a03183 	lsl	r3, r3, #3
    20c8:	e51b2008 	ldr	r2, [fp, #-8]
    20cc:	e0823003 	add	r3, r2, r3
    20d0:	e51b200c 	ldr	r2, [fp, #-12]
    20d4:	e1520003 	cmp	r2, r3
    20d8:	1a00000b 	bne	210c <free+0x150>
    20dc:	e51b3008 	ldr	r3, [fp, #-8]
    20e0:	e5932004 	ldr	r2, [r3, #4]
    20e4:	e51b300c 	ldr	r3, [fp, #-12]
    20e8:	e5933004 	ldr	r3, [r3, #4]
    20ec:	e0822003 	add	r2, r2, r3
    20f0:	e51b3008 	ldr	r3, [fp, #-8]
    20f4:	e5832004 	str	r2, [r3, #4]
    20f8:	e51b300c 	ldr	r3, [fp, #-12]
    20fc:	e5932000 	ldr	r2, [r3]
    2100:	e51b3008 	ldr	r3, [fp, #-8]
    2104:	e5832000 	str	r2, [r3]
    2108:	ea000002 	b	2118 <free+0x15c>
    210c:	e51b3008 	ldr	r3, [fp, #-8]
    2110:	e51b200c 	ldr	r2, [fp, #-12]
    2114:	e5832000 	str	r2, [r3]
    2118:	e59f2014 	ldr	r2, [pc, #20]	@ 2134 <free+0x178>
    211c:	e51b3008 	ldr	r3, [fp, #-8]
    2120:	e5823000 	str	r3, [r2]
    2124:	e1a00000 	nop			@ (mov r0, r0)
    2128:	e28bd000 	add	sp, fp, #0
    212c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    2130:	e12fff1e 	bx	lr
    2134:	00002684 	.word	0x00002684

00002138 <morecore>:
    2138:	e92d4800 	push	{fp, lr}
    213c:	e28db004 	add	fp, sp, #4
    2140:	e24dd010 	sub	sp, sp, #16
    2144:	e50b0010 	str	r0, [fp, #-16]
    2148:	e51b3010 	ldr	r3, [fp, #-16]
    214c:	e3530a01 	cmp	r3, #4096	@ 0x1000
    2150:	2a000001 	bcs	215c <morecore+0x24>
    2154:	e3a03a01 	mov	r3, #4096	@ 0x1000
    2158:	e50b3010 	str	r3, [fp, #-16]
    215c:	e51b3010 	ldr	r3, [fp, #-16]
    2160:	e1a03183 	lsl	r3, r3, #3
    2164:	e1a00003 	mov	r0, r3
    2168:	ebfffe6a 	bl	1b18 <sbrk>
    216c:	e50b0008 	str	r0, [fp, #-8]
    2170:	e51b3008 	ldr	r3, [fp, #-8]
    2174:	e3730001 	cmn	r3, #1
    2178:	1a000001 	bne	2184 <morecore+0x4c>
    217c:	e3a03000 	mov	r3, #0
    2180:	ea00000a 	b	21b0 <morecore+0x78>
    2184:	e51b3008 	ldr	r3, [fp, #-8]
    2188:	e50b300c 	str	r3, [fp, #-12]
    218c:	e51b300c 	ldr	r3, [fp, #-12]
    2190:	e51b2010 	ldr	r2, [fp, #-16]
    2194:	e5832004 	str	r2, [r3, #4]
    2198:	e51b300c 	ldr	r3, [fp, #-12]
    219c:	e2833008 	add	r3, r3, #8
    21a0:	e1a00003 	mov	r0, r3
    21a4:	ebffff84 	bl	1fbc <free>
    21a8:	e59f300c 	ldr	r3, [pc, #12]	@ 21bc <morecore+0x84>
    21ac:	e5933000 	ldr	r3, [r3]
    21b0:	e1a00003 	mov	r0, r3
    21b4:	e24bd004 	sub	sp, fp, #4
    21b8:	e8bd8800 	pop	{fp, pc}
    21bc:	00002684 	.word	0x00002684

000021c0 <malloc>:
    21c0:	e92d4800 	push	{fp, lr}
    21c4:	e28db004 	add	fp, sp, #4
    21c8:	e24dd018 	sub	sp, sp, #24
    21cc:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    21d0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    21d4:	e2833007 	add	r3, r3, #7
    21d8:	e1a031a3 	lsr	r3, r3, #3
    21dc:	e2833001 	add	r3, r3, #1
    21e0:	e50b3010 	str	r3, [fp, #-16]
    21e4:	e59f3134 	ldr	r3, [pc, #308]	@ 2320 <malloc+0x160>
    21e8:	e5933000 	ldr	r3, [r3]
    21ec:	e50b300c 	str	r3, [fp, #-12]
    21f0:	e51b300c 	ldr	r3, [fp, #-12]
    21f4:	e3530000 	cmp	r3, #0
    21f8:	1a00000b 	bne	222c <malloc+0x6c>
    21fc:	e59f3120 	ldr	r3, [pc, #288]	@ 2324 <malloc+0x164>
    2200:	e50b300c 	str	r3, [fp, #-12]
    2204:	e59f2114 	ldr	r2, [pc, #276]	@ 2320 <malloc+0x160>
    2208:	e51b300c 	ldr	r3, [fp, #-12]
    220c:	e5823000 	str	r3, [r2]
    2210:	e59f3108 	ldr	r3, [pc, #264]	@ 2320 <malloc+0x160>
    2214:	e5933000 	ldr	r3, [r3]
    2218:	e59f2104 	ldr	r2, [pc, #260]	@ 2324 <malloc+0x164>
    221c:	e5823000 	str	r3, [r2]
    2220:	e59f30fc 	ldr	r3, [pc, #252]	@ 2324 <malloc+0x164>
    2224:	e3a02000 	mov	r2, #0
    2228:	e5832004 	str	r2, [r3, #4]
    222c:	e51b300c 	ldr	r3, [fp, #-12]
    2230:	e5933000 	ldr	r3, [r3]
    2234:	e50b3008 	str	r3, [fp, #-8]
    2238:	e51b3008 	ldr	r3, [fp, #-8]
    223c:	e5933004 	ldr	r3, [r3, #4]
    2240:	e51b2010 	ldr	r2, [fp, #-16]
    2244:	e1520003 	cmp	r2, r3
    2248:	8a00001e 	bhi	22c8 <malloc+0x108>
    224c:	e51b3008 	ldr	r3, [fp, #-8]
    2250:	e5933004 	ldr	r3, [r3, #4]
    2254:	e51b2010 	ldr	r2, [fp, #-16]
    2258:	e1520003 	cmp	r2, r3
    225c:	1a000004 	bne	2274 <malloc+0xb4>
    2260:	e51b3008 	ldr	r3, [fp, #-8]
    2264:	e5932000 	ldr	r2, [r3]
    2268:	e51b300c 	ldr	r3, [fp, #-12]
    226c:	e5832000 	str	r2, [r3]
    2270:	ea00000e 	b	22b0 <malloc+0xf0>
    2274:	e51b3008 	ldr	r3, [fp, #-8]
    2278:	e5932004 	ldr	r2, [r3, #4]
    227c:	e51b3010 	ldr	r3, [fp, #-16]
    2280:	e0422003 	sub	r2, r2, r3
    2284:	e51b3008 	ldr	r3, [fp, #-8]
    2288:	e5832004 	str	r2, [r3, #4]
    228c:	e51b3008 	ldr	r3, [fp, #-8]
    2290:	e5933004 	ldr	r3, [r3, #4]
    2294:	e1a03183 	lsl	r3, r3, #3
    2298:	e51b2008 	ldr	r2, [fp, #-8]
    229c:	e0823003 	add	r3, r2, r3
    22a0:	e50b3008 	str	r3, [fp, #-8]
    22a4:	e51b3008 	ldr	r3, [fp, #-8]
    22a8:	e51b2010 	ldr	r2, [fp, #-16]
    22ac:	e5832004 	str	r2, [r3, #4]
    22b0:	e59f2068 	ldr	r2, [pc, #104]	@ 2320 <malloc+0x160>
    22b4:	e51b300c 	ldr	r3, [fp, #-12]
    22b8:	e5823000 	str	r3, [r2]
    22bc:	e51b3008 	ldr	r3, [fp, #-8]
    22c0:	e2833008 	add	r3, r3, #8
    22c4:	ea000012 	b	2314 <malloc+0x154>
    22c8:	e59f3050 	ldr	r3, [pc, #80]	@ 2320 <malloc+0x160>
    22cc:	e5933000 	ldr	r3, [r3]
    22d0:	e51b2008 	ldr	r2, [fp, #-8]
    22d4:	e1520003 	cmp	r2, r3
    22d8:	1a000007 	bne	22fc <malloc+0x13c>
    22dc:	e51b0010 	ldr	r0, [fp, #-16]
    22e0:	ebffff94 	bl	2138 <morecore>
    22e4:	e50b0008 	str	r0, [fp, #-8]
    22e8:	e51b3008 	ldr	r3, [fp, #-8]
    22ec:	e3530000 	cmp	r3, #0
    22f0:	1a000001 	bne	22fc <malloc+0x13c>
    22f4:	e3a03000 	mov	r3, #0
    22f8:	ea000005 	b	2314 <malloc+0x154>
    22fc:	e51b3008 	ldr	r3, [fp, #-8]
    2300:	e50b300c 	str	r3, [fp, #-12]
    2304:	e51b3008 	ldr	r3, [fp, #-8]
    2308:	e5933000 	ldr	r3, [r3]
    230c:	e50b3008 	str	r3, [fp, #-8]
    2310:	eaffffc8 	b	2238 <malloc+0x78>
    2314:	e1a00003 	mov	r0, r3
    2318:	e24bd004 	sub	sp, fp, #4
    231c:	e8bd8800 	pop	{fp, pc}
    2320:	00002684 	.word	0x00002684
    2324:	0000267c 	.word	0x0000267c

00002328 <__udivsi3>:
    2328:	e2512001 	subs	r2, r1, #1
    232c:	012fff1e 	bxeq	lr
    2330:	3a000036 	bcc	2410 <__udivsi3+0xe8>
    2334:	e1500001 	cmp	r0, r1
    2338:	9a000022 	bls	23c8 <__udivsi3+0xa0>
    233c:	e1110002 	tst	r1, r2
    2340:	0a000023 	beq	23d4 <__udivsi3+0xac>
    2344:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    2348:	01a01181 	lsleq	r1, r1, #3
    234c:	03a03008 	moveq	r3, #8
    2350:	13a03001 	movne	r3, #1
    2354:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    2358:	31510000 	cmpcc	r1, r0
    235c:	31a01201 	lslcc	r1, r1, #4
    2360:	31a03203 	lslcc	r3, r3, #4
    2364:	3afffffa 	bcc	2354 <__udivsi3+0x2c>
    2368:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    236c:	31510000 	cmpcc	r1, r0
    2370:	31a01081 	lslcc	r1, r1, #1
    2374:	31a03083 	lslcc	r3, r3, #1
    2378:	3afffffa 	bcc	2368 <__udivsi3+0x40>
    237c:	e3a02000 	mov	r2, #0
    2380:	e1500001 	cmp	r0, r1
    2384:	20400001 	subcs	r0, r0, r1
    2388:	21822003 	orrcs	r2, r2, r3
    238c:	e15000a1 	cmp	r0, r1, lsr #1
    2390:	204000a1 	subcs	r0, r0, r1, lsr #1
    2394:	218220a3 	orrcs	r2, r2, r3, lsr #1
    2398:	e1500121 	cmp	r0, r1, lsr #2
    239c:	20400121 	subcs	r0, r0, r1, lsr #2
    23a0:	21822123 	orrcs	r2, r2, r3, lsr #2
    23a4:	e15001a1 	cmp	r0, r1, lsr #3
    23a8:	204001a1 	subcs	r0, r0, r1, lsr #3
    23ac:	218221a3 	orrcs	r2, r2, r3, lsr #3
    23b0:	e3500000 	cmp	r0, #0
    23b4:	11b03223 	lsrsne	r3, r3, #4
    23b8:	11a01221 	lsrne	r1, r1, #4
    23bc:	1affffef 	bne	2380 <__udivsi3+0x58>
    23c0:	e1a00002 	mov	r0, r2
    23c4:	e12fff1e 	bx	lr
    23c8:	03a00001 	moveq	r0, #1
    23cc:	13a00000 	movne	r0, #0
    23d0:	e12fff1e 	bx	lr
    23d4:	e3510801 	cmp	r1, #65536	@ 0x10000
    23d8:	21a01821 	lsrcs	r1, r1, #16
    23dc:	23a02010 	movcs	r2, #16
    23e0:	33a02000 	movcc	r2, #0
    23e4:	e3510c01 	cmp	r1, #256	@ 0x100
    23e8:	21a01421 	lsrcs	r1, r1, #8
    23ec:	22822008 	addcs	r2, r2, #8
    23f0:	e3510010 	cmp	r1, #16
    23f4:	21a01221 	lsrcs	r1, r1, #4
    23f8:	22822004 	addcs	r2, r2, #4
    23fc:	e3510004 	cmp	r1, #4
    2400:	82822003 	addhi	r2, r2, #3
    2404:	908220a1 	addls	r2, r2, r1, lsr #1
    2408:	e1a00230 	lsr	r0, r0, r2
    240c:	e12fff1e 	bx	lr
    2410:	e3500000 	cmp	r0, #0
    2414:	13e00000 	mvnne	r0, #0
    2418:	ea000007 	b	243c <__aeabi_idiv0>

0000241c <__aeabi_uidivmod>:
    241c:	e3510000 	cmp	r1, #0
    2420:	0afffffa 	beq	2410 <__udivsi3+0xe8>
    2424:	e92d4003 	push	{r0, r1, lr}
    2428:	ebffffbe 	bl	2328 <__udivsi3>
    242c:	e8bd4006 	pop	{r1, r2, lr}
    2430:	e0030092 	mul	r3, r2, r0
    2434:	e0411003 	sub	r1, r1, r3
    2438:	e12fff1e 	bx	lr

0000243c <__aeabi_idiv0>:
    243c:	e12fff1e 	bx	lr
