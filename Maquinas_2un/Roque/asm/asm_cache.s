
matmul_cache: formato do arquivo elf64-x86-64


Desmontagem da seção .init:

0000000000001000 <_init>:
    1000:	f3 0f 1e fa          	endbr64
    1004:	48 83 ec 08          	sub    rsp,0x8
    1008:	48 8b 05 d9 2f 00 00 	mov    rax,QWORD PTR [rip+0x2fd9]        # 3fe8 <__gmon_start__@Base>
    100f:	48 85 c0             	test   rax,rax
    1012:	74 02                	je     1016 <_init+0x16>
    1014:	ff d0                	call   rax
    1016:	48 83 c4 08          	add    rsp,0x8
    101a:	c3                   	ret

Desmontagem da seção .plt:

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

Desmontagem da seção .plt.got:

00000000000010c0 <__cxa_finalize@plt>:
    10c0:	f3 0f 1e fa          	endbr64
    10c4:	ff 25 2e 2f 00 00    	jmp    QWORD PTR [rip+0x2f2e]        # 3ff8 <__cxa_finalize@GLIBC_2.2.5>
    10ca:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Desmontagem da seção .plt.sec:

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

Desmontagem da seção .text:

0000000000001160 <main>:
    1160:	f3 0f 1e fa          	endbr64
    1164:	4c 8d 54 24 08       	lea    r10,[rsp+0x8]
    1169:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
    116d:	41 ff 72 f8          	push   QWORD PTR [r10-0x8]
    1171:	55                   	push   rbp
    1172:	48 89 e5             	mov    rbp,rsp
    1175:	41 57                	push   r15
    1177:	41 56                	push   r14
    1179:	41 55                	push   r13
    117b:	41 54                	push   r12
    117d:	41 52                	push   r10
    117f:	53                   	push   rbx
    1180:	48 81 ec c0 01 00 00 	sub    rsp,0x1c0
    1187:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    118e:	00 00 
    1190:	48 89 45 c8          	mov    QWORD PTR [rbp-0x38],rax
    1194:	31 c0                	xor    eax,eax
    1196:	83 ff 04             	cmp    edi,0x4
    1199:	74 3b                	je     11d6 <main+0x76>
    119b:	c7 85 cc fe ff ff 01 	mov    DWORD PTR [rbp-0x134],0x1
    11a2:	00 00 00 
    11a5:	48 8b 45 c8          	mov    rax,QWORD PTR [rbp-0x38]
    11a9:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    11b0:	00 00 
    11b2:	0f 85 77 0b 00 00    	jne    1d2f <main+0xbcf>
    11b8:	8b 85 cc fe ff ff    	mov    eax,DWORD PTR [rbp-0x134]
    11be:	48 81 c4 c0 01 00 00 	add    rsp,0x1c0
    11c5:	5b                   	pop    rbx
    11c6:	41 59                	pop    r9
    11c8:	41 5c                	pop    r12
    11ca:	41 5d                	pop    r13
    11cc:	41 5e                	pop    r14
    11ce:	41 5f                	pop    r15
    11d0:	5d                   	pop    rbp
    11d1:	49 8d 61 f8          	lea    rsp,[r9-0x8]
    11d5:	c3                   	ret
    11d6:	49 89 f4             	mov    r12,rsi
    11d9:	bf 01 00 00 00       	mov    edi,0x1
    11de:	48 8d 75 b0          	lea    rsi,[rbp-0x50]
    11e2:	48 89 b5 f0 fe ff ff 	mov    QWORD PTR [rbp-0x110],rsi
    11e9:	e8 02 ff ff ff       	call   10f0 <clock_gettime@plt>
    11ee:	48 8b 55 b8          	mov    rdx,QWORD PTR [rbp-0x48]
    11f2:	48 8b 45 b0          	mov    rax,QWORD PTR [rbp-0x50]
    11f6:	48 8d 75 90          	lea    rsi,[rbp-0x70]
    11fa:	49 8b 7c 24 08       	mov    rdi,QWORD PTR [r12+0x8]
    11ff:	48 89 b5 80 fe ff ff 	mov    QWORD PTR [rbp-0x180],rsi
    1206:	48 89 95 b8 fe ff ff 	mov    QWORD PTR [rbp-0x148],rdx
    120d:	48 8d 55 98          	lea    rdx,[rbp-0x68]
    1211:	48 89 85 c0 fe ff ff 	mov    QWORD PTR [rbp-0x140],rax
    1218:	e8 83 0c 00 00       	call   1ea0 <carregar_matriz>
    121d:	49 8b 7c 24 10       	mov    rdi,QWORD PTR [r12+0x10]
    1222:	48 8d 55 a8          	lea    rdx,[rbp-0x58]
    1226:	48 8d 75 a0          	lea    rsi,[rbp-0x60]
    122a:	49 89 c6             	mov    r14,rax
    122d:	48 89 85 e8 fe ff ff 	mov    QWORD PTR [rbp-0x118],rax
    1234:	48 89 95 78 fe ff ff 	mov    QWORD PTR [rbp-0x188],rdx
    123b:	e8 60 0c 00 00       	call   1ea0 <carregar_matriz>
    1240:	4d 85 f6             	test   r14,r14
    1243:	49 89 c7             	mov    r15,rax
    1246:	74 0f                	je     1257 <main+0xf7>
    1248:	48 85 c0             	test   rax,rax
    124b:	74 0a                	je     1257 <main+0xf7>
    124d:	48 8b 5d 98          	mov    rbx,QWORD PTR [rbp-0x68]
    1251:	48 3b 5d a0          	cmp    rbx,QWORD PTR [rbp-0x60]
    1255:	74 19                	je     1270 <main+0x110>
    1257:	48 8b bd e8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x118]
    125e:	e8 6d fe ff ff       	call   10d0 <free@plt>
    1263:	4c 89 ff             	mov    rdi,r15
    1266:	e8 65 fe ff ff       	call   10d0 <free@plt>
    126b:	e9 2b ff ff ff       	jmp    119b <main+0x3b>
    1270:	48 8b 55 90          	mov    rdx,QWORD PTR [rbp-0x70]
    1274:	48 0f af 55 a8       	imul   rdx,QWORD PTR [rbp-0x58]
    1279:	31 c9                	xor    ecx,ecx
    127b:	be 40 00 00 00       	mov    esi,0x40
    1280:	48 8b bd f0 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x110]
    1287:	48 89 4d b0          	mov    QWORD PTR [rbp-0x50],rcx
    128b:	48 c1 e2 02          	shl    rdx,0x2
    128f:	e8 bc fe ff ff       	call   1150 <posix_memalign@plt>
    1294:	85 c0                	test   eax,eax
    1296:	89 85 cc fe ff ff    	mov    DWORD PTR [rbp-0x134],eax
    129c:	75 b9                	jne    1257 <main+0xf7>
    129e:	4c 8b 75 b0          	mov    r14,QWORD PTR [rbp-0x50]
    12a2:	4d 85 f6             	test   r14,r14
    12a5:	74 b0                	je     1257 <main+0xf7>
    12a7:	48 8b 55 90          	mov    rdx,QWORD PTR [rbp-0x70]
    12ab:	45 31 d2             	xor    r10d,r10d
    12ae:	48 0f af 55 a8       	imul   rdx,QWORD PTR [rbp-0x58]
    12b3:	eb 0c                	jmp    12c1 <main+0x161>
    12b5:	43 c7 04 96 00 00 00 	mov    DWORD PTR [r14+r10*4],0x0
    12bc:	00 
    12bd:	49 83 c2 01          	add    r10,0x1
    12c1:	4c 39 d2             	cmp    rdx,r10
    12c4:	75 ef                	jne    12b5 <main+0x155>
    12c6:	48 8b b5 f0 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x110]
    12cd:	bf 01 00 00 00       	mov    edi,0x1
    12d2:	e8 19 fe ff ff       	call   10f0 <clock_gettime@plt>
    12d7:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
    12db:	bf 10 00 00 00       	mov    edi,0x10
    12e0:	c4 e1 e3 2a 45 b0    	vcvtsi2sd xmm0,xmm3,QWORD PTR [rbp-0x50]
    12e6:	c4 e1 e3 2a 4d b8    	vcvtsi2sd xmm1,xmm3,QWORD PTR [rbp-0x48]
    12ec:	c5 fb 11 85 a0 fe ff 	vmovsd QWORD PTR [rbp-0x160],xmm0
    12f3:	ff 
    12f4:	c5 fb 11 8d 98 fe ff 	vmovsd QWORD PTR [rbp-0x168],xmm1
    12fb:	ff 
    12fc:	4c 6b c7 0c          	imul   r8,rdi,0xc
    1300:	49 89 f9             	mov    r9,rdi
    1303:	48 83 c7 10          	add    rdi,0x10
    1307:	49 81 c0 c0 00 00 00 	add    r8,0xc0
    130e:	4c 0f af c7          	imul   r8,rdi
    1312:	49 81 f8 00 00 18 00 	cmp    r8,0x180000
    1319:	76 e1                	jbe    12fc <main+0x19c>
    131b:	41 bb 00 04 00 00    	mov    r11d,0x400
    1321:	48 8b b5 f0 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x110]
    1328:	bf 01 00 00 00       	mov    edi,0x1
    132d:	4d 39 d9             	cmp    r9,r11
    1330:	4d 0f 47 cb          	cmova  r9,r11
    1334:	41 bb 10 00 00 00    	mov    r11d,0x10
    133a:	4d 39 d9             	cmp    r9,r11
    133d:	4d 0f 43 d9          	cmovae r11,r9
    1341:	4c 89 5d 80          	mov    QWORD PTR [rbp-0x80],r11
    1345:	e8 a6 fd ff ff       	call   10f0 <clock_gettime@plt>
    134a:	4c 8b 6d a8          	mov    r13,QWORD PTR [rbp-0x58]
    134e:	c5 e8 57 d2          	vxorps xmm2,xmm2,xmm2
    1352:	49 89 da             	mov    r10,rbx
    1355:	4c 8b 5d 80          	mov    r11,QWORD PTR [rbp-0x80]
    1359:	c4 e1 eb 2a 6d b8    	vcvtsi2sd xmm5,xmm2,QWORD PTR [rbp-0x48]
    135f:	31 d2                	xor    edx,edx
    1361:	4c 89 f1             	mov    rcx,r14
    1364:	4d 89 e9             	mov    r9,r13
    1367:	c4 e1 eb 2a 65 b0    	vcvtsi2sd xmm4,xmm2,QWORD PTR [rbp-0x50]
    136d:	48 8b 75 90          	mov    rsi,QWORD PTR [rbp-0x70]
    1371:	4d 89 fe             	mov    r14,r15
    1374:	c5 d3 59 35 cc 0c 00 	vmulsd xmm6,xmm5,QWORD PTR [rip+0xccc]        # 2048 <_IO_stdin_used+0x48>
    137b:	00 
    137c:	4d 0f af cb          	imul   r9,r11
    1380:	48 8d 04 9d 00 00 00 	lea    rax,[rbx*4+0x0]
    1387:	00 
    1388:	48 89 95 d0 fe ff ff 	mov    QWORD PTR [rbp-0x130],rdx
    138f:	4d 0f af d3          	imul   r10,r11
    1393:	4c 89 6d 88          	mov    QWORD PTR [rbp-0x78],r13
    1397:	45 31 c0             	xor    r8d,r8d
    139a:	49 89 cf             	mov    r15,rcx
    139d:	48 89 85 08 ff ff ff 	mov    QWORD PTR [rbp-0xf8],rax
    13a4:	4a 8d 3c ad 00 00 00 	lea    rdi,[r13*4+0x0]
    13ab:	00 
    13ac:	48 89 95 d8 fe ff ff 	mov    QWORD PTR [rbp-0x128],rdx
    13b3:	4c 89 a5 70 fe ff ff 	mov    QWORD PTR [rbp-0x190],r12
    13ba:	4d 89 d5             	mov    r13,r10
    13bd:	4d 89 cc             	mov    r12,r9
    13c0:	c5 fb 11 a5 b0 fe ff 	vmovsd QWORD PTR [rbp-0x150],xmm4
    13c7:	ff 
    13c8:	c5 fb 11 b5 a8 fe ff 	vmovsd QWORD PTR [rbp-0x158],xmm6
    13cf:	ff 
    13d0:	48 39 b5 d8 fe ff ff 	cmp    QWORD PTR [rbp-0x128],rsi
    13d7:	0f 83 7c 07 00 00    	jae    1b59 <main+0x9f9>
    13dd:	48 8b 95 d8 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x128]
    13e4:	48 89 f0             	mov    rax,rsi
    13e7:	4d 8d 0c 13          	lea    r9,[r11+rdx*1]
    13eb:	49 39 f1             	cmp    r9,rsi
    13ee:	49 0f 46 c1          	cmovbe rax,r9
    13f2:	48 85 db             	test   rbx,rbx
    13f5:	48 89 85 10 ff ff ff 	mov    QWORD PTR [rbp-0xf0],rax
    13fc:	0f 84 4a 04 00 00    	je     184c <main+0x6ec>
    1402:	48 83 7d 88 00       	cmp    QWORD PTR [rbp-0x78],0x0
    1407:	0f 84 3f 04 00 00    	je     184c <main+0x6ec>
    140d:	48 39 c2             	cmp    rdx,rax
    1410:	0f 83 36 04 00 00    	jae    184c <main+0x6ec>
    1416:	48 89 b5 68 fe ff ff 	mov    QWORD PTR [rbp-0x198],rsi
    141d:	31 c9                	xor    ecx,ecx
    141f:	31 c0                	xor    eax,eax
    1421:	4c 89 ad 60 fe ff ff 	mov    QWORD PTR [rbp-0x1a0],r13
    1428:	48 89 8d 20 ff ff ff 	mov    QWORD PTR [rbp-0xe0],rcx
    142f:	4c 89 d9             	mov    rcx,r11
    1432:	49 89 c5             	mov    r13,rax
    1435:	48 01 c8             	add    rax,rcx
    1438:	48 39 c3             	cmp    rbx,rax
    143b:	48 89 c6             	mov    rsi,rax
    143e:	48 0f 46 f3          	cmovbe rsi,rbx
    1442:	49 39 f5             	cmp    r13,rsi
    1445:	0f 83 e0 03 00 00    	jae    182b <main+0x6cb>
    144b:	4c 8b 95 e8 fe ff ff 	mov    r10,QWORD PTR [rbp-0x118]
    1452:	4e 8d 1c 06          	lea    r11,[rsi+r8*1]
    1456:	48 c7 85 18 ff ff ff 	mov    QWORD PTR [rbp-0xe8],0x0
    145d:	00 00 00 00 
    1461:	48 89 9d 58 fe ff ff 	mov    QWORD PTR [rbp-0x1a8],rbx
    1468:	4b 8d 14 9a          	lea    rdx,[r10+r11*4]
    146c:	4d 89 eb             	mov    r11,r13
    146f:	4c 89 8d 50 fe ff ff 	mov    QWORD PTR [rbp-0x1b0],r9
    1476:	49 29 f3             	sub    r11,rsi
    1479:	48 8b b5 20 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xe0]
    1480:	48 89 95 90 fe ff ff 	mov    QWORD PTR [rbp-0x170],rdx
    1487:	48 89 85 48 fe ff ff 	mov    QWORD PTR [rbp-0x1b8],rax
    148e:	48 8b 95 d0 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x130]
    1495:	4e 8d 2c 9d 00 00 00 	lea    r13,[r11*4+0x0]
    149c:	00 
    149d:	4c 89 a5 40 fe ff ff 	mov    QWORD PTR [rbp-0x1c0],r12
    14a4:	4d 8d 14 b6          	lea    r10,[r14+rsi*4]
    14a8:	31 f6                	xor    esi,esi
    14aa:	4c 89 85 38 fe ff ff 	mov    QWORD PTR [rbp-0x1c8],r8
    14b1:	4c 89 ad 00 ff ff ff 	mov    QWORD PTR [rbp-0x100],r13
    14b8:	49 89 fd             	mov    r13,rdi
    14bb:	4c 89 95 88 fe ff ff 	mov    QWORD PTR [rbp-0x178],r10
    14c2:	49 89 ca             	mov    r10,rcx
    14c5:	48 89 d1             	mov    rcx,rdx
    14c8:	48 8b 7d 88          	mov    rdi,QWORD PTR [rbp-0x78]
    14cc:	49 89 f1             	mov    r9,rsi
    14cf:	48 89 b5 68 ff ff ff 	mov    QWORD PTR [rbp-0x98],rsi
    14d6:	4c 01 d6             	add    rsi,r10
    14d9:	48 39 fe             	cmp    rsi,rdi
    14dc:	48 0f 46 fe          	cmovbe rdi,rsi
    14e0:	49 39 f9             	cmp    r9,rdi
    14e3:	48 89 bd 60 ff ff ff 	mov    QWORD PTR [rbp-0xa0],rdi
    14ea:	0f 83 fb 02 00 00    	jae    17eb <main+0x68b>
    14f0:	4c 8b a5 d0 fe ff ff 	mov    r12,QWORD PTR [rbp-0x130]
    14f7:	48 8b 9d 88 fe ff ff 	mov    rbx,QWORD PTR [rbp-0x178]
    14fe:	48 89 8d 70 ff ff ff 	mov    QWORD PTR [rbp-0x90],rcx
    1505:	49 8d 04 8f          	lea    rax,[r15+rcx*4]
    1509:	48 89 b5 30 fe ff ff 	mov    QWORD PTR [rbp-0x1d0],rsi
    1510:	4e 8d 04 27          	lea    r8,[rdi+r12*1]
    1514:	4c 29 cf             	sub    rdi,r9
    1517:	4e 8d 1c 8b          	lea    r11,[rbx+r9*4]
    151b:	48 89 8d 28 fe ff ff 	mov    QWORD PTR [rbp-0x1d8],rcx
    1522:	48 89 fa             	mov    rdx,rdi
    1525:	4c 89 9d f8 fe ff ff 	mov    QWORD PTR [rbp-0x108],r11
    152c:	4c 8d 67 ff          	lea    r12,[rdi-0x1]
    1530:	49 89 fb             	mov    r11,rdi
    1533:	48 c1 ea 03          	shr    rdx,0x3
    1537:	41 83 e3 07          	and    r11d,0x7
    153b:	48 89 bd e0 fe ff ff 	mov    QWORD PTR [rbp-0x120],rdi
    1542:	48 8b 9d 90 fe ff ff 	mov    rbx,QWORD PTR [rbp-0x170]
    1549:	48 c1 e2 05          	shl    rdx,0x5
    154d:	4c 89 9d 58 ff ff ff 	mov    QWORD PTR [rbp-0xa8],r11
    1554:	4f 8d 04 87          	lea    r8,[r15+r8*4]
    1558:	48 89 95 78 ff ff ff 	mov    QWORD PTR [rbp-0x88],rdx
    155f:	48 89 fa             	mov    rdx,rdi
    1562:	48 83 e2 f8          	and    rdx,0xfffffffffffffff8
    1566:	4c 89 95 20 fe ff ff 	mov    QWORD PTR [rbp-0x1e0],r10
    156d:	48 29 d7             	sub    rdi,rdx
    1570:	4e 8d 0c 0a          	lea    r9,[rdx+r9*1]
    1574:	48 89 95 30 ff ff ff 	mov    QWORD PTR [rbp-0xd0],rdx
    157b:	48 89 bd 48 ff ff ff 	mov    QWORD PTR [rbp-0xb8],rdi
    1582:	48 8d 7f ff          	lea    rdi,[rdi-0x1]
    1586:	48 89 bd 40 ff ff ff 	mov    QWORD PTR [rbp-0xc0],rdi
    158d:	4c 89 8d 38 ff ff ff 	mov    QWORD PTR [rbp-0xc8],r9
    1594:	4c 8b 8d d8 fe ff ff 	mov    r9,QWORD PTR [rbp-0x128]
    159b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
    15a0:	48 8b 8d 70 ff ff ff 	mov    rcx,QWORD PTR [rbp-0x90]
    15a7:	48 8b b5 18 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xe8]
    15ae:	4c 89 8d 28 ff ff ff 	mov    QWORD PTR [rbp-0xd8],r9
    15b5:	48 8b 95 f8 fe ff ff 	mov    rdx,QWORD PTR [rbp-0x108]
    15bc:	48 01 ce             	add    rsi,rcx
    15bf:	48 8b 8d 00 ff ff ff 	mov    rcx,QWORD PTR [rbp-0x100]
    15c6:	48 89 b5 50 ff ff ff 	mov    QWORD PTR [rbp-0xb0],rsi
    15cd:	48 8b b5 20 ff ff ff 	mov    rsi,QWORD PTR [rbp-0xe0]
    15d4:	48 01 d9             	add    rcx,rbx
    15d7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
    15de:	00 00 
    15e0:	49 83 fc 02          	cmp    r12,0x2
    15e4:	c5 fa 10 39          	vmovss xmm7,DWORD PTR [rcx]
    15e8:	0f 86 3a 05 00 00    	jbe    1b28 <main+0x9c8>
    15ee:	4c 8d 4a 04          	lea    r9,[rdx+0x4]
    15f2:	49 89 c2             	mov    r10,rax
    15f5:	48 89 c7             	mov    rdi,rax
    15f8:	4d 29 ca             	sub    r10,r9
    15fb:	49 89 d1             	mov    r9,rdx
    15fe:	49 83 fa 18          	cmp    r10,0x18
    1602:	0f 87 60 02 00 00    	ja     1868 <main+0x708>
    1608:	4d 89 c3             	mov    r11,r8
    160b:	49 29 c3             	sub    r11,rax
    160e:	49 83 eb 04          	sub    r11,0x4
    1612:	49 c1 eb 02          	shr    r11,0x2
    1616:	49 83 c3 01          	add    r11,0x1
    161a:	41 83 e3 07          	and    r11d,0x7
    161e:	0f 84 d4 00 00 00    	je     16f8 <main+0x598>
    1624:	49 83 fb 01          	cmp    r11,0x1
    1628:	0f 84 aa 00 00 00    	je     16d8 <main+0x578>
    162e:	49 83 fb 02          	cmp    r11,0x2
    1632:	0f 84 89 00 00 00    	je     16c1 <main+0x561>
    1638:	49 83 fb 03          	cmp    r11,0x3
    163c:	74 6c                	je     16aa <main+0x54a>
    163e:	49 83 fb 04          	cmp    r11,0x4
    1642:	74 4f                	je     1693 <main+0x533>
    1644:	49 83 fb 05          	cmp    r11,0x5
    1648:	74 32                	je     167c <main+0x51c>
    164a:	49 83 fb 06          	cmp    r11,0x6
    164e:	74 15                	je     1665 <main+0x505>
    1650:	c5 7a 10 22          	vmovss xmm12,DWORD PTR [rdx]
    1654:	c4 62 41 a9 20       	vfmadd213ss xmm12,xmm7,DWORD PTR [rax]
    1659:	48 8d 78 04          	lea    rdi,[rax+0x4]
    165d:	4c 8d 4a 04          	lea    r9,[rdx+0x4]
    1661:	c5 7a 11 20          	vmovss DWORD PTR [rax],xmm12
    1665:	c4 41 7a 10 29       	vmovss xmm13,DWORD PTR [r9]
    166a:	c4 62 41 a9 2f       	vfmadd213ss xmm13,xmm7,DWORD PTR [rdi]
    166f:	49 83 c1 04          	add    r9,0x4
    1673:	48 83 c7 04          	add    rdi,0x4
    1677:	c5 7a 11 6f fc       	vmovss DWORD PTR [rdi-0x4],xmm13
    167c:	c4 41 7a 10 31       	vmovss xmm14,DWORD PTR [r9]
    1681:	c4 62 41 a9 37       	vfmadd213ss xmm14,xmm7,DWORD PTR [rdi]
    1686:	49 83 c1 04          	add    r9,0x4
    168a:	48 83 c7 04          	add    rdi,0x4
    168e:	c5 7a 11 77 fc       	vmovss DWORD PTR [rdi-0x4],xmm14
    1693:	c4 41 7a 10 39       	vmovss xmm15,DWORD PTR [r9]
    1698:	c4 62 41 a9 3f       	vfmadd213ss xmm15,xmm7,DWORD PTR [rdi]
    169d:	49 83 c1 04          	add    r9,0x4
    16a1:	48 83 c7 04          	add    rdi,0x4
    16a5:	c5 7a 11 7f fc       	vmovss DWORD PTR [rdi-0x4],xmm15
    16aa:	c4 c1 7a 10 19       	vmovss xmm3,DWORD PTR [r9]
    16af:	c4 e2 41 a9 1f       	vfmadd213ss xmm3,xmm7,DWORD PTR [rdi]
    16b4:	49 83 c1 04          	add    r9,0x4
    16b8:	48 83 c7 04          	add    rdi,0x4
    16bc:	c5 fa 11 5f fc       	vmovss DWORD PTR [rdi-0x4],xmm3
    16c1:	c4 c1 7a 10 01       	vmovss xmm0,DWORD PTR [r9]
    16c6:	c4 e2 41 a9 07       	vfmadd213ss xmm0,xmm7,DWORD PTR [rdi]
    16cb:	49 83 c1 04          	add    r9,0x4
    16cf:	48 83 c7 04          	add    rdi,0x4
    16d3:	c5 fa 11 47 fc       	vmovss DWORD PTR [rdi-0x4],xmm0
    16d8:	c4 c1 7a 10 11       	vmovss xmm2,DWORD PTR [r9]
    16dd:	c4 e2 41 a9 17       	vfmadd213ss xmm2,xmm7,DWORD PTR [rdi]
    16e2:	48 83 c7 04          	add    rdi,0x4
    16e6:	49 83 c1 04          	add    r9,0x4
    16ea:	c5 fa 11 57 fc       	vmovss DWORD PTR [rdi-0x4],xmm2
    16ef:	4c 39 c7             	cmp    rdi,r8
    16f2:	0f 84 98 00 00 00    	je     1790 <main+0x630>
    16f8:	c4 c1 7a 10 21       	vmovss xmm4,DWORD PTR [r9]
    16fd:	c4 e2 41 a9 27       	vfmadd213ss xmm4,xmm7,DWORD PTR [rdi]
    1702:	48 83 c7 20          	add    rdi,0x20
    1706:	49 83 c1 20          	add    r9,0x20
    170a:	c5 fa 11 67 e0       	vmovss DWORD PTR [rdi-0x20],xmm4
    170f:	c4 c1 7a 10 49 e4    	vmovss xmm1,DWORD PTR [r9-0x1c]
    1715:	c4 e2 41 a9 4f e4    	vfmadd213ss xmm1,xmm7,DWORD PTR [rdi-0x1c]
    171b:	c5 fa 11 4f e4       	vmovss DWORD PTR [rdi-0x1c],xmm1
    1720:	c4 c1 7a 10 71 e8    	vmovss xmm6,DWORD PTR [r9-0x18]
    1726:	c4 e2 41 a9 77 e8    	vfmadd213ss xmm6,xmm7,DWORD PTR [rdi-0x18]
    172c:	c5 fa 11 77 e8       	vmovss DWORD PTR [rdi-0x18],xmm6
    1731:	c4 41 7a 10 41 ec    	vmovss xmm8,DWORD PTR [r9-0x14]
    1737:	c4 62 41 a9 47 ec    	vfmadd213ss xmm8,xmm7,DWORD PTR [rdi-0x14]
    173d:	c5 7a 11 47 ec       	vmovss DWORD PTR [rdi-0x14],xmm8
    1742:	c4 c1 7a 10 69 f0    	vmovss xmm5,DWORD PTR [r9-0x10]
    1748:	c4 e2 41 a9 6f f0    	vfmadd213ss xmm5,xmm7,DWORD PTR [rdi-0x10]
    174e:	c5 fa 11 6f f0       	vmovss DWORD PTR [rdi-0x10],xmm5
    1753:	c4 41 7a 10 49 f4    	vmovss xmm9,DWORD PTR [r9-0xc]
    1759:	c4 62 41 a9 4f f4    	vfmadd213ss xmm9,xmm7,DWORD PTR [rdi-0xc]
    175f:	c5 7a 11 4f f4       	vmovss DWORD PTR [rdi-0xc],xmm9
    1764:	c4 41 7a 10 51 f8    	vmovss xmm10,DWORD PTR [r9-0x8]
    176a:	c4 62 41 a9 57 f8    	vfmadd213ss xmm10,xmm7,DWORD PTR [rdi-0x8]
    1770:	c5 7a 11 57 f8       	vmovss DWORD PTR [rdi-0x8],xmm10
    1775:	c4 41 7a 10 59 fc    	vmovss xmm11,DWORD PTR [r9-0x4]
    177b:	c4 62 41 a9 5f fc    	vfmadd213ss xmm11,xmm7,DWORD PTR [rdi-0x4]
    1781:	c5 7a 11 5f fc       	vmovss DWORD PTR [rdi-0x4],xmm11
    1786:	4c 39 c7             	cmp    rdi,r8
    1789:	0f 85 69 ff ff ff    	jne    16f8 <main+0x598>
    178f:	90                   	nop
    1790:	4c 8b 55 88          	mov    r10,QWORD PTR [rbp-0x78]
    1794:	48 83 c1 04          	add    rcx,0x4
    1798:	4c 01 ea             	add    rdx,r13
    179b:	4c 01 d6             	add    rsi,r10
    179e:	48 39 d9             	cmp    rcx,rbx
    17a1:	0f 85 39 fe ff ff    	jne    15e0 <main+0x480>
    17a7:	4c 8b 8d 28 ff ff ff 	mov    r9,QWORD PTR [rbp-0xd8]
    17ae:	48 8b 8d 08 ff ff ff 	mov    rcx,QWORD PTR [rbp-0xf8]
    17b5:	4c 01 e8             	add    rax,r13
    17b8:	4d 01 e8             	add    r8,r13
    17bb:	4c 01 95 70 ff ff ff 	add    QWORD PTR [rbp-0x90],r10
    17c2:	49 83 c1 01          	add    r9,0x1
    17c6:	48 01 cb             	add    rbx,rcx
    17c9:	4c 39 8d 10 ff ff ff 	cmp    QWORD PTR [rbp-0xf0],r9
    17d0:	0f 85 ca fd ff ff    	jne    15a0 <main+0x440>
    17d6:	48 8b b5 30 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x1d0]
    17dd:	48 8b 8d 28 fe ff ff 	mov    rcx,QWORD PTR [rbp-0x1d8]
    17e4:	4c 8b 95 20 fe ff ff 	mov    r10,QWORD PTR [rbp-0x1e0]
    17eb:	48 8b 55 88          	mov    rdx,QWORD PTR [rbp-0x78]
    17ef:	4c 29 95 18 ff ff ff 	sub    QWORD PTR [rbp-0xe8],r10
    17f6:	4c 01 d1             	add    rcx,r10
    17f9:	48 39 d6             	cmp    rsi,rdx
    17fc:	0f 82 c6 fc ff ff    	jb     14c8 <main+0x368>
    1802:	48 8b 9d 58 fe ff ff 	mov    rbx,QWORD PTR [rbp-0x1a8]
    1809:	4c 8b 8d 50 fe ff ff 	mov    r9,QWORD PTR [rbp-0x1b0]
    1810:	4c 89 ef             	mov    rdi,r13
    1813:	4c 89 d1             	mov    rcx,r10
    1816:	48 8b 85 48 fe ff ff 	mov    rax,QWORD PTR [rbp-0x1b8]
    181d:	4c 8b a5 40 fe ff ff 	mov    r12,QWORD PTR [rbp-0x1c0]
    1824:	4c 8b 85 38 fe ff ff 	mov    r8,QWORD PTR [rbp-0x1c8]
    182b:	4c 01 a5 20 ff ff ff 	add    QWORD PTR [rbp-0xe0],r12
    1832:	48 39 d8             	cmp    rax,rbx
    1835:	0f 82 f7 fb ff ff    	jb     1432 <main+0x2d2>
    183b:	48 8b b5 68 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x198]
    1842:	4c 8b ad 60 fe ff ff 	mov    r13,QWORD PTR [rbp-0x1a0]
    1849:	49 89 cb             	mov    r11,rcx
    184c:	4c 01 a5 d0 fe ff ff 	add    QWORD PTR [rbp-0x130],r12
    1853:	4d 01 e8             	add    r8,r13
    1856:	4c 89 8d d8 fe ff ff 	mov    QWORD PTR [rbp-0x128],r9
    185d:	e9 6e fb ff ff       	jmp    13d0 <main+0x270>
    1862:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1868:	49 83 fc 06          	cmp    r12,0x6
    186c:	0f 86 c1 02 00 00    	jbe    1b33 <main+0x9d3>
    1872:	4c 8b 8d 78 ff ff ff 	mov    r9,QWORD PTR [rbp-0x88]
    1879:	31 ff                	xor    edi,edi
    187b:	c4 e2 7d 18 ef       	vbroadcastss ymm5,xmm7
    1880:	4d 8d 51 e0          	lea    r10,[r9-0x20]
    1884:	49 c1 ea 05          	shr    r10,0x5
    1888:	49 83 c2 01          	add    r10,0x1
    188c:	41 83 e2 07          	and    r10d,0x7
    1890:	0f 84 c2 00 00 00    	je     1958 <main+0x7f8>
    1896:	49 83 fa 01          	cmp    r10,0x1
    189a:	0f 84 94 00 00 00    	je     1934 <main+0x7d4>
    18a0:	49 83 fa 02          	cmp    r10,0x2
    18a4:	74 7a                	je     1920 <main+0x7c0>
    18a6:	49 83 fa 03          	cmp    r10,0x3
    18aa:	74 60                	je     190c <main+0x7ac>
    18ac:	49 83 fa 04          	cmp    r10,0x4
    18b0:	74 46                	je     18f8 <main+0x798>
    18b2:	49 83 fa 05          	cmp    r10,0x5
    18b6:	74 2c                	je     18e4 <main+0x784>
    18b8:	49 83 fa 06          	cmp    r10,0x6
    18bc:	74 12                	je     18d0 <main+0x770>
    18be:	c5 fc 10 32          	vmovups ymm6,YMMWORD PTR [rdx]
    18c2:	c4 e2 55 a8 30       	vfmadd213ps ymm6,ymm5,YMMWORD PTR [rax]
    18c7:	bf 20 00 00 00       	mov    edi,0x20
    18cc:	c5 fc 11 30          	vmovups YMMWORD PTR [rax],ymm6
    18d0:	c5 7c 10 04 3a       	vmovups ymm8,YMMWORD PTR [rdx+rdi*1]
    18d5:	c4 62 55 a8 04 38    	vfmadd213ps ymm8,ymm5,YMMWORD PTR [rax+rdi*1]
    18db:	c5 7c 11 04 38       	vmovups YMMWORD PTR [rax+rdi*1],ymm8
    18e0:	48 83 c7 20          	add    rdi,0x20
    18e4:	c5 7c 10 0c 3a       	vmovups ymm9,YMMWORD PTR [rdx+rdi*1]
    18e9:	c4 62 55 a8 0c 38    	vfmadd213ps ymm9,ymm5,YMMWORD PTR [rax+rdi*1]
    18ef:	c5 7c 11 0c 38       	vmovups YMMWORD PTR [rax+rdi*1],ymm9
    18f4:	48 83 c7 20          	add    rdi,0x20
    18f8:	c5 7c 10 14 3a       	vmovups ymm10,YMMWORD PTR [rdx+rdi*1]
    18fd:	c4 62 55 a8 14 38    	vfmadd213ps ymm10,ymm5,YMMWORD PTR [rax+rdi*1]
    1903:	c5 7c 11 14 38       	vmovups YMMWORD PTR [rax+rdi*1],ymm10
    1908:	48 83 c7 20          	add    rdi,0x20
    190c:	c5 7c 10 1c 3a       	vmovups ymm11,YMMWORD PTR [rdx+rdi*1]
    1911:	c4 62 55 a8 1c 38    	vfmadd213ps ymm11,ymm5,YMMWORD PTR [rax+rdi*1]
    1917:	c5 7c 11 1c 38       	vmovups YMMWORD PTR [rax+rdi*1],ymm11
    191c:	48 83 c7 20          	add    rdi,0x20
    1920:	c5 7c 10 24 3a       	vmovups ymm12,YMMWORD PTR [rdx+rdi*1]
    1925:	c4 62 55 a8 24 38    	vfmadd213ps ymm12,ymm5,YMMWORD PTR [rax+rdi*1]
    192b:	c5 7c 11 24 38       	vmovups YMMWORD PTR [rax+rdi*1],ymm12
    1930:	48 83 c7 20          	add    rdi,0x20
    1934:	c5 7c 10 2c 3a       	vmovups ymm13,YMMWORD PTR [rdx+rdi*1]
    1939:	c4 62 55 a8 2c 38    	vfmadd213ps ymm13,ymm5,YMMWORD PTR [rax+rdi*1]
    193f:	4c 8b 9d 78 ff ff ff 	mov    r11,QWORD PTR [rbp-0x88]
    1946:	c5 7c 11 2c 38       	vmovups YMMWORD PTR [rax+rdi*1],ymm13
    194b:	48 83 c7 20          	add    rdi,0x20
    194f:	4c 39 df             	cmp    rdi,r11
    1952:	0f 84 ca 00 00 00    	je     1a22 <main+0x8c2>
    1958:	c5 7c 10 34 3a       	vmovups ymm14,YMMWORD PTR [rdx+rdi*1]
    195d:	c4 62 55 a8 34 38    	vfmadd213ps ymm14,ymm5,YMMWORD PTR [rax+rdi*1]
    1963:	4c 8b 8d 78 ff ff ff 	mov    r9,QWORD PTR [rbp-0x88]
    196a:	c5 7c 11 34 38       	vmovups YMMWORD PTR [rax+rdi*1],ymm14
    196f:	c5 7c 10 7c 3a 20    	vmovups ymm15,YMMWORD PTR [rdx+rdi*1+0x20]
    1975:	c4 62 55 a8 7c 07 20 	vfmadd213ps ymm15,ymm5,YMMWORD PTR [rdi+rax*1+0x20]
    197c:	c5 7c 11 7c 07 20    	vmovups YMMWORD PTR [rdi+rax*1+0x20],ymm15
    1982:	c5 fc 10 5c 3a 40    	vmovups ymm3,YMMWORD PTR [rdx+rdi*1+0x40]
    1988:	c4 e2 55 a8 5c 07 40 	vfmadd213ps ymm3,ymm5,YMMWORD PTR [rdi+rax*1+0x40]
    198f:	c5 fc 11 5c 07 40    	vmovups YMMWORD PTR [rdi+rax*1+0x40],ymm3
    1995:	c5 fc 10 44 3a 60    	vmovups ymm0,YMMWORD PTR [rdx+rdi*1+0x60]
    199b:	c4 e2 55 a8 44 07 60 	vfmadd213ps ymm0,ymm5,YMMWORD PTR [rdi+rax*1+0x60]
    19a2:	c5 fc 11 44 07 60    	vmovups YMMWORD PTR [rdi+rax*1+0x60],ymm0
    19a8:	c5 fc 10 94 3a 80 00 	vmovups ymm2,YMMWORD PTR [rdx+rdi*1+0x80]
    19af:	00 00 
    19b1:	c4 e2 55 a8 94 07 80 	vfmadd213ps ymm2,ymm5,YMMWORD PTR [rdi+rax*1+0x80]
    19b8:	00 00 00 
    19bb:	c5 fc 11 94 07 80 00 	vmovups YMMWORD PTR [rdi+rax*1+0x80],ymm2
    19c2:	00 00 
    19c4:	c5 fc 10 a4 3a a0 00 	vmovups ymm4,YMMWORD PTR [rdx+rdi*1+0xa0]
    19cb:	00 00 
    19cd:	c4 e2 55 a8 a4 07 a0 	vfmadd213ps ymm4,ymm5,YMMWORD PTR [rdi+rax*1+0xa0]
    19d4:	00 00 00 
    19d7:	c5 fc 11 a4 07 a0 00 	vmovups YMMWORD PTR [rdi+rax*1+0xa0],ymm4
    19de:	00 00 
    19e0:	c5 fc 10 8c 3a c0 00 	vmovups ymm1,YMMWORD PTR [rdx+rdi*1+0xc0]
    19e7:	00 00 
    19e9:	c4 e2 55 a8 8c 07 c0 	vfmadd213ps ymm1,ymm5,YMMWORD PTR [rdi+rax*1+0xc0]
    19f0:	00 00 00 
    19f3:	c5 fc 11 8c 07 c0 00 	vmovups YMMWORD PTR [rdi+rax*1+0xc0],ymm1
    19fa:	00 00 
    19fc:	c5 fc 10 b4 3a e0 00 	vmovups ymm6,YMMWORD PTR [rdx+rdi*1+0xe0]
    1a03:	00 00 
    1a05:	48 81 c7 00 01 00 00 	add    rdi,0x100
    1a0c:	c4 e2 55 a8 74 07 e0 	vfmadd213ps ymm6,ymm5,YMMWORD PTR [rdi+rax*1-0x20]
    1a13:	c5 fc 11 74 07 e0    	vmovups YMMWORD PTR [rdi+rax*1-0x20],ymm6
    1a19:	4c 39 cf             	cmp    rdi,r9
    1a1c:	0f 85 36 ff ff ff    	jne    1958 <main+0x7f8>
    1a22:	48 83 bd 58 ff ff ff 	cmp    QWORD PTR [rbp-0xa8],0x0
    1a29:	00 
    1a2a:	0f 84 60 fd ff ff    	je     1790 <main+0x630>
    1a30:	48 83 bd 40 ff ff ff 	cmp    QWORD PTR [rbp-0xc0],0x2
    1a37:	02 
    1a38:	4c 8b 95 48 ff ff ff 	mov    r10,QWORD PTR [rbp-0xb8]
    1a3f:	0f 86 08 01 00 00    	jbe    1b4d <main+0x9ed>
    1a45:	4c 8b 8d 38 ff ff ff 	mov    r9,QWORD PTR [rbp-0xc8]
    1a4c:	4c 8b 9d 30 ff ff ff 	mov    r11,QWORD PTR [rbp-0xd0]
    1a53:	4c 89 4d 80          	mov    QWORD PTR [rbp-0x80],r9
    1a57:	48 8b bd 70 ff ff ff 	mov    rdi,QWORD PTR [rbp-0x90]
    1a5e:	c5 40 c6 c7 00       	vshufps xmm8,xmm7,xmm7,0x0
    1a63:	4c 01 df             	add    rdi,r11
    1a66:	4d 8d 0c bf          	lea    r9,[r15+rdi*4]
    1a6a:	48 8b bd 68 ff ff ff 	mov    rdi,QWORD PTR [rbp-0x98]
    1a71:	c4 c1 78 10 29       	vmovups xmm5,XMMWORD PTR [r9]
    1a76:	48 01 f7             	add    rdi,rsi
    1a79:	4c 01 df             	add    rdi,r11
    1a7c:	4c 8b 5d 80          	mov    r11,QWORD PTR [rbp-0x80]
    1a80:	c4 42 51 98 04 be    	vfmadd132ps xmm8,xmm5,XMMWORD PTR [r14+rdi*4]
    1a86:	4c 89 d7             	mov    rdi,r10
    1a89:	48 83 e7 fc          	and    rdi,0xfffffffffffffffc
    1a8d:	4c 01 df             	add    rdi,r11
    1a90:	41 83 e2 03          	and    r10d,0x3
    1a94:	c4 41 78 11 01       	vmovups XMMWORD PTR [r9],xmm8
    1a99:	0f 84 f1 fc ff ff    	je     1790 <main+0x630>
    1a9f:	4c 8b 9d 50 ff ff ff 	mov    r11,QWORD PTR [rbp-0xb0]
    1aa6:	4d 8d 14 3b          	lea    r10,[r11+rdi*1]
    1aaa:	4f 8d 0c 97          	lea    r9,[r15+r10*4]
    1aae:	4c 8d 14 37          	lea    r10,[rdi+rsi*1]
    1ab2:	c4 01 7a 10 0c 96    	vmovss xmm9,DWORD PTR [r14+r10*4]
    1ab8:	c4 42 41 a9 09       	vfmadd213ss xmm9,xmm7,DWORD PTR [r9]
    1abd:	4c 8b 95 60 ff ff ff 	mov    r10,QWORD PTR [rbp-0xa0]
    1ac4:	c4 41 7a 11 09       	vmovss DWORD PTR [r9],xmm9
    1ac9:	4c 8d 4f 01          	lea    r9,[rdi+0x1]
    1acd:	4d 39 d1             	cmp    r9,r10
    1ad0:	0f 83 ba fc ff ff    	jae    1790 <main+0x630>
    1ad6:	4f 8d 14 0b          	lea    r10,[r11+r9*1]
    1ada:	49 01 f1             	add    r9,rsi
    1add:	48 83 c7 02          	add    rdi,0x2
    1ae1:	4f 8d 14 97          	lea    r10,[r15+r10*4]
    1ae5:	c4 01 7a 10 14 8e    	vmovss xmm10,DWORD PTR [r14+r9*4]
    1aeb:	4c 8b 8d 60 ff ff ff 	mov    r9,QWORD PTR [rbp-0xa0]
    1af2:	c4 42 41 a9 12       	vfmadd213ss xmm10,xmm7,DWORD PTR [r10]
    1af7:	4c 39 cf             	cmp    rdi,r9
    1afa:	c4 41 7a 11 12       	vmovss DWORD PTR [r10],xmm10
    1aff:	0f 83 8b fc ff ff    	jae    1790 <main+0x630>
    1b05:	4d 8d 1c 3b          	lea    r11,[r11+rdi*1]
    1b09:	48 01 f7             	add    rdi,rsi
    1b0c:	4f 8d 14 9f          	lea    r10,[r15+r11*4]
    1b10:	c4 41 7a 10 1a       	vmovss xmm11,DWORD PTR [r10]
    1b15:	c4 c2 21 99 3c be    	vfmadd132ss xmm7,xmm11,DWORD PTR [r14+rdi*4]
    1b1b:	c4 c1 7a 11 3a       	vmovss DWORD PTR [r10],xmm7
    1b20:	e9 6b fc ff ff       	jmp    1790 <main+0x630>
    1b25:	0f 1f 00             	nop    DWORD PTR [rax]
    1b28:	49 89 d1             	mov    r9,rdx
    1b2b:	48 89 c7             	mov    rdi,rax
    1b2e:	e9 d5 fa ff ff       	jmp    1608 <main+0x4a8>
    1b33:	4c 8b 9d 68 ff ff ff 	mov    r11,QWORD PTR [rbp-0x98]
    1b3a:	4c 8b 95 e0 fe ff ff 	mov    r10,QWORD PTR [rbp-0x120]
    1b41:	4c 89 5d 80          	mov    QWORD PTR [rbp-0x80],r11
    1b45:	45 31 db             	xor    r11d,r11d
    1b48:	e9 0a ff ff ff       	jmp    1a57 <main+0x8f7>
    1b4d:	48 8b bd 38 ff ff ff 	mov    rdi,QWORD PTR [rbp-0xc8]
    1b54:	e9 46 ff ff ff       	jmp    1a9f <main+0x93f>
    1b59:	4c 8b ad f0 fe ff ff 	mov    r13,QWORD PTR [rbp-0x110]
    1b60:	4c 89 fe             	mov    rsi,r15
    1b63:	bf 01 00 00 00       	mov    edi,0x1
    1b68:	4d 89 f7             	mov    r15,r14
    1b6b:	49 89 f6             	mov    r14,rsi
    1b6e:	4c 8b a5 70 fe ff ff 	mov    r12,QWORD PTR [rbp-0x190]
    1b75:	c5 f8 77             	vzeroupper
    1b78:	4c 89 ee             	mov    rsi,r13
    1b7b:	e8 70 f5 ff ff       	call   10f0 <clock_gettime@plt>
    1b80:	c5 c0 57 ff          	vxorps xmm7,xmm7,xmm7
    1b84:	4c 89 ee             	mov    rsi,r13
    1b87:	c5 7b 10 15 b9 04 00 	vmovsd xmm10,QWORD PTR [rip+0x4b9]        # 2048 <_IO_stdin_used+0x48>
    1b8e:	00 
    1b8f:	c4 61 c3 2a 4d b8    	vcvtsi2sd xmm9,xmm7,QWORD PTR [rbp-0x48]
    1b95:	bf 01 00 00 00       	mov    edi,0x1
    1b9a:	c4 62 a9 ab 8d b0 fe 	vfmsub213sd xmm9,xmm10,QWORD PTR [rbp-0x150]
    1ba1:	ff ff 
    1ba3:	c4 61 c3 2a 45 b0    	vcvtsi2sd xmm8,xmm7,QWORD PTR [rbp-0x50]
    1ba9:	c5 3b 5c 9d a8 fe ff 	vsubsd xmm11,xmm8,QWORD PTR [rbp-0x158]
    1bb0:	ff 
    1bb1:	c4 41 23 58 e1       	vaddsd xmm12,xmm11,xmm9
    1bb6:	c5 7b 11 65 88       	vmovsd QWORD PTR [rbp-0x78],xmm12
    1bbb:	e8 30 f5 ff ff       	call   10f0 <clock_gettime@plt>
    1bc0:	c4 41 10 57 ed       	vxorps xmm13,xmm13,xmm13
    1bc5:	49 8b 7c 24 18       	mov    rdi,QWORD PTR [r12+0x18]
    1bca:	48 8d 35 36 04 00 00 	lea    rsi,[rip+0x436]        # 2007 <_IO_stdin_used+0x7>
    1bd1:	c4 61 93 2a 75 b0    	vcvtsi2sd xmm14,xmm13,QWORD PTR [rbp-0x50]
    1bd7:	c4 61 93 2a 7d b8    	vcvtsi2sd xmm15,xmm13,QWORD PTR [rbp-0x48]
    1bdd:	c5 7b 11 75 80       	vmovsd QWORD PTR [rbp-0x80],xmm14
    1be2:	c5 7b 11 bd 78 ff ff 	vmovsd QWORD PTR [rbp-0x88],xmm15
    1be9:	ff 
    1bea:	e8 41 f5 ff ff       	call   1130 <fopen@plt>
    1bef:	48 85 c0             	test   rax,rax
    1bf2:	49 89 c4             	mov    r12,rax
    1bf5:	74 53                	je     1c4a <main+0xaea>
    1bf7:	48 8b bd 80 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x180]
    1bfe:	48 89 c1             	mov    rcx,rax
    1c01:	ba 01 00 00 00       	mov    edx,0x1
    1c06:	be 08 00 00 00       	mov    esi,0x8
    1c0b:	e8 30 f5 ff ff       	call   1140 <fwrite@plt>
    1c10:	48 8b bd 78 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x188]
    1c17:	4c 89 e1             	mov    rcx,r12
    1c1a:	ba 01 00 00 00       	mov    edx,0x1
    1c1f:	be 08 00 00 00       	mov    esi,0x8
    1c24:	e8 17 f5 ff ff       	call   1140 <fwrite@plt>
    1c29:	48 8b 55 90          	mov    rdx,QWORD PTR [rbp-0x70]
    1c2d:	4c 89 f7             	mov    rdi,r14
    1c30:	4c 89 e1             	mov    rcx,r12
    1c33:	48 0f af 55 a8       	imul   rdx,QWORD PTR [rbp-0x58]
    1c38:	be 04 00 00 00       	mov    esi,0x4
    1c3d:	e8 fe f4 ff ff       	call   1140 <fwrite@plt>
    1c42:	4c 89 e7             	mov    rdi,r12
    1c45:	e8 b6 f4 ff ff       	call   1100 <fclose@plt>
    1c4a:	48 8b b5 f0 fe ff ff 	mov    rsi,QWORD PTR [rbp-0x110]
    1c51:	bf 01 00 00 00       	mov    edi,0x1
    1c56:	e8 95 f4 ff ff       	call   10f0 <clock_gettime@plt>
    1c5b:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
    1c5f:	4c 8b 45 90          	mov    r8,QWORD PTR [rbp-0x70]
    1c63:	c5 7b 10 1d dd 03 00 	vmovsd xmm11,QWORD PTR [rip+0x3dd]        # 2048 <_IO_stdin_used+0x48>
    1c6a:	00 
    1c6b:	c4 e1 e3 2a ad b8 fe 	vcvtsi2sd xmm5,xmm3,QWORD PTR [rbp-0x148]
    1c72:	ff ff 
    1c74:	c4 e1 e3 2a 45 b0    	vcvtsi2sd xmm0,xmm3,QWORD PTR [rbp-0x50]
    1c7a:	c5 fb 58 8d a0 fe ff 	vaddsd xmm1,xmm0,QWORD PTR [rbp-0x160]
    1c81:	ff 
    1c82:	4d 85 c0             	test   r8,r8
    1c85:	c4 e1 e3 2a 55 b8    	vcvtsi2sd xmm2,xmm3,QWORD PTR [rbp-0x48]
    1c8b:	c5 eb 58 a5 98 fe ff 	vaddsd xmm4,xmm2,QWORD PTR [rbp-0x168]
    1c92:	ff 
    1c93:	c4 61 e3 2a 85 c0 fe 	vcvtsi2sd xmm8,xmm3,QWORD PTR [rbp-0x140]
    1c9a:	ff ff 
    1c9c:	c5 3b 58 4d 80       	vaddsd xmm9,xmm8,QWORD PTR [rbp-0x80]
    1ca1:	c4 41 e3 2a e8       	vcvtsi2sd xmm13,xmm3,r8
    1ca6:	c5 db 5c f5          	vsubsd xmm6,xmm4,xmm5
    1caa:	c5 cb 5c bd 78 ff ff 	vsubsd xmm7,xmm6,QWORD PTR [rbp-0x88]
    1cb1:	ff 
    1cb2:	c4 41 73 5c d1       	vsubsd xmm10,xmm1,xmm9
    1cb7:	c4 62 a9 99 df       	vfmadd132sd xmm11,xmm10,xmm7
    1cbc:	0f 88 a4 00 00 00    	js     1d66 <main+0xc06>
    1cc2:	48 85 db             	test   rbx,rbx
    1cc5:	c4 61 e3 2a fb       	vcvtsi2sd xmm15,xmm3,rbx
    1cca:	78 7f                	js     1d4b <main+0xbeb>
    1ccc:	48 8b 5d a8          	mov    rbx,QWORD PTR [rbp-0x58]
    1cd0:	c4 c1 13 59 cf       	vmulsd xmm1,xmm13,xmm15
    1cd5:	48 85 db             	test   rbx,rbx
    1cd8:	c4 e1 e3 2a c3       	vcvtsi2sd xmm0,xmm3,rbx
    1cdd:	78 55                	js     1d34 <main+0xbd4>
    1cdf:	c5 fb 59 15 69 03 00 	vmulsd xmm2,xmm0,QWORD PTR [rip+0x369]        # 2050 <_IO_stdin_used+0x50>
    1ce6:	00 
    1ce7:	48 8d 35 22 03 00 00 	lea    rsi,[rip+0x322]        # 2010 <_IO_stdin_used+0x10>
    1cee:	c5 23 11 d8          	vmovsd xmm0,xmm11,xmm11
    1cf2:	bf 02 00 00 00       	mov    edi,0x2
    1cf7:	b8 03 00 00 00       	mov    eax,0x3
    1cfc:	c5 f3 59 e2          	vmulsd xmm4,xmm1,xmm2
    1d00:	c5 fb 10 4d 88       	vmovsd xmm1,QWORD PTR [rbp-0x78]
    1d05:	c5 db 5e d1          	vdivsd xmm2,xmm4,xmm1
    1d09:	e8 12 f4 ff ff       	call   1120 <__printf_chk@plt>
    1d0e:	48 8b bd e8 fe ff ff 	mov    rdi,QWORD PTR [rbp-0x118]
    1d15:	e8 b6 f3 ff ff       	call   10d0 <free@plt>
    1d1a:	4c 89 ff             	mov    rdi,r15
    1d1d:	e8 ae f3 ff ff       	call   10d0 <free@plt>
    1d22:	4c 89 f7             	mov    rdi,r14
    1d25:	e8 a6 f3 ff ff       	call   10d0 <free@plt>
    1d2a:	e9 76 f4 ff ff       	jmp    11a5 <main+0x45>
    1d2f:	e8 dc f3 ff ff       	call   1110 <__stack_chk_fail@plt>
    1d34:	49 89 da             	mov    r10,rbx
    1d37:	83 e3 01             	and    ebx,0x1
    1d3a:	49 d1 ea             	shr    r10,1
    1d3d:	4c 09 d3             	or     rbx,r10
    1d40:	c4 e1 e3 2a db       	vcvtsi2sd xmm3,xmm3,rbx
    1d45:	c5 e3 58 c3          	vaddsd xmm0,xmm3,xmm3
    1d49:	eb 94                	jmp    1cdf <main+0xb7f>
    1d4b:	49 89 d9             	mov    r9,rbx
    1d4e:	83 e3 01             	and    ebx,0x1
    1d51:	49 d1 e9             	shr    r9,1
    1d54:	49 09 d9             	or     r9,rbx
    1d57:	c4 41 e3 2a f1       	vcvtsi2sd xmm14,xmm3,r9
    1d5c:	c4 41 0b 58 fe       	vaddsd xmm15,xmm14,xmm14
    1d61:	e9 66 ff ff ff       	jmp    1ccc <main+0xb6c>
    1d66:	4d 89 c3             	mov    r11,r8
    1d69:	41 83 e0 01          	and    r8d,0x1
    1d6d:	49 d1 eb             	shr    r11,1
    1d70:	4d 09 d8             	or     r8,r11
    1d73:	c4 41 e3 2a e0       	vcvtsi2sd xmm12,xmm3,r8
    1d78:	c4 41 1b 58 ec       	vaddsd xmm13,xmm12,xmm12
    1d7d:	e9 40 ff ff ff       	jmp    1cc2 <main+0xb62>
    1d82:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1d89:	00 00 00 
    1d8c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000001d90 <set_fast_math>:
    1d90:	f3 0f 1e fa          	endbr64
    1d94:	55                   	push   rbp
    1d95:	48 89 e5             	mov    rbp,rsp
    1d98:	0f ae 5d fc          	stmxcsr DWORD PTR [rbp-0x4]
    1d9c:	81 4d fc 40 80 00 00 	or     DWORD PTR [rbp-0x4],0x8040
    1da3:	0f ae 55 fc          	ldmxcsr DWORD PTR [rbp-0x4]
    1da7:	5d                   	pop    rbp
    1da8:	c3                   	ret
    1da9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001db0 <_start>:
    1db0:	f3 0f 1e fa          	endbr64
    1db4:	31 ed                	xor    ebp,ebp
    1db6:	49 89 d1             	mov    r9,rdx
    1db9:	5e                   	pop    rsi
    1dba:	48 89 e2             	mov    rdx,rsp
    1dbd:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
    1dc1:	50                   	push   rax
    1dc2:	54                   	push   rsp
    1dc3:	45 31 c0             	xor    r8d,r8d
    1dc6:	31 c9                	xor    ecx,ecx
    1dc8:	48 8d 3d 91 f3 ff ff 	lea    rdi,[rip+0xfffffffffffff391]        # 1160 <main>
    1dcf:	ff 15 03 22 00 00    	call   QWORD PTR [rip+0x2203]        # 3fd8 <__libc_start_main@GLIBC_2.34>
    1dd5:	f4                   	hlt
    1dd6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1ddd:	00 00 00 

0000000000001de0 <deregister_tm_clones>:
    1de0:	48 8d 3d 29 22 00 00 	lea    rdi,[rip+0x2229]        # 4010 <__TMC_END__>
    1de7:	48 8d 05 22 22 00 00 	lea    rax,[rip+0x2222]        # 4010 <__TMC_END__>
    1dee:	48 39 f8             	cmp    rax,rdi
    1df1:	74 15                	je     1e08 <deregister_tm_clones+0x28>
    1df3:	48 8b 05 e6 21 00 00 	mov    rax,QWORD PTR [rip+0x21e6]        # 3fe0 <_ITM_deregisterTMCloneTable@Base>
    1dfa:	48 85 c0             	test   rax,rax
    1dfd:	74 09                	je     1e08 <deregister_tm_clones+0x28>
    1dff:	ff e0                	jmp    rax
    1e01:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    1e08:	c3                   	ret
    1e09:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001e10 <register_tm_clones>:
    1e10:	48 8d 3d f9 21 00 00 	lea    rdi,[rip+0x21f9]        # 4010 <__TMC_END__>
    1e17:	48 8d 35 f2 21 00 00 	lea    rsi,[rip+0x21f2]        # 4010 <__TMC_END__>
    1e1e:	48 29 fe             	sub    rsi,rdi
    1e21:	48 89 f0             	mov    rax,rsi
    1e24:	48 c1 ee 3f          	shr    rsi,0x3f
    1e28:	48 c1 f8 03          	sar    rax,0x3
    1e2c:	48 01 c6             	add    rsi,rax
    1e2f:	48 d1 fe             	sar    rsi,1
    1e32:	74 14                	je     1e48 <register_tm_clones+0x38>
    1e34:	48 8b 05 b5 21 00 00 	mov    rax,QWORD PTR [rip+0x21b5]        # 3ff0 <_ITM_registerTMCloneTable@Base>
    1e3b:	48 85 c0             	test   rax,rax
    1e3e:	74 08                	je     1e48 <register_tm_clones+0x38>
    1e40:	ff e0                	jmp    rax
    1e42:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1e48:	c3                   	ret
    1e49:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001e50 <__do_global_dtors_aux>:
    1e50:	f3 0f 1e fa          	endbr64
    1e54:	80 3d b5 21 00 00 00 	cmp    BYTE PTR [rip+0x21b5],0x0        # 4010 <__TMC_END__>
    1e5b:	75 2b                	jne    1e88 <__do_global_dtors_aux+0x38>
    1e5d:	55                   	push   rbp
    1e5e:	48 83 3d 92 21 00 00 	cmp    QWORD PTR [rip+0x2192],0x0        # 3ff8 <__cxa_finalize@GLIBC_2.2.5>
    1e65:	00 
    1e66:	48 89 e5             	mov    rbp,rsp
    1e69:	74 0c                	je     1e77 <__do_global_dtors_aux+0x27>
    1e6b:	48 8b 3d 96 21 00 00 	mov    rdi,QWORD PTR [rip+0x2196]        # 4008 <__dso_handle>
    1e72:	e8 49 f2 ff ff       	call   10c0 <__cxa_finalize@plt>
    1e77:	e8 64 ff ff ff       	call   1de0 <deregister_tm_clones>
    1e7c:	c6 05 8d 21 00 00 01 	mov    BYTE PTR [rip+0x218d],0x1        # 4010 <__TMC_END__>
    1e83:	5d                   	pop    rbp
    1e84:	c3                   	ret
    1e85:	0f 1f 00             	nop    DWORD PTR [rax]
    1e88:	c3                   	ret
    1e89:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001e90 <frame_dummy>:
    1e90:	f3 0f 1e fa          	endbr64
    1e94:	e9 77 ff ff ff       	jmp    1e10 <register_tm_clones>
    1e99:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001ea0 <carregar_matriz>:
    1ea0:	41 55                	push   r13
    1ea2:	41 54                	push   r12
    1ea4:	49 89 d4             	mov    r12,rdx
    1ea7:	55                   	push   rbp
    1ea8:	48 89 f5             	mov    rbp,rsi
    1eab:	48 8d 35 52 01 00 00 	lea    rsi,[rip+0x152]        # 2004 <_IO_stdin_used+0x4>
    1eb2:	53                   	push   rbx
    1eb3:	48 83 ec 18          	sub    rsp,0x18
    1eb7:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1ebe:	00 00 
    1ec0:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
    1ec5:	31 c0                	xor    eax,eax
    1ec7:	e8 64 f2 ff ff       	call   1130 <fopen@plt>
    1ecc:	48 85 c0             	test   rax,rax
    1ecf:	0f 84 9f 00 00 00    	je     1f74 <carregar_matriz+0xd4>
    1ed5:	48 89 c1             	mov    rcx,rax
    1ed8:	ba 01 00 00 00       	mov    edx,0x1
    1edd:	be 08 00 00 00       	mov    esi,0x8
    1ee2:	48 89 ef             	mov    rdi,rbp
    1ee5:	48 89 c3             	mov    rbx,rax
    1ee8:	e8 f3 f1 ff ff       	call   10e0 <fread@plt>
    1eed:	48 83 f8 01          	cmp    rax,0x1
    1ef1:	75 79                	jne    1f6c <carregar_matriz+0xcc>
    1ef3:	48 89 d9             	mov    rcx,rbx
    1ef6:	ba 01 00 00 00       	mov    edx,0x1
    1efb:	be 08 00 00 00       	mov    esi,0x8
    1f00:	4c 89 e7             	mov    rdi,r12
    1f03:	e8 d8 f1 ff ff       	call   10e0 <fread@plt>
    1f08:	48 83 f8 01          	cmp    rax,0x1
    1f0c:	75 5e                	jne    1f6c <carregar_matriz+0xcc>
    1f0e:	48 8b 55 00          	mov    rdx,QWORD PTR [rbp+0x0]
    1f12:	49 0f af 14 24       	imul   rdx,QWORD PTR [r12]
    1f17:	31 c0                	xor    eax,eax
    1f19:	48 89 e7             	mov    rdi,rsp
    1f1c:	be 40 00 00 00       	mov    esi,0x40
    1f21:	48 89 04 24          	mov    QWORD PTR [rsp],rax
    1f25:	48 c1 e2 02          	shl    rdx,0x2
    1f29:	e8 22 f2 ff ff       	call   1150 <posix_memalign@plt>
    1f2e:	85 c0                	test   eax,eax
    1f30:	75 3a                	jne    1f6c <carregar_matriz+0xcc>
    1f32:	4c 8b 2c 24          	mov    r13,QWORD PTR [rsp]
    1f36:	4d 85 ed             	test   r13,r13
    1f39:	74 31                	je     1f6c <carregar_matriz+0xcc>
    1f3b:	48 8b 55 00          	mov    rdx,QWORD PTR [rbp+0x0]
    1f3f:	49 0f af 14 24       	imul   rdx,QWORD PTR [r12]
    1f44:	48 89 d9             	mov    rcx,rbx
    1f47:	4c 89 ef             	mov    rdi,r13
    1f4a:	be 04 00 00 00       	mov    esi,0x4
    1f4f:	e8 8c f1 ff ff       	call   10e0 <fread@plt>
    1f54:	48 8b 4d 00          	mov    rcx,QWORD PTR [rbp+0x0]
    1f58:	49 0f af 0c 24       	imul   rcx,QWORD PTR [r12]
    1f5d:	48 39 c1             	cmp    rcx,rax
    1f60:	75 33                	jne    1f95 <carregar_matriz+0xf5>
    1f62:	48 89 df             	mov    rdi,rbx
    1f65:	e8 96 f1 ff ff       	call   1100 <fclose@plt>
    1f6a:	eb 0b                	jmp    1f77 <carregar_matriz+0xd7>
    1f6c:	48 89 df             	mov    rdi,rbx
    1f6f:	e8 8c f1 ff ff       	call   1100 <fclose@plt>
    1f74:	45 31 ed             	xor    r13d,r13d
    1f77:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
    1f7c:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    1f83:	00 00 
    1f85:	75 20                	jne    1fa7 <carregar_matriz+0x107>
    1f87:	48 83 c4 18          	add    rsp,0x18
    1f8b:	4c 89 e8             	mov    rax,r13
    1f8e:	5b                   	pop    rbx
    1f8f:	5d                   	pop    rbp
    1f90:	41 5c                	pop    r12
    1f92:	41 5d                	pop    r13
    1f94:	c3                   	ret
    1f95:	4c 89 ef             	mov    rdi,r13
    1f98:	e8 33 f1 ff ff       	call   10d0 <free@plt>
    1f9d:	48 89 df             	mov    rdi,rbx
    1fa0:	e8 5b f1 ff ff       	call   1100 <fclose@plt>
    1fa5:	eb cd                	jmp    1f74 <carregar_matriz+0xd4>
    1fa7:	e8 64 f1 ff ff       	call   1110 <__stack_chk_fail@plt>

Desmontagem da seção .fini:

0000000000001fac <_fini>:
    1fac:	f3 0f 1e fa          	endbr64
    1fb0:	48 83 ec 08          	sub    rsp,0x8
    1fb4:	48 83 c4 08          	add    rsp,0x8
    1fb8:	c3                   	ret
