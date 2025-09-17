
_usertests:     file format elf32-littlearm


Disassembly of section .text:

00000000 <opentest>:
       0:	e92d4800 	push	{fp, lr}
       4:	e28db004 	add	fp, sp, #4
       8:	e24dd008 	sub	sp, sp, #8
       c:	e59f309c 	ldr	r3, [pc, #156]	@ b0 <opentest+0xb0>
      10:	e5933000 	ldr	r3, [r3]
      14:	e59f1098 	ldr	r1, [pc, #152]	@ b4 <opentest+0xb4>
      18:	e1a00003 	mov	r0, r3
      1c:	eb0012bd 	bl	4b18 <printf>
      20:	e3a01000 	mov	r1, #0
      24:	e59f008c 	ldr	r0, [pc, #140]	@ b8 <opentest+0xb8>
      28:	eb0011ce 	bl	4768 <open>
      2c:	e50b0008 	str	r0, [fp, #-8]
      30:	e51b3008 	ldr	r3, [fp, #-8]
      34:	e3530000 	cmp	r3, #0
      38:	aa000005 	bge	54 <opentest+0x54>
      3c:	e59f306c 	ldr	r3, [pc, #108]	@ b0 <opentest+0xb0>
      40:	e5933000 	ldr	r3, [r3]
      44:	e59f1070 	ldr	r1, [pc, #112]	@ bc <opentest+0xbc>
      48:	e1a00003 	mov	r0, r3
      4c:	eb0012b1 	bl	4b18 <printf>
      50:	eb00117c 	bl	4648 <exit>
      54:	e51b0008 	ldr	r0, [fp, #-8]
      58:	eb0011a7 	bl	46fc <close>
      5c:	e3a01000 	mov	r1, #0
      60:	e59f0058 	ldr	r0, [pc, #88]	@ c0 <opentest+0xc0>
      64:	eb0011bf 	bl	4768 <open>
      68:	e50b0008 	str	r0, [fp, #-8]
      6c:	e51b3008 	ldr	r3, [fp, #-8]
      70:	e3530000 	cmp	r3, #0
      74:	ba000005 	blt	90 <opentest+0x90>
      78:	e59f3030 	ldr	r3, [pc, #48]	@ b0 <opentest+0xb0>
      7c:	e5933000 	ldr	r3, [r3]
      80:	e59f103c 	ldr	r1, [pc, #60]	@ c4 <opentest+0xc4>
      84:	e1a00003 	mov	r0, r3
      88:	eb0012a2 	bl	4b18 <printf>
      8c:	eb00116d 	bl	4648 <exit>
      90:	e59f3018 	ldr	r3, [pc, #24]	@ b0 <opentest+0xb0>
      94:	e5933000 	ldr	r3, [r3]
      98:	e59f1028 	ldr	r1, [pc, #40]	@ c8 <opentest+0xc8>
      9c:	e1a00003 	mov	r0, r3
      a0:	eb00129c 	bl	4b18 <printf>
      a4:	e1a00000 	nop			@ (mov r0, r0)
      a8:	e24bd004 	sub	sp, fp, #4
      ac:	e8bd8800 	pop	{fp, pc}
      b0:	00006a20 	.word	0x00006a20
      b4:	000051f0 	.word	0x000051f0
      b8:	000051d4 	.word	0x000051d4
      bc:	000051fc 	.word	0x000051fc
      c0:	00005210 	.word	0x00005210
      c4:	00005220 	.word	0x00005220
      c8:	00005240 	.word	0x00005240

000000cc <writetest>:
      cc:	e92d4800 	push	{fp, lr}
      d0:	e28db004 	add	fp, sp, #4
      d4:	e24dd008 	sub	sp, sp, #8
      d8:	e59f31f4 	ldr	r3, [pc, #500]	@ 2d4 <writetest+0x208>
      dc:	e5933000 	ldr	r3, [r3]
      e0:	e59f11f0 	ldr	r1, [pc, #496]	@ 2d8 <writetest+0x20c>
      e4:	e1a00003 	mov	r0, r3
      e8:	eb00128a 	bl	4b18 <printf>
      ec:	e59f11e8 	ldr	r1, [pc, #488]	@ 2dc <writetest+0x210>
      f0:	e59f01e8 	ldr	r0, [pc, #488]	@ 2e0 <writetest+0x214>
      f4:	eb00119b 	bl	4768 <open>
      f8:	e50b000c 	str	r0, [fp, #-12]
      fc:	e51b300c 	ldr	r3, [fp, #-12]
     100:	e3530000 	cmp	r3, #0
     104:	ba000007 	blt	128 <writetest+0x5c>
     108:	e59f31c4 	ldr	r3, [pc, #452]	@ 2d4 <writetest+0x208>
     10c:	e5933000 	ldr	r3, [r3]
     110:	e59f11cc 	ldr	r1, [pc, #460]	@ 2e4 <writetest+0x218>
     114:	e1a00003 	mov	r0, r3
     118:	eb00127e 	bl	4b18 <printf>
     11c:	e3a03000 	mov	r3, #0
     120:	e50b3008 	str	r3, [fp, #-8]
     124:	ea000024 	b	1bc <writetest+0xf0>
     128:	e59f31a4 	ldr	r3, [pc, #420]	@ 2d4 <writetest+0x208>
     12c:	e5933000 	ldr	r3, [r3]
     130:	e59f11b0 	ldr	r1, [pc, #432]	@ 2e8 <writetest+0x21c>
     134:	e1a00003 	mov	r0, r3
     138:	eb001276 	bl	4b18 <printf>
     13c:	eb001141 	bl	4648 <exit>
     140:	e3a0200a 	mov	r2, #10
     144:	e59f11a0 	ldr	r1, [pc, #416]	@ 2ec <writetest+0x220>
     148:	e51b000c 	ldr	r0, [fp, #-12]
     14c:	eb001161 	bl	46d8 <write>
     150:	e1a03000 	mov	r3, r0
     154:	e353000a 	cmp	r3, #10
     158:	0a000006 	beq	178 <writetest+0xac>
     15c:	e59f3170 	ldr	r3, [pc, #368]	@ 2d4 <writetest+0x208>
     160:	e5933000 	ldr	r3, [r3]
     164:	e51b2008 	ldr	r2, [fp, #-8]
     168:	e59f1180 	ldr	r1, [pc, #384]	@ 2f0 <writetest+0x224>
     16c:	e1a00003 	mov	r0, r3
     170:	eb001268 	bl	4b18 <printf>
     174:	eb001133 	bl	4648 <exit>
     178:	e3a0200a 	mov	r2, #10
     17c:	e59f1170 	ldr	r1, [pc, #368]	@ 2f4 <writetest+0x228>
     180:	e51b000c 	ldr	r0, [fp, #-12]
     184:	eb001153 	bl	46d8 <write>
     188:	e1a03000 	mov	r3, r0
     18c:	e353000a 	cmp	r3, #10
     190:	0a000006 	beq	1b0 <writetest+0xe4>
     194:	e59f3138 	ldr	r3, [pc, #312]	@ 2d4 <writetest+0x208>
     198:	e5933000 	ldr	r3, [r3]
     19c:	e51b2008 	ldr	r2, [fp, #-8]
     1a0:	e59f1150 	ldr	r1, [pc, #336]	@ 2f8 <writetest+0x22c>
     1a4:	e1a00003 	mov	r0, r3
     1a8:	eb00125a 	bl	4b18 <printf>
     1ac:	eb001125 	bl	4648 <exit>
     1b0:	e51b3008 	ldr	r3, [fp, #-8]
     1b4:	e2833001 	add	r3, r3, #1
     1b8:	e50b3008 	str	r3, [fp, #-8]
     1bc:	e51b3008 	ldr	r3, [fp, #-8]
     1c0:	e3530063 	cmp	r3, #99	@ 0x63
     1c4:	daffffdd 	ble	140 <writetest+0x74>
     1c8:	e59f3104 	ldr	r3, [pc, #260]	@ 2d4 <writetest+0x208>
     1cc:	e5933000 	ldr	r3, [r3]
     1d0:	e59f1124 	ldr	r1, [pc, #292]	@ 2fc <writetest+0x230>
     1d4:	e1a00003 	mov	r0, r3
     1d8:	eb00124e 	bl	4b18 <printf>
     1dc:	e51b000c 	ldr	r0, [fp, #-12]
     1e0:	eb001145 	bl	46fc <close>
     1e4:	e3a01000 	mov	r1, #0
     1e8:	e59f00f0 	ldr	r0, [pc, #240]	@ 2e0 <writetest+0x214>
     1ec:	eb00115d 	bl	4768 <open>
     1f0:	e50b000c 	str	r0, [fp, #-12]
     1f4:	e51b300c 	ldr	r3, [fp, #-12]
     1f8:	e3530000 	cmp	r3, #0
     1fc:	ba00000d 	blt	238 <writetest+0x16c>
     200:	e59f30cc 	ldr	r3, [pc, #204]	@ 2d4 <writetest+0x208>
     204:	e5933000 	ldr	r3, [r3]
     208:	e59f10f0 	ldr	r1, [pc, #240]	@ 300 <writetest+0x234>
     20c:	e1a00003 	mov	r0, r3
     210:	eb001240 	bl	4b18 <printf>
     214:	e3a02e7d 	mov	r2, #2000	@ 0x7d0
     218:	e59f10e4 	ldr	r1, [pc, #228]	@ 304 <writetest+0x238>
     21c:	e51b000c 	ldr	r0, [fp, #-12]
     220:	eb001123 	bl	46b4 <read>
     224:	e50b0008 	str	r0, [fp, #-8]
     228:	e51b3008 	ldr	r3, [fp, #-8]
     22c:	e3530e7d 	cmp	r3, #2000	@ 0x7d0
     230:	1a000013 	bne	284 <writetest+0x1b8>
     234:	ea000005 	b	250 <writetest+0x184>
     238:	e59f3094 	ldr	r3, [pc, #148]	@ 2d4 <writetest+0x208>
     23c:	e5933000 	ldr	r3, [r3]
     240:	e59f10c0 	ldr	r1, [pc, #192]	@ 308 <writetest+0x23c>
     244:	e1a00003 	mov	r0, r3
     248:	eb001232 	bl	4b18 <printf>
     24c:	eb0010fd 	bl	4648 <exit>
     250:	e59f307c 	ldr	r3, [pc, #124]	@ 2d4 <writetest+0x208>
     254:	e5933000 	ldr	r3, [r3]
     258:	e59f10ac 	ldr	r1, [pc, #172]	@ 30c <writetest+0x240>
     25c:	e1a00003 	mov	r0, r3
     260:	eb00122c 	bl	4b18 <printf>
     264:	e51b000c 	ldr	r0, [fp, #-12]
     268:	eb001123 	bl	46fc <close>
     26c:	e59f006c 	ldr	r0, [pc, #108]	@ 2e0 <writetest+0x214>
     270:	eb00114e 	bl	47b0 <unlink>
     274:	e1a03000 	mov	r3, r0
     278:	e3530000 	cmp	r3, #0
     27c:	aa00000c 	bge	2b4 <writetest+0x1e8>
     280:	ea000005 	b	29c <writetest+0x1d0>
     284:	e59f3048 	ldr	r3, [pc, #72]	@ 2d4 <writetest+0x208>
     288:	e5933000 	ldr	r3, [r3]
     28c:	e59f107c 	ldr	r1, [pc, #124]	@ 310 <writetest+0x244>
     290:	e1a00003 	mov	r0, r3
     294:	eb00121f 	bl	4b18 <printf>
     298:	eb0010ea 	bl	4648 <exit>
     29c:	e59f3030 	ldr	r3, [pc, #48]	@ 2d4 <writetest+0x208>
     2a0:	e5933000 	ldr	r3, [r3]
     2a4:	e59f1068 	ldr	r1, [pc, #104]	@ 314 <writetest+0x248>
     2a8:	e1a00003 	mov	r0, r3
     2ac:	eb001219 	bl	4b18 <printf>
     2b0:	eb0010e4 	bl	4648 <exit>
     2b4:	e59f3018 	ldr	r3, [pc, #24]	@ 2d4 <writetest+0x208>
     2b8:	e5933000 	ldr	r3, [r3]
     2bc:	e59f1054 	ldr	r1, [pc, #84]	@ 318 <writetest+0x24c>
     2c0:	e1a00003 	mov	r0, r3
     2c4:	eb001213 	bl	4b18 <printf>
     2c8:	e1a00000 	nop			@ (mov r0, r0)
     2cc:	e24bd004 	sub	sp, fp, #4
     2d0:	e8bd8800 	pop	{fp, pc}
     2d4:	00006a20 	.word	0x00006a20
     2d8:	00005250 	.word	0x00005250
     2dc:	00000202 	.word	0x00000202
     2e0:	00005264 	.word	0x00005264
     2e4:	0000526c 	.word	0x0000526c
     2e8:	00005288 	.word	0x00005288
     2ec:	000052a4 	.word	0x000052a4
     2f0:	000052b0 	.word	0x000052b0
     2f4:	000052d4 	.word	0x000052d4
     2f8:	000052e0 	.word	0x000052e0
     2fc:	00005304 	.word	0x00005304
     300:	00005310 	.word	0x00005310
     304:	00006a3c 	.word	0x00006a3c
     308:	0000532c 	.word	0x0000532c
     30c:	00005348 	.word	0x00005348
     310:	0000535c 	.word	0x0000535c
     314:	0000536c 	.word	0x0000536c
     318:	00005384 	.word	0x00005384

0000031c <writetest1>:
     31c:	e92d4800 	push	{fp, lr}
     320:	e28db004 	add	fp, sp, #4
     324:	e24dd010 	sub	sp, sp, #16
     328:	e59f31f8 	ldr	r3, [pc, #504]	@ 528 <writetest1+0x20c>
     32c:	e5933000 	ldr	r3, [r3]
     330:	e59f11f4 	ldr	r1, [pc, #500]	@ 52c <writetest1+0x210>
     334:	e1a00003 	mov	r0, r3
     338:	eb0011f6 	bl	4b18 <printf>
     33c:	e59f11ec 	ldr	r1, [pc, #492]	@ 530 <writetest1+0x214>
     340:	e59f01ec 	ldr	r0, [pc, #492]	@ 534 <writetest1+0x218>
     344:	eb001107 	bl	4768 <open>
     348:	e50b0010 	str	r0, [fp, #-16]
     34c:	e51b3010 	ldr	r3, [fp, #-16]
     350:	e3530000 	cmp	r3, #0
     354:	aa000005 	bge	370 <writetest1+0x54>
     358:	e59f31c8 	ldr	r3, [pc, #456]	@ 528 <writetest1+0x20c>
     35c:	e5933000 	ldr	r3, [r3]
     360:	e59f11d0 	ldr	r1, [pc, #464]	@ 538 <writetest1+0x21c>
     364:	e1a00003 	mov	r0, r3
     368:	eb0011ea 	bl	4b18 <printf>
     36c:	eb0010b5 	bl	4648 <exit>
     370:	e3a03000 	mov	r3, #0
     374:	e50b3008 	str	r3, [fp, #-8]
     378:	ea000013 	b	3cc <writetest1+0xb0>
     37c:	e59f21b8 	ldr	r2, [pc, #440]	@ 53c <writetest1+0x220>
     380:	e51b3008 	ldr	r3, [fp, #-8]
     384:	e5823000 	str	r3, [r2]
     388:	e3a02c02 	mov	r2, #512	@ 0x200
     38c:	e59f11a8 	ldr	r1, [pc, #424]	@ 53c <writetest1+0x220>
     390:	e51b0010 	ldr	r0, [fp, #-16]
     394:	eb0010cf 	bl	46d8 <write>
     398:	e1a03000 	mov	r3, r0
     39c:	e3530c02 	cmp	r3, #512	@ 0x200
     3a0:	0a000006 	beq	3c0 <writetest1+0xa4>
     3a4:	e59f317c 	ldr	r3, [pc, #380]	@ 528 <writetest1+0x20c>
     3a8:	e5933000 	ldr	r3, [r3]
     3ac:	e51b2008 	ldr	r2, [fp, #-8]
     3b0:	e59f1188 	ldr	r1, [pc, #392]	@ 540 <writetest1+0x224>
     3b4:	e1a00003 	mov	r0, r3
     3b8:	eb0011d6 	bl	4b18 <printf>
     3bc:	eb0010a1 	bl	4648 <exit>
     3c0:	e51b3008 	ldr	r3, [fp, #-8]
     3c4:	e2833001 	add	r3, r3, #1
     3c8:	e50b3008 	str	r3, [fp, #-8]
     3cc:	e51b3008 	ldr	r3, [fp, #-8]
     3d0:	e353008b 	cmp	r3, #139	@ 0x8b
     3d4:	9affffe8 	bls	37c <writetest1+0x60>
     3d8:	e51b0010 	ldr	r0, [fp, #-16]
     3dc:	eb0010c6 	bl	46fc <close>
     3e0:	e3a01000 	mov	r1, #0
     3e4:	e59f0148 	ldr	r0, [pc, #328]	@ 534 <writetest1+0x218>
     3e8:	eb0010de 	bl	4768 <open>
     3ec:	e50b0010 	str	r0, [fp, #-16]
     3f0:	e51b3010 	ldr	r3, [fp, #-16]
     3f4:	e3530000 	cmp	r3, #0
     3f8:	aa000005 	bge	414 <writetest1+0xf8>
     3fc:	e59f3124 	ldr	r3, [pc, #292]	@ 528 <writetest1+0x20c>
     400:	e5933000 	ldr	r3, [r3]
     404:	e59f1138 	ldr	r1, [pc, #312]	@ 544 <writetest1+0x228>
     408:	e1a00003 	mov	r0, r3
     40c:	eb0011c1 	bl	4b18 <printf>
     410:	eb00108c 	bl	4648 <exit>
     414:	e3a03000 	mov	r3, #0
     418:	e50b300c 	str	r3, [fp, #-12]
     41c:	e3a02c02 	mov	r2, #512	@ 0x200
     420:	e59f1114 	ldr	r1, [pc, #276]	@ 53c <writetest1+0x220>
     424:	e51b0010 	ldr	r0, [fp, #-16]
     428:	eb0010a1 	bl	46b4 <read>
     42c:	e50b0008 	str	r0, [fp, #-8]
     430:	e51b3008 	ldr	r3, [fp, #-8]
     434:	e3530000 	cmp	r3, #0
     438:	1a000009 	bne	464 <writetest1+0x148>
     43c:	e51b300c 	ldr	r3, [fp, #-12]
     440:	e353008b 	cmp	r3, #139	@ 0x8b
     444:	1a000021 	bne	4d0 <writetest1+0x1b4>
     448:	e59f30d8 	ldr	r3, [pc, #216]	@ 528 <writetest1+0x20c>
     44c:	e5933000 	ldr	r3, [r3]
     450:	e51b200c 	ldr	r2, [fp, #-12]
     454:	e59f10ec 	ldr	r1, [pc, #236]	@ 548 <writetest1+0x22c>
     458:	e1a00003 	mov	r0, r3
     45c:	eb0011ad 	bl	4b18 <printf>
     460:	eb001078 	bl	4648 <exit>
     464:	e51b3008 	ldr	r3, [fp, #-8]
     468:	e3530c02 	cmp	r3, #512	@ 0x200
     46c:	0a000006 	beq	48c <writetest1+0x170>
     470:	e59f30b0 	ldr	r3, [pc, #176]	@ 528 <writetest1+0x20c>
     474:	e5933000 	ldr	r3, [r3]
     478:	e51b2008 	ldr	r2, [fp, #-8]
     47c:	e59f10c8 	ldr	r1, [pc, #200]	@ 54c <writetest1+0x230>
     480:	e1a00003 	mov	r0, r3
     484:	eb0011a3 	bl	4b18 <printf>
     488:	eb00106e 	bl	4648 <exit>
     48c:	e59f30a8 	ldr	r3, [pc, #168]	@ 53c <writetest1+0x220>
     490:	e5933000 	ldr	r3, [r3]
     494:	e51b200c 	ldr	r2, [fp, #-12]
     498:	e1520003 	cmp	r2, r3
     49c:	0a000007 	beq	4c0 <writetest1+0x1a4>
     4a0:	e59f3080 	ldr	r3, [pc, #128]	@ 528 <writetest1+0x20c>
     4a4:	e5930000 	ldr	r0, [r3]
     4a8:	e59f308c 	ldr	r3, [pc, #140]	@ 53c <writetest1+0x220>
     4ac:	e5933000 	ldr	r3, [r3]
     4b0:	e51b200c 	ldr	r2, [fp, #-12]
     4b4:	e59f1094 	ldr	r1, [pc, #148]	@ 550 <writetest1+0x234>
     4b8:	eb001196 	bl	4b18 <printf>
     4bc:	eb001061 	bl	4648 <exit>
     4c0:	e51b300c 	ldr	r3, [fp, #-12]
     4c4:	e2833001 	add	r3, r3, #1
     4c8:	e50b300c 	str	r3, [fp, #-12]
     4cc:	eaffffd2 	b	41c <writetest1+0x100>
     4d0:	e1a00000 	nop			@ (mov r0, r0)
     4d4:	e51b0010 	ldr	r0, [fp, #-16]
     4d8:	eb001087 	bl	46fc <close>
     4dc:	e59f0050 	ldr	r0, [pc, #80]	@ 534 <writetest1+0x218>
     4e0:	eb0010b2 	bl	47b0 <unlink>
     4e4:	e1a03000 	mov	r3, r0
     4e8:	e3530000 	cmp	r3, #0
     4ec:	aa000005 	bge	508 <writetest1+0x1ec>
     4f0:	e59f3030 	ldr	r3, [pc, #48]	@ 528 <writetest1+0x20c>
     4f4:	e5933000 	ldr	r3, [r3]
     4f8:	e59f1054 	ldr	r1, [pc, #84]	@ 554 <writetest1+0x238>
     4fc:	e1a00003 	mov	r0, r3
     500:	eb001184 	bl	4b18 <printf>
     504:	eb00104f 	bl	4648 <exit>
     508:	e59f3018 	ldr	r3, [pc, #24]	@ 528 <writetest1+0x20c>
     50c:	e5933000 	ldr	r3, [r3]
     510:	e59f1040 	ldr	r1, [pc, #64]	@ 558 <writetest1+0x23c>
     514:	e1a00003 	mov	r0, r3
     518:	eb00117e 	bl	4b18 <printf>
     51c:	e1a00000 	nop			@ (mov r0, r0)
     520:	e24bd004 	sub	sp, fp, #4
     524:	e8bd8800 	pop	{fp, pc}
     528:	00006a20 	.word	0x00006a20
     52c:	00005398 	.word	0x00005398
     530:	00000202 	.word	0x00000202
     534:	000053a8 	.word	0x000053a8
     538:	000053ac 	.word	0x000053ac
     53c:	00006a3c 	.word	0x00006a3c
     540:	000053c8 	.word	0x000053c8
     544:	000053e8 	.word	0x000053e8
     548:	00005404 	.word	0x00005404
     54c:	00005424 	.word	0x00005424
     550:	00005434 	.word	0x00005434
     554:	00005454 	.word	0x00005454
     558:	00005468 	.word	0x00005468

0000055c <createtest>:
     55c:	e92d4800 	push	{fp, lr}
     560:	e28db004 	add	fp, sp, #4
     564:	e24dd008 	sub	sp, sp, #8
     568:	e59f30f4 	ldr	r3, [pc, #244]	@ 664 <createtest+0x108>
     56c:	e5933000 	ldr	r3, [r3]
     570:	e59f10f0 	ldr	r1, [pc, #240]	@ 668 <createtest+0x10c>
     574:	e1a00003 	mov	r0, r3
     578:	eb001166 	bl	4b18 <printf>
     57c:	e59f30e8 	ldr	r3, [pc, #232]	@ 66c <createtest+0x110>
     580:	e3a02061 	mov	r2, #97	@ 0x61
     584:	e5c32000 	strb	r2, [r3]
     588:	e59f30dc 	ldr	r3, [pc, #220]	@ 66c <createtest+0x110>
     58c:	e3a02000 	mov	r2, #0
     590:	e5c32002 	strb	r2, [r3, #2]
     594:	e3a03000 	mov	r3, #0
     598:	e50b3008 	str	r3, [fp, #-8]
     59c:	ea00000e 	b	5dc <createtest+0x80>
     5a0:	e51b3008 	ldr	r3, [fp, #-8]
     5a4:	e6ef3073 	uxtb	r3, r3
     5a8:	e2833030 	add	r3, r3, #48	@ 0x30
     5ac:	e6ef2073 	uxtb	r2, r3
     5b0:	e59f30b4 	ldr	r3, [pc, #180]	@ 66c <createtest+0x110>
     5b4:	e5c32001 	strb	r2, [r3, #1]
     5b8:	e59f10b0 	ldr	r1, [pc, #176]	@ 670 <createtest+0x114>
     5bc:	e59f00a8 	ldr	r0, [pc, #168]	@ 66c <createtest+0x110>
     5c0:	eb001068 	bl	4768 <open>
     5c4:	e50b000c 	str	r0, [fp, #-12]
     5c8:	e51b000c 	ldr	r0, [fp, #-12]
     5cc:	eb00104a 	bl	46fc <close>
     5d0:	e51b3008 	ldr	r3, [fp, #-8]
     5d4:	e2833001 	add	r3, r3, #1
     5d8:	e50b3008 	str	r3, [fp, #-8]
     5dc:	e51b3008 	ldr	r3, [fp, #-8]
     5e0:	e3530033 	cmp	r3, #51	@ 0x33
     5e4:	daffffed 	ble	5a0 <createtest+0x44>
     5e8:	e59f307c 	ldr	r3, [pc, #124]	@ 66c <createtest+0x110>
     5ec:	e3a02061 	mov	r2, #97	@ 0x61
     5f0:	e5c32000 	strb	r2, [r3]
     5f4:	e59f3070 	ldr	r3, [pc, #112]	@ 66c <createtest+0x110>
     5f8:	e3a02000 	mov	r2, #0
     5fc:	e5c32002 	strb	r2, [r3, #2]
     600:	e3a03000 	mov	r3, #0
     604:	e50b3008 	str	r3, [fp, #-8]
     608:	ea00000a 	b	638 <createtest+0xdc>
     60c:	e51b3008 	ldr	r3, [fp, #-8]
     610:	e6ef3073 	uxtb	r3, r3
     614:	e2833030 	add	r3, r3, #48	@ 0x30
     618:	e6ef2073 	uxtb	r2, r3
     61c:	e59f3048 	ldr	r3, [pc, #72]	@ 66c <createtest+0x110>
     620:	e5c32001 	strb	r2, [r3, #1]
     624:	e59f0040 	ldr	r0, [pc, #64]	@ 66c <createtest+0x110>
     628:	eb001060 	bl	47b0 <unlink>
     62c:	e51b3008 	ldr	r3, [fp, #-8]
     630:	e2833001 	add	r3, r3, #1
     634:	e50b3008 	str	r3, [fp, #-8]
     638:	e51b3008 	ldr	r3, [fp, #-8]
     63c:	e3530033 	cmp	r3, #51	@ 0x33
     640:	dafffff1 	ble	60c <createtest+0xb0>
     644:	e59f3018 	ldr	r3, [pc, #24]	@ 664 <createtest+0x108>
     648:	e5933000 	ldr	r3, [r3]
     64c:	e59f1020 	ldr	r1, [pc, #32]	@ 674 <createtest+0x118>
     650:	e1a00003 	mov	r0, r3
     654:	eb00112f 	bl	4b18 <printf>
     658:	e1a00000 	nop			@ (mov r0, r0)
     65c:	e24bd004 	sub	sp, fp, #4
     660:	e8bd8800 	pop	{fp, pc}
     664:	00006a20 	.word	0x00006a20
     668:	00005478 	.word	0x00005478
     66c:	00008a3c 	.word	0x00008a3c
     670:	00000202 	.word	0x00000202
     674:	000054a0 	.word	0x000054a0

00000678 <dirtest>:
     678:	e92d4800 	push	{fp, lr}
     67c:	e28db004 	add	fp, sp, #4
     680:	e59f30d8 	ldr	r3, [pc, #216]	@ 760 <dirtest+0xe8>
     684:	e5933000 	ldr	r3, [r3]
     688:	e59f10d4 	ldr	r1, [pc, #212]	@ 764 <dirtest+0xec>
     68c:	e1a00003 	mov	r0, r3
     690:	eb001120 	bl	4b18 <printf>
     694:	e59f00cc 	ldr	r0, [pc, #204]	@ 768 <dirtest+0xf0>
     698:	eb00105f 	bl	481c <mkdir>
     69c:	e1a03000 	mov	r3, r0
     6a0:	e3530000 	cmp	r3, #0
     6a4:	aa000005 	bge	6c0 <dirtest+0x48>
     6a8:	e59f30b0 	ldr	r3, [pc, #176]	@ 760 <dirtest+0xe8>
     6ac:	e5933000 	ldr	r3, [r3]
     6b0:	e59f10b4 	ldr	r1, [pc, #180]	@ 76c <dirtest+0xf4>
     6b4:	e1a00003 	mov	r0, r3
     6b8:	eb001116 	bl	4b18 <printf>
     6bc:	eb000fe1 	bl	4648 <exit>
     6c0:	e59f00a0 	ldr	r0, [pc, #160]	@ 768 <dirtest+0xf0>
     6c4:	eb00105d 	bl	4840 <chdir>
     6c8:	e1a03000 	mov	r3, r0
     6cc:	e3530000 	cmp	r3, #0
     6d0:	aa000005 	bge	6ec <dirtest+0x74>
     6d4:	e59f3084 	ldr	r3, [pc, #132]	@ 760 <dirtest+0xe8>
     6d8:	e5933000 	ldr	r3, [r3]
     6dc:	e59f108c 	ldr	r1, [pc, #140]	@ 770 <dirtest+0xf8>
     6e0:	e1a00003 	mov	r0, r3
     6e4:	eb00110b 	bl	4b18 <printf>
     6e8:	eb000fd6 	bl	4648 <exit>
     6ec:	e59f0080 	ldr	r0, [pc, #128]	@ 774 <dirtest+0xfc>
     6f0:	eb001052 	bl	4840 <chdir>
     6f4:	e1a03000 	mov	r3, r0
     6f8:	e3530000 	cmp	r3, #0
     6fc:	aa000005 	bge	718 <dirtest+0xa0>
     700:	e59f3058 	ldr	r3, [pc, #88]	@ 760 <dirtest+0xe8>
     704:	e5933000 	ldr	r3, [r3]
     708:	e59f1068 	ldr	r1, [pc, #104]	@ 778 <dirtest+0x100>
     70c:	e1a00003 	mov	r0, r3
     710:	eb001100 	bl	4b18 <printf>
     714:	eb000fcb 	bl	4648 <exit>
     718:	e59f0048 	ldr	r0, [pc, #72]	@ 768 <dirtest+0xf0>
     71c:	eb001023 	bl	47b0 <unlink>
     720:	e1a03000 	mov	r3, r0
     724:	e3530000 	cmp	r3, #0
     728:	aa000005 	bge	744 <dirtest+0xcc>
     72c:	e59f302c 	ldr	r3, [pc, #44]	@ 760 <dirtest+0xe8>
     730:	e5933000 	ldr	r3, [r3]
     734:	e59f1040 	ldr	r1, [pc, #64]	@ 77c <dirtest+0x104>
     738:	e1a00003 	mov	r0, r3
     73c:	eb0010f5 	bl	4b18 <printf>
     740:	eb000fc0 	bl	4648 <exit>
     744:	e59f3014 	ldr	r3, [pc, #20]	@ 760 <dirtest+0xe8>
     748:	e5933000 	ldr	r3, [r3]
     74c:	e59f1010 	ldr	r1, [pc, #16]	@ 764 <dirtest+0xec>
     750:	e1a00003 	mov	r0, r3
     754:	eb0010ef 	bl	4b18 <printf>
     758:	e1a00000 	nop			@ (mov r0, r0)
     75c:	e8bd8800 	pop	{fp, pc}
     760:	00006a20 	.word	0x00006a20
     764:	000054c8 	.word	0x000054c8
     768:	000054d4 	.word	0x000054d4
     76c:	000054dc 	.word	0x000054dc
     770:	000054ec 	.word	0x000054ec
     774:	00005500 	.word	0x00005500
     778:	00005504 	.word	0x00005504
     77c:	00005518 	.word	0x00005518

00000780 <exectest>:
     780:	e92d4800 	push	{fp, lr}
     784:	e28db004 	add	fp, sp, #4
     788:	e59f3044 	ldr	r3, [pc, #68]	@ 7d4 <exectest+0x54>
     78c:	e5933000 	ldr	r3, [r3]
     790:	e59f1040 	ldr	r1, [pc, #64]	@ 7d8 <exectest+0x58>
     794:	e1a00003 	mov	r0, r3
     798:	eb0010de 	bl	4b18 <printf>
     79c:	e59f1038 	ldr	r1, [pc, #56]	@ 7dc <exectest+0x5c>
     7a0:	e59f0038 	ldr	r0, [pc, #56]	@ 7e0 <exectest+0x60>
     7a4:	eb000fe6 	bl	4744 <exec>
     7a8:	e1a03000 	mov	r3, r0
     7ac:	e3530000 	cmp	r3, #0
     7b0:	aa000005 	bge	7cc <exectest+0x4c>
     7b4:	e59f3018 	ldr	r3, [pc, #24]	@ 7d4 <exectest+0x54>
     7b8:	e5933000 	ldr	r3, [r3]
     7bc:	e59f1020 	ldr	r1, [pc, #32]	@ 7e4 <exectest+0x64>
     7c0:	e1a00003 	mov	r0, r3
     7c4:	eb0010d3 	bl	4b18 <printf>
     7c8:	eb000f9e 	bl	4648 <exit>
     7cc:	e1a00000 	nop			@ (mov r0, r0)
     7d0:	e8bd8800 	pop	{fp, pc}
     7d4:	00006a20 	.word	0x00006a20
     7d8:	0000552c 	.word	0x0000552c
     7dc:	00006a0c 	.word	0x00006a0c
     7e0:	000051d4 	.word	0x000051d4
     7e4:	00005538 	.word	0x00005538

000007e8 <pipe1>:
     7e8:	e92d4800 	push	{fp, lr}
     7ec:	e28db004 	add	fp, sp, #4
     7f0:	e24dd020 	sub	sp, sp, #32
     7f4:	e24b3024 	sub	r3, fp, #36	@ 0x24
     7f8:	e1a00003 	mov	r0, r3
     7fc:	eb000fa3 	bl	4690 <pipe>
     800:	e1a03000 	mov	r3, r0
     804:	e3530000 	cmp	r3, #0
     808:	0a000003 	beq	81c <pipe1+0x34>
     80c:	e59f1218 	ldr	r1, [pc, #536]	@ a2c <pipe1+0x244>
     810:	e3a00001 	mov	r0, #1
     814:	eb0010bf 	bl	4b18 <printf>
     818:	eb000f8a 	bl	4648 <exit>
     81c:	eb000f80 	bl	4624 <fork>
     820:	e50b001c 	str	r0, [fp, #-28]	@ 0xffffffe4
     824:	e3a03000 	mov	r3, #0
     828:	e50b3008 	str	r3, [fp, #-8]
     82c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     830:	e3530000 	cmp	r3, #0
     834:	1a00002c 	bne	8ec <pipe1+0x104>
     838:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
     83c:	e1a00003 	mov	r0, r3
     840:	eb000fad 	bl	46fc <close>
     844:	e3a03000 	mov	r3, #0
     848:	e50b3010 	str	r3, [fp, #-16]
     84c:	ea000022 	b	8dc <pipe1+0xf4>
     850:	e3a03000 	mov	r3, #0
     854:	e50b300c 	str	r3, [fp, #-12]
     858:	ea00000b 	b	88c <pipe1+0xa4>
     85c:	e51b3008 	ldr	r3, [fp, #-8]
     860:	e2832001 	add	r2, r3, #1
     864:	e50b2008 	str	r2, [fp, #-8]
     868:	e6ef1073 	uxtb	r1, r3
     86c:	e59f21bc 	ldr	r2, [pc, #444]	@ a30 <pipe1+0x248>
     870:	e51b300c 	ldr	r3, [fp, #-12]
     874:	e0823003 	add	r3, r2, r3
     878:	e1a02001 	mov	r2, r1
     87c:	e5c32000 	strb	r2, [r3]
     880:	e51b300c 	ldr	r3, [fp, #-12]
     884:	e2833001 	add	r3, r3, #1
     888:	e50b300c 	str	r3, [fp, #-12]
     88c:	e51b300c 	ldr	r3, [fp, #-12]
     890:	e59f219c 	ldr	r2, [pc, #412]	@ a34 <pipe1+0x24c>
     894:	e1530002 	cmp	r3, r2
     898:	daffffef 	ble	85c <pipe1+0x74>
     89c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     8a0:	e59f2190 	ldr	r2, [pc, #400]	@ a38 <pipe1+0x250>
     8a4:	e59f1184 	ldr	r1, [pc, #388]	@ a30 <pipe1+0x248>
     8a8:	e1a00003 	mov	r0, r3
     8ac:	eb000f89 	bl	46d8 <write>
     8b0:	e1a03000 	mov	r3, r0
     8b4:	e59f217c 	ldr	r2, [pc, #380]	@ a38 <pipe1+0x250>
     8b8:	e1530002 	cmp	r3, r2
     8bc:	0a000003 	beq	8d0 <pipe1+0xe8>
     8c0:	e59f1174 	ldr	r1, [pc, #372]	@ a3c <pipe1+0x254>
     8c4:	e3a00001 	mov	r0, #1
     8c8:	eb001092 	bl	4b18 <printf>
     8cc:	eb000f5d 	bl	4648 <exit>
     8d0:	e51b3010 	ldr	r3, [fp, #-16]
     8d4:	e2833001 	add	r3, r3, #1
     8d8:	e50b3010 	str	r3, [fp, #-16]
     8dc:	e51b3010 	ldr	r3, [fp, #-16]
     8e0:	e3530004 	cmp	r3, #4
     8e4:	daffffd9 	ble	850 <pipe1+0x68>
     8e8:	eb000f56 	bl	4648 <exit>
     8ec:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     8f0:	e3530000 	cmp	r3, #0
     8f4:	da000046 	ble	a14 <pipe1+0x22c>
     8f8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
     8fc:	e1a00003 	mov	r0, r3
     900:	eb000f7d 	bl	46fc <close>
     904:	e3a03000 	mov	r3, #0
     908:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     90c:	e3a03001 	mov	r3, #1
     910:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     914:	ea000024 	b	9ac <pipe1+0x1c4>
     918:	e3a03000 	mov	r3, #0
     91c:	e50b300c 	str	r3, [fp, #-12]
     920:	ea000011 	b	96c <pipe1+0x184>
     924:	e59f2104 	ldr	r2, [pc, #260]	@ a30 <pipe1+0x248>
     928:	e51b300c 	ldr	r3, [fp, #-12]
     92c:	e0823003 	add	r3, r2, r3
     930:	e5d33000 	ldrb	r3, [r3]
     934:	e1a01003 	mov	r1, r3
     938:	e51b3008 	ldr	r3, [fp, #-8]
     93c:	e2832001 	add	r2, r3, #1
     940:	e50b2008 	str	r2, [fp, #-8]
     944:	e6ef3073 	uxtb	r3, r3
     948:	e1510003 	cmp	r1, r3
     94c:	0a000003 	beq	960 <pipe1+0x178>
     950:	e59f10e8 	ldr	r1, [pc, #232]	@ a40 <pipe1+0x258>
     954:	e3a00001 	mov	r0, #1
     958:	eb00106e 	bl	4b18 <printf>
     95c:	ea000030 	b	a24 <pipe1+0x23c>
     960:	e51b300c 	ldr	r3, [fp, #-12]
     964:	e2833001 	add	r3, r3, #1
     968:	e50b300c 	str	r3, [fp, #-12]
     96c:	e51b200c 	ldr	r2, [fp, #-12]
     970:	e51b3010 	ldr	r3, [fp, #-16]
     974:	e1520003 	cmp	r2, r3
     978:	baffffe9 	blt	924 <pipe1+0x13c>
     97c:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     980:	e51b3010 	ldr	r3, [fp, #-16]
     984:	e0823003 	add	r3, r2, r3
     988:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
     98c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     990:	e1a03083 	lsl	r3, r3, #1
     994:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     998:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     99c:	e3530a02 	cmp	r3, #8192	@ 0x2000
     9a0:	9a000001 	bls	9ac <pipe1+0x1c4>
     9a4:	e3a03a02 	mov	r3, #8192	@ 0x2000
     9a8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     9ac:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
     9b0:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
     9b4:	e59f1074 	ldr	r1, [pc, #116]	@ a30 <pipe1+0x248>
     9b8:	e1a00003 	mov	r0, r3
     9bc:	eb000f3c 	bl	46b4 <read>
     9c0:	e50b0010 	str	r0, [fp, #-16]
     9c4:	e51b3010 	ldr	r3, [fp, #-16]
     9c8:	e3530000 	cmp	r3, #0
     9cc:	caffffd1 	bgt	918 <pipe1+0x130>
     9d0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     9d4:	e59f2068 	ldr	r2, [pc, #104]	@ a44 <pipe1+0x25c>
     9d8:	e1530002 	cmp	r3, r2
     9dc:	0a000004 	beq	9f4 <pipe1+0x20c>
     9e0:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
     9e4:	e59f105c 	ldr	r1, [pc, #92]	@ a48 <pipe1+0x260>
     9e8:	e3a00001 	mov	r0, #1
     9ec:	eb001049 	bl	4b18 <printf>
     9f0:	eb000f14 	bl	4648 <exit>
     9f4:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
     9f8:	e1a00003 	mov	r0, r3
     9fc:	eb000f3e 	bl	46fc <close>
     a00:	eb000f19 	bl	466c <wait>
     a04:	e59f1040 	ldr	r1, [pc, #64]	@ a4c <pipe1+0x264>
     a08:	e3a00001 	mov	r0, #1
     a0c:	eb001041 	bl	4b18 <printf>
     a10:	ea000003 	b	a24 <pipe1+0x23c>
     a14:	e59f1034 	ldr	r1, [pc, #52]	@ a50 <pipe1+0x268>
     a18:	e3a00001 	mov	r0, #1
     a1c:	eb00103d 	bl	4b18 <printf>
     a20:	eb000f08 	bl	4648 <exit>
     a24:	e24bd004 	sub	sp, fp, #4
     a28:	e8bd8800 	pop	{fp, pc}
     a2c:	0000554c 	.word	0x0000554c
     a30:	00006a3c 	.word	0x00006a3c
     a34:	00000408 	.word	0x00000408
     a38:	00000409 	.word	0x00000409
     a3c:	0000555c 	.word	0x0000555c
     a40:	0000556c 	.word	0x0000556c
     a44:	0000142d 	.word	0x0000142d
     a48:	0000557c 	.word	0x0000557c
     a4c:	000055a4 	.word	0x000055a4
     a50:	00005594 	.word	0x00005594

00000a54 <preempt>:
     a54:	e92d4800 	push	{fp, lr}
     a58:	e28db004 	add	fp, sp, #4
     a5c:	e24dd018 	sub	sp, sp, #24
     a60:	e59f1140 	ldr	r1, [pc, #320]	@ ba8 <preempt+0x154>
     a64:	e3a00001 	mov	r0, #1
     a68:	eb00102a 	bl	4b18 <printf>
     a6c:	eb000eec 	bl	4624 <fork>
     a70:	e50b0008 	str	r0, [fp, #-8]
     a74:	e51b3008 	ldr	r3, [fp, #-8]
     a78:	e3530000 	cmp	r3, #0
     a7c:	1a000001 	bne	a88 <preempt+0x34>
     a80:	e1a00000 	nop			@ (mov r0, r0)
     a84:	eafffffd 	b	a80 <preempt+0x2c>
     a88:	eb000ee5 	bl	4624 <fork>
     a8c:	e50b000c 	str	r0, [fp, #-12]
     a90:	e51b300c 	ldr	r3, [fp, #-12]
     a94:	e3530000 	cmp	r3, #0
     a98:	1a000001 	bne	aa4 <preempt+0x50>
     a9c:	e1a00000 	nop			@ (mov r0, r0)
     aa0:	eafffffd 	b	a9c <preempt+0x48>
     aa4:	e24b3018 	sub	r3, fp, #24
     aa8:	e1a00003 	mov	r0, r3
     aac:	eb000ef7 	bl	4690 <pipe>
     ab0:	eb000edb 	bl	4624 <fork>
     ab4:	e50b0010 	str	r0, [fp, #-16]
     ab8:	e51b3010 	ldr	r3, [fp, #-16]
     abc:	e3530000 	cmp	r3, #0
     ac0:	1a000012 	bne	b10 <preempt+0xbc>
     ac4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     ac8:	e1a00003 	mov	r0, r3
     acc:	eb000f0a 	bl	46fc <close>
     ad0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     ad4:	e3a02001 	mov	r2, #1
     ad8:	e59f10cc 	ldr	r1, [pc, #204]	@ bac <preempt+0x158>
     adc:	e1a00003 	mov	r0, r3
     ae0:	eb000efc 	bl	46d8 <write>
     ae4:	e1a03000 	mov	r3, r0
     ae8:	e3530001 	cmp	r3, #1
     aec:	0a000002 	beq	afc <preempt+0xa8>
     af0:	e59f10b8 	ldr	r1, [pc, #184]	@ bb0 <preempt+0x15c>
     af4:	e3a00001 	mov	r0, #1
     af8:	eb001006 	bl	4b18 <printf>
     afc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     b00:	e1a00003 	mov	r0, r3
     b04:	eb000efc 	bl	46fc <close>
     b08:	e1a00000 	nop			@ (mov r0, r0)
     b0c:	eafffffd 	b	b08 <preempt+0xb4>
     b10:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     b14:	e1a00003 	mov	r0, r3
     b18:	eb000ef7 	bl	46fc <close>
     b1c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b20:	e3a02a02 	mov	r2, #8192	@ 0x2000
     b24:	e59f1088 	ldr	r1, [pc, #136]	@ bb4 <preempt+0x160>
     b28:	e1a00003 	mov	r0, r3
     b2c:	eb000ee0 	bl	46b4 <read>
     b30:	e1a03000 	mov	r3, r0
     b34:	e3530001 	cmp	r3, #1
     b38:	0a000003 	beq	b4c <preempt+0xf8>
     b3c:	e59f1074 	ldr	r1, [pc, #116]	@ bb8 <preempt+0x164>
     b40:	e3a00001 	mov	r0, #1
     b44:	eb000ff3 	bl	4b18 <printf>
     b48:	ea000014 	b	ba0 <preempt+0x14c>
     b4c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     b50:	e1a00003 	mov	r0, r3
     b54:	eb000ee8 	bl	46fc <close>
     b58:	e59f105c 	ldr	r1, [pc, #92]	@ bbc <preempt+0x168>
     b5c:	e3a00001 	mov	r0, #1
     b60:	eb000fec 	bl	4b18 <printf>
     b64:	e51b0008 	ldr	r0, [fp, #-8]
     b68:	eb000eec 	bl	4720 <kill>
     b6c:	e51b000c 	ldr	r0, [fp, #-12]
     b70:	eb000eea 	bl	4720 <kill>
     b74:	e51b0010 	ldr	r0, [fp, #-16]
     b78:	eb000ee8 	bl	4720 <kill>
     b7c:	e59f103c 	ldr	r1, [pc, #60]	@ bc0 <preempt+0x16c>
     b80:	e3a00001 	mov	r0, #1
     b84:	eb000fe3 	bl	4b18 <printf>
     b88:	eb000eb7 	bl	466c <wait>
     b8c:	eb000eb6 	bl	466c <wait>
     b90:	eb000eb5 	bl	466c <wait>
     b94:	e59f1028 	ldr	r1, [pc, #40]	@ bc4 <preempt+0x170>
     b98:	e3a00001 	mov	r0, #1
     b9c:	eb000fdd 	bl	4b18 <printf>
     ba0:	e24bd004 	sub	sp, fp, #4
     ba4:	e8bd8800 	pop	{fp, pc}
     ba8:	000055b0 	.word	0x000055b0
     bac:	000055bc 	.word	0x000055bc
     bb0:	000055c0 	.word	0x000055c0
     bb4:	00006a3c 	.word	0x00006a3c
     bb8:	000055d4 	.word	0x000055d4
     bbc:	000055e8 	.word	0x000055e8
     bc0:	000055f4 	.word	0x000055f4
     bc4:	00005600 	.word	0x00005600

00000bc8 <exitwait>:
     bc8:	e92d4800 	push	{fp, lr}
     bcc:	e28db004 	add	fp, sp, #4
     bd0:	e24dd008 	sub	sp, sp, #8
     bd4:	e3a03000 	mov	r3, #0
     bd8:	e50b3008 	str	r3, [fp, #-8]
     bdc:	ea000018 	b	c44 <exitwait+0x7c>
     be0:	eb000e8f 	bl	4624 <fork>
     be4:	e50b000c 	str	r0, [fp, #-12]
     be8:	e51b300c 	ldr	r3, [fp, #-12]
     bec:	e3530000 	cmp	r3, #0
     bf0:	aa000003 	bge	c04 <exitwait+0x3c>
     bf4:	e59f1068 	ldr	r1, [pc, #104]	@ c64 <exitwait+0x9c>
     bf8:	e3a00001 	mov	r0, #1
     bfc:	eb000fc5 	bl	4b18 <printf>
     c00:	ea000015 	b	c5c <exitwait+0x94>
     c04:	e51b300c 	ldr	r3, [fp, #-12]
     c08:	e3530000 	cmp	r3, #0
     c0c:	0a000008 	beq	c34 <exitwait+0x6c>
     c10:	eb000e95 	bl	466c <wait>
     c14:	e1a02000 	mov	r2, r0
     c18:	e51b300c 	ldr	r3, [fp, #-12]
     c1c:	e1530002 	cmp	r3, r2
     c20:	0a000004 	beq	c38 <exitwait+0x70>
     c24:	e59f103c 	ldr	r1, [pc, #60]	@ c68 <exitwait+0xa0>
     c28:	e3a00001 	mov	r0, #1
     c2c:	eb000fb9 	bl	4b18 <printf>
     c30:	ea000009 	b	c5c <exitwait+0x94>
     c34:	eb000e83 	bl	4648 <exit>
     c38:	e51b3008 	ldr	r3, [fp, #-8]
     c3c:	e2833001 	add	r3, r3, #1
     c40:	e50b3008 	str	r3, [fp, #-8]
     c44:	e51b3008 	ldr	r3, [fp, #-8]
     c48:	e3530063 	cmp	r3, #99	@ 0x63
     c4c:	daffffe3 	ble	be0 <exitwait+0x18>
     c50:	e59f1014 	ldr	r1, [pc, #20]	@ c6c <exitwait+0xa4>
     c54:	e3a00001 	mov	r0, #1
     c58:	eb000fae 	bl	4b18 <printf>
     c5c:	e24bd004 	sub	sp, fp, #4
     c60:	e8bd8800 	pop	{fp, pc}
     c64:	0000560c 	.word	0x0000560c
     c68:	0000561c 	.word	0x0000561c
     c6c:	0000562c 	.word	0x0000562c

00000c70 <mem>:
     c70:	e92d4800 	push	{fp, lr}
     c74:	e28db004 	add	fp, sp, #4
     c78:	e24dd010 	sub	sp, sp, #16
     c7c:	e59f10dc 	ldr	r1, [pc, #220]	@ d60 <mem+0xf0>
     c80:	e3a00001 	mov	r0, #1
     c84:	eb000fa3 	bl	4b18 <printf>
     c88:	eb000efe 	bl	4888 <getpid>
     c8c:	e50b000c 	str	r0, [fp, #-12]
     c90:	eb000e63 	bl	4624 <fork>
     c94:	e50b0010 	str	r0, [fp, #-16]
     c98:	e51b3010 	ldr	r3, [fp, #-16]
     c9c:	e3530000 	cmp	r3, #0
     ca0:	1a00002a 	bne	d50 <mem+0xe0>
     ca4:	e3a03000 	mov	r3, #0
     ca8:	e50b3008 	str	r3, [fp, #-8]
     cac:	ea000004 	b	cc4 <mem+0x54>
     cb0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     cb4:	e51b2008 	ldr	r2, [fp, #-8]
     cb8:	e5832000 	str	r2, [r3]
     cbc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     cc0:	e50b3008 	str	r3, [fp, #-8]
     cc4:	e59f0098 	ldr	r0, [pc, #152]	@ d64 <mem+0xf4>
     cc8:	eb0010a1 	bl	4f54 <malloc>
     ccc:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
     cd0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     cd4:	e3530000 	cmp	r3, #0
     cd8:	1afffff4 	bne	cb0 <mem+0x40>
     cdc:	ea000006 	b	cfc <mem+0x8c>
     ce0:	e51b3008 	ldr	r3, [fp, #-8]
     ce4:	e5933000 	ldr	r3, [r3]
     ce8:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
     cec:	e51b0008 	ldr	r0, [fp, #-8]
     cf0:	eb001016 	bl	4d50 <free>
     cf4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     cf8:	e50b3008 	str	r3, [fp, #-8]
     cfc:	e51b3008 	ldr	r3, [fp, #-8]
     d00:	e3530000 	cmp	r3, #0
     d04:	1afffff5 	bne	ce0 <mem+0x70>
     d08:	e3a00a05 	mov	r0, #20480	@ 0x5000
     d0c:	eb001090 	bl	4f54 <malloc>
     d10:	e50b0008 	str	r0, [fp, #-8]
     d14:	e51b3008 	ldr	r3, [fp, #-8]
     d18:	e3530000 	cmp	r3, #0
     d1c:	1a000005 	bne	d38 <mem+0xc8>
     d20:	e59f1040 	ldr	r1, [pc, #64]	@ d68 <mem+0xf8>
     d24:	e3a00001 	mov	r0, #1
     d28:	eb000f7a 	bl	4b18 <printf>
     d2c:	e51b000c 	ldr	r0, [fp, #-12]
     d30:	eb000e7a 	bl	4720 <kill>
     d34:	eb000e43 	bl	4648 <exit>
     d38:	e51b0008 	ldr	r0, [fp, #-8]
     d3c:	eb001003 	bl	4d50 <free>
     d40:	e59f1024 	ldr	r1, [pc, #36]	@ d6c <mem+0xfc>
     d44:	e3a00001 	mov	r0, #1
     d48:	eb000f72 	bl	4b18 <printf>
     d4c:	eb000e3d 	bl	4648 <exit>
     d50:	eb000e45 	bl	466c <wait>
     d54:	e1a00000 	nop			@ (mov r0, r0)
     d58:	e24bd004 	sub	sp, fp, #4
     d5c:	e8bd8800 	pop	{fp, pc}
     d60:	0000563c 	.word	0x0000563c
     d64:	00002711 	.word	0x00002711
     d68:	00005648 	.word	0x00005648
     d6c:	00005664 	.word	0x00005664

00000d70 <sharedfd>:
     d70:	e92d4800 	push	{fp, lr}
     d74:	e28db004 	add	fp, sp, #4
     d78:	e24dd028 	sub	sp, sp, #40	@ 0x28
     d7c:	e59f1208 	ldr	r1, [pc, #520]	@ f8c <sharedfd+0x21c>
     d80:	e3a00001 	mov	r0, #1
     d84:	eb000f63 	bl	4b18 <printf>
     d88:	e59f0200 	ldr	r0, [pc, #512]	@ f90 <sharedfd+0x220>
     d8c:	eb000e87 	bl	47b0 <unlink>
     d90:	e59f11fc 	ldr	r1, [pc, #508]	@ f94 <sharedfd+0x224>
     d94:	e59f01f4 	ldr	r0, [pc, #500]	@ f90 <sharedfd+0x220>
     d98:	eb000e72 	bl	4768 <open>
     d9c:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
     da0:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     da4:	e3530000 	cmp	r3, #0
     da8:	aa000003 	bge	dbc <sharedfd+0x4c>
     dac:	e59f11e4 	ldr	r1, [pc, #484]	@ f98 <sharedfd+0x228>
     db0:	e3a00001 	mov	r0, #1
     db4:	eb000f57 	bl	4b18 <printf>
     db8:	ea000071 	b	f84 <sharedfd+0x214>
     dbc:	eb000e18 	bl	4624 <fork>
     dc0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     dc4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     dc8:	e3530000 	cmp	r3, #0
     dcc:	1a000001 	bne	dd8 <sharedfd+0x68>
     dd0:	e3a01063 	mov	r1, #99	@ 0x63
     dd4:	ea000000 	b	ddc <sharedfd+0x6c>
     dd8:	e3a01070 	mov	r1, #112	@ 0x70
     ddc:	e24b3028 	sub	r3, fp, #40	@ 0x28
     de0:	e3a0200a 	mov	r2, #10
     de4:	e1a00003 	mov	r0, r3
     de8:	eb000cf8 	bl	41d0 <memset>
     dec:	e3a03000 	mov	r3, #0
     df0:	e50b3008 	str	r3, [fp, #-8]
     df4:	ea00000e 	b	e34 <sharedfd+0xc4>
     df8:	e24b3028 	sub	r3, fp, #40	@ 0x28
     dfc:	e3a0200a 	mov	r2, #10
     e00:	e1a01003 	mov	r1, r3
     e04:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
     e08:	eb000e32 	bl	46d8 <write>
     e0c:	e1a03000 	mov	r3, r0
     e10:	e353000a 	cmp	r3, #10
     e14:	0a000003 	beq	e28 <sharedfd+0xb8>
     e18:	e59f117c 	ldr	r1, [pc, #380]	@ f9c <sharedfd+0x22c>
     e1c:	e3a00001 	mov	r0, #1
     e20:	eb000f3c 	bl	4b18 <printf>
     e24:	ea000005 	b	e40 <sharedfd+0xd0>
     e28:	e51b3008 	ldr	r3, [fp, #-8]
     e2c:	e2833001 	add	r3, r3, #1
     e30:	e50b3008 	str	r3, [fp, #-8]
     e34:	e51b3008 	ldr	r3, [fp, #-8]
     e38:	e3530ffa 	cmp	r3, #1000	@ 0x3e8
     e3c:	baffffed 	blt	df8 <sharedfd+0x88>
     e40:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     e44:	e3530000 	cmp	r3, #0
     e48:	1a000000 	bne	e50 <sharedfd+0xe0>
     e4c:	eb000dfd 	bl	4648 <exit>
     e50:	eb000e05 	bl	466c <wait>
     e54:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
     e58:	eb000e27 	bl	46fc <close>
     e5c:	e3a01000 	mov	r1, #0
     e60:	e59f0128 	ldr	r0, [pc, #296]	@ f90 <sharedfd+0x220>
     e64:	eb000e3f 	bl	4768 <open>
     e68:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
     e6c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
     e70:	e3530000 	cmp	r3, #0
     e74:	aa000003 	bge	e88 <sharedfd+0x118>
     e78:	e59f1120 	ldr	r1, [pc, #288]	@ fa0 <sharedfd+0x230>
     e7c:	e3a00001 	mov	r0, #1
     e80:	eb000f24 	bl	4b18 <printf>
     e84:	ea00003e 	b	f84 <sharedfd+0x214>
     e88:	e3a03000 	mov	r3, #0
     e8c:	e50b3010 	str	r3, [fp, #-16]
     e90:	e51b3010 	ldr	r3, [fp, #-16]
     e94:	e50b300c 	str	r3, [fp, #-12]
     e98:	ea00001a 	b	f08 <sharedfd+0x198>
     e9c:	e3a03000 	mov	r3, #0
     ea0:	e50b3008 	str	r3, [fp, #-8]
     ea4:	ea000014 	b	efc <sharedfd+0x18c>
     ea8:	e24b2028 	sub	r2, fp, #40	@ 0x28
     eac:	e51b3008 	ldr	r3, [fp, #-8]
     eb0:	e0823003 	add	r3, r2, r3
     eb4:	e5d33000 	ldrb	r3, [r3]
     eb8:	e3530063 	cmp	r3, #99	@ 0x63
     ebc:	1a000002 	bne	ecc <sharedfd+0x15c>
     ec0:	e51b300c 	ldr	r3, [fp, #-12]
     ec4:	e2833001 	add	r3, r3, #1
     ec8:	e50b300c 	str	r3, [fp, #-12]
     ecc:	e24b2028 	sub	r2, fp, #40	@ 0x28
     ed0:	e51b3008 	ldr	r3, [fp, #-8]
     ed4:	e0823003 	add	r3, r2, r3
     ed8:	e5d33000 	ldrb	r3, [r3]
     edc:	e3530070 	cmp	r3, #112	@ 0x70
     ee0:	1a000002 	bne	ef0 <sharedfd+0x180>
     ee4:	e51b3010 	ldr	r3, [fp, #-16]
     ee8:	e2833001 	add	r3, r3, #1
     eec:	e50b3010 	str	r3, [fp, #-16]
     ef0:	e51b3008 	ldr	r3, [fp, #-8]
     ef4:	e2833001 	add	r3, r3, #1
     ef8:	e50b3008 	str	r3, [fp, #-8]
     efc:	e51b3008 	ldr	r3, [fp, #-8]
     f00:	e3530009 	cmp	r3, #9
     f04:	9affffe7 	bls	ea8 <sharedfd+0x138>
     f08:	e24b3028 	sub	r3, fp, #40	@ 0x28
     f0c:	e3a0200a 	mov	r2, #10
     f10:	e1a01003 	mov	r1, r3
     f14:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
     f18:	eb000de5 	bl	46b4 <read>
     f1c:	e50b001c 	str	r0, [fp, #-28]	@ 0xffffffe4
     f20:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
     f24:	e3530000 	cmp	r3, #0
     f28:	caffffdb 	bgt	e9c <sharedfd+0x12c>
     f2c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
     f30:	eb000df1 	bl	46fc <close>
     f34:	e59f0054 	ldr	r0, [pc, #84]	@ f90 <sharedfd+0x220>
     f38:	eb000e1c 	bl	47b0 <unlink>
     f3c:	e51b300c 	ldr	r3, [fp, #-12]
     f40:	e59f205c 	ldr	r2, [pc, #92]	@ fa4 <sharedfd+0x234>
     f44:	e1530002 	cmp	r3, r2
     f48:	1a000007 	bne	f6c <sharedfd+0x1fc>
     f4c:	e51b3010 	ldr	r3, [fp, #-16]
     f50:	e59f204c 	ldr	r2, [pc, #76]	@ fa4 <sharedfd+0x234>
     f54:	e1530002 	cmp	r3, r2
     f58:	1a000003 	bne	f6c <sharedfd+0x1fc>
     f5c:	e59f1044 	ldr	r1, [pc, #68]	@ fa8 <sharedfd+0x238>
     f60:	e3a00001 	mov	r0, #1
     f64:	eb000eeb 	bl	4b18 <printf>
     f68:	ea000005 	b	f84 <sharedfd+0x214>
     f6c:	e51b3010 	ldr	r3, [fp, #-16]
     f70:	e51b200c 	ldr	r2, [fp, #-12]
     f74:	e59f1030 	ldr	r1, [pc, #48]	@ fac <sharedfd+0x23c>
     f78:	e3a00001 	mov	r0, #1
     f7c:	eb000ee5 	bl	4b18 <printf>
     f80:	eb000db0 	bl	4648 <exit>
     f84:	e24bd004 	sub	sp, fp, #4
     f88:	e8bd8800 	pop	{fp, pc}
     f8c:	0000566c 	.word	0x0000566c
     f90:	0000567c 	.word	0x0000567c
     f94:	00000202 	.word	0x00000202
     f98:	00005688 	.word	0x00005688
     f9c:	000056b4 	.word	0x000056b4
     fa0:	000056d4 	.word	0x000056d4
     fa4:	00002710 	.word	0x00002710
     fa8:	00005700 	.word	0x00005700
     fac:	00005710 	.word	0x00005710

00000fb0 <twofiles>:
     fb0:	e92d4800 	push	{fp, lr}
     fb4:	e28db004 	add	fp, sp, #4
     fb8:	e24dd020 	sub	sp, sp, #32
     fbc:	e59f1268 	ldr	r1, [pc, #616]	@ 122c <twofiles+0x27c>
     fc0:	e3a00001 	mov	r0, #1
     fc4:	eb000ed3 	bl	4b18 <printf>
     fc8:	e59f0260 	ldr	r0, [pc, #608]	@ 1230 <twofiles+0x280>
     fcc:	eb000df7 	bl	47b0 <unlink>
     fd0:	e59f025c 	ldr	r0, [pc, #604]	@ 1234 <twofiles+0x284>
     fd4:	eb000df5 	bl	47b0 <unlink>
     fd8:	eb000d91 	bl	4624 <fork>
     fdc:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
     fe0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
     fe4:	e3530000 	cmp	r3, #0
     fe8:	aa000003 	bge	ffc <twofiles+0x4c>
     fec:	e59f1244 	ldr	r1, [pc, #580]	@ 1238 <twofiles+0x288>
     ff0:	e3a00001 	mov	r0, #1
     ff4:	eb000ec7 	bl	4b18 <printf>
     ff8:	eb000d92 	bl	4648 <exit>
     ffc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    1000:	e3530000 	cmp	r3, #0
    1004:	0a000002 	beq	1014 <twofiles+0x64>
    1008:	e59f3220 	ldr	r3, [pc, #544]	@ 1230 <twofiles+0x280>
    100c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    1010:	ea000001 	b	101c <twofiles+0x6c>
    1014:	e59f3218 	ldr	r3, [pc, #536]	@ 1234 <twofiles+0x284>
    1018:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    101c:	e59f1218 	ldr	r1, [pc, #536]	@ 123c <twofiles+0x28c>
    1020:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
    1024:	eb000dcf 	bl	4768 <open>
    1028:	e50b001c 	str	r0, [fp, #-28]	@ 0xffffffe4
    102c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    1030:	e3530000 	cmp	r3, #0
    1034:	aa000003 	bge	1048 <twofiles+0x98>
    1038:	e59f1200 	ldr	r1, [pc, #512]	@ 1240 <twofiles+0x290>
    103c:	e3a00001 	mov	r0, #1
    1040:	eb000eb4 	bl	4b18 <printf>
    1044:	eb000d7f 	bl	4648 <exit>
    1048:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    104c:	e3530000 	cmp	r3, #0
    1050:	0a000001 	beq	105c <twofiles+0xac>
    1054:	e3a03070 	mov	r3, #112	@ 0x70
    1058:	ea000000 	b	1060 <twofiles+0xb0>
    105c:	e3a03063 	mov	r3, #99	@ 0x63
    1060:	e3a02c02 	mov	r2, #512	@ 0x200
    1064:	e1a01003 	mov	r1, r3
    1068:	e59f01d4 	ldr	r0, [pc, #468]	@ 1244 <twofiles+0x294>
    106c:	eb000c57 	bl	41d0 <memset>
    1070:	e3a03000 	mov	r3, #0
    1074:	e50b3008 	str	r3, [fp, #-8]
    1078:	ea00000f 	b	10bc <twofiles+0x10c>
    107c:	e3a02f7d 	mov	r2, #500	@ 0x1f4
    1080:	e59f11bc 	ldr	r1, [pc, #444]	@ 1244 <twofiles+0x294>
    1084:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
    1088:	eb000d92 	bl	46d8 <write>
    108c:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
    1090:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1094:	e3530f7d 	cmp	r3, #500	@ 0x1f4
    1098:	0a000004 	beq	10b0 <twofiles+0x100>
    109c:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
    10a0:	e59f11a0 	ldr	r1, [pc, #416]	@ 1248 <twofiles+0x298>
    10a4:	e3a00001 	mov	r0, #1
    10a8:	eb000e9a 	bl	4b18 <printf>
    10ac:	eb000d65 	bl	4648 <exit>
    10b0:	e51b3008 	ldr	r3, [fp, #-8]
    10b4:	e2833001 	add	r3, r3, #1
    10b8:	e50b3008 	str	r3, [fp, #-8]
    10bc:	e51b3008 	ldr	r3, [fp, #-8]
    10c0:	e353000b 	cmp	r3, #11
    10c4:	daffffec 	ble	107c <twofiles+0xcc>
    10c8:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
    10cc:	eb000d8a 	bl	46fc <close>
    10d0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    10d4:	e3530000 	cmp	r3, #0
    10d8:	0a000003 	beq	10ec <twofiles+0x13c>
    10dc:	eb000d62 	bl	466c <wait>
    10e0:	e3a03000 	mov	r3, #0
    10e4:	e50b3008 	str	r3, [fp, #-8]
    10e8:	ea000042 	b	11f8 <twofiles+0x248>
    10ec:	eb000d55 	bl	4648 <exit>
    10f0:	e51b3008 	ldr	r3, [fp, #-8]
    10f4:	e3530000 	cmp	r3, #0
    10f8:	0a000001 	beq	1104 <twofiles+0x154>
    10fc:	e59f312c 	ldr	r3, [pc, #300]	@ 1230 <twofiles+0x280>
    1100:	ea000000 	b	1108 <twofiles+0x158>
    1104:	e59f3128 	ldr	r3, [pc, #296]	@ 1234 <twofiles+0x284>
    1108:	e3a01000 	mov	r1, #0
    110c:	e1a00003 	mov	r0, r3
    1110:	eb000d94 	bl	4768 <open>
    1114:	e50b001c 	str	r0, [fp, #-28]	@ 0xffffffe4
    1118:	e3a03000 	mov	r3, #0
    111c:	e50b3010 	str	r3, [fp, #-16]
    1120:	ea00001e 	b	11a0 <twofiles+0x1f0>
    1124:	e3a03000 	mov	r3, #0
    1128:	e50b300c 	str	r3, [fp, #-12]
    112c:	ea000013 	b	1180 <twofiles+0x1d0>
    1130:	e59f210c 	ldr	r2, [pc, #268]	@ 1244 <twofiles+0x294>
    1134:	e51b300c 	ldr	r3, [fp, #-12]
    1138:	e0823003 	add	r3, r2, r3
    113c:	e5d33000 	ldrb	r3, [r3]
    1140:	e1a02003 	mov	r2, r3
    1144:	e51b3008 	ldr	r3, [fp, #-8]
    1148:	e3530000 	cmp	r3, #0
    114c:	0a000001 	beq	1158 <twofiles+0x1a8>
    1150:	e3a03070 	mov	r3, #112	@ 0x70
    1154:	ea000000 	b	115c <twofiles+0x1ac>
    1158:	e3a03063 	mov	r3, #99	@ 0x63
    115c:	e1530002 	cmp	r3, r2
    1160:	0a000003 	beq	1174 <twofiles+0x1c4>
    1164:	e59f10e0 	ldr	r1, [pc, #224]	@ 124c <twofiles+0x29c>
    1168:	e3a00001 	mov	r0, #1
    116c:	eb000e69 	bl	4b18 <printf>
    1170:	eb000d34 	bl	4648 <exit>
    1174:	e51b300c 	ldr	r3, [fp, #-12]
    1178:	e2833001 	add	r3, r3, #1
    117c:	e50b300c 	str	r3, [fp, #-12]
    1180:	e51b200c 	ldr	r2, [fp, #-12]
    1184:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1188:	e1520003 	cmp	r2, r3
    118c:	baffffe7 	blt	1130 <twofiles+0x180>
    1190:	e51b2010 	ldr	r2, [fp, #-16]
    1194:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    1198:	e0823003 	add	r3, r2, r3
    119c:	e50b3010 	str	r3, [fp, #-16]
    11a0:	e3a02a02 	mov	r2, #8192	@ 0x2000
    11a4:	e59f1098 	ldr	r1, [pc, #152]	@ 1244 <twofiles+0x294>
    11a8:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
    11ac:	eb000d40 	bl	46b4 <read>
    11b0:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
    11b4:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    11b8:	e3530000 	cmp	r3, #0
    11bc:	caffffd8 	bgt	1124 <twofiles+0x174>
    11c0:	e51b001c 	ldr	r0, [fp, #-28]	@ 0xffffffe4
    11c4:	eb000d4c 	bl	46fc <close>
    11c8:	e51b3010 	ldr	r3, [fp, #-16]
    11cc:	e59f207c 	ldr	r2, [pc, #124]	@ 1250 <twofiles+0x2a0>
    11d0:	e1530002 	cmp	r3, r2
    11d4:	0a000004 	beq	11ec <twofiles+0x23c>
    11d8:	e51b2010 	ldr	r2, [fp, #-16]
    11dc:	e59f1070 	ldr	r1, [pc, #112]	@ 1254 <twofiles+0x2a4>
    11e0:	e3a00001 	mov	r0, #1
    11e4:	eb000e4b 	bl	4b18 <printf>
    11e8:	eb000d16 	bl	4648 <exit>
    11ec:	e51b3008 	ldr	r3, [fp, #-8]
    11f0:	e2833001 	add	r3, r3, #1
    11f4:	e50b3008 	str	r3, [fp, #-8]
    11f8:	e51b3008 	ldr	r3, [fp, #-8]
    11fc:	e3530001 	cmp	r3, #1
    1200:	daffffba 	ble	10f0 <twofiles+0x140>
    1204:	e59f0024 	ldr	r0, [pc, #36]	@ 1230 <twofiles+0x280>
    1208:	eb000d68 	bl	47b0 <unlink>
    120c:	e59f0020 	ldr	r0, [pc, #32]	@ 1234 <twofiles+0x284>
    1210:	eb000d66 	bl	47b0 <unlink>
    1214:	e59f103c 	ldr	r1, [pc, #60]	@ 1258 <twofiles+0x2a8>
    1218:	e3a00001 	mov	r0, #1
    121c:	eb000e3d 	bl	4b18 <printf>
    1220:	e1a00000 	nop			@ (mov r0, r0)
    1224:	e24bd004 	sub	sp, fp, #4
    1228:	e8bd8800 	pop	{fp, pc}
    122c:	00005728 	.word	0x00005728
    1230:	00005738 	.word	0x00005738
    1234:	0000573c 	.word	0x0000573c
    1238:	0000560c 	.word	0x0000560c
    123c:	00000202 	.word	0x00000202
    1240:	00005740 	.word	0x00005740
    1244:	00006a3c 	.word	0x00006a3c
    1248:	00005750 	.word	0x00005750
    124c:	00005764 	.word	0x00005764
    1250:	00001770 	.word	0x00001770
    1254:	00005770 	.word	0x00005770
    1258:	00005784 	.word	0x00005784

0000125c <createdelete>:
    125c:	e92d4800 	push	{fp, lr}
    1260:	e28db004 	add	fp, sp, #4
    1264:	e24dd030 	sub	sp, sp, #48	@ 0x30
    1268:	e59f1348 	ldr	r1, [pc, #840]	@ 15b8 <createdelete+0x35c>
    126c:	e3a00001 	mov	r0, #1
    1270:	eb000e28 	bl	4b18 <printf>
    1274:	eb000cea 	bl	4624 <fork>
    1278:	e50b000c 	str	r0, [fp, #-12]
    127c:	e51b300c 	ldr	r3, [fp, #-12]
    1280:	e3530000 	cmp	r3, #0
    1284:	aa000003 	bge	1298 <createdelete+0x3c>
    1288:	e59f132c 	ldr	r1, [pc, #812]	@ 15bc <createdelete+0x360>
    128c:	e3a00001 	mov	r0, #1
    1290:	eb000e20 	bl	4b18 <printf>
    1294:	eb000ceb 	bl	4648 <exit>
    1298:	e51b300c 	ldr	r3, [fp, #-12]
    129c:	e3530000 	cmp	r3, #0
    12a0:	0a000001 	beq	12ac <createdelete+0x50>
    12a4:	e3a03070 	mov	r3, #112	@ 0x70
    12a8:	ea000000 	b	12b0 <createdelete+0x54>
    12ac:	e3a03063 	mov	r3, #99	@ 0x63
    12b0:	e54b3030 	strb	r3, [fp, #-48]	@ 0xffffffd0
    12b4:	e3a03000 	mov	r3, #0
    12b8:	e54b302e 	strb	r3, [fp, #-46]	@ 0xffffffd2
    12bc:	e3a03000 	mov	r3, #0
    12c0:	e50b3008 	str	r3, [fp, #-8]
    12c4:	ea00002e 	b	1384 <createdelete+0x128>
    12c8:	e51b3008 	ldr	r3, [fp, #-8]
    12cc:	e6ef3073 	uxtb	r3, r3
    12d0:	e2833030 	add	r3, r3, #48	@ 0x30
    12d4:	e6ef3073 	uxtb	r3, r3
    12d8:	e54b302f 	strb	r3, [fp, #-47]	@ 0xffffffd1
    12dc:	e24b3030 	sub	r3, fp, #48	@ 0x30
    12e0:	e59f12d8 	ldr	r1, [pc, #728]	@ 15c0 <createdelete+0x364>
    12e4:	e1a00003 	mov	r0, r3
    12e8:	eb000d1e 	bl	4768 <open>
    12ec:	e50b0010 	str	r0, [fp, #-16]
    12f0:	e51b3010 	ldr	r3, [fp, #-16]
    12f4:	e3530000 	cmp	r3, #0
    12f8:	aa000003 	bge	130c <createdelete+0xb0>
    12fc:	e59f12c0 	ldr	r1, [pc, #704]	@ 15c4 <createdelete+0x368>
    1300:	e3a00001 	mov	r0, #1
    1304:	eb000e03 	bl	4b18 <printf>
    1308:	eb000cce 	bl	4648 <exit>
    130c:	e51b0010 	ldr	r0, [fp, #-16]
    1310:	eb000cf9 	bl	46fc <close>
    1314:	e51b3008 	ldr	r3, [fp, #-8]
    1318:	e3530000 	cmp	r3, #0
    131c:	da000015 	ble	1378 <createdelete+0x11c>
    1320:	e51b3008 	ldr	r3, [fp, #-8]
    1324:	e2033001 	and	r3, r3, #1
    1328:	e3530000 	cmp	r3, #0
    132c:	1a000011 	bne	1378 <createdelete+0x11c>
    1330:	e51b3008 	ldr	r3, [fp, #-8]
    1334:	e1a02fa3 	lsr	r2, r3, #31
    1338:	e0823003 	add	r3, r2, r3
    133c:	e1a030c3 	asr	r3, r3, #1
    1340:	e6ef3073 	uxtb	r3, r3
    1344:	e2833030 	add	r3, r3, #48	@ 0x30
    1348:	e6ef3073 	uxtb	r3, r3
    134c:	e54b302f 	strb	r3, [fp, #-47]	@ 0xffffffd1
    1350:	e24b3030 	sub	r3, fp, #48	@ 0x30
    1354:	e1a00003 	mov	r0, r3
    1358:	eb000d14 	bl	47b0 <unlink>
    135c:	e1a03000 	mov	r3, r0
    1360:	e3530000 	cmp	r3, #0
    1364:	aa000003 	bge	1378 <createdelete+0x11c>
    1368:	e59f1258 	ldr	r1, [pc, #600]	@ 15c8 <createdelete+0x36c>
    136c:	e3a00001 	mov	r0, #1
    1370:	eb000de8 	bl	4b18 <printf>
    1374:	eb000cb3 	bl	4648 <exit>
    1378:	e51b3008 	ldr	r3, [fp, #-8]
    137c:	e2833001 	add	r3, r3, #1
    1380:	e50b3008 	str	r3, [fp, #-8]
    1384:	e51b3008 	ldr	r3, [fp, #-8]
    1388:	e3530013 	cmp	r3, #19
    138c:	daffffcd 	ble	12c8 <createdelete+0x6c>
    1390:	e51b300c 	ldr	r3, [fp, #-12]
    1394:	e3530000 	cmp	r3, #0
    1398:	1a000000 	bne	13a0 <createdelete+0x144>
    139c:	eb000ca9 	bl	4648 <exit>
    13a0:	eb000cb1 	bl	466c <wait>
    13a4:	e3a03000 	mov	r3, #0
    13a8:	e50b3008 	str	r3, [fp, #-8]
    13ac:	ea000060 	b	1534 <createdelete+0x2d8>
    13b0:	e3a03070 	mov	r3, #112	@ 0x70
    13b4:	e54b3030 	strb	r3, [fp, #-48]	@ 0xffffffd0
    13b8:	e51b3008 	ldr	r3, [fp, #-8]
    13bc:	e6ef3073 	uxtb	r3, r3
    13c0:	e2833030 	add	r3, r3, #48	@ 0x30
    13c4:	e6ef3073 	uxtb	r3, r3
    13c8:	e54b302f 	strb	r3, [fp, #-47]	@ 0xffffffd1
    13cc:	e24b3030 	sub	r3, fp, #48	@ 0x30
    13d0:	e3a01000 	mov	r1, #0
    13d4:	e1a00003 	mov	r0, r3
    13d8:	eb000ce2 	bl	4768 <open>
    13dc:	e50b0010 	str	r0, [fp, #-16]
    13e0:	e51b3008 	ldr	r3, [fp, #-8]
    13e4:	e3530000 	cmp	r3, #0
    13e8:	0a000002 	beq	13f8 <createdelete+0x19c>
    13ec:	e51b3008 	ldr	r3, [fp, #-8]
    13f0:	e3530009 	cmp	r3, #9
    13f4:	da000008 	ble	141c <createdelete+0x1c0>
    13f8:	e51b3010 	ldr	r3, [fp, #-16]
    13fc:	e3530000 	cmp	r3, #0
    1400:	aa000005 	bge	141c <createdelete+0x1c0>
    1404:	e24b3030 	sub	r3, fp, #48	@ 0x30
    1408:	e1a02003 	mov	r2, r3
    140c:	e59f11b8 	ldr	r1, [pc, #440]	@ 15cc <createdelete+0x370>
    1410:	e3a00001 	mov	r0, #1
    1414:	eb000dbf 	bl	4b18 <printf>
    1418:	eb000c8a 	bl	4648 <exit>
    141c:	e51b3008 	ldr	r3, [fp, #-8]
    1420:	e3530000 	cmp	r3, #0
    1424:	da00000b 	ble	1458 <createdelete+0x1fc>
    1428:	e51b3008 	ldr	r3, [fp, #-8]
    142c:	e3530009 	cmp	r3, #9
    1430:	ca000008 	bgt	1458 <createdelete+0x1fc>
    1434:	e51b3010 	ldr	r3, [fp, #-16]
    1438:	e3530000 	cmp	r3, #0
    143c:	ba000005 	blt	1458 <createdelete+0x1fc>
    1440:	e24b3030 	sub	r3, fp, #48	@ 0x30
    1444:	e1a02003 	mov	r2, r3
    1448:	e59f1180 	ldr	r1, [pc, #384]	@ 15d0 <createdelete+0x374>
    144c:	e3a00001 	mov	r0, #1
    1450:	eb000db0 	bl	4b18 <printf>
    1454:	eb000c7b 	bl	4648 <exit>
    1458:	e51b3010 	ldr	r3, [fp, #-16]
    145c:	e3530000 	cmp	r3, #0
    1460:	ba000001 	blt	146c <createdelete+0x210>
    1464:	e51b0010 	ldr	r0, [fp, #-16]
    1468:	eb000ca3 	bl	46fc <close>
    146c:	e3a03063 	mov	r3, #99	@ 0x63
    1470:	e54b3030 	strb	r3, [fp, #-48]	@ 0xffffffd0
    1474:	e51b3008 	ldr	r3, [fp, #-8]
    1478:	e6ef3073 	uxtb	r3, r3
    147c:	e2833030 	add	r3, r3, #48	@ 0x30
    1480:	e6ef3073 	uxtb	r3, r3
    1484:	e54b302f 	strb	r3, [fp, #-47]	@ 0xffffffd1
    1488:	e24b3030 	sub	r3, fp, #48	@ 0x30
    148c:	e3a01000 	mov	r1, #0
    1490:	e1a00003 	mov	r0, r3
    1494:	eb000cb3 	bl	4768 <open>
    1498:	e50b0010 	str	r0, [fp, #-16]
    149c:	e51b3008 	ldr	r3, [fp, #-8]
    14a0:	e3530000 	cmp	r3, #0
    14a4:	0a000002 	beq	14b4 <createdelete+0x258>
    14a8:	e51b3008 	ldr	r3, [fp, #-8]
    14ac:	e3530009 	cmp	r3, #9
    14b0:	da000008 	ble	14d8 <createdelete+0x27c>
    14b4:	e51b3010 	ldr	r3, [fp, #-16]
    14b8:	e3530000 	cmp	r3, #0
    14bc:	aa000005 	bge	14d8 <createdelete+0x27c>
    14c0:	e24b3030 	sub	r3, fp, #48	@ 0x30
    14c4:	e1a02003 	mov	r2, r3
    14c8:	e59f10fc 	ldr	r1, [pc, #252]	@ 15cc <createdelete+0x370>
    14cc:	e3a00001 	mov	r0, #1
    14d0:	eb000d90 	bl	4b18 <printf>
    14d4:	eb000c5b 	bl	4648 <exit>
    14d8:	e51b3008 	ldr	r3, [fp, #-8]
    14dc:	e3530000 	cmp	r3, #0
    14e0:	da00000b 	ble	1514 <createdelete+0x2b8>
    14e4:	e51b3008 	ldr	r3, [fp, #-8]
    14e8:	e3530009 	cmp	r3, #9
    14ec:	ca000008 	bgt	1514 <createdelete+0x2b8>
    14f0:	e51b3010 	ldr	r3, [fp, #-16]
    14f4:	e3530000 	cmp	r3, #0
    14f8:	ba000005 	blt	1514 <createdelete+0x2b8>
    14fc:	e24b3030 	sub	r3, fp, #48	@ 0x30
    1500:	e1a02003 	mov	r2, r3
    1504:	e59f10c4 	ldr	r1, [pc, #196]	@ 15d0 <createdelete+0x374>
    1508:	e3a00001 	mov	r0, #1
    150c:	eb000d81 	bl	4b18 <printf>
    1510:	eb000c4c 	bl	4648 <exit>
    1514:	e51b3010 	ldr	r3, [fp, #-16]
    1518:	e3530000 	cmp	r3, #0
    151c:	ba000001 	blt	1528 <createdelete+0x2cc>
    1520:	e51b0010 	ldr	r0, [fp, #-16]
    1524:	eb000c74 	bl	46fc <close>
    1528:	e51b3008 	ldr	r3, [fp, #-8]
    152c:	e2833001 	add	r3, r3, #1
    1530:	e50b3008 	str	r3, [fp, #-8]
    1534:	e51b3008 	ldr	r3, [fp, #-8]
    1538:	e3530013 	cmp	r3, #19
    153c:	daffff9b 	ble	13b0 <createdelete+0x154>
    1540:	e3a03000 	mov	r3, #0
    1544:	e50b3008 	str	r3, [fp, #-8]
    1548:	ea000011 	b	1594 <createdelete+0x338>
    154c:	e3a03070 	mov	r3, #112	@ 0x70
    1550:	e54b3030 	strb	r3, [fp, #-48]	@ 0xffffffd0
    1554:	e51b3008 	ldr	r3, [fp, #-8]
    1558:	e6ef3073 	uxtb	r3, r3
    155c:	e2833030 	add	r3, r3, #48	@ 0x30
    1560:	e6ef3073 	uxtb	r3, r3
    1564:	e54b302f 	strb	r3, [fp, #-47]	@ 0xffffffd1
    1568:	e24b3030 	sub	r3, fp, #48	@ 0x30
    156c:	e1a00003 	mov	r0, r3
    1570:	eb000c8e 	bl	47b0 <unlink>
    1574:	e3a03063 	mov	r3, #99	@ 0x63
    1578:	e54b3030 	strb	r3, [fp, #-48]	@ 0xffffffd0
    157c:	e24b3030 	sub	r3, fp, #48	@ 0x30
    1580:	e1a00003 	mov	r0, r3
    1584:	eb000c89 	bl	47b0 <unlink>
    1588:	e51b3008 	ldr	r3, [fp, #-8]
    158c:	e2833001 	add	r3, r3, #1
    1590:	e50b3008 	str	r3, [fp, #-8]
    1594:	e51b3008 	ldr	r3, [fp, #-8]
    1598:	e3530013 	cmp	r3, #19
    159c:	daffffea 	ble	154c <createdelete+0x2f0>
    15a0:	e59f102c 	ldr	r1, [pc, #44]	@ 15d4 <createdelete+0x378>
    15a4:	e3a00001 	mov	r0, #1
    15a8:	eb000d5a 	bl	4b18 <printf>
    15ac:	e1a00000 	nop			@ (mov r0, r0)
    15b0:	e24bd004 	sub	sp, fp, #4
    15b4:	e8bd8800 	pop	{fp, pc}
    15b8:	00005794 	.word	0x00005794
    15bc:	0000560c 	.word	0x0000560c
    15c0:	00000202 	.word	0x00000202
    15c4:	00005740 	.word	0x00005740
    15c8:	000057a8 	.word	0x000057a8
    15cc:	000057b8 	.word	0x000057b8
    15d0:	000057dc 	.word	0x000057dc
    15d4:	000057fc 	.word	0x000057fc

000015d8 <unlinkread>:
    15d8:	e92d4800 	push	{fp, lr}
    15dc:	e28db004 	add	fp, sp, #4
    15e0:	e24dd008 	sub	sp, sp, #8
    15e4:	e59f1160 	ldr	r1, [pc, #352]	@ 174c <unlinkread+0x174>
    15e8:	e3a00001 	mov	r0, #1
    15ec:	eb000d49 	bl	4b18 <printf>
    15f0:	e59f1158 	ldr	r1, [pc, #344]	@ 1750 <unlinkread+0x178>
    15f4:	e59f0158 	ldr	r0, [pc, #344]	@ 1754 <unlinkread+0x17c>
    15f8:	eb000c5a 	bl	4768 <open>
    15fc:	e50b0008 	str	r0, [fp, #-8]
    1600:	e51b3008 	ldr	r3, [fp, #-8]
    1604:	e3530000 	cmp	r3, #0
    1608:	aa000003 	bge	161c <unlinkread+0x44>
    160c:	e59f1144 	ldr	r1, [pc, #324]	@ 1758 <unlinkread+0x180>
    1610:	e3a00001 	mov	r0, #1
    1614:	eb000d3f 	bl	4b18 <printf>
    1618:	eb000c0a 	bl	4648 <exit>
    161c:	e3a02005 	mov	r2, #5
    1620:	e59f1134 	ldr	r1, [pc, #308]	@ 175c <unlinkread+0x184>
    1624:	e51b0008 	ldr	r0, [fp, #-8]
    1628:	eb000c2a 	bl	46d8 <write>
    162c:	e51b0008 	ldr	r0, [fp, #-8]
    1630:	eb000c31 	bl	46fc <close>
    1634:	e3a01002 	mov	r1, #2
    1638:	e59f0114 	ldr	r0, [pc, #276]	@ 1754 <unlinkread+0x17c>
    163c:	eb000c49 	bl	4768 <open>
    1640:	e50b0008 	str	r0, [fp, #-8]
    1644:	e51b3008 	ldr	r3, [fp, #-8]
    1648:	e3530000 	cmp	r3, #0
    164c:	aa000003 	bge	1660 <unlinkread+0x88>
    1650:	e59f1108 	ldr	r1, [pc, #264]	@ 1760 <unlinkread+0x188>
    1654:	e3a00001 	mov	r0, #1
    1658:	eb000d2e 	bl	4b18 <printf>
    165c:	eb000bf9 	bl	4648 <exit>
    1660:	e59f00ec 	ldr	r0, [pc, #236]	@ 1754 <unlinkread+0x17c>
    1664:	eb000c51 	bl	47b0 <unlink>
    1668:	e1a03000 	mov	r3, r0
    166c:	e3530000 	cmp	r3, #0
    1670:	0a000003 	beq	1684 <unlinkread+0xac>
    1674:	e59f10e8 	ldr	r1, [pc, #232]	@ 1764 <unlinkread+0x18c>
    1678:	e3a00001 	mov	r0, #1
    167c:	eb000d25 	bl	4b18 <printf>
    1680:	eb000bf0 	bl	4648 <exit>
    1684:	e59f10c4 	ldr	r1, [pc, #196]	@ 1750 <unlinkread+0x178>
    1688:	e59f00c4 	ldr	r0, [pc, #196]	@ 1754 <unlinkread+0x17c>
    168c:	eb000c35 	bl	4768 <open>
    1690:	e50b000c 	str	r0, [fp, #-12]
    1694:	e3a02003 	mov	r2, #3
    1698:	e59f10c8 	ldr	r1, [pc, #200]	@ 1768 <unlinkread+0x190>
    169c:	e51b000c 	ldr	r0, [fp, #-12]
    16a0:	eb000c0c 	bl	46d8 <write>
    16a4:	e51b000c 	ldr	r0, [fp, #-12]
    16a8:	eb000c13 	bl	46fc <close>
    16ac:	e3a02a02 	mov	r2, #8192	@ 0x2000
    16b0:	e59f10b4 	ldr	r1, [pc, #180]	@ 176c <unlinkread+0x194>
    16b4:	e51b0008 	ldr	r0, [fp, #-8]
    16b8:	eb000bfd 	bl	46b4 <read>
    16bc:	e1a03000 	mov	r3, r0
    16c0:	e3530005 	cmp	r3, #5
    16c4:	0a000003 	beq	16d8 <unlinkread+0x100>
    16c8:	e59f10a0 	ldr	r1, [pc, #160]	@ 1770 <unlinkread+0x198>
    16cc:	e3a00001 	mov	r0, #1
    16d0:	eb000d10 	bl	4b18 <printf>
    16d4:	eb000bdb 	bl	4648 <exit>
    16d8:	e59f308c 	ldr	r3, [pc, #140]	@ 176c <unlinkread+0x194>
    16dc:	e5d33000 	ldrb	r3, [r3]
    16e0:	e3530068 	cmp	r3, #104	@ 0x68
    16e4:	0a000003 	beq	16f8 <unlinkread+0x120>
    16e8:	e59f1084 	ldr	r1, [pc, #132]	@ 1774 <unlinkread+0x19c>
    16ec:	e3a00001 	mov	r0, #1
    16f0:	eb000d08 	bl	4b18 <printf>
    16f4:	eb000bd3 	bl	4648 <exit>
    16f8:	e3a0200a 	mov	r2, #10
    16fc:	e59f1068 	ldr	r1, [pc, #104]	@ 176c <unlinkread+0x194>
    1700:	e51b0008 	ldr	r0, [fp, #-8]
    1704:	eb000bf3 	bl	46d8 <write>
    1708:	e1a03000 	mov	r3, r0
    170c:	e353000a 	cmp	r3, #10
    1710:	0a000003 	beq	1724 <unlinkread+0x14c>
    1714:	e59f105c 	ldr	r1, [pc, #92]	@ 1778 <unlinkread+0x1a0>
    1718:	e3a00001 	mov	r0, #1
    171c:	eb000cfd 	bl	4b18 <printf>
    1720:	eb000bc8 	bl	4648 <exit>
    1724:	e51b0008 	ldr	r0, [fp, #-8]
    1728:	eb000bf3 	bl	46fc <close>
    172c:	e59f0020 	ldr	r0, [pc, #32]	@ 1754 <unlinkread+0x17c>
    1730:	eb000c1e 	bl	47b0 <unlink>
    1734:	e59f1040 	ldr	r1, [pc, #64]	@ 177c <unlinkread+0x1a4>
    1738:	e3a00001 	mov	r0, #1
    173c:	eb000cf5 	bl	4b18 <printf>
    1740:	e1a00000 	nop			@ (mov r0, r0)
    1744:	e24bd004 	sub	sp, fp, #4
    1748:	e8bd8800 	pop	{fp, pc}
    174c:	00005810 	.word	0x00005810
    1750:	00000202 	.word	0x00000202
    1754:	00005824 	.word	0x00005824
    1758:	00005830 	.word	0x00005830
    175c:	0000584c 	.word	0x0000584c
    1760:	00005854 	.word	0x00005854
    1764:	0000586c 	.word	0x0000586c
    1768:	00005888 	.word	0x00005888
    176c:	00006a3c 	.word	0x00006a3c
    1770:	0000588c 	.word	0x0000588c
    1774:	000058a4 	.word	0x000058a4
    1778:	000058bc 	.word	0x000058bc
    177c:	000058d8 	.word	0x000058d8

00001780 <linktest>:
    1780:	e92d4800 	push	{fp, lr}
    1784:	e28db004 	add	fp, sp, #4
    1788:	e24dd008 	sub	sp, sp, #8
    178c:	e59f11c4 	ldr	r1, [pc, #452]	@ 1958 <linktest+0x1d8>
    1790:	e3a00001 	mov	r0, #1
    1794:	eb000cdf 	bl	4b18 <printf>
    1798:	e59f01bc 	ldr	r0, [pc, #444]	@ 195c <linktest+0x1dc>
    179c:	eb000c03 	bl	47b0 <unlink>
    17a0:	e59f01b8 	ldr	r0, [pc, #440]	@ 1960 <linktest+0x1e0>
    17a4:	eb000c01 	bl	47b0 <unlink>
    17a8:	e59f11b4 	ldr	r1, [pc, #436]	@ 1964 <linktest+0x1e4>
    17ac:	e59f01a8 	ldr	r0, [pc, #424]	@ 195c <linktest+0x1dc>
    17b0:	eb000bec 	bl	4768 <open>
    17b4:	e50b0008 	str	r0, [fp, #-8]
    17b8:	e51b3008 	ldr	r3, [fp, #-8]
    17bc:	e3530000 	cmp	r3, #0
    17c0:	aa000003 	bge	17d4 <linktest+0x54>
    17c4:	e59f119c 	ldr	r1, [pc, #412]	@ 1968 <linktest+0x1e8>
    17c8:	e3a00001 	mov	r0, #1
    17cc:	eb000cd1 	bl	4b18 <printf>
    17d0:	eb000b9c 	bl	4648 <exit>
    17d4:	e3a02005 	mov	r2, #5
    17d8:	e59f118c 	ldr	r1, [pc, #396]	@ 196c <linktest+0x1ec>
    17dc:	e51b0008 	ldr	r0, [fp, #-8]
    17e0:	eb000bbc 	bl	46d8 <write>
    17e4:	e1a03000 	mov	r3, r0
    17e8:	e3530005 	cmp	r3, #5
    17ec:	0a000003 	beq	1800 <linktest+0x80>
    17f0:	e59f1178 	ldr	r1, [pc, #376]	@ 1970 <linktest+0x1f0>
    17f4:	e3a00001 	mov	r0, #1
    17f8:	eb000cc6 	bl	4b18 <printf>
    17fc:	eb000b91 	bl	4648 <exit>
    1800:	e51b0008 	ldr	r0, [fp, #-8]
    1804:	eb000bbc 	bl	46fc <close>
    1808:	e59f1150 	ldr	r1, [pc, #336]	@ 1960 <linktest+0x1e0>
    180c:	e59f0148 	ldr	r0, [pc, #328]	@ 195c <linktest+0x1dc>
    1810:	eb000bf8 	bl	47f8 <link>
    1814:	e1a03000 	mov	r3, r0
    1818:	e3530000 	cmp	r3, #0
    181c:	aa000003 	bge	1830 <linktest+0xb0>
    1820:	e59f114c 	ldr	r1, [pc, #332]	@ 1974 <linktest+0x1f4>
    1824:	e3a00001 	mov	r0, #1
    1828:	eb000cba 	bl	4b18 <printf>
    182c:	eb000b85 	bl	4648 <exit>
    1830:	e59f0124 	ldr	r0, [pc, #292]	@ 195c <linktest+0x1dc>
    1834:	eb000bdd 	bl	47b0 <unlink>
    1838:	e3a01000 	mov	r1, #0
    183c:	e59f0118 	ldr	r0, [pc, #280]	@ 195c <linktest+0x1dc>
    1840:	eb000bc8 	bl	4768 <open>
    1844:	e1a03000 	mov	r3, r0
    1848:	e3530000 	cmp	r3, #0
    184c:	ba000003 	blt	1860 <linktest+0xe0>
    1850:	e59f1120 	ldr	r1, [pc, #288]	@ 1978 <linktest+0x1f8>
    1854:	e3a00001 	mov	r0, #1
    1858:	eb000cae 	bl	4b18 <printf>
    185c:	eb000b79 	bl	4648 <exit>
    1860:	e3a01000 	mov	r1, #0
    1864:	e59f00f4 	ldr	r0, [pc, #244]	@ 1960 <linktest+0x1e0>
    1868:	eb000bbe 	bl	4768 <open>
    186c:	e50b0008 	str	r0, [fp, #-8]
    1870:	e51b3008 	ldr	r3, [fp, #-8]
    1874:	e3530000 	cmp	r3, #0
    1878:	aa000003 	bge	188c <linktest+0x10c>
    187c:	e59f10f8 	ldr	r1, [pc, #248]	@ 197c <linktest+0x1fc>
    1880:	e3a00001 	mov	r0, #1
    1884:	eb000ca3 	bl	4b18 <printf>
    1888:	eb000b6e 	bl	4648 <exit>
    188c:	e3a02a02 	mov	r2, #8192	@ 0x2000
    1890:	e59f10e8 	ldr	r1, [pc, #232]	@ 1980 <linktest+0x200>
    1894:	e51b0008 	ldr	r0, [fp, #-8]
    1898:	eb000b85 	bl	46b4 <read>
    189c:	e1a03000 	mov	r3, r0
    18a0:	e3530005 	cmp	r3, #5
    18a4:	0a000003 	beq	18b8 <linktest+0x138>
    18a8:	e59f10d4 	ldr	r1, [pc, #212]	@ 1984 <linktest+0x204>
    18ac:	e3a00001 	mov	r0, #1
    18b0:	eb000c98 	bl	4b18 <printf>
    18b4:	eb000b63 	bl	4648 <exit>
    18b8:	e51b0008 	ldr	r0, [fp, #-8]
    18bc:	eb000b8e 	bl	46fc <close>
    18c0:	e59f1098 	ldr	r1, [pc, #152]	@ 1960 <linktest+0x1e0>
    18c4:	e59f0094 	ldr	r0, [pc, #148]	@ 1960 <linktest+0x1e0>
    18c8:	eb000bca 	bl	47f8 <link>
    18cc:	e1a03000 	mov	r3, r0
    18d0:	e3530000 	cmp	r3, #0
    18d4:	ba000003 	blt	18e8 <linktest+0x168>
    18d8:	e59f10a8 	ldr	r1, [pc, #168]	@ 1988 <linktest+0x208>
    18dc:	e3a00001 	mov	r0, #1
    18e0:	eb000c8c 	bl	4b18 <printf>
    18e4:	eb000b57 	bl	4648 <exit>
    18e8:	e59f0070 	ldr	r0, [pc, #112]	@ 1960 <linktest+0x1e0>
    18ec:	eb000baf 	bl	47b0 <unlink>
    18f0:	e59f1064 	ldr	r1, [pc, #100]	@ 195c <linktest+0x1dc>
    18f4:	e59f0064 	ldr	r0, [pc, #100]	@ 1960 <linktest+0x1e0>
    18f8:	eb000bbe 	bl	47f8 <link>
    18fc:	e1a03000 	mov	r3, r0
    1900:	e3530000 	cmp	r3, #0
    1904:	ba000003 	blt	1918 <linktest+0x198>
    1908:	e59f107c 	ldr	r1, [pc, #124]	@ 198c <linktest+0x20c>
    190c:	e3a00001 	mov	r0, #1
    1910:	eb000c80 	bl	4b18 <printf>
    1914:	eb000b4b 	bl	4648 <exit>
    1918:	e59f103c 	ldr	r1, [pc, #60]	@ 195c <linktest+0x1dc>
    191c:	e59f006c 	ldr	r0, [pc, #108]	@ 1990 <linktest+0x210>
    1920:	eb000bb4 	bl	47f8 <link>
    1924:	e1a03000 	mov	r3, r0
    1928:	e3530000 	cmp	r3, #0
    192c:	ba000003 	blt	1940 <linktest+0x1c0>
    1930:	e59f105c 	ldr	r1, [pc, #92]	@ 1994 <linktest+0x214>
    1934:	e3a00001 	mov	r0, #1
    1938:	eb000c76 	bl	4b18 <printf>
    193c:	eb000b41 	bl	4648 <exit>
    1940:	e59f1050 	ldr	r1, [pc, #80]	@ 1998 <linktest+0x218>
    1944:	e3a00001 	mov	r0, #1
    1948:	eb000c72 	bl	4b18 <printf>
    194c:	e1a00000 	nop			@ (mov r0, r0)
    1950:	e24bd004 	sub	sp, fp, #4
    1954:	e8bd8800 	pop	{fp, pc}
    1958:	000058e8 	.word	0x000058e8
    195c:	000058f4 	.word	0x000058f4
    1960:	000058f8 	.word	0x000058f8
    1964:	00000202 	.word	0x00000202
    1968:	000058fc 	.word	0x000058fc
    196c:	0000584c 	.word	0x0000584c
    1970:	00005910 	.word	0x00005910
    1974:	00005924 	.word	0x00005924
    1978:	0000593c 	.word	0x0000593c
    197c:	00005964 	.word	0x00005964
    1980:	00006a3c 	.word	0x00006a3c
    1984:	00005978 	.word	0x00005978
    1988:	0000598c 	.word	0x0000598c
    198c:	000059ac 	.word	0x000059ac
    1990:	000059d0 	.word	0x000059d0
    1994:	000059d4 	.word	0x000059d4
    1998:	000059f0 	.word	0x000059f0

0000199c <concreate>:
    199c:	e92d4800 	push	{fp, lr}
    19a0:	e28db004 	add	fp, sp, #4
    19a4:	e24dd050 	sub	sp, sp, #80	@ 0x50
    19a8:	e59f1420 	ldr	r1, [pc, #1056]	@ 1dd0 <concreate+0x434>
    19ac:	e3a00001 	mov	r0, #1
    19b0:	eb000c58 	bl	4b18 <printf>
    19b4:	e3a03043 	mov	r3, #67	@ 0x43
    19b8:	e54b3018 	strb	r3, [fp, #-24]	@ 0xffffffe8
    19bc:	e3a03000 	mov	r3, #0
    19c0:	e54b3016 	strb	r3, [fp, #-22]	@ 0xffffffea
    19c4:	e3a03000 	mov	r3, #0
    19c8:	e50b3008 	str	r3, [fp, #-8]
    19cc:	ea000048 	b	1af4 <concreate+0x158>
    19d0:	e51b3008 	ldr	r3, [fp, #-8]
    19d4:	e6ef3073 	uxtb	r3, r3
    19d8:	e2833030 	add	r3, r3, #48	@ 0x30
    19dc:	e6ef3073 	uxtb	r3, r3
    19e0:	e54b3017 	strb	r3, [fp, #-23]	@ 0xffffffe9
    19e4:	e24b3018 	sub	r3, fp, #24
    19e8:	e1a00003 	mov	r0, r3
    19ec:	eb000b6f 	bl	47b0 <unlink>
    19f0:	eb000b0b 	bl	4624 <fork>
    19f4:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
    19f8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    19fc:	e3530000 	cmp	r3, #0
    1a00:	0a00000f 	beq	1a44 <concreate+0xa8>
    1a04:	e51b1008 	ldr	r1, [fp, #-8]
    1a08:	e59f33c4 	ldr	r3, [pc, #964]	@ 1dd4 <concreate+0x438>
    1a0c:	e0c23193 	smull	r3, r2, r3, r1
    1a10:	e1a03fc1 	asr	r3, r1, #31
    1a14:	e0422003 	sub	r2, r2, r3
    1a18:	e1a03002 	mov	r3, r2
    1a1c:	e1a03083 	lsl	r3, r3, #1
    1a20:	e0833002 	add	r3, r3, r2
    1a24:	e0412003 	sub	r2, r1, r3
    1a28:	e3520001 	cmp	r2, #1
    1a2c:	1a000004 	bne	1a44 <concreate+0xa8>
    1a30:	e24b3018 	sub	r3, fp, #24
    1a34:	e1a01003 	mov	r1, r3
    1a38:	e59f0398 	ldr	r0, [pc, #920]	@ 1dd8 <concreate+0x43c>
    1a3c:	eb000b6d 	bl	47f8 <link>
    1a40:	ea000023 	b	1ad4 <concreate+0x138>
    1a44:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1a48:	e3530000 	cmp	r3, #0
    1a4c:	1a000010 	bne	1a94 <concreate+0xf8>
    1a50:	e51b1008 	ldr	r1, [fp, #-8]
    1a54:	e59f3380 	ldr	r3, [pc, #896]	@ 1ddc <concreate+0x440>
    1a58:	e0c32193 	smull	r2, r3, r3, r1
    1a5c:	e1a020c3 	asr	r2, r3, #1
    1a60:	e1a03fc1 	asr	r3, r1, #31
    1a64:	e0422003 	sub	r2, r2, r3
    1a68:	e1a03002 	mov	r3, r2
    1a6c:	e1a03103 	lsl	r3, r3, #2
    1a70:	e0833002 	add	r3, r3, r2
    1a74:	e0412003 	sub	r2, r1, r3
    1a78:	e3520001 	cmp	r2, #1
    1a7c:	1a000004 	bne	1a94 <concreate+0xf8>
    1a80:	e24b3018 	sub	r3, fp, #24
    1a84:	e1a01003 	mov	r1, r3
    1a88:	e59f0348 	ldr	r0, [pc, #840]	@ 1dd8 <concreate+0x43c>
    1a8c:	eb000b59 	bl	47f8 <link>
    1a90:	ea00000f 	b	1ad4 <concreate+0x138>
    1a94:	e24b3018 	sub	r3, fp, #24
    1a98:	e59f1340 	ldr	r1, [pc, #832]	@ 1de0 <concreate+0x444>
    1a9c:	e1a00003 	mov	r0, r3
    1aa0:	eb000b30 	bl	4768 <open>
    1aa4:	e50b0010 	str	r0, [fp, #-16]
    1aa8:	e51b3010 	ldr	r3, [fp, #-16]
    1aac:	e3530000 	cmp	r3, #0
    1ab0:	aa000005 	bge	1acc <concreate+0x130>
    1ab4:	e24b3018 	sub	r3, fp, #24
    1ab8:	e1a02003 	mov	r2, r3
    1abc:	e59f1320 	ldr	r1, [pc, #800]	@ 1de4 <concreate+0x448>
    1ac0:	e3a00001 	mov	r0, #1
    1ac4:	eb000c13 	bl	4b18 <printf>
    1ac8:	eb000ade 	bl	4648 <exit>
    1acc:	e51b0010 	ldr	r0, [fp, #-16]
    1ad0:	eb000b09 	bl	46fc <close>
    1ad4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1ad8:	e3530000 	cmp	r3, #0
    1adc:	1a000000 	bne	1ae4 <concreate+0x148>
    1ae0:	eb000ad8 	bl	4648 <exit>
    1ae4:	eb000ae0 	bl	466c <wait>
    1ae8:	e51b3008 	ldr	r3, [fp, #-8]
    1aec:	e2833001 	add	r3, r3, #1
    1af0:	e50b3008 	str	r3, [fp, #-8]
    1af4:	e51b3008 	ldr	r3, [fp, #-8]
    1af8:	e3530027 	cmp	r3, #39	@ 0x27
    1afc:	daffffb3 	ble	19d0 <concreate+0x34>
    1b00:	e24b3040 	sub	r3, fp, #64	@ 0x40
    1b04:	e3a02028 	mov	r2, #40	@ 0x28
    1b08:	e3a01000 	mov	r1, #0
    1b0c:	e1a00003 	mov	r0, r3
    1b10:	eb0009ae 	bl	41d0 <memset>
    1b14:	e3a01000 	mov	r1, #0
    1b18:	e59f02c8 	ldr	r0, [pc, #712]	@ 1de8 <concreate+0x44c>
    1b1c:	eb000b11 	bl	4768 <open>
    1b20:	e50b0010 	str	r0, [fp, #-16]
    1b24:	e3a03000 	mov	r3, #0
    1b28:	e50b300c 	str	r3, [fp, #-12]
    1b2c:	ea00002f 	b	1bf0 <concreate+0x254>
    1b30:	e15b35b0 	ldrh	r3, [fp, #-80]	@ 0xffffffb0
    1b34:	e3530000 	cmp	r3, #0
    1b38:	0a00002b 	beq	1bec <concreate+0x250>
    1b3c:	e55b304e 	ldrb	r3, [fp, #-78]	@ 0xffffffb2
    1b40:	e3530043 	cmp	r3, #67	@ 0x43
    1b44:	1a000029 	bne	1bf0 <concreate+0x254>
    1b48:	e55b304c 	ldrb	r3, [fp, #-76]	@ 0xffffffb4
    1b4c:	e3530000 	cmp	r3, #0
    1b50:	1a000026 	bne	1bf0 <concreate+0x254>
    1b54:	e55b304d 	ldrb	r3, [fp, #-77]	@ 0xffffffb3
    1b58:	e2433030 	sub	r3, r3, #48	@ 0x30
    1b5c:	e50b3008 	str	r3, [fp, #-8]
    1b60:	e51b3008 	ldr	r3, [fp, #-8]
    1b64:	e3530000 	cmp	r3, #0
    1b68:	ba000002 	blt	1b78 <concreate+0x1dc>
    1b6c:	e51b3008 	ldr	r3, [fp, #-8]
    1b70:	e3530027 	cmp	r3, #39	@ 0x27
    1b74:	9a000006 	bls	1b94 <concreate+0x1f8>
    1b78:	e24b3050 	sub	r3, fp, #80	@ 0x50
    1b7c:	e2833002 	add	r3, r3, #2
    1b80:	e1a02003 	mov	r2, r3
    1b84:	e59f1260 	ldr	r1, [pc, #608]	@ 1dec <concreate+0x450>
    1b88:	e3a00001 	mov	r0, #1
    1b8c:	eb000be1 	bl	4b18 <printf>
    1b90:	eb000aac 	bl	4648 <exit>
    1b94:	e24b2040 	sub	r2, fp, #64	@ 0x40
    1b98:	e51b3008 	ldr	r3, [fp, #-8]
    1b9c:	e0823003 	add	r3, r2, r3
    1ba0:	e5d33000 	ldrb	r3, [r3]
    1ba4:	e3530000 	cmp	r3, #0
    1ba8:	0a000006 	beq	1bc8 <concreate+0x22c>
    1bac:	e24b3050 	sub	r3, fp, #80	@ 0x50
    1bb0:	e2833002 	add	r3, r3, #2
    1bb4:	e1a02003 	mov	r2, r3
    1bb8:	e59f1230 	ldr	r1, [pc, #560]	@ 1df0 <concreate+0x454>
    1bbc:	e3a00001 	mov	r0, #1
    1bc0:	eb000bd4 	bl	4b18 <printf>
    1bc4:	eb000a9f 	bl	4648 <exit>
    1bc8:	e24b2040 	sub	r2, fp, #64	@ 0x40
    1bcc:	e51b3008 	ldr	r3, [fp, #-8]
    1bd0:	e0823003 	add	r3, r2, r3
    1bd4:	e3a02001 	mov	r2, #1
    1bd8:	e5c32000 	strb	r2, [r3]
    1bdc:	e51b300c 	ldr	r3, [fp, #-12]
    1be0:	e2833001 	add	r3, r3, #1
    1be4:	e50b300c 	str	r3, [fp, #-12]
    1be8:	ea000000 	b	1bf0 <concreate+0x254>
    1bec:	e1a00000 	nop			@ (mov r0, r0)
    1bf0:	e24b3050 	sub	r3, fp, #80	@ 0x50
    1bf4:	e3a02010 	mov	r2, #16
    1bf8:	e1a01003 	mov	r1, r3
    1bfc:	e51b0010 	ldr	r0, [fp, #-16]
    1c00:	eb000aab 	bl	46b4 <read>
    1c04:	e1a03000 	mov	r3, r0
    1c08:	e3530000 	cmp	r3, #0
    1c0c:	caffffc7 	bgt	1b30 <concreate+0x194>
    1c10:	e51b0010 	ldr	r0, [fp, #-16]
    1c14:	eb000ab8 	bl	46fc <close>
    1c18:	e51b300c 	ldr	r3, [fp, #-12]
    1c1c:	e3530028 	cmp	r3, #40	@ 0x28
    1c20:	0a000003 	beq	1c34 <concreate+0x298>
    1c24:	e59f11c8 	ldr	r1, [pc, #456]	@ 1df4 <concreate+0x458>
    1c28:	e3a00001 	mov	r0, #1
    1c2c:	eb000bb9 	bl	4b18 <printf>
    1c30:	eb000a84 	bl	4648 <exit>
    1c34:	e3a03000 	mov	r3, #0
    1c38:	e50b3008 	str	r3, [fp, #-8]
    1c3c:	ea00005a 	b	1dac <concreate+0x410>
    1c40:	e51b3008 	ldr	r3, [fp, #-8]
    1c44:	e6ef3073 	uxtb	r3, r3
    1c48:	e2833030 	add	r3, r3, #48	@ 0x30
    1c4c:	e6ef3073 	uxtb	r3, r3
    1c50:	e54b3017 	strb	r3, [fp, #-23]	@ 0xffffffe9
    1c54:	eb000a72 	bl	4624 <fork>
    1c58:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
    1c5c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1c60:	e3530000 	cmp	r3, #0
    1c64:	aa000003 	bge	1c78 <concreate+0x2dc>
    1c68:	e59f1188 	ldr	r1, [pc, #392]	@ 1df8 <concreate+0x45c>
    1c6c:	e3a00001 	mov	r0, #1
    1c70:	eb000ba8 	bl	4b18 <printf>
    1c74:	eb000a73 	bl	4648 <exit>
    1c78:	e51b1008 	ldr	r1, [fp, #-8]
    1c7c:	e59f3150 	ldr	r3, [pc, #336]	@ 1dd4 <concreate+0x438>
    1c80:	e0c23193 	smull	r3, r2, r3, r1
    1c84:	e1a03fc1 	asr	r3, r1, #31
    1c88:	e0422003 	sub	r2, r2, r3
    1c8c:	e1a03002 	mov	r3, r2
    1c90:	e1a03083 	lsl	r3, r3, #1
    1c94:	e0833002 	add	r3, r3, r2
    1c98:	e0412003 	sub	r2, r1, r3
    1c9c:	e3520000 	cmp	r2, #0
    1ca0:	1a000002 	bne	1cb0 <concreate+0x314>
    1ca4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1ca8:	e3530000 	cmp	r3, #0
    1cac:	0a00000d 	beq	1ce8 <concreate+0x34c>
    1cb0:	e51b1008 	ldr	r1, [fp, #-8]
    1cb4:	e59f3118 	ldr	r3, [pc, #280]	@ 1dd4 <concreate+0x438>
    1cb8:	e0c23193 	smull	r3, r2, r3, r1
    1cbc:	e1a03fc1 	asr	r3, r1, #31
    1cc0:	e0422003 	sub	r2, r2, r3
    1cc4:	e1a03002 	mov	r3, r2
    1cc8:	e1a03083 	lsl	r3, r3, #1
    1ccc:	e0833002 	add	r3, r3, r2
    1cd0:	e0412003 	sub	r2, r1, r3
    1cd4:	e3520001 	cmp	r2, #1
    1cd8:	1a00001f 	bne	1d5c <concreate+0x3c0>
    1cdc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1ce0:	e3530000 	cmp	r3, #0
    1ce4:	0a00001c 	beq	1d5c <concreate+0x3c0>
    1ce8:	e24b3018 	sub	r3, fp, #24
    1cec:	e3a01000 	mov	r1, #0
    1cf0:	e1a00003 	mov	r0, r3
    1cf4:	eb000a9b 	bl	4768 <open>
    1cf8:	e1a03000 	mov	r3, r0
    1cfc:	e1a00003 	mov	r0, r3
    1d00:	eb000a7d 	bl	46fc <close>
    1d04:	e24b3018 	sub	r3, fp, #24
    1d08:	e3a01000 	mov	r1, #0
    1d0c:	e1a00003 	mov	r0, r3
    1d10:	eb000a94 	bl	4768 <open>
    1d14:	e1a03000 	mov	r3, r0
    1d18:	e1a00003 	mov	r0, r3
    1d1c:	eb000a76 	bl	46fc <close>
    1d20:	e24b3018 	sub	r3, fp, #24
    1d24:	e3a01000 	mov	r1, #0
    1d28:	e1a00003 	mov	r0, r3
    1d2c:	eb000a8d 	bl	4768 <open>
    1d30:	e1a03000 	mov	r3, r0
    1d34:	e1a00003 	mov	r0, r3
    1d38:	eb000a6f 	bl	46fc <close>
    1d3c:	e24b3018 	sub	r3, fp, #24
    1d40:	e3a01000 	mov	r1, #0
    1d44:	e1a00003 	mov	r0, r3
    1d48:	eb000a86 	bl	4768 <open>
    1d4c:	e1a03000 	mov	r3, r0
    1d50:	e1a00003 	mov	r0, r3
    1d54:	eb000a68 	bl	46fc <close>
    1d58:	ea00000b 	b	1d8c <concreate+0x3f0>
    1d5c:	e24b3018 	sub	r3, fp, #24
    1d60:	e1a00003 	mov	r0, r3
    1d64:	eb000a91 	bl	47b0 <unlink>
    1d68:	e24b3018 	sub	r3, fp, #24
    1d6c:	e1a00003 	mov	r0, r3
    1d70:	eb000a8e 	bl	47b0 <unlink>
    1d74:	e24b3018 	sub	r3, fp, #24
    1d78:	e1a00003 	mov	r0, r3
    1d7c:	eb000a8b 	bl	47b0 <unlink>
    1d80:	e24b3018 	sub	r3, fp, #24
    1d84:	e1a00003 	mov	r0, r3
    1d88:	eb000a88 	bl	47b0 <unlink>
    1d8c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    1d90:	e3530000 	cmp	r3, #0
    1d94:	1a000000 	bne	1d9c <concreate+0x400>
    1d98:	eb000a2a 	bl	4648 <exit>
    1d9c:	eb000a32 	bl	466c <wait>
    1da0:	e51b3008 	ldr	r3, [fp, #-8]
    1da4:	e2833001 	add	r3, r3, #1
    1da8:	e50b3008 	str	r3, [fp, #-8]
    1dac:	e51b3008 	ldr	r3, [fp, #-8]
    1db0:	e3530027 	cmp	r3, #39	@ 0x27
    1db4:	daffffa1 	ble	1c40 <concreate+0x2a4>
    1db8:	e59f103c 	ldr	r1, [pc, #60]	@ 1dfc <concreate+0x460>
    1dbc:	e3a00001 	mov	r0, #1
    1dc0:	eb000b54 	bl	4b18 <printf>
    1dc4:	e1a00000 	nop			@ (mov r0, r0)
    1dc8:	e24bd004 	sub	sp, fp, #4
    1dcc:	e8bd8800 	pop	{fp, pc}
    1dd0:	00005a00 	.word	0x00005a00
    1dd4:	55555556 	.word	0x55555556
    1dd8:	00005a10 	.word	0x00005a10
    1ddc:	66666667 	.word	0x66666667
    1de0:	00000202 	.word	0x00000202
    1de4:	00005a14 	.word	0x00005a14
    1de8:	000059d0 	.word	0x000059d0
    1dec:	00005a30 	.word	0x00005a30
    1df0:	00005a4c 	.word	0x00005a4c
    1df4:	00005a6c 	.word	0x00005a6c
    1df8:	0000560c 	.word	0x0000560c
    1dfc:	00005aa0 	.word	0x00005aa0

00001e00 <linkunlink>:
    1e00:	e92d4800 	push	{fp, lr}
    1e04:	e28db004 	add	fp, sp, #4
    1e08:	e24dd010 	sub	sp, sp, #16
    1e0c:	e59f1140 	ldr	r1, [pc, #320]	@ 1f54 <linkunlink+0x154>
    1e10:	e3a00001 	mov	r0, #1
    1e14:	eb000b3f 	bl	4b18 <printf>
    1e18:	e59f0138 	ldr	r0, [pc, #312]	@ 1f58 <linkunlink+0x158>
    1e1c:	eb000a63 	bl	47b0 <unlink>
    1e20:	eb0009ff 	bl	4624 <fork>
    1e24:	e50b0010 	str	r0, [fp, #-16]
    1e28:	e51b3010 	ldr	r3, [fp, #-16]
    1e2c:	e3530000 	cmp	r3, #0
    1e30:	aa000003 	bge	1e44 <linkunlink+0x44>
    1e34:	e59f1120 	ldr	r1, [pc, #288]	@ 1f5c <linkunlink+0x15c>
    1e38:	e3a00001 	mov	r0, #1
    1e3c:	eb000b35 	bl	4b18 <printf>
    1e40:	eb000a00 	bl	4648 <exit>
    1e44:	e51b3010 	ldr	r3, [fp, #-16]
    1e48:	e3530000 	cmp	r3, #0
    1e4c:	0a000002 	beq	1e5c <linkunlink+0x5c>
    1e50:	e3a03001 	mov	r3, #1
    1e54:	e50b300c 	str	r3, [fp, #-12]
    1e58:	ea000001 	b	1e64 <linkunlink+0x64>
    1e5c:	e3a03061 	mov	r3, #97	@ 0x61
    1e60:	e50b300c 	str	r3, [fp, #-12]
    1e64:	e3a03000 	mov	r3, #0
    1e68:	e50b3008 	str	r3, [fp, #-8]
    1e6c:	ea000029 	b	1f18 <linkunlink+0x118>
    1e70:	e51b300c 	ldr	r3, [fp, #-12]
    1e74:	e59f20e4 	ldr	r2, [pc, #228]	@ 1f60 <linkunlink+0x160>
    1e78:	e0030392 	mul	r3, r2, r3
    1e7c:	e2833a03 	add	r3, r3, #12288	@ 0x3000
    1e80:	e2833039 	add	r3, r3, #57	@ 0x39
    1e84:	e50b300c 	str	r3, [fp, #-12]
    1e88:	e51b100c 	ldr	r1, [fp, #-12]
    1e8c:	e59f30d0 	ldr	r3, [pc, #208]	@ 1f64 <linkunlink+0x164>
    1e90:	e0832193 	umull	r2, r3, r3, r1
    1e94:	e1a020a3 	lsr	r2, r3, #1
    1e98:	e1a03002 	mov	r3, r2
    1e9c:	e1a03083 	lsl	r3, r3, #1
    1ea0:	e0833002 	add	r3, r3, r2
    1ea4:	e0412003 	sub	r2, r1, r3
    1ea8:	e3520000 	cmp	r2, #0
    1eac:	1a000006 	bne	1ecc <linkunlink+0xcc>
    1eb0:	e59f10b0 	ldr	r1, [pc, #176]	@ 1f68 <linkunlink+0x168>
    1eb4:	e59f009c 	ldr	r0, [pc, #156]	@ 1f58 <linkunlink+0x158>
    1eb8:	eb000a2a 	bl	4768 <open>
    1ebc:	e1a03000 	mov	r3, r0
    1ec0:	e1a00003 	mov	r0, r3
    1ec4:	eb000a0c 	bl	46fc <close>
    1ec8:	ea00000f 	b	1f0c <linkunlink+0x10c>
    1ecc:	e51b100c 	ldr	r1, [fp, #-12]
    1ed0:	e59f308c 	ldr	r3, [pc, #140]	@ 1f64 <linkunlink+0x164>
    1ed4:	e0832193 	umull	r2, r3, r3, r1
    1ed8:	e1a020a3 	lsr	r2, r3, #1
    1edc:	e1a03002 	mov	r3, r2
    1ee0:	e1a03083 	lsl	r3, r3, #1
    1ee4:	e0833002 	add	r3, r3, r2
    1ee8:	e0412003 	sub	r2, r1, r3
    1eec:	e3520001 	cmp	r2, #1
    1ef0:	1a000003 	bne	1f04 <linkunlink+0x104>
    1ef4:	e59f105c 	ldr	r1, [pc, #92]	@ 1f58 <linkunlink+0x158>
    1ef8:	e59f006c 	ldr	r0, [pc, #108]	@ 1f6c <linkunlink+0x16c>
    1efc:	eb000a3d 	bl	47f8 <link>
    1f00:	ea000001 	b	1f0c <linkunlink+0x10c>
    1f04:	e59f004c 	ldr	r0, [pc, #76]	@ 1f58 <linkunlink+0x158>
    1f08:	eb000a28 	bl	47b0 <unlink>
    1f0c:	e51b3008 	ldr	r3, [fp, #-8]
    1f10:	e2833001 	add	r3, r3, #1
    1f14:	e50b3008 	str	r3, [fp, #-8]
    1f18:	e51b3008 	ldr	r3, [fp, #-8]
    1f1c:	e3530063 	cmp	r3, #99	@ 0x63
    1f20:	daffffd2 	ble	1e70 <linkunlink+0x70>
    1f24:	e51b3010 	ldr	r3, [fp, #-16]
    1f28:	e3530000 	cmp	r3, #0
    1f2c:	0a000001 	beq	1f38 <linkunlink+0x138>
    1f30:	eb0009cd 	bl	466c <wait>
    1f34:	ea000000 	b	1f3c <linkunlink+0x13c>
    1f38:	eb0009c2 	bl	4648 <exit>
    1f3c:	e59f102c 	ldr	r1, [pc, #44]	@ 1f70 <linkunlink+0x170>
    1f40:	e3a00001 	mov	r0, #1
    1f44:	eb000af3 	bl	4b18 <printf>
    1f48:	e1a00000 	nop			@ (mov r0, r0)
    1f4c:	e24bd004 	sub	sp, fp, #4
    1f50:	e8bd8800 	pop	{fp, pc}
    1f54:	00005ab0 	.word	0x00005ab0
    1f58:	000055bc 	.word	0x000055bc
    1f5c:	0000560c 	.word	0x0000560c
    1f60:	41c64e6d 	.word	0x41c64e6d
    1f64:	aaaaaaab 	.word	0xaaaaaaab
    1f68:	00000202 	.word	0x00000202
    1f6c:	00005ac4 	.word	0x00005ac4
    1f70:	00005ac8 	.word	0x00005ac8

00001f74 <bigdir>:
    1f74:	e92d4800 	push	{fp, lr}
    1f78:	e28db004 	add	fp, sp, #4
    1f7c:	e24dd018 	sub	sp, sp, #24
    1f80:	e59f11b4 	ldr	r1, [pc, #436]	@ 213c <bigdir+0x1c8>
    1f84:	e3a00001 	mov	r0, #1
    1f88:	eb000ae2 	bl	4b18 <printf>
    1f8c:	e59f01ac 	ldr	r0, [pc, #428]	@ 2140 <bigdir+0x1cc>
    1f90:	eb000a06 	bl	47b0 <unlink>
    1f94:	e3a01c02 	mov	r1, #512	@ 0x200
    1f98:	e59f01a0 	ldr	r0, [pc, #416]	@ 2140 <bigdir+0x1cc>
    1f9c:	eb0009f1 	bl	4768 <open>
    1fa0:	e50b000c 	str	r0, [fp, #-12]
    1fa4:	e51b300c 	ldr	r3, [fp, #-12]
    1fa8:	e3530000 	cmp	r3, #0
    1fac:	aa000003 	bge	1fc0 <bigdir+0x4c>
    1fb0:	e59f118c 	ldr	r1, [pc, #396]	@ 2144 <bigdir+0x1d0>
    1fb4:	e3a00001 	mov	r0, #1
    1fb8:	eb000ad6 	bl	4b18 <printf>
    1fbc:	eb0009a1 	bl	4648 <exit>
    1fc0:	e51b000c 	ldr	r0, [fp, #-12]
    1fc4:	eb0009cc 	bl	46fc <close>
    1fc8:	e3a03000 	mov	r3, #0
    1fcc:	e50b3008 	str	r3, [fp, #-8]
    1fd0:	ea000024 	b	2068 <bigdir+0xf4>
    1fd4:	e3a03078 	mov	r3, #120	@ 0x78
    1fd8:	e54b3018 	strb	r3, [fp, #-24]	@ 0xffffffe8
    1fdc:	e51b3008 	ldr	r3, [fp, #-8]
    1fe0:	e283203f 	add	r2, r3, #63	@ 0x3f
    1fe4:	e3530000 	cmp	r3, #0
    1fe8:	b1a03002 	movlt	r3, r2
    1fec:	a1a03003 	movge	r3, r3
    1ff0:	e1a03343 	asr	r3, r3, #6
    1ff4:	e6ef3073 	uxtb	r3, r3
    1ff8:	e2833030 	add	r3, r3, #48	@ 0x30
    1ffc:	e6ef3073 	uxtb	r3, r3
    2000:	e54b3017 	strb	r3, [fp, #-23]	@ 0xffffffe9
    2004:	e51b3008 	ldr	r3, [fp, #-8]
    2008:	e2732000 	rsbs	r2, r3, #0
    200c:	e203303f 	and	r3, r3, #63	@ 0x3f
    2010:	e202203f 	and	r2, r2, #63	@ 0x3f
    2014:	52623000 	rsbpl	r3, r2, #0
    2018:	e6ef3073 	uxtb	r3, r3
    201c:	e2833030 	add	r3, r3, #48	@ 0x30
    2020:	e6ef3073 	uxtb	r3, r3
    2024:	e54b3016 	strb	r3, [fp, #-22]	@ 0xffffffea
    2028:	e3a03000 	mov	r3, #0
    202c:	e54b3015 	strb	r3, [fp, #-21]	@ 0xffffffeb
    2030:	e24b3018 	sub	r3, fp, #24
    2034:	e1a01003 	mov	r1, r3
    2038:	e59f0100 	ldr	r0, [pc, #256]	@ 2140 <bigdir+0x1cc>
    203c:	eb0009ed 	bl	47f8 <link>
    2040:	e1a03000 	mov	r3, r0
    2044:	e3530000 	cmp	r3, #0
    2048:	0a000003 	beq	205c <bigdir+0xe8>
    204c:	e59f10f4 	ldr	r1, [pc, #244]	@ 2148 <bigdir+0x1d4>
    2050:	e3a00001 	mov	r0, #1
    2054:	eb000aaf 	bl	4b18 <printf>
    2058:	eb00097a 	bl	4648 <exit>
    205c:	e51b3008 	ldr	r3, [fp, #-8]
    2060:	e2833001 	add	r3, r3, #1
    2064:	e50b3008 	str	r3, [fp, #-8]
    2068:	e51b3008 	ldr	r3, [fp, #-8]
    206c:	e3530f7d 	cmp	r3, #500	@ 0x1f4
    2070:	baffffd7 	blt	1fd4 <bigdir+0x60>
    2074:	e59f00c4 	ldr	r0, [pc, #196]	@ 2140 <bigdir+0x1cc>
    2078:	eb0009cc 	bl	47b0 <unlink>
    207c:	e3a03000 	mov	r3, #0
    2080:	e50b3008 	str	r3, [fp, #-8]
    2084:	ea000023 	b	2118 <bigdir+0x1a4>
    2088:	e3a03078 	mov	r3, #120	@ 0x78
    208c:	e54b3018 	strb	r3, [fp, #-24]	@ 0xffffffe8
    2090:	e51b3008 	ldr	r3, [fp, #-8]
    2094:	e283203f 	add	r2, r3, #63	@ 0x3f
    2098:	e3530000 	cmp	r3, #0
    209c:	b1a03002 	movlt	r3, r2
    20a0:	a1a03003 	movge	r3, r3
    20a4:	e1a03343 	asr	r3, r3, #6
    20a8:	e6ef3073 	uxtb	r3, r3
    20ac:	e2833030 	add	r3, r3, #48	@ 0x30
    20b0:	e6ef3073 	uxtb	r3, r3
    20b4:	e54b3017 	strb	r3, [fp, #-23]	@ 0xffffffe9
    20b8:	e51b3008 	ldr	r3, [fp, #-8]
    20bc:	e2732000 	rsbs	r2, r3, #0
    20c0:	e203303f 	and	r3, r3, #63	@ 0x3f
    20c4:	e202203f 	and	r2, r2, #63	@ 0x3f
    20c8:	52623000 	rsbpl	r3, r2, #0
    20cc:	e6ef3073 	uxtb	r3, r3
    20d0:	e2833030 	add	r3, r3, #48	@ 0x30
    20d4:	e6ef3073 	uxtb	r3, r3
    20d8:	e54b3016 	strb	r3, [fp, #-22]	@ 0xffffffea
    20dc:	e3a03000 	mov	r3, #0
    20e0:	e54b3015 	strb	r3, [fp, #-21]	@ 0xffffffeb
    20e4:	e24b3018 	sub	r3, fp, #24
    20e8:	e1a00003 	mov	r0, r3
    20ec:	eb0009af 	bl	47b0 <unlink>
    20f0:	e1a03000 	mov	r3, r0
    20f4:	e3530000 	cmp	r3, #0
    20f8:	0a000003 	beq	210c <bigdir+0x198>
    20fc:	e59f1048 	ldr	r1, [pc, #72]	@ 214c <bigdir+0x1d8>
    2100:	e3a00001 	mov	r0, #1
    2104:	eb000a83 	bl	4b18 <printf>
    2108:	eb00094e 	bl	4648 <exit>
    210c:	e51b3008 	ldr	r3, [fp, #-8]
    2110:	e2833001 	add	r3, r3, #1
    2114:	e50b3008 	str	r3, [fp, #-8]
    2118:	e51b3008 	ldr	r3, [fp, #-8]
    211c:	e3530f7d 	cmp	r3, #500	@ 0x1f4
    2120:	baffffd8 	blt	2088 <bigdir+0x114>
    2124:	e59f1024 	ldr	r1, [pc, #36]	@ 2150 <bigdir+0x1dc>
    2128:	e3a00001 	mov	r0, #1
    212c:	eb000a79 	bl	4b18 <printf>
    2130:	e1a00000 	nop			@ (mov r0, r0)
    2134:	e24bd004 	sub	sp, fp, #4
    2138:	e8bd8800 	pop	{fp, pc}
    213c:	00005ad8 	.word	0x00005ad8
    2140:	00005ae8 	.word	0x00005ae8
    2144:	00005aec 	.word	0x00005aec
    2148:	00005b04 	.word	0x00005b04
    214c:	00005b18 	.word	0x00005b18
    2150:	00005b30 	.word	0x00005b30

00002154 <subdir>:
    2154:	e92d4800 	push	{fp, lr}
    2158:	e28db004 	add	fp, sp, #4
    215c:	e24dd008 	sub	sp, sp, #8
    2160:	e59f1608 	ldr	r1, [pc, #1544]	@ 2770 <subdir+0x61c>
    2164:	e3a00001 	mov	r0, #1
    2168:	eb000a6a 	bl	4b18 <printf>
    216c:	e59f0600 	ldr	r0, [pc, #1536]	@ 2774 <subdir+0x620>
    2170:	eb00098e 	bl	47b0 <unlink>
    2174:	e59f05fc 	ldr	r0, [pc, #1532]	@ 2778 <subdir+0x624>
    2178:	eb0009a7 	bl	481c <mkdir>
    217c:	e1a03000 	mov	r3, r0
    2180:	e3530000 	cmp	r3, #0
    2184:	0a000003 	beq	2198 <subdir+0x44>
    2188:	e59f15ec 	ldr	r1, [pc, #1516]	@ 277c <subdir+0x628>
    218c:	e3a00001 	mov	r0, #1
    2190:	eb000a60 	bl	4b18 <printf>
    2194:	eb00092b 	bl	4648 <exit>
    2198:	e59f15e0 	ldr	r1, [pc, #1504]	@ 2780 <subdir+0x62c>
    219c:	e59f05e0 	ldr	r0, [pc, #1504]	@ 2784 <subdir+0x630>
    21a0:	eb000970 	bl	4768 <open>
    21a4:	e50b0008 	str	r0, [fp, #-8]
    21a8:	e51b3008 	ldr	r3, [fp, #-8]
    21ac:	e3530000 	cmp	r3, #0
    21b0:	aa000003 	bge	21c4 <subdir+0x70>
    21b4:	e59f15cc 	ldr	r1, [pc, #1484]	@ 2788 <subdir+0x634>
    21b8:	e3a00001 	mov	r0, #1
    21bc:	eb000a55 	bl	4b18 <printf>
    21c0:	eb000920 	bl	4648 <exit>
    21c4:	e3a02002 	mov	r2, #2
    21c8:	e59f15a4 	ldr	r1, [pc, #1444]	@ 2774 <subdir+0x620>
    21cc:	e51b0008 	ldr	r0, [fp, #-8]
    21d0:	eb000940 	bl	46d8 <write>
    21d4:	e51b0008 	ldr	r0, [fp, #-8]
    21d8:	eb000947 	bl	46fc <close>
    21dc:	e59f0594 	ldr	r0, [pc, #1428]	@ 2778 <subdir+0x624>
    21e0:	eb000972 	bl	47b0 <unlink>
    21e4:	e1a03000 	mov	r3, r0
    21e8:	e3530000 	cmp	r3, #0
    21ec:	ba000003 	blt	2200 <subdir+0xac>
    21f0:	e59f1594 	ldr	r1, [pc, #1428]	@ 278c <subdir+0x638>
    21f4:	e3a00001 	mov	r0, #1
    21f8:	eb000a46 	bl	4b18 <printf>
    21fc:	eb000911 	bl	4648 <exit>
    2200:	e59f0588 	ldr	r0, [pc, #1416]	@ 2790 <subdir+0x63c>
    2204:	eb000984 	bl	481c <mkdir>
    2208:	e1a03000 	mov	r3, r0
    220c:	e3530000 	cmp	r3, #0
    2210:	0a000003 	beq	2224 <subdir+0xd0>
    2214:	e59f1578 	ldr	r1, [pc, #1400]	@ 2794 <subdir+0x640>
    2218:	e3a00001 	mov	r0, #1
    221c:	eb000a3d 	bl	4b18 <printf>
    2220:	eb000908 	bl	4648 <exit>
    2224:	e59f1554 	ldr	r1, [pc, #1364]	@ 2780 <subdir+0x62c>
    2228:	e59f0568 	ldr	r0, [pc, #1384]	@ 2798 <subdir+0x644>
    222c:	eb00094d 	bl	4768 <open>
    2230:	e50b0008 	str	r0, [fp, #-8]
    2234:	e51b3008 	ldr	r3, [fp, #-8]
    2238:	e3530000 	cmp	r3, #0
    223c:	aa000003 	bge	2250 <subdir+0xfc>
    2240:	e59f1554 	ldr	r1, [pc, #1364]	@ 279c <subdir+0x648>
    2244:	e3a00001 	mov	r0, #1
    2248:	eb000a32 	bl	4b18 <printf>
    224c:	eb0008fd 	bl	4648 <exit>
    2250:	e3a02002 	mov	r2, #2
    2254:	e59f1544 	ldr	r1, [pc, #1348]	@ 27a0 <subdir+0x64c>
    2258:	e51b0008 	ldr	r0, [fp, #-8]
    225c:	eb00091d 	bl	46d8 <write>
    2260:	e51b0008 	ldr	r0, [fp, #-8]
    2264:	eb000924 	bl	46fc <close>
    2268:	e3a01000 	mov	r1, #0
    226c:	e59f0530 	ldr	r0, [pc, #1328]	@ 27a4 <subdir+0x650>
    2270:	eb00093c 	bl	4768 <open>
    2274:	e50b0008 	str	r0, [fp, #-8]
    2278:	e51b3008 	ldr	r3, [fp, #-8]
    227c:	e3530000 	cmp	r3, #0
    2280:	aa000003 	bge	2294 <subdir+0x140>
    2284:	e59f151c 	ldr	r1, [pc, #1308]	@ 27a8 <subdir+0x654>
    2288:	e3a00001 	mov	r0, #1
    228c:	eb000a21 	bl	4b18 <printf>
    2290:	eb0008ec 	bl	4648 <exit>
    2294:	e3a02a02 	mov	r2, #8192	@ 0x2000
    2298:	e59f150c 	ldr	r1, [pc, #1292]	@ 27ac <subdir+0x658>
    229c:	e51b0008 	ldr	r0, [fp, #-8]
    22a0:	eb000903 	bl	46b4 <read>
    22a4:	e50b000c 	str	r0, [fp, #-12]
    22a8:	e51b300c 	ldr	r3, [fp, #-12]
    22ac:	e3530002 	cmp	r3, #2
    22b0:	1a000003 	bne	22c4 <subdir+0x170>
    22b4:	e59f34f0 	ldr	r3, [pc, #1264]	@ 27ac <subdir+0x658>
    22b8:	e5d33000 	ldrb	r3, [r3]
    22bc:	e3530066 	cmp	r3, #102	@ 0x66
    22c0:	0a000003 	beq	22d4 <subdir+0x180>
    22c4:	e59f14e4 	ldr	r1, [pc, #1252]	@ 27b0 <subdir+0x65c>
    22c8:	e3a00001 	mov	r0, #1
    22cc:	eb000a11 	bl	4b18 <printf>
    22d0:	eb0008dc 	bl	4648 <exit>
    22d4:	e51b0008 	ldr	r0, [fp, #-8]
    22d8:	eb000907 	bl	46fc <close>
    22dc:	e59f14d0 	ldr	r1, [pc, #1232]	@ 27b4 <subdir+0x660>
    22e0:	e59f04b0 	ldr	r0, [pc, #1200]	@ 2798 <subdir+0x644>
    22e4:	eb000943 	bl	47f8 <link>
    22e8:	e1a03000 	mov	r3, r0
    22ec:	e3530000 	cmp	r3, #0
    22f0:	0a000003 	beq	2304 <subdir+0x1b0>
    22f4:	e59f14bc 	ldr	r1, [pc, #1212]	@ 27b8 <subdir+0x664>
    22f8:	e3a00001 	mov	r0, #1
    22fc:	eb000a05 	bl	4b18 <printf>
    2300:	eb0008d0 	bl	4648 <exit>
    2304:	e59f048c 	ldr	r0, [pc, #1164]	@ 2798 <subdir+0x644>
    2308:	eb000928 	bl	47b0 <unlink>
    230c:	e1a03000 	mov	r3, r0
    2310:	e3530000 	cmp	r3, #0
    2314:	0a000003 	beq	2328 <subdir+0x1d4>
    2318:	e59f149c 	ldr	r1, [pc, #1180]	@ 27bc <subdir+0x668>
    231c:	e3a00001 	mov	r0, #1
    2320:	eb0009fc 	bl	4b18 <printf>
    2324:	eb0008c7 	bl	4648 <exit>
    2328:	e3a01000 	mov	r1, #0
    232c:	e59f0464 	ldr	r0, [pc, #1124]	@ 2798 <subdir+0x644>
    2330:	eb00090c 	bl	4768 <open>
    2334:	e1a03000 	mov	r3, r0
    2338:	e3530000 	cmp	r3, #0
    233c:	ba000003 	blt	2350 <subdir+0x1fc>
    2340:	e59f1478 	ldr	r1, [pc, #1144]	@ 27c0 <subdir+0x66c>
    2344:	e3a00001 	mov	r0, #1
    2348:	eb0009f2 	bl	4b18 <printf>
    234c:	eb0008bd 	bl	4648 <exit>
    2350:	e59f0420 	ldr	r0, [pc, #1056]	@ 2778 <subdir+0x624>
    2354:	eb000939 	bl	4840 <chdir>
    2358:	e1a03000 	mov	r3, r0
    235c:	e3530000 	cmp	r3, #0
    2360:	0a000003 	beq	2374 <subdir+0x220>
    2364:	e59f1458 	ldr	r1, [pc, #1112]	@ 27c4 <subdir+0x670>
    2368:	e3a00001 	mov	r0, #1
    236c:	eb0009e9 	bl	4b18 <printf>
    2370:	eb0008b4 	bl	4648 <exit>
    2374:	e59f044c 	ldr	r0, [pc, #1100]	@ 27c8 <subdir+0x674>
    2378:	eb000930 	bl	4840 <chdir>
    237c:	e1a03000 	mov	r3, r0
    2380:	e3530000 	cmp	r3, #0
    2384:	0a000003 	beq	2398 <subdir+0x244>
    2388:	e59f143c 	ldr	r1, [pc, #1084]	@ 27cc <subdir+0x678>
    238c:	e3a00001 	mov	r0, #1
    2390:	eb0009e0 	bl	4b18 <printf>
    2394:	eb0008ab 	bl	4648 <exit>
    2398:	e59f0430 	ldr	r0, [pc, #1072]	@ 27d0 <subdir+0x67c>
    239c:	eb000927 	bl	4840 <chdir>
    23a0:	e1a03000 	mov	r3, r0
    23a4:	e3530000 	cmp	r3, #0
    23a8:	0a000003 	beq	23bc <subdir+0x268>
    23ac:	e59f1418 	ldr	r1, [pc, #1048]	@ 27cc <subdir+0x678>
    23b0:	e3a00001 	mov	r0, #1
    23b4:	eb0009d7 	bl	4b18 <printf>
    23b8:	eb0008a2 	bl	4648 <exit>
    23bc:	e59f0410 	ldr	r0, [pc, #1040]	@ 27d4 <subdir+0x680>
    23c0:	eb00091e 	bl	4840 <chdir>
    23c4:	e1a03000 	mov	r3, r0
    23c8:	e3530000 	cmp	r3, #0
    23cc:	0a000003 	beq	23e0 <subdir+0x28c>
    23d0:	e59f1400 	ldr	r1, [pc, #1024]	@ 27d8 <subdir+0x684>
    23d4:	e3a00001 	mov	r0, #1
    23d8:	eb0009ce 	bl	4b18 <printf>
    23dc:	eb000899 	bl	4648 <exit>
    23e0:	e3a01000 	mov	r1, #0
    23e4:	e59f03c8 	ldr	r0, [pc, #968]	@ 27b4 <subdir+0x660>
    23e8:	eb0008de 	bl	4768 <open>
    23ec:	e50b0008 	str	r0, [fp, #-8]
    23f0:	e51b3008 	ldr	r3, [fp, #-8]
    23f4:	e3530000 	cmp	r3, #0
    23f8:	aa000003 	bge	240c <subdir+0x2b8>
    23fc:	e59f13d8 	ldr	r1, [pc, #984]	@ 27dc <subdir+0x688>
    2400:	e3a00001 	mov	r0, #1
    2404:	eb0009c3 	bl	4b18 <printf>
    2408:	eb00088e 	bl	4648 <exit>
    240c:	e3a02a02 	mov	r2, #8192	@ 0x2000
    2410:	e59f1394 	ldr	r1, [pc, #916]	@ 27ac <subdir+0x658>
    2414:	e51b0008 	ldr	r0, [fp, #-8]
    2418:	eb0008a5 	bl	46b4 <read>
    241c:	e1a03000 	mov	r3, r0
    2420:	e3530002 	cmp	r3, #2
    2424:	0a000003 	beq	2438 <subdir+0x2e4>
    2428:	e59f13b0 	ldr	r1, [pc, #944]	@ 27e0 <subdir+0x68c>
    242c:	e3a00001 	mov	r0, #1
    2430:	eb0009b8 	bl	4b18 <printf>
    2434:	eb000883 	bl	4648 <exit>
    2438:	e51b0008 	ldr	r0, [fp, #-8]
    243c:	eb0008ae 	bl	46fc <close>
    2440:	e3a01000 	mov	r1, #0
    2444:	e59f034c 	ldr	r0, [pc, #844]	@ 2798 <subdir+0x644>
    2448:	eb0008c6 	bl	4768 <open>
    244c:	e1a03000 	mov	r3, r0
    2450:	e3530000 	cmp	r3, #0
    2454:	ba000003 	blt	2468 <subdir+0x314>
    2458:	e59f1384 	ldr	r1, [pc, #900]	@ 27e4 <subdir+0x690>
    245c:	e3a00001 	mov	r0, #1
    2460:	eb0009ac 	bl	4b18 <printf>
    2464:	eb000877 	bl	4648 <exit>
    2468:	e59f1310 	ldr	r1, [pc, #784]	@ 2780 <subdir+0x62c>
    246c:	e59f0374 	ldr	r0, [pc, #884]	@ 27e8 <subdir+0x694>
    2470:	eb0008bc 	bl	4768 <open>
    2474:	e1a03000 	mov	r3, r0
    2478:	e3530000 	cmp	r3, #0
    247c:	ba000003 	blt	2490 <subdir+0x33c>
    2480:	e59f1364 	ldr	r1, [pc, #868]	@ 27ec <subdir+0x698>
    2484:	e3a00001 	mov	r0, #1
    2488:	eb0009a2 	bl	4b18 <printf>
    248c:	eb00086d 	bl	4648 <exit>
    2490:	e59f12e8 	ldr	r1, [pc, #744]	@ 2780 <subdir+0x62c>
    2494:	e59f0354 	ldr	r0, [pc, #852]	@ 27f0 <subdir+0x69c>
    2498:	eb0008b2 	bl	4768 <open>
    249c:	e1a03000 	mov	r3, r0
    24a0:	e3530000 	cmp	r3, #0
    24a4:	ba000003 	blt	24b8 <subdir+0x364>
    24a8:	e59f1344 	ldr	r1, [pc, #836]	@ 27f4 <subdir+0x6a0>
    24ac:	e3a00001 	mov	r0, #1
    24b0:	eb000998 	bl	4b18 <printf>
    24b4:	eb000863 	bl	4648 <exit>
    24b8:	e3a01c02 	mov	r1, #512	@ 0x200
    24bc:	e59f02b4 	ldr	r0, [pc, #692]	@ 2778 <subdir+0x624>
    24c0:	eb0008a8 	bl	4768 <open>
    24c4:	e1a03000 	mov	r3, r0
    24c8:	e3530000 	cmp	r3, #0
    24cc:	ba000003 	blt	24e0 <subdir+0x38c>
    24d0:	e59f1320 	ldr	r1, [pc, #800]	@ 27f8 <subdir+0x6a4>
    24d4:	e3a00001 	mov	r0, #1
    24d8:	eb00098e 	bl	4b18 <printf>
    24dc:	eb000859 	bl	4648 <exit>
    24e0:	e3a01002 	mov	r1, #2
    24e4:	e59f028c 	ldr	r0, [pc, #652]	@ 2778 <subdir+0x624>
    24e8:	eb00089e 	bl	4768 <open>
    24ec:	e1a03000 	mov	r3, r0
    24f0:	e3530000 	cmp	r3, #0
    24f4:	ba000003 	blt	2508 <subdir+0x3b4>
    24f8:	e59f12fc 	ldr	r1, [pc, #764]	@ 27fc <subdir+0x6a8>
    24fc:	e3a00001 	mov	r0, #1
    2500:	eb000984 	bl	4b18 <printf>
    2504:	eb00084f 	bl	4648 <exit>
    2508:	e3a01001 	mov	r1, #1
    250c:	e59f0264 	ldr	r0, [pc, #612]	@ 2778 <subdir+0x624>
    2510:	eb000894 	bl	4768 <open>
    2514:	e1a03000 	mov	r3, r0
    2518:	e3530000 	cmp	r3, #0
    251c:	ba000003 	blt	2530 <subdir+0x3dc>
    2520:	e59f12d8 	ldr	r1, [pc, #728]	@ 2800 <subdir+0x6ac>
    2524:	e3a00001 	mov	r0, #1
    2528:	eb00097a 	bl	4b18 <printf>
    252c:	eb000845 	bl	4648 <exit>
    2530:	e59f12cc 	ldr	r1, [pc, #716]	@ 2804 <subdir+0x6b0>
    2534:	e59f02ac 	ldr	r0, [pc, #684]	@ 27e8 <subdir+0x694>
    2538:	eb0008ae 	bl	47f8 <link>
    253c:	e1a03000 	mov	r3, r0
    2540:	e3530000 	cmp	r3, #0
    2544:	1a000003 	bne	2558 <subdir+0x404>
    2548:	e59f12b8 	ldr	r1, [pc, #696]	@ 2808 <subdir+0x6b4>
    254c:	e3a00001 	mov	r0, #1
    2550:	eb000970 	bl	4b18 <printf>
    2554:	eb00083b 	bl	4648 <exit>
    2558:	e59f12a4 	ldr	r1, [pc, #676]	@ 2804 <subdir+0x6b0>
    255c:	e59f028c 	ldr	r0, [pc, #652]	@ 27f0 <subdir+0x69c>
    2560:	eb0008a4 	bl	47f8 <link>
    2564:	e1a03000 	mov	r3, r0
    2568:	e3530000 	cmp	r3, #0
    256c:	1a000003 	bne	2580 <subdir+0x42c>
    2570:	e59f1294 	ldr	r1, [pc, #660]	@ 280c <subdir+0x6b8>
    2574:	e3a00001 	mov	r0, #1
    2578:	eb000966 	bl	4b18 <printf>
    257c:	eb000831 	bl	4648 <exit>
    2580:	e59f122c 	ldr	r1, [pc, #556]	@ 27b4 <subdir+0x660>
    2584:	e59f01f8 	ldr	r0, [pc, #504]	@ 2784 <subdir+0x630>
    2588:	eb00089a 	bl	47f8 <link>
    258c:	e1a03000 	mov	r3, r0
    2590:	e3530000 	cmp	r3, #0
    2594:	1a000003 	bne	25a8 <subdir+0x454>
    2598:	e59f1270 	ldr	r1, [pc, #624]	@ 2810 <subdir+0x6bc>
    259c:	e3a00001 	mov	r0, #1
    25a0:	eb00095c 	bl	4b18 <printf>
    25a4:	eb000827 	bl	4648 <exit>
    25a8:	e59f0238 	ldr	r0, [pc, #568]	@ 27e8 <subdir+0x694>
    25ac:	eb00089a 	bl	481c <mkdir>
    25b0:	e1a03000 	mov	r3, r0
    25b4:	e3530000 	cmp	r3, #0
    25b8:	1a000003 	bne	25cc <subdir+0x478>
    25bc:	e59f1250 	ldr	r1, [pc, #592]	@ 2814 <subdir+0x6c0>
    25c0:	e3a00001 	mov	r0, #1
    25c4:	eb000953 	bl	4b18 <printf>
    25c8:	eb00081e 	bl	4648 <exit>
    25cc:	e59f021c 	ldr	r0, [pc, #540]	@ 27f0 <subdir+0x69c>
    25d0:	eb000891 	bl	481c <mkdir>
    25d4:	e1a03000 	mov	r3, r0
    25d8:	e3530000 	cmp	r3, #0
    25dc:	1a000003 	bne	25f0 <subdir+0x49c>
    25e0:	e59f1230 	ldr	r1, [pc, #560]	@ 2818 <subdir+0x6c4>
    25e4:	e3a00001 	mov	r0, #1
    25e8:	eb00094a 	bl	4b18 <printf>
    25ec:	eb000815 	bl	4648 <exit>
    25f0:	e59f01bc 	ldr	r0, [pc, #444]	@ 27b4 <subdir+0x660>
    25f4:	eb000888 	bl	481c <mkdir>
    25f8:	e1a03000 	mov	r3, r0
    25fc:	e3530000 	cmp	r3, #0
    2600:	1a000003 	bne	2614 <subdir+0x4c0>
    2604:	e59f1210 	ldr	r1, [pc, #528]	@ 281c <subdir+0x6c8>
    2608:	e3a00001 	mov	r0, #1
    260c:	eb000941 	bl	4b18 <printf>
    2610:	eb00080c 	bl	4648 <exit>
    2614:	e59f01d4 	ldr	r0, [pc, #468]	@ 27f0 <subdir+0x69c>
    2618:	eb000864 	bl	47b0 <unlink>
    261c:	e1a03000 	mov	r3, r0
    2620:	e3530000 	cmp	r3, #0
    2624:	1a000003 	bne	2638 <subdir+0x4e4>
    2628:	e59f11f0 	ldr	r1, [pc, #496]	@ 2820 <subdir+0x6cc>
    262c:	e3a00001 	mov	r0, #1
    2630:	eb000938 	bl	4b18 <printf>
    2634:	eb000803 	bl	4648 <exit>
    2638:	e59f01a8 	ldr	r0, [pc, #424]	@ 27e8 <subdir+0x694>
    263c:	eb00085b 	bl	47b0 <unlink>
    2640:	e1a03000 	mov	r3, r0
    2644:	e3530000 	cmp	r3, #0
    2648:	1a000003 	bne	265c <subdir+0x508>
    264c:	e59f11d0 	ldr	r1, [pc, #464]	@ 2824 <subdir+0x6d0>
    2650:	e3a00001 	mov	r0, #1
    2654:	eb00092f 	bl	4b18 <printf>
    2658:	eb0007fa 	bl	4648 <exit>
    265c:	e59f0120 	ldr	r0, [pc, #288]	@ 2784 <subdir+0x630>
    2660:	eb000876 	bl	4840 <chdir>
    2664:	e1a03000 	mov	r3, r0
    2668:	e3530000 	cmp	r3, #0
    266c:	1a000003 	bne	2680 <subdir+0x52c>
    2670:	e59f11b0 	ldr	r1, [pc, #432]	@ 2828 <subdir+0x6d4>
    2674:	e3a00001 	mov	r0, #1
    2678:	eb000926 	bl	4b18 <printf>
    267c:	eb0007f1 	bl	4648 <exit>
    2680:	e59f01a4 	ldr	r0, [pc, #420]	@ 282c <subdir+0x6d8>
    2684:	eb00086d 	bl	4840 <chdir>
    2688:	e1a03000 	mov	r3, r0
    268c:	e3530000 	cmp	r3, #0
    2690:	1a000003 	bne	26a4 <subdir+0x550>
    2694:	e59f1194 	ldr	r1, [pc, #404]	@ 2830 <subdir+0x6dc>
    2698:	e3a00001 	mov	r0, #1
    269c:	eb00091d 	bl	4b18 <printf>
    26a0:	eb0007e8 	bl	4648 <exit>
    26a4:	e59f0108 	ldr	r0, [pc, #264]	@ 27b4 <subdir+0x660>
    26a8:	eb000840 	bl	47b0 <unlink>
    26ac:	e1a03000 	mov	r3, r0
    26b0:	e3530000 	cmp	r3, #0
    26b4:	0a000003 	beq	26c8 <subdir+0x574>
    26b8:	e59f10fc 	ldr	r1, [pc, #252]	@ 27bc <subdir+0x668>
    26bc:	e3a00001 	mov	r0, #1
    26c0:	eb000914 	bl	4b18 <printf>
    26c4:	eb0007df 	bl	4648 <exit>
    26c8:	e59f00b4 	ldr	r0, [pc, #180]	@ 2784 <subdir+0x630>
    26cc:	eb000837 	bl	47b0 <unlink>
    26d0:	e1a03000 	mov	r3, r0
    26d4:	e3530000 	cmp	r3, #0
    26d8:	0a000003 	beq	26ec <subdir+0x598>
    26dc:	e59f1150 	ldr	r1, [pc, #336]	@ 2834 <subdir+0x6e0>
    26e0:	e3a00001 	mov	r0, #1
    26e4:	eb00090b 	bl	4b18 <printf>
    26e8:	eb0007d6 	bl	4648 <exit>
    26ec:	e59f0084 	ldr	r0, [pc, #132]	@ 2778 <subdir+0x624>
    26f0:	eb00082e 	bl	47b0 <unlink>
    26f4:	e1a03000 	mov	r3, r0
    26f8:	e3530000 	cmp	r3, #0
    26fc:	1a000003 	bne	2710 <subdir+0x5bc>
    2700:	e59f1130 	ldr	r1, [pc, #304]	@ 2838 <subdir+0x6e4>
    2704:	e3a00001 	mov	r0, #1
    2708:	eb000902 	bl	4b18 <printf>
    270c:	eb0007cd 	bl	4648 <exit>
    2710:	e59f0124 	ldr	r0, [pc, #292]	@ 283c <subdir+0x6e8>
    2714:	eb000825 	bl	47b0 <unlink>
    2718:	e1a03000 	mov	r3, r0
    271c:	e3530000 	cmp	r3, #0
    2720:	aa000003 	bge	2734 <subdir+0x5e0>
    2724:	e59f1114 	ldr	r1, [pc, #276]	@ 2840 <subdir+0x6ec>
    2728:	e3a00001 	mov	r0, #1
    272c:	eb0008f9 	bl	4b18 <printf>
    2730:	eb0007c4 	bl	4648 <exit>
    2734:	e59f003c 	ldr	r0, [pc, #60]	@ 2778 <subdir+0x624>
    2738:	eb00081c 	bl	47b0 <unlink>
    273c:	e1a03000 	mov	r3, r0
    2740:	e3530000 	cmp	r3, #0
    2744:	aa000003 	bge	2758 <subdir+0x604>
    2748:	e59f10f4 	ldr	r1, [pc, #244]	@ 2844 <subdir+0x6f0>
    274c:	e3a00001 	mov	r0, #1
    2750:	eb0008f0 	bl	4b18 <printf>
    2754:	eb0007bb 	bl	4648 <exit>
    2758:	e59f10e8 	ldr	r1, [pc, #232]	@ 2848 <subdir+0x6f4>
    275c:	e3a00001 	mov	r0, #1
    2760:	eb0008ec 	bl	4b18 <printf>
    2764:	e1a00000 	nop			@ (mov r0, r0)
    2768:	e24bd004 	sub	sp, fp, #4
    276c:	e8bd8800 	pop	{fp, pc}
    2770:	00005b3c 	.word	0x00005b3c
    2774:	00005b4c 	.word	0x00005b4c
    2778:	00005b50 	.word	0x00005b50
    277c:	00005b54 	.word	0x00005b54
    2780:	00000202 	.word	0x00000202
    2784:	00005b6c 	.word	0x00005b6c
    2788:	00005b74 	.word	0x00005b74
    278c:	00005b8c 	.word	0x00005b8c
    2790:	00005bb4 	.word	0x00005bb4
    2794:	00005bbc 	.word	0x00005bbc
    2798:	00005bd8 	.word	0x00005bd8
    279c:	00005be4 	.word	0x00005be4
    27a0:	00005bfc 	.word	0x00005bfc
    27a4:	00005c00 	.word	0x00005c00
    27a8:	00005c0c 	.word	0x00005c0c
    27ac:	00006a3c 	.word	0x00006a3c
    27b0:	00005c28 	.word	0x00005c28
    27b4:	00005c44 	.word	0x00005c44
    27b8:	00005c50 	.word	0x00005c50
    27bc:	00005c74 	.word	0x00005c74
    27c0:	00005c8c 	.word	0x00005c8c
    27c4:	00005cb0 	.word	0x00005cb0
    27c8:	00005cc4 	.word	0x00005cc4
    27cc:	00005cd0 	.word	0x00005cd0
    27d0:	00005cec 	.word	0x00005cec
    27d4:	00005cfc 	.word	0x00005cfc
    27d8:	00005d04 	.word	0x00005d04
    27dc:	00005d18 	.word	0x00005d18
    27e0:	00005d30 	.word	0x00005d30
    27e4:	00005d4c 	.word	0x00005d4c
    27e8:	00005d74 	.word	0x00005d74
    27ec:	00005d80 	.word	0x00005d80
    27f0:	00005d9c 	.word	0x00005d9c
    27f4:	00005da8 	.word	0x00005da8
    27f8:	00005dc4 	.word	0x00005dc4
    27fc:	00005ddc 	.word	0x00005ddc
    2800:	00005df8 	.word	0x00005df8
    2804:	00005e14 	.word	0x00005e14
    2808:	00005e20 	.word	0x00005e20
    280c:	00005e44 	.word	0x00005e44
    2810:	00005e68 	.word	0x00005e68
    2814:	00005e8c 	.word	0x00005e8c
    2818:	00005ea8 	.word	0x00005ea8
    281c:	00005ec4 	.word	0x00005ec4
    2820:	00005ee4 	.word	0x00005ee4
    2824:	00005f00 	.word	0x00005f00
    2828:	00005f1c 	.word	0x00005f1c
    282c:	00005f34 	.word	0x00005f34
    2830:	00005f3c 	.word	0x00005f3c
    2834:	00005f54 	.word	0x00005f54
    2838:	00005f6c 	.word	0x00005f6c
    283c:	00005f8c 	.word	0x00005f8c
    2840:	00005f94 	.word	0x00005f94
    2844:	00005fac 	.word	0x00005fac
    2848:	00005fc0 	.word	0x00005fc0

0000284c <bigwrite>:
    284c:	e92d4800 	push	{fp, lr}
    2850:	e28db004 	add	fp, sp, #4
    2854:	e24dd010 	sub	sp, sp, #16
    2858:	e59f10e8 	ldr	r1, [pc, #232]	@ 2948 <bigwrite+0xfc>
    285c:	e3a00001 	mov	r0, #1
    2860:	eb0008ac 	bl	4b18 <printf>
    2864:	e59f00e0 	ldr	r0, [pc, #224]	@ 294c <bigwrite+0x100>
    2868:	eb0007d0 	bl	47b0 <unlink>
    286c:	e59f30dc 	ldr	r3, [pc, #220]	@ 2950 <bigwrite+0x104>
    2870:	e50b3008 	str	r3, [fp, #-8]
    2874:	ea00002a 	b	2924 <bigwrite+0xd8>
    2878:	e59f10d4 	ldr	r1, [pc, #212]	@ 2954 <bigwrite+0x108>
    287c:	e59f00c8 	ldr	r0, [pc, #200]	@ 294c <bigwrite+0x100>
    2880:	eb0007b8 	bl	4768 <open>
    2884:	e50b0010 	str	r0, [fp, #-16]
    2888:	e51b3010 	ldr	r3, [fp, #-16]
    288c:	e3530000 	cmp	r3, #0
    2890:	aa000003 	bge	28a4 <bigwrite+0x58>
    2894:	e59f10bc 	ldr	r1, [pc, #188]	@ 2958 <bigwrite+0x10c>
    2898:	e3a00001 	mov	r0, #1
    289c:	eb00089d 	bl	4b18 <printf>
    28a0:	eb000768 	bl	4648 <exit>
    28a4:	e3a03000 	mov	r3, #0
    28a8:	e50b300c 	str	r3, [fp, #-12]
    28ac:	ea000011 	b	28f8 <bigwrite+0xac>
    28b0:	e51b2008 	ldr	r2, [fp, #-8]
    28b4:	e59f10a0 	ldr	r1, [pc, #160]	@ 295c <bigwrite+0x110>
    28b8:	e51b0010 	ldr	r0, [fp, #-16]
    28bc:	eb000785 	bl	46d8 <write>
    28c0:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
    28c4:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
    28c8:	e51b3008 	ldr	r3, [fp, #-8]
    28cc:	e1520003 	cmp	r2, r3
    28d0:	0a000005 	beq	28ec <bigwrite+0xa0>
    28d4:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    28d8:	e51b2008 	ldr	r2, [fp, #-8]
    28dc:	e59f107c 	ldr	r1, [pc, #124]	@ 2960 <bigwrite+0x114>
    28e0:	e3a00001 	mov	r0, #1
    28e4:	eb00088b 	bl	4b18 <printf>
    28e8:	eb000756 	bl	4648 <exit>
    28ec:	e51b300c 	ldr	r3, [fp, #-12]
    28f0:	e2833001 	add	r3, r3, #1
    28f4:	e50b300c 	str	r3, [fp, #-12]
    28f8:	e51b300c 	ldr	r3, [fp, #-12]
    28fc:	e3530001 	cmp	r3, #1
    2900:	daffffea 	ble	28b0 <bigwrite+0x64>
    2904:	e51b0010 	ldr	r0, [fp, #-16]
    2908:	eb00077b 	bl	46fc <close>
    290c:	e59f0038 	ldr	r0, [pc, #56]	@ 294c <bigwrite+0x100>
    2910:	eb0007a6 	bl	47b0 <unlink>
    2914:	e51b3008 	ldr	r3, [fp, #-8]
    2918:	e2833f75 	add	r3, r3, #468	@ 0x1d4
    291c:	e2833003 	add	r3, r3, #3
    2920:	e50b3008 	str	r3, [fp, #-8]
    2924:	e51b3008 	ldr	r3, [fp, #-8]
    2928:	e3530b06 	cmp	r3, #6144	@ 0x1800
    292c:	baffffd1 	blt	2878 <bigwrite+0x2c>
    2930:	e59f102c 	ldr	r1, [pc, #44]	@ 2964 <bigwrite+0x118>
    2934:	e3a00001 	mov	r0, #1
    2938:	eb000876 	bl	4b18 <printf>
    293c:	e1a00000 	nop			@ (mov r0, r0)
    2940:	e24bd004 	sub	sp, fp, #4
    2944:	e8bd8800 	pop	{fp, pc}
    2948:	00005fcc 	.word	0x00005fcc
    294c:	00005fdc 	.word	0x00005fdc
    2950:	000001f3 	.word	0x000001f3
    2954:	00000202 	.word	0x00000202
    2958:	00005fe8 	.word	0x00005fe8
    295c:	00006a3c 	.word	0x00006a3c
    2960:	00006000 	.word	0x00006000
    2964:	00006014 	.word	0x00006014

00002968 <bigfile>:
    2968:	e92d4800 	push	{fp, lr}
    296c:	e28db004 	add	fp, sp, #4
    2970:	e24dd010 	sub	sp, sp, #16
    2974:	e59f11f8 	ldr	r1, [pc, #504]	@ 2b74 <bigfile+0x20c>
    2978:	e3a00001 	mov	r0, #1
    297c:	eb000865 	bl	4b18 <printf>
    2980:	e59f01f0 	ldr	r0, [pc, #496]	@ 2b78 <bigfile+0x210>
    2984:	eb000789 	bl	47b0 <unlink>
    2988:	e59f11ec 	ldr	r1, [pc, #492]	@ 2b7c <bigfile+0x214>
    298c:	e59f01e4 	ldr	r0, [pc, #484]	@ 2b78 <bigfile+0x210>
    2990:	eb000774 	bl	4768 <open>
    2994:	e50b0010 	str	r0, [fp, #-16]
    2998:	e51b3010 	ldr	r3, [fp, #-16]
    299c:	e3530000 	cmp	r3, #0
    29a0:	aa000003 	bge	29b4 <bigfile+0x4c>
    29a4:	e59f11d4 	ldr	r1, [pc, #468]	@ 2b80 <bigfile+0x218>
    29a8:	e3a00001 	mov	r0, #1
    29ac:	eb000859 	bl	4b18 <printf>
    29b0:	eb000724 	bl	4648 <exit>
    29b4:	e3a03000 	mov	r3, #0
    29b8:	e50b3008 	str	r3, [fp, #-8]
    29bc:	ea000011 	b	2a08 <bigfile+0xa0>
    29c0:	e3a02f96 	mov	r2, #600	@ 0x258
    29c4:	e51b1008 	ldr	r1, [fp, #-8]
    29c8:	e59f01b4 	ldr	r0, [pc, #436]	@ 2b84 <bigfile+0x21c>
    29cc:	eb0005ff 	bl	41d0 <memset>
    29d0:	e3a02f96 	mov	r2, #600	@ 0x258
    29d4:	e59f11a8 	ldr	r1, [pc, #424]	@ 2b84 <bigfile+0x21c>
    29d8:	e51b0010 	ldr	r0, [fp, #-16]
    29dc:	eb00073d 	bl	46d8 <write>
    29e0:	e1a03000 	mov	r3, r0
    29e4:	e3530f96 	cmp	r3, #600	@ 0x258
    29e8:	0a000003 	beq	29fc <bigfile+0x94>
    29ec:	e59f1194 	ldr	r1, [pc, #404]	@ 2b88 <bigfile+0x220>
    29f0:	e3a00001 	mov	r0, #1
    29f4:	eb000847 	bl	4b18 <printf>
    29f8:	eb000712 	bl	4648 <exit>
    29fc:	e51b3008 	ldr	r3, [fp, #-8]
    2a00:	e2833001 	add	r3, r3, #1
    2a04:	e50b3008 	str	r3, [fp, #-8]
    2a08:	e51b3008 	ldr	r3, [fp, #-8]
    2a0c:	e3530013 	cmp	r3, #19
    2a10:	daffffea 	ble	29c0 <bigfile+0x58>
    2a14:	e51b0010 	ldr	r0, [fp, #-16]
    2a18:	eb000737 	bl	46fc <close>
    2a1c:	e3a01000 	mov	r1, #0
    2a20:	e59f0150 	ldr	r0, [pc, #336]	@ 2b78 <bigfile+0x210>
    2a24:	eb00074f 	bl	4768 <open>
    2a28:	e50b0010 	str	r0, [fp, #-16]
    2a2c:	e51b3010 	ldr	r3, [fp, #-16]
    2a30:	e3530000 	cmp	r3, #0
    2a34:	aa000003 	bge	2a48 <bigfile+0xe0>
    2a38:	e59f114c 	ldr	r1, [pc, #332]	@ 2b8c <bigfile+0x224>
    2a3c:	e3a00001 	mov	r0, #1
    2a40:	eb000834 	bl	4b18 <printf>
    2a44:	eb0006ff 	bl	4648 <exit>
    2a48:	e3a03000 	mov	r3, #0
    2a4c:	e50b300c 	str	r3, [fp, #-12]
    2a50:	e3a03000 	mov	r3, #0
    2a54:	e50b3008 	str	r3, [fp, #-8]
    2a58:	e3a02f4b 	mov	r2, #300	@ 0x12c
    2a5c:	e59f1120 	ldr	r1, [pc, #288]	@ 2b84 <bigfile+0x21c>
    2a60:	e51b0010 	ldr	r0, [fp, #-16]
    2a64:	eb000712 	bl	46b4 <read>
    2a68:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
    2a6c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    2a70:	e3530000 	cmp	r3, #0
    2a74:	aa000003 	bge	2a88 <bigfile+0x120>
    2a78:	e59f1110 	ldr	r1, [pc, #272]	@ 2b90 <bigfile+0x228>
    2a7c:	e3a00001 	mov	r0, #1
    2a80:	eb000824 	bl	4b18 <printf>
    2a84:	eb0006ef 	bl	4648 <exit>
    2a88:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    2a8c:	e3530000 	cmp	r3, #0
    2a90:	0a000024 	beq	2b28 <bigfile+0x1c0>
    2a94:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    2a98:	e3530f4b 	cmp	r3, #300	@ 0x12c
    2a9c:	0a000003 	beq	2ab0 <bigfile+0x148>
    2aa0:	e59f10ec 	ldr	r1, [pc, #236]	@ 2b94 <bigfile+0x22c>
    2aa4:	e3a00001 	mov	r0, #1
    2aa8:	eb00081a 	bl	4b18 <printf>
    2aac:	eb0006e5 	bl	4648 <exit>
    2ab0:	e59f30cc 	ldr	r3, [pc, #204]	@ 2b84 <bigfile+0x21c>
    2ab4:	e5d33000 	ldrb	r3, [r3]
    2ab8:	e1a01003 	mov	r1, r3
    2abc:	e51b3008 	ldr	r3, [fp, #-8]
    2ac0:	e1a02fa3 	lsr	r2, r3, #31
    2ac4:	e0823003 	add	r3, r2, r3
    2ac8:	e1a030c3 	asr	r3, r3, #1
    2acc:	e1510003 	cmp	r1, r3
    2ad0:	1a000008 	bne	2af8 <bigfile+0x190>
    2ad4:	e59f30a8 	ldr	r3, [pc, #168]	@ 2b84 <bigfile+0x21c>
    2ad8:	e5d3312b 	ldrb	r3, [r3, #299]	@ 0x12b
    2adc:	e1a01003 	mov	r1, r3
    2ae0:	e51b3008 	ldr	r3, [fp, #-8]
    2ae4:	e1a02fa3 	lsr	r2, r3, #31
    2ae8:	e0823003 	add	r3, r2, r3
    2aec:	e1a030c3 	asr	r3, r3, #1
    2af0:	e1510003 	cmp	r1, r3
    2af4:	0a000003 	beq	2b08 <bigfile+0x1a0>
    2af8:	e59f1098 	ldr	r1, [pc, #152]	@ 2b98 <bigfile+0x230>
    2afc:	e3a00001 	mov	r0, #1
    2b00:	eb000804 	bl	4b18 <printf>
    2b04:	eb0006cf 	bl	4648 <exit>
    2b08:	e51b200c 	ldr	r2, [fp, #-12]
    2b0c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    2b10:	e0823003 	add	r3, r2, r3
    2b14:	e50b300c 	str	r3, [fp, #-12]
    2b18:	e51b3008 	ldr	r3, [fp, #-8]
    2b1c:	e2833001 	add	r3, r3, #1
    2b20:	e50b3008 	str	r3, [fp, #-8]
    2b24:	eaffffcb 	b	2a58 <bigfile+0xf0>
    2b28:	e1a00000 	nop			@ (mov r0, r0)
    2b2c:	e51b0010 	ldr	r0, [fp, #-16]
    2b30:	eb0006f1 	bl	46fc <close>
    2b34:	e51b300c 	ldr	r3, [fp, #-12]
    2b38:	e59f205c 	ldr	r2, [pc, #92]	@ 2b9c <bigfile+0x234>
    2b3c:	e1530002 	cmp	r3, r2
    2b40:	0a000003 	beq	2b54 <bigfile+0x1ec>
    2b44:	e59f1054 	ldr	r1, [pc, #84]	@ 2ba0 <bigfile+0x238>
    2b48:	e3a00001 	mov	r0, #1
    2b4c:	eb0007f1 	bl	4b18 <printf>
    2b50:	eb0006bc 	bl	4648 <exit>
    2b54:	e59f001c 	ldr	r0, [pc, #28]	@ 2b78 <bigfile+0x210>
    2b58:	eb000714 	bl	47b0 <unlink>
    2b5c:	e59f1040 	ldr	r1, [pc, #64]	@ 2ba4 <bigfile+0x23c>
    2b60:	e3a00001 	mov	r0, #1
    2b64:	eb0007eb 	bl	4b18 <printf>
    2b68:	e1a00000 	nop			@ (mov r0, r0)
    2b6c:	e24bd004 	sub	sp, fp, #4
    2b70:	e8bd8800 	pop	{fp, pc}
    2b74:	00006024 	.word	0x00006024
    2b78:	00006034 	.word	0x00006034
    2b7c:	00000202 	.word	0x00000202
    2b80:	0000603c 	.word	0x0000603c
    2b84:	00006a3c 	.word	0x00006a3c
    2b88:	00006054 	.word	0x00006054
    2b8c:	0000606c 	.word	0x0000606c
    2b90:	00006084 	.word	0x00006084
    2b94:	0000609c 	.word	0x0000609c
    2b98:	000060b0 	.word	0x000060b0
    2b9c:	00002ee0 	.word	0x00002ee0
    2ba0:	000060cc 	.word	0x000060cc
    2ba4:	000060e8 	.word	0x000060e8

00002ba8 <fourteen>:
    2ba8:	e92d4800 	push	{fp, lr}
    2bac:	e28db004 	add	fp, sp, #4
    2bb0:	e24dd008 	sub	sp, sp, #8
    2bb4:	e59f1114 	ldr	r1, [pc, #276]	@ 2cd0 <fourteen+0x128>
    2bb8:	e3a00001 	mov	r0, #1
    2bbc:	eb0007d5 	bl	4b18 <printf>
    2bc0:	e59f010c 	ldr	r0, [pc, #268]	@ 2cd4 <fourteen+0x12c>
    2bc4:	eb000714 	bl	481c <mkdir>
    2bc8:	e1a03000 	mov	r3, r0
    2bcc:	e3530000 	cmp	r3, #0
    2bd0:	0a000003 	beq	2be4 <fourteen+0x3c>
    2bd4:	e59f10fc 	ldr	r1, [pc, #252]	@ 2cd8 <fourteen+0x130>
    2bd8:	e3a00001 	mov	r0, #1
    2bdc:	eb0007cd 	bl	4b18 <printf>
    2be0:	eb000698 	bl	4648 <exit>
    2be4:	e59f00f0 	ldr	r0, [pc, #240]	@ 2cdc <fourteen+0x134>
    2be8:	eb00070b 	bl	481c <mkdir>
    2bec:	e1a03000 	mov	r3, r0
    2bf0:	e3530000 	cmp	r3, #0
    2bf4:	0a000003 	beq	2c08 <fourteen+0x60>
    2bf8:	e59f10e0 	ldr	r1, [pc, #224]	@ 2ce0 <fourteen+0x138>
    2bfc:	e3a00001 	mov	r0, #1
    2c00:	eb0007c4 	bl	4b18 <printf>
    2c04:	eb00068f 	bl	4648 <exit>
    2c08:	e3a01c02 	mov	r1, #512	@ 0x200
    2c0c:	e59f00d0 	ldr	r0, [pc, #208]	@ 2ce4 <fourteen+0x13c>
    2c10:	eb0006d4 	bl	4768 <open>
    2c14:	e50b0008 	str	r0, [fp, #-8]
    2c18:	e51b3008 	ldr	r3, [fp, #-8]
    2c1c:	e3530000 	cmp	r3, #0
    2c20:	aa000003 	bge	2c34 <fourteen+0x8c>
    2c24:	e59f10bc 	ldr	r1, [pc, #188]	@ 2ce8 <fourteen+0x140>
    2c28:	e3a00001 	mov	r0, #1
    2c2c:	eb0007b9 	bl	4b18 <printf>
    2c30:	eb000684 	bl	4648 <exit>
    2c34:	e51b0008 	ldr	r0, [fp, #-8]
    2c38:	eb0006af 	bl	46fc <close>
    2c3c:	e3a01000 	mov	r1, #0
    2c40:	e59f00a4 	ldr	r0, [pc, #164]	@ 2cec <fourteen+0x144>
    2c44:	eb0006c7 	bl	4768 <open>
    2c48:	e50b0008 	str	r0, [fp, #-8]
    2c4c:	e51b3008 	ldr	r3, [fp, #-8]
    2c50:	e3530000 	cmp	r3, #0
    2c54:	aa000003 	bge	2c68 <fourteen+0xc0>
    2c58:	e59f1090 	ldr	r1, [pc, #144]	@ 2cf0 <fourteen+0x148>
    2c5c:	e3a00001 	mov	r0, #1
    2c60:	eb0007ac 	bl	4b18 <printf>
    2c64:	eb000677 	bl	4648 <exit>
    2c68:	e51b0008 	ldr	r0, [fp, #-8]
    2c6c:	eb0006a2 	bl	46fc <close>
    2c70:	e59f007c 	ldr	r0, [pc, #124]	@ 2cf4 <fourteen+0x14c>
    2c74:	eb0006e8 	bl	481c <mkdir>
    2c78:	e1a03000 	mov	r3, r0
    2c7c:	e3530000 	cmp	r3, #0
    2c80:	1a000003 	bne	2c94 <fourteen+0xec>
    2c84:	e59f106c 	ldr	r1, [pc, #108]	@ 2cf8 <fourteen+0x150>
    2c88:	e3a00001 	mov	r0, #1
    2c8c:	eb0007a1 	bl	4b18 <printf>
    2c90:	eb00066c 	bl	4648 <exit>
    2c94:	e59f0060 	ldr	r0, [pc, #96]	@ 2cfc <fourteen+0x154>
    2c98:	eb0006df 	bl	481c <mkdir>
    2c9c:	e1a03000 	mov	r3, r0
    2ca0:	e3530000 	cmp	r3, #0
    2ca4:	1a000003 	bne	2cb8 <fourteen+0x110>
    2ca8:	e59f1050 	ldr	r1, [pc, #80]	@ 2d00 <fourteen+0x158>
    2cac:	e3a00001 	mov	r0, #1
    2cb0:	eb000798 	bl	4b18 <printf>
    2cb4:	eb000663 	bl	4648 <exit>
    2cb8:	e59f1044 	ldr	r1, [pc, #68]	@ 2d04 <fourteen+0x15c>
    2cbc:	e3a00001 	mov	r0, #1
    2cc0:	eb000794 	bl	4b18 <printf>
    2cc4:	e1a00000 	nop			@ (mov r0, r0)
    2cc8:	e24bd004 	sub	sp, fp, #4
    2ccc:	e8bd8800 	pop	{fp, pc}
    2cd0:	000060fc 	.word	0x000060fc
    2cd4:	0000610c 	.word	0x0000610c
    2cd8:	0000611c 	.word	0x0000611c
    2cdc:	0000613c 	.word	0x0000613c
    2ce0:	0000615c 	.word	0x0000615c
    2ce4:	0000618c 	.word	0x0000618c
    2ce8:	000061bc 	.word	0x000061bc
    2cec:	000061fc 	.word	0x000061fc
    2cf0:	0000622c 	.word	0x0000622c
    2cf4:	00006268 	.word	0x00006268
    2cf8:	00006288 	.word	0x00006288
    2cfc:	000062b8 	.word	0x000062b8
    2d00:	000062d8 	.word	0x000062d8
    2d04:	0000630c 	.word	0x0000630c

00002d08 <rmdot>:
    2d08:	e92d4800 	push	{fp, lr}
    2d0c:	e28db004 	add	fp, sp, #4
    2d10:	e59f1138 	ldr	r1, [pc, #312]	@ 2e50 <rmdot+0x148>
    2d14:	e3a00001 	mov	r0, #1
    2d18:	eb00077e 	bl	4b18 <printf>
    2d1c:	e59f0130 	ldr	r0, [pc, #304]	@ 2e54 <rmdot+0x14c>
    2d20:	eb0006bd 	bl	481c <mkdir>
    2d24:	e1a03000 	mov	r3, r0
    2d28:	e3530000 	cmp	r3, #0
    2d2c:	0a000003 	beq	2d40 <rmdot+0x38>
    2d30:	e59f1120 	ldr	r1, [pc, #288]	@ 2e58 <rmdot+0x150>
    2d34:	e3a00001 	mov	r0, #1
    2d38:	eb000776 	bl	4b18 <printf>
    2d3c:	eb000641 	bl	4648 <exit>
    2d40:	e59f010c 	ldr	r0, [pc, #268]	@ 2e54 <rmdot+0x14c>
    2d44:	eb0006bd 	bl	4840 <chdir>
    2d48:	e1a03000 	mov	r3, r0
    2d4c:	e3530000 	cmp	r3, #0
    2d50:	0a000003 	beq	2d64 <rmdot+0x5c>
    2d54:	e59f1100 	ldr	r1, [pc, #256]	@ 2e5c <rmdot+0x154>
    2d58:	e3a00001 	mov	r0, #1
    2d5c:	eb00076d 	bl	4b18 <printf>
    2d60:	eb000638 	bl	4648 <exit>
    2d64:	e59f00f4 	ldr	r0, [pc, #244]	@ 2e60 <rmdot+0x158>
    2d68:	eb000690 	bl	47b0 <unlink>
    2d6c:	e1a03000 	mov	r3, r0
    2d70:	e3530000 	cmp	r3, #0
    2d74:	1a000003 	bne	2d88 <rmdot+0x80>
    2d78:	e59f10e4 	ldr	r1, [pc, #228]	@ 2e64 <rmdot+0x15c>
    2d7c:	e3a00001 	mov	r0, #1
    2d80:	eb000764 	bl	4b18 <printf>
    2d84:	eb00062f 	bl	4648 <exit>
    2d88:	e59f00d8 	ldr	r0, [pc, #216]	@ 2e68 <rmdot+0x160>
    2d8c:	eb000687 	bl	47b0 <unlink>
    2d90:	e1a03000 	mov	r3, r0
    2d94:	e3530000 	cmp	r3, #0
    2d98:	1a000003 	bne	2dac <rmdot+0xa4>
    2d9c:	e59f10c8 	ldr	r1, [pc, #200]	@ 2e6c <rmdot+0x164>
    2da0:	e3a00001 	mov	r0, #1
    2da4:	eb00075b 	bl	4b18 <printf>
    2da8:	eb000626 	bl	4648 <exit>
    2dac:	e59f00bc 	ldr	r0, [pc, #188]	@ 2e70 <rmdot+0x168>
    2db0:	eb0006a2 	bl	4840 <chdir>
    2db4:	e1a03000 	mov	r3, r0
    2db8:	e3530000 	cmp	r3, #0
    2dbc:	0a000003 	beq	2dd0 <rmdot+0xc8>
    2dc0:	e59f10ac 	ldr	r1, [pc, #172]	@ 2e74 <rmdot+0x16c>
    2dc4:	e3a00001 	mov	r0, #1
    2dc8:	eb000752 	bl	4b18 <printf>
    2dcc:	eb00061d 	bl	4648 <exit>
    2dd0:	e59f00a0 	ldr	r0, [pc, #160]	@ 2e78 <rmdot+0x170>
    2dd4:	eb000675 	bl	47b0 <unlink>
    2dd8:	e1a03000 	mov	r3, r0
    2ddc:	e3530000 	cmp	r3, #0
    2de0:	1a000003 	bne	2df4 <rmdot+0xec>
    2de4:	e59f1090 	ldr	r1, [pc, #144]	@ 2e7c <rmdot+0x174>
    2de8:	e3a00001 	mov	r0, #1
    2dec:	eb000749 	bl	4b18 <printf>
    2df0:	eb000614 	bl	4648 <exit>
    2df4:	e59f0084 	ldr	r0, [pc, #132]	@ 2e80 <rmdot+0x178>
    2df8:	eb00066c 	bl	47b0 <unlink>
    2dfc:	e1a03000 	mov	r3, r0
    2e00:	e3530000 	cmp	r3, #0
    2e04:	1a000003 	bne	2e18 <rmdot+0x110>
    2e08:	e59f1074 	ldr	r1, [pc, #116]	@ 2e84 <rmdot+0x17c>
    2e0c:	e3a00001 	mov	r0, #1
    2e10:	eb000740 	bl	4b18 <printf>
    2e14:	eb00060b 	bl	4648 <exit>
    2e18:	e59f0034 	ldr	r0, [pc, #52]	@ 2e54 <rmdot+0x14c>
    2e1c:	eb000663 	bl	47b0 <unlink>
    2e20:	e1a03000 	mov	r3, r0
    2e24:	e3530000 	cmp	r3, #0
    2e28:	0a000003 	beq	2e3c <rmdot+0x134>
    2e2c:	e59f1054 	ldr	r1, [pc, #84]	@ 2e88 <rmdot+0x180>
    2e30:	e3a00001 	mov	r0, #1
    2e34:	eb000737 	bl	4b18 <printf>
    2e38:	eb000602 	bl	4648 <exit>
    2e3c:	e59f1048 	ldr	r1, [pc, #72]	@ 2e8c <rmdot+0x184>
    2e40:	e3a00001 	mov	r0, #1
    2e44:	eb000733 	bl	4b18 <printf>
    2e48:	e1a00000 	nop			@ (mov r0, r0)
    2e4c:	e8bd8800 	pop	{fp, pc}
    2e50:	0000631c 	.word	0x0000631c
    2e54:	00006328 	.word	0x00006328
    2e58:	00006330 	.word	0x00006330
    2e5c:	00006344 	.word	0x00006344
    2e60:	000059d0 	.word	0x000059d0
    2e64:	00006358 	.word	0x00006358
    2e68:	00005500 	.word	0x00005500
    2e6c:	00006368 	.word	0x00006368
    2e70:	00006378 	.word	0x00006378
    2e74:	0000637c 	.word	0x0000637c
    2e78:	0000638c 	.word	0x0000638c
    2e7c:	00006394 	.word	0x00006394
    2e80:	000063ac 	.word	0x000063ac
    2e84:	000063b4 	.word	0x000063b4
    2e88:	000063cc 	.word	0x000063cc
    2e8c:	000063e4 	.word	0x000063e4

00002e90 <dirfile>:
    2e90:	e92d4800 	push	{fp, lr}
    2e94:	e28db004 	add	fp, sp, #4
    2e98:	e24dd008 	sub	sp, sp, #8
    2e9c:	e59f11d0 	ldr	r1, [pc, #464]	@ 3074 <dirfile+0x1e4>
    2ea0:	e3a00001 	mov	r0, #1
    2ea4:	eb00071b 	bl	4b18 <printf>
    2ea8:	e3a01c02 	mov	r1, #512	@ 0x200
    2eac:	e59f01c4 	ldr	r0, [pc, #452]	@ 3078 <dirfile+0x1e8>
    2eb0:	eb00062c 	bl	4768 <open>
    2eb4:	e50b0008 	str	r0, [fp, #-8]
    2eb8:	e51b3008 	ldr	r3, [fp, #-8]
    2ebc:	e3530000 	cmp	r3, #0
    2ec0:	aa000003 	bge	2ed4 <dirfile+0x44>
    2ec4:	e59f11b0 	ldr	r1, [pc, #432]	@ 307c <dirfile+0x1ec>
    2ec8:	e3a00001 	mov	r0, #1
    2ecc:	eb000711 	bl	4b18 <printf>
    2ed0:	eb0005dc 	bl	4648 <exit>
    2ed4:	e51b0008 	ldr	r0, [fp, #-8]
    2ed8:	eb000607 	bl	46fc <close>
    2edc:	e59f0194 	ldr	r0, [pc, #404]	@ 3078 <dirfile+0x1e8>
    2ee0:	eb000656 	bl	4840 <chdir>
    2ee4:	e1a03000 	mov	r3, r0
    2ee8:	e3530000 	cmp	r3, #0
    2eec:	1a000003 	bne	2f00 <dirfile+0x70>
    2ef0:	e59f1188 	ldr	r1, [pc, #392]	@ 3080 <dirfile+0x1f0>
    2ef4:	e3a00001 	mov	r0, #1
    2ef8:	eb000706 	bl	4b18 <printf>
    2efc:	eb0005d1 	bl	4648 <exit>
    2f00:	e3a01000 	mov	r1, #0
    2f04:	e59f0178 	ldr	r0, [pc, #376]	@ 3084 <dirfile+0x1f4>
    2f08:	eb000616 	bl	4768 <open>
    2f0c:	e50b0008 	str	r0, [fp, #-8]
    2f10:	e51b3008 	ldr	r3, [fp, #-8]
    2f14:	e3530000 	cmp	r3, #0
    2f18:	ba000003 	blt	2f2c <dirfile+0x9c>
    2f1c:	e59f1164 	ldr	r1, [pc, #356]	@ 3088 <dirfile+0x1f8>
    2f20:	e3a00001 	mov	r0, #1
    2f24:	eb0006fb 	bl	4b18 <printf>
    2f28:	eb0005c6 	bl	4648 <exit>
    2f2c:	e3a01c02 	mov	r1, #512	@ 0x200
    2f30:	e59f014c 	ldr	r0, [pc, #332]	@ 3084 <dirfile+0x1f4>
    2f34:	eb00060b 	bl	4768 <open>
    2f38:	e50b0008 	str	r0, [fp, #-8]
    2f3c:	e51b3008 	ldr	r3, [fp, #-8]
    2f40:	e3530000 	cmp	r3, #0
    2f44:	ba000003 	blt	2f58 <dirfile+0xc8>
    2f48:	e59f1138 	ldr	r1, [pc, #312]	@ 3088 <dirfile+0x1f8>
    2f4c:	e3a00001 	mov	r0, #1
    2f50:	eb0006f0 	bl	4b18 <printf>
    2f54:	eb0005bb 	bl	4648 <exit>
    2f58:	e59f0124 	ldr	r0, [pc, #292]	@ 3084 <dirfile+0x1f4>
    2f5c:	eb00062e 	bl	481c <mkdir>
    2f60:	e1a03000 	mov	r3, r0
    2f64:	e3530000 	cmp	r3, #0
    2f68:	1a000003 	bne	2f7c <dirfile+0xec>
    2f6c:	e59f1118 	ldr	r1, [pc, #280]	@ 308c <dirfile+0x1fc>
    2f70:	e3a00001 	mov	r0, #1
    2f74:	eb0006e7 	bl	4b18 <printf>
    2f78:	eb0005b2 	bl	4648 <exit>
    2f7c:	e59f0100 	ldr	r0, [pc, #256]	@ 3084 <dirfile+0x1f4>
    2f80:	eb00060a 	bl	47b0 <unlink>
    2f84:	e1a03000 	mov	r3, r0
    2f88:	e3530000 	cmp	r3, #0
    2f8c:	1a000003 	bne	2fa0 <dirfile+0x110>
    2f90:	e59f10f8 	ldr	r1, [pc, #248]	@ 3090 <dirfile+0x200>
    2f94:	e3a00001 	mov	r0, #1
    2f98:	eb0006de 	bl	4b18 <printf>
    2f9c:	eb0005a9 	bl	4648 <exit>
    2fa0:	e59f10dc 	ldr	r1, [pc, #220]	@ 3084 <dirfile+0x1f4>
    2fa4:	e59f00e8 	ldr	r0, [pc, #232]	@ 3094 <dirfile+0x204>
    2fa8:	eb000612 	bl	47f8 <link>
    2fac:	e1a03000 	mov	r3, r0
    2fb0:	e3530000 	cmp	r3, #0
    2fb4:	1a000003 	bne	2fc8 <dirfile+0x138>
    2fb8:	e59f10d8 	ldr	r1, [pc, #216]	@ 3098 <dirfile+0x208>
    2fbc:	e3a00001 	mov	r0, #1
    2fc0:	eb0006d4 	bl	4b18 <printf>
    2fc4:	eb00059f 	bl	4648 <exit>
    2fc8:	e59f00a8 	ldr	r0, [pc, #168]	@ 3078 <dirfile+0x1e8>
    2fcc:	eb0005f7 	bl	47b0 <unlink>
    2fd0:	e1a03000 	mov	r3, r0
    2fd4:	e3530000 	cmp	r3, #0
    2fd8:	0a000003 	beq	2fec <dirfile+0x15c>
    2fdc:	e59f10b8 	ldr	r1, [pc, #184]	@ 309c <dirfile+0x20c>
    2fe0:	e3a00001 	mov	r0, #1
    2fe4:	eb0006cb 	bl	4b18 <printf>
    2fe8:	eb000596 	bl	4648 <exit>
    2fec:	e3a01002 	mov	r1, #2
    2ff0:	e59f00a8 	ldr	r0, [pc, #168]	@ 30a0 <dirfile+0x210>
    2ff4:	eb0005db 	bl	4768 <open>
    2ff8:	e50b0008 	str	r0, [fp, #-8]
    2ffc:	e51b3008 	ldr	r3, [fp, #-8]
    3000:	e3530000 	cmp	r3, #0
    3004:	ba000003 	blt	3018 <dirfile+0x188>
    3008:	e59f1094 	ldr	r1, [pc, #148]	@ 30a4 <dirfile+0x214>
    300c:	e3a00001 	mov	r0, #1
    3010:	eb0006c0 	bl	4b18 <printf>
    3014:	eb00058b 	bl	4648 <exit>
    3018:	e3a01000 	mov	r1, #0
    301c:	e59f007c 	ldr	r0, [pc, #124]	@ 30a0 <dirfile+0x210>
    3020:	eb0005d0 	bl	4768 <open>
    3024:	e50b0008 	str	r0, [fp, #-8]
    3028:	e3a02001 	mov	r2, #1
    302c:	e59f1074 	ldr	r1, [pc, #116]	@ 30a8 <dirfile+0x218>
    3030:	e51b0008 	ldr	r0, [fp, #-8]
    3034:	eb0005a7 	bl	46d8 <write>
    3038:	e1a03000 	mov	r3, r0
    303c:	e3530000 	cmp	r3, #0
    3040:	da000003 	ble	3054 <dirfile+0x1c4>
    3044:	e59f1060 	ldr	r1, [pc, #96]	@ 30ac <dirfile+0x21c>
    3048:	e3a00001 	mov	r0, #1
    304c:	eb0006b1 	bl	4b18 <printf>
    3050:	eb00057c 	bl	4648 <exit>
    3054:	e51b0008 	ldr	r0, [fp, #-8]
    3058:	eb0005a7 	bl	46fc <close>
    305c:	e59f104c 	ldr	r1, [pc, #76]	@ 30b0 <dirfile+0x220>
    3060:	e3a00001 	mov	r0, #1
    3064:	eb0006ab 	bl	4b18 <printf>
    3068:	e1a00000 	nop			@ (mov r0, r0)
    306c:	e24bd004 	sub	sp, fp, #4
    3070:	e8bd8800 	pop	{fp, pc}
    3074:	000063f0 	.word	0x000063f0
    3078:	00006400 	.word	0x00006400
    307c:	00006408 	.word	0x00006408
    3080:	00006420 	.word	0x00006420
    3084:	0000643c 	.word	0x0000643c
    3088:	00006448 	.word	0x00006448
    308c:	00006468 	.word	0x00006468
    3090:	00006488 	.word	0x00006488
    3094:	000064a8 	.word	0x000064a8
    3098:	000064b0 	.word	0x000064b0
    309c:	000064d0 	.word	0x000064d0
    30a0:	000059d0 	.word	0x000059d0
    30a4:	000064e8 	.word	0x000064e8
    30a8:	000055bc 	.word	0x000055bc
    30ac:	00006508 	.word	0x00006508
    30b0:	0000651c 	.word	0x0000651c

000030b4 <iref>:
    30b4:	e92d4800 	push	{fp, lr}
    30b8:	e28db004 	add	fp, sp, #4
    30bc:	e24dd008 	sub	sp, sp, #8
    30c0:	e59f10f4 	ldr	r1, [pc, #244]	@ 31bc <iref+0x108>
    30c4:	e3a00001 	mov	r0, #1
    30c8:	eb000692 	bl	4b18 <printf>
    30cc:	e3a03000 	mov	r3, #0
    30d0:	e50b3008 	str	r3, [fp, #-8]
    30d4:	ea00002d 	b	3190 <iref+0xdc>
    30d8:	e59f00e0 	ldr	r0, [pc, #224]	@ 31c0 <iref+0x10c>
    30dc:	eb0005ce 	bl	481c <mkdir>
    30e0:	e1a03000 	mov	r3, r0
    30e4:	e3530000 	cmp	r3, #0
    30e8:	0a000003 	beq	30fc <iref+0x48>
    30ec:	e59f10d0 	ldr	r1, [pc, #208]	@ 31c4 <iref+0x110>
    30f0:	e3a00001 	mov	r0, #1
    30f4:	eb000687 	bl	4b18 <printf>
    30f8:	eb000552 	bl	4648 <exit>
    30fc:	e59f00bc 	ldr	r0, [pc, #188]	@ 31c0 <iref+0x10c>
    3100:	eb0005ce 	bl	4840 <chdir>
    3104:	e1a03000 	mov	r3, r0
    3108:	e3530000 	cmp	r3, #0
    310c:	0a000003 	beq	3120 <iref+0x6c>
    3110:	e59f10b0 	ldr	r1, [pc, #176]	@ 31c8 <iref+0x114>
    3114:	e3a00001 	mov	r0, #1
    3118:	eb00067e 	bl	4b18 <printf>
    311c:	eb000549 	bl	4648 <exit>
    3120:	e59f00a4 	ldr	r0, [pc, #164]	@ 31cc <iref+0x118>
    3124:	eb0005bc 	bl	481c <mkdir>
    3128:	e59f109c 	ldr	r1, [pc, #156]	@ 31cc <iref+0x118>
    312c:	e59f009c 	ldr	r0, [pc, #156]	@ 31d0 <iref+0x11c>
    3130:	eb0005b0 	bl	47f8 <link>
    3134:	e3a01c02 	mov	r1, #512	@ 0x200
    3138:	e59f008c 	ldr	r0, [pc, #140]	@ 31cc <iref+0x118>
    313c:	eb000589 	bl	4768 <open>
    3140:	e50b000c 	str	r0, [fp, #-12]
    3144:	e51b300c 	ldr	r3, [fp, #-12]
    3148:	e3530000 	cmp	r3, #0
    314c:	ba000001 	blt	3158 <iref+0xa4>
    3150:	e51b000c 	ldr	r0, [fp, #-12]
    3154:	eb000568 	bl	46fc <close>
    3158:	e3a01c02 	mov	r1, #512	@ 0x200
    315c:	e59f0070 	ldr	r0, [pc, #112]	@ 31d4 <iref+0x120>
    3160:	eb000580 	bl	4768 <open>
    3164:	e50b000c 	str	r0, [fp, #-12]
    3168:	e51b300c 	ldr	r3, [fp, #-12]
    316c:	e3530000 	cmp	r3, #0
    3170:	ba000001 	blt	317c <iref+0xc8>
    3174:	e51b000c 	ldr	r0, [fp, #-12]
    3178:	eb00055f 	bl	46fc <close>
    317c:	e59f0050 	ldr	r0, [pc, #80]	@ 31d4 <iref+0x120>
    3180:	eb00058a 	bl	47b0 <unlink>
    3184:	e51b3008 	ldr	r3, [fp, #-8]
    3188:	e2833001 	add	r3, r3, #1
    318c:	e50b3008 	str	r3, [fp, #-8]
    3190:	e51b3008 	ldr	r3, [fp, #-8]
    3194:	e3530032 	cmp	r3, #50	@ 0x32
    3198:	daffffce 	ble	30d8 <iref+0x24>
    319c:	e59f0034 	ldr	r0, [pc, #52]	@ 31d8 <iref+0x124>
    31a0:	eb0005a6 	bl	4840 <chdir>
    31a4:	e59f1030 	ldr	r1, [pc, #48]	@ 31dc <iref+0x128>
    31a8:	e3a00001 	mov	r0, #1
    31ac:	eb000659 	bl	4b18 <printf>
    31b0:	e1a00000 	nop			@ (mov r0, r0)
    31b4:	e24bd004 	sub	sp, fp, #4
    31b8:	e8bd8800 	pop	{fp, pc}
    31bc:	0000652c 	.word	0x0000652c
    31c0:	00006540 	.word	0x00006540
    31c4:	00006548 	.word	0x00006548
    31c8:	0000655c 	.word	0x0000655c
    31cc:	00006570 	.word	0x00006570
    31d0:	000064a8 	.word	0x000064a8
    31d4:	00006574 	.word	0x00006574
    31d8:	00006378 	.word	0x00006378
    31dc:	00006578 	.word	0x00006578

000031e0 <forktest>:
    31e0:	e92d4800 	push	{fp, lr}
    31e4:	e28db004 	add	fp, sp, #4
    31e8:	e24dd008 	sub	sp, sp, #8
    31ec:	e59f10e0 	ldr	r1, [pc, #224]	@ 32d4 <forktest+0xf4>
    31f0:	e3a00001 	mov	r0, #1
    31f4:	eb000647 	bl	4b18 <printf>
    31f8:	e3a03000 	mov	r3, #0
    31fc:	e50b3008 	str	r3, [fp, #-8]
    3200:	ea00000b 	b	3234 <forktest+0x54>
    3204:	eb000506 	bl	4624 <fork>
    3208:	e50b000c 	str	r0, [fp, #-12]
    320c:	e51b300c 	ldr	r3, [fp, #-12]
    3210:	e3530000 	cmp	r3, #0
    3214:	ba00000a 	blt	3244 <forktest+0x64>
    3218:	e51b300c 	ldr	r3, [fp, #-12]
    321c:	e3530000 	cmp	r3, #0
    3220:	1a000000 	bne	3228 <forktest+0x48>
    3224:	eb000507 	bl	4648 <exit>
    3228:	e51b3008 	ldr	r3, [fp, #-8]
    322c:	e2833001 	add	r3, r3, #1
    3230:	e50b3008 	str	r3, [fp, #-8]
    3234:	e51b3008 	ldr	r3, [fp, #-8]
    3238:	e3530ffa 	cmp	r3, #1000	@ 0x3e8
    323c:	bafffff0 	blt	3204 <forktest+0x24>
    3240:	ea000000 	b	3248 <forktest+0x68>
    3244:	e1a00000 	nop			@ (mov r0, r0)
    3248:	e51b3008 	ldr	r3, [fp, #-8]
    324c:	e3530ffa 	cmp	r3, #1000	@ 0x3e8
    3250:	1a00000e 	bne	3290 <forktest+0xb0>
    3254:	e59f107c 	ldr	r1, [pc, #124]	@ 32d8 <forktest+0xf8>
    3258:	e3a00001 	mov	r0, #1
    325c:	eb00062d 	bl	4b18 <printf>
    3260:	eb0004f8 	bl	4648 <exit>
    3264:	eb000500 	bl	466c <wait>
    3268:	e1a03000 	mov	r3, r0
    326c:	e3530000 	cmp	r3, #0
    3270:	aa000003 	bge	3284 <forktest+0xa4>
    3274:	e59f1060 	ldr	r1, [pc, #96]	@ 32dc <forktest+0xfc>
    3278:	e3a00001 	mov	r0, #1
    327c:	eb000625 	bl	4b18 <printf>
    3280:	eb0004f0 	bl	4648 <exit>
    3284:	e51b3008 	ldr	r3, [fp, #-8]
    3288:	e2433001 	sub	r3, r3, #1
    328c:	e50b3008 	str	r3, [fp, #-8]
    3290:	e51b3008 	ldr	r3, [fp, #-8]
    3294:	e3530000 	cmp	r3, #0
    3298:	cafffff1 	bgt	3264 <forktest+0x84>
    329c:	eb0004f2 	bl	466c <wait>
    32a0:	e1a03000 	mov	r3, r0
    32a4:	e3730001 	cmn	r3, #1
    32a8:	0a000003 	beq	32bc <forktest+0xdc>
    32ac:	e59f102c 	ldr	r1, [pc, #44]	@ 32e0 <forktest+0x100>
    32b0:	e3a00001 	mov	r0, #1
    32b4:	eb000617 	bl	4b18 <printf>
    32b8:	eb0004e2 	bl	4648 <exit>
    32bc:	e59f1020 	ldr	r1, [pc, #32]	@ 32e4 <forktest+0x104>
    32c0:	e3a00001 	mov	r0, #1
    32c4:	eb000613 	bl	4b18 <printf>
    32c8:	e1a00000 	nop			@ (mov r0, r0)
    32cc:	e24bd004 	sub	sp, fp, #4
    32d0:	e8bd8800 	pop	{fp, pc}
    32d4:	0000658c 	.word	0x0000658c
    32d8:	00006598 	.word	0x00006598
    32dc:	000065bc 	.word	0x000065bc
    32e0:	000065d0 	.word	0x000065d0
    32e4:	000065e4 	.word	0x000065e4

000032e8 <sbrktest>:
    32e8:	e92d4800 	push	{fp, lr}
    32ec:	e28db004 	add	fp, sp, #4
    32f0:	e24dd068 	sub	sp, sp, #104	@ 0x68
    32f4:	e59f3554 	ldr	r3, [pc, #1364]	@ 3850 <sbrktest+0x568>
    32f8:	e5933000 	ldr	r3, [r3]
    32fc:	e59f1550 	ldr	r1, [pc, #1360]	@ 3854 <sbrktest+0x56c>
    3300:	e1a00003 	mov	r0, r3
    3304:	eb000603 	bl	4b18 <printf>
    3308:	e3a00000 	mov	r0, #0
    330c:	eb000566 	bl	48ac <sbrk>
    3310:	e50b0010 	str	r0, [fp, #-16]
    3314:	e3a00000 	mov	r0, #0
    3318:	eb000563 	bl	48ac <sbrk>
    331c:	e50b0008 	str	r0, [fp, #-8]
    3320:	e3a03000 	mov	r3, #0
    3324:	e50b300c 	str	r3, [fp, #-12]
    3328:	ea000018 	b	3390 <sbrktest+0xa8>
    332c:	e3a00001 	mov	r0, #1
    3330:	eb00055d 	bl	48ac <sbrk>
    3334:	e50b002c 	str	r0, [fp, #-44]	@ 0xffffffd4
    3338:	e51b202c 	ldr	r2, [fp, #-44]	@ 0xffffffd4
    333c:	e51b3008 	ldr	r3, [fp, #-8]
    3340:	e1520003 	cmp	r2, r3
    3344:	0a000008 	beq	336c <sbrktest+0x84>
    3348:	e59f3500 	ldr	r3, [pc, #1280]	@ 3850 <sbrktest+0x568>
    334c:	e5930000 	ldr	r0, [r3]
    3350:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    3354:	e58d3000 	str	r3, [sp]
    3358:	e51b3008 	ldr	r3, [fp, #-8]
    335c:	e51b200c 	ldr	r2, [fp, #-12]
    3360:	e59f14f0 	ldr	r1, [pc, #1264]	@ 3858 <sbrktest+0x570>
    3364:	eb0005eb 	bl	4b18 <printf>
    3368:	eb0004b6 	bl	4648 <exit>
    336c:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    3370:	e3a02001 	mov	r2, #1
    3374:	e5c32000 	strb	r2, [r3]
    3378:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    337c:	e2833001 	add	r3, r3, #1
    3380:	e50b3008 	str	r3, [fp, #-8]
    3384:	e51b300c 	ldr	r3, [fp, #-12]
    3388:	e2833001 	add	r3, r3, #1
    338c:	e50b300c 	str	r3, [fp, #-12]
    3390:	e51b300c 	ldr	r3, [fp, #-12]
    3394:	e59f24c0 	ldr	r2, [pc, #1216]	@ 385c <sbrktest+0x574>
    3398:	e1530002 	cmp	r3, r2
    339c:	daffffe2 	ble	332c <sbrktest+0x44>
    33a0:	eb00049f 	bl	4624 <fork>
    33a4:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
    33a8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    33ac:	e3530000 	cmp	r3, #0
    33b0:	aa000005 	bge	33cc <sbrktest+0xe4>
    33b4:	e59f3494 	ldr	r3, [pc, #1172]	@ 3850 <sbrktest+0x568>
    33b8:	e5933000 	ldr	r3, [r3]
    33bc:	e59f149c 	ldr	r1, [pc, #1180]	@ 3860 <sbrktest+0x578>
    33c0:	e1a00003 	mov	r0, r3
    33c4:	eb0005d3 	bl	4b18 <printf>
    33c8:	eb00049e 	bl	4648 <exit>
    33cc:	e3a00001 	mov	r0, #1
    33d0:	eb000535 	bl	48ac <sbrk>
    33d4:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    33d8:	e3a00001 	mov	r0, #1
    33dc:	eb000532 	bl	48ac <sbrk>
    33e0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    33e4:	e51b3008 	ldr	r3, [fp, #-8]
    33e8:	e2833001 	add	r3, r3, #1
    33ec:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
    33f0:	e1520003 	cmp	r2, r3
    33f4:	0a000005 	beq	3410 <sbrktest+0x128>
    33f8:	e59f3450 	ldr	r3, [pc, #1104]	@ 3850 <sbrktest+0x568>
    33fc:	e5933000 	ldr	r3, [r3]
    3400:	e59f145c 	ldr	r1, [pc, #1116]	@ 3864 <sbrktest+0x57c>
    3404:	e1a00003 	mov	r0, r3
    3408:	eb0005c2 	bl	4b18 <printf>
    340c:	eb00048d 	bl	4648 <exit>
    3410:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    3414:	e3530000 	cmp	r3, #0
    3418:	1a000000 	bne	3420 <sbrktest+0x138>
    341c:	eb000489 	bl	4648 <exit>
    3420:	eb000491 	bl	466c <wait>
    3424:	e3a00000 	mov	r0, #0
    3428:	eb00051f 	bl	48ac <sbrk>
    342c:	e50b0008 	str	r0, [fp, #-8]
    3430:	e51b3008 	ldr	r3, [fp, #-8]
    3434:	e2633519 	rsb	r3, r3, #104857600	@ 0x6400000
    3438:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
    343c:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    3440:	e1a00003 	mov	r0, r3
    3444:	eb000518 	bl	48ac <sbrk>
    3448:	e50b0020 	str	r0, [fp, #-32]	@ 0xffffffe0
    344c:	e51b2020 	ldr	r2, [fp, #-32]	@ 0xffffffe0
    3450:	e51b3008 	ldr	r3, [fp, #-8]
    3454:	e1520003 	cmp	r2, r3
    3458:	0a000005 	beq	3474 <sbrktest+0x18c>
    345c:	e59f33ec 	ldr	r3, [pc, #1004]	@ 3850 <sbrktest+0x568>
    3460:	e5933000 	ldr	r3, [r3]
    3464:	e59f13fc 	ldr	r1, [pc, #1020]	@ 3868 <sbrktest+0x580>
    3468:	e1a00003 	mov	r0, r3
    346c:	eb0005a9 	bl	4b18 <printf>
    3470:	eb000474 	bl	4648 <exit>
    3474:	e59f33f0 	ldr	r3, [pc, #1008]	@ 386c <sbrktest+0x584>
    3478:	e50b3024 	str	r3, [fp, #-36]	@ 0xffffffdc
    347c:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
    3480:	e3a02063 	mov	r2, #99	@ 0x63
    3484:	e5c32000 	strb	r2, [r3]
    3488:	e3a00000 	mov	r0, #0
    348c:	eb000506 	bl	48ac <sbrk>
    3490:	e50b0008 	str	r0, [fp, #-8]
    3494:	e59f03d4 	ldr	r0, [pc, #980]	@ 3870 <sbrktest+0x588>
    3498:	eb000503 	bl	48ac <sbrk>
    349c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    34a0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    34a4:	e3730001 	cmn	r3, #1
    34a8:	1a000005 	bne	34c4 <sbrktest+0x1dc>
    34ac:	e59f339c 	ldr	r3, [pc, #924]	@ 3850 <sbrktest+0x568>
    34b0:	e5933000 	ldr	r3, [r3]
    34b4:	e59f13b8 	ldr	r1, [pc, #952]	@ 3874 <sbrktest+0x58c>
    34b8:	e1a00003 	mov	r0, r3
    34bc:	eb000595 	bl	4b18 <printf>
    34c0:	eb000460 	bl	4648 <exit>
    34c4:	e3a00000 	mov	r0, #0
    34c8:	eb0004f7 	bl	48ac <sbrk>
    34cc:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    34d0:	e51b3008 	ldr	r3, [fp, #-8]
    34d4:	e2433a01 	sub	r3, r3, #4096	@ 0x1000
    34d8:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
    34dc:	e1520003 	cmp	r2, r3
    34e0:	0a000006 	beq	3500 <sbrktest+0x218>
    34e4:	e59f3364 	ldr	r3, [pc, #868]	@ 3850 <sbrktest+0x568>
    34e8:	e5930000 	ldr	r0, [r3]
    34ec:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    34f0:	e51b2008 	ldr	r2, [fp, #-8]
    34f4:	e59f137c 	ldr	r1, [pc, #892]	@ 3878 <sbrktest+0x590>
    34f8:	eb000586 	bl	4b18 <printf>
    34fc:	eb000451 	bl	4648 <exit>
    3500:	e3a00000 	mov	r0, #0
    3504:	eb0004e8 	bl	48ac <sbrk>
    3508:	e50b0008 	str	r0, [fp, #-8]
    350c:	e3a00a01 	mov	r0, #4096	@ 0x1000
    3510:	eb0004e5 	bl	48ac <sbrk>
    3514:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    3518:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
    351c:	e51b3008 	ldr	r3, [fp, #-8]
    3520:	e1520003 	cmp	r2, r3
    3524:	1a000006 	bne	3544 <sbrktest+0x25c>
    3528:	e3a00000 	mov	r0, #0
    352c:	eb0004de 	bl	48ac <sbrk>
    3530:	e1a02000 	mov	r2, r0
    3534:	e51b3008 	ldr	r3, [fp, #-8]
    3538:	e2833a01 	add	r3, r3, #4096	@ 0x1000
    353c:	e1520003 	cmp	r2, r3
    3540:	0a000006 	beq	3560 <sbrktest+0x278>
    3544:	e59f3304 	ldr	r3, [pc, #772]	@ 3850 <sbrktest+0x568>
    3548:	e5930000 	ldr	r0, [r3]
    354c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    3550:	e51b2008 	ldr	r2, [fp, #-8]
    3554:	e59f1320 	ldr	r1, [pc, #800]	@ 387c <sbrktest+0x594>
    3558:	eb00056e 	bl	4b18 <printf>
    355c:	eb000439 	bl	4648 <exit>
    3560:	e51b3024 	ldr	r3, [fp, #-36]	@ 0xffffffdc
    3564:	e5d33000 	ldrb	r3, [r3]
    3568:	e3530063 	cmp	r3, #99	@ 0x63
    356c:	1a000005 	bne	3588 <sbrktest+0x2a0>
    3570:	e59f32d8 	ldr	r3, [pc, #728]	@ 3850 <sbrktest+0x568>
    3574:	e5933000 	ldr	r3, [r3]
    3578:	e59f1300 	ldr	r1, [pc, #768]	@ 3880 <sbrktest+0x598>
    357c:	e1a00003 	mov	r0, r3
    3580:	eb000564 	bl	4b18 <printf>
    3584:	eb00042f 	bl	4648 <exit>
    3588:	e3a00000 	mov	r0, #0
    358c:	eb0004c6 	bl	48ac <sbrk>
    3590:	e50b0008 	str	r0, [fp, #-8]
    3594:	e3a00000 	mov	r0, #0
    3598:	eb0004c3 	bl	48ac <sbrk>
    359c:	e1a02000 	mov	r2, r0
    35a0:	e51b3010 	ldr	r3, [fp, #-16]
    35a4:	e0433002 	sub	r3, r3, r2
    35a8:	e1a00003 	mov	r0, r3
    35ac:	eb0004be 	bl	48ac <sbrk>
    35b0:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    35b4:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
    35b8:	e51b3008 	ldr	r3, [fp, #-8]
    35bc:	e1520003 	cmp	r2, r3
    35c0:	0a000006 	beq	35e0 <sbrktest+0x2f8>
    35c4:	e59f3284 	ldr	r3, [pc, #644]	@ 3850 <sbrktest+0x568>
    35c8:	e5930000 	ldr	r0, [r3]
    35cc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    35d0:	e51b2008 	ldr	r2, [fp, #-8]
    35d4:	e59f12a8 	ldr	r1, [pc, #680]	@ 3884 <sbrktest+0x59c>
    35d8:	eb00054e 	bl	4b18 <printf>
    35dc:	eb000419 	bl	4648 <exit>
    35e0:	e3a03102 	mov	r3, #-2147483648	@ 0x80000000
    35e4:	e50b3008 	str	r3, [fp, #-8]
    35e8:	ea00001e 	b	3668 <sbrktest+0x380>
    35ec:	eb0004a5 	bl	4888 <getpid>
    35f0:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
    35f4:	eb00040a 	bl	4624 <fork>
    35f8:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
    35fc:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    3600:	e3530000 	cmp	r3, #0
    3604:	aa000005 	bge	3620 <sbrktest+0x338>
    3608:	e59f3240 	ldr	r3, [pc, #576]	@ 3850 <sbrktest+0x568>
    360c:	e5933000 	ldr	r3, [r3]
    3610:	e59f1270 	ldr	r1, [pc, #624]	@ 3888 <sbrktest+0x5a0>
    3614:	e1a00003 	mov	r0, r3
    3618:	eb00053e 	bl	4b18 <printf>
    361c:	eb000409 	bl	4648 <exit>
    3620:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    3624:	e3530000 	cmp	r3, #0
    3628:	1a000009 	bne	3654 <sbrktest+0x36c>
    362c:	e59f321c 	ldr	r3, [pc, #540]	@ 3850 <sbrktest+0x568>
    3630:	e5930000 	ldr	r0, [r3]
    3634:	e51b3008 	ldr	r3, [fp, #-8]
    3638:	e5d33000 	ldrb	r3, [r3]
    363c:	e51b2008 	ldr	r2, [fp, #-8]
    3640:	e59f1244 	ldr	r1, [pc, #580]	@ 388c <sbrktest+0x5a4>
    3644:	eb000533 	bl	4b18 <printf>
    3648:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
    364c:	eb000433 	bl	4720 <kill>
    3650:	eb0003fc 	bl	4648 <exit>
    3654:	eb000404 	bl	466c <wait>
    3658:	e51b3008 	ldr	r3, [fp, #-8]
    365c:	e2833cc3 	add	r3, r3, #49920	@ 0xc300
    3660:	e2833050 	add	r3, r3, #80	@ 0x50
    3664:	e50b3008 	str	r3, [fp, #-8]
    3668:	e51b3008 	ldr	r3, [fp, #-8]
    366c:	e59f221c 	ldr	r2, [pc, #540]	@ 3890 <sbrktest+0x5a8>
    3670:	e1530002 	cmp	r3, r2
    3674:	9affffdc 	bls	35ec <sbrktest+0x304>
    3678:	e24b3034 	sub	r3, fp, #52	@ 0x34
    367c:	e1a00003 	mov	r0, r3
    3680:	eb000402 	bl	4690 <pipe>
    3684:	e1a03000 	mov	r3, r0
    3688:	e3530000 	cmp	r3, #0
    368c:	0a000003 	beq	36a0 <sbrktest+0x3b8>
    3690:	e59f11fc 	ldr	r1, [pc, #508]	@ 3894 <sbrktest+0x5ac>
    3694:	e3a00001 	mov	r0, #1
    3698:	eb00051e 	bl	4b18 <printf>
    369c:	eb0003e9 	bl	4648 <exit>
    36a0:	e3a03000 	mov	r3, #0
    36a4:	e50b300c 	str	r3, [fp, #-12]
    36a8:	ea00002a 	b	3758 <sbrktest+0x470>
    36ac:	eb0003dc 	bl	4624 <fork>
    36b0:	e1a02000 	mov	r2, r0
    36b4:	e51b300c 	ldr	r3, [fp, #-12]
    36b8:	e1a03103 	lsl	r3, r3, #2
    36bc:	e2433004 	sub	r3, r3, #4
    36c0:	e083300b 	add	r3, r3, fp
    36c4:	e5032058 	str	r2, [r3, #-88]	@ 0xffffffa8
    36c8:	e51b300c 	ldr	r3, [fp, #-12]
    36cc:	e1a03103 	lsl	r3, r3, #2
    36d0:	e2433004 	sub	r3, r3, #4
    36d4:	e083300b 	add	r3, r3, fp
    36d8:	e5133058 	ldr	r3, [r3, #-88]	@ 0xffffffa8
    36dc:	e3530000 	cmp	r3, #0
    36e0:	1a00000d 	bne	371c <sbrktest+0x434>
    36e4:	e3a00000 	mov	r0, #0
    36e8:	eb00046f 	bl	48ac <sbrk>
    36ec:	e1a03000 	mov	r3, r0
    36f0:	e2633519 	rsb	r3, r3, #104857600	@ 0x6400000
    36f4:	e1a00003 	mov	r0, r3
    36f8:	eb00046b 	bl	48ac <sbrk>
    36fc:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
    3700:	e3a02001 	mov	r2, #1
    3704:	e59f118c 	ldr	r1, [pc, #396]	@ 3898 <sbrktest+0x5b0>
    3708:	e1a00003 	mov	r0, r3
    370c:	eb0003f1 	bl	46d8 <write>
    3710:	e3a00ffa 	mov	r0, #1000	@ 0x3e8
    3714:	eb00046d 	bl	48d0 <sleep>
    3718:	eafffffc 	b	3710 <sbrktest+0x428>
    371c:	e51b300c 	ldr	r3, [fp, #-12]
    3720:	e1a03103 	lsl	r3, r3, #2
    3724:	e2433004 	sub	r3, r3, #4
    3728:	e083300b 	add	r3, r3, fp
    372c:	e5133058 	ldr	r3, [r3, #-88]	@ 0xffffffa8
    3730:	e3730001 	cmn	r3, #1
    3734:	0a000004 	beq	374c <sbrktest+0x464>
    3738:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
    373c:	e24b105d 	sub	r1, fp, #93	@ 0x5d
    3740:	e3a02001 	mov	r2, #1
    3744:	e1a00003 	mov	r0, r3
    3748:	eb0003d9 	bl	46b4 <read>
    374c:	e51b300c 	ldr	r3, [fp, #-12]
    3750:	e2833001 	add	r3, r3, #1
    3754:	e50b300c 	str	r3, [fp, #-12]
    3758:	e51b300c 	ldr	r3, [fp, #-12]
    375c:	e3530009 	cmp	r3, #9
    3760:	9affffd1 	bls	36ac <sbrktest+0x3c4>
    3764:	e3a00a01 	mov	r0, #4096	@ 0x1000
    3768:	eb00044f 	bl	48ac <sbrk>
    376c:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    3770:	e3a03000 	mov	r3, #0
    3774:	e50b300c 	str	r3, [fp, #-12]
    3778:	ea000013 	b	37cc <sbrktest+0x4e4>
    377c:	e51b300c 	ldr	r3, [fp, #-12]
    3780:	e1a03103 	lsl	r3, r3, #2
    3784:	e2433004 	sub	r3, r3, #4
    3788:	e083300b 	add	r3, r3, fp
    378c:	e5133058 	ldr	r3, [r3, #-88]	@ 0xffffffa8
    3790:	e3730001 	cmn	r3, #1
    3794:	0a000008 	beq	37bc <sbrktest+0x4d4>
    3798:	e51b300c 	ldr	r3, [fp, #-12]
    379c:	e1a03103 	lsl	r3, r3, #2
    37a0:	e2433004 	sub	r3, r3, #4
    37a4:	e083300b 	add	r3, r3, fp
    37a8:	e5133058 	ldr	r3, [r3, #-88]	@ 0xffffffa8
    37ac:	e1a00003 	mov	r0, r3
    37b0:	eb0003da 	bl	4720 <kill>
    37b4:	eb0003ac 	bl	466c <wait>
    37b8:	ea000000 	b	37c0 <sbrktest+0x4d8>
    37bc:	e1a00000 	nop			@ (mov r0, r0)
    37c0:	e51b300c 	ldr	r3, [fp, #-12]
    37c4:	e2833001 	add	r3, r3, #1
    37c8:	e50b300c 	str	r3, [fp, #-12]
    37cc:	e51b300c 	ldr	r3, [fp, #-12]
    37d0:	e3530009 	cmp	r3, #9
    37d4:	9affffe8 	bls	377c <sbrktest+0x494>
    37d8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    37dc:	e3730001 	cmn	r3, #1
    37e0:	1a000005 	bne	37fc <sbrktest+0x514>
    37e4:	e59f3064 	ldr	r3, [pc, #100]	@ 3850 <sbrktest+0x568>
    37e8:	e5933000 	ldr	r3, [r3]
    37ec:	e59f10a8 	ldr	r1, [pc, #168]	@ 389c <sbrktest+0x5b4>
    37f0:	e1a00003 	mov	r0, r3
    37f4:	eb0004c7 	bl	4b18 <printf>
    37f8:	eb000392 	bl	4648 <exit>
    37fc:	e3a00000 	mov	r0, #0
    3800:	eb000429 	bl	48ac <sbrk>
    3804:	e1a02000 	mov	r2, r0
    3808:	e51b3010 	ldr	r3, [fp, #-16]
    380c:	e1530002 	cmp	r3, r2
    3810:	2a000006 	bcs	3830 <sbrktest+0x548>
    3814:	e3a00000 	mov	r0, #0
    3818:	eb000423 	bl	48ac <sbrk>
    381c:	e1a02000 	mov	r2, r0
    3820:	e51b3010 	ldr	r3, [fp, #-16]
    3824:	e0433002 	sub	r3, r3, r2
    3828:	e1a00003 	mov	r0, r3
    382c:	eb00041e 	bl	48ac <sbrk>
    3830:	e59f3018 	ldr	r3, [pc, #24]	@ 3850 <sbrktest+0x568>
    3834:	e5933000 	ldr	r3, [r3]
    3838:	e59f1060 	ldr	r1, [pc, #96]	@ 38a0 <sbrktest+0x5b8>
    383c:	e1a00003 	mov	r0, r3
    3840:	eb0004b4 	bl	4b18 <printf>
    3844:	e1a00000 	nop			@ (mov r0, r0)
    3848:	e24bd004 	sub	sp, fp, #4
    384c:	e8bd8800 	pop	{fp, pc}
    3850:	00006a20 	.word	0x00006a20
    3854:	000065f4 	.word	0x000065f4
    3858:	00006600 	.word	0x00006600
    385c:	00001387 	.word	0x00001387
    3860:	0000661c 	.word	0x0000661c
    3864:	00006634 	.word	0x00006634
    3868:	00006650 	.word	0x00006650
    386c:	063fffff 	.word	0x063fffff
    3870:	fffff000 	.word	0xfffff000
    3874:	00006690 	.word	0x00006690
    3878:	000066ac 	.word	0x000066ac
    387c:	000066e4 	.word	0x000066e4
    3880:	0000670c 	.word	0x0000670c
    3884:	0000673c 	.word	0x0000673c
    3888:	0000560c 	.word	0x0000560c
    388c:	00006760 	.word	0x00006760
    3890:	801e847f 	.word	0x801e847f
    3894:	0000554c 	.word	0x0000554c
    3898:	000055bc 	.word	0x000055bc
    389c:	0000677c 	.word	0x0000677c
    38a0:	00006798 	.word	0x00006798

000038a4 <validateint>:
    38a4:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    38a8:	e28db000 	add	fp, sp, #0
    38ac:	e24dd00c 	sub	sp, sp, #12
    38b0:	e50b0008 	str	r0, [fp, #-8]
    38b4:	e1a00000 	nop			@ (mov r0, r0)
    38b8:	e28bd000 	add	sp, fp, #0
    38bc:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    38c0:	e12fff1e 	bx	lr

000038c4 <validatetest>:
    38c4:	e92d4800 	push	{fp, lr}
    38c8:	e28db004 	add	fp, sp, #4
    38cc:	e24dd010 	sub	sp, sp, #16
    38d0:	e59f30d0 	ldr	r3, [pc, #208]	@ 39a8 <validatetest+0xe4>
    38d4:	e5933000 	ldr	r3, [r3]
    38d8:	e59f10cc 	ldr	r1, [pc, #204]	@ 39ac <validatetest+0xe8>
    38dc:	e1a00003 	mov	r0, r3
    38e0:	eb00048c 	bl	4b18 <printf>
    38e4:	e59f30c4 	ldr	r3, [pc, #196]	@ 39b0 <validatetest+0xec>
    38e8:	e50b300c 	str	r3, [fp, #-12]
    38ec:	e3a03000 	mov	r3, #0
    38f0:	e50b3008 	str	r3, [fp, #-8]
    38f4:	ea00001f 	b	3978 <validatetest+0xb4>
    38f8:	eb000349 	bl	4624 <fork>
    38fc:	e50b0010 	str	r0, [fp, #-16]
    3900:	e51b3010 	ldr	r3, [fp, #-16]
    3904:	e3530000 	cmp	r3, #0
    3908:	1a000003 	bne	391c <validatetest+0x58>
    390c:	e51b3008 	ldr	r3, [fp, #-8]
    3910:	e1a00003 	mov	r0, r3
    3914:	ebffffe2 	bl	38a4 <validateint>
    3918:	eb00034a 	bl	4648 <exit>
    391c:	e3a00000 	mov	r0, #0
    3920:	eb0003ea 	bl	48d0 <sleep>
    3924:	e3a00000 	mov	r0, #0
    3928:	eb0003e8 	bl	48d0 <sleep>
    392c:	e51b0010 	ldr	r0, [fp, #-16]
    3930:	eb00037a 	bl	4720 <kill>
    3934:	eb00034c 	bl	466c <wait>
    3938:	e51b3008 	ldr	r3, [fp, #-8]
    393c:	e1a01003 	mov	r1, r3
    3940:	e59f006c 	ldr	r0, [pc, #108]	@ 39b4 <validatetest+0xf0>
    3944:	eb0003ab 	bl	47f8 <link>
    3948:	e1a03000 	mov	r3, r0
    394c:	e3730001 	cmn	r3, #1
    3950:	0a000005 	beq	396c <validatetest+0xa8>
    3954:	e59f304c 	ldr	r3, [pc, #76]	@ 39a8 <validatetest+0xe4>
    3958:	e5933000 	ldr	r3, [r3]
    395c:	e59f1054 	ldr	r1, [pc, #84]	@ 39b8 <validatetest+0xf4>
    3960:	e1a00003 	mov	r0, r3
    3964:	eb00046b 	bl	4b18 <printf>
    3968:	eb000336 	bl	4648 <exit>
    396c:	e51b3008 	ldr	r3, [fp, #-8]
    3970:	e2833a01 	add	r3, r3, #4096	@ 0x1000
    3974:	e50b3008 	str	r3, [fp, #-8]
    3978:	e51b300c 	ldr	r3, [fp, #-12]
    397c:	e51b2008 	ldr	r2, [fp, #-8]
    3980:	e1520003 	cmp	r2, r3
    3984:	9affffdb 	bls	38f8 <validatetest+0x34>
    3988:	e59f3018 	ldr	r3, [pc, #24]	@ 39a8 <validatetest+0xe4>
    398c:	e5933000 	ldr	r3, [r3]
    3990:	e59f1024 	ldr	r1, [pc, #36]	@ 39bc <validatetest+0xf8>
    3994:	e1a00003 	mov	r0, r3
    3998:	eb00045e 	bl	4b18 <printf>
    399c:	e1a00000 	nop			@ (mov r0, r0)
    39a0:	e24bd004 	sub	sp, fp, #4
    39a4:	e8bd8800 	pop	{fp, pc}
    39a8:	00006a20 	.word	0x00006a20
    39ac:	000067a8 	.word	0x000067a8
    39b0:	00113000 	.word	0x00113000
    39b4:	000067b8 	.word	0x000067b8
    39b8:	000067c4 	.word	0x000067c4
    39bc:	000067e0 	.word	0x000067e0

000039c0 <bsstest>:
    39c0:	e92d4800 	push	{fp, lr}
    39c4:	e28db004 	add	fp, sp, #4
    39c8:	e24dd008 	sub	sp, sp, #8
    39cc:	e59f3084 	ldr	r3, [pc, #132]	@ 3a58 <bsstest+0x98>
    39d0:	e5933000 	ldr	r3, [r3]
    39d4:	e59f1080 	ldr	r1, [pc, #128]	@ 3a5c <bsstest+0x9c>
    39d8:	e1a00003 	mov	r0, r3
    39dc:	eb00044d 	bl	4b18 <printf>
    39e0:	e3a03000 	mov	r3, #0
    39e4:	e50b3008 	str	r3, [fp, #-8]
    39e8:	ea00000e 	b	3a28 <bsstest+0x68>
    39ec:	e59f206c 	ldr	r2, [pc, #108]	@ 3a60 <bsstest+0xa0>
    39f0:	e51b3008 	ldr	r3, [fp, #-8]
    39f4:	e0823003 	add	r3, r2, r3
    39f8:	e5d33000 	ldrb	r3, [r3]
    39fc:	e3530000 	cmp	r3, #0
    3a00:	0a000005 	beq	3a1c <bsstest+0x5c>
    3a04:	e59f304c 	ldr	r3, [pc, #76]	@ 3a58 <bsstest+0x98>
    3a08:	e5933000 	ldr	r3, [r3]
    3a0c:	e59f1050 	ldr	r1, [pc, #80]	@ 3a64 <bsstest+0xa4>
    3a10:	e1a00003 	mov	r0, r3
    3a14:	eb00043f 	bl	4b18 <printf>
    3a18:	eb00030a 	bl	4648 <exit>
    3a1c:	e51b3008 	ldr	r3, [fp, #-8]
    3a20:	e2833001 	add	r3, r3, #1
    3a24:	e50b3008 	str	r3, [fp, #-8]
    3a28:	e51b3008 	ldr	r3, [fp, #-8]
    3a2c:	e59f2034 	ldr	r2, [pc, #52]	@ 3a68 <bsstest+0xa8>
    3a30:	e1530002 	cmp	r3, r2
    3a34:	9affffec 	bls	39ec <bsstest+0x2c>
    3a38:	e59f3018 	ldr	r3, [pc, #24]	@ 3a58 <bsstest+0x98>
    3a3c:	e5933000 	ldr	r3, [r3]
    3a40:	e59f1024 	ldr	r1, [pc, #36]	@ 3a6c <bsstest+0xac>
    3a44:	e1a00003 	mov	r0, r3
    3a48:	eb000432 	bl	4b18 <printf>
    3a4c:	e1a00000 	nop			@ (mov r0, r0)
    3a50:	e24bd004 	sub	sp, fp, #4
    3a54:	e8bd8800 	pop	{fp, pc}
    3a58:	00006a20 	.word	0x00006a20
    3a5c:	000067f0 	.word	0x000067f0
    3a60:	00008a40 	.word	0x00008a40
    3a64:	000067fc 	.word	0x000067fc
    3a68:	0000270f 	.word	0x0000270f
    3a6c:	00006810 	.word	0x00006810

00003a70 <bigargtest>:
    3a70:	e92d4800 	push	{fp, lr}
    3a74:	e28db004 	add	fp, sp, #4
    3a78:	e24dd010 	sub	sp, sp, #16
    3a7c:	e59f011c 	ldr	r0, [pc, #284]	@ 3ba0 <bigargtest+0x130>
    3a80:	eb00034a 	bl	47b0 <unlink>
    3a84:	eb0002e6 	bl	4624 <fork>
    3a88:	e50b000c 	str	r0, [fp, #-12]
    3a8c:	e51b300c 	ldr	r3, [fp, #-12]
    3a90:	e3530000 	cmp	r3, #0
    3a94:	1a000023 	bne	3b28 <bigargtest+0xb8>
    3a98:	e3a03000 	mov	r3, #0
    3a9c:	e50b3008 	str	r3, [fp, #-8]
    3aa0:	ea000006 	b	3ac0 <bigargtest+0x50>
    3aa4:	e59f20f8 	ldr	r2, [pc, #248]	@ 3ba4 <bigargtest+0x134>
    3aa8:	e51b3008 	ldr	r3, [fp, #-8]
    3aac:	e59f10f4 	ldr	r1, [pc, #244]	@ 3ba8 <bigargtest+0x138>
    3ab0:	e7821103 	str	r1, [r2, r3, lsl #2]
    3ab4:	e51b3008 	ldr	r3, [fp, #-8]
    3ab8:	e2833001 	add	r3, r3, #1
    3abc:	e50b3008 	str	r3, [fp, #-8]
    3ac0:	e51b3008 	ldr	r3, [fp, #-8]
    3ac4:	e353001e 	cmp	r3, #30
    3ac8:	dafffff5 	ble	3aa4 <bigargtest+0x34>
    3acc:	e59f30d0 	ldr	r3, [pc, #208]	@ 3ba4 <bigargtest+0x134>
    3ad0:	e3a02000 	mov	r2, #0
    3ad4:	e583207c 	str	r2, [r3, #124]	@ 0x7c
    3ad8:	e59f30cc 	ldr	r3, [pc, #204]	@ 3bac <bigargtest+0x13c>
    3adc:	e5933000 	ldr	r3, [r3]
    3ae0:	e59f10c8 	ldr	r1, [pc, #200]	@ 3bb0 <bigargtest+0x140>
    3ae4:	e1a00003 	mov	r0, r3
    3ae8:	eb00040a 	bl	4b18 <printf>
    3aec:	e59f10b0 	ldr	r1, [pc, #176]	@ 3ba4 <bigargtest+0x134>
    3af0:	e59f00bc 	ldr	r0, [pc, #188]	@ 3bb4 <bigargtest+0x144>
    3af4:	eb000312 	bl	4744 <exec>
    3af8:	e59f30ac 	ldr	r3, [pc, #172]	@ 3bac <bigargtest+0x13c>
    3afc:	e5933000 	ldr	r3, [r3]
    3b00:	e59f10b0 	ldr	r1, [pc, #176]	@ 3bb8 <bigargtest+0x148>
    3b04:	e1a00003 	mov	r0, r3
    3b08:	eb000402 	bl	4b18 <printf>
    3b0c:	e3a01c02 	mov	r1, #512	@ 0x200
    3b10:	e59f0088 	ldr	r0, [pc, #136]	@ 3ba0 <bigargtest+0x130>
    3b14:	eb000313 	bl	4768 <open>
    3b18:	e50b0010 	str	r0, [fp, #-16]
    3b1c:	e51b0010 	ldr	r0, [fp, #-16]
    3b20:	eb0002f5 	bl	46fc <close>
    3b24:	eb0002c7 	bl	4648 <exit>
    3b28:	e51b300c 	ldr	r3, [fp, #-12]
    3b2c:	e3530000 	cmp	r3, #0
    3b30:	aa000005 	bge	3b4c <bigargtest+0xdc>
    3b34:	e59f3070 	ldr	r3, [pc, #112]	@ 3bac <bigargtest+0x13c>
    3b38:	e5933000 	ldr	r3, [r3]
    3b3c:	e59f1078 	ldr	r1, [pc, #120]	@ 3bbc <bigargtest+0x14c>
    3b40:	e1a00003 	mov	r0, r3
    3b44:	eb0003f3 	bl	4b18 <printf>
    3b48:	eb0002be 	bl	4648 <exit>
    3b4c:	eb0002c6 	bl	466c <wait>
    3b50:	e3a01000 	mov	r1, #0
    3b54:	e59f0044 	ldr	r0, [pc, #68]	@ 3ba0 <bigargtest+0x130>
    3b58:	eb000302 	bl	4768 <open>
    3b5c:	e50b0010 	str	r0, [fp, #-16]
    3b60:	e51b3010 	ldr	r3, [fp, #-16]
    3b64:	e3530000 	cmp	r3, #0
    3b68:	aa000005 	bge	3b84 <bigargtest+0x114>
    3b6c:	e59f3038 	ldr	r3, [pc, #56]	@ 3bac <bigargtest+0x13c>
    3b70:	e5933000 	ldr	r3, [r3]
    3b74:	e59f1044 	ldr	r1, [pc, #68]	@ 3bc0 <bigargtest+0x150>
    3b78:	e1a00003 	mov	r0, r3
    3b7c:	eb0003e5 	bl	4b18 <printf>
    3b80:	eb0002b0 	bl	4648 <exit>
    3b84:	e51b0010 	ldr	r0, [fp, #-16]
    3b88:	eb0002db 	bl	46fc <close>
    3b8c:	e59f000c 	ldr	r0, [pc, #12]	@ 3ba0 <bigargtest+0x130>
    3b90:	eb000306 	bl	47b0 <unlink>
    3b94:	e1a00000 	nop			@ (mov r0, r0)
    3b98:	e24bd004 	sub	sp, fp, #4
    3b9c:	e8bd8800 	pop	{fp, pc}
    3ba0:	00006820 	.word	0x00006820
    3ba4:	0000b150 	.word	0x0000b150
    3ba8:	0000682c 	.word	0x0000682c
    3bac:	00006a20 	.word	0x00006a20
    3bb0:	0000690c 	.word	0x0000690c
    3bb4:	000051d4 	.word	0x000051d4
    3bb8:	0000691c 	.word	0x0000691c
    3bbc:	0000692c 	.word	0x0000692c
    3bc0:	00006948 	.word	0x00006948

00003bc4 <fsfull>:
    3bc4:	e92d4800 	push	{fp, lr}
    3bc8:	e28db004 	add	fp, sp, #4
    3bcc:	e24dd058 	sub	sp, sp, #88	@ 0x58
    3bd0:	e3a03000 	mov	r3, #0
    3bd4:	e50b300c 	str	r3, [fp, #-12]
    3bd8:	e59f1364 	ldr	r1, [pc, #868]	@ 3f44 <fsfull+0x380>
    3bdc:	e3a00001 	mov	r0, #1
    3be0:	eb0003cc 	bl	4b18 <printf>
    3be4:	e3a03000 	mov	r3, #0
    3be8:	e50b3008 	str	r3, [fp, #-8]
    3bec:	e3a03066 	mov	r3, #102	@ 0x66
    3bf0:	e54b3058 	strb	r3, [fp, #-88]	@ 0xffffffa8
    3bf4:	e51b3008 	ldr	r3, [fp, #-8]
    3bf8:	e59f2348 	ldr	r2, [pc, #840]	@ 3f48 <fsfull+0x384>
    3bfc:	e0c21392 	smull	r1, r2, r2, r3
    3c00:	e1a02342 	asr	r2, r2, #6
    3c04:	e1a03fc3 	asr	r3, r3, #31
    3c08:	e0423003 	sub	r3, r2, r3
    3c0c:	e6ef3073 	uxtb	r3, r3
    3c10:	e2833030 	add	r3, r3, #48	@ 0x30
    3c14:	e6ef3073 	uxtb	r3, r3
    3c18:	e54b3057 	strb	r3, [fp, #-87]	@ 0xffffffa9
    3c1c:	e51b1008 	ldr	r1, [fp, #-8]
    3c20:	e59f3320 	ldr	r3, [pc, #800]	@ 3f48 <fsfull+0x384>
    3c24:	e0c32193 	smull	r2, r3, r3, r1
    3c28:	e1a02343 	asr	r2, r3, #6
    3c2c:	e1a03fc1 	asr	r3, r1, #31
    3c30:	e0422003 	sub	r2, r2, r3
    3c34:	e1a03002 	mov	r3, r2
    3c38:	e1a03283 	lsl	r3, r3, #5
    3c3c:	e0433002 	sub	r3, r3, r2
    3c40:	e1a03103 	lsl	r3, r3, #2
    3c44:	e0833002 	add	r3, r3, r2
    3c48:	e1a03183 	lsl	r3, r3, #3
    3c4c:	e0412003 	sub	r2, r1, r3
    3c50:	e59f32f4 	ldr	r3, [pc, #756]	@ 3f4c <fsfull+0x388>
    3c54:	e0c31293 	smull	r1, r3, r3, r2
    3c58:	e1a012c3 	asr	r1, r3, #5
    3c5c:	e1a03fc2 	asr	r3, r2, #31
    3c60:	e0413003 	sub	r3, r1, r3
    3c64:	e6ef3073 	uxtb	r3, r3
    3c68:	e2833030 	add	r3, r3, #48	@ 0x30
    3c6c:	e6ef3073 	uxtb	r3, r3
    3c70:	e54b3056 	strb	r3, [fp, #-86]	@ 0xffffffaa
    3c74:	e51b1008 	ldr	r1, [fp, #-8]
    3c78:	e59f32cc 	ldr	r3, [pc, #716]	@ 3f4c <fsfull+0x388>
    3c7c:	e0c32193 	smull	r2, r3, r3, r1
    3c80:	e1a022c3 	asr	r2, r3, #5
    3c84:	e1a03fc1 	asr	r3, r1, #31
    3c88:	e0422003 	sub	r2, r2, r3
    3c8c:	e1a03002 	mov	r3, r2
    3c90:	e1a03103 	lsl	r3, r3, #2
    3c94:	e0833002 	add	r3, r3, r2
    3c98:	e1a02103 	lsl	r2, r3, #2
    3c9c:	e0833002 	add	r3, r3, r2
    3ca0:	e1a03103 	lsl	r3, r3, #2
    3ca4:	e0412003 	sub	r2, r1, r3
    3ca8:	e59f32a0 	ldr	r3, [pc, #672]	@ 3f50 <fsfull+0x38c>
    3cac:	e0c31293 	smull	r1, r3, r3, r2
    3cb0:	e1a01143 	asr	r1, r3, #2
    3cb4:	e1a03fc2 	asr	r3, r2, #31
    3cb8:	e0413003 	sub	r3, r1, r3
    3cbc:	e6ef3073 	uxtb	r3, r3
    3cc0:	e2833030 	add	r3, r3, #48	@ 0x30
    3cc4:	e6ef3073 	uxtb	r3, r3
    3cc8:	e54b3055 	strb	r3, [fp, #-85]	@ 0xffffffab
    3ccc:	e51b2008 	ldr	r2, [fp, #-8]
    3cd0:	e59f3278 	ldr	r3, [pc, #632]	@ 3f50 <fsfull+0x38c>
    3cd4:	e0c31293 	smull	r1, r3, r3, r2
    3cd8:	e1a01143 	asr	r1, r3, #2
    3cdc:	e1a03fc2 	asr	r3, r2, #31
    3ce0:	e0411003 	sub	r1, r1, r3
    3ce4:	e1a03001 	mov	r3, r1
    3ce8:	e1a03103 	lsl	r3, r3, #2
    3cec:	e0833001 	add	r3, r3, r1
    3cf0:	e1a03083 	lsl	r3, r3, #1
    3cf4:	e0421003 	sub	r1, r2, r3
    3cf8:	e6ef3071 	uxtb	r3, r1
    3cfc:	e2833030 	add	r3, r3, #48	@ 0x30
    3d00:	e6ef3073 	uxtb	r3, r3
    3d04:	e54b3054 	strb	r3, [fp, #-84]	@ 0xffffffac
    3d08:	e3a03000 	mov	r3, #0
    3d0c:	e54b3053 	strb	r3, [fp, #-83]	@ 0xffffffad
    3d10:	e24b3058 	sub	r3, fp, #88	@ 0x58
    3d14:	e1a02003 	mov	r2, r3
    3d18:	e59f1234 	ldr	r1, [pc, #564]	@ 3f54 <fsfull+0x390>
    3d1c:	e3a00001 	mov	r0, #1
    3d20:	eb00037c 	bl	4b18 <printf>
    3d24:	e24b3058 	sub	r3, fp, #88	@ 0x58
    3d28:	e59f1228 	ldr	r1, [pc, #552]	@ 3f58 <fsfull+0x394>
    3d2c:	e1a00003 	mov	r0, r3
    3d30:	eb00028c 	bl	4768 <open>
    3d34:	e50b0014 	str	r0, [fp, #-20]	@ 0xffffffec
    3d38:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    3d3c:	e3530000 	cmp	r3, #0
    3d40:	aa000005 	bge	3d5c <fsfull+0x198>
    3d44:	e24b3058 	sub	r3, fp, #88	@ 0x58
    3d48:	e1a02003 	mov	r2, r3
    3d4c:	e59f1208 	ldr	r1, [pc, #520]	@ 3f5c <fsfull+0x398>
    3d50:	e3a00001 	mov	r0, #1
    3d54:	eb00036f 	bl	4b18 <printf>
    3d58:	ea000020 	b	3de0 <fsfull+0x21c>
    3d5c:	e3a03000 	mov	r3, #0
    3d60:	e50b3010 	str	r3, [fp, #-16]
    3d64:	e3a02c02 	mov	r2, #512	@ 0x200
    3d68:	e59f11f0 	ldr	r1, [pc, #496]	@ 3f60 <fsfull+0x39c>
    3d6c:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
    3d70:	eb000258 	bl	46d8 <write>
    3d74:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    3d78:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    3d7c:	e3530c02 	cmp	r3, #512	@ 0x200
    3d80:	ba000007 	blt	3da4 <fsfull+0x1e0>
    3d84:	e51b2010 	ldr	r2, [fp, #-16]
    3d88:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    3d8c:	e0823003 	add	r3, r2, r3
    3d90:	e50b3010 	str	r3, [fp, #-16]
    3d94:	e51b300c 	ldr	r3, [fp, #-12]
    3d98:	e2833001 	add	r3, r3, #1
    3d9c:	e50b300c 	str	r3, [fp, #-12]
    3da0:	eaffffef 	b	3d64 <fsfull+0x1a0>
    3da4:	e1a00000 	nop			@ (mov r0, r0)
    3da8:	e51b2010 	ldr	r2, [fp, #-16]
    3dac:	e59f11b0 	ldr	r1, [pc, #432]	@ 3f64 <fsfull+0x3a0>
    3db0:	e3a00001 	mov	r0, #1
    3db4:	eb000357 	bl	4b18 <printf>
    3db8:	e51b0014 	ldr	r0, [fp, #-20]	@ 0xffffffec
    3dbc:	eb00024e 	bl	46fc <close>
    3dc0:	e51b3010 	ldr	r3, [fp, #-16]
    3dc4:	e3530000 	cmp	r3, #0
    3dc8:	0a000003 	beq	3ddc <fsfull+0x218>
    3dcc:	e51b3008 	ldr	r3, [fp, #-8]
    3dd0:	e2833001 	add	r3, r3, #1
    3dd4:	e50b3008 	str	r3, [fp, #-8]
    3dd8:	eaffff83 	b	3bec <fsfull+0x28>
    3ddc:	e1a00000 	nop			@ (mov r0, r0)
    3de0:	ea00004e 	b	3f20 <fsfull+0x35c>
    3de4:	e3a03066 	mov	r3, #102	@ 0x66
    3de8:	e54b3058 	strb	r3, [fp, #-88]	@ 0xffffffa8
    3dec:	e51b3008 	ldr	r3, [fp, #-8]
    3df0:	e59f2150 	ldr	r2, [pc, #336]	@ 3f48 <fsfull+0x384>
    3df4:	e0c21392 	smull	r1, r2, r2, r3
    3df8:	e1a02342 	asr	r2, r2, #6
    3dfc:	e1a03fc3 	asr	r3, r3, #31
    3e00:	e0423003 	sub	r3, r2, r3
    3e04:	e6ef3073 	uxtb	r3, r3
    3e08:	e2833030 	add	r3, r3, #48	@ 0x30
    3e0c:	e6ef3073 	uxtb	r3, r3
    3e10:	e54b3057 	strb	r3, [fp, #-87]	@ 0xffffffa9
    3e14:	e51b1008 	ldr	r1, [fp, #-8]
    3e18:	e59f3128 	ldr	r3, [pc, #296]	@ 3f48 <fsfull+0x384>
    3e1c:	e0c32193 	smull	r2, r3, r3, r1
    3e20:	e1a02343 	asr	r2, r3, #6
    3e24:	e1a03fc1 	asr	r3, r1, #31
    3e28:	e0422003 	sub	r2, r2, r3
    3e2c:	e1a03002 	mov	r3, r2
    3e30:	e1a03283 	lsl	r3, r3, #5
    3e34:	e0433002 	sub	r3, r3, r2
    3e38:	e1a03103 	lsl	r3, r3, #2
    3e3c:	e0833002 	add	r3, r3, r2
    3e40:	e1a03183 	lsl	r3, r3, #3
    3e44:	e0412003 	sub	r2, r1, r3
    3e48:	e59f30fc 	ldr	r3, [pc, #252]	@ 3f4c <fsfull+0x388>
    3e4c:	e0c31293 	smull	r1, r3, r3, r2
    3e50:	e1a012c3 	asr	r1, r3, #5
    3e54:	e1a03fc2 	asr	r3, r2, #31
    3e58:	e0413003 	sub	r3, r1, r3
    3e5c:	e6ef3073 	uxtb	r3, r3
    3e60:	e2833030 	add	r3, r3, #48	@ 0x30
    3e64:	e6ef3073 	uxtb	r3, r3
    3e68:	e54b3056 	strb	r3, [fp, #-86]	@ 0xffffffaa
    3e6c:	e51b1008 	ldr	r1, [fp, #-8]
    3e70:	e59f30d4 	ldr	r3, [pc, #212]	@ 3f4c <fsfull+0x388>
    3e74:	e0c32193 	smull	r2, r3, r3, r1
    3e78:	e1a022c3 	asr	r2, r3, #5
    3e7c:	e1a03fc1 	asr	r3, r1, #31
    3e80:	e0422003 	sub	r2, r2, r3
    3e84:	e1a03002 	mov	r3, r2
    3e88:	e1a03103 	lsl	r3, r3, #2
    3e8c:	e0833002 	add	r3, r3, r2
    3e90:	e1a02103 	lsl	r2, r3, #2
    3e94:	e0833002 	add	r3, r3, r2
    3e98:	e1a03103 	lsl	r3, r3, #2
    3e9c:	e0412003 	sub	r2, r1, r3
    3ea0:	e59f30a8 	ldr	r3, [pc, #168]	@ 3f50 <fsfull+0x38c>
    3ea4:	e0c31293 	smull	r1, r3, r3, r2
    3ea8:	e1a01143 	asr	r1, r3, #2
    3eac:	e1a03fc2 	asr	r3, r2, #31
    3eb0:	e0413003 	sub	r3, r1, r3
    3eb4:	e6ef3073 	uxtb	r3, r3
    3eb8:	e2833030 	add	r3, r3, #48	@ 0x30
    3ebc:	e6ef3073 	uxtb	r3, r3
    3ec0:	e54b3055 	strb	r3, [fp, #-85]	@ 0xffffffab
    3ec4:	e51b2008 	ldr	r2, [fp, #-8]
    3ec8:	e59f3080 	ldr	r3, [pc, #128]	@ 3f50 <fsfull+0x38c>
    3ecc:	e0c31293 	smull	r1, r3, r3, r2
    3ed0:	e1a01143 	asr	r1, r3, #2
    3ed4:	e1a03fc2 	asr	r3, r2, #31
    3ed8:	e0411003 	sub	r1, r1, r3
    3edc:	e1a03001 	mov	r3, r1
    3ee0:	e1a03103 	lsl	r3, r3, #2
    3ee4:	e0833001 	add	r3, r3, r1
    3ee8:	e1a03083 	lsl	r3, r3, #1
    3eec:	e0421003 	sub	r1, r2, r3
    3ef0:	e6ef3071 	uxtb	r3, r1
    3ef4:	e2833030 	add	r3, r3, #48	@ 0x30
    3ef8:	e6ef3073 	uxtb	r3, r3
    3efc:	e54b3054 	strb	r3, [fp, #-84]	@ 0xffffffac
    3f00:	e3a03000 	mov	r3, #0
    3f04:	e54b3053 	strb	r3, [fp, #-83]	@ 0xffffffad
    3f08:	e24b3058 	sub	r3, fp, #88	@ 0x58
    3f0c:	e1a00003 	mov	r0, r3
    3f10:	eb000226 	bl	47b0 <unlink>
    3f14:	e51b3008 	ldr	r3, [fp, #-8]
    3f18:	e2433001 	sub	r3, r3, #1
    3f1c:	e50b3008 	str	r3, [fp, #-8]
    3f20:	e51b3008 	ldr	r3, [fp, #-8]
    3f24:	e3530000 	cmp	r3, #0
    3f28:	aaffffad 	bge	3de4 <fsfull+0x220>
    3f2c:	e59f1034 	ldr	r1, [pc, #52]	@ 3f68 <fsfull+0x3a4>
    3f30:	e3a00001 	mov	r0, #1
    3f34:	eb0002f7 	bl	4b18 <printf>
    3f38:	e1a00000 	nop			@ (mov r0, r0)
    3f3c:	e24bd004 	sub	sp, fp, #4
    3f40:	e8bd8800 	pop	{fp, pc}
    3f44:	00006960 	.word	0x00006960
    3f48:	10624dd3 	.word	0x10624dd3
    3f4c:	51eb851f 	.word	0x51eb851f
    3f50:	66666667 	.word	0x66666667
    3f54:	00006970 	.word	0x00006970
    3f58:	00000202 	.word	0x00000202
    3f5c:	0000697c 	.word	0x0000697c
    3f60:	00006a3c 	.word	0x00006a3c
    3f64:	0000698c 	.word	0x0000698c
    3f68:	0000699c 	.word	0x0000699c

00003f6c <rand>:
    3f6c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    3f70:	e28db000 	add	fp, sp, #0
    3f74:	e59f3030 	ldr	r3, [pc, #48]	@ 3fac <rand+0x40>
    3f78:	e5933000 	ldr	r3, [r3]
    3f7c:	e59f202c 	ldr	r2, [pc, #44]	@ 3fb0 <rand+0x44>
    3f80:	e0020392 	mul	r2, r2, r3
    3f84:	e59f3028 	ldr	r3, [pc, #40]	@ 3fb4 <rand+0x48>
    3f88:	e0823003 	add	r3, r2, r3
    3f8c:	e59f2018 	ldr	r2, [pc, #24]	@ 3fac <rand+0x40>
    3f90:	e5823000 	str	r3, [r2]
    3f94:	e59f3010 	ldr	r3, [pc, #16]	@ 3fac <rand+0x40>
    3f98:	e5933000 	ldr	r3, [r3]
    3f9c:	e1a00003 	mov	r0, r3
    3fa0:	e28bd000 	add	sp, fp, #0
    3fa4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    3fa8:	e12fff1e 	bx	lr
    3fac:	00006a24 	.word	0x00006a24
    3fb0:	0019660d 	.word	0x0019660d
    3fb4:	3c6ef35f 	.word	0x3c6ef35f

00003fb8 <main>:
    3fb8:	e92d4800 	push	{fp, lr}
    3fbc:	e28db004 	add	fp, sp, #4
    3fc0:	e24dd008 	sub	sp, sp, #8
    3fc4:	e50b0008 	str	r0, [fp, #-8]
    3fc8:	e50b100c 	str	r1, [fp, #-12]
    3fcc:	e59f10bc 	ldr	r1, [pc, #188]	@ 4090 <main+0xd8>
    3fd0:	e3a00001 	mov	r0, #1
    3fd4:	eb0002cf 	bl	4b18 <printf>
    3fd8:	e3a01000 	mov	r1, #0
    3fdc:	e59f00b0 	ldr	r0, [pc, #176]	@ 4094 <main+0xdc>
    3fe0:	eb0001e0 	bl	4768 <open>
    3fe4:	e1a03000 	mov	r3, r0
    3fe8:	e3530000 	cmp	r3, #0
    3fec:	ba000003 	blt	4000 <main+0x48>
    3ff0:	e59f10a0 	ldr	r1, [pc, #160]	@ 4098 <main+0xe0>
    3ff4:	e3a00001 	mov	r0, #1
    3ff8:	eb0002c6 	bl	4b18 <printf>
    3ffc:	eb000191 	bl	4648 <exit>
    4000:	e3a01c02 	mov	r1, #512	@ 0x200
    4004:	e59f0088 	ldr	r0, [pc, #136]	@ 4094 <main+0xdc>
    4008:	eb0001d6 	bl	4768 <open>
    400c:	e1a03000 	mov	r3, r0
    4010:	e1a00003 	mov	r0, r3
    4014:	eb0001b8 	bl	46fc <close>
    4018:	ebfffe94 	bl	3a70 <bigargtest>
    401c:	ebfffa0a 	bl	284c <bigwrite>
    4020:	ebfffe92 	bl	3a70 <bigargtest>
    4024:	ebfffe65 	bl	39c0 <bsstest>
    4028:	ebfffcae 	bl	32e8 <sbrktest>
    402c:	ebfffe24 	bl	38c4 <validatetest>
    4030:	ebffeff2 	bl	0 <opentest>
    4034:	ebfff024 	bl	cc <writetest>
    4038:	ebfff0b7 	bl	31c <writetest1>
    403c:	ebfff146 	bl	55c <createtest>
    4040:	ebfff30a 	bl	c70 <mem>
    4044:	ebfff1e7 	bl	7e8 <pipe1>
    4048:	ebfff2de 	bl	bc8 <exitwait>
    404c:	ebfffb2d 	bl	2d08 <rmdot>
    4050:	ebfffad4 	bl	2ba8 <fourteen>
    4054:	ebfffa43 	bl	2968 <bigfile>
    4058:	ebfff83d 	bl	2154 <subdir>
    405c:	ebfff64e 	bl	199c <concreate>
    4060:	ebfff766 	bl	1e00 <linkunlink>
    4064:	ebfff5c5 	bl	1780 <linktest>
    4068:	ebfff55a 	bl	15d8 <unlinkread>
    406c:	ebfff47a 	bl	125c <createdelete>
    4070:	ebfff3ce 	bl	fb0 <twofiles>
    4074:	ebfff33d 	bl	d70 <sharedfd>
    4078:	ebfffb84 	bl	2e90 <dirfile>
    407c:	ebfffc0c 	bl	30b4 <iref>
    4080:	ebfffc56 	bl	31e0 <forktest>
    4084:	ebfff7ba 	bl	1f74 <bigdir>
    4088:	ebfff1bc 	bl	780 <exectest>
    408c:	eb00016d 	bl	4648 <exit>
    4090:	000069b4 	.word	0x000069b4
    4094:	000069c8 	.word	0x000069c8
    4098:	000069d8 	.word	0x000069d8

0000409c <strcpy>:
    409c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    40a0:	e28db000 	add	fp, sp, #0
    40a4:	e24dd014 	sub	sp, sp, #20
    40a8:	e50b0010 	str	r0, [fp, #-16]
    40ac:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    40b0:	e51b3010 	ldr	r3, [fp, #-16]
    40b4:	e50b3008 	str	r3, [fp, #-8]
    40b8:	e1a00000 	nop			@ (mov r0, r0)
    40bc:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
    40c0:	e2823001 	add	r3, r2, #1
    40c4:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    40c8:	e51b3010 	ldr	r3, [fp, #-16]
    40cc:	e2831001 	add	r1, r3, #1
    40d0:	e50b1010 	str	r1, [fp, #-16]
    40d4:	e5d22000 	ldrb	r2, [r2]
    40d8:	e5c32000 	strb	r2, [r3]
    40dc:	e5d33000 	ldrb	r3, [r3]
    40e0:	e3530000 	cmp	r3, #0
    40e4:	1afffff4 	bne	40bc <strcpy+0x20>
    40e8:	e51b3008 	ldr	r3, [fp, #-8]
    40ec:	e1a00003 	mov	r0, r3
    40f0:	e28bd000 	add	sp, fp, #0
    40f4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    40f8:	e12fff1e 	bx	lr

000040fc <strcmp>:
    40fc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    4100:	e28db000 	add	fp, sp, #0
    4104:	e24dd00c 	sub	sp, sp, #12
    4108:	e50b0008 	str	r0, [fp, #-8]
    410c:	e50b100c 	str	r1, [fp, #-12]
    4110:	ea000005 	b	412c <strcmp+0x30>
    4114:	e51b3008 	ldr	r3, [fp, #-8]
    4118:	e2833001 	add	r3, r3, #1
    411c:	e50b3008 	str	r3, [fp, #-8]
    4120:	e51b300c 	ldr	r3, [fp, #-12]
    4124:	e2833001 	add	r3, r3, #1
    4128:	e50b300c 	str	r3, [fp, #-12]
    412c:	e51b3008 	ldr	r3, [fp, #-8]
    4130:	e5d33000 	ldrb	r3, [r3]
    4134:	e3530000 	cmp	r3, #0
    4138:	0a000005 	beq	4154 <strcmp+0x58>
    413c:	e51b3008 	ldr	r3, [fp, #-8]
    4140:	e5d32000 	ldrb	r2, [r3]
    4144:	e51b300c 	ldr	r3, [fp, #-12]
    4148:	e5d33000 	ldrb	r3, [r3]
    414c:	e1520003 	cmp	r2, r3
    4150:	0affffef 	beq	4114 <strcmp+0x18>
    4154:	e51b3008 	ldr	r3, [fp, #-8]
    4158:	e5d33000 	ldrb	r3, [r3]
    415c:	e1a02003 	mov	r2, r3
    4160:	e51b300c 	ldr	r3, [fp, #-12]
    4164:	e5d33000 	ldrb	r3, [r3]
    4168:	e0423003 	sub	r3, r2, r3
    416c:	e1a00003 	mov	r0, r3
    4170:	e28bd000 	add	sp, fp, #0
    4174:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    4178:	e12fff1e 	bx	lr

0000417c <strlen>:
    417c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    4180:	e28db000 	add	fp, sp, #0
    4184:	e24dd014 	sub	sp, sp, #20
    4188:	e50b0010 	str	r0, [fp, #-16]
    418c:	e3a03000 	mov	r3, #0
    4190:	e50b3008 	str	r3, [fp, #-8]
    4194:	ea000002 	b	41a4 <strlen+0x28>
    4198:	e51b3008 	ldr	r3, [fp, #-8]
    419c:	e2833001 	add	r3, r3, #1
    41a0:	e50b3008 	str	r3, [fp, #-8]
    41a4:	e51b3008 	ldr	r3, [fp, #-8]
    41a8:	e51b2010 	ldr	r2, [fp, #-16]
    41ac:	e0823003 	add	r3, r2, r3
    41b0:	e5d33000 	ldrb	r3, [r3]
    41b4:	e3530000 	cmp	r3, #0
    41b8:	1afffff6 	bne	4198 <strlen+0x1c>
    41bc:	e51b3008 	ldr	r3, [fp, #-8]
    41c0:	e1a00003 	mov	r0, r3
    41c4:	e28bd000 	add	sp, fp, #0
    41c8:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    41cc:	e12fff1e 	bx	lr

000041d0 <memset>:
    41d0:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    41d4:	e28db000 	add	fp, sp, #0
    41d8:	e24dd024 	sub	sp, sp, #36	@ 0x24
    41dc:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    41e0:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
    41e4:	e50b2020 	str	r2, [fp, #-32]	@ 0xffffffe0
    41e8:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    41ec:	e50b3008 	str	r3, [fp, #-8]
    41f0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    41f4:	e54b300d 	strb	r3, [fp, #-13]
    41f8:	e55b200d 	ldrb	r2, [fp, #-13]
    41fc:	e1a03002 	mov	r3, r2
    4200:	e1a03403 	lsl	r3, r3, #8
    4204:	e0833002 	add	r3, r3, r2
    4208:	e1a03803 	lsl	r3, r3, #16
    420c:	e1a02003 	mov	r2, r3
    4210:	e55b300d 	ldrb	r3, [fp, #-13]
    4214:	e1a03403 	lsl	r3, r3, #8
    4218:	e1822003 	orr	r2, r2, r3
    421c:	e55b300d 	ldrb	r3, [fp, #-13]
    4220:	e1823003 	orr	r3, r2, r3
    4224:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    4228:	ea000008 	b	4250 <memset+0x80>
    422c:	e51b3008 	ldr	r3, [fp, #-8]
    4230:	e55b200d 	ldrb	r2, [fp, #-13]
    4234:	e5c32000 	strb	r2, [r3]
    4238:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    423c:	e2433001 	sub	r3, r3, #1
    4240:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
    4244:	e51b3008 	ldr	r3, [fp, #-8]
    4248:	e2833001 	add	r3, r3, #1
    424c:	e50b3008 	str	r3, [fp, #-8]
    4250:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    4254:	e3530000 	cmp	r3, #0
    4258:	0a000003 	beq	426c <memset+0x9c>
    425c:	e51b3008 	ldr	r3, [fp, #-8]
    4260:	e2033003 	and	r3, r3, #3
    4264:	e3530000 	cmp	r3, #0
    4268:	1affffef 	bne	422c <memset+0x5c>
    426c:	e51b3008 	ldr	r3, [fp, #-8]
    4270:	e50b300c 	str	r3, [fp, #-12]
    4274:	ea000008 	b	429c <memset+0xcc>
    4278:	e51b300c 	ldr	r3, [fp, #-12]
    427c:	e51b2014 	ldr	r2, [fp, #-20]	@ 0xffffffec
    4280:	e5832000 	str	r2, [r3]
    4284:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    4288:	e2433004 	sub	r3, r3, #4
    428c:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
    4290:	e51b300c 	ldr	r3, [fp, #-12]
    4294:	e2833004 	add	r3, r3, #4
    4298:	e50b300c 	str	r3, [fp, #-12]
    429c:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    42a0:	e3530003 	cmp	r3, #3
    42a4:	8afffff3 	bhi	4278 <memset+0xa8>
    42a8:	e51b300c 	ldr	r3, [fp, #-12]
    42ac:	e50b3008 	str	r3, [fp, #-8]
    42b0:	ea000008 	b	42d8 <memset+0x108>
    42b4:	e51b3008 	ldr	r3, [fp, #-8]
    42b8:	e55b200d 	ldrb	r2, [fp, #-13]
    42bc:	e5c32000 	strb	r2, [r3]
    42c0:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    42c4:	e2433001 	sub	r3, r3, #1
    42c8:	e50b3020 	str	r3, [fp, #-32]	@ 0xffffffe0
    42cc:	e51b3008 	ldr	r3, [fp, #-8]
    42d0:	e2833001 	add	r3, r3, #1
    42d4:	e50b3008 	str	r3, [fp, #-8]
    42d8:	e51b3020 	ldr	r3, [fp, #-32]	@ 0xffffffe0
    42dc:	e3530000 	cmp	r3, #0
    42e0:	1afffff3 	bne	42b4 <memset+0xe4>
    42e4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    42e8:	e1a00003 	mov	r0, r3
    42ec:	e28bd000 	add	sp, fp, #0
    42f0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    42f4:	e12fff1e 	bx	lr

000042f8 <gets>:
    42f8:	e92d4800 	push	{fp, lr}
    42fc:	e28db004 	add	fp, sp, #4
    4300:	e24dd018 	sub	sp, sp, #24
    4304:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    4308:	e50b101c 	str	r1, [fp, #-28]	@ 0xffffffe4
    430c:	e3a03000 	mov	r3, #0
    4310:	e50b3008 	str	r3, [fp, #-8]
    4314:	ea000016 	b	4374 <gets+0x7c>
    4318:	e24b300d 	sub	r3, fp, #13
    431c:	e3a02001 	mov	r2, #1
    4320:	e1a01003 	mov	r1, r3
    4324:	e3a00000 	mov	r0, #0
    4328:	eb0000e1 	bl	46b4 <read>
    432c:	e50b000c 	str	r0, [fp, #-12]
    4330:	e51b300c 	ldr	r3, [fp, #-12]
    4334:	e3530000 	cmp	r3, #0
    4338:	da000013 	ble	438c <gets+0x94>
    433c:	e51b3008 	ldr	r3, [fp, #-8]
    4340:	e2832001 	add	r2, r3, #1
    4344:	e50b2008 	str	r2, [fp, #-8]
    4348:	e1a02003 	mov	r2, r3
    434c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    4350:	e0833002 	add	r3, r3, r2
    4354:	e55b200d 	ldrb	r2, [fp, #-13]
    4358:	e5c32000 	strb	r2, [r3]
    435c:	e55b300d 	ldrb	r3, [fp, #-13]
    4360:	e353000a 	cmp	r3, #10
    4364:	0a000009 	beq	4390 <gets+0x98>
    4368:	e55b300d 	ldrb	r3, [fp, #-13]
    436c:	e353000d 	cmp	r3, #13
    4370:	0a000006 	beq	4390 <gets+0x98>
    4374:	e51b3008 	ldr	r3, [fp, #-8]
    4378:	e2833001 	add	r3, r3, #1
    437c:	e51b201c 	ldr	r2, [fp, #-28]	@ 0xffffffe4
    4380:	e1520003 	cmp	r2, r3
    4384:	caffffe3 	bgt	4318 <gets+0x20>
    4388:	ea000000 	b	4390 <gets+0x98>
    438c:	e1a00000 	nop			@ (mov r0, r0)
    4390:	e51b3008 	ldr	r3, [fp, #-8]
    4394:	e51b2018 	ldr	r2, [fp, #-24]	@ 0xffffffe8
    4398:	e0823003 	add	r3, r2, r3
    439c:	e3a02000 	mov	r2, #0
    43a0:	e5c32000 	strb	r2, [r3]
    43a4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    43a8:	e1a00003 	mov	r0, r3
    43ac:	e24bd004 	sub	sp, fp, #4
    43b0:	e8bd8800 	pop	{fp, pc}

000043b4 <stat>:
    43b4:	e92d4800 	push	{fp, lr}
    43b8:	e28db004 	add	fp, sp, #4
    43bc:	e24dd010 	sub	sp, sp, #16
    43c0:	e50b0010 	str	r0, [fp, #-16]
    43c4:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    43c8:	e3a01000 	mov	r1, #0
    43cc:	e51b0010 	ldr	r0, [fp, #-16]
    43d0:	eb0000e4 	bl	4768 <open>
    43d4:	e50b0008 	str	r0, [fp, #-8]
    43d8:	e51b3008 	ldr	r3, [fp, #-8]
    43dc:	e3530000 	cmp	r3, #0
    43e0:	aa000001 	bge	43ec <stat+0x38>
    43e4:	e3e03000 	mvn	r3, #0
    43e8:	ea000006 	b	4408 <stat+0x54>
    43ec:	e51b1014 	ldr	r1, [fp, #-20]	@ 0xffffffec
    43f0:	e51b0008 	ldr	r0, [fp, #-8]
    43f4:	eb0000f6 	bl	47d4 <fstat>
    43f8:	e50b000c 	str	r0, [fp, #-12]
    43fc:	e51b0008 	ldr	r0, [fp, #-8]
    4400:	eb0000bd 	bl	46fc <close>
    4404:	e51b300c 	ldr	r3, [fp, #-12]
    4408:	e1a00003 	mov	r0, r3
    440c:	e24bd004 	sub	sp, fp, #4
    4410:	e8bd8800 	pop	{fp, pc}

00004414 <atoi>:
    4414:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    4418:	e28db000 	add	fp, sp, #0
    441c:	e24dd014 	sub	sp, sp, #20
    4420:	e50b0010 	str	r0, [fp, #-16]
    4424:	e3a03000 	mov	r3, #0
    4428:	e50b3008 	str	r3, [fp, #-8]
    442c:	ea00000c 	b	4464 <atoi+0x50>
    4430:	e51b2008 	ldr	r2, [fp, #-8]
    4434:	e1a03002 	mov	r3, r2
    4438:	e1a03103 	lsl	r3, r3, #2
    443c:	e0833002 	add	r3, r3, r2
    4440:	e1a03083 	lsl	r3, r3, #1
    4444:	e1a01003 	mov	r1, r3
    4448:	e51b3010 	ldr	r3, [fp, #-16]
    444c:	e2832001 	add	r2, r3, #1
    4450:	e50b2010 	str	r2, [fp, #-16]
    4454:	e5d33000 	ldrb	r3, [r3]
    4458:	e0813003 	add	r3, r1, r3
    445c:	e2433030 	sub	r3, r3, #48	@ 0x30
    4460:	e50b3008 	str	r3, [fp, #-8]
    4464:	e51b3010 	ldr	r3, [fp, #-16]
    4468:	e5d33000 	ldrb	r3, [r3]
    446c:	e353002f 	cmp	r3, #47	@ 0x2f
    4470:	9a000003 	bls	4484 <atoi+0x70>
    4474:	e51b3010 	ldr	r3, [fp, #-16]
    4478:	e5d33000 	ldrb	r3, [r3]
    447c:	e3530039 	cmp	r3, #57	@ 0x39
    4480:	9affffea 	bls	4430 <atoi+0x1c>
    4484:	e51b3008 	ldr	r3, [fp, #-8]
    4488:	e1a00003 	mov	r0, r3
    448c:	e28bd000 	add	sp, fp, #0
    4490:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    4494:	e12fff1e 	bx	lr

00004498 <memmove>:
    4498:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    449c:	e28db000 	add	fp, sp, #0
    44a0:	e24dd01c 	sub	sp, sp, #28
    44a4:	e50b0010 	str	r0, [fp, #-16]
    44a8:	e50b1014 	str	r1, [fp, #-20]	@ 0xffffffec
    44ac:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
    44b0:	e51b3010 	ldr	r3, [fp, #-16]
    44b4:	e50b3008 	str	r3, [fp, #-8]
    44b8:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    44bc:	e50b300c 	str	r3, [fp, #-12]
    44c0:	ea000007 	b	44e4 <memmove+0x4c>
    44c4:	e51b200c 	ldr	r2, [fp, #-12]
    44c8:	e2823001 	add	r3, r2, #1
    44cc:	e50b300c 	str	r3, [fp, #-12]
    44d0:	e51b3008 	ldr	r3, [fp, #-8]
    44d4:	e2831001 	add	r1, r3, #1
    44d8:	e50b1008 	str	r1, [fp, #-8]
    44dc:	e5d22000 	ldrb	r2, [r2]
    44e0:	e5c32000 	strb	r2, [r3]
    44e4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    44e8:	e2432001 	sub	r2, r3, #1
    44ec:	e50b2018 	str	r2, [fp, #-24]	@ 0xffffffe8
    44f0:	e3530000 	cmp	r3, #0
    44f4:	cafffff2 	bgt	44c4 <memmove+0x2c>
    44f8:	e51b3010 	ldr	r3, [fp, #-16]
    44fc:	e1a00003 	mov	r0, r3
    4500:	e28bd000 	add	sp, fp, #0
    4504:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    4508:	e12fff1e 	bx	lr

0000450c <strncmp>:
    450c:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    4510:	e28db000 	add	fp, sp, #0
    4514:	e24dd014 	sub	sp, sp, #20
    4518:	e50b0008 	str	r0, [fp, #-8]
    451c:	e50b100c 	str	r1, [fp, #-12]
    4520:	e50b2010 	str	r2, [fp, #-16]
    4524:	ea000008 	b	454c <strncmp+0x40>
    4528:	e51b3010 	ldr	r3, [fp, #-16]
    452c:	e2433001 	sub	r3, r3, #1
    4530:	e50b3010 	str	r3, [fp, #-16]
    4534:	e51b3008 	ldr	r3, [fp, #-8]
    4538:	e2833001 	add	r3, r3, #1
    453c:	e50b3008 	str	r3, [fp, #-8]
    4540:	e51b300c 	ldr	r3, [fp, #-12]
    4544:	e2833001 	add	r3, r3, #1
    4548:	e50b300c 	str	r3, [fp, #-12]
    454c:	e51b3010 	ldr	r3, [fp, #-16]
    4550:	e3530000 	cmp	r3, #0
    4554:	0a000009 	beq	4580 <strncmp+0x74>
    4558:	e51b3008 	ldr	r3, [fp, #-8]
    455c:	e5d33000 	ldrb	r3, [r3]
    4560:	e3530000 	cmp	r3, #0
    4564:	0a000005 	beq	4580 <strncmp+0x74>
    4568:	e51b3008 	ldr	r3, [fp, #-8]
    456c:	e5d32000 	ldrb	r2, [r3]
    4570:	e51b300c 	ldr	r3, [fp, #-12]
    4574:	e5d33000 	ldrb	r3, [r3]
    4578:	e1520003 	cmp	r2, r3
    457c:	0affffe9 	beq	4528 <strncmp+0x1c>
    4580:	e51b3010 	ldr	r3, [fp, #-16]
    4584:	e3530000 	cmp	r3, #0
    4588:	1a000001 	bne	4594 <strncmp+0x88>
    458c:	e3a03000 	mov	r3, #0
    4590:	ea000005 	b	45ac <strncmp+0xa0>
    4594:	e51b3008 	ldr	r3, [fp, #-8]
    4598:	e5d33000 	ldrb	r3, [r3]
    459c:	e1a02003 	mov	r2, r3
    45a0:	e51b300c 	ldr	r3, [fp, #-12]
    45a4:	e5d33000 	ldrb	r3, [r3]
    45a8:	e0423003 	sub	r3, r2, r3
    45ac:	e1a00003 	mov	r0, r3
    45b0:	e28bd000 	add	sp, fp, #0
    45b4:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    45b8:	e12fff1e 	bx	lr

000045bc <strchr>:
    45bc:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    45c0:	e28db000 	add	fp, sp, #0
    45c4:	e24dd00c 	sub	sp, sp, #12
    45c8:	e50b0008 	str	r0, [fp, #-8]
    45cc:	e1a03001 	mov	r3, r1
    45d0:	e54b3009 	strb	r3, [fp, #-9]
    45d4:	ea000009 	b	4600 <strchr+0x44>
    45d8:	e51b3008 	ldr	r3, [fp, #-8]
    45dc:	e5d33000 	ldrb	r3, [r3]
    45e0:	e55b2009 	ldrb	r2, [fp, #-9]
    45e4:	e1520003 	cmp	r2, r3
    45e8:	1a000001 	bne	45f4 <strchr+0x38>
    45ec:	e51b3008 	ldr	r3, [fp, #-8]
    45f0:	ea000007 	b	4614 <strchr+0x58>
    45f4:	e51b3008 	ldr	r3, [fp, #-8]
    45f8:	e2833001 	add	r3, r3, #1
    45fc:	e50b3008 	str	r3, [fp, #-8]
    4600:	e51b3008 	ldr	r3, [fp, #-8]
    4604:	e5d33000 	ldrb	r3, [r3]
    4608:	e3530000 	cmp	r3, #0
    460c:	1afffff1 	bne	45d8 <strchr+0x1c>
    4610:	e3a03000 	mov	r3, #0
    4614:	e1a00003 	mov	r0, r3
    4618:	e28bd000 	add	sp, fp, #0
    461c:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    4620:	e12fff1e 	bx	lr

00004624 <fork>:
    4624:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    4628:	e1a04003 	mov	r4, r3
    462c:	e1a03002 	mov	r3, r2
    4630:	e1a02001 	mov	r2, r1
    4634:	e1a01000 	mov	r1, r0
    4638:	e3a00001 	mov	r0, #1
    463c:	ef000000 	svc	0x00000000
    4640:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    4644:	e12fff1e 	bx	lr

00004648 <exit>:
    4648:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    464c:	e1a04003 	mov	r4, r3
    4650:	e1a03002 	mov	r3, r2
    4654:	e1a02001 	mov	r2, r1
    4658:	e1a01000 	mov	r1, r0
    465c:	e3a00002 	mov	r0, #2
    4660:	ef000000 	svc	0x00000000
    4664:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    4668:	e12fff1e 	bx	lr

0000466c <wait>:
    466c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    4670:	e1a04003 	mov	r4, r3
    4674:	e1a03002 	mov	r3, r2
    4678:	e1a02001 	mov	r2, r1
    467c:	e1a01000 	mov	r1, r0
    4680:	e3a00003 	mov	r0, #3
    4684:	ef000000 	svc	0x00000000
    4688:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    468c:	e12fff1e 	bx	lr

00004690 <pipe>:
    4690:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    4694:	e1a04003 	mov	r4, r3
    4698:	e1a03002 	mov	r3, r2
    469c:	e1a02001 	mov	r2, r1
    46a0:	e1a01000 	mov	r1, r0
    46a4:	e3a00004 	mov	r0, #4
    46a8:	ef000000 	svc	0x00000000
    46ac:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    46b0:	e12fff1e 	bx	lr

000046b4 <read>:
    46b4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    46b8:	e1a04003 	mov	r4, r3
    46bc:	e1a03002 	mov	r3, r2
    46c0:	e1a02001 	mov	r2, r1
    46c4:	e1a01000 	mov	r1, r0
    46c8:	e3a00005 	mov	r0, #5
    46cc:	ef000000 	svc	0x00000000
    46d0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    46d4:	e12fff1e 	bx	lr

000046d8 <write>:
    46d8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    46dc:	e1a04003 	mov	r4, r3
    46e0:	e1a03002 	mov	r3, r2
    46e4:	e1a02001 	mov	r2, r1
    46e8:	e1a01000 	mov	r1, r0
    46ec:	e3a00010 	mov	r0, #16
    46f0:	ef000000 	svc	0x00000000
    46f4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    46f8:	e12fff1e 	bx	lr

000046fc <close>:
    46fc:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    4700:	e1a04003 	mov	r4, r3
    4704:	e1a03002 	mov	r3, r2
    4708:	e1a02001 	mov	r2, r1
    470c:	e1a01000 	mov	r1, r0
    4710:	e3a00015 	mov	r0, #21
    4714:	ef000000 	svc	0x00000000
    4718:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    471c:	e12fff1e 	bx	lr

00004720 <kill>:
    4720:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    4724:	e1a04003 	mov	r4, r3
    4728:	e1a03002 	mov	r3, r2
    472c:	e1a02001 	mov	r2, r1
    4730:	e1a01000 	mov	r1, r0
    4734:	e3a00006 	mov	r0, #6
    4738:	ef000000 	svc	0x00000000
    473c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    4740:	e12fff1e 	bx	lr

00004744 <exec>:
    4744:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    4748:	e1a04003 	mov	r4, r3
    474c:	e1a03002 	mov	r3, r2
    4750:	e1a02001 	mov	r2, r1
    4754:	e1a01000 	mov	r1, r0
    4758:	e3a00007 	mov	r0, #7
    475c:	ef000000 	svc	0x00000000
    4760:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    4764:	e12fff1e 	bx	lr

00004768 <open>:
    4768:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    476c:	e1a04003 	mov	r4, r3
    4770:	e1a03002 	mov	r3, r2
    4774:	e1a02001 	mov	r2, r1
    4778:	e1a01000 	mov	r1, r0
    477c:	e3a0000f 	mov	r0, #15
    4780:	ef000000 	svc	0x00000000
    4784:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    4788:	e12fff1e 	bx	lr

0000478c <mknod>:
    478c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    4790:	e1a04003 	mov	r4, r3
    4794:	e1a03002 	mov	r3, r2
    4798:	e1a02001 	mov	r2, r1
    479c:	e1a01000 	mov	r1, r0
    47a0:	e3a00011 	mov	r0, #17
    47a4:	ef000000 	svc	0x00000000
    47a8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    47ac:	e12fff1e 	bx	lr

000047b0 <unlink>:
    47b0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    47b4:	e1a04003 	mov	r4, r3
    47b8:	e1a03002 	mov	r3, r2
    47bc:	e1a02001 	mov	r2, r1
    47c0:	e1a01000 	mov	r1, r0
    47c4:	e3a00012 	mov	r0, #18
    47c8:	ef000000 	svc	0x00000000
    47cc:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    47d0:	e12fff1e 	bx	lr

000047d4 <fstat>:
    47d4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    47d8:	e1a04003 	mov	r4, r3
    47dc:	e1a03002 	mov	r3, r2
    47e0:	e1a02001 	mov	r2, r1
    47e4:	e1a01000 	mov	r1, r0
    47e8:	e3a00008 	mov	r0, #8
    47ec:	ef000000 	svc	0x00000000
    47f0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    47f4:	e12fff1e 	bx	lr

000047f8 <link>:
    47f8:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    47fc:	e1a04003 	mov	r4, r3
    4800:	e1a03002 	mov	r3, r2
    4804:	e1a02001 	mov	r2, r1
    4808:	e1a01000 	mov	r1, r0
    480c:	e3a00013 	mov	r0, #19
    4810:	ef000000 	svc	0x00000000
    4814:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    4818:	e12fff1e 	bx	lr

0000481c <mkdir>:
    481c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    4820:	e1a04003 	mov	r4, r3
    4824:	e1a03002 	mov	r3, r2
    4828:	e1a02001 	mov	r2, r1
    482c:	e1a01000 	mov	r1, r0
    4830:	e3a00014 	mov	r0, #20
    4834:	ef000000 	svc	0x00000000
    4838:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    483c:	e12fff1e 	bx	lr

00004840 <chdir>:
    4840:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    4844:	e1a04003 	mov	r4, r3
    4848:	e1a03002 	mov	r3, r2
    484c:	e1a02001 	mov	r2, r1
    4850:	e1a01000 	mov	r1, r0
    4854:	e3a00009 	mov	r0, #9
    4858:	ef000000 	svc	0x00000000
    485c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    4860:	e12fff1e 	bx	lr

00004864 <dup>:
    4864:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    4868:	e1a04003 	mov	r4, r3
    486c:	e1a03002 	mov	r3, r2
    4870:	e1a02001 	mov	r2, r1
    4874:	e1a01000 	mov	r1, r0
    4878:	e3a0000a 	mov	r0, #10
    487c:	ef000000 	svc	0x00000000
    4880:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    4884:	e12fff1e 	bx	lr

00004888 <getpid>:
    4888:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    488c:	e1a04003 	mov	r4, r3
    4890:	e1a03002 	mov	r3, r2
    4894:	e1a02001 	mov	r2, r1
    4898:	e1a01000 	mov	r1, r0
    489c:	e3a0000b 	mov	r0, #11
    48a0:	ef000000 	svc	0x00000000
    48a4:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    48a8:	e12fff1e 	bx	lr

000048ac <sbrk>:
    48ac:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    48b0:	e1a04003 	mov	r4, r3
    48b4:	e1a03002 	mov	r3, r2
    48b8:	e1a02001 	mov	r2, r1
    48bc:	e1a01000 	mov	r1, r0
    48c0:	e3a0000c 	mov	r0, #12
    48c4:	ef000000 	svc	0x00000000
    48c8:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    48cc:	e12fff1e 	bx	lr

000048d0 <sleep>:
    48d0:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    48d4:	e1a04003 	mov	r4, r3
    48d8:	e1a03002 	mov	r3, r2
    48dc:	e1a02001 	mov	r2, r1
    48e0:	e1a01000 	mov	r1, r0
    48e4:	e3a0000d 	mov	r0, #13
    48e8:	ef000000 	svc	0x00000000
    48ec:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    48f0:	e12fff1e 	bx	lr

000048f4 <uptime>:
    48f4:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    48f8:	e1a04003 	mov	r4, r3
    48fc:	e1a03002 	mov	r3, r2
    4900:	e1a02001 	mov	r2, r1
    4904:	e1a01000 	mov	r1, r0
    4908:	e3a0000e 	mov	r0, #14
    490c:	ef000000 	svc	0x00000000
    4910:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    4914:	e12fff1e 	bx	lr

00004918 <getprocinfo>:
    4918:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    491c:	e1a04003 	mov	r4, r3
    4920:	e1a03002 	mov	r3, r2
    4924:	e1a02001 	mov	r2, r1
    4928:	e1a01000 	mov	r1, r0
    492c:	e3a00019 	mov	r0, #25
    4930:	ef000000 	svc	0x00000000
    4934:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    4938:	e12fff1e 	bx	lr

0000493c <settickets>:
    493c:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    4940:	e1a04003 	mov	r4, r3
    4944:	e1a03002 	mov	r3, r2
    4948:	e1a02001 	mov	r2, r1
    494c:	e1a01000 	mov	r1, r0
    4950:	e3a00017 	mov	r0, #23
    4954:	ef000000 	svc	0x00000000
    4958:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    495c:	e12fff1e 	bx	lr

00004960 <getpinfo>:
    4960:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    4964:	e1a04003 	mov	r4, r3
    4968:	e1a03002 	mov	r3, r2
    496c:	e1a02001 	mov	r2, r1
    4970:	e1a01000 	mov	r1, r0
    4974:	e3a00016 	mov	r0, #22
    4978:	ef000000 	svc	0x00000000
    497c:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    4980:	e12fff1e 	bx	lr

00004984 <srand>:
    4984:	e52d4004 	push	{r4}		@ (str r4, [sp, #-4]!)
    4988:	e1a04003 	mov	r4, r3
    498c:	e1a03002 	mov	r3, r2
    4990:	e1a02001 	mov	r2, r1
    4994:	e1a01000 	mov	r1, r0
    4998:	e3a00018 	mov	r0, #24
    499c:	ef000000 	svc	0x00000000
    49a0:	e49d4004 	pop	{r4}		@ (ldr r4, [sp], #4)
    49a4:	e12fff1e 	bx	lr

000049a8 <putc>:
    49a8:	e92d4800 	push	{fp, lr}
    49ac:	e28db004 	add	fp, sp, #4
    49b0:	e24dd008 	sub	sp, sp, #8
    49b4:	e50b0008 	str	r0, [fp, #-8]
    49b8:	e1a03001 	mov	r3, r1
    49bc:	e54b3009 	strb	r3, [fp, #-9]
    49c0:	e24b3009 	sub	r3, fp, #9
    49c4:	e3a02001 	mov	r2, #1
    49c8:	e1a01003 	mov	r1, r3
    49cc:	e51b0008 	ldr	r0, [fp, #-8]
    49d0:	ebffff40 	bl	46d8 <write>
    49d4:	e1a00000 	nop			@ (mov r0, r0)
    49d8:	e24bd004 	sub	sp, fp, #4
    49dc:	e8bd8800 	pop	{fp, pc}

000049e0 <printint>:
    49e0:	e92d4800 	push	{fp, lr}
    49e4:	e28db004 	add	fp, sp, #4
    49e8:	e24dd030 	sub	sp, sp, #48	@ 0x30
    49ec:	e50b0028 	str	r0, [fp, #-40]	@ 0xffffffd8
    49f0:	e50b102c 	str	r1, [fp, #-44]	@ 0xffffffd4
    49f4:	e50b2030 	str	r2, [fp, #-48]	@ 0xffffffd0
    49f8:	e50b3034 	str	r3, [fp, #-52]	@ 0xffffffcc
    49fc:	e3a03000 	mov	r3, #0
    4a00:	e50b300c 	str	r3, [fp, #-12]
    4a04:	e51b3034 	ldr	r3, [fp, #-52]	@ 0xffffffcc
    4a08:	e3530000 	cmp	r3, #0
    4a0c:	0a000008 	beq	4a34 <printint+0x54>
    4a10:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    4a14:	e3530000 	cmp	r3, #0
    4a18:	aa000005 	bge	4a34 <printint+0x54>
    4a1c:	e3a03001 	mov	r3, #1
    4a20:	e50b300c 	str	r3, [fp, #-12]
    4a24:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    4a28:	e2633000 	rsb	r3, r3, #0
    4a2c:	e50b3010 	str	r3, [fp, #-16]
    4a30:	ea000001 	b	4a3c <printint+0x5c>
    4a34:	e51b302c 	ldr	r3, [fp, #-44]	@ 0xffffffd4
    4a38:	e50b3010 	str	r3, [fp, #-16]
    4a3c:	e3a03000 	mov	r3, #0
    4a40:	e50b3008 	str	r3, [fp, #-8]
    4a44:	e51b2030 	ldr	r2, [fp, #-48]	@ 0xffffffd0
    4a48:	e51b3010 	ldr	r3, [fp, #-16]
    4a4c:	e1a01002 	mov	r1, r2
    4a50:	e1a00003 	mov	r0, r3
    4a54:	eb0001d5 	bl	51b0 <__aeabi_uidivmod>
    4a58:	e1a03001 	mov	r3, r1
    4a5c:	e1a01003 	mov	r1, r3
    4a60:	e51b3008 	ldr	r3, [fp, #-8]
    4a64:	e2832001 	add	r2, r3, #1
    4a68:	e50b2008 	str	r2, [fp, #-8]
    4a6c:	e59f20a0 	ldr	r2, [pc, #160]	@ 4b14 <printint+0x134>
    4a70:	e7d22001 	ldrb	r2, [r2, r1]
    4a74:	e2433004 	sub	r3, r3, #4
    4a78:	e083300b 	add	r3, r3, fp
    4a7c:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
    4a80:	e51b3030 	ldr	r3, [fp, #-48]	@ 0xffffffd0
    4a84:	e1a01003 	mov	r1, r3
    4a88:	e51b0010 	ldr	r0, [fp, #-16]
    4a8c:	eb00018a 	bl	50bc <__udivsi3>
    4a90:	e1a03000 	mov	r3, r0
    4a94:	e50b3010 	str	r3, [fp, #-16]
    4a98:	e51b3010 	ldr	r3, [fp, #-16]
    4a9c:	e3530000 	cmp	r3, #0
    4aa0:	1affffe7 	bne	4a44 <printint+0x64>
    4aa4:	e51b300c 	ldr	r3, [fp, #-12]
    4aa8:	e3530000 	cmp	r3, #0
    4aac:	0a00000e 	beq	4aec <printint+0x10c>
    4ab0:	e51b3008 	ldr	r3, [fp, #-8]
    4ab4:	e2832001 	add	r2, r3, #1
    4ab8:	e50b2008 	str	r2, [fp, #-8]
    4abc:	e2433004 	sub	r3, r3, #4
    4ac0:	e083300b 	add	r3, r3, fp
    4ac4:	e3a0202d 	mov	r2, #45	@ 0x2d
    4ac8:	e543201c 	strb	r2, [r3, #-28]	@ 0xffffffe4
    4acc:	ea000006 	b	4aec <printint+0x10c>
    4ad0:	e24b2020 	sub	r2, fp, #32
    4ad4:	e51b3008 	ldr	r3, [fp, #-8]
    4ad8:	e0823003 	add	r3, r2, r3
    4adc:	e5d33000 	ldrb	r3, [r3]
    4ae0:	e1a01003 	mov	r1, r3
    4ae4:	e51b0028 	ldr	r0, [fp, #-40]	@ 0xffffffd8
    4ae8:	ebffffae 	bl	49a8 <putc>
    4aec:	e51b3008 	ldr	r3, [fp, #-8]
    4af0:	e2433001 	sub	r3, r3, #1
    4af4:	e50b3008 	str	r3, [fp, #-8]
    4af8:	e51b3008 	ldr	r3, [fp, #-8]
    4afc:	e3530000 	cmp	r3, #0
    4b00:	aafffff2 	bge	4ad0 <printint+0xf0>
    4b04:	e1a00000 	nop			@ (mov r0, r0)
    4b08:	e1a00000 	nop			@ (mov r0, r0)
    4b0c:	e24bd004 	sub	sp, fp, #4
    4b10:	e8bd8800 	pop	{fp, pc}
    4b14:	00006a28 	.word	0x00006a28

00004b18 <printf>:
    4b18:	e92d000e 	push	{r1, r2, r3}
    4b1c:	e92d4800 	push	{fp, lr}
    4b20:	e28db004 	add	fp, sp, #4
    4b24:	e24dd024 	sub	sp, sp, #36	@ 0x24
    4b28:	e50b0024 	str	r0, [fp, #-36]	@ 0xffffffdc
    4b2c:	e3a03000 	mov	r3, #0
    4b30:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    4b34:	e28b3008 	add	r3, fp, #8
    4b38:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    4b3c:	e3a03000 	mov	r3, #0
    4b40:	e50b3010 	str	r3, [fp, #-16]
    4b44:	ea000074 	b	4d1c <printf+0x204>
    4b48:	e59b2004 	ldr	r2, [fp, #4]
    4b4c:	e51b3010 	ldr	r3, [fp, #-16]
    4b50:	e0823003 	add	r3, r2, r3
    4b54:	e5d33000 	ldrb	r3, [r3]
    4b58:	e50b301c 	str	r3, [fp, #-28]	@ 0xffffffe4
    4b5c:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    4b60:	e3530000 	cmp	r3, #0
    4b64:	1a00000b 	bne	4b98 <printf+0x80>
    4b68:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    4b6c:	e3530025 	cmp	r3, #37	@ 0x25
    4b70:	1a000002 	bne	4b80 <printf+0x68>
    4b74:	e3a03025 	mov	r3, #37	@ 0x25
    4b78:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    4b7c:	ea000063 	b	4d10 <printf+0x1f8>
    4b80:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    4b84:	e6ef3073 	uxtb	r3, r3
    4b88:	e1a01003 	mov	r1, r3
    4b8c:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    4b90:	ebffff84 	bl	49a8 <putc>
    4b94:	ea00005d 	b	4d10 <printf+0x1f8>
    4b98:	e51b3014 	ldr	r3, [fp, #-20]	@ 0xffffffec
    4b9c:	e3530025 	cmp	r3, #37	@ 0x25
    4ba0:	1a00005a 	bne	4d10 <printf+0x1f8>
    4ba4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    4ba8:	e3530064 	cmp	r3, #100	@ 0x64
    4bac:	1a00000a 	bne	4bdc <printf+0xc4>
    4bb0:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    4bb4:	e5933000 	ldr	r3, [r3]
    4bb8:	e1a01003 	mov	r1, r3
    4bbc:	e3a03001 	mov	r3, #1
    4bc0:	e3a0200a 	mov	r2, #10
    4bc4:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    4bc8:	ebffff84 	bl	49e0 <printint>
    4bcc:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    4bd0:	e2833004 	add	r3, r3, #4
    4bd4:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    4bd8:	ea00004a 	b	4d08 <printf+0x1f0>
    4bdc:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    4be0:	e3530078 	cmp	r3, #120	@ 0x78
    4be4:	0a000002 	beq	4bf4 <printf+0xdc>
    4be8:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    4bec:	e3530070 	cmp	r3, #112	@ 0x70
    4bf0:	1a00000a 	bne	4c20 <printf+0x108>
    4bf4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    4bf8:	e5933000 	ldr	r3, [r3]
    4bfc:	e1a01003 	mov	r1, r3
    4c00:	e3a03000 	mov	r3, #0
    4c04:	e3a02010 	mov	r2, #16
    4c08:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    4c0c:	ebffff73 	bl	49e0 <printint>
    4c10:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    4c14:	e2833004 	add	r3, r3, #4
    4c18:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    4c1c:	ea000039 	b	4d08 <printf+0x1f0>
    4c20:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    4c24:	e3530073 	cmp	r3, #115	@ 0x73
    4c28:	1a000018 	bne	4c90 <printf+0x178>
    4c2c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    4c30:	e5933000 	ldr	r3, [r3]
    4c34:	e50b300c 	str	r3, [fp, #-12]
    4c38:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    4c3c:	e2833004 	add	r3, r3, #4
    4c40:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    4c44:	e51b300c 	ldr	r3, [fp, #-12]
    4c48:	e3530000 	cmp	r3, #0
    4c4c:	1a00000a 	bne	4c7c <printf+0x164>
    4c50:	e59f30f4 	ldr	r3, [pc, #244]	@ 4d4c <printf+0x234>
    4c54:	e50b300c 	str	r3, [fp, #-12]
    4c58:	ea000007 	b	4c7c <printf+0x164>
    4c5c:	e51b300c 	ldr	r3, [fp, #-12]
    4c60:	e5d33000 	ldrb	r3, [r3]
    4c64:	e1a01003 	mov	r1, r3
    4c68:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    4c6c:	ebffff4d 	bl	49a8 <putc>
    4c70:	e51b300c 	ldr	r3, [fp, #-12]
    4c74:	e2833001 	add	r3, r3, #1
    4c78:	e50b300c 	str	r3, [fp, #-12]
    4c7c:	e51b300c 	ldr	r3, [fp, #-12]
    4c80:	e5d33000 	ldrb	r3, [r3]
    4c84:	e3530000 	cmp	r3, #0
    4c88:	1afffff3 	bne	4c5c <printf+0x144>
    4c8c:	ea00001d 	b	4d08 <printf+0x1f0>
    4c90:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    4c94:	e3530063 	cmp	r3, #99	@ 0x63
    4c98:	1a000009 	bne	4cc4 <printf+0x1ac>
    4c9c:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    4ca0:	e5933000 	ldr	r3, [r3]
    4ca4:	e6ef3073 	uxtb	r3, r3
    4ca8:	e1a01003 	mov	r1, r3
    4cac:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    4cb0:	ebffff3c 	bl	49a8 <putc>
    4cb4:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    4cb8:	e2833004 	add	r3, r3, #4
    4cbc:	e50b3018 	str	r3, [fp, #-24]	@ 0xffffffe8
    4cc0:	ea000010 	b	4d08 <printf+0x1f0>
    4cc4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    4cc8:	e3530025 	cmp	r3, #37	@ 0x25
    4ccc:	1a000005 	bne	4ce8 <printf+0x1d0>
    4cd0:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    4cd4:	e6ef3073 	uxtb	r3, r3
    4cd8:	e1a01003 	mov	r1, r3
    4cdc:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    4ce0:	ebffff30 	bl	49a8 <putc>
    4ce4:	ea000007 	b	4d08 <printf+0x1f0>
    4ce8:	e3a01025 	mov	r1, #37	@ 0x25
    4cec:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    4cf0:	ebffff2c 	bl	49a8 <putc>
    4cf4:	e51b301c 	ldr	r3, [fp, #-28]	@ 0xffffffe4
    4cf8:	e6ef3073 	uxtb	r3, r3
    4cfc:	e1a01003 	mov	r1, r3
    4d00:	e51b0024 	ldr	r0, [fp, #-36]	@ 0xffffffdc
    4d04:	ebffff27 	bl	49a8 <putc>
    4d08:	e3a03000 	mov	r3, #0
    4d0c:	e50b3014 	str	r3, [fp, #-20]	@ 0xffffffec
    4d10:	e51b3010 	ldr	r3, [fp, #-16]
    4d14:	e2833001 	add	r3, r3, #1
    4d18:	e50b3010 	str	r3, [fp, #-16]
    4d1c:	e59b2004 	ldr	r2, [fp, #4]
    4d20:	e51b3010 	ldr	r3, [fp, #-16]
    4d24:	e0823003 	add	r3, r2, r3
    4d28:	e5d33000 	ldrb	r3, [r3]
    4d2c:	e3530000 	cmp	r3, #0
    4d30:	1affff84 	bne	4b48 <printf+0x30>
    4d34:	e1a00000 	nop			@ (mov r0, r0)
    4d38:	e1a00000 	nop			@ (mov r0, r0)
    4d3c:	e24bd004 	sub	sp, fp, #4
    4d40:	e8bd4800 	pop	{fp, lr}
    4d44:	e28dd00c 	add	sp, sp, #12
    4d48:	e12fff1e 	bx	lr
    4d4c:	00006a04 	.word	0x00006a04

00004d50 <free>:
    4d50:	e52db004 	push	{fp}		@ (str fp, [sp, #-4]!)
    4d54:	e28db000 	add	fp, sp, #0
    4d58:	e24dd014 	sub	sp, sp, #20
    4d5c:	e50b0010 	str	r0, [fp, #-16]
    4d60:	e51b3010 	ldr	r3, [fp, #-16]
    4d64:	e2433008 	sub	r3, r3, #8
    4d68:	e50b300c 	str	r3, [fp, #-12]
    4d6c:	e59f3154 	ldr	r3, [pc, #340]	@ 4ec8 <free+0x178>
    4d70:	e5933000 	ldr	r3, [r3]
    4d74:	e50b3008 	str	r3, [fp, #-8]
    4d78:	ea000010 	b	4dc0 <free+0x70>
    4d7c:	e51b3008 	ldr	r3, [fp, #-8]
    4d80:	e5933000 	ldr	r3, [r3]
    4d84:	e51b2008 	ldr	r2, [fp, #-8]
    4d88:	e1520003 	cmp	r2, r3
    4d8c:	3a000008 	bcc	4db4 <free+0x64>
    4d90:	e51b200c 	ldr	r2, [fp, #-12]
    4d94:	e51b3008 	ldr	r3, [fp, #-8]
    4d98:	e1520003 	cmp	r2, r3
    4d9c:	8a000010 	bhi	4de4 <free+0x94>
    4da0:	e51b3008 	ldr	r3, [fp, #-8]
    4da4:	e5933000 	ldr	r3, [r3]
    4da8:	e51b200c 	ldr	r2, [fp, #-12]
    4dac:	e1520003 	cmp	r2, r3
    4db0:	3a00000b 	bcc	4de4 <free+0x94>
    4db4:	e51b3008 	ldr	r3, [fp, #-8]
    4db8:	e5933000 	ldr	r3, [r3]
    4dbc:	e50b3008 	str	r3, [fp, #-8]
    4dc0:	e51b200c 	ldr	r2, [fp, #-12]
    4dc4:	e51b3008 	ldr	r3, [fp, #-8]
    4dc8:	e1520003 	cmp	r2, r3
    4dcc:	9affffea 	bls	4d7c <free+0x2c>
    4dd0:	e51b3008 	ldr	r3, [fp, #-8]
    4dd4:	e5933000 	ldr	r3, [r3]
    4dd8:	e51b200c 	ldr	r2, [fp, #-12]
    4ddc:	e1520003 	cmp	r2, r3
    4de0:	2affffe5 	bcs	4d7c <free+0x2c>
    4de4:	e51b300c 	ldr	r3, [fp, #-12]
    4de8:	e5933004 	ldr	r3, [r3, #4]
    4dec:	e1a03183 	lsl	r3, r3, #3
    4df0:	e51b200c 	ldr	r2, [fp, #-12]
    4df4:	e0822003 	add	r2, r2, r3
    4df8:	e51b3008 	ldr	r3, [fp, #-8]
    4dfc:	e5933000 	ldr	r3, [r3]
    4e00:	e1520003 	cmp	r2, r3
    4e04:	1a00000d 	bne	4e40 <free+0xf0>
    4e08:	e51b300c 	ldr	r3, [fp, #-12]
    4e0c:	e5932004 	ldr	r2, [r3, #4]
    4e10:	e51b3008 	ldr	r3, [fp, #-8]
    4e14:	e5933000 	ldr	r3, [r3]
    4e18:	e5933004 	ldr	r3, [r3, #4]
    4e1c:	e0822003 	add	r2, r2, r3
    4e20:	e51b300c 	ldr	r3, [fp, #-12]
    4e24:	e5832004 	str	r2, [r3, #4]
    4e28:	e51b3008 	ldr	r3, [fp, #-8]
    4e2c:	e5933000 	ldr	r3, [r3]
    4e30:	e5932000 	ldr	r2, [r3]
    4e34:	e51b300c 	ldr	r3, [fp, #-12]
    4e38:	e5832000 	str	r2, [r3]
    4e3c:	ea000003 	b	4e50 <free+0x100>
    4e40:	e51b3008 	ldr	r3, [fp, #-8]
    4e44:	e5932000 	ldr	r2, [r3]
    4e48:	e51b300c 	ldr	r3, [fp, #-12]
    4e4c:	e5832000 	str	r2, [r3]
    4e50:	e51b3008 	ldr	r3, [fp, #-8]
    4e54:	e5933004 	ldr	r3, [r3, #4]
    4e58:	e1a03183 	lsl	r3, r3, #3
    4e5c:	e51b2008 	ldr	r2, [fp, #-8]
    4e60:	e0823003 	add	r3, r2, r3
    4e64:	e51b200c 	ldr	r2, [fp, #-12]
    4e68:	e1520003 	cmp	r2, r3
    4e6c:	1a00000b 	bne	4ea0 <free+0x150>
    4e70:	e51b3008 	ldr	r3, [fp, #-8]
    4e74:	e5932004 	ldr	r2, [r3, #4]
    4e78:	e51b300c 	ldr	r3, [fp, #-12]
    4e7c:	e5933004 	ldr	r3, [r3, #4]
    4e80:	e0822003 	add	r2, r2, r3
    4e84:	e51b3008 	ldr	r3, [fp, #-8]
    4e88:	e5832004 	str	r2, [r3, #4]
    4e8c:	e51b300c 	ldr	r3, [fp, #-12]
    4e90:	e5932000 	ldr	r2, [r3]
    4e94:	e51b3008 	ldr	r3, [fp, #-8]
    4e98:	e5832000 	str	r2, [r3]
    4e9c:	ea000002 	b	4eac <free+0x15c>
    4ea0:	e51b3008 	ldr	r3, [fp, #-8]
    4ea4:	e51b200c 	ldr	r2, [fp, #-12]
    4ea8:	e5832000 	str	r2, [r3]
    4eac:	e59f2014 	ldr	r2, [pc, #20]	@ 4ec8 <free+0x178>
    4eb0:	e51b3008 	ldr	r3, [fp, #-8]
    4eb4:	e5823000 	str	r3, [r2]
    4eb8:	e1a00000 	nop			@ (mov r0, r0)
    4ebc:	e28bd000 	add	sp, fp, #0
    4ec0:	e49db004 	pop	{fp}		@ (ldr fp, [sp], #4)
    4ec4:	e12fff1e 	bx	lr
    4ec8:	0000b1d8 	.word	0x0000b1d8

00004ecc <morecore>:
    4ecc:	e92d4800 	push	{fp, lr}
    4ed0:	e28db004 	add	fp, sp, #4
    4ed4:	e24dd010 	sub	sp, sp, #16
    4ed8:	e50b0010 	str	r0, [fp, #-16]
    4edc:	e51b3010 	ldr	r3, [fp, #-16]
    4ee0:	e3530a01 	cmp	r3, #4096	@ 0x1000
    4ee4:	2a000001 	bcs	4ef0 <morecore+0x24>
    4ee8:	e3a03a01 	mov	r3, #4096	@ 0x1000
    4eec:	e50b3010 	str	r3, [fp, #-16]
    4ef0:	e51b3010 	ldr	r3, [fp, #-16]
    4ef4:	e1a03183 	lsl	r3, r3, #3
    4ef8:	e1a00003 	mov	r0, r3
    4efc:	ebfffe6a 	bl	48ac <sbrk>
    4f00:	e50b0008 	str	r0, [fp, #-8]
    4f04:	e51b3008 	ldr	r3, [fp, #-8]
    4f08:	e3730001 	cmn	r3, #1
    4f0c:	1a000001 	bne	4f18 <morecore+0x4c>
    4f10:	e3a03000 	mov	r3, #0
    4f14:	ea00000a 	b	4f44 <morecore+0x78>
    4f18:	e51b3008 	ldr	r3, [fp, #-8]
    4f1c:	e50b300c 	str	r3, [fp, #-12]
    4f20:	e51b300c 	ldr	r3, [fp, #-12]
    4f24:	e51b2010 	ldr	r2, [fp, #-16]
    4f28:	e5832004 	str	r2, [r3, #4]
    4f2c:	e51b300c 	ldr	r3, [fp, #-12]
    4f30:	e2833008 	add	r3, r3, #8
    4f34:	e1a00003 	mov	r0, r3
    4f38:	ebffff84 	bl	4d50 <free>
    4f3c:	e59f300c 	ldr	r3, [pc, #12]	@ 4f50 <morecore+0x84>
    4f40:	e5933000 	ldr	r3, [r3]
    4f44:	e1a00003 	mov	r0, r3
    4f48:	e24bd004 	sub	sp, fp, #4
    4f4c:	e8bd8800 	pop	{fp, pc}
    4f50:	0000b1d8 	.word	0x0000b1d8

00004f54 <malloc>:
    4f54:	e92d4800 	push	{fp, lr}
    4f58:	e28db004 	add	fp, sp, #4
    4f5c:	e24dd018 	sub	sp, sp, #24
    4f60:	e50b0018 	str	r0, [fp, #-24]	@ 0xffffffe8
    4f64:	e51b3018 	ldr	r3, [fp, #-24]	@ 0xffffffe8
    4f68:	e2833007 	add	r3, r3, #7
    4f6c:	e1a031a3 	lsr	r3, r3, #3
    4f70:	e2833001 	add	r3, r3, #1
    4f74:	e50b3010 	str	r3, [fp, #-16]
    4f78:	e59f3134 	ldr	r3, [pc, #308]	@ 50b4 <malloc+0x160>
    4f7c:	e5933000 	ldr	r3, [r3]
    4f80:	e50b300c 	str	r3, [fp, #-12]
    4f84:	e51b300c 	ldr	r3, [fp, #-12]
    4f88:	e3530000 	cmp	r3, #0
    4f8c:	1a00000b 	bne	4fc0 <malloc+0x6c>
    4f90:	e59f3120 	ldr	r3, [pc, #288]	@ 50b8 <malloc+0x164>
    4f94:	e50b300c 	str	r3, [fp, #-12]
    4f98:	e59f2114 	ldr	r2, [pc, #276]	@ 50b4 <malloc+0x160>
    4f9c:	e51b300c 	ldr	r3, [fp, #-12]
    4fa0:	e5823000 	str	r3, [r2]
    4fa4:	e59f3108 	ldr	r3, [pc, #264]	@ 50b4 <malloc+0x160>
    4fa8:	e5933000 	ldr	r3, [r3]
    4fac:	e59f2104 	ldr	r2, [pc, #260]	@ 50b8 <malloc+0x164>
    4fb0:	e5823000 	str	r3, [r2]
    4fb4:	e59f30fc 	ldr	r3, [pc, #252]	@ 50b8 <malloc+0x164>
    4fb8:	e3a02000 	mov	r2, #0
    4fbc:	e5832004 	str	r2, [r3, #4]
    4fc0:	e51b300c 	ldr	r3, [fp, #-12]
    4fc4:	e5933000 	ldr	r3, [r3]
    4fc8:	e50b3008 	str	r3, [fp, #-8]
    4fcc:	e51b3008 	ldr	r3, [fp, #-8]
    4fd0:	e5933004 	ldr	r3, [r3, #4]
    4fd4:	e51b2010 	ldr	r2, [fp, #-16]
    4fd8:	e1520003 	cmp	r2, r3
    4fdc:	8a00001e 	bhi	505c <malloc+0x108>
    4fe0:	e51b3008 	ldr	r3, [fp, #-8]
    4fe4:	e5933004 	ldr	r3, [r3, #4]
    4fe8:	e51b2010 	ldr	r2, [fp, #-16]
    4fec:	e1520003 	cmp	r2, r3
    4ff0:	1a000004 	bne	5008 <malloc+0xb4>
    4ff4:	e51b3008 	ldr	r3, [fp, #-8]
    4ff8:	e5932000 	ldr	r2, [r3]
    4ffc:	e51b300c 	ldr	r3, [fp, #-12]
    5000:	e5832000 	str	r2, [r3]
    5004:	ea00000e 	b	5044 <malloc+0xf0>
    5008:	e51b3008 	ldr	r3, [fp, #-8]
    500c:	e5932004 	ldr	r2, [r3, #4]
    5010:	e51b3010 	ldr	r3, [fp, #-16]
    5014:	e0422003 	sub	r2, r2, r3
    5018:	e51b3008 	ldr	r3, [fp, #-8]
    501c:	e5832004 	str	r2, [r3, #4]
    5020:	e51b3008 	ldr	r3, [fp, #-8]
    5024:	e5933004 	ldr	r3, [r3, #4]
    5028:	e1a03183 	lsl	r3, r3, #3
    502c:	e51b2008 	ldr	r2, [fp, #-8]
    5030:	e0823003 	add	r3, r2, r3
    5034:	e50b3008 	str	r3, [fp, #-8]
    5038:	e51b3008 	ldr	r3, [fp, #-8]
    503c:	e51b2010 	ldr	r2, [fp, #-16]
    5040:	e5832004 	str	r2, [r3, #4]
    5044:	e59f2068 	ldr	r2, [pc, #104]	@ 50b4 <malloc+0x160>
    5048:	e51b300c 	ldr	r3, [fp, #-12]
    504c:	e5823000 	str	r3, [r2]
    5050:	e51b3008 	ldr	r3, [fp, #-8]
    5054:	e2833008 	add	r3, r3, #8
    5058:	ea000012 	b	50a8 <malloc+0x154>
    505c:	e59f3050 	ldr	r3, [pc, #80]	@ 50b4 <malloc+0x160>
    5060:	e5933000 	ldr	r3, [r3]
    5064:	e51b2008 	ldr	r2, [fp, #-8]
    5068:	e1520003 	cmp	r2, r3
    506c:	1a000007 	bne	5090 <malloc+0x13c>
    5070:	e51b0010 	ldr	r0, [fp, #-16]
    5074:	ebffff94 	bl	4ecc <morecore>
    5078:	e50b0008 	str	r0, [fp, #-8]
    507c:	e51b3008 	ldr	r3, [fp, #-8]
    5080:	e3530000 	cmp	r3, #0
    5084:	1a000001 	bne	5090 <malloc+0x13c>
    5088:	e3a03000 	mov	r3, #0
    508c:	ea000005 	b	50a8 <malloc+0x154>
    5090:	e51b3008 	ldr	r3, [fp, #-8]
    5094:	e50b300c 	str	r3, [fp, #-12]
    5098:	e51b3008 	ldr	r3, [fp, #-8]
    509c:	e5933000 	ldr	r3, [r3]
    50a0:	e50b3008 	str	r3, [fp, #-8]
    50a4:	eaffffc8 	b	4fcc <malloc+0x78>
    50a8:	e1a00003 	mov	r0, r3
    50ac:	e24bd004 	sub	sp, fp, #4
    50b0:	e8bd8800 	pop	{fp, pc}
    50b4:	0000b1d8 	.word	0x0000b1d8
    50b8:	0000b1d0 	.word	0x0000b1d0

000050bc <__udivsi3>:
    50bc:	e2512001 	subs	r2, r1, #1
    50c0:	012fff1e 	bxeq	lr
    50c4:	3a000036 	bcc	51a4 <__udivsi3+0xe8>
    50c8:	e1500001 	cmp	r0, r1
    50cc:	9a000022 	bls	515c <__udivsi3+0xa0>
    50d0:	e1110002 	tst	r1, r2
    50d4:	0a000023 	beq	5168 <__udivsi3+0xac>
    50d8:	e311020e 	tst	r1, #-536870912	@ 0xe0000000
    50dc:	01a01181 	lsleq	r1, r1, #3
    50e0:	03a03008 	moveq	r3, #8
    50e4:	13a03001 	movne	r3, #1
    50e8:	e3510201 	cmp	r1, #268435456	@ 0x10000000
    50ec:	31510000 	cmpcc	r1, r0
    50f0:	31a01201 	lslcc	r1, r1, #4
    50f4:	31a03203 	lslcc	r3, r3, #4
    50f8:	3afffffa 	bcc	50e8 <__udivsi3+0x2c>
    50fc:	e3510102 	cmp	r1, #-2147483648	@ 0x80000000
    5100:	31510000 	cmpcc	r1, r0
    5104:	31a01081 	lslcc	r1, r1, #1
    5108:	31a03083 	lslcc	r3, r3, #1
    510c:	3afffffa 	bcc	50fc <__udivsi3+0x40>
    5110:	e3a02000 	mov	r2, #0
    5114:	e1500001 	cmp	r0, r1
    5118:	20400001 	subcs	r0, r0, r1
    511c:	21822003 	orrcs	r2, r2, r3
    5120:	e15000a1 	cmp	r0, r1, lsr #1
    5124:	204000a1 	subcs	r0, r0, r1, lsr #1
    5128:	218220a3 	orrcs	r2, r2, r3, lsr #1
    512c:	e1500121 	cmp	r0, r1, lsr #2
    5130:	20400121 	subcs	r0, r0, r1, lsr #2
    5134:	21822123 	orrcs	r2, r2, r3, lsr #2
    5138:	e15001a1 	cmp	r0, r1, lsr #3
    513c:	204001a1 	subcs	r0, r0, r1, lsr #3
    5140:	218221a3 	orrcs	r2, r2, r3, lsr #3
    5144:	e3500000 	cmp	r0, #0
    5148:	11b03223 	lsrsne	r3, r3, #4
    514c:	11a01221 	lsrne	r1, r1, #4
    5150:	1affffef 	bne	5114 <__udivsi3+0x58>
    5154:	e1a00002 	mov	r0, r2
    5158:	e12fff1e 	bx	lr
    515c:	03a00001 	moveq	r0, #1
    5160:	13a00000 	movne	r0, #0
    5164:	e12fff1e 	bx	lr
    5168:	e3510801 	cmp	r1, #65536	@ 0x10000
    516c:	21a01821 	lsrcs	r1, r1, #16
    5170:	23a02010 	movcs	r2, #16
    5174:	33a02000 	movcc	r2, #0
    5178:	e3510c01 	cmp	r1, #256	@ 0x100
    517c:	21a01421 	lsrcs	r1, r1, #8
    5180:	22822008 	addcs	r2, r2, #8
    5184:	e3510010 	cmp	r1, #16
    5188:	21a01221 	lsrcs	r1, r1, #4
    518c:	22822004 	addcs	r2, r2, #4
    5190:	e3510004 	cmp	r1, #4
    5194:	82822003 	addhi	r2, r2, #3
    5198:	908220a1 	addls	r2, r2, r1, lsr #1
    519c:	e1a00230 	lsr	r0, r0, r2
    51a0:	e12fff1e 	bx	lr
    51a4:	e3500000 	cmp	r0, #0
    51a8:	13e00000 	mvnne	r0, #0
    51ac:	ea000007 	b	51d0 <__aeabi_idiv0>

000051b0 <__aeabi_uidivmod>:
    51b0:	e3510000 	cmp	r1, #0
    51b4:	0afffffa 	beq	51a4 <__udivsi3+0xe8>
    51b8:	e92d4003 	push	{r0, r1, lr}
    51bc:	ebffffbe 	bl	50bc <__udivsi3>
    51c0:	e8bd4006 	pop	{r1, r2, lr}
    51c4:	e0030092 	mul	r3, r2, r0
    51c8:	e0411003 	sub	r1, r1, r3
    51cc:	e12fff1e 	bx	lr

000051d0 <__aeabi_idiv0>:
    51d0:	e12fff1e 	bx	lr
