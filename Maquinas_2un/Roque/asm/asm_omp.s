
matmul_omp: formato do arquivo elf64-x86-64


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

Desmontagem da seção .plt.got:

00000000000010f0 <__cxa_finalize@plt>:
    10f0:	f3 0f 1e fa          	endbr64
    10f4:	ff 25 fe 2e 00 00    	jmp    QWORD PTR [rip+0x2efe]        # 3ff8 <__cxa_finalize@GLIBC_2.2.5>
    10fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Desmontagem da seção .plt.sec:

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

Desmontagem da seção .text:

00000000000011c0 <main>:
    11c0:	f3 0f 1e fa          	endbr64
    11c4:	41 57                	push   r15
    11c6:	41 56                	push   r14
    11c8:	41 55                	push   r13
    11ca:	41 54                	push   r12
    11cc:	55                   	push   rbp
    11cd:	53                   	push   rbx
    11ce:	48 81 ec b8 00 00 00 	sub    rsp,0xb8
    11d5:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    11dc:	00 00 
    11de:	48 89 84 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],rax
    11e5:	00 
    11e6:	31 c0                	xor    eax,eax
    11e8:	83 ff 04             	cmp    edi,0x4
    11eb:	74 32                	je     121f <main+0x5f>
    11ed:	41 bf 01 00 00 00    	mov    r15d,0x1
    11f3:	48 8b 84 24 a8 00 00 	mov    rax,QWORD PTR [rsp+0xa8]
    11fa:	00 
    11fb:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    1202:	00 00 
    1204:	0f 85 b8 03 00 00    	jne    15c2 <main+0x402>
    120a:	48 81 c4 b8 00 00 00 	add    rsp,0xb8
    1211:	44 89 f8             	mov    eax,r15d
    1214:	5b                   	pop    rbx
    1215:	5d                   	pop    rbp
    1216:	41 5c                	pop    r12
    1218:	41 5d                	pop    r13
    121a:	41 5e                	pop    r14
    121c:	41 5f                	pop    r15
    121e:	c3                   	ret
    121f:	4c 8d 64 24 70       	lea    r12,[rsp+0x70]
    1224:	49 89 f6             	mov    r14,rsi
    1227:	bf 01 00 00 00       	mov    edi,0x1
    122c:	4c 89 e6             	mov    rsi,r12
    122f:	e8 ec fe ff ff       	call   1120 <clock_gettime@plt>
    1234:	48 8b 54 24 78       	mov    rdx,QWORD PTR [rsp+0x78]
    1239:	48 8b 44 24 70       	mov    rax,QWORD PTR [rsp+0x70]
    123e:	48 8d 74 24 50       	lea    rsi,[rsp+0x50]
    1243:	49 8b 7e 08          	mov    rdi,QWORD PTR [r14+0x8]
    1247:	48 89 34 24          	mov    QWORD PTR [rsp],rsi
    124b:	48 89 54 24 18       	mov    QWORD PTR [rsp+0x18],rdx
    1250:	48 8d 54 24 58       	lea    rdx,[rsp+0x58]
    1255:	48 89 44 24 10       	mov    QWORD PTR [rsp+0x10],rax
    125a:	e8 81 08 00 00       	call   1ae0 <carregar_matriz>
    125f:	49 8b 7e 10          	mov    rdi,QWORD PTR [r14+0x10]
    1263:	48 8d 54 24 68       	lea    rdx,[rsp+0x68]
    1268:	48 8d 74 24 60       	lea    rsi,[rsp+0x60]
    126d:	48 89 c3             	mov    rbx,rax
    1270:	48 89 54 24 08       	mov    QWORD PTR [rsp+0x8],rdx
    1275:	e8 66 08 00 00       	call   1ae0 <carregar_matriz>
    127a:	48 85 db             	test   rbx,rbx
    127d:	48 89 c5             	mov    rbp,rax
    1280:	74 11                	je     1293 <main+0xd3>
    1282:	48 85 c0             	test   rax,rax
    1285:	74 0c                	je     1293 <main+0xd3>
    1287:	4c 8b 5c 24 58       	mov    r11,QWORD PTR [rsp+0x58]
    128c:	4c 3b 5c 24 60       	cmp    r11,QWORD PTR [rsp+0x60]
    1291:	74 15                	je     12a8 <main+0xe8>
    1293:	48 89 df             	mov    rdi,rbx
    1296:	e8 65 fe ff ff       	call   1100 <free@plt>
    129b:	48 89 ef             	mov    rdi,rbp
    129e:	e8 5d fe ff ff       	call   1100 <free@plt>
    12a3:	e9 45 ff ff ff       	jmp    11ed <main+0x2d>
    12a8:	48 8b 54 24 50       	mov    rdx,QWORD PTR [rsp+0x50]
    12ad:	48 0f af 54 24 68    	imul   rdx,QWORD PTR [rsp+0x68]
    12b3:	31 c9                	xor    ecx,ecx
    12b5:	4c 89 e7             	mov    rdi,r12
    12b8:	be 40 00 00 00       	mov    esi,0x40
    12bd:	4c 89 5c 24 20       	mov    QWORD PTR [rsp+0x20],r11
    12c2:	48 89 4c 24 70       	mov    QWORD PTR [rsp+0x70],rcx
    12c7:	48 c1 e2 02          	shl    rdx,0x2
    12cb:	e8 d0 fe ff ff       	call   11a0 <posix_memalign@plt>
    12d0:	85 c0                	test   eax,eax
    12d2:	41 89 c7             	mov    r15d,eax
    12d5:	75 bc                	jne    1293 <main+0xd3>
    12d7:	4c 8b 6c 24 70       	mov    r13,QWORD PTR [rsp+0x70]
    12dc:	4d 85 ed             	test   r13,r13
    12df:	74 b2                	je     1293 <main+0xd3>
    12e1:	4c 8b 44 24 50       	mov    r8,QWORD PTR [rsp+0x50]
    12e6:	4c 8b 4c 24 20       	mov    r9,QWORD PTR [rsp+0x20]
    12eb:	31 ff                	xor    edi,edi
    12ed:	4c 0f af 44 24 68    	imul   r8,QWORD PTR [rsp+0x68]
    12f3:	eb 0d                	jmp    1302 <main+0x142>
    12f5:	41 c7 44 bd 00 00 00 	mov    DWORD PTR [r13+rdi*4+0x0],0x0
    12fc:	00 00 
    12fe:	48 83 c7 01          	add    rdi,0x1
    1302:	49 39 f8             	cmp    r8,rdi
    1305:	75 ee                	jne    12f5 <main+0x135>
    1307:	4c 89 e6             	mov    rsi,r12
    130a:	bf 01 00 00 00       	mov    edi,0x1
    130f:	4c 89 4c 24 30       	mov    QWORD PTR [rsp+0x30],r9
    1314:	e8 07 fe ff ff       	call   1120 <clock_gettime@plt>
    1319:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
    131d:	4c 89 e6             	mov    rsi,r12
    1320:	bf 01 00 00 00       	mov    edi,0x1
    1325:	c4 e1 fb 2a 4c 24 70 	vcvtsi2sd xmm1,xmm0,QWORD PTR [rsp+0x70]
    132c:	c4 e1 fb 2a 54 24 78 	vcvtsi2sd xmm2,xmm0,QWORD PTR [rsp+0x78]
    1333:	c5 fb 11 4c 24 38    	vmovsd QWORD PTR [rsp+0x38],xmm1
    1339:	c5 fb 11 54 24 40    	vmovsd QWORD PTR [rsp+0x40],xmm2
    133f:	e8 dc fd ff ff       	call   1120 <clock_gettime@plt>
    1344:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
    1348:	48 8b 74 24 30       	mov    rsi,QWORD PTR [rsp+0x30]
    134d:	31 c9                	xor    ecx,ecx
    134f:	c4 e1 e3 2a 64 24 70 	vcvtsi2sd xmm4,xmm3,QWORD PTR [rsp+0x70]
    1356:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
    135b:	4c 8b 04 24          	mov    r8,QWORD PTR [rsp]
    135f:	31 d2                	xor    edx,edx
    1361:	c4 e1 e3 2a 6c 24 78 	vcvtsi2sd xmm5,xmm3,QWORD PTR [rsp+0x78]
    1368:	48 89 74 24 48       	mov    QWORD PTR [rsp+0x48],rsi
    136d:	48 89 74 24 78       	mov    QWORD PTR [rsp+0x78],rsi
    1372:	4c 89 e6             	mov    rsi,r12
    1375:	48 89 7c 24 70       	mov    QWORD PTR [rsp+0x70],rdi
    137a:	48 8d 3d 5f 03 00 00 	lea    rdi,[rip+0x35f]        # 16e0 <main._omp_fn.0>
    1381:	4c 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],r8
    1388:	00 
    1389:	c5 fb 11 64 24 20    	vmovsd QWORD PTR [rsp+0x20],xmm4
    138f:	c5 fb 11 6c 24 28    	vmovsd QWORD PTR [rsp+0x28],xmm5
    1395:	48 89 9c 24 98 00 00 	mov    QWORD PTR [rsp+0x98],rbx
    139c:	00 
    139d:	48 89 ac 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rbp
    13a4:	00 
    13a5:	4c 89 ac 24 88 00 00 	mov    QWORD PTR [rsp+0x88],r13
    13ac:	00 
    13ad:	e8 fe fd ff ff       	call   11b0 <GOMP_parallel@plt>
    13b2:	4c 89 e6             	mov    rsi,r12
    13b5:	bf 01 00 00 00       	mov    edi,0x1
    13ba:	e8 61 fd ff ff       	call   1120 <clock_gettime@plt>
    13bf:	c5 c8 57 f6          	vxorps xmm6,xmm6,xmm6
    13c3:	4c 89 e6             	mov    rsi,r12
    13c6:	c5 fb 10 3d 7a 0c 00 	vmovsd xmm7,QWORD PTR [rip+0xc7a]        # 2048 <_IO_stdin_used+0x48>
    13cd:	00 
    13ce:	c4 61 cb 2a 44 24 70 	vcvtsi2sd xmm8,xmm6,QWORD PTR [rsp+0x70]
    13d5:	c4 62 c1 bd 44 24 28 	vfnmadd231sd xmm8,xmm7,QWORD PTR [rsp+0x28]
    13dc:	bf 01 00 00 00       	mov    edi,0x1
    13e1:	c4 61 cb 2a 4c 24 78 	vcvtsi2sd xmm9,xmm6,QWORD PTR [rsp+0x78]
    13e8:	c4 62 c1 ab 4c 24 20 	vfmsub213sd xmm9,xmm7,QWORD PTR [rsp+0x20]
    13ef:	c4 41 3b 58 d1       	vaddsd xmm10,xmm8,xmm9
    13f4:	c5 7b 11 54 24 20    	vmovsd QWORD PTR [rsp+0x20],xmm10
    13fa:	e8 21 fd ff ff       	call   1120 <clock_gettime@plt>
    13ff:	c4 41 20 57 db       	vxorps xmm11,xmm11,xmm11
    1404:	49 8b 7e 18          	mov    rdi,QWORD PTR [r14+0x18]
    1408:	48 8d 35 f8 0b 00 00 	lea    rsi,[rip+0xbf8]        # 2007 <_IO_stdin_used+0x7>
    140f:	c4 61 a3 2a 64 24 70 	vcvtsi2sd xmm12,xmm11,QWORD PTR [rsp+0x70]
    1416:	c4 61 a3 2a 6c 24 78 	vcvtsi2sd xmm13,xmm11,QWORD PTR [rsp+0x78]
    141d:	c5 7b 11 64 24 28    	vmovsd QWORD PTR [rsp+0x28],xmm12
    1423:	c5 7b 11 6c 24 30    	vmovsd QWORD PTR [rsp+0x30],xmm13
    1429:	e8 52 fd ff ff       	call   1180 <fopen@plt>
    142e:	4c 8b 54 24 48       	mov    r10,QWORD PTR [rsp+0x48]
    1433:	48 85 c0             	test   rax,rax
    1436:	49 89 c6             	mov    r14,rax
    1439:	74 55                	je     1490 <main+0x2d0>
    143b:	48 8b 3c 24          	mov    rdi,QWORD PTR [rsp]
    143f:	48 89 c1             	mov    rcx,rax
    1442:	ba 01 00 00 00       	mov    edx,0x1
    1447:	be 08 00 00 00       	mov    esi,0x8
    144c:	e8 3f fd ff ff       	call   1190 <fwrite@plt>
    1451:	48 8b 7c 24 08       	mov    rdi,QWORD PTR [rsp+0x8]
    1456:	4c 89 f1             	mov    rcx,r14
    1459:	ba 01 00 00 00       	mov    edx,0x1
    145e:	be 08 00 00 00       	mov    esi,0x8
    1463:	e8 28 fd ff ff       	call   1190 <fwrite@plt>
    1468:	48 8b 54 24 50       	mov    rdx,QWORD PTR [rsp+0x50]
    146d:	4c 89 f1             	mov    rcx,r14
    1470:	4c 89 ef             	mov    rdi,r13
    1473:	48 0f af 54 24 68    	imul   rdx,QWORD PTR [rsp+0x68]
    1479:	be 04 00 00 00       	mov    esi,0x4
    147e:	e8 0d fd ff ff       	call   1190 <fwrite@plt>
    1483:	4c 89 f7             	mov    rdi,r14
    1486:	e8 a5 fc ff ff       	call   1130 <fclose@plt>
    148b:	4c 8b 54 24 48       	mov    r10,QWORD PTR [rsp+0x48]
    1490:	4c 89 e6             	mov    rsi,r12
    1493:	bf 01 00 00 00       	mov    edi,0x1
    1498:	4c 89 14 24          	mov    QWORD PTR [rsp],r10
    149c:	e8 7f fc ff ff       	call   1120 <clock_gettime@plt>
    14a1:	c4 41 08 57 f6       	vxorps xmm14,xmm14,xmm14
    14a6:	4c 8b 64 24 50       	mov    r12,QWORD PTR [rsp+0x50]
    14ab:	c5 fb 10 3d 95 0b 00 	vmovsd xmm7,QWORD PTR [rip+0xb95]        # 2048 <_IO_stdin_used+0x48>
    14b2:	00 
    14b3:	c4 e1 8b 2a 5c 24 18 	vcvtsi2sd xmm3,xmm14,QWORD PTR [rsp+0x18]
    14ba:	4c 8b 1c 24          	mov    r11,QWORD PTR [rsp]
    14be:	c4 61 8b 2a 7c 24 70 	vcvtsi2sd xmm15,xmm14,QWORD PTR [rsp+0x70]
    14c5:	c5 83 58 44 24 38    	vaddsd xmm0,xmm15,QWORD PTR [rsp+0x38]
    14cb:	4d 85 e4             	test   r12,r12
    14ce:	c4 e1 8b 2a 4c 24 78 	vcvtsi2sd xmm1,xmm14,QWORD PTR [rsp+0x78]
    14d5:	c5 f3 58 54 24 40    	vaddsd xmm2,xmm1,QWORD PTR [rsp+0x40]
    14db:	c4 e1 8b 2a 74 24 10 	vcvtsi2sd xmm6,xmm14,QWORD PTR [rsp+0x10]
    14e2:	c5 4b 58 44 24 28    	vaddsd xmm8,xmm6,QWORD PTR [rsp+0x28]
    14e8:	c4 41 8b 2a dc       	vcvtsi2sd xmm11,xmm14,r12
    14ed:	c5 eb 5c e3          	vsubsd xmm4,xmm2,xmm3
    14f1:	c5 db 5c 6c 24 30    	vsubsd xmm5,xmm4,QWORD PTR [rsp+0x30]
    14f7:	c4 41 7b 5c c8       	vsubsd xmm9,xmm0,xmm8
    14fc:	c4 e2 b1 99 fd       	vfmadd132sd xmm7,xmm9,xmm5
    1501:	0f 88 9f 00 00 00    	js     15a6 <main+0x3e6>
    1507:	4d 85 db             	test   r11,r11
    150a:	c4 41 8b 2a eb       	vcvtsi2sd xmm13,xmm14,r11
    150f:	78 79                	js     158a <main+0x3ca>
    1511:	48 8b 4c 24 68       	mov    rcx,QWORD PTR [rsp+0x68]
    1516:	c4 41 23 59 fd       	vmulsd xmm15,xmm11,xmm13
    151b:	48 85 c9             	test   rcx,rcx
    151e:	78 52                	js     1572 <main+0x3b2>
    1520:	c4 e1 8b 2a c1       	vcvtsi2sd xmm0,xmm14,rcx
    1525:	c5 fb 59 0d 23 0b 00 	vmulsd xmm1,xmm0,QWORD PTR [rip+0xb23]        # 2050 <_IO_stdin_used+0x50>
    152c:	00 
    152d:	48 8d 35 dc 0a 00 00 	lea    rsi,[rip+0xadc]        # 2010 <_IO_stdin_used+0x10>
    1534:	c5 c3 10 c7          	vmovsd xmm0,xmm7,xmm7
    1538:	bf 02 00 00 00       	mov    edi,0x2
    153d:	b8 03 00 00 00       	mov    eax,0x3
    1542:	c5 83 59 d1          	vmulsd xmm2,xmm15,xmm1
    1546:	c5 fb 10 4c 24 20    	vmovsd xmm1,QWORD PTR [rsp+0x20]
    154c:	c5 eb 5e d1          	vdivsd xmm2,xmm2,xmm1
    1550:	e8 1b fc ff ff       	call   1170 <__printf_chk@plt>
    1555:	48 89 df             	mov    rdi,rbx
    1558:	e8 a3 fb ff ff       	call   1100 <free@plt>
    155d:	48 89 ef             	mov    rdi,rbp
    1560:	e8 9b fb ff ff       	call   1100 <free@plt>
    1565:	4c 89 ef             	mov    rdi,r13
    1568:	e8 93 fb ff ff       	call   1100 <free@plt>
    156d:	e9 81 fc ff ff       	jmp    11f3 <main+0x33>
    1572:	48 89 ce             	mov    rsi,rcx
    1575:	83 e1 01             	and    ecx,0x1
    1578:	48 d1 ee             	shr    rsi,1
    157b:	48 09 f1             	or     rcx,rsi
    157e:	c4 61 8b 2a f1       	vcvtsi2sd xmm14,xmm14,rcx
    1583:	c4 c1 0b 58 c6       	vaddsd xmm0,xmm14,xmm14
    1588:	eb 9b                	jmp    1525 <main+0x365>
    158a:	4c 89 da             	mov    rdx,r11
    158d:	41 83 e3 01          	and    r11d,0x1
    1591:	48 d1 ea             	shr    rdx,1
    1594:	4c 09 da             	or     rdx,r11
    1597:	c4 61 8b 2a e2       	vcvtsi2sd xmm12,xmm14,rdx
    159c:	c4 41 1b 58 ec       	vaddsd xmm13,xmm12,xmm12
    15a1:	e9 6b ff ff ff       	jmp    1511 <main+0x351>
    15a6:	4c 89 e0             	mov    rax,r12
    15a9:	41 83 e4 01          	and    r12d,0x1
    15ad:	48 d1 e8             	shr    rax,1
    15b0:	49 09 c4             	or     r12,rax
    15b3:	c4 41 8b 2a d4       	vcvtsi2sd xmm10,xmm14,r12
    15b8:	c4 41 2b 58 da       	vaddsd xmm11,xmm10,xmm10
    15bd:	e9 45 ff ff ff       	jmp    1507 <main+0x347>
    15c2:	e8 89 fb ff ff       	call   1150 <__stack_chk_fail@plt>
    15c7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
    15ce:	00 00 

00000000000015d0 <set_fast_math>:
    15d0:	f3 0f 1e fa          	endbr64
    15d4:	55                   	push   rbp
    15d5:	48 89 e5             	mov    rbp,rsp
    15d8:	0f ae 5d fc          	stmxcsr DWORD PTR [rbp-0x4]
    15dc:	81 4d fc 40 80 00 00 	or     DWORD PTR [rbp-0x4],0x8040
    15e3:	0f ae 55 fc          	ldmxcsr DWORD PTR [rbp-0x4]
    15e7:	5d                   	pop    rbp
    15e8:	c3                   	ret
    15e9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

00000000000015f0 <_start>:
    15f0:	f3 0f 1e fa          	endbr64
    15f4:	31 ed                	xor    ebp,ebp
    15f6:	49 89 d1             	mov    r9,rdx
    15f9:	5e                   	pop    rsi
    15fa:	48 89 e2             	mov    rdx,rsp
    15fd:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
    1601:	50                   	push   rax
    1602:	54                   	push   rsp
    1603:	45 31 c0             	xor    r8d,r8d
    1606:	31 c9                	xor    ecx,ecx
    1608:	48 8d 3d b1 fb ff ff 	lea    rdi,[rip+0xfffffffffffffbb1]        # 11c0 <main>
    160f:	ff 15 c3 29 00 00    	call   QWORD PTR [rip+0x29c3]        # 3fd8 <__libc_start_main@GLIBC_2.34>
    1615:	f4                   	hlt
    1616:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    161d:	00 00 00 

0000000000001620 <deregister_tm_clones>:
    1620:	48 8d 3d e9 29 00 00 	lea    rdi,[rip+0x29e9]        # 4010 <__TMC_END__>
    1627:	48 8d 05 e2 29 00 00 	lea    rax,[rip+0x29e2]        # 4010 <__TMC_END__>
    162e:	48 39 f8             	cmp    rax,rdi
    1631:	74 15                	je     1648 <deregister_tm_clones+0x28>
    1633:	48 8b 05 a6 29 00 00 	mov    rax,QWORD PTR [rip+0x29a6]        # 3fe0 <_ITM_deregisterTMCloneTable@Base>
    163a:	48 85 c0             	test   rax,rax
    163d:	74 09                	je     1648 <deregister_tm_clones+0x28>
    163f:	ff e0                	jmp    rax
    1641:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    1648:	c3                   	ret
    1649:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001650 <register_tm_clones>:
    1650:	48 8d 3d b9 29 00 00 	lea    rdi,[rip+0x29b9]        # 4010 <__TMC_END__>
    1657:	48 8d 35 b2 29 00 00 	lea    rsi,[rip+0x29b2]        # 4010 <__TMC_END__>
    165e:	48 29 fe             	sub    rsi,rdi
    1661:	48 89 f0             	mov    rax,rsi
    1664:	48 c1 ee 3f          	shr    rsi,0x3f
    1668:	48 c1 f8 03          	sar    rax,0x3
    166c:	48 01 c6             	add    rsi,rax
    166f:	48 d1 fe             	sar    rsi,1
    1672:	74 14                	je     1688 <register_tm_clones+0x38>
    1674:	48 8b 05 75 29 00 00 	mov    rax,QWORD PTR [rip+0x2975]        # 3ff0 <_ITM_registerTMCloneTable@Base>
    167b:	48 85 c0             	test   rax,rax
    167e:	74 08                	je     1688 <register_tm_clones+0x38>
    1680:	ff e0                	jmp    rax
    1682:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1688:	c3                   	ret
    1689:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001690 <__do_global_dtors_aux>:
    1690:	f3 0f 1e fa          	endbr64
    1694:	80 3d 75 29 00 00 00 	cmp    BYTE PTR [rip+0x2975],0x0        # 4010 <__TMC_END__>
    169b:	75 2b                	jne    16c8 <__do_global_dtors_aux+0x38>
    169d:	55                   	push   rbp
    169e:	48 83 3d 52 29 00 00 	cmp    QWORD PTR [rip+0x2952],0x0        # 3ff8 <__cxa_finalize@GLIBC_2.2.5>
    16a5:	00 
    16a6:	48 89 e5             	mov    rbp,rsp
    16a9:	74 0c                	je     16b7 <__do_global_dtors_aux+0x27>
    16ab:	48 8b 3d 56 29 00 00 	mov    rdi,QWORD PTR [rip+0x2956]        # 4008 <__dso_handle>
    16b2:	e8 39 fa ff ff       	call   10f0 <__cxa_finalize@plt>
    16b7:	e8 64 ff ff ff       	call   1620 <deregister_tm_clones>
    16bc:	c6 05 4d 29 00 00 01 	mov    BYTE PTR [rip+0x294d],0x1        # 4010 <__TMC_END__>
    16c3:	5d                   	pop    rbp
    16c4:	c3                   	ret
    16c5:	0f 1f 00             	nop    DWORD PTR [rax]
    16c8:	c3                   	ret
    16c9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

00000000000016d0 <frame_dummy>:
    16d0:	f3 0f 1e fa          	endbr64
    16d4:	e9 77 ff ff ff       	jmp    1650 <register_tm_clones>
    16d9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

00000000000016e0 <main._omp_fn.0>:
    16e0:	f3 0f 1e fa          	endbr64
    16e4:	55                   	push   rbp
    16e5:	48 89 e5             	mov    rbp,rsp
    16e8:	41 57                	push   r15
    16ea:	41 56                	push   r14
    16ec:	41 55                	push   r13
    16ee:	41 54                	push   r12
    16f0:	53                   	push   rbx
    16f1:	48 83 e4 e0          	and    rsp,0xffffffffffffffe0
    16f5:	48 83 ec 40          	sub    rsp,0x40
    16f9:	48 8b 47 10          	mov    rax,QWORD PTR [rdi+0x10]
    16fd:	48 8b 18             	mov    rbx,QWORD PTR [rax]
    1700:	48 85 db             	test   rbx,rbx
    1703:	0f 84 83 03 00 00    	je     1a8c <main._omp_fn.0+0x3ac>
    1709:	49 89 fd             	mov    r13,rdi
    170c:	e8 4f fa ff ff       	call   1160 <omp_get_num_threads@plt>
    1711:	41 89 c4             	mov    r12d,eax
    1714:	e8 27 fa ff ff       	call   1140 <omp_get_thread_num@plt>
    1719:	31 d2                	xor    edx,edx
    171b:	49 63 f4             	movsxd rsi,r12d
    171e:	48 63 c8             	movsxd rcx,eax
    1721:	48 89 d8             	mov    rax,rbx
    1724:	48 f7 f6             	div    rsi
    1727:	48 39 d1             	cmp    rcx,rdx
    172a:	0f 82 97 03 00 00    	jb     1ac7 <main._omp_fn.0+0x3e7>
    1730:	48 0f af c8          	imul   rcx,rax
    1734:	4c 8d 14 11          	lea    r10,[rcx+rdx*1]
    1738:	4c 01 d0             	add    rax,r10
    173b:	49 39 c2             	cmp    r10,rax
    173e:	48 89 44 24 18       	mov    QWORD PTR [rsp+0x18],rax
    1743:	0f 83 43 03 00 00    	jae    1a8c <main._omp_fn.0+0x3ac>
    1749:	4d 8b 4d 08          	mov    r9,QWORD PTR [r13+0x8]
    174d:	49 8b 7d 00          	mov    rdi,QWORD PTR [r13+0x0]
    1751:	4d 85 c9             	test   r9,r9
    1754:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
    1757:	0f 84 2f 03 00 00    	je     1a8c <main._omp_fn.0+0x3ac>
    175d:	48 85 db             	test   rbx,rbx
    1760:	0f 84 26 03 00 00    	je     1a8c <main._omp_fn.0+0x3ac>
    1766:	49 8d 7a 01          	lea    rdi,[r10+0x1]
    176a:	49 89 dc             	mov    r12,rbx
    176d:	4d 8b 7d 28          	mov    r15,QWORD PTR [r13+0x28]
    1771:	4d 8b 45 20          	mov    r8,QWORD PTR [r13+0x20]
    1775:	4d 8b 5d 18          	mov    r11,QWORD PTR [r13+0x18]
    1779:	4c 89 ca             	mov    rdx,r9
    177c:	4c 8d 6b ff          	lea    r13,[rbx-0x1]
    1780:	49 83 e4 f8          	and    r12,0xfffffffffffffff8
    1784:	49 0f af d2          	imul   rdx,r10
    1788:	4e 8d 34 8d 00 00 00 	lea    r14,[r9*4+0x0]
    178f:	00 
    1790:	4c 89 6c 24 38       	mov    QWORD PTR [rsp+0x38],r13
    1795:	49 89 dd             	mov    r13,rbx
    1798:	4c 89 74 24 10       	mov    QWORD PTR [rsp+0x10],r14
    179d:	4c 0f af f7          	imul   r14,rdi
    17a1:	49 c1 ed 03          	shr    r13,0x3
    17a5:	4c 0f af d3          	imul   r10,rbx
    17a9:	4c 89 64 24 30       	mov    QWORD PTR [rsp+0x30],r12
    17ae:	49 c1 e5 05          	shl    r13,0x5
    17b2:	4c 89 0c 24          	mov    QWORD PTR [rsp],r9
    17b6:	4c 89 7c 24 08       	mov    QWORD PTR [rsp+0x8],r15
    17bb:	4d 01 fe             	add    r14,r15
    17be:	49 89 df             	mov    r15,rbx
    17c1:	41 83 e7 07          	and    r15d,0x7
    17c5:	0f 1f 00             	nop    DWORD PTR [rax]
    17c8:	48 8b 74 24 08       	mov    rsi,QWORD PTR [rsp+0x8]
    17cd:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
    17d2:	4b 8d 04 93          	lea    rax,[r11+r10*4]
    17d6:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
    17db:	4c 8d 0c 96          	lea    r9,[rsi+rdx*4]
    17df:	31 f6                	xor    esi,esi
    17e1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    17e8:	48 83 7c 24 38 06    	cmp    QWORD PTR [rsp+0x38],0x6
    17ee:	c4 c1 7a 10 09       	vmovss xmm1,DWORD PTR [r9]
    17f3:	0f 86 c7 02 00 00    	jbe    1ac0 <main._omp_fn.0+0x3e0>
    17f9:	49 8d 4d e0          	lea    rcx,[r13-0x20]
    17fd:	49 8d 3c b0          	lea    rdi,[r8+rsi*4]
    1801:	c4 e2 7d 18 c1       	vbroadcastss ymm0,xmm1
    1806:	31 d2                	xor    edx,edx
    1808:	48 c1 e9 05          	shr    rcx,0x5
    180c:	48 83 c1 01          	add    rcx,0x1
    1810:	83 e1 07             	and    ecx,0x7
    1813:	0f 84 bb 00 00 00    	je     18d4 <main._omp_fn.0+0x1f4>
    1819:	48 83 f9 01          	cmp    rcx,0x1
    181d:	0f 84 94 00 00 00    	je     18b7 <main._omp_fn.0+0x1d7>
    1823:	48 83 f9 02          	cmp    rcx,0x2
    1827:	74 7a                	je     18a3 <main._omp_fn.0+0x1c3>
    1829:	48 83 f9 03          	cmp    rcx,0x3
    182d:	74 60                	je     188f <main._omp_fn.0+0x1af>
    182f:	48 83 f9 04          	cmp    rcx,0x4
    1833:	74 46                	je     187b <main._omp_fn.0+0x19b>
    1835:	48 83 f9 05          	cmp    rcx,0x5
    1839:	74 2c                	je     1867 <main._omp_fn.0+0x187>
    183b:	48 83 f9 06          	cmp    rcx,0x6
    183f:	74 12                	je     1853 <main._omp_fn.0+0x173>
    1841:	c5 fc 10 17          	vmovups ymm2,YMMWORD PTR [rdi]
    1845:	c4 e2 7d a8 10       	vfmadd213ps ymm2,ymm0,YMMWORD PTR [rax]
    184a:	ba 20 00 00 00       	mov    edx,0x20
    184f:	c5 fc 11 10          	vmovups YMMWORD PTR [rax],ymm2
    1853:	c5 fc 10 1c 17       	vmovups ymm3,YMMWORD PTR [rdi+rdx*1]
    1858:	c4 e2 7d a8 1c 10    	vfmadd213ps ymm3,ymm0,YMMWORD PTR [rax+rdx*1]
    185e:	c5 fc 11 1c 10       	vmovups YMMWORD PTR [rax+rdx*1],ymm3
    1863:	48 83 c2 20          	add    rdx,0x20
    1867:	c5 fc 10 24 17       	vmovups ymm4,YMMWORD PTR [rdi+rdx*1]
    186c:	c4 e2 7d a8 24 10    	vfmadd213ps ymm4,ymm0,YMMWORD PTR [rax+rdx*1]
    1872:	c5 fc 11 24 10       	vmovups YMMWORD PTR [rax+rdx*1],ymm4
    1877:	48 83 c2 20          	add    rdx,0x20
    187b:	c5 fc 10 2c 17       	vmovups ymm5,YMMWORD PTR [rdi+rdx*1]
    1880:	c4 e2 7d a8 2c 10    	vfmadd213ps ymm5,ymm0,YMMWORD PTR [rax+rdx*1]
    1886:	c5 fc 11 2c 10       	vmovups YMMWORD PTR [rax+rdx*1],ymm5
    188b:	48 83 c2 20          	add    rdx,0x20
    188f:	c5 fc 10 34 17       	vmovups ymm6,YMMWORD PTR [rdi+rdx*1]
    1894:	c4 e2 7d a8 34 10    	vfmadd213ps ymm6,ymm0,YMMWORD PTR [rax+rdx*1]
    189a:	c5 fc 11 34 10       	vmovups YMMWORD PTR [rax+rdx*1],ymm6
    189f:	48 83 c2 20          	add    rdx,0x20
    18a3:	c5 fc 10 3c 17       	vmovups ymm7,YMMWORD PTR [rdi+rdx*1]
    18a8:	c4 e2 7d a8 3c 10    	vfmadd213ps ymm7,ymm0,YMMWORD PTR [rax+rdx*1]
    18ae:	c5 fc 11 3c 10       	vmovups YMMWORD PTR [rax+rdx*1],ymm7
    18b3:	48 83 c2 20          	add    rdx,0x20
    18b7:	c5 7c 10 04 17       	vmovups ymm8,YMMWORD PTR [rdi+rdx*1]
    18bc:	c4 62 7d a8 04 10    	vfmadd213ps ymm8,ymm0,YMMWORD PTR [rax+rdx*1]
    18c2:	c5 7c 11 04 10       	vmovups YMMWORD PTR [rax+rdx*1],ymm8
    18c7:	48 83 c2 20          	add    rdx,0x20
    18cb:	4c 39 ea             	cmp    rdx,r13
    18ce:	0f 84 c9 00 00 00    	je     199d <main._omp_fn.0+0x2bd>
    18d4:	c5 7c 10 0c 17       	vmovups ymm9,YMMWORD PTR [rdi+rdx*1]
    18d9:	c4 62 7d a8 0c 10    	vfmadd213ps ymm9,ymm0,YMMWORD PTR [rax+rdx*1]
    18df:	c5 7c 11 0c 10       	vmovups YMMWORD PTR [rax+rdx*1],ymm9
    18e4:	c5 7c 10 54 17 20    	vmovups ymm10,YMMWORD PTR [rdi+rdx*1+0x20]
    18ea:	c4 62 7d a8 54 10 20 	vfmadd213ps ymm10,ymm0,YMMWORD PTR [rax+rdx*1+0x20]
    18f1:	c5 7c 11 54 10 20    	vmovups YMMWORD PTR [rax+rdx*1+0x20],ymm10
    18f7:	c5 7c 10 5c 17 40    	vmovups ymm11,YMMWORD PTR [rdi+rdx*1+0x40]
    18fd:	c4 62 7d a8 5c 10 40 	vfmadd213ps ymm11,ymm0,YMMWORD PTR [rax+rdx*1+0x40]
    1904:	c5 7c 11 5c 10 40    	vmovups YMMWORD PTR [rax+rdx*1+0x40],ymm11
    190a:	c5 7c 10 64 17 60    	vmovups ymm12,YMMWORD PTR [rdi+rdx*1+0x60]
    1910:	c4 62 7d a8 64 10 60 	vfmadd213ps ymm12,ymm0,YMMWORD PTR [rax+rdx*1+0x60]
    1917:	c5 7c 11 64 10 60    	vmovups YMMWORD PTR [rax+rdx*1+0x60],ymm12
    191d:	c5 7c 10 ac 17 80 00 	vmovups ymm13,YMMWORD PTR [rdi+rdx*1+0x80]
    1924:	00 00 
    1926:	c4 62 7d a8 ac 10 80 	vfmadd213ps ymm13,ymm0,YMMWORD PTR [rax+rdx*1+0x80]
    192d:	00 00 00 
    1930:	c5 7c 11 ac 10 80 00 	vmovups YMMWORD PTR [rax+rdx*1+0x80],ymm13
    1937:	00 00 
    1939:	c5 7c 10 b4 17 a0 00 	vmovups ymm14,YMMWORD PTR [rdi+rdx*1+0xa0]
    1940:	00 00 
    1942:	c4 62 7d a8 b4 10 a0 	vfmadd213ps ymm14,ymm0,YMMWORD PTR [rax+rdx*1+0xa0]
    1949:	00 00 00 
    194c:	c5 7c 11 b4 10 a0 00 	vmovups YMMWORD PTR [rax+rdx*1+0xa0],ymm14
    1953:	00 00 
    1955:	c5 7c 10 bc 17 c0 00 	vmovups ymm15,YMMWORD PTR [rdi+rdx*1+0xc0]
    195c:	00 00 
    195e:	c4 62 7d a8 bc 10 c0 	vfmadd213ps ymm15,ymm0,YMMWORD PTR [rax+rdx*1+0xc0]
    1965:	00 00 00 
    1968:	c5 7c 11 bc 10 c0 00 	vmovups YMMWORD PTR [rax+rdx*1+0xc0],ymm15
    196f:	00 00 
    1971:	c5 fc 10 94 17 e0 00 	vmovups ymm2,YMMWORD PTR [rdi+rdx*1+0xe0]
    1978:	00 00 
    197a:	c4 e2 7d a8 94 10 e0 	vfmadd213ps ymm2,ymm0,YMMWORD PTR [rax+rdx*1+0xe0]
    1981:	00 00 00 
    1984:	c5 fc 11 94 10 e0 00 	vmovups YMMWORD PTR [rax+rdx*1+0xe0],ymm2
    198b:	00 00 
    198d:	48 81 c2 00 01 00 00 	add    rdx,0x100
    1994:	4c 39 ea             	cmp    rdx,r13
    1997:	0f 85 37 ff ff ff    	jne    18d4 <main._omp_fn.0+0x1f4>
    199d:	4d 85 ff             	test   r15,r15
    19a0:	0f 84 fa 00 00 00    	je     1aa0 <main._omp_fn.0+0x3c0>
    19a6:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
    19ab:	48 89 d9             	mov    rcx,rbx
    19ae:	48 29 d1             	sub    rcx,rdx
    19b1:	4c 8d 61 ff          	lea    r12,[rcx-0x1]
    19b5:	49 83 fc 02          	cmp    r12,0x2
    19b9:	76 2b                	jbe    19e6 <main._omp_fn.0+0x306>
    19bb:	4a 8d 3c 12          	lea    rdi,[rdx+r10*1]
    19bf:	4c 8d 24 16          	lea    r12,[rsi+rdx*1]
    19c3:	c5 f0 c6 c1 00       	vshufps xmm0,xmm1,xmm1,0x0
    19c8:	f6 c1 03             	test   cl,0x3
    19cb:	49 8d 3c bb          	lea    rdi,[r11+rdi*4]
    19cf:	c5 f8 10 1f          	vmovups xmm3,XMMWORD PTR [rdi]
    19d3:	c4 82 61 98 04 a0    	vfmadd132ps xmm0,xmm3,XMMWORD PTR [r8+r12*4]
    19d9:	c5 f8 11 07          	vmovups XMMWORD PTR [rdi],xmm0
    19dd:	74 6e                	je     1a4d <main._omp_fn.0+0x36d>
    19df:	48 83 e1 fc          	and    rcx,0xfffffffffffffffc
    19e3:	48 01 ca             	add    rdx,rcx
    19e6:	4a 8d 0c 12          	lea    rcx,[rdx+r10*1]
    19ea:	48 8d 3c 16          	lea    rdi,[rsi+rdx*1]
    19ee:	4d 8d 24 8b          	lea    r12,[r11+rcx*4]
    19f2:	c4 c1 7a 10 24 b8    	vmovss xmm4,DWORD PTR [r8+rdi*4]
    19f8:	48 8d 4a 01          	lea    rcx,[rdx+0x1]
    19fc:	c4 c2 71 a9 24 24    	vfmadd213ss xmm4,xmm1,DWORD PTR [r12]
    1a02:	48 39 d9             	cmp    rcx,rbx
    1a05:	c4 c1 7a 11 24 24    	vmovss DWORD PTR [r12],xmm4
    1a0b:	73 40                	jae    1a4d <main._omp_fn.0+0x36d>
    1a0d:	4e 8d 24 11          	lea    r12,[rcx+r10*1]
    1a11:	48 01 f1             	add    rcx,rsi
    1a14:	48 83 c2 02          	add    rdx,0x2
    1a18:	4b 8d 3c a3          	lea    rdi,[r11+r12*4]
    1a1c:	c4 c1 7a 10 2c 88    	vmovss xmm5,DWORD PTR [r8+rcx*4]
    1a22:	48 39 da             	cmp    rdx,rbx
    1a25:	c4 e2 71 a9 2f       	vfmadd213ss xmm5,xmm1,DWORD PTR [rdi]
    1a2a:	c5 fa 11 2f          	vmovss DWORD PTR [rdi],xmm5
    1a2e:	73 1d                	jae    1a4d <main._omp_fn.0+0x36d>
    1a30:	4a 8d 0c 12          	lea    rcx,[rdx+r10*1]
    1a34:	48 01 f2             	add    rdx,rsi
    1a37:	4d 8d 24 8b          	lea    r12,[r11+rcx*4]
    1a3b:	c4 c1 7a 10 34 24    	vmovss xmm6,DWORD PTR [r12]
    1a41:	c4 c2 49 99 0c 90    	vfmadd132ss xmm1,xmm6,DWORD PTR [r8+rdx*4]
    1a47:	c4 c1 7a 11 0c 24    	vmovss DWORD PTR [r12],xmm1
    1a4d:	49 83 c1 04          	add    r9,0x4
    1a51:	48 01 de             	add    rsi,rbx
    1a54:	4d 39 f1             	cmp    r9,r14
    1a57:	0f 85 8b fd ff ff    	jne    17e8 <main._omp_fn.0+0x108>
    1a5d:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
    1a62:	48 8b 4c 24 10       	mov    rcx,QWORD PTR [rsp+0x10]
    1a67:	49 01 da             	add    r10,rbx
    1a6a:	4c 8b 24 24          	mov    r12,QWORD PTR [rsp]
    1a6e:	48 8b 7c 24 20       	mov    rdi,QWORD PTR [rsp+0x20]
    1a73:	49 01 ce             	add    r14,rcx
    1a76:	4c 01 e2             	add    rdx,r12
    1a79:	48 39 7c 24 18       	cmp    QWORD PTR [rsp+0x18],rdi
    1a7e:	74 09                	je     1a89 <main._omp_fn.0+0x3a9>
    1a80:	48 83 c7 01          	add    rdi,0x1
    1a84:	e9 3f fd ff ff       	jmp    17c8 <main._omp_fn.0+0xe8>
    1a89:	c5 f8 77             	vzeroupper
    1a8c:	48 8d 65 d8          	lea    rsp,[rbp-0x28]
    1a90:	5b                   	pop    rbx
    1a91:	41 5c                	pop    r12
    1a93:	41 5d                	pop    r13
    1a95:	41 5e                	pop    r14
    1a97:	41 5f                	pop    r15
    1a99:	5d                   	pop    rbp
    1a9a:	c3                   	ret
    1a9b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
    1aa0:	49 83 c1 04          	add    r9,0x4
    1aa4:	48 01 de             	add    rsi,rbx
    1aa7:	4d 39 ce             	cmp    r14,r9
    1aaa:	74 b1                	je     1a5d <main._omp_fn.0+0x37d>
    1aac:	c4 c1 7a 10 09       	vmovss xmm1,DWORD PTR [r9]
    1ab1:	e9 43 fd ff ff       	jmp    17f9 <main._omp_fn.0+0x119>
    1ab6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1abd:	00 00 00 
    1ac0:	31 d2                	xor    edx,edx
    1ac2:	e9 e4 fe ff ff       	jmp    19ab <main._omp_fn.0+0x2cb>
    1ac7:	48 83 c0 01          	add    rax,0x1
    1acb:	31 d2                	xor    edx,edx
    1acd:	e9 5e fc ff ff       	jmp    1730 <main._omp_fn.0+0x50>
    1ad2:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1ad9:	00 00 00 00 
    1add:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000001ae0 <carregar_matriz>:
    1ae0:	41 55                	push   r13
    1ae2:	41 54                	push   r12
    1ae4:	49 89 d4             	mov    r12,rdx
    1ae7:	55                   	push   rbp
    1ae8:	48 89 f5             	mov    rbp,rsi
    1aeb:	48 8d 35 12 05 00 00 	lea    rsi,[rip+0x512]        # 2004 <_IO_stdin_used+0x4>
    1af2:	53                   	push   rbx
    1af3:	48 83 ec 18          	sub    rsp,0x18
    1af7:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1afe:	00 00 
    1b00:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
    1b05:	31 c0                	xor    eax,eax
    1b07:	e8 74 f6 ff ff       	call   1180 <fopen@plt>
    1b0c:	48 85 c0             	test   rax,rax
    1b0f:	0f 84 9f 00 00 00    	je     1bb4 <carregar_matriz+0xd4>
    1b15:	48 89 c1             	mov    rcx,rax
    1b18:	ba 01 00 00 00       	mov    edx,0x1
    1b1d:	be 08 00 00 00       	mov    esi,0x8
    1b22:	48 89 ef             	mov    rdi,rbp
    1b25:	48 89 c3             	mov    rbx,rax
    1b28:	e8 e3 f5 ff ff       	call   1110 <fread@plt>
    1b2d:	48 83 f8 01          	cmp    rax,0x1
    1b31:	75 79                	jne    1bac <carregar_matriz+0xcc>
    1b33:	48 89 d9             	mov    rcx,rbx
    1b36:	ba 01 00 00 00       	mov    edx,0x1
    1b3b:	be 08 00 00 00       	mov    esi,0x8
    1b40:	4c 89 e7             	mov    rdi,r12
    1b43:	e8 c8 f5 ff ff       	call   1110 <fread@plt>
    1b48:	48 83 f8 01          	cmp    rax,0x1
    1b4c:	75 5e                	jne    1bac <carregar_matriz+0xcc>
    1b4e:	48 8b 55 00          	mov    rdx,QWORD PTR [rbp+0x0]
    1b52:	49 0f af 14 24       	imul   rdx,QWORD PTR [r12]
    1b57:	31 c0                	xor    eax,eax
    1b59:	48 89 e7             	mov    rdi,rsp
    1b5c:	be 40 00 00 00       	mov    esi,0x40
    1b61:	48 89 04 24          	mov    QWORD PTR [rsp],rax
    1b65:	48 c1 e2 02          	shl    rdx,0x2
    1b69:	e8 32 f6 ff ff       	call   11a0 <posix_memalign@plt>
    1b6e:	85 c0                	test   eax,eax
    1b70:	75 3a                	jne    1bac <carregar_matriz+0xcc>
    1b72:	4c 8b 2c 24          	mov    r13,QWORD PTR [rsp]
    1b76:	4d 85 ed             	test   r13,r13
    1b79:	74 31                	je     1bac <carregar_matriz+0xcc>
    1b7b:	48 8b 55 00          	mov    rdx,QWORD PTR [rbp+0x0]
    1b7f:	49 0f af 14 24       	imul   rdx,QWORD PTR [r12]
    1b84:	48 89 d9             	mov    rcx,rbx
    1b87:	4c 89 ef             	mov    rdi,r13
    1b8a:	be 04 00 00 00       	mov    esi,0x4
    1b8f:	e8 7c f5 ff ff       	call   1110 <fread@plt>
    1b94:	48 8b 4d 00          	mov    rcx,QWORD PTR [rbp+0x0]
    1b98:	49 0f af 0c 24       	imul   rcx,QWORD PTR [r12]
    1b9d:	48 39 c1             	cmp    rcx,rax
    1ba0:	75 33                	jne    1bd5 <carregar_matriz+0xf5>
    1ba2:	48 89 df             	mov    rdi,rbx
    1ba5:	e8 86 f5 ff ff       	call   1130 <fclose@plt>
    1baa:	eb 0b                	jmp    1bb7 <carregar_matriz+0xd7>
    1bac:	48 89 df             	mov    rdi,rbx
    1baf:	e8 7c f5 ff ff       	call   1130 <fclose@plt>
    1bb4:	45 31 ed             	xor    r13d,r13d
    1bb7:	48 8b 44 24 08       	mov    rax,QWORD PTR [rsp+0x8]
    1bbc:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    1bc3:	00 00 
    1bc5:	75 20                	jne    1be7 <carregar_matriz+0x107>
    1bc7:	48 83 c4 18          	add    rsp,0x18
    1bcb:	4c 89 e8             	mov    rax,r13
    1bce:	5b                   	pop    rbx
    1bcf:	5d                   	pop    rbp
    1bd0:	41 5c                	pop    r12
    1bd2:	41 5d                	pop    r13
    1bd4:	c3                   	ret
    1bd5:	4c 89 ef             	mov    rdi,r13
    1bd8:	e8 23 f5 ff ff       	call   1100 <free@plt>
    1bdd:	48 89 df             	mov    rdi,rbx
    1be0:	e8 4b f5 ff ff       	call   1130 <fclose@plt>
    1be5:	eb cd                	jmp    1bb4 <carregar_matriz+0xd4>
    1be7:	e8 64 f5 ff ff       	call   1150 <__stack_chk_fail@plt>

Desmontagem da seção .fini:

0000000000001bec <_fini>:
    1bec:	f3 0f 1e fa          	endbr64
    1bf0:	48 83 ec 08          	sub    rsp,0x8
    1bf4:	48 83 c4 08          	add    rsp,0x8
    1bf8:	c3                   	ret
