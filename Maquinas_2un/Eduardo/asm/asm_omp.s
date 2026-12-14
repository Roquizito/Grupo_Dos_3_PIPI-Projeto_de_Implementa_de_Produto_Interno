
matmul_omp:     file format elf64-x86-64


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
    1020:	ff 35 42 2f 00 00    	push   QWORD PTR [rip+0x2f42]        # 3f68 <_GLOBAL_OFFSET_TABLE_+0x8>
    1026:	ff 25 44 2f 00 00    	jmp    QWORD PTR [rip+0x2f44]        # 3f70 <_GLOBAL_OFFSET_TABLE_+0x10>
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
    10c0:	f3 0f 1e fa          	endbr64
    10c4:	68 09 00 00 00       	push   0x9
    10c9:	e9 52 ff ff ff       	jmp    1020 <_init+0x20>
    10ce:	66 90                	xchg   ax,ax
    10d0:	f3 0f 1e fa          	endbr64
    10d4:	68 0a 00 00 00       	push   0xa
    10d9:	e9 42 ff ff ff       	jmp    1020 <_init+0x20>
    10de:	66 90                	xchg   ax,ax
    10e0:	f3 0f 1e fa          	endbr64
    10e4:	68 0b 00 00 00       	push   0xb
    10e9:	e9 32 ff ff ff       	jmp    1020 <_init+0x20>
    10ee:	66 90                	xchg   ax,ax

Disassembly of section .plt.got:

00000000000010f0 <__cxa_finalize@plt>:
    10f0:	f3 0f 1e fa          	endbr64
    10f4:	ff 25 fe 2e 00 00    	jmp    QWORD PTR [rip+0x2efe]        # 3ff8 <__cxa_finalize@GLIBC_2.2.5>
    10fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Disassembly of section .plt.sec:

0000000000001100 <free@plt>:
    1100:	f3 0f 1e fa          	endbr64
    1104:	ff 25 6e 2e 00 00    	jmp    QWORD PTR [rip+0x2e6e]        # 3f78 <free@GLIBC_2.2.5>
    110a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001110 <fread@plt>:
    1110:	f3 0f 1e fa          	endbr64
    1114:	ff 25 66 2e 00 00    	jmp    QWORD PTR [rip+0x2e66]        # 3f80 <fread@GLIBC_2.2.5>
    111a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001120 <clock_gettime@plt>:
    1120:	f3 0f 1e fa          	endbr64
    1124:	ff 25 5e 2e 00 00    	jmp    QWORD PTR [rip+0x2e5e]        # 3f88 <clock_gettime@GLIBC_2.17>
    112a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001130 <fclose@plt>:
    1130:	f3 0f 1e fa          	endbr64
    1134:	ff 25 56 2e 00 00    	jmp    QWORD PTR [rip+0x2e56]        # 3f90 <fclose@GLIBC_2.2.5>
    113a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001140 <omp_get_thread_num@plt>:
    1140:	f3 0f 1e fa          	endbr64
    1144:	ff 25 4e 2e 00 00    	jmp    QWORD PTR [rip+0x2e4e]        # 3f98 <omp_get_thread_num@OMP_1.0>
    114a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001150 <__stack_chk_fail@plt>:
    1150:	f3 0f 1e fa          	endbr64
    1154:	ff 25 46 2e 00 00    	jmp    QWORD PTR [rip+0x2e46]        # 3fa0 <__stack_chk_fail@GLIBC_2.4>
    115a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001160 <omp_get_num_threads@plt>:
    1160:	f3 0f 1e fa          	endbr64
    1164:	ff 25 3e 2e 00 00    	jmp    QWORD PTR [rip+0x2e3e]        # 3fa8 <omp_get_num_threads@OMP_1.0>
    116a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001170 <__printf_chk@plt>:
    1170:	f3 0f 1e fa          	endbr64
    1174:	ff 25 36 2e 00 00    	jmp    QWORD PTR [rip+0x2e36]        # 3fb0 <__printf_chk@GLIBC_2.3.4>
    117a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001180 <fopen@plt>:
    1180:	f3 0f 1e fa          	endbr64
    1184:	ff 25 2e 2e 00 00    	jmp    QWORD PTR [rip+0x2e2e]        # 3fb8 <fopen@GLIBC_2.2.5>
    118a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001190 <fwrite@plt>:
    1190:	f3 0f 1e fa          	endbr64
    1194:	ff 25 26 2e 00 00    	jmp    QWORD PTR [rip+0x2e26]        # 3fc0 <fwrite@GLIBC_2.2.5>
    119a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011a0 <posix_memalign@plt>:
    11a0:	f3 0f 1e fa          	endbr64
    11a4:	ff 25 1e 2e 00 00    	jmp    QWORD PTR [rip+0x2e1e]        # 3fc8 <posix_memalign@GLIBC_2.2.5>
    11aa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000011b0 <GOMP_parallel@plt>:
    11b0:	f3 0f 1e fa          	endbr64
    11b4:	ff 25 16 2e 00 00    	jmp    QWORD PTR [rip+0x2e16]        # 3fd0 <GOMP_parallel@GOMP_4.0>
    11ba:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Disassembly of section .text:

00000000000011c0 <main>:
    11c0:	f3 0f 1e fa          	endbr64
    11c4:	41 57                	push   r15
    11c6:	41 56                	push   r14
    11c8:	41 55                	push   r13
    11ca:	41 54                	push   r12
    11cc:	55                   	push   rbp
    11cd:	53                   	push   rbx
    11ce:	48 81 ec c8 00 00 00 	sub    rsp,0xc8
    11d5:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    11dc:	00 00 
    11de:	48 89 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rax
    11e5:	00 
    11e6:	31 c0                	xor    eax,eax
    11e8:	83 ff 04             	cmp    edi,0x4
    11eb:	74 32                	je     121f <main+0x5f>
    11ed:	41 bd 01 00 00 00    	mov    r13d,0x1
    11f3:	48 8b 84 24 b8 00 00 	mov    rax,QWORD PTR [rsp+0xb8]
    11fa:	00 
    11fb:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    1202:	00 00 
    1204:	0f 85 6e 04 00 00    	jne    1678 <main+0x4b8>
    120a:	48 81 c4 c8 00 00 00 	add    rsp,0xc8
    1211:	44 89 e8             	mov    eax,r13d
    1214:	5b                   	pop    rbx
    1215:	5d                   	pop    rbp
    1216:	41 5c                	pop    r12
    1218:	41 5d                	pop    r13
    121a:	41 5e                	pop    r14
    121c:	41 5f                	pop    r15
    121e:	c3                   	ret
    121f:	48 89 f3             	mov    rbx,rsi
    1222:	bf 01 00 00 00       	mov    edi,0x1
    1227:	48 8d b4 24 80 00 00 	lea    rsi,[rsp+0x80]
    122e:	00 
    122f:	48 89 74 24 08       	mov    QWORD PTR [rsp+0x8],rsi
    1234:	e8 e7 fe ff ff       	call   1120 <clock_gettime@plt>
    1239:	48 8b 7b 08          	mov    rdi,QWORD PTR [rbx+0x8]
    123d:	48 8d 74 24 60       	lea    rsi,[rsp+0x60]
    1242:	48 8d 54 24 68       	lea    rdx,[rsp+0x68]
    1247:	49 89 f4             	mov    r12,rsi
    124a:	4c 8b bc 24 80 00 00 	mov    r15,QWORD PTR [rsp+0x80]
    1251:	00 
    1252:	48 8b ac 24 88 00 00 	mov    rbp,QWORD PTR [rsp+0x88]
    1259:	00 
    125a:	e8 a1 08 00 00       	call   1b00 <carregar_matriz>
    125f:	48 8b 7b 10          	mov    rdi,QWORD PTR [rbx+0x10]
    1263:	48 8d 54 24 78       	lea    rdx,[rsp+0x78]
    1268:	48 8d 74 24 70       	lea    rsi,[rsp+0x70]
    126d:	49 89 c6             	mov    r14,rax
    1270:	49 89 c5             	mov    r13,rax
    1273:	48 89 54 24 10       	mov    QWORD PTR [rsp+0x10],rdx
    1278:	e8 83 08 00 00       	call   1b00 <carregar_matriz>
    127d:	48 89 04 24          	mov    QWORD PTR [rsp],rax
    1281:	4d 85 f6             	test   r14,r14
    1284:	74 11                	je     1297 <main+0xd7>
    1286:	48 85 c0             	test   rax,rax
    1289:	74 0c                	je     1297 <main+0xd7>
    128b:	4c 8b 4c 24 68       	mov    r9,QWORD PTR [rsp+0x68]
    1290:	4c 3b 4c 24 70       	cmp    r9,QWORD PTR [rsp+0x70]
    1295:	74 16                	je     12ad <main+0xed>
    1297:	4c 89 ef             	mov    rdi,r13
    129a:	e8 61 fe ff ff       	call   1100 <free@plt>
    129f:	48 8b 3c 24          	mov    rdi,QWORD PTR [rsp]
    12a3:	e8 58 fe ff ff       	call   1100 <free@plt>
    12a8:	e9 40 ff ff ff       	jmp    11ed <main+0x2d>
    12ad:	48 8b 54 24 60       	mov    rdx,QWORD PTR [rsp+0x60]
    12b2:	48 0f af 54 24 78    	imul   rdx,QWORD PTR [rsp+0x78]
    12b8:	31 c0                	xor    eax,eax
    12ba:	be 40 00 00 00       	mov    esi,0x40
    12bf:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
    12c4:	4c 89 4c 24 20       	mov    QWORD PTR [rsp+0x20],r9
    12c9:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
    12d0:	00 
    12d1:	48 c1 e2 02          	shl    rdx,0x2
    12d5:	e8 c6 fe ff ff       	call   11a0 <posix_memalign@plt>
    12da:	41 89 c0             	mov    r8d,eax
    12dd:	85 c0                	test   eax,eax
    12df:	75 b6                	jne    1297 <main+0xd7>
    12e1:	4c 8b b4 24 80 00 00 	mov    r14,QWORD PTR [rsp+0x80]
    12e8:	00 
    12e9:	4c 89 74 24 18       	mov    QWORD PTR [rsp+0x18],r14
    12ee:	4d 85 f6             	test   r14,r14
    12f1:	74 a4                	je     1297 <main+0xd7>
    12f3:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
    12f7:	48 8b 7c 24 60       	mov    rdi,QWORD PTR [rsp+0x60]
    12fc:	c4 c1 e3 2a c7       	vcvtsi2sd xmm0,xmm3,r15
    1301:	c4 e1 e3 2a cd       	vcvtsi2sd xmm1,xmm3,rbp
    1306:	48 0f af 7c 24 78    	imul   rdi,QWORD PTR [rsp+0x78]
    130c:	48 8b 6c 24 20       	mov    rbp,QWORD PTR [rsp+0x20]
    1311:	45 31 ff             	xor    r15d,r15d
    1314:	c5 f9 13 44 24 28    	vmovlpd QWORD PTR [rsp+0x28],xmm0
    131a:	c5 f9 13 4c 24 30    	vmovlpd QWORD PTR [rsp+0x30],xmm1
    1320:	eb 19                	jmp    133b <main+0x17b>
    1322:	0f 1f 00             	nop    DWORD PTR [rax]
    1325:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    132c:	00 00 00 00 
    1330:	43 c7 04 be 00 00 00 	mov    DWORD PTR [r14+r15*4],0x0
    1337:	00 
    1338:	49 ff c7             	inc    r15
    133b:	4c 39 ff             	cmp    rdi,r15
    133e:	75 f0                	jne    1330 <main+0x170>
    1340:	4c 8b 74 24 08       	mov    r14,QWORD PTR [rsp+0x8]
    1345:	bf 01 00 00 00       	mov    edi,0x1
    134a:	44 89 44 24 5c       	mov    DWORD PTR [rsp+0x5c],r8d
    134f:	48 89 6c 24 50       	mov    QWORD PTR [rsp+0x50],rbp
    1354:	4c 89 f6             	mov    rsi,r14
    1357:	e8 c4 fd ff ff       	call   1120 <clock_gettime@plt>
    135c:	4c 89 f6             	mov    rsi,r14
    135f:	bf 01 00 00 00       	mov    edi,0x1
    1364:	c5 e8 57 d2          	vxorps xmm2,xmm2,xmm2
    1368:	c4 e1 eb 2a a4 24 80 	vcvtsi2sd xmm4,xmm2,QWORD PTR [rsp+0x80]
    136f:	00 00 00 
    1372:	c4 e1 eb 2a ac 24 88 	vcvtsi2sd xmm5,xmm2,QWORD PTR [rsp+0x88]
    1379:	00 00 00 
    137c:	c5 f9 13 64 24 40    	vmovlpd QWORD PTR [rsp+0x40],xmm4
    1382:	c5 f9 13 6c 24 48    	vmovlpd QWORD PTR [rsp+0x48],xmm5
    1388:	e8 93 fd ff ff       	call   1120 <clock_gettime@plt>
    138d:	48 8b 0c 24          	mov    rcx,QWORD PTR [rsp]
    1391:	c5 c8 57 f6          	vxorps xmm6,xmm6,xmm6
    1395:	31 d2                	xor    edx,edx
    1397:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
    139c:	4c 8b 7c 24 18       	mov    r15,QWORD PTR [rsp+0x18]
    13a1:	c4 61 cb 2a 84 24 88 	vcvtsi2sd xmm8,xmm6,QWORD PTR [rsp+0x88]
    13a8:	00 00 00 
    13ab:	4c 89 f6             	mov    rsi,r14
    13ae:	48 8b 6c 24 10       	mov    rbp,QWORD PTR [rsp+0x10]
    13b3:	c4 e1 cb 2a bc 24 80 	vcvtsi2sd xmm7,xmm6,QWORD PTR [rsp+0x80]
    13ba:	00 00 00 
    13bd:	c5 79 13 44 24 38    	vmovlpd QWORD PTR [rsp+0x38],xmm8
    13c3:	c5 f9 13 7c 24 20    	vmovlpd QWORD PTR [rsp+0x20],xmm7
    13c9:	4c 89 ac 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],r13
    13d0:	00 
    13d1:	4c 89 a4 24 90 00 00 	mov    QWORD PTR [rsp+0x90],r12
    13d8:	00 
    13d9:	48 89 8c 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rcx
    13e0:	00 
    13e1:	31 c9                	xor    ecx,ecx
    13e3:	48 89 bc 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rdi
    13ea:	00 
    13eb:	48 8d 3d 9e 03 00 00 	lea    rdi,[rip+0x39e]        # 1790 <main._omp_fn.0>
    13f2:	4c 89 bc 24 98 00 00 	mov    QWORD PTR [rsp+0x98],r15
    13f9:	00 
    13fa:	48 89 ac 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rbp
    1401:	00 
    1402:	e8 a9 fd ff ff       	call   11b0 <GOMP_parallel@plt>
    1407:	4c 89 f6             	mov    rsi,r14
    140a:	bf 01 00 00 00       	mov    edi,0x1
    140f:	e8 0c fd ff ff       	call   1120 <clock_gettime@plt>
    1414:	c5 7b 10 25 2c 0c 00 	vmovsd xmm12,QWORD PTR [rip+0xc2c]        # 2048 <_IO_stdin_used+0x48>
    141b:	00 
    141c:	c4 41 30 57 c9       	vxorps xmm9,xmm9,xmm9
    1421:	c4 e1 b3 2a 8c 24 88 	vcvtsi2sd xmm1,xmm9,QWORD PTR [rsp+0x88]
    1428:	00 00 00 
    142b:	c5 7b 10 5c 24 38    	vmovsd xmm11,QWORD PTR [rsp+0x38]
    1431:	c4 61 b3 2a 94 24 80 	vcvtsi2sd xmm10,xmm9,QWORD PTR [rsp+0x80]
    1438:	00 00 00 
    143b:	c4 e2 a9 99 0d 04 0c 	vfmadd132sd xmm1,xmm10,QWORD PTR [rip+0xc04]        # 2048 <_IO_stdin_used+0x48>
    1442:	00 00 
    1444:	4c 89 f6             	mov    rsi,r14
    1447:	c4 62 99 a9 5c 24 20 	vfmadd213sd xmm11,xmm12,QWORD PTR [rsp+0x20]
    144e:	bf 01 00 00 00       	mov    edi,0x1
    1453:	c4 41 73 5c eb       	vsubsd xmm13,xmm1,xmm11
    1458:	c5 7b 11 6c 24 20    	vmovsd QWORD PTR [rsp+0x20],xmm13
    145e:	e8 bd fc ff ff       	call   1120 <clock_gettime@plt>
    1463:	c4 41 08 57 f6       	vxorps xmm14,xmm14,xmm14
    1468:	c4 61 8b 2a bc 24 88 	vcvtsi2sd xmm15,xmm14,QWORD PTR [rsp+0x88]
    146f:	00 00 00 
    1472:	c5 83 59 1d ce 0b 00 	vmulsd xmm3,xmm15,QWORD PTR [rip+0xbce]        # 2048 <_IO_stdin_used+0x48>
    1479:	00 
    147a:	48 8d 35 86 0b 00 00 	lea    rsi,[rip+0xb86]        # 2007 <_IO_stdin_used+0x7>
    1481:	c4 e1 8b 2a bc 24 80 	vcvtsi2sd xmm7,xmm14,QWORD PTR [rsp+0x80]
    1488:	00 00 00 
    148b:	c4 c1 f9 7e fe       	vmovq  r14,xmm7
    1490:	48 8b 7b 18          	mov    rdi,QWORD PTR [rbx+0x18]
    1494:	c5 fb 11 5c 24 10    	vmovsd QWORD PTR [rsp+0x10],xmm3
    149a:	e8 e1 fc ff ff       	call   1180 <fopen@plt>
    149f:	c5 fb 10 44 24 20    	vmovsd xmm0,QWORD PTR [rsp+0x20]
    14a5:	48 85 c0             	test   rax,rax
    14a8:	4c 8b 54 24 50       	mov    r10,QWORD PTR [rsp+0x50]
    14ad:	48 89 c3             	mov    rbx,rax
    14b0:	44 8b 44 24 5c       	mov    r8d,DWORD PTR [rsp+0x5c]
    14b5:	74 6d                	je     1524 <main+0x364>
    14b7:	48 89 c1             	mov    rcx,rax
    14ba:	ba 01 00 00 00       	mov    edx,0x1
    14bf:	be 08 00 00 00       	mov    esi,0x8
    14c4:	4c 89 e7             	mov    rdi,r12
    14c7:	44 89 44 24 50       	mov    DWORD PTR [rsp+0x50],r8d
    14cc:	c5 fb 11 44 24 38    	vmovsd QWORD PTR [rsp+0x38],xmm0
    14d2:	4c 89 54 24 20       	mov    QWORD PTR [rsp+0x20],r10
    14d7:	e8 b4 fc ff ff       	call   1190 <fwrite@plt>
    14dc:	48 89 d9             	mov    rcx,rbx
    14df:	ba 01 00 00 00       	mov    edx,0x1
    14e4:	be 08 00 00 00       	mov    esi,0x8
    14e9:	48 89 ef             	mov    rdi,rbp
    14ec:	e8 9f fc ff ff       	call   1190 <fwrite@plt>
    14f1:	48 8b 54 24 60       	mov    rdx,QWORD PTR [rsp+0x60]
    14f6:	48 89 d9             	mov    rcx,rbx
    14f9:	be 04 00 00 00       	mov    esi,0x4
    14fe:	48 0f af 54 24 78    	imul   rdx,QWORD PTR [rsp+0x78]
    1504:	4c 89 ff             	mov    rdi,r15
    1507:	e8 84 fc ff ff       	call   1190 <fwrite@plt>
    150c:	48 89 df             	mov    rdi,rbx
    150f:	e8 1c fc ff ff       	call   1130 <fclose@plt>
    1514:	c5 fb 10 44 24 38    	vmovsd xmm0,QWORD PTR [rsp+0x38]
    151a:	44 8b 44 24 50       	mov    r8d,DWORD PTR [rsp+0x50]
    151f:	4c 8b 54 24 20       	mov    r10,QWORD PTR [rsp+0x20]
    1524:	48 8b 74 24 08       	mov    rsi,QWORD PTR [rsp+0x8]
    1529:	bf 01 00 00 00       	mov    edi,0x1
    152e:	44 89 44 24 50       	mov    DWORD PTR [rsp+0x50],r8d
    1533:	c5 fb 11 44 24 38    	vmovsd QWORD PTR [rsp+0x38],xmm0
    1539:	4c 89 54 24 20       	mov    QWORD PTR [rsp+0x20],r10
    153e:	e8 dd fb ff ff       	call   1120 <clock_gettime@plt>
    1543:	c5 fb 10 64 24 40    	vmovsd xmm4,QWORD PTR [rsp+0x40]
    1549:	c5 c8 57 f6          	vxorps xmm6,xmm6,xmm6
    154d:	c4 61 cb 2a 84 24 88 	vcvtsi2sd xmm8,xmm6,QWORD PTR [rsp+0x88]
    1554:	00 00 00 
    1557:	4c 8b 5c 24 60       	mov    r11,QWORD PTR [rsp+0x60]
    155c:	c5 3b 58 4c 24 48    	vaddsd xmm9,xmm8,QWORD PTR [rsp+0x48]
    1562:	c4 e1 cb 2a 94 24 80 	vcvtsi2sd xmm2,xmm6,QWORD PTR [rsp+0x80]
    1569:	00 00 00 
    156c:	c5 fb 10 4c 24 38    	vmovsd xmm1,QWORD PTR [rsp+0x38]
    1572:	4c 8b 64 24 20       	mov    r12,QWORD PTR [rsp+0x20]
    1577:	8b 74 24 50          	mov    esi,DWORD PTR [rsp+0x50]
    157b:	c5 33 5c 54 24 30    	vsubsd xmm10,xmm9,QWORD PTR [rsp+0x30]
    1581:	4d 85 db             	test   r11,r11
    1584:	c4 41 cb 2a eb       	vcvtsi2sd xmm13,xmm6,r11
    1589:	c5 db 58 ea          	vaddsd xmm5,xmm4,xmm2
    158d:	c5 53 5c 5c 24 10    	vsubsd xmm11,xmm5,QWORD PTR [rsp+0x10]
    1593:	0f 88 c3 00 00 00    	js     165c <main+0x49c>
    1599:	c4 c1 cb 2a fc       	vcvtsi2sd xmm7,xmm6,r12
    159e:	4d 85 e4             	test   r12,r12
    15a1:	0f 88 99 00 00 00    	js     1640 <main+0x480>
    15a7:	48 8b 44 24 78       	mov    rax,QWORD PTR [rsp+0x78]
    15ac:	c5 13 59 ff          	vmulsd xmm15,xmm13,xmm7
    15b0:	48 85 c0             	test   rax,rax
    15b3:	78 71                	js     1626 <main+0x466>
    15b5:	c4 e1 cb 2a c0       	vcvtsi2sd xmm0,xmm6,rax
    15ba:	c5 fb 59 35 8e 0a 00 	vmulsd xmm6,xmm0,QWORD PTR [rip+0xa8e]        # 2050 <_IO_stdin_used+0x50>
    15c1:	00 
    15c2:	c5 fb 10 64 24 28    	vmovsd xmm4,QWORD PTR [rsp+0x28]
    15c8:	c4 c1 f9 6e ee       	vmovq  xmm5,r14
    15cd:	89 74 24 08          	mov    DWORD PTR [rsp+0x8],esi
    15d1:	bf 02 00 00 00       	mov    edi,0x2
    15d6:	48 8d 35 33 0a 00 00 	lea    rsi,[rip+0xa33]        # 2010 <_IO_stdin_used+0x10>
    15dd:	b8 03 00 00 00       	mov    eax,0x3
    15e2:	c5 5b 58 c5          	vaddsd xmm8,xmm4,xmm5
    15e6:	c4 62 b9 9b 15 59 0a 	vfmsub132sd xmm10,xmm8,QWORD PTR [rip+0xa59]        # 2048 <_IO_stdin_used+0x48>
    15ed:	00 00 
    15ef:	c5 83 59 d6          	vmulsd xmm2,xmm15,xmm6
    15f3:	c5 eb 5e d1          	vdivsd xmm2,xmm2,xmm1
    15f7:	c4 c1 2b 58 c3       	vaddsd xmm0,xmm10,xmm11
    15fc:	e8 6f fb ff ff       	call   1170 <__printf_chk@plt>
    1601:	4c 89 ef             	mov    rdi,r13
    1604:	e8 f7 fa ff ff       	call   1100 <free@plt>
    1609:	48 8b 3c 24          	mov    rdi,QWORD PTR [rsp]
    160d:	e8 ee fa ff ff       	call   1100 <free@plt>
    1612:	48 8b 7c 24 18       	mov    rdi,QWORD PTR [rsp+0x18]
    1617:	e8 e4 fa ff ff       	call   1100 <free@plt>
    161c:	44 8b 6c 24 08       	mov    r13d,DWORD PTR [rsp+0x8]
    1621:	e9 cd fb ff ff       	jmp    11f3 <main+0x33>
    1626:	48 89 c1             	mov    rcx,rax
    1629:	83 e0 01             	and    eax,0x1
    162c:	48 d1 e9             	shr    rcx,1
    162f:	48 09 c8             	or     rax,rcx
    1632:	c4 e1 cb 2a d8       	vcvtsi2sd xmm3,xmm6,rax
    1637:	c5 e3 58 c3          	vaddsd xmm0,xmm3,xmm3
    163b:	e9 7a ff ff ff       	jmp    15ba <main+0x3fa>
    1640:	4d 89 e1             	mov    r9,r12
    1643:	41 83 e4 01          	and    r12d,0x1
    1647:	49 d1 e9             	shr    r9,1
    164a:	4d 09 e1             	or     r9,r12
    164d:	c4 41 cb 2a f1       	vcvtsi2sd xmm14,xmm6,r9
    1652:	c4 c1 0b 58 fe       	vaddsd xmm7,xmm14,xmm14
    1657:	e9 4b ff ff ff       	jmp    15a7 <main+0x3e7>
    165c:	4c 89 da             	mov    rdx,r11
    165f:	41 83 e3 01          	and    r11d,0x1
    1663:	48 d1 ea             	shr    rdx,1
    1666:	49 09 d3             	or     r11,rdx
    1669:	c4 41 cb 2a e3       	vcvtsi2sd xmm12,xmm6,r11
    166e:	c4 41 1b 58 ec       	vaddsd xmm13,xmm12,xmm12
    1673:	e9 21 ff ff ff       	jmp    1599 <main+0x3d9>
    1678:	e8 d3 fa ff ff       	call   1150 <__stack_chk_fail@plt>
    167d:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000001680 <set_fast_math>:
    1680:	f3 0f 1e fa          	endbr64
    1684:	55                   	push   rbp
    1685:	48 89 e5             	mov    rbp,rsp
    1688:	0f ae 5d fc          	stmxcsr DWORD PTR [rbp-0x4]
    168c:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
    168f:	0d 40 80 00 00       	or     eax,0x8040
    1694:	89 45 f8             	mov    DWORD PTR [rbp-0x8],eax
    1697:	0f ae 55 f8          	ldmxcsr DWORD PTR [rbp-0x8]
    169b:	5d                   	pop    rbp
    169c:	c3                   	ret
    169d:	0f 1f 00             	nop    DWORD PTR [rax]

00000000000016a0 <_start>:
    16a0:	f3 0f 1e fa          	endbr64
    16a4:	31 ed                	xor    ebp,ebp
    16a6:	49 89 d1             	mov    r9,rdx
    16a9:	5e                   	pop    rsi
    16aa:	48 89 e2             	mov    rdx,rsp
    16ad:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
    16b1:	50                   	push   rax
    16b2:	54                   	push   rsp
    16b3:	45 31 c0             	xor    r8d,r8d
    16b6:	31 c9                	xor    ecx,ecx
    16b8:	48 8d 3d 01 fb ff ff 	lea    rdi,[rip+0xfffffffffffffb01]        # 11c0 <main>
    16bf:	ff 15 13 29 00 00    	call   QWORD PTR [rip+0x2913]        # 3fd8 <__libc_start_main@GLIBC_2.34>
    16c5:	f4                   	hlt
    16c6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    16cd:	00 00 00 

00000000000016d0 <deregister_tm_clones>:
    16d0:	48 8d 3d 39 29 00 00 	lea    rdi,[rip+0x2939]        # 4010 <__TMC_END__>
    16d7:	48 8d 05 32 29 00 00 	lea    rax,[rip+0x2932]        # 4010 <__TMC_END__>
    16de:	48 39 f8             	cmp    rax,rdi
    16e1:	74 15                	je     16f8 <deregister_tm_clones+0x28>
    16e3:	48 8b 05 f6 28 00 00 	mov    rax,QWORD PTR [rip+0x28f6]        # 3fe0 <_ITM_deregisterTMCloneTable>
    16ea:	48 85 c0             	test   rax,rax
    16ed:	74 09                	je     16f8 <deregister_tm_clones+0x28>
    16ef:	ff e0                	jmp    rax
    16f1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    16f8:	c3                   	ret
    16f9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001700 <register_tm_clones>:
    1700:	48 8d 3d 09 29 00 00 	lea    rdi,[rip+0x2909]        # 4010 <__TMC_END__>
    1707:	48 8d 35 02 29 00 00 	lea    rsi,[rip+0x2902]        # 4010 <__TMC_END__>
    170e:	48 29 fe             	sub    rsi,rdi
    1711:	48 89 f0             	mov    rax,rsi
    1714:	48 c1 ee 3f          	shr    rsi,0x3f
    1718:	48 c1 f8 03          	sar    rax,0x3
    171c:	48 01 c6             	add    rsi,rax
    171f:	48 d1 fe             	sar    rsi,1
    1722:	74 14                	je     1738 <register_tm_clones+0x38>
    1724:	48 8b 05 c5 28 00 00 	mov    rax,QWORD PTR [rip+0x28c5]        # 3ff0 <_ITM_registerTMCloneTable>
    172b:	48 85 c0             	test   rax,rax
    172e:	74 08                	je     1738 <register_tm_clones+0x38>
    1730:	ff e0                	jmp    rax
    1732:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1738:	c3                   	ret
    1739:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001740 <__do_global_dtors_aux>:
    1740:	f3 0f 1e fa          	endbr64
    1744:	80 3d c5 28 00 00 00 	cmp    BYTE PTR [rip+0x28c5],0x0        # 4010 <__TMC_END__>
    174b:	75 2b                	jne    1778 <__do_global_dtors_aux+0x38>
    174d:	55                   	push   rbp
    174e:	48 83 3d a2 28 00 00 	cmp    QWORD PTR [rip+0x28a2],0x0        # 3ff8 <__cxa_finalize@GLIBC_2.2.5>
    1755:	00 
    1756:	48 89 e5             	mov    rbp,rsp
    1759:	74 0c                	je     1767 <__do_global_dtors_aux+0x27>
    175b:	48 8b 3d a6 28 00 00 	mov    rdi,QWORD PTR [rip+0x28a6]        # 4008 <__dso_handle>
    1762:	e8 89 f9 ff ff       	call   10f0 <__cxa_finalize@plt>
    1767:	e8 64 ff ff ff       	call   16d0 <deregister_tm_clones>
    176c:	c6 05 9d 28 00 00 01 	mov    BYTE PTR [rip+0x289d],0x1        # 4010 <__TMC_END__>
    1773:	5d                   	pop    rbp
    1774:	c3                   	ret
    1775:	0f 1f 00             	nop    DWORD PTR [rax]
    1778:	c3                   	ret
    1779:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001780 <frame_dummy>:
    1780:	f3 0f 1e fa          	endbr64
    1784:	e9 77 ff ff ff       	jmp    1700 <register_tm_clones>
    1789:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001790 <main._omp_fn.0>:
    1790:	f3 0f 1e fa          	endbr64
    1794:	41 57                	push   r15
    1796:	41 56                	push   r14
    1798:	41 55                	push   r13
    179a:	41 54                	push   r12
    179c:	55                   	push   rbp
    179d:	53                   	push   rbx
    179e:	48 83 ec 38          	sub    rsp,0x38
    17a2:	48 8b 47 10          	mov    rax,QWORD PTR [rdi+0x10]
    17a6:	48 8b 28             	mov    rbp,QWORD PTR [rax]
    17a9:	48 85 ed             	test   rbp,rbp
    17ac:	0f 84 01 03 00 00    	je     1ab3 <main._omp_fn.0+0x323>
    17b2:	49 89 fd             	mov    r13,rdi
    17b5:	e8 a6 f9 ff ff       	call   1160 <omp_get_num_threads@plt>
    17ba:	41 89 c4             	mov    r12d,eax
    17bd:	e8 7e f9 ff ff       	call   1140 <omp_get_thread_num@plt>
    17c2:	31 d2                	xor    edx,edx
    17c4:	bf 00 00 00 00       	mov    edi,0x0
    17c9:	48 63 d8             	movsxd rbx,eax
    17cc:	49 63 cc             	movsxd rcx,r12d
    17cf:	48 89 e8             	mov    rax,rbp
    17d2:	48 f7 f1             	div    rcx
    17d5:	48 39 d3             	cmp    rbx,rdx
    17d8:	48 8d 70 01          	lea    rsi,[rax+0x1]
    17dc:	48 0f 42 c6          	cmovb  rax,rsi
    17e0:	48 0f 42 d7          	cmovb  rdx,rdi
    17e4:	48 0f af d8          	imul   rbx,rax
    17e8:	48 01 d3             	add    rbx,rdx
    17eb:	4c 8d 3c 18          	lea    r15,[rax+rbx*1]
    17ef:	4c 39 fb             	cmp    rbx,r15
    17f2:	0f 83 bb 02 00 00    	jae    1ab3 <main._omp_fn.0+0x323>
    17f8:	49 8b 4d 08          	mov    rcx,QWORD PTR [r13+0x8]
    17fc:	48 85 c9             	test   rcx,rcx
    17ff:	0f 84 ae 02 00 00    	je     1ab3 <main._omp_fn.0+0x323>
    1805:	4d 8b 45 00          	mov    r8,QWORD PTR [r13+0x0]
    1809:	4d 8b 00             	mov    r8,QWORD PTR [r8]
    180c:	4d 85 c0             	test   r8,r8
    180f:	0f 84 9e 02 00 00    	je     1ab3 <main._omp_fn.0+0x323>
    1815:	48 8d 6b 01          	lea    rbp,[rbx+0x1]
    1819:	49 8b 45 28          	mov    rax,QWORD PTR [r13+0x28]
    181d:	4c 8d 0c 8d 00 00 00 	lea    r9,[rcx*4+0x0]
    1824:	00 
    1825:	49 89 cb             	mov    r11,rcx
    1828:	4c 89 4c 24 10       	mov    QWORD PTR [rsp+0x10],r9
    182d:	4c 0f af cd          	imul   r9,rbp
    1831:	4d 8b 55 20          	mov    r10,QWORD PTR [r13+0x20]
    1835:	4d 8b 65 18          	mov    r12,QWORD PTR [r13+0x18]
    1839:	4c 0f af db          	imul   r11,rbx
    183d:	4c 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],r15
    1842:	4d 8d 70 ff          	lea    r14,[r8-0x1]
    1846:	48 89 4c 24 18       	mov    QWORD PTR [rsp+0x18],rcx
    184b:	49 0f af d8          	imul   rbx,r8
    184f:	49 89 ef             	mov    r15,rbp
    1852:	4d 8d 2c 01          	lea    r13,[r9+rax*1]
    1856:	4d 89 c1             	mov    r9,r8
    1859:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
    185e:	49 c1 e9 02          	shr    r9,0x2
    1862:	49 c1 e1 04          	shl    r9,0x4
    1866:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    186d:	00 00 00 
    1870:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
    1875:	49 8d 04 9c          	lea    rax,[r12+rbx*4]
    1879:	31 c9                	xor    ecx,ecx
    187b:	4c 89 5c 24 08       	mov    QWORD PTR [rsp+0x8],r11
    1880:	4a 8d 34 9a          	lea    rsi,[rdx+r11*4]
    1884:	90                   	nop
    1885:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    188c:	00 00 00 00 
    1890:	c5 fa 10 0e          	vmovss xmm1,DWORD PTR [rsi]
    1894:	49 83 fe 02          	cmp    r14,0x2
    1898:	0f 86 52 02 00 00    	jbe    1af0 <main._omp_fn.0+0x360>
    189e:	4d 8d 59 f0          	lea    r11,[r9-0x10]
    18a2:	31 ed                	xor    ebp,ebp
    18a4:	c4 e2 79 18 c1       	vbroadcastss xmm0,xmm1
    18a9:	49 8d 3c 8a          	lea    rdi,[r10+rcx*4]
    18ad:	49 c1 eb 04          	shr    r11,0x4
    18b1:	49 ff c3             	inc    r11
    18b4:	41 83 e3 07          	and    r11d,0x7
    18b8:	0f 84 bb 00 00 00    	je     1979 <main._omp_fn.0+0x1e9>
    18be:	49 83 fb 01          	cmp    r11,0x1
    18c2:	0f 84 94 00 00 00    	je     195c <main._omp_fn.0+0x1cc>
    18c8:	49 83 fb 02          	cmp    r11,0x2
    18cc:	74 7a                	je     1948 <main._omp_fn.0+0x1b8>
    18ce:	49 83 fb 03          	cmp    r11,0x3
    18d2:	74 60                	je     1934 <main._omp_fn.0+0x1a4>
    18d4:	49 83 fb 04          	cmp    r11,0x4
    18d8:	74 46                	je     1920 <main._omp_fn.0+0x190>
    18da:	49 83 fb 05          	cmp    r11,0x5
    18de:	74 2c                	je     190c <main._omp_fn.0+0x17c>
    18e0:	49 83 fb 06          	cmp    r11,0x6
    18e4:	74 12                	je     18f8 <main._omp_fn.0+0x168>
    18e6:	c5 f8 10 17          	vmovups xmm2,XMMWORD PTR [rdi]
    18ea:	bd 10 00 00 00       	mov    ebp,0x10
    18ef:	c4 e2 79 a8 10       	vfmadd213ps xmm2,xmm0,XMMWORD PTR [rax]
    18f4:	c5 f8 11 10          	vmovups XMMWORD PTR [rax],xmm2
    18f8:	c5 f8 10 1c 2f       	vmovups xmm3,XMMWORD PTR [rdi+rbp*1]
    18fd:	c4 e2 79 a8 1c 28    	vfmadd213ps xmm3,xmm0,XMMWORD PTR [rax+rbp*1]
    1903:	c5 f8 11 1c 28       	vmovups XMMWORD PTR [rax+rbp*1],xmm3
    1908:	48 83 c5 10          	add    rbp,0x10
    190c:	c5 f8 10 24 2f       	vmovups xmm4,XMMWORD PTR [rdi+rbp*1]
    1911:	c4 e2 79 a8 24 28    	vfmadd213ps xmm4,xmm0,XMMWORD PTR [rax+rbp*1]
    1917:	c5 f8 11 24 28       	vmovups XMMWORD PTR [rax+rbp*1],xmm4
    191c:	48 83 c5 10          	add    rbp,0x10
    1920:	c5 f8 10 2c 2f       	vmovups xmm5,XMMWORD PTR [rdi+rbp*1]
    1925:	c4 e2 79 a8 2c 28    	vfmadd213ps xmm5,xmm0,XMMWORD PTR [rax+rbp*1]
    192b:	c5 f8 11 2c 28       	vmovups XMMWORD PTR [rax+rbp*1],xmm5
    1930:	48 83 c5 10          	add    rbp,0x10
    1934:	c5 f8 10 34 2f       	vmovups xmm6,XMMWORD PTR [rdi+rbp*1]
    1939:	c4 e2 79 a8 34 28    	vfmadd213ps xmm6,xmm0,XMMWORD PTR [rax+rbp*1]
    193f:	c5 f8 11 34 28       	vmovups XMMWORD PTR [rax+rbp*1],xmm6
    1944:	48 83 c5 10          	add    rbp,0x10
    1948:	c5 f8 10 3c 2f       	vmovups xmm7,XMMWORD PTR [rdi+rbp*1]
    194d:	c4 e2 79 a8 3c 28    	vfmadd213ps xmm7,xmm0,XMMWORD PTR [rax+rbp*1]
    1953:	c5 f8 11 3c 28       	vmovups XMMWORD PTR [rax+rbp*1],xmm7
    1958:	48 83 c5 10          	add    rbp,0x10
    195c:	c5 78 10 04 2f       	vmovups xmm8,XMMWORD PTR [rdi+rbp*1]
    1961:	c4 62 79 a8 04 28    	vfmadd213ps xmm8,xmm0,XMMWORD PTR [rax+rbp*1]
    1967:	c5 78 11 04 28       	vmovups XMMWORD PTR [rax+rbp*1],xmm8
    196c:	48 83 c5 10          	add    rbp,0x10
    1970:	4c 39 cd             	cmp    rbp,r9
    1973:	0f 84 a2 00 00 00    	je     1a1b <main._omp_fn.0+0x28b>
    1979:	c5 78 10 0c 2f       	vmovups xmm9,XMMWORD PTR [rdi+rbp*1]
    197e:	c4 62 79 a8 0c 28    	vfmadd213ps xmm9,xmm0,XMMWORD PTR [rax+rbp*1]
    1984:	c5 78 11 0c 28       	vmovups XMMWORD PTR [rax+rbp*1],xmm9
    1989:	c5 78 10 54 2f 10    	vmovups xmm10,XMMWORD PTR [rdi+rbp*1+0x10]
    198f:	c4 62 79 a8 54 28 10 	vfmadd213ps xmm10,xmm0,XMMWORD PTR [rax+rbp*1+0x10]
    1996:	c5 78 11 54 28 10    	vmovups XMMWORD PTR [rax+rbp*1+0x10],xmm10
    199c:	c5 78 10 5c 2f 20    	vmovups xmm11,XMMWORD PTR [rdi+rbp*1+0x20]
    19a2:	c4 62 79 a8 5c 28 20 	vfmadd213ps xmm11,xmm0,XMMWORD PTR [rax+rbp*1+0x20]
    19a9:	c5 78 11 5c 28 20    	vmovups XMMWORD PTR [rax+rbp*1+0x20],xmm11
    19af:	c5 78 10 64 2f 30    	vmovups xmm12,XMMWORD PTR [rdi+rbp*1+0x30]
    19b5:	c4 62 79 a8 64 28 30 	vfmadd213ps xmm12,xmm0,XMMWORD PTR [rax+rbp*1+0x30]
    19bc:	c5 78 11 64 28 30    	vmovups XMMWORD PTR [rax+rbp*1+0x30],xmm12
    19c2:	c5 78 10 6c 2f 40    	vmovups xmm13,XMMWORD PTR [rdi+rbp*1+0x40]
    19c8:	c4 62 79 a8 6c 28 40 	vfmadd213ps xmm13,xmm0,XMMWORD PTR [rax+rbp*1+0x40]
    19cf:	c5 78 11 6c 28 40    	vmovups XMMWORD PTR [rax+rbp*1+0x40],xmm13
    19d5:	c5 78 10 74 2f 50    	vmovups xmm14,XMMWORD PTR [rdi+rbp*1+0x50]
    19db:	c4 62 79 a8 74 28 50 	vfmadd213ps xmm14,xmm0,XMMWORD PTR [rax+rbp*1+0x50]
    19e2:	c5 78 11 74 28 50    	vmovups XMMWORD PTR [rax+rbp*1+0x50],xmm14
    19e8:	c5 78 10 7c 2f 60    	vmovups xmm15,XMMWORD PTR [rdi+rbp*1+0x60]
    19ee:	c4 62 79 a8 7c 28 60 	vfmadd213ps xmm15,xmm0,XMMWORD PTR [rax+rbp*1+0x60]
    19f5:	c5 78 11 7c 28 60    	vmovups XMMWORD PTR [rax+rbp*1+0x60],xmm15
    19fb:	c5 f8 10 54 2f 70    	vmovups xmm2,XMMWORD PTR [rdi+rbp*1+0x70]
    1a01:	c4 e2 79 a8 54 28 70 	vfmadd213ps xmm2,xmm0,XMMWORD PTR [rax+rbp*1+0x70]
    1a08:	c5 f8 11 54 28 70    	vmovups XMMWORD PTR [rax+rbp*1+0x70],xmm2
    1a0e:	48 83 ed 80          	sub    rbp,0xffffffffffffff80
    1a12:	4c 39 cd             	cmp    rbp,r9
    1a15:	0f 85 5e ff ff ff    	jne    1979 <main._omp_fn.0+0x1e9>
    1a1b:	41 f6 c0 03          	test   r8b,0x3
    1a1f:	0f 84 ab 00 00 00    	je     1ad0 <main._omp_fn.0+0x340>
    1a25:	4c 89 c2             	mov    rdx,r8
    1a28:	48 83 e2 fc          	and    rdx,0xfffffffffffffffc
    1a2c:	4c 89 c7             	mov    rdi,r8
    1a2f:	48 29 d7             	sub    rdi,rdx
    1a32:	48 83 ff 01          	cmp    rdi,0x1
    1a36:	74 31                	je     1a69 <main._omp_fn.0+0x2d9>
    1a38:	4c 8d 1c 1a          	lea    r11,[rdx+rbx*1]
    1a3c:	48 8d 2c 0a          	lea    rbp,[rdx+rcx*1]
    1a40:	c4 e2 79 18 c1       	vbroadcastss xmm0,xmm1
    1a45:	c4 c1 7a 7e 1c aa    	vmovq  xmm3,QWORD PTR [r10+rbp*4]
    1a4b:	c4 81 7a 7e 24 9c    	vmovq  xmm4,QWORD PTR [r12+r11*4]
    1a51:	c4 e2 59 98 c3       	vfmadd132ps xmm0,xmm4,xmm3
    1a56:	c4 81 78 13 04 9c    	vmovlps QWORD PTR [r12+r11*4],xmm0
    1a5c:	40 f6 c7 01          	test   dil,0x1
    1a60:	74 20                	je     1a82 <main._omp_fn.0+0x2f2>
    1a62:	48 83 e7 fe          	and    rdi,0xfffffffffffffffe
    1a66:	48 01 fa             	add    rdx,rdi
    1a69:	48 8d 3c 13          	lea    rdi,[rbx+rdx*1]
    1a6d:	48 01 ca             	add    rdx,rcx
    1a70:	c4 c1 7a 10 2c bc    	vmovss xmm5,DWORD PTR [r12+rdi*4]
    1a76:	c4 c2 51 99 0c 92    	vfmadd132ss xmm1,xmm5,DWORD PTR [r10+rdx*4]
    1a7c:	c4 c1 7a 11 0c bc    	vmovss DWORD PTR [r12+rdi*4],xmm1
    1a82:	48 83 c6 04          	add    rsi,0x4
    1a86:	4c 01 c1             	add    rcx,r8
    1a89:	4c 39 ee             	cmp    rsi,r13
    1a8c:	0f 85 fe fd ff ff    	jne    1890 <main._omp_fn.0+0x100>
    1a92:	4c 03 6c 24 10       	add    r13,QWORD PTR [rsp+0x10]
    1a97:	4c 8b 5c 24 08       	mov    r11,QWORD PTR [rsp+0x8]
    1a9c:	4c 01 c3             	add    rbx,r8
    1a9f:	4c 03 5c 24 18       	add    r11,QWORD PTR [rsp+0x18]
    1aa4:	4c 39 7c 24 20       	cmp    QWORD PTR [rsp+0x20],r15
    1aa9:	74 08                	je     1ab3 <main._omp_fn.0+0x323>
    1aab:	49 ff c7             	inc    r15
    1aae:	e9 bd fd ff ff       	jmp    1870 <main._omp_fn.0+0xe0>
    1ab3:	48 83 c4 38          	add    rsp,0x38
    1ab7:	5b                   	pop    rbx
    1ab8:	5d                   	pop    rbp
    1ab9:	41 5c                	pop    r12
    1abb:	41 5d                	pop    r13
    1abd:	41 5e                	pop    r14
    1abf:	41 5f                	pop    r15
    1ac1:	c3                   	ret
    1ac2:	0f 1f 00             	nop    DWORD PTR [rax]
    1ac5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1acc:	00 00 00 00 
    1ad0:	48 83 c6 04          	add    rsi,0x4
    1ad4:	49 39 f5             	cmp    r13,rsi
    1ad7:	74 b9                	je     1a92 <main._omp_fn.0+0x302>
    1ad9:	c5 fa 10 0e          	vmovss xmm1,DWORD PTR [rsi]
    1add:	4c 01 c1             	add    rcx,r8
    1ae0:	e9 b9 fd ff ff       	jmp    189e <main._omp_fn.0+0x10e>
    1ae5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1aec:	00 00 00 00 
    1af0:	31 d2                	xor    edx,edx
    1af2:	e9 35 ff ff ff       	jmp    1a2c <main._omp_fn.0+0x29c>
    1af7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
    1afe:	00 00 

0000000000001b00 <carregar_matriz>:
    1b00:	41 54                	push   r12
    1b02:	55                   	push   rbp
    1b03:	48 89 f5             	mov    rbp,rsi
    1b06:	48 8d 35 f7 04 00 00 	lea    rsi,[rip+0x4f7]        # 2004 <_IO_stdin_used+0x4>
    1b0d:	53                   	push   rbx
    1b0e:	48 83 ec 20          	sub    rsp,0x20
    1b12:	64 4c 8b 24 25 28 00 	mov    r12,QWORD PTR fs:0x28
    1b19:	00 00 
    1b1b:	4c 89 64 24 18       	mov    QWORD PTR [rsp+0x18],r12
    1b20:	49 89 d4             	mov    r12,rdx
    1b23:	e8 58 f6 ff ff       	call   1180 <fopen@plt>
    1b28:	48 85 c0             	test   rax,rax
    1b2b:	0f 84 b1 00 00 00    	je     1be2 <carregar_matriz+0xe2>
    1b31:	48 89 c1             	mov    rcx,rax
    1b34:	ba 01 00 00 00       	mov    edx,0x1
    1b39:	be 08 00 00 00       	mov    esi,0x8
    1b3e:	48 89 ef             	mov    rdi,rbp
    1b41:	48 89 c3             	mov    rbx,rax
    1b44:	e8 c7 f5 ff ff       	call   1110 <fread@plt>
    1b49:	48 83 f8 01          	cmp    rax,0x1
    1b4d:	0f 85 87 00 00 00    	jne    1bda <carregar_matriz+0xda>
    1b53:	48 89 d9             	mov    rcx,rbx
    1b56:	ba 01 00 00 00       	mov    edx,0x1
    1b5b:	be 08 00 00 00       	mov    esi,0x8
    1b60:	4c 89 e7             	mov    rdi,r12
    1b63:	e8 a8 f5 ff ff       	call   1110 <fread@plt>
    1b68:	48 83 f8 01          	cmp    rax,0x1
    1b6c:	75 6c                	jne    1bda <carregar_matriz+0xda>
    1b6e:	48 8b 55 00          	mov    rdx,QWORD PTR [rbp+0x0]
    1b72:	49 0f af 14 24       	imul   rdx,QWORD PTR [r12]
    1b77:	31 c0                	xor    eax,eax
    1b79:	48 8d 7c 24 10       	lea    rdi,[rsp+0x10]
    1b7e:	be 40 00 00 00       	mov    esi,0x40
    1b83:	48 89 44 24 10       	mov    QWORD PTR [rsp+0x10],rax
    1b88:	48 c1 e2 02          	shl    rdx,0x2
    1b8c:	e8 0f f6 ff ff       	call   11a0 <posix_memalign@plt>
    1b91:	85 c0                	test   eax,eax
    1b93:	75 45                	jne    1bda <carregar_matriz+0xda>
    1b95:	4c 8b 44 24 10       	mov    r8,QWORD PTR [rsp+0x10]
    1b9a:	4d 85 c0             	test   r8,r8
    1b9d:	74 3b                	je     1bda <carregar_matriz+0xda>
    1b9f:	48 8b 55 00          	mov    rdx,QWORD PTR [rbp+0x0]
    1ba3:	49 0f af 14 24       	imul   rdx,QWORD PTR [r12]
    1ba8:	48 89 d9             	mov    rcx,rbx
    1bab:	be 04 00 00 00       	mov    esi,0x4
    1bb0:	4c 89 c7             	mov    rdi,r8
    1bb3:	4c 89 44 24 08       	mov    QWORD PTR [rsp+0x8],r8
    1bb8:	e8 53 f5 ff ff       	call   1110 <fread@plt>
    1bbd:	48 8b 4d 00          	mov    rcx,QWORD PTR [rbp+0x0]
    1bc1:	49 0f af 0c 24       	imul   rcx,QWORD PTR [r12]
    1bc6:	48 39 c1             	cmp    rcx,rax
    1bc9:	75 35                	jne    1c00 <carregar_matriz+0x100>
    1bcb:	48 89 df             	mov    rdi,rbx
    1bce:	e8 5d f5 ff ff       	call   1130 <fclose@plt>
    1bd3:	48 8b 74 24 08       	mov    rsi,QWORD PTR [rsp+0x8]
    1bd8:	eb 0a                	jmp    1be4 <carregar_matriz+0xe4>
    1bda:	48 89 df             	mov    rdi,rbx
    1bdd:	e8 4e f5 ff ff       	call   1130 <fclose@plt>
    1be2:	31 f6                	xor    esi,esi
    1be4:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
    1be9:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    1bf0:	00 00 
    1bf2:	75 20                	jne    1c14 <carregar_matriz+0x114>
    1bf4:	48 83 c4 20          	add    rsp,0x20
    1bf8:	48 89 f0             	mov    rax,rsi
    1bfb:	5b                   	pop    rbx
    1bfc:	5d                   	pop    rbp
    1bfd:	41 5c                	pop    r12
    1bff:	c3                   	ret
    1c00:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
    1c05:	e8 f6 f4 ff ff       	call   1100 <free@plt>
    1c0a:	48 89 df             	mov    rdi,rbx
    1c0d:	e8 1e f5 ff ff       	call   1130 <fclose@plt>
    1c12:	eb ce                	jmp    1be2 <carregar_matriz+0xe2>
    1c14:	e8 37 f5 ff ff       	call   1150 <__stack_chk_fail@plt>

Disassembly of section .fini:

0000000000001c1c <_fini>:
    1c1c:	f3 0f 1e fa          	endbr64
    1c20:	48 83 ec 08          	sub    rsp,0x8
    1c24:	48 83 c4 08          	add    rsp,0x8
    1c28:	c3                   	ret
