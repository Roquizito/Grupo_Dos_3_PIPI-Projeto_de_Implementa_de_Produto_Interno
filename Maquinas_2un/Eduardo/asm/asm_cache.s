
matmul_cache:     file format elf64-x86-64


Disassembly of section .init:

0000000000001000 <_init>:
    1000:	f3 0f 1e fa          	endbr64
    1004:	48 83 ec 08          	sub    rsp,0x8
    1008:	48 8b 05 d9 2f 00 00 	mov    rax,QWORD PTR [rip+0x2fd9]        # 3fe8 <__gmon_start__>
    100f:	48 85 c0             	test   rax,rax
    1012:	74 02                	je     1016 <_init+0x16>
    1014:	ff d0                	call   rax
    1016:	48 83 c4 08          	add    rsp,0x8
    101a:	c3                   	ret

Disassembly of section .plt:

0000000000001020 <.plt>:
    1020:	ff 35 5a 2f 00 00    	push   QWORD PTR [rip+0x2f5a]        # 3f80 <_GLOBAL_OFFSET_TABLE_+0x8>
    1026:	ff 25 5c 2f 00 00    	jmp    QWORD PTR [rip+0x2f5c]        # 3f88 <_GLOBAL_OFFSET_TABLE_+0x10>
    102c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    1030:	f3 0f 1e fa          	endbr64
    1034:	68 00 00 00 00       	push   0x0
    1039:	e9 e2 ff ff ff       	jmp    1020 <_init+0x20>
    103e:	66 90                	xchg   ax,ax
    1040:	f3 0f 1e fa          	endbr64
    1044:	68 01 00 00 00       	push   0x1
    1049:	e9 d2 ff ff ff       	jmp    1020 <_init+0x20>
    104e:	66 90                	xchg   ax,ax
    1050:	f3 0f 1e fa          	endbr64
    1054:	68 02 00 00 00       	push   0x2
    1059:	e9 c2 ff ff ff       	jmp    1020 <_init+0x20>
    105e:	66 90                	xchg   ax,ax
    1060:	f3 0f 1e fa          	endbr64
    1064:	68 03 00 00 00       	push   0x3
    1069:	e9 b2 ff ff ff       	jmp    1020 <_init+0x20>
    106e:	66 90                	xchg   ax,ax
    1070:	f3 0f 1e fa          	endbr64
    1074:	68 04 00 00 00       	push   0x4
    1079:	e9 a2 ff ff ff       	jmp    1020 <_init+0x20>
    107e:	66 90                	xchg   ax,ax
    1080:	f3 0f 1e fa          	endbr64
    1084:	68 05 00 00 00       	push   0x5
    1089:	e9 92 ff ff ff       	jmp    1020 <_init+0x20>
    108e:	66 90                	xchg   ax,ax
    1090:	f3 0f 1e fa          	endbr64
    1094:	68 06 00 00 00       	push   0x6
    1099:	e9 82 ff ff ff       	jmp    1020 <_init+0x20>
    109e:	66 90                	xchg   ax,ax
    10a0:	f3 0f 1e fa          	endbr64
    10a4:	68 07 00 00 00       	push   0x7
    10a9:	e9 72 ff ff ff       	jmp    1020 <_init+0x20>
    10ae:	66 90                	xchg   ax,ax
    10b0:	f3 0f 1e fa          	endbr64
    10b4:	68 08 00 00 00       	push   0x8
    10b9:	e9 62 ff ff ff       	jmp    1020 <_init+0x20>
    10be:	66 90                	xchg   ax,ax

Disassembly of section .plt.got:

00000000000010c0 <__cxa_finalize@plt>:
    10c0:	f3 0f 1e fa          	endbr64
    10c4:	ff 25 2e 2f 00 00    	jmp    QWORD PTR [rip+0x2f2e]        # 3ff8 <__cxa_finalize@GLIBC_2.2.5>
    10ca:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Disassembly of section .plt.sec:

00000000000010d0 <free@plt>:
    10d0:	f3 0f 1e fa          	endbr64
    10d4:	ff 25 b6 2e 00 00    	jmp    QWORD PTR [rip+0x2eb6]        # 3f90 <free@GLIBC_2.2.5>
    10da:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000010e0 <fread@plt>:
    10e0:	f3 0f 1e fa          	endbr64
    10e4:	ff 25 ae 2e 00 00    	jmp    QWORD PTR [rip+0x2eae]        # 3f98 <fread@GLIBC_2.2.5>
    10ea:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000010f0 <clock_gettime@plt>:
    10f0:	f3 0f 1e fa          	endbr64
    10f4:	ff 25 a6 2e 00 00    	jmp    QWORD PTR [rip+0x2ea6]        # 3fa0 <clock_gettime@GLIBC_2.17>
    10fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001100 <fclose@plt>:
    1100:	f3 0f 1e fa          	endbr64
    1104:	ff 25 9e 2e 00 00    	jmp    QWORD PTR [rip+0x2e9e]        # 3fa8 <fclose@GLIBC_2.2.5>
    110a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001110 <__stack_chk_fail@plt>:
    1110:	f3 0f 1e fa          	endbr64
    1114:	ff 25 96 2e 00 00    	jmp    QWORD PTR [rip+0x2e96]        # 3fb0 <__stack_chk_fail@GLIBC_2.4>
    111a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001120 <__printf_chk@plt>:
    1120:	f3 0f 1e fa          	endbr64
    1124:	ff 25 8e 2e 00 00    	jmp    QWORD PTR [rip+0x2e8e]        # 3fb8 <__printf_chk@GLIBC_2.3.4>
    112a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001130 <fopen@plt>:
    1130:	f3 0f 1e fa          	endbr64
    1134:	ff 25 86 2e 00 00    	jmp    QWORD PTR [rip+0x2e86]        # 3fc0 <fopen@GLIBC_2.2.5>
    113a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001140 <fwrite@plt>:
    1140:	f3 0f 1e fa          	endbr64
    1144:	ff 25 7e 2e 00 00    	jmp    QWORD PTR [rip+0x2e7e]        # 3fc8 <fwrite@GLIBC_2.2.5>
    114a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001150 <posix_memalign@plt>:
    1150:	f3 0f 1e fa          	endbr64
    1154:	ff 25 76 2e 00 00    	jmp    QWORD PTR [rip+0x2e76]        # 3fd0 <posix_memalign@GLIBC_2.2.5>
    115a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Disassembly of section .text:

0000000000001160 <main>:
    1160:	f3 0f 1e fa          	endbr64
    1164:	41 57                	push   r15
    1166:	41 56                	push   r14
    1168:	41 55                	push   r13
    116a:	41 54                	push   r12
    116c:	55                   	push   rbp
    116d:	53                   	push   rbx
    116e:	48 81 ec 98 01 00 00 	sub    rsp,0x198
    1175:	48 89 b4 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],rsi
    117c:	00 
    117d:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1184:	00 00 
    1186:	48 89 84 24 88 01 00 	mov    QWORD PTR [rsp+0x188],rax
    118d:	00 
    118e:	31 c0                	xor    eax,eax
    1190:	83 ff 04             	cmp    edi,0x4
    1193:	74 3b                	je     11d0 <main+0x70>
    1195:	c7 84 24 a4 00 00 00 	mov    DWORD PTR [rsp+0xa4],0x1
    119c:	01 00 00 00 
    11a0:	48 8b 84 24 88 01 00 	mov    rax,QWORD PTR [rsp+0x188]
    11a7:	00 
    11a8:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    11af:	00 00 
    11b1:	0f 85 60 0b 00 00    	jne    1d17 <main+0xbb7>
    11b7:	8b 84 24 a4 00 00 00 	mov    eax,DWORD PTR [rsp+0xa4]
    11be:	48 81 c4 98 01 00 00 	add    rsp,0x198
    11c5:	5b                   	pop    rbx
    11c6:	5d                   	pop    rbp
    11c7:	41 5c                	pop    r12
    11c9:	41 5d                	pop    r13
    11cb:	41 5e                	pop    r14
    11cd:	41 5f                	pop    r15
    11cf:	c3                   	ret
    11d0:	4c 8d b4 24 70 01 00 	lea    r14,[rsp+0x170]
    11d7:	00 
    11d8:	bf 01 00 00 00       	mov    edi,0x1
    11dd:	4c 89 f6             	mov    rsi,r14
    11e0:	e8 0b ff ff ff       	call   10f0 <clock_gettime@plt>
    11e5:	48 8b 9c 24 a8 00 00 	mov    rbx,QWORD PTR [rsp+0xa8]
    11ec:	00 
    11ed:	48 8d b4 24 50 01 00 	lea    rsi,[rsp+0x150]
    11f4:	00 
    11f5:	48 8d 94 24 58 01 00 	lea    rdx,[rsp+0x158]
    11fc:	00 
    11fd:	48 89 b4 24 f0 00 00 	mov    QWORD PTR [rsp+0xf0],rsi
    1204:	00 
    1205:	4c 8b bc 24 70 01 00 	mov    r15,QWORD PTR [rsp+0x170]
    120c:	00 
    120d:	48 8b ac 24 78 01 00 	mov    rbp,QWORD PTR [rsp+0x178]
    1214:	00 
    1215:	48 8b 7b 08          	mov    rdi,QWORD PTR [rbx+0x8]
    1219:	e8 62 0c 00 00       	call   1e80 <carregar_matriz>
    121e:	48 8b 7b 10          	mov    rdi,QWORD PTR [rbx+0x10]
    1222:	48 8d 94 24 68 01 00 	lea    rdx,[rsp+0x168]
    1229:	00 
    122a:	48 8d b4 24 60 01 00 	lea    rsi,[rsp+0x160]
    1231:	00 
    1232:	49 89 c5             	mov    r13,rax
    1235:	48 89 84 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rax
    123c:	00 
    123d:	48 89 94 24 f8 00 00 	mov    QWORD PTR [rsp+0xf8],rdx
    1244:	00 
    1245:	e8 36 0c 00 00       	call   1e80 <carregar_matriz>
    124a:	49 89 c4             	mov    r12,rax
    124d:	4d 85 ed             	test   r13,r13
    1250:	74 17                	je     1269 <main+0x109>
    1252:	48 85 c0             	test   rax,rax
    1255:	74 12                	je     1269 <main+0x109>
    1257:	48 8b 9c 24 58 01 00 	mov    rbx,QWORD PTR [rsp+0x158]
    125e:	00 
    125f:	48 3b 9c 24 60 01 00 	cmp    rbx,QWORD PTR [rsp+0x160]
    1266:	00 
    1267:	74 1a                	je     1283 <main+0x123>
    1269:	48 8b bc 24 98 00 00 	mov    rdi,QWORD PTR [rsp+0x98]
    1270:	00 
    1271:	e8 5a fe ff ff       	call   10d0 <free@plt>
    1276:	4c 89 e7             	mov    rdi,r12
    1279:	e8 52 fe ff ff       	call   10d0 <free@plt>
    127e:	e9 12 ff ff ff       	jmp    1195 <main+0x35>
    1283:	48 8b 94 24 50 01 00 	mov    rdx,QWORD PTR [rsp+0x150]
    128a:	00 
    128b:	48 0f af 94 24 68 01 	imul   rdx,QWORD PTR [rsp+0x168]
    1292:	00 00 
    1294:	31 c9                	xor    ecx,ecx
    1296:	be 40 00 00 00       	mov    esi,0x40
    129b:	4c 89 f7             	mov    rdi,r14
    129e:	48 89 8c 24 70 01 00 	mov    QWORD PTR [rsp+0x170],rcx
    12a5:	00 
    12a6:	48 c1 e2 02          	shl    rdx,0x2
    12aa:	e8 a1 fe ff ff       	call   1150 <posix_memalign@plt>
    12af:	89 84 24 a4 00 00 00 	mov    DWORD PTR [rsp+0xa4],eax
    12b6:	85 c0                	test   eax,eax
    12b8:	75 af                	jne    1269 <main+0x109>
    12ba:	4c 8b ac 24 70 01 00 	mov    r13,QWORD PTR [rsp+0x170]
    12c1:	00 
    12c2:	4d 85 ed             	test   r13,r13
    12c5:	74 a2                	je     1269 <main+0x109>
    12c7:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
    12cb:	4c 8b 94 24 50 01 00 	mov    r10,QWORD PTR [rsp+0x150]
    12d2:	00 
    12d3:	4c 0f af 94 24 68 01 	imul   r10,QWORD PTR [rsp+0x168]
    12da:	00 00 
    12dc:	c4 c1 e3 2a c7       	vcvtsi2sd xmm0,xmm3,r15
    12e1:	c4 e1 e3 2a cd       	vcvtsi2sd xmm1,xmm3,rbp
    12e6:	45 31 ff             	xor    r15d,r15d
    12e9:	c5 f9 13 84 24 b8 00 	vmovlpd QWORD PTR [rsp+0xb8],xmm0
    12f0:	00 00 
    12f2:	c5 f9 13 8c 24 c0 00 	vmovlpd QWORD PTR [rsp+0xc0],xmm1
    12f9:	00 00 
    12fb:	eb 0c                	jmp    1309 <main+0x1a9>
    12fd:	43 c7 44 bd 00 00 00 	mov    DWORD PTR [r13+r15*4+0x0],0x0
    1304:	00 00 
    1306:	49 ff c7             	inc    r15
    1309:	4d 39 fa             	cmp    r10,r15
    130c:	75 ef                	jne    12fd <main+0x19d>
    130e:	4c 89 f6             	mov    rsi,r14
    1311:	bf 01 00 00 00       	mov    edi,0x1
    1316:	e8 d5 fd ff ff       	call   10f0 <clock_gettime@plt>
    131b:	ba 20 00 00 00       	mov    edx,0x20
    1320:	c5 e8 57 d2          	vxorps xmm2,xmm2,xmm2
    1324:	c4 e1 eb 2a a4 24 70 	vcvtsi2sd xmm4,xmm2,QWORD PTR [rsp+0x170]
    132b:	01 00 00 
    132e:	c4 e1 eb 2a ac 24 78 	vcvtsi2sd xmm5,xmm2,QWORD PTR [rsp+0x178]
    1335:	01 00 00 
    1338:	c5 f9 13 a4 24 c8 00 	vmovlpd QWORD PTR [rsp+0xc8],xmm4
    133f:	00 00 
    1341:	c5 f9 13 ac 24 d0 00 	vmovlpd QWORD PTR [rsp+0xd0],xmm5
    1348:	00 00 
    134a:	48 6b f2 0c          	imul   rsi,rdx,0xc
    134e:	48 89 d0             	mov    rax,rdx
    1351:	48 83 c2 10          	add    rdx,0x10
    1355:	48 81 c6 c0 00 00 00 	add    rsi,0xc0
    135c:	48 0f af f2          	imul   rsi,rdx
    1360:	48 81 fe 00 00 06 00 	cmp    rsi,0x60000
    1367:	76 e1                	jbe    134a <main+0x1ea>
    1369:	bf 00 04 00 00       	mov    edi,0x400
    136e:	41 b8 10 00 00 00    	mov    r8d,0x10
    1374:	4c 89 f6             	mov    rsi,r14
    1377:	48 39 f8             	cmp    rax,rdi
    137a:	48 0f 47 c7          	cmova  rax,rdi
    137e:	bf 01 00 00 00       	mov    edi,0x1
    1383:	4c 39 c0             	cmp    rax,r8
    1386:	4c 0f 43 c0          	cmovae r8,rax
    138a:	4c 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],r8
    1391:	00 
    1392:	e8 59 fd ff ff       	call   10f0 <clock_gettime@plt>
    1397:	c5 c8 57 f6          	vxorps xmm6,xmm6,xmm6
    139b:	c4 61 cb 2a 84 24 78 	vcvtsi2sd xmm8,xmm6,QWORD PTR [rsp+0x178]
    13a2:	01 00 00 
    13a5:	c5 3b 59 05 9b 0c 00 	vmulsd xmm8,xmm8,QWORD PTR [rip+0xc9b]        # 2048 <_IO_stdin_used+0x48>
    13ac:	00 
    13ad:	4c 89 e8             	mov    rax,r13
    13b0:	4c 8d 0c 9d 00 00 00 	lea    r9,[rbx*4+0x0]
    13b7:	00 
    13b8:	31 d2                	xor    edx,edx
    13ba:	48 8b 8c 24 80 00 00 	mov    rcx,QWORD PTR [rsp+0x80]
    13c1:	00 
    13c2:	4c 8b bc 24 68 01 00 	mov    r15,QWORD PTR [rsp+0x168]
    13c9:	00 
    13ca:	4c 29 e0             	sub    rax,r12
    13cd:	4c 89 4c 24 70       	mov    QWORD PTR [rsp+0x70],r9
    13d2:	48 8b b4 24 50 01 00 	mov    rsi,QWORD PTR [rsp+0x150]
    13d9:	00 
    13da:	4c 89 b4 24 00 01 00 	mov    QWORD PTR [rsp+0x100],r14
    13e1:	00 
    13e2:	4d 89 e0             	mov    r8,r12
    13e5:	45 31 c9             	xor    r9d,r9d
    13e8:	4d 89 ec             	mov    r12,r13
    13eb:	48 89 94 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rdx
    13f2:	00 
    13f3:	48 89 94 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rdx
    13fa:	00 
    13fb:	49 89 c6             	mov    r14,rax
    13fe:	c4 e1 cb 2a bc 24 70 	vcvtsi2sd xmm7,xmm6,QWORD PTR [rsp+0x170]
    1405:	01 00 00 
    1408:	c4 e1 f9 7e fd       	vmovq  rbp,xmm7
    140d:	49 89 cb             	mov    r11,rcx
    1410:	48 0f af cb          	imul   rcx,rbx
    1414:	4e 8d 14 bd 00 00 00 	lea    r10,[r15*4+0x0]
    141b:	00 
    141c:	4d 89 fd             	mov    r13,r15
    141f:	4d 0f af df          	imul   r11,r15
    1423:	4c 89 94 24 e0 00 00 	mov    QWORD PTR [rsp+0xe0],r10
    142a:	00 
    142b:	48 39 b4 24 88 00 00 	cmp    QWORD PTR [rsp+0x88],rsi
    1432:	00 
    1433:	0f 83 cd 06 00 00    	jae    1b06 <main+0x9a6>
    1439:	4c 8b 94 24 80 00 00 	mov    r10,QWORD PTR [rsp+0x80]
    1440:	00 
    1441:	48 8b 94 24 88 00 00 	mov    rdx,QWORD PTR [rsp+0x88]
    1448:	00 
    1449:	49 8d 3c 12          	lea    rdi,[r10+rdx*1]
    144d:	48 85 db             	test   rbx,rbx
    1450:	0f 84 62 06 00 00    	je     1ab8 <main+0x958>
    1456:	4d 85 ed             	test   r13,r13
    1459:	0f 84 59 06 00 00    	je     1ab8 <main+0x958>
    145f:	48 39 f7             	cmp    rdi,rsi
    1462:	48 89 f0             	mov    rax,rsi
    1465:	48 0f 46 c7          	cmovbe rax,rdi
    1469:	48 89 44 24 68       	mov    QWORD PTR [rsp+0x68],rax
    146e:	48 39 c2             	cmp    rdx,rax
    1471:	0f 83 41 06 00 00    	jae    1ab8 <main+0x958>
    1477:	4c 8b bc 24 90 00 00 	mov    r15,QWORD PTR [rsp+0x90]
    147e:	00 
    147f:	48 89 bc 24 08 01 00 	mov    QWORD PTR [rsp+0x108],rdi
    1486:	00 
    1487:	31 d2                	xor    edx,edx
    1489:	4c 89 b4 24 20 01 00 	mov    QWORD PTR [rsp+0x120],r14
    1490:	00 
    1491:	48 89 54 24 60       	mov    QWORD PTR [rsp+0x60],rdx
    1496:	31 c0                	xor    eax,eax
    1498:	48 89 b4 24 10 01 00 	mov    QWORD PTR [rsp+0x110],rsi
    149f:	00 
    14a0:	c4 61 f9 6e cd       	vmovq  xmm9,rbp
    14a5:	48 89 8c 24 18 01 00 	mov    QWORD PTR [rsp+0x118],rcx
    14ac:	00 
    14ad:	48 8b bc 24 e0 00 00 	mov    rdi,QWORD PTR [rsp+0xe0]
    14b4:	00 
    14b5:	4f 8d 14 be          	lea    r10,[r14+r15*4]
    14b9:	4d 89 c6             	mov    r14,r8
    14bc:	4c 89 94 24 e8 00 00 	mov    QWORD PTR [rsp+0xe8],r10
    14c3:	00 
    14c4:	48 89 c5             	mov    rbp,rax
    14c7:	48 03 84 24 80 00 00 	add    rax,QWORD PTR [rsp+0x80]
    14ce:	00 
    14cf:	48 39 c3             	cmp    rbx,rax
    14d2:	48 89 c6             	mov    rsi,rax
    14d5:	48 0f 46 f3          	cmovbe rsi,rbx
    14d9:	48 39 f5             	cmp    rbp,rsi
    14dc:	0f 83 a0 05 00 00    	jae    1a82 <main+0x922>
    14e2:	48 29 f5             	sub    rbp,rsi
    14e5:	48 8b 8c 24 98 00 00 	mov    rcx,QWORD PTR [rsp+0x98]
    14ec:	00 
    14ed:	4e 8d 04 0e          	lea    r8,[rsi+r9*1]
    14f1:	31 d2                	xor    edx,edx
    14f3:	4c 8d 14 ad 00 00 00 	lea    r10,[rbp*4+0x0]
    14fa:	00 
    14fb:	48 8b ac 24 90 00 00 	mov    rbp,QWORD PTR [rsp+0x90]
    1502:	00 
    1503:	48 89 9c 24 28 01 00 	mov    QWORD PTR [rsp+0x128],rbx
    150a:	00 
    150b:	48 89 84 24 30 01 00 	mov    QWORD PTR [rsp+0x130],rax
    1512:	00 
    1513:	4c 89 54 24 78       	mov    QWORD PTR [rsp+0x78],r10
    1518:	4c 89 9c 24 38 01 00 	mov    QWORD PTR [rsp+0x138],r11
    151f:	00 
    1520:	4c 89 8c 24 40 01 00 	mov    QWORD PTR [rsp+0x140],r9
    1527:	00 
    1528:	4e 8d 3c 81          	lea    r15,[rcx+r8*4]
    152c:	4c 89 bc 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],r15
    1533:	00 
    1534:	48 89 ac 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],rbp
    153b:	00 
    153c:	48 89 d1             	mov    rcx,rdx
    153f:	48 89 54 24 58       	mov    QWORD PTR [rsp+0x58],rdx
    1544:	4d 89 eb             	mov    r11,r13
    1547:	48 03 94 24 80 00 00 	add    rdx,QWORD PTR [rsp+0x80]
    154e:	00 
    154f:	4c 39 ea             	cmp    rdx,r13
    1552:	4c 0f 46 da          	cmovbe r11,rdx
    1556:	4c 39 d9             	cmp    rcx,r11
    1559:	0f 83 ea 04 00 00    	jae    1a49 <main+0x8e9>
    155f:	4c 8b 8c 24 90 00 00 	mov    r9,QWORD PTR [rsp+0x90]
    1566:	00 
    1567:	48 8b 9c 24 b0 00 00 	mov    rbx,QWORD PTR [rsp+0xb0]
    156e:	00 
    156f:	49 8d 2c 8e          	lea    rbp,[r14+rcx*4]
    1573:	48 89 94 24 48 01 00 	mov    QWORD PTR [rsp+0x148],rdx
    157a:	00 
    157b:	48 89 6c 24 08       	mov    QWORD PTR [rsp+0x8],rbp
    1580:	4b 8d 34 0b          	lea    rsi,[r11+r9*1]
    1584:	49 29 cb             	sub    r11,rcx
    1587:	49 8d 04 9c          	lea    rax,[r12+rbx*4]
    158b:	4d 89 df             	mov    r15,r11
    158e:	4d 8d 43 ff          	lea    r8,[r11-0x1]
    1592:	4c 8b 9c 24 e8 00 00 	mov    r11,QWORD PTR [rsp+0xe8]
    1599:	00 
    159a:	4d 8d 14 b4          	lea    r10,[r12+rsi*4]
    159e:	4c 89 44 24 10       	mov    QWORD PTR [rsp+0x10],r8
    15a3:	4d 89 f8             	mov    r8,r15
    15a6:	48 8b b4 24 88 00 00 	mov    rsi,QWORD PTR [rsp+0x88]
    15ad:	00 
    15ae:	4d 89 f9             	mov    r9,r15
    15b1:	49 83 e0 fc          	and    r8,0xfffffffffffffffc
    15b5:	49 c1 e9 02          	shr    r9,0x2
    15b9:	4c 01 c1             	add    rcx,r8
    15bc:	49 c1 e1 04          	shl    r9,0x4
    15c0:	4c 89 44 24 18       	mov    QWORD PTR [rsp+0x18],r8
    15c5:	4c 89 5c 24 40       	mov    QWORD PTR [rsp+0x40],r11
    15ca:	4c 8b 9c 24 d8 00 00 	mov    r11,QWORD PTR [rsp+0xd8]
    15d1:	00 
    15d2:	48 89 4c 24 20       	mov    QWORD PTR [rsp+0x20],rcx
    15d7:	4c 89 f9             	mov    rcx,r15
    15da:	4c 29 c1             	sub    rcx,r8
    15dd:	48 89 0c 24          	mov    QWORD PTR [rsp],rcx
    15e1:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    15e5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    15ec:	00 00 00 00 
    15f0:	48 89 da             	mov    rdx,rbx
    15f3:	48 2b 54 24 58       	sub    rdx,QWORD PTR [rsp+0x58]
    15f8:	4d 8d 04 9c          	lea    r8,[r12+rbx*4]
    15fc:	48 89 74 24 48       	mov    QWORD PTR [rsp+0x48],rsi
    1601:	48 8b 6c 24 78       	mov    rbp,QWORD PTR [rsp+0x78]
    1606:	4c 89 44 24 38       	mov    QWORD PTR [rsp+0x38],r8
    160b:	48 89 7c 24 50       	mov    QWORD PTR [rsp+0x50],rdi
    1610:	4d 89 d0             	mov    r8,r10
    1613:	48 8b 4c 24 60       	mov    rcx,QWORD PTR [rsp+0x60]
    1618:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
    161d:	49 8d 14 2b          	lea    rdx,[r11+rbp*1]
    1621:	c5 fa 10 32          	vmovss xmm6,DWORD PTR [rdx]
    1625:	49 83 ff 01          	cmp    r15,0x1
    1629:	0f 84 31 02 00 00    	je     1860 <main+0x700>
    162f:	48 8b 7c 24 40       	mov    rdi,QWORD PTR [rsp+0x40]
    1634:	4c 89 44 24 30       	mov    QWORD PTR [rsp+0x30],r8
    1639:	48 8d 6f fc          	lea    rbp,[rdi-0x4]
    163d:	48 8d 3c 8d 00 00 00 	lea    rdi,[rcx*4+0x0]
    1644:	00 
    1645:	49 89 ea             	mov    r10,rbp
    1648:	49 29 fa             	sub    r10,rdi
    164b:	49 83 fa 08          	cmp    r10,0x8
    164f:	0f 86 7b 04 00 00    	jbe    1ad0 <main+0x970>
    1655:	48 83 7c 24 10 02    	cmp    QWORD PTR [rsp+0x10],0x2
    165b:	0f 86 8d 04 00 00    	jbe    1aee <main+0x98e>
    1661:	4d 8d 41 f0          	lea    r8,[r9-0x10]
    1665:	48 03 7c 24 08       	add    rdi,QWORD PTR [rsp+0x8]
    166a:	31 f6                	xor    esi,esi
    166c:	c4 e2 79 18 ce       	vbroadcastss xmm1,xmm6
    1671:	49 c1 e8 04          	shr    r8,0x4
    1675:	49 ff c0             	inc    r8
    1678:	41 83 e0 07          	and    r8d,0x7
    167c:	0f 84 bb 00 00 00    	je     173d <main+0x5dd>
    1682:	49 83 f8 01          	cmp    r8,0x1
    1686:	0f 84 94 00 00 00    	je     1720 <main+0x5c0>
    168c:	49 83 f8 02          	cmp    r8,0x2
    1690:	74 7a                	je     170c <main+0x5ac>
    1692:	49 83 f8 03          	cmp    r8,0x3
    1696:	74 60                	je     16f8 <main+0x598>
    1698:	49 83 f8 04          	cmp    r8,0x4
    169c:	74 46                	je     16e4 <main+0x584>
    169e:	49 83 f8 05          	cmp    r8,0x5
    16a2:	74 2c                	je     16d0 <main+0x570>
    16a4:	49 83 f8 06          	cmp    r8,0x6
    16a8:	74 12                	je     16bc <main+0x55c>
    16aa:	c5 78 10 17          	vmovups xmm10,XMMWORD PTR [rdi]
    16ae:	be 10 00 00 00       	mov    esi,0x10
    16b3:	c4 62 71 a8 10       	vfmadd213ps xmm10,xmm1,XMMWORD PTR [rax]
    16b8:	c5 78 11 10          	vmovups XMMWORD PTR [rax],xmm10
    16bc:	c5 78 10 1c 37       	vmovups xmm11,XMMWORD PTR [rdi+rsi*1]
    16c1:	c4 62 71 a8 1c 30    	vfmadd213ps xmm11,xmm1,XMMWORD PTR [rax+rsi*1]
    16c7:	c5 78 11 1c 30       	vmovups XMMWORD PTR [rax+rsi*1],xmm11
    16cc:	48 83 c6 10          	add    rsi,0x10
    16d0:	c5 78 10 24 37       	vmovups xmm12,XMMWORD PTR [rdi+rsi*1]
    16d5:	c4 62 71 a8 24 30    	vfmadd213ps xmm12,xmm1,XMMWORD PTR [rax+rsi*1]
    16db:	c5 78 11 24 30       	vmovups XMMWORD PTR [rax+rsi*1],xmm12
    16e0:	48 83 c6 10          	add    rsi,0x10
    16e4:	c5 78 10 2c 37       	vmovups xmm13,XMMWORD PTR [rdi+rsi*1]
    16e9:	c4 62 71 a8 2c 30    	vfmadd213ps xmm13,xmm1,XMMWORD PTR [rax+rsi*1]
    16ef:	c5 78 11 2c 30       	vmovups XMMWORD PTR [rax+rsi*1],xmm13
    16f4:	48 83 c6 10          	add    rsi,0x10
    16f8:	c5 78 10 34 37       	vmovups xmm14,XMMWORD PTR [rdi+rsi*1]
    16fd:	c4 62 71 a8 34 30    	vfmadd213ps xmm14,xmm1,XMMWORD PTR [rax+rsi*1]
    1703:	c5 78 11 34 30       	vmovups XMMWORD PTR [rax+rsi*1],xmm14
    1708:	48 83 c6 10          	add    rsi,0x10
    170c:	c5 78 10 3c 37       	vmovups xmm15,XMMWORD PTR [rdi+rsi*1]
    1711:	c4 62 71 a8 3c 30    	vfmadd213ps xmm15,xmm1,XMMWORD PTR [rax+rsi*1]
    1717:	c5 78 11 3c 30       	vmovups XMMWORD PTR [rax+rsi*1],xmm15
    171c:	48 83 c6 10          	add    rsi,0x10
    1720:	c5 f8 10 3c 37       	vmovups xmm7,XMMWORD PTR [rdi+rsi*1]
    1725:	c4 e2 71 a8 3c 30    	vfmadd213ps xmm7,xmm1,XMMWORD PTR [rax+rsi*1]
    172b:	c5 f8 11 3c 30       	vmovups XMMWORD PTR [rax+rsi*1],xmm7
    1730:	48 83 c6 10          	add    rsi,0x10
    1734:	4c 39 ce             	cmp    rsi,r9
    1737:	0f 84 a2 00 00 00    	je     17df <main+0x67f>
    173d:	c5 f8 10 1c 37       	vmovups xmm3,XMMWORD PTR [rdi+rsi*1]
    1742:	c4 e2 71 a8 1c 30    	vfmadd213ps xmm3,xmm1,XMMWORD PTR [rax+rsi*1]
    1748:	c5 f8 11 1c 30       	vmovups XMMWORD PTR [rax+rsi*1],xmm3
    174d:	c5 f8 10 44 37 10    	vmovups xmm0,XMMWORD PTR [rdi+rsi*1+0x10]
    1753:	c4 e2 71 a8 44 06 10 	vfmadd213ps xmm0,xmm1,XMMWORD PTR [rsi+rax*1+0x10]
    175a:	c5 f8 11 44 06 10    	vmovups XMMWORD PTR [rsi+rax*1+0x10],xmm0
    1760:	c5 f8 10 54 37 20    	vmovups xmm2,XMMWORD PTR [rdi+rsi*1+0x20]
    1766:	c4 e2 71 a8 54 06 20 	vfmadd213ps xmm2,xmm1,XMMWORD PTR [rsi+rax*1+0x20]
    176d:	c5 f8 11 54 06 20    	vmovups XMMWORD PTR [rsi+rax*1+0x20],xmm2
    1773:	c5 f8 10 64 37 30    	vmovups xmm4,XMMWORD PTR [rdi+rsi*1+0x30]
    1779:	c4 e2 71 a8 64 06 30 	vfmadd213ps xmm4,xmm1,XMMWORD PTR [rsi+rax*1+0x30]
    1780:	c5 f8 11 64 06 30    	vmovups XMMWORD PTR [rsi+rax*1+0x30],xmm4
    1786:	c5 f8 10 6c 37 40    	vmovups xmm5,XMMWORD PTR [rdi+rsi*1+0x40]
    178c:	c4 e2 71 a8 6c 06 40 	vfmadd213ps xmm5,xmm1,XMMWORD PTR [rsi+rax*1+0x40]
    1793:	c5 f8 11 6c 06 40    	vmovups XMMWORD PTR [rsi+rax*1+0x40],xmm5
    1799:	c5 78 10 54 37 50    	vmovups xmm10,XMMWORD PTR [rdi+rsi*1+0x50]
    179f:	c4 62 71 a8 54 06 50 	vfmadd213ps xmm10,xmm1,XMMWORD PTR [rsi+rax*1+0x50]
    17a6:	c5 78 11 54 06 50    	vmovups XMMWORD PTR [rsi+rax*1+0x50],xmm10
    17ac:	c5 78 10 5c 37 60    	vmovups xmm11,XMMWORD PTR [rdi+rsi*1+0x60]
    17b2:	c4 62 71 a8 5c 06 60 	vfmadd213ps xmm11,xmm1,XMMWORD PTR [rsi+rax*1+0x60]
    17b9:	c5 78 11 5c 06 60    	vmovups XMMWORD PTR [rsi+rax*1+0x60],xmm11
    17bf:	c5 78 10 64 37 70    	vmovups xmm12,XMMWORD PTR [rdi+rsi*1+0x70]
    17c5:	48 83 ee 80          	sub    rsi,0xffffffffffffff80
    17c9:	c4 62 71 a8 64 06 f0 	vfmadd213ps xmm12,xmm1,XMMWORD PTR [rsi+rax*1-0x10]
    17d0:	c5 78 11 64 06 f0    	vmovups XMMWORD PTR [rsi+rax*1-0x10],xmm12
    17d6:	4c 39 ce             	cmp    rsi,r9
    17d9:	0f 85 5e ff ff ff    	jne    173d <main+0x5dd>
    17df:	41 f6 c7 03          	test   r15b,0x3
    17e3:	74 5e                	je     1843 <main+0x6e3>
    17e5:	48 8b 74 24 20       	mov    rsi,QWORD PTR [rsp+0x20]
    17ea:	48 8b 3c 24          	mov    rdi,QWORD PTR [rsp]
    17ee:	4c 8b 54 24 18       	mov    r10,QWORD PTR [rsp+0x18]
    17f3:	49 89 f0             	mov    r8,rsi
    17f6:	48 83 ff 01          	cmp    rdi,0x1
    17fa:	74 2a                	je     1826 <main+0x6c6>
    17fc:	49 01 da             	add    r10,rbx
    17ff:	49 01 c8             	add    r8,rcx
    1802:	c4 01 7a 7e 2c 86    	vmovq  xmm13,QWORD PTR [r14+r8*4]
    1808:	c4 01 7a 7e 34 94    	vmovq  xmm14,QWORD PTR [r12+r10*4]
    180e:	c4 c2 09 98 cd       	vfmadd132ps xmm1,xmm14,xmm13
    1813:	c4 81 78 13 0c 94    	vmovlps QWORD PTR [r12+r10*4],xmm1
    1819:	40 f6 c7 01          	test   dil,0x1
    181d:	74 24                	je     1843 <main+0x6e3>
    181f:	48 83 e7 fe          	and    rdi,0xfffffffffffffffe
    1823:	48 01 fe             	add    rsi,rdi
    1826:	48 8b 7c 24 28       	mov    rdi,QWORD PTR [rsp+0x28]
    182b:	48 01 f7             	add    rdi,rsi
    182e:	48 01 ce             	add    rsi,rcx
    1831:	c4 c1 7a 10 0c bc    	vmovss xmm1,DWORD PTR [r12+rdi*4]
    1837:	c4 c2 71 99 34 b6    	vfmadd132ss xmm6,xmm1,DWORD PTR [r14+rsi*4]
    183d:	c4 c1 7a 11 34 bc    	vmovss DWORD PTR [r12+rdi*4],xmm6
    1843:	48 83 c2 04          	add    rdx,0x4
    1847:	49 39 d3             	cmp    r11,rdx
    184a:	0f 84 8a 02 00 00    	je     1ada <main+0x97a>
    1850:	c5 fa 10 32          	vmovss xmm6,DWORD PTR [rdx]
    1854:	4c 01 e9             	add    rcx,r13
    1857:	e9 e1 fd ff ff       	jmp    163d <main+0x4dd>
    185c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    1860:	48 8d 3c 8d 00 00 00 	lea    rdi,[rcx*4+0x0]
    1867:	00 
    1868:	48 8b 74 24 38       	mov    rsi,QWORD PTR [rsp+0x38]
    186d:	4c 89 c5             	mov    rbp,r8
    1870:	48 03 7c 24 08       	add    rdi,QWORD PTR [rsp+0x8]
    1875:	48 29 f5             	sub    rbp,rsi
    1878:	49 89 f2             	mov    r10,rsi
    187b:	48 83 ed 04          	sub    rbp,0x4
    187f:	48 c1 ed 02          	shr    rbp,0x2
    1883:	48 ff c5             	inc    rbp
    1886:	83 e5 07             	and    ebp,0x7
    1889:	0f 84 da 00 00 00    	je     1969 <main+0x809>
    188f:	48 83 fd 01          	cmp    rbp,0x1
    1893:	0f 84 af 00 00 00    	je     1948 <main+0x7e8>
    1899:	48 83 fd 02          	cmp    rbp,0x2
    189d:	0f 84 8d 00 00 00    	je     1930 <main+0x7d0>
    18a3:	48 83 fd 03          	cmp    rbp,0x3
    18a7:	74 6f                	je     1918 <main+0x7b8>
    18a9:	48 83 fd 04          	cmp    rbp,0x4
    18ad:	74 51                	je     1900 <main+0x7a0>
    18af:	48 83 fd 05          	cmp    rbp,0x5
    18b3:	74 33                	je     18e8 <main+0x788>
    18b5:	48 83 fd 06          	cmp    rbp,0x6
    18b9:	74 15                	je     18d0 <main+0x770>
    18bb:	c5 7a 10 3f          	vmovss xmm15,DWORD PTR [rdi]
    18bf:	4c 8d 56 04          	lea    r10,[rsi+0x4]
    18c3:	48 83 c7 04          	add    rdi,0x4
    18c7:	c4 62 49 a9 3e       	vfmadd213ss xmm15,xmm6,DWORD PTR [rsi]
    18cc:	c5 7a 11 3e          	vmovss DWORD PTR [rsi],xmm15
    18d0:	c5 fa 10 3f          	vmovss xmm7,DWORD PTR [rdi]
    18d4:	49 83 c2 04          	add    r10,0x4
    18d8:	48 83 c7 04          	add    rdi,0x4
    18dc:	c4 c2 49 a9 7a fc    	vfmadd213ss xmm7,xmm6,DWORD PTR [r10-0x4]
    18e2:	c4 c1 7a 11 7a fc    	vmovss DWORD PTR [r10-0x4],xmm7
    18e8:	c5 fa 10 1f          	vmovss xmm3,DWORD PTR [rdi]
    18ec:	49 83 c2 04          	add    r10,0x4
    18f0:	48 83 c7 04          	add    rdi,0x4
    18f4:	c4 c2 49 a9 5a fc    	vfmadd213ss xmm3,xmm6,DWORD PTR [r10-0x4]
    18fa:	c4 c1 7a 11 5a fc    	vmovss DWORD PTR [r10-0x4],xmm3
    1900:	c5 fa 10 07          	vmovss xmm0,DWORD PTR [rdi]
    1904:	49 83 c2 04          	add    r10,0x4
    1908:	48 83 c7 04          	add    rdi,0x4
    190c:	c4 c2 49 a9 42 fc    	vfmadd213ss xmm0,xmm6,DWORD PTR [r10-0x4]
    1912:	c4 c1 7a 11 42 fc    	vmovss DWORD PTR [r10-0x4],xmm0
    1918:	c5 fa 10 17          	vmovss xmm2,DWORD PTR [rdi]
    191c:	49 83 c2 04          	add    r10,0x4
    1920:	48 83 c7 04          	add    rdi,0x4
    1924:	c4 c2 49 a9 52 fc    	vfmadd213ss xmm2,xmm6,DWORD PTR [r10-0x4]
    192a:	c4 c1 7a 11 52 fc    	vmovss DWORD PTR [r10-0x4],xmm2
    1930:	c5 fa 10 27          	vmovss xmm4,DWORD PTR [rdi]
    1934:	49 83 c2 04          	add    r10,0x4
    1938:	48 83 c7 04          	add    rdi,0x4
    193c:	c4 c2 49 a9 62 fc    	vfmadd213ss xmm4,xmm6,DWORD PTR [r10-0x4]
    1942:	c4 c1 7a 11 62 fc    	vmovss DWORD PTR [r10-0x4],xmm4
    1948:	c5 fa 10 2f          	vmovss xmm5,DWORD PTR [rdi]
    194c:	49 83 c2 04          	add    r10,0x4
    1950:	48 83 c7 04          	add    rdi,0x4
    1954:	c4 c2 49 a9 6a fc    	vfmadd213ss xmm5,xmm6,DWORD PTR [r10-0x4]
    195a:	c4 c1 7a 11 6a fc    	vmovss DWORD PTR [r10-0x4],xmm5
    1960:	4d 39 c2             	cmp    r10,r8
    1963:	0f 84 98 00 00 00    	je     1a01 <main+0x8a1>
    1969:	c5 7a 10 17          	vmovss xmm10,DWORD PTR [rdi]
    196d:	49 83 c2 20          	add    r10,0x20
    1971:	48 83 c7 20          	add    rdi,0x20
    1975:	c4 42 49 a9 52 e0    	vfmadd213ss xmm10,xmm6,DWORD PTR [r10-0x20]
    197b:	c4 41 7a 11 52 e0    	vmovss DWORD PTR [r10-0x20],xmm10
    1981:	c5 7a 10 5f e4       	vmovss xmm11,DWORD PTR [rdi-0x1c]
    1986:	c4 42 49 a9 5a e4    	vfmadd213ss xmm11,xmm6,DWORD PTR [r10-0x1c]
    198c:	c4 41 7a 11 5a e4    	vmovss DWORD PTR [r10-0x1c],xmm11
    1992:	c5 7a 10 67 e8       	vmovss xmm12,DWORD PTR [rdi-0x18]
    1997:	c4 42 49 a9 62 e8    	vfmadd213ss xmm12,xmm6,DWORD PTR [r10-0x18]
    199d:	c4 41 7a 11 62 e8    	vmovss DWORD PTR [r10-0x18],xmm12
    19a3:	c5 7a 10 6f ec       	vmovss xmm13,DWORD PTR [rdi-0x14]
    19a8:	c4 42 49 a9 6a ec    	vfmadd213ss xmm13,xmm6,DWORD PTR [r10-0x14]
    19ae:	c4 41 7a 11 6a ec    	vmovss DWORD PTR [r10-0x14],xmm13
    19b4:	c5 7a 10 77 f0       	vmovss xmm14,DWORD PTR [rdi-0x10]
    19b9:	c4 42 49 a9 72 f0    	vfmadd213ss xmm14,xmm6,DWORD PTR [r10-0x10]
    19bf:	c4 41 7a 11 72 f0    	vmovss DWORD PTR [r10-0x10],xmm14
    19c5:	c5 fa 10 4f f4       	vmovss xmm1,DWORD PTR [rdi-0xc]
    19ca:	c4 c2 49 a9 4a f4    	vfmadd213ss xmm1,xmm6,DWORD PTR [r10-0xc]
    19d0:	c4 c1 7a 11 4a f4    	vmovss DWORD PTR [r10-0xc],xmm1
    19d6:	c5 7a 10 7f f8       	vmovss xmm15,DWORD PTR [rdi-0x8]
    19db:	c4 42 49 a9 7a f8    	vfmadd213ss xmm15,xmm6,DWORD PTR [r10-0x8]
    19e1:	c4 41 7a 11 7a f8    	vmovss DWORD PTR [r10-0x8],xmm15
    19e7:	c5 fa 10 7f fc       	vmovss xmm7,DWORD PTR [rdi-0x4]
    19ec:	c4 c2 49 a9 7a fc    	vfmadd213ss xmm7,xmm6,DWORD PTR [r10-0x4]
    19f2:	c4 c1 7a 11 7a fc    	vmovss DWORD PTR [r10-0x4],xmm7
    19f8:	4d 39 c2             	cmp    r10,r8
    19fb:	0f 85 68 ff ff ff    	jne    1969 <main+0x809>
    1a01:	48 83 c2 04          	add    rdx,0x4
    1a05:	4c 01 e9             	add    rcx,r13
    1a08:	4c 39 da             	cmp    rdx,r11
    1a0b:	0f 85 10 fc ff ff    	jne    1621 <main+0x4c1>
    1a11:	48 8b 74 24 48       	mov    rsi,QWORD PTR [rsp+0x48]
    1a16:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
    1a1b:	4d 89 c2             	mov    r10,r8
    1a1e:	66 90                	xchg   ax,ax
    1a20:	4c 03 5c 24 70       	add    r11,QWORD PTR [rsp+0x70]
    1a25:	48 01 7c 24 40       	add    QWORD PTR [rsp+0x40],rdi
    1a2a:	48 ff c6             	inc    rsi
    1a2d:	48 01 f8             	add    rax,rdi
    1a30:	49 01 fa             	add    r10,rdi
    1a33:	4c 01 eb             	add    rbx,r13
    1a36:	48 39 74 24 68       	cmp    QWORD PTR [rsp+0x68],rsi
    1a3b:	0f 85 af fb ff ff    	jne    15f0 <main+0x490>
    1a41:	48 8b 94 24 48 01 00 	mov    rdx,QWORD PTR [rsp+0x148]
    1a48:	00 
    1a49:	48 8b 8c 24 80 00 00 	mov    rcx,QWORD PTR [rsp+0x80]
    1a50:	00 
    1a51:	48 01 8c 24 b0 00 00 	add    QWORD PTR [rsp+0xb0],rcx
    1a58:	00 
    1a59:	4c 39 ea             	cmp    rdx,r13
    1a5c:	0f 82 da fa ff ff    	jb     153c <main+0x3dc>
    1a62:	48 8b 9c 24 28 01 00 	mov    rbx,QWORD PTR [rsp+0x128]
    1a69:	00 
    1a6a:	48 8b 84 24 30 01 00 	mov    rax,QWORD PTR [rsp+0x130]
    1a71:	00 
    1a72:	4c 8b 9c 24 38 01 00 	mov    r11,QWORD PTR [rsp+0x138]
    1a79:	00 
    1a7a:	4c 8b 8c 24 40 01 00 	mov    r9,QWORD PTR [rsp+0x140]
    1a81:	00 
    1a82:	4c 01 5c 24 60       	add    QWORD PTR [rsp+0x60],r11
    1a87:	48 39 d8             	cmp    rax,rbx
    1a8a:	0f 82 34 fa ff ff    	jb     14c4 <main+0x364>
    1a90:	4d 89 f0             	mov    r8,r14
    1a93:	48 8b bc 24 08 01 00 	mov    rdi,QWORD PTR [rsp+0x108]
    1a9a:	00 
    1a9b:	48 8b b4 24 10 01 00 	mov    rsi,QWORD PTR [rsp+0x110]
    1aa2:	00 
    1aa3:	c4 61 f9 7e cd       	vmovq  rbp,xmm9
    1aa8:	48 8b 8c 24 18 01 00 	mov    rcx,QWORD PTR [rsp+0x118]
    1aaf:	00 
    1ab0:	4c 8b b4 24 20 01 00 	mov    r14,QWORD PTR [rsp+0x120]
    1ab7:	00 
    1ab8:	4c 01 9c 24 90 00 00 	add    QWORD PTR [rsp+0x90],r11
    1abf:	00 
    1ac0:	49 01 c9             	add    r9,rcx
    1ac3:	48 89 bc 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rdi
    1aca:	00 
    1acb:	e9 5b f9 ff ff       	jmp    142b <main+0x2cb>
    1ad0:	4c 8b 44 24 30       	mov    r8,QWORD PTR [rsp+0x30]
    1ad5:	e9 8e fd ff ff       	jmp    1868 <main+0x708>
    1ada:	48 8b 74 24 48       	mov    rsi,QWORD PTR [rsp+0x48]
    1adf:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
    1ae4:	4c 8b 54 24 30       	mov    r10,QWORD PTR [rsp+0x30]
    1ae9:	e9 32 ff ff ff       	jmp    1a20 <main+0x8c0>
    1aee:	4c 8b 44 24 58       	mov    r8,QWORD PTR [rsp+0x58]
    1af3:	4c 89 ff             	mov    rdi,r15
    1af6:	45 31 d2             	xor    r10d,r10d
    1af9:	c4 e2 79 18 ce       	vbroadcastss xmm1,xmm6
    1afe:	4c 89 c6             	mov    rsi,r8
    1b01:	e9 f6 fc ff ff       	jmp    17fc <main+0x69c>
    1b06:	4c 8b b4 24 00 01 00 	mov    r14,QWORD PTR [rsp+0x100]
    1b0d:	00 
    1b0e:	bf 01 00 00 00       	mov    edi,0x1
    1b13:	c4 41 f9 7e c7       	vmovq  r15,xmm8
    1b18:	4d 89 e5             	mov    r13,r12
    1b1b:	4d 89 c4             	mov    r12,r8
    1b1e:	4c 89 f6             	mov    rsi,r14
    1b21:	e8 ca f5 ff ff       	call   10f0 <clock_gettime@plt>
    1b26:	c4 41 30 57 c9       	vxorps xmm9,xmm9,xmm9
    1b2b:	c4 61 f9 6e dd       	vmovq  xmm11,rbp
    1b30:	c4 61 b3 2a 94 24 78 	vcvtsi2sd xmm10,xmm9,QWORD PTR [rsp+0x178]
    1b37:	01 00 00 
    1b3a:	c4 62 a1 9b 15 05 05 	vfmsub132sd xmm10,xmm11,QWORD PTR [rip+0x505]        # 2048 <_IO_stdin_used+0x48>
    1b41:	00 00 
    1b43:	c4 41 f9 6e e7       	vmovq  xmm12,r15
    1b48:	c4 e1 b3 2a 8c 24 70 	vcvtsi2sd xmm1,xmm9,QWORD PTR [rsp+0x170]
    1b4f:	01 00 00 
    1b52:	c4 41 73 5c ec       	vsubsd xmm13,xmm1,xmm12
    1b57:	4c 89 f6             	mov    rsi,r14
    1b5a:	bf 01 00 00 00       	mov    edi,0x1
    1b5f:	c4 41 13 58 f2       	vaddsd xmm14,xmm13,xmm10
    1b64:	c5 7b 11 74 24 08    	vmovsd QWORD PTR [rsp+0x8],xmm14
    1b6a:	e8 81 f5 ff ff       	call   10f0 <clock_gettime@plt>
    1b6f:	c4 41 00 57 ff       	vxorps xmm15,xmm15,xmm15
    1b74:	c4 e1 83 2a 9c 24 78 	vcvtsi2sd xmm3,xmm15,QWORD PTR [rsp+0x178]
    1b7b:	01 00 00 
    1b7e:	c5 e3 59 05 c2 04 00 	vmulsd xmm0,xmm3,QWORD PTR [rip+0x4c2]        # 2048 <_IO_stdin_used+0x48>
    1b85:	00 
    1b86:	48 8d 35 7a 04 00 00 	lea    rsi,[rip+0x47a]        # 2007 <_IO_stdin_used+0x7>
    1b8d:	c4 e1 83 2a bc 24 70 	vcvtsi2sd xmm7,xmm15,QWORD PTR [rsp+0x170]
    1b94:	01 00 00 
    1b97:	c4 c1 f9 7e ff       	vmovq  r15,xmm7
    1b9c:	4c 8b 9c 24 a8 00 00 	mov    r11,QWORD PTR [rsp+0xa8]
    1ba3:	00 
    1ba4:	49 8b 7b 18          	mov    rdi,QWORD PTR [r11+0x18]
    1ba8:	c5 fb 11 04 24       	vmovsd QWORD PTR [rsp],xmm0
    1bad:	e8 7e f5 ff ff       	call   1130 <fopen@plt>
    1bb2:	c5 fb 10 54 24 08    	vmovsd xmm2,QWORD PTR [rsp+0x8]
    1bb8:	48 85 c0             	test   rax,rax
    1bbb:	48 89 c5             	mov    rbp,rax
    1bbe:	74 63                	je     1c23 <main+0xac3>
    1bc0:	48 8b bc 24 f0 00 00 	mov    rdi,QWORD PTR [rsp+0xf0]
    1bc7:	00 
    1bc8:	48 89 c1             	mov    rcx,rax
    1bcb:	ba 01 00 00 00       	mov    edx,0x1
    1bd0:	be 08 00 00 00       	mov    esi,0x8
    1bd5:	e8 66 f5 ff ff       	call   1140 <fwrite@plt>
    1bda:	48 8b bc 24 f8 00 00 	mov    rdi,QWORD PTR [rsp+0xf8]
    1be1:	00 
    1be2:	48 89 e9             	mov    rcx,rbp
    1be5:	ba 01 00 00 00       	mov    edx,0x1
    1bea:	be 08 00 00 00       	mov    esi,0x8
    1bef:	e8 4c f5 ff ff       	call   1140 <fwrite@plt>
    1bf4:	48 8b 94 24 50 01 00 	mov    rdx,QWORD PTR [rsp+0x150]
    1bfb:	00 
    1bfc:	48 89 e9             	mov    rcx,rbp
    1bff:	be 04 00 00 00       	mov    esi,0x4
    1c04:	48 0f af 94 24 68 01 	imul   rdx,QWORD PTR [rsp+0x168]
    1c0b:	00 00 
    1c0d:	4c 89 ef             	mov    rdi,r13
    1c10:	e8 2b f5 ff ff       	call   1140 <fwrite@plt>
    1c15:	48 89 ef             	mov    rdi,rbp
    1c18:	e8 e3 f4 ff ff       	call   1100 <fclose@plt>
    1c1d:	c5 fb 10 54 24 08    	vmovsd xmm2,QWORD PTR [rsp+0x8]
    1c23:	4c 89 f6             	mov    rsi,r14
    1c26:	bf 01 00 00 00       	mov    edi,0x1
    1c2b:	c5 fb 11 54 24 08    	vmovsd QWORD PTR [rsp+0x8],xmm2
    1c31:	e8 ba f4 ff ff       	call   10f0 <clock_gettime@plt>
    1c36:	c5 c8 57 f6          	vxorps xmm6,xmm6,xmm6
    1c3a:	c4 61 cb 2a 8c 24 78 	vcvtsi2sd xmm9,xmm6,QWORD PTR [rsp+0x178]
    1c41:	01 00 00 
    1c44:	c4 e1 cb 2a a4 24 70 	vcvtsi2sd xmm4,xmm6,QWORD PTR [rsp+0x170]
    1c4b:	01 00 00 
    1c4e:	c5 fb 10 ac 24 c8 00 	vmovsd xmm5,QWORD PTR [rsp+0xc8]
    1c55:	00 00 
    1c57:	48 8b b4 24 50 01 00 	mov    rsi,QWORD PTR [rsp+0x150]
    1c5e:	00 
    1c5f:	c5 b3 58 8c 24 d0 00 	vaddsd xmm1,xmm9,QWORD PTR [rsp+0xd0]
    1c66:	00 00 
    1c68:	48 85 f6             	test   rsi,rsi
    1c6b:	c5 73 5c 94 24 c0 00 	vsubsd xmm10,xmm1,QWORD PTR [rsp+0xc0]
    1c72:	00 00 
    1c74:	c4 61 cb 2a ee       	vcvtsi2sd xmm13,xmm6,rsi
    1c79:	c5 fb 10 4c 24 08    	vmovsd xmm1,QWORD PTR [rsp+0x8]
    1c7f:	c5 53 58 c4          	vaddsd xmm8,xmm5,xmm4
    1c83:	c5 3b 5c 1c 24       	vsubsd xmm11,xmm8,QWORD PTR [rsp]
    1c88:	0f 88 c0 00 00 00    	js     1d4e <main+0xbee>
    1c8e:	c4 61 cb 2a fb       	vcvtsi2sd xmm15,xmm6,rbx
    1c93:	48 85 db             	test   rbx,rbx
    1c96:	0f 88 97 00 00 00    	js     1d33 <main+0xbd3>
    1c9c:	48 8b 9c 24 68 01 00 	mov    rbx,QWORD PTR [rsp+0x168]
    1ca3:	00 
    1ca4:	c4 c1 13 59 ff       	vmulsd xmm7,xmm13,xmm15
    1ca9:	48 85 db             	test   rbx,rbx
    1cac:	78 6e                	js     1d1c <main+0xbbc>
    1cae:	c4 e1 cb 2a c3       	vcvtsi2sd xmm0,xmm6,rbx
    1cb3:	c5 fb 59 15 95 03 00 	vmulsd xmm2,xmm0,QWORD PTR [rip+0x395]        # 2050 <_IO_stdin_used+0x50>
    1cba:	00 
    1cbb:	c4 c1 f9 6e e7       	vmovq  xmm4,r15
    1cc0:	c5 db 58 ac 24 b8 00 	vaddsd xmm5,xmm4,QWORD PTR [rsp+0xb8]
    1cc7:	00 00 
    1cc9:	48 8d 35 40 03 00 00 	lea    rsi,[rip+0x340]        # 2010 <_IO_stdin_used+0x10>
    1cd0:	bf 02 00 00 00       	mov    edi,0x2
    1cd5:	b8 03 00 00 00       	mov    eax,0x3
    1cda:	c4 62 d1 9b 15 65 03 	vfmsub132sd xmm10,xmm5,QWORD PTR [rip+0x365]        # 2048 <_IO_stdin_used+0x48>
    1ce1:	00 00 
    1ce3:	c5 c3 59 f2          	vmulsd xmm6,xmm7,xmm2
    1ce7:	c5 cb 5e d1          	vdivsd xmm2,xmm6,xmm1
    1ceb:	c4 c1 2b 58 c3       	vaddsd xmm0,xmm10,xmm11
    1cf0:	e8 2b f4 ff ff       	call   1120 <__printf_chk@plt>
    1cf5:	48 8b bc 24 98 00 00 	mov    rdi,QWORD PTR [rsp+0x98]
    1cfc:	00 
    1cfd:	e8 ce f3 ff ff       	call   10d0 <free@plt>
    1d02:	4c 89 e7             	mov    rdi,r12
    1d05:	e8 c6 f3 ff ff       	call   10d0 <free@plt>
    1d0a:	4c 89 ef             	mov    rdi,r13
    1d0d:	e8 be f3 ff ff       	call   10d0 <free@plt>
    1d12:	e9 89 f4 ff ff       	jmp    11a0 <main+0x40>
    1d17:	e8 f4 f3 ff ff       	call   1110 <__stack_chk_fail@plt>
    1d1c:	48 89 d9             	mov    rcx,rbx
    1d1f:	83 e3 01             	and    ebx,0x1
    1d22:	48 d1 e9             	shr    rcx,1
    1d25:	48 09 cb             	or     rbx,rcx
    1d28:	c4 e1 cb 2a db       	vcvtsi2sd xmm3,xmm6,rbx
    1d2d:	c5 e3 58 c3          	vaddsd xmm0,xmm3,xmm3
    1d31:	eb 80                	jmp    1cb3 <main+0xb53>
    1d33:	49 89 d8             	mov    r8,rbx
    1d36:	83 e3 01             	and    ebx,0x1
    1d39:	49 d1 e8             	shr    r8,1
    1d3c:	49 09 d8             	or     r8,rbx
    1d3f:	c4 41 cb 2a f0       	vcvtsi2sd xmm14,xmm6,r8
    1d44:	c4 41 0b 58 fe       	vaddsd xmm15,xmm14,xmm14
    1d49:	e9 4e ff ff ff       	jmp    1c9c <main+0xb3c>
    1d4e:	48 89 f7             	mov    rdi,rsi
    1d51:	83 e6 01             	and    esi,0x1
    1d54:	48 d1 ef             	shr    rdi,1
    1d57:	48 09 fe             	or     rsi,rdi
    1d5a:	c4 61 cb 2a e6       	vcvtsi2sd xmm12,xmm6,rsi
    1d5f:	c4 41 1b 58 ec       	vaddsd xmm13,xmm12,xmm12
    1d64:	e9 25 ff ff ff       	jmp    1c8e <main+0xb2e>
    1d69:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001d70 <set_fast_math>:
    1d70:	f3 0f 1e fa          	endbr64
    1d74:	55                   	push   rbp
    1d75:	48 89 e5             	mov    rbp,rsp
    1d78:	0f ae 5d fc          	stmxcsr DWORD PTR [rbp-0x4]
    1d7c:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
    1d7f:	0d 40 80 00 00       	or     eax,0x8040
    1d84:	89 45 f8             	mov    DWORD PTR [rbp-0x8],eax
    1d87:	0f ae 55 f8          	ldmxcsr DWORD PTR [rbp-0x8]
    1d8b:	5d                   	pop    rbp
    1d8c:	c3                   	ret
    1d8d:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000001d90 <_start>:
    1d90:	f3 0f 1e fa          	endbr64
    1d94:	31 ed                	xor    ebp,ebp
    1d96:	49 89 d1             	mov    r9,rdx
    1d99:	5e                   	pop    rsi
    1d9a:	48 89 e2             	mov    rdx,rsp
    1d9d:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
    1da1:	50                   	push   rax
    1da2:	54                   	push   rsp
    1da3:	45 31 c0             	xor    r8d,r8d
    1da6:	31 c9                	xor    ecx,ecx
    1da8:	48 8d 3d b1 f3 ff ff 	lea    rdi,[rip+0xfffffffffffff3b1]        # 1160 <main>
    1daf:	ff 15 23 22 00 00    	call   QWORD PTR [rip+0x2223]        # 3fd8 <__libc_start_main@GLIBC_2.34>
    1db5:	f4                   	hlt
    1db6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1dbd:	00 00 00 

0000000000001dc0 <deregister_tm_clones>:
    1dc0:	48 8d 3d 49 22 00 00 	lea    rdi,[rip+0x2249]        # 4010 <__TMC_END__>
    1dc7:	48 8d 05 42 22 00 00 	lea    rax,[rip+0x2242]        # 4010 <__TMC_END__>
    1dce:	48 39 f8             	cmp    rax,rdi
    1dd1:	74 15                	je     1de8 <deregister_tm_clones+0x28>
    1dd3:	48 8b 05 06 22 00 00 	mov    rax,QWORD PTR [rip+0x2206]        # 3fe0 <_ITM_deregisterTMCloneTable>
    1dda:	48 85 c0             	test   rax,rax
    1ddd:	74 09                	je     1de8 <deregister_tm_clones+0x28>
    1ddf:	ff e0                	jmp    rax
    1de1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    1de8:	c3                   	ret
    1de9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001df0 <register_tm_clones>:
    1df0:	48 8d 3d 19 22 00 00 	lea    rdi,[rip+0x2219]        # 4010 <__TMC_END__>
    1df7:	48 8d 35 12 22 00 00 	lea    rsi,[rip+0x2212]        # 4010 <__TMC_END__>
    1dfe:	48 29 fe             	sub    rsi,rdi
    1e01:	48 89 f0             	mov    rax,rsi
    1e04:	48 c1 ee 3f          	shr    rsi,0x3f
    1e08:	48 c1 f8 03          	sar    rax,0x3
    1e0c:	48 01 c6             	add    rsi,rax
    1e0f:	48 d1 fe             	sar    rsi,1
    1e12:	74 14                	je     1e28 <register_tm_clones+0x38>
    1e14:	48 8b 05 d5 21 00 00 	mov    rax,QWORD PTR [rip+0x21d5]        # 3ff0 <_ITM_registerTMCloneTable>
    1e1b:	48 85 c0             	test   rax,rax
    1e1e:	74 08                	je     1e28 <register_tm_clones+0x38>
    1e20:	ff e0                	jmp    rax
    1e22:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1e28:	c3                   	ret
    1e29:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001e30 <__do_global_dtors_aux>:
    1e30:	f3 0f 1e fa          	endbr64
    1e34:	80 3d d5 21 00 00 00 	cmp    BYTE PTR [rip+0x21d5],0x0        # 4010 <__TMC_END__>
    1e3b:	75 2b                	jne    1e68 <__do_global_dtors_aux+0x38>
    1e3d:	55                   	push   rbp
    1e3e:	48 83 3d b2 21 00 00 	cmp    QWORD PTR [rip+0x21b2],0x0        # 3ff8 <__cxa_finalize@GLIBC_2.2.5>
    1e45:	00 
    1e46:	48 89 e5             	mov    rbp,rsp
    1e49:	74 0c                	je     1e57 <__do_global_dtors_aux+0x27>
    1e4b:	48 8b 3d b6 21 00 00 	mov    rdi,QWORD PTR [rip+0x21b6]        # 4008 <__dso_handle>
    1e52:	e8 69 f2 ff ff       	call   10c0 <__cxa_finalize@plt>
    1e57:	e8 64 ff ff ff       	call   1dc0 <deregister_tm_clones>
    1e5c:	c6 05 ad 21 00 00 01 	mov    BYTE PTR [rip+0x21ad],0x1        # 4010 <__TMC_END__>
    1e63:	5d                   	pop    rbp
    1e64:	c3                   	ret
    1e65:	0f 1f 00             	nop    DWORD PTR [rax]
    1e68:	c3                   	ret
    1e69:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001e70 <frame_dummy>:
    1e70:	f3 0f 1e fa          	endbr64
    1e74:	e9 77 ff ff ff       	jmp    1df0 <register_tm_clones>
    1e79:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001e80 <carregar_matriz>:
    1e80:	41 54                	push   r12
    1e82:	55                   	push   rbp
    1e83:	48 89 f5             	mov    rbp,rsi
    1e86:	48 8d 35 77 01 00 00 	lea    rsi,[rip+0x177]        # 2004 <_IO_stdin_used+0x4>
    1e8d:	53                   	push   rbx
    1e8e:	48 83 ec 20          	sub    rsp,0x20
    1e92:	64 4c 8b 24 25 28 00 	mov    r12,QWORD PTR fs:0x28
    1e99:	00 00 
    1e9b:	4c 89 64 24 18       	mov    QWORD PTR [rsp+0x18],r12
    1ea0:	49 89 d4             	mov    r12,rdx
    1ea3:	e8 88 f2 ff ff       	call   1130 <fopen@plt>
    1ea8:	48 85 c0             	test   rax,rax
    1eab:	0f 84 b1 00 00 00    	je     1f62 <carregar_matriz+0xe2>
    1eb1:	48 89 c1             	mov    rcx,rax
    1eb4:	ba 01 00 00 00       	mov    edx,0x1
    1eb9:	be 08 00 00 00       	mov    esi,0x8
    1ebe:	48 89 ef             	mov    rdi,rbp
    1ec1:	48 89 c3             	mov    rbx,rax
    1ec4:	e8 17 f2 ff ff       	call   10e0 <fread@plt>
    1ec9:	48 83 f8 01          	cmp    rax,0x1
    1ecd:	0f 85 87 00 00 00    	jne    1f5a <carregar_matriz+0xda>
    1ed3:	48 89 d9             	mov    rcx,rbx
    1ed6:	ba 01 00 00 00       	mov    edx,0x1
    1edb:	be 08 00 00 00       	mov    esi,0x8
    1ee0:	4c 89 e7             	mov    rdi,r12
    1ee3:	e8 f8 f1 ff ff       	call   10e0 <fread@plt>
    1ee8:	48 83 f8 01          	cmp    rax,0x1
    1eec:	75 6c                	jne    1f5a <carregar_matriz+0xda>
    1eee:	48 8b 55 00          	mov    rdx,QWORD PTR [rbp+0x0]
    1ef2:	49 0f af 14 24       	imul   rdx,QWORD PTR [r12]
    1ef7:	31 c0                	xor    eax,eax
    1ef9:	48 8d 7c 24 10       	lea    rdi,[rsp+0x10]
    1efe:	be 40 00 00 00       	mov    esi,0x40
    1f03:	48 89 44 24 10       	mov    QWORD PTR [rsp+0x10],rax
    1f08:	48 c1 e2 02          	shl    rdx,0x2
    1f0c:	e8 3f f2 ff ff       	call   1150 <posix_memalign@plt>
    1f11:	85 c0                	test   eax,eax
    1f13:	75 45                	jne    1f5a <carregar_matriz+0xda>
    1f15:	4c 8b 44 24 10       	mov    r8,QWORD PTR [rsp+0x10]
    1f1a:	4d 85 c0             	test   r8,r8
    1f1d:	74 3b                	je     1f5a <carregar_matriz+0xda>
    1f1f:	48 8b 55 00          	mov    rdx,QWORD PTR [rbp+0x0]
    1f23:	49 0f af 14 24       	imul   rdx,QWORD PTR [r12]
    1f28:	48 89 d9             	mov    rcx,rbx
    1f2b:	be 04 00 00 00       	mov    esi,0x4
    1f30:	4c 89 c7             	mov    rdi,r8
    1f33:	4c 89 44 24 08       	mov    QWORD PTR [rsp+0x8],r8
    1f38:	e8 a3 f1 ff ff       	call   10e0 <fread@plt>
    1f3d:	48 8b 4d 00          	mov    rcx,QWORD PTR [rbp+0x0]
    1f41:	49 0f af 0c 24       	imul   rcx,QWORD PTR [r12]
    1f46:	48 39 c1             	cmp    rcx,rax
    1f49:	75 35                	jne    1f80 <carregar_matriz+0x100>
    1f4b:	48 89 df             	mov    rdi,rbx
    1f4e:	e8 ad f1 ff ff       	call   1100 <fclose@plt>
    1f53:	48 8b 74 24 08       	mov    rsi,QWORD PTR [rsp+0x8]
    1f58:	eb 0a                	jmp    1f64 <carregar_matriz+0xe4>
    1f5a:	48 89 df             	mov    rdi,rbx
    1f5d:	e8 9e f1 ff ff       	call   1100 <fclose@plt>
    1f62:	31 f6                	xor    esi,esi
    1f64:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
    1f69:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    1f70:	00 00 
    1f72:	75 20                	jne    1f94 <carregar_matriz+0x114>
    1f74:	48 83 c4 20          	add    rsp,0x20
    1f78:	48 89 f0             	mov    rax,rsi
    1f7b:	5b                   	pop    rbx
    1f7c:	5d                   	pop    rbp
    1f7d:	41 5c                	pop    r12
    1f7f:	c3                   	ret
    1f80:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
    1f85:	e8 46 f1 ff ff       	call   10d0 <free@plt>
    1f8a:	48 89 df             	mov    rdi,rbx
    1f8d:	e8 6e f1 ff ff       	call   1100 <fclose@plt>
    1f92:	eb ce                	jmp    1f62 <carregar_matriz+0xe2>
    1f94:	e8 77 f1 ff ff       	call   1110 <__stack_chk_fail@plt>

Disassembly of section .fini:

0000000000001f9c <_fini>:
    1f9c:	f3 0f 1e fa          	endbr64
    1fa0:	48 83 ec 08          	sub    rsp,0x8
    1fa4:	48 83 c4 08          	add    rsp,0x8
    1fa8:	c3                   	ret
