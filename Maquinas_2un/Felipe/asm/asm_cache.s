
matmul_cache.exe:     file format pei-x86-64


Disassembly of section .text:

0000000140001000 <__mingw_invalidParameterHandler>:
   140001000:	c3                   	ret
   140001001:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001005:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000100c:	00 00 00 00 

0000000140001010 <cpp_unhandled_exception_filter>:
   140001010:	31 d2                	xor    edx,edx
   140001012:	48 8b 09             	mov    rcx,QWORD PTR [rcx]
   140001015:	8b 01                	mov    eax,DWORD PTR [rcx]
   140001017:	25 ff ff ff 20       	and    eax,0x20ffffff
   14000101c:	3d 43 43 47 20       	cmp    eax,0x20474343
   140001021:	75 09                	jne    14000102c <cpp_unhandled_exception_filter+0x1c>
   140001023:	8b 51 04             	mov    edx,DWORD PTR [rcx+0x4]
   140001026:	83 e2 01             	and    edx,0x1
   140001029:	83 ea 01             	sub    edx,0x1
   14000102c:	89 d0                	mov    eax,edx
   14000102e:	c3                   	ret
   14000102f:	90                   	nop

0000000140001030 <safe_flush>:
   140001030:	31 c9                	xor    ecx,ecx
   140001032:	e9 61 6b 00 00       	jmp    140007b98 <fflush>
   140001037:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000103e:	00 00 

0000000140001040 <__mingw_SEH_signal_dispatcher>:
   140001040:	48 83 ec 48          	sub    rsp,0x48
   140001044:	44 8b 49 04          	mov    r9d,DWORD PTR [rcx+0x4]
   140001048:	49 89 ca             	mov    r10,rcx
   14000104b:	41 83 e1 02          	and    r9d,0x2
   14000104f:	74 0f                	je     140001060 <__mingw_SEH_signal_dispatcher+0x20>
   140001051:	41 b9 01 00 00 00    	mov    r9d,0x1
   140001057:	44 89 c8             	mov    eax,r9d
   14000105a:	48 83 c4 48          	add    rsp,0x48
   14000105e:	c3                   	ret
   14000105f:	90                   	nop
   140001060:	48 89 4c 24 30       	mov    QWORD PTR [rsp+0x30],rcx
   140001065:	8b 09                	mov    ecx,DWORD PTR [rcx]
   140001067:	48 8d 54 24 30       	lea    rdx,[rsp+0x30]
   14000106c:	44 89 4c 24 2c       	mov    DWORD PTR [rsp+0x2c],r9d
   140001071:	4c 89 44 24 38       	mov    QWORD PTR [rsp+0x38],r8
   140001076:	4c 89 54 24 50       	mov    QWORD PTR [rsp+0x50],r10
   14000107b:	e8 90 6b 00 00       	call   140007c10 <_XcptFilter>
   140001080:	44 8b 4c 24 2c       	mov    r9d,DWORD PTR [rsp+0x2c]
   140001085:	83 f8 ff             	cmp    eax,0xffffffff
   140001088:	74 cd                	je     140001057 <__mingw_SEH_signal_dispatcher+0x17>
   14000108a:	85 c0                	test   eax,eax
   14000108c:	4c 8b 54 24 50       	mov    r10,QWORD PTR [rsp+0x50]
   140001091:	74 be                	je     140001051 <__mingw_SEH_signal_dispatcher+0x11>
   140001093:	41 8b 0a             	mov    ecx,DWORD PTR [r10]
   140001096:	e8 65 6b 00 00       	call   140007c00 <_exit>
   14000109b:	90                   	nop
   14000109c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

00000001400010a0 <__tmainCRTStartup>:
   1400010a0:	41 57                	push   r15
   1400010a2:	41 56                	push   r14
   1400010a4:	41 55                	push   r13
   1400010a6:	41 54                	push   r12
   1400010a8:	55                   	push   rbp
   1400010a9:	57                   	push   rdi
   1400010aa:	56                   	push   rsi
   1400010ab:	53                   	push   rbx
   1400010ac:	48 83 ec 58          	sub    rsp,0x58
   1400010b0:	65 48 8b 04 25 30 00 	mov    rax,QWORD PTR gs:0x30
   1400010b7:	00 00 
   1400010b9:	48 8b 70 08          	mov    rsi,QWORD PTR [rax+0x8]
   1400010bd:	48 8b 1d 5c 96 00 00 	mov    rbx,QWORD PTR [rip+0x965c]        # 14000a720 <.refptr.__native_startup_lock>
   1400010c4:	48 8b 3d 8d d2 00 00 	mov    rdi,QWORD PTR [rip+0xd28d]        # 14000e358 <__imp_Sleep>
   1400010cb:	eb 13                	jmp    1400010e0 <__tmainCRTStartup+0x40>
   1400010cd:	0f 1f 00             	nop    DWORD PTR [rax]
   1400010d0:	48 39 c6             	cmp    rsi,rax
   1400010d3:	0f 84 a7 00 00 00    	je     140001180 <__tmainCRTStartup+0xe0>
   1400010d9:	b9 e8 03 00 00       	mov    ecx,0x3e8
   1400010de:	ff d7                	call   rdi
   1400010e0:	31 c0                	xor    eax,eax
   1400010e2:	f0 48 0f b1 33       	lock cmpxchg QWORD PTR [rbx],rsi
   1400010e7:	75 e7                	jne    1400010d0 <__tmainCRTStartup+0x30>
   1400010e9:	45 31 f6             	xor    r14d,r14d
   1400010ec:	4c 8b 25 3d 96 00 00 	mov    r12,QWORD PTR [rip+0x963d]        # 14000a730 <.refptr.__native_startup_state>
   1400010f3:	41 83 3c 24 01       	cmp    DWORD PTR [r12],0x1
   1400010f8:	0f 84 51 03 00 00    	je     14000144f <__tmainCRTStartup+0x3af>
   1400010fe:	45 8b 1c 24          	mov    r11d,DWORD PTR [r12]
   140001102:	45 85 db             	test   r11d,r11d
   140001105:	0f 84 a5 00 00 00    	je     1400011b0 <__tmainCRTStartup+0x110>
   14000110b:	c7 05 eb be 00 00 01 	mov    DWORD PTR [rip+0xbeeb],0x1        # 14000d000 <__bss_start__>
   140001112:	00 00 00 
   140001115:	45 85 f6             	test   r14d,r14d
   140001118:	0f 84 82 00 00 00    	je     1400011a0 <__tmainCRTStartup+0x100>
   14000111e:	48 8b 05 ab c9 00 00 	mov    rax,QWORD PTR [rip+0xc9ab]        # 14000dad0 <__dyn_tls_init_callback>
   140001125:	48 85 c0             	test   rax,rax
   140001128:	74 0c                	je     140001136 <__tmainCRTStartup+0x96>
   14000112a:	45 31 c0             	xor    r8d,r8d
   14000112d:	ba 02 00 00 00       	mov    edx,0x2
   140001132:	31 c9                	xor    ecx,ecx
   140001134:	ff d0                	call   rax
   140001136:	e8 65 69 00 00       	call   140007aa0 <__p___initenv>
   14000113b:	4c 8b 05 c6 be 00 00 	mov    r8,QWORD PTR [rip+0xbec6]        # 14000d008 <envp>
   140001142:	8b 0d d0 be 00 00    	mov    ecx,DWORD PTR [rip+0xbed0]        # 14000d018 <argc>
   140001148:	4c 89 00             	mov    QWORD PTR [rax],r8
   14000114b:	48 8b 15 be be 00 00 	mov    rdx,QWORD PTR [rip+0xbebe]        # 14000d010 <argv>
   140001152:	e8 e9 6b 00 00       	call   140007d40 <main>
   140001157:	8b 0d a7 be 00 00    	mov    ecx,DWORD PTR [rip+0xbea7]        # 14000d004 <managedapp>
   14000115d:	85 c9                	test   ecx,ecx
   14000115f:	0f 84 e3 02 00 00    	je     140001448 <__tmainCRTStartup+0x3a8>
   140001165:	8b 15 95 be 00 00    	mov    edx,DWORD PTR [rip+0xbe95]        # 14000d000 <__bss_start__>
   14000116b:	85 d2                	test   edx,edx
   14000116d:	74 21                	je     140001190 <__tmainCRTStartup+0xf0>
   14000116f:	48 83 c4 58          	add    rsp,0x58
   140001173:	5b                   	pop    rbx
   140001174:	5e                   	pop    rsi
   140001175:	5f                   	pop    rdi
   140001176:	5d                   	pop    rbp
   140001177:	41 5c                	pop    r12
   140001179:	41 5d                	pop    r13
   14000117b:	41 5e                	pop    r14
   14000117d:	41 5f                	pop    r15
   14000117f:	c3                   	ret
   140001180:	41 be 01 00 00 00    	mov    r14d,0x1
   140001186:	e9 61 ff ff ff       	jmp    1400010ec <__tmainCRTStartup+0x4c>
   14000118b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001190:	89 44 24 3c          	mov    DWORD PTR [rsp+0x3c],eax
   140001194:	e8 47 6a 00 00       	call   140007be0 <_cexit>
   140001199:	8b 44 24 3c          	mov    eax,DWORD PTR [rsp+0x3c]
   14000119d:	eb d0                	jmp    14000116f <__tmainCRTStartup+0xcf>
   14000119f:	90                   	nop
   1400011a0:	31 c0                	xor    eax,eax
   1400011a2:	48 87 03             	xchg   QWORD PTR [rbx],rax
   1400011a5:	e9 74 ff ff ff       	jmp    14000111e <__tmainCRTStartup+0x7e>
   1400011aa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400011b0:	b9 02 00 00 00       	mov    ecx,0x2
   1400011b5:	41 c7 04 24 01 00 00 	mov    DWORD PTR [r12],0x1
   1400011bc:	00 
   1400011bd:	e8 ae 69 00 00       	call   140007b70 <__acrt_iob_func>
   1400011c2:	45 31 c9             	xor    r9d,r9d
   1400011c5:	41 b8 04 00 00 00    	mov    r8d,0x4
   1400011cb:	31 d2                	xor    edx,edx
   1400011cd:	48 89 c1             	mov    rcx,rax
   1400011d0:	e8 eb 69 00 00       	call   140007bc0 <setvbuf>
   1400011d5:	48 8d 0d 54 fe ff ff 	lea    rcx,[rip+0xfffffffffffffe54]        # 140001030 <safe_flush>
   1400011dc:	e8 0f 6a 00 00       	call   140007bf0 <_crt_atexit>
   1400011e1:	89 c6                	mov    esi,eax
   1400011e3:	85 c0                	test   eax,eax
   1400011e5:	0f 85 49 02 00 00    	jne    140001434 <__tmainCRTStartup+0x394>
   1400011eb:	e8 70 07 00 00       	call   140001960 <_pei386_runtime_relocator>
   1400011f0:	48 8d 0d 09 fe ff ff 	lea    rcx,[rip+0xfffffffffffffe09]        # 140001000 <__mingw_invalidParameterHandler>
   1400011f7:	e8 34 6a 00 00       	call   140007c30 <_set_invalid_parameter_handler>
   1400011fc:	e8 4f 0b 00 00       	call   140001d50 <_fpreset>
   140001201:	48 8b 05 b8 94 00 00 	mov    rax,QWORD PTR [rip+0x94b8]        # 14000a6c0 <.refptr.__ImageBase>
   140001208:	66 81 38 4d 5a       	cmp    WORD PTR [rax],0x5a4d
   14000120d:	75 41                	jne    140001250 <__tmainCRTStartup+0x1b0>
   14000120f:	48 63 50 3c          	movsxd rdx,DWORD PTR [rax+0x3c]
   140001213:	48 01 d0             	add    rax,rdx
   140001216:	81 38 50 45 00 00    	cmp    DWORD PTR [rax],0x4550
   14000121c:	75 32                	jne    140001250 <__tmainCRTStartup+0x1b0>
   14000121e:	0f b7 50 18          	movzx  edx,WORD PTR [rax+0x18]
   140001222:	66 81 fa 0b 01       	cmp    dx,0x10b
   140001227:	0f 84 e8 01 00 00    	je     140001415 <__tmainCRTStartup+0x375>
   14000122d:	66 81 fa 0b 02       	cmp    dx,0x20b
   140001232:	75 1c                	jne    140001250 <__tmainCRTStartup+0x1b0>
   140001234:	83 b8 84 00 00 00 0e 	cmp    DWORD PTR [rax+0x84],0xe
   14000123b:	76 13                	jbe    140001250 <__tmainCRTStartup+0x1b0>
   14000123d:	44 8b 88 f8 00 00 00 	mov    r9d,DWORD PTR [rax+0xf8]
   140001244:	31 f6                	xor    esi,esi
   140001246:	45 85 c9             	test   r9d,r9d
   140001249:	40 0f 95 c6          	setne  sil
   14000124d:	0f 1f 00             	nop    DWORD PTR [rax]
   140001250:	48 8b 05 b9 94 00 00 	mov    rax,QWORD PTR [rip+0x94b9]        # 14000a710 <.refptr.__mingw_app_type>
   140001257:	89 35 a7 bd 00 00    	mov    DWORD PTR [rip+0xbda7],esi        # 14000d004 <managedapp>
   14000125d:	44 8b 00             	mov    r8d,DWORD PTR [rax]
   140001260:	45 85 c0             	test   r8d,r8d
   140001263:	0f 85 2f 01 00 00    	jne    140001398 <__tmainCRTStartup+0x2f8>
   140001269:	b9 01 00 00 00       	mov    ecx,0x1
   14000126e:	e8 b5 69 00 00       	call   140007c28 <__set_app_type>
   140001273:	e8 08 69 00 00       	call   140007b80 <__p__fmode>
   140001278:	48 8b 15 31 95 00 00 	mov    rdx,QWORD PTR [rip+0x9531]        # 14000a7b0 <.refptr._fmode>
   14000127f:	8b 12                	mov    edx,DWORD PTR [rdx]
   140001281:	89 10                	mov    DWORD PTR [rax],edx
   140001283:	e8 f0 68 00 00       	call   140007b78 <__p__commode>
   140001288:	48 8b 15 01 95 00 00 	mov    rdx,QWORD PTR [rip+0x9501]        # 14000a790 <.refptr._commode>
   14000128f:	8b 12                	mov    edx,DWORD PTR [rdx]
   140001291:	89 10                	mov    DWORD PTR [rax],edx
   140001293:	e8 e8 03 00 00       	call   140001680 <_setargv>
   140001298:	85 c0                	test   eax,eax
   14000129a:	0f 88 e9 00 00 00    	js     140001389 <__tmainCRTStartup+0x2e9>
   1400012a0:	48 8b 05 f9 93 00 00 	mov    rax,QWORD PTR [rip+0x93f9]        # 14000a6a0 <.refptr._MINGW_INSTALL_DEBUG_MATHERR>
   1400012a7:	83 38 01             	cmp    DWORD PTR [rax],0x1
   1400012aa:	0f 84 54 01 00 00    	je     140001404 <__tmainCRTStartup+0x364>
   1400012b0:	48 8b 05 39 94 00 00 	mov    rax,QWORD PTR [rip+0x9439]        # 14000a6f0 <.refptr.__globallocalestatus>
   1400012b7:	83 38 ff             	cmp    DWORD PTR [rax],0xffffffff
   1400012ba:	0f 84 35 01 00 00    	je     1400013f5 <__tmainCRTStartup+0x355>
   1400012c0:	48 8b 15 b9 94 00 00 	mov    rdx,QWORD PTR [rip+0x94b9]        # 14000a780 <.refptr.__xi_z>
   1400012c7:	48 8b 0d a2 94 00 00 	mov    rcx,QWORD PTR [rip+0x94a2]        # 14000a770 <.refptr.__xi_a>
   1400012ce:	e8 4d 69 00 00       	call   140007c20 <_initterm_e>
   1400012d3:	85 c0                	test   eax,eax
   1400012d5:	0f 85 63 01 00 00    	jne    14000143e <__tmainCRTStartup+0x39e>
   1400012db:	48 8b 05 ee 94 00 00 	mov    rax,QWORD PTR [rip+0x94ee]        # 14000a7d0 <.refptr._newmode>
   1400012e2:	4c 8d 05 1f bd 00 00 	lea    r8,[rip+0xbd1f]        # 14000d008 <envp>
   1400012e9:	48 8d 15 20 bd 00 00 	lea    rdx,[rip+0xbd20]        # 14000d010 <argv>
   1400012f0:	48 8d 0d 21 bd 00 00 	lea    rcx,[rip+0xbd21]        # 14000d018 <argc>
   1400012f7:	8b 00                	mov    eax,DWORD PTR [rax]
   1400012f9:	89 44 24 4c          	mov    DWORD PTR [rsp+0x4c],eax
   1400012fd:	48 8b 05 9c 94 00 00 	mov    rax,QWORD PTR [rip+0x949c]        # 14000a7a0 <.refptr._dowildcard>
   140001304:	44 8b 08             	mov    r9d,DWORD PTR [rax]
   140001307:	48 8d 44 24 4c       	lea    rax,[rsp+0x4c]
   14000130c:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   140001311:	e8 ca 67 00 00       	call   140007ae0 <__getmainargs>
   140001316:	85 c0                	test   eax,eax
   140001318:	78 6f                	js     140001389 <__tmainCRTStartup+0x2e9>
   14000131a:	8b 2d f8 bc 00 00    	mov    ebp,DWORD PTR [rip+0xbcf8]        # 14000d018 <argc>
   140001320:	8d 4d 01             	lea    ecx,[rbp+0x1]
   140001323:	48 63 c9             	movsxd rcx,ecx
   140001326:	48 c1 e1 03          	shl    rcx,0x3
   14000132a:	e8 71 69 00 00       	call   140007ca0 <malloc>
   14000132f:	49 89 c5             	mov    r13,rax
   140001332:	48 85 c0             	test   rax,rax
   140001335:	74 52                	je     140001389 <__tmainCRTStartup+0x2e9>
   140001337:	85 ed                	test   ebp,ebp
   140001339:	7e 7a                	jle    1400013b5 <__tmainCRTStartup+0x315>
   14000133b:	4c 8b 3d ce bc 00 00 	mov    r15,QWORD PTR [rip+0xbcce]        # 14000d010 <argv>
   140001342:	be 01 00 00 00       	mov    esi,0x1
   140001347:	eb 20                	jmp    140001369 <__tmainCRTStartup+0x2c9>
   140001349:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001350:	49 8b 54 f7 f8       	mov    rdx,QWORD PTR [r15+rsi*8-0x8]
   140001355:	49 89 f8             	mov    r8,rdi
   140001358:	48 89 c1             	mov    rcx,rax
   14000135b:	e8 f0 68 00 00       	call   140007c50 <memcpy>
   140001360:	48 39 f5             	cmp    rbp,rsi
   140001363:	74 4b                	je     1400013b0 <__tmainCRTStartup+0x310>
   140001365:	48 83 c6 01          	add    rsi,0x1
   140001369:	49 8b 4c f7 f8       	mov    rcx,QWORD PTR [r15+rsi*8-0x8]
   14000136e:	e8 d5 67 00 00       	call   140007b48 <strlen>
   140001373:	48 8d 78 01          	lea    rdi,[rax+0x1]
   140001377:	48 89 f9             	mov    rcx,rdi
   14000137a:	e8 21 69 00 00       	call   140007ca0 <malloc>
   14000137f:	49 89 44 f5 f8       	mov    QWORD PTR [r13+rsi*8-0x8],rax
   140001384:	48 85 c0             	test   rax,rax
   140001387:	75 c7                	jne    140001350 <__tmainCRTStartup+0x2b0>
   140001389:	b9 08 00 00 00       	mov    ecx,0x8
   14000138e:	e8 1d 67 00 00       	call   140007ab0 <_amsg_exit>
   140001393:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001398:	b9 02 00 00 00       	mov    ecx,0x2
   14000139d:	e8 86 68 00 00       	call   140007c28 <__set_app_type>
   1400013a2:	e9 cc fe ff ff       	jmp    140001273 <__tmainCRTStartup+0x1d3>
   1400013a7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   1400013ae:	00 00 
   1400013b0:	49 8d 44 ed 00       	lea    rax,[r13+rbp*8+0x0]
   1400013b5:	48 c7 00 00 00 00 00 	mov    QWORD PTR [rax],0x0
   1400013bc:	48 8d 0d 4d fc ff ff 	lea    rcx,[rip+0xfffffffffffffc4d]        # 140001010 <cpp_unhandled_exception_filter>
   1400013c3:	4c 89 2d 46 bc 00 00 	mov    QWORD PTR [rip+0xbc46],r13        # 14000d010 <argv>
   1400013ca:	ff 15 80 cf 00 00    	call   QWORD PTR [rip+0xcf80]        # 14000e350 <__imp_SetUnhandledExceptionFilter>
   1400013d0:	48 8b 15 89 93 00 00 	mov    rdx,QWORD PTR [rip+0x9389]        # 14000a760 <.refptr.__xc_z>
   1400013d7:	48 8b 0d 72 93 00 00 	mov    rcx,QWORD PTR [rip+0x9372]        # 14000a750 <.refptr.__xc_a>
   1400013de:	e8 35 68 00 00       	call   140007c18 <_initterm>
   1400013e3:	e8 78 02 00 00       	call   140001660 <__main>
   1400013e8:	41 c7 04 24 02 00 00 	mov    DWORD PTR [r12],0x2
   1400013ef:	00 
   1400013f0:	e9 20 fd ff ff       	jmp    140001115 <__tmainCRTStartup+0x75>
   1400013f5:	b9 ff ff ff ff       	mov    ecx,0xffffffff
   1400013fa:	e8 71 68 00 00       	call   140007c70 <_configthreadlocale>
   1400013ff:	e9 bc fe ff ff       	jmp    1400012c0 <__tmainCRTStartup+0x220>
   140001404:	48 8d 0d 85 02 00 00 	lea    rcx,[rip+0x285]        # 140001690 <_matherr>
   14000140b:	e8 30 09 00 00       	call   140001d40 <__mingw_setusermatherr>
   140001410:	e9 9b fe ff ff       	jmp    1400012b0 <__tmainCRTStartup+0x210>
   140001415:	83 78 74 0e          	cmp    DWORD PTR [rax+0x74],0xe
   140001419:	0f 86 31 fe ff ff    	jbe    140001250 <__tmainCRTStartup+0x1b0>
   14000141f:	44 8b 90 e8 00 00 00 	mov    r10d,DWORD PTR [rax+0xe8]
   140001426:	31 f6                	xor    esi,esi
   140001428:	45 85 d2             	test   r10d,r10d
   14000142b:	40 0f 95 c6          	setne  sil
   14000142f:	e9 1c fe ff ff       	jmp    140001250 <__tmainCRTStartup+0x1b0>
   140001434:	b9 1a 00 00 00       	mov    ecx,0x1a
   140001439:	e8 72 66 00 00       	call   140007ab0 <_amsg_exit>
   14000143e:	b9 0a 00 00 00       	mov    ecx,0xa
   140001443:	e8 68 66 00 00       	call   140007ab0 <_amsg_exit>
   140001448:	89 c1                	mov    ecx,eax
   14000144a:	e8 f1 67 00 00       	call   140007c40 <exit>
   14000144f:	b9 1f 00 00 00       	mov    ecx,0x1f
   140001454:	e8 57 66 00 00       	call   140007ab0 <_amsg_exit>
   140001459:	90                   	nop
   14000145a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000140001460 <WinMainCRTStartup>:
   140001460:	48 8b 05 a9 92 00 00 	mov    rax,QWORD PTR [rip+0x92a9]        # 14000a710 <.refptr.__mingw_app_type>
   140001467:	c7 00 01 00 00 00    	mov    DWORD PTR [rax],0x1
   14000146d:	e9 2e fc ff ff       	jmp    1400010a0 <__tmainCRTStartup>
   140001472:	0f 1f 00             	nop    DWORD PTR [rax]
   140001475:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000147c:	00 00 00 00 

0000000140001480 <mainCRTStartup>:
   140001480:	48 8b 05 89 92 00 00 	mov    rax,QWORD PTR [rip+0x9289]        # 14000a710 <.refptr.__mingw_app_type>
   140001487:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   14000148d:	e9 0e fc ff ff       	jmp    1400010a0 <__tmainCRTStartup>
   140001492:	0f 1f 00             	nop    DWORD PTR [rax]
   140001495:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000149c:	00 00 00 00 

00000001400014a0 <atexit>:
   1400014a0:	e9 4b 67 00 00       	jmp    140007bf0 <_crt_atexit>
   1400014a5:	90                   	nop
   1400014a6:	90                   	nop
   1400014a7:	90                   	nop
   1400014a8:	90                   	nop
   1400014a9:	90                   	nop
   1400014aa:	90                   	nop
   1400014ab:	90                   	nop
   1400014ac:	90                   	nop
   1400014ad:	90                   	nop
   1400014ae:	90                   	nop
   1400014af:	90                   	nop

00000001400014b0 <__gcc_register_frame>:
   1400014b0:	48 8d 0d 09 00 00 00 	lea    rcx,[rip+0x9]        # 1400014c0 <__gcc_deregister_frame>
   1400014b7:	e9 e4 ff ff ff       	jmp    1400014a0 <atexit>
   1400014bc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

00000001400014c0 <__gcc_deregister_frame>:
   1400014c0:	c3                   	ret
   1400014c1:	90                   	nop
   1400014c2:	90                   	nop
   1400014c3:	90                   	nop
   1400014c4:	90                   	nop
   1400014c5:	90                   	nop
   1400014c6:	90                   	nop
   1400014c7:	90                   	nop
   1400014c8:	90                   	nop
   1400014c9:	90                   	nop
   1400014ca:	90                   	nop
   1400014cb:	90                   	nop
   1400014cc:	90                   	nop
   1400014cd:	90                   	nop
   1400014ce:	90                   	nop
   1400014cf:	90                   	nop

00000001400014d0 <carregar_matriz>:
   1400014d0:	41 56                	push   r14
   1400014d2:	57                   	push   rdi
   1400014d3:	56                   	push   rsi
   1400014d4:	53                   	push   rbx
   1400014d5:	48 83 ec 28          	sub    rsp,0x28
   1400014d9:	48 89 d6             	mov    rsi,rdx
   1400014dc:	48 8d 15 2d 8b 00 00 	lea    rdx,[rip+0x8b2d]        # 14000a010 <.rdata>
   1400014e3:	4c 89 c7             	mov    rdi,r8
   1400014e6:	e8 b5 66 00 00       	call   140007ba0 <fopen>
   1400014eb:	48 89 c3             	mov    rbx,rax
   1400014ee:	48 85 c0             	test   rax,rax
   1400014f1:	0f 84 92 00 00 00    	je     140001589 <carregar_matriz+0xb9>
   1400014f7:	49 89 c1             	mov    r9,rax
   1400014fa:	41 b8 01 00 00 00    	mov    r8d,0x1
   140001500:	ba 08 00 00 00       	mov    edx,0x8
   140001505:	48 89 f1             	mov    rcx,rsi
   140001508:	e8 a3 66 00 00       	call   140007bb0 <fread>
   14000150d:	48 83 f8 01          	cmp    rax,0x1
   140001511:	75 6c                	jne    14000157f <carregar_matriz+0xaf>
   140001513:	49 89 d9             	mov    r9,rbx
   140001516:	41 b8 01 00 00 00    	mov    r8d,0x1
   14000151c:	ba 08 00 00 00       	mov    edx,0x8
   140001521:	48 89 f9             	mov    rcx,rdi
   140001524:	e8 87 66 00 00       	call   140007bb0 <fread>
   140001529:	48 ff c8             	dec    rax
   14000152c:	75 51                	jne    14000157f <carregar_matriz+0xaf>
   14000152e:	48 8b 0e             	mov    rcx,QWORD PTR [rsi]
   140001531:	ba 40 00 00 00       	mov    edx,0x40
   140001536:	48 0f af 0f          	imul   rcx,QWORD PTR [rdi]
   14000153a:	48 c1 e1 02          	shl    rcx,0x2
   14000153e:	ff 15 7c ce 00 00    	call   QWORD PTR [rip+0xce7c]        # 14000e3c0 <__imp__aligned_malloc>
   140001544:	49 89 c6             	mov    r14,rax
   140001547:	48 85 c0             	test   rax,rax
   14000154a:	74 26                	je     140001572 <carregar_matriz+0xa2>
   14000154c:	4c 8b 06             	mov    r8,QWORD PTR [rsi]
   14000154f:	ba 04 00 00 00       	mov    edx,0x4
   140001554:	49 89 d9             	mov    r9,rbx
   140001557:	48 89 c1             	mov    rcx,rax
   14000155a:	4c 0f af 07          	imul   r8,QWORD PTR [rdi]
   14000155e:	e8 4d 66 00 00       	call   140007bb0 <fread>
   140001563:	48 89 c2             	mov    rdx,rax
   140001566:	48 8b 06             	mov    rax,QWORD PTR [rsi]
   140001569:	48 0f af 07          	imul   rax,QWORD PTR [rdi]
   14000156d:	48 39 c2             	cmp    rdx,rax
   140001570:	75 24                	jne    140001596 <carregar_matriz+0xc6>
   140001572:	48 89 d9             	mov    rcx,rbx
   140001575:	4c 89 f3             	mov    rbx,r14
   140001578:	e8 13 66 00 00       	call   140007b90 <fclose>
   14000157d:	eb 0a                	jmp    140001589 <carregar_matriz+0xb9>
   14000157f:	48 89 d9             	mov    rcx,rbx
   140001582:	e8 09 66 00 00       	call   140007b90 <fclose>
   140001587:	31 db                	xor    ebx,ebx
   140001589:	48 89 d8             	mov    rax,rbx
   14000158c:	48 83 c4 28          	add    rsp,0x28
   140001590:	5b                   	pop    rbx
   140001591:	5e                   	pop    rsi
   140001592:	5f                   	pop    rdi
   140001593:	41 5e                	pop    r14
   140001595:	c3                   	ret
   140001596:	4c 89 f1             	mov    rcx,r14
   140001599:	e8 fa 66 00 00       	call   140007c98 <free>
   14000159e:	48 89 d9             	mov    rcx,rbx
   1400015a1:	e8 ea 65 00 00       	call   140007b90 <fclose>
   1400015a6:	eb df                	jmp    140001587 <carregar_matriz+0xb7>
   1400015a8:	90                   	nop
   1400015a9:	90                   	nop
   1400015aa:	90                   	nop
   1400015ab:	90                   	nop
   1400015ac:	90                   	nop
   1400015ad:	90                   	nop
   1400015ae:	90                   	nop
   1400015af:	90                   	nop

00000001400015b0 <__do_global_dtors>:
   1400015b0:	48 83 ec 28          	sub    rsp,0x28
   1400015b4:	48 8b 05 45 7a 00 00 	mov    rax,QWORD PTR [rip+0x7a45]        # 140009000 <__data_start__>
   1400015bb:	48 8b 10             	mov    rdx,QWORD PTR [rax]
   1400015be:	48 85 d2             	test   rdx,rdx
   1400015c1:	74 29                	je     1400015ec <__do_global_dtors+0x3c>
   1400015c3:	66 90                	xchg   ax,ax
   1400015c5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400015cc:	00 00 00 00 
   1400015d0:	48 83 c0 08          	add    rax,0x8
   1400015d4:	48 89 05 25 7a 00 00 	mov    QWORD PTR [rip+0x7a25],rax        # 140009000 <__data_start__>
   1400015db:	ff d2                	call   rdx
   1400015dd:	48 8b 05 1c 7a 00 00 	mov    rax,QWORD PTR [rip+0x7a1c]        # 140009000 <__data_start__>
   1400015e4:	48 8b 10             	mov    rdx,QWORD PTR [rax]
   1400015e7:	48 85 d2             	test   rdx,rdx
   1400015ea:	75 e4                	jne    1400015d0 <__do_global_dtors+0x20>
   1400015ec:	48 83 c4 28          	add    rsp,0x28
   1400015f0:	c3                   	ret
   1400015f1:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400015f5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400015fc:	00 00 00 00 

0000000140001600 <__do_global_ctors>:
   140001600:	56                   	push   rsi
   140001601:	53                   	push   rbx
   140001602:	48 83 ec 28          	sub    rsp,0x28
   140001606:	48 8b 35 a3 90 00 00 	mov    rsi,QWORD PTR [rip+0x90a3]        # 14000a6b0 <.refptr.__CTOR_LIST__>
   14000160d:	48 8b 1e             	mov    rbx,QWORD PTR [rsi]
   140001610:	48 83 fb ff          	cmp    rbx,0xffffffffffffffff
   140001614:	74 2a                	je     140001640 <__do_global_ctors+0x40>
   140001616:	48 85 db             	test   rbx,rbx
   140001619:	74 0e                	je     140001629 <__do_global_ctors+0x29>
   14000161b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001620:	ff 14 de             	call   QWORD PTR [rsi+rbx*8]
   140001623:	48 83 eb 01          	sub    rbx,0x1
   140001627:	75 f7                	jne    140001620 <__do_global_ctors+0x20>
   140001629:	48 8d 0d 80 ff ff ff 	lea    rcx,[rip+0xffffffffffffff80]        # 1400015b0 <__do_global_dtors>
   140001630:	48 83 c4 28          	add    rsp,0x28
   140001634:	5b                   	pop    rbx
   140001635:	5e                   	pop    rsi
   140001636:	e9 65 fe ff ff       	jmp    1400014a0 <atexit>
   14000163b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001640:	31 c0                	xor    eax,eax
   140001642:	0f 1f 00             	nop    DWORD PTR [rax]
   140001645:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000164c:	00 00 00 00 
   140001650:	48 89 c3             	mov    rbx,rax
   140001653:	48 83 c0 01          	add    rax,0x1
   140001657:	48 83 3c c6 00       	cmp    QWORD PTR [rsi+rax*8],0x0
   14000165c:	75 f2                	jne    140001650 <__do_global_ctors+0x50>
   14000165e:	eb b6                	jmp    140001616 <__do_global_ctors+0x16>

0000000140001660 <__main>:
   140001660:	8b 05 ba b9 00 00    	mov    eax,DWORD PTR [rip+0xb9ba]        # 14000d020 <initialized.0>
   140001666:	85 c0                	test   eax,eax
   140001668:	74 06                	je     140001670 <__main+0x10>
   14000166a:	c3                   	ret
   14000166b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001670:	c7 05 a6 b9 00 00 01 	mov    DWORD PTR [rip+0xb9a6],0x1        # 14000d020 <initialized.0>
   140001677:	00 00 00 
   14000167a:	eb 84                	jmp    140001600 <__do_global_ctors>
   14000167c:	90                   	nop
   14000167d:	90                   	nop
   14000167e:	90                   	nop
   14000167f:	90                   	nop

0000000140001680 <_setargv>:
   140001680:	31 c0                	xor    eax,eax
   140001682:	c3                   	ret
   140001683:	90                   	nop
   140001684:	90                   	nop
   140001685:	90                   	nop
   140001686:	90                   	nop
   140001687:	90                   	nop
   140001688:	90                   	nop
   140001689:	90                   	nop
   14000168a:	90                   	nop
   14000168b:	90                   	nop
   14000168c:	90                   	nop
   14000168d:	90                   	nop
   14000168e:	90                   	nop
   14000168f:	90                   	nop

0000000140001690 <_matherr>:
   140001690:	56                   	push   rsi
   140001691:	53                   	push   rbx
   140001692:	48 83 ec 78          	sub    rsp,0x78
   140001696:	0f 11 74 24 40       	movups XMMWORD PTR [rsp+0x40],xmm6
   14000169b:	0f 11 7c 24 50       	movups XMMWORD PTR [rsp+0x50],xmm7
   1400016a0:	44 0f 11 44 24 60    	movups XMMWORD PTR [rsp+0x60],xmm8
   1400016a6:	83 39 06             	cmp    DWORD PTR [rcx],0x6
   1400016a9:	0f 87 cd 00 00 00    	ja     14000177c <_matherr+0xec>
   1400016af:	8b 01                	mov    eax,DWORD PTR [rcx]
   1400016b1:	48 8d 15 cc 8a 00 00 	lea    rdx,[rip+0x8acc]        # 14000a184 <.rdata+0x124>
   1400016b8:	48 63 04 82          	movsxd rax,DWORD PTR [rdx+rax*4]
   1400016bc:	48 01 d0             	add    rax,rdx
   1400016bf:	ff e0                	jmp    rax
   1400016c1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400016c8:	48 8d 1d b0 89 00 00 	lea    rbx,[rip+0x89b0]        # 14000a07f <.rdata+0x1f>
   1400016cf:	f2 44 0f 10 41 20    	movsd  xmm8,QWORD PTR [rcx+0x20]
   1400016d5:	f2 0f 10 79 18       	movsd  xmm7,QWORD PTR [rcx+0x18]
   1400016da:	f2 0f 10 71 10       	movsd  xmm6,QWORD PTR [rcx+0x10]
   1400016df:	48 8b 71 08          	mov    rsi,QWORD PTR [rcx+0x8]
   1400016e3:	b9 02 00 00 00       	mov    ecx,0x2
   1400016e8:	e8 83 64 00 00       	call   140007b70 <__acrt_iob_func>
   1400016ed:	f2 44 0f 11 44 24 30 	movsd  QWORD PTR [rsp+0x30],xmm8
   1400016f4:	49 89 d8             	mov    r8,rbx
   1400016f7:	48 8d 15 5a 8a 00 00 	lea    rdx,[rip+0x8a5a]        # 14000a158 <.rdata+0xf8>
   1400016fe:	f2 0f 11 7c 24 28    	movsd  QWORD PTR [rsp+0x28],xmm7
   140001704:	49 89 f1             	mov    r9,rsi
   140001707:	48 89 c1             	mov    rcx,rax
   14000170a:	f2 0f 11 74 24 20    	movsd  QWORD PTR [rsp+0x20],xmm6
   140001710:	e8 2b 63 00 00       	call   140007a40 <fprintf>
   140001715:	90                   	nop
   140001716:	0f 10 74 24 40       	movups xmm6,XMMWORD PTR [rsp+0x40]
   14000171b:	0f 10 7c 24 50       	movups xmm7,XMMWORD PTR [rsp+0x50]
   140001720:	31 c0                	xor    eax,eax
   140001722:	44 0f 10 44 24 60    	movups xmm8,XMMWORD PTR [rsp+0x60]
   140001728:	48 83 c4 78          	add    rsp,0x78
   14000172c:	5b                   	pop    rbx
   14000172d:	5e                   	pop    rsi
   14000172e:	c3                   	ret
   14000172f:	90                   	nop
   140001730:	48 8d 1d 29 89 00 00 	lea    rbx,[rip+0x8929]        # 14000a060 <.rdata>
   140001737:	eb 96                	jmp    1400016cf <_matherr+0x3f>
   140001739:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001740:	48 8d 1d 79 89 00 00 	lea    rbx,[rip+0x8979]        # 14000a0c0 <.rdata+0x60>
   140001747:	eb 86                	jmp    1400016cf <_matherr+0x3f>
   140001749:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001750:	48 8d 1d 49 89 00 00 	lea    rbx,[rip+0x8949]        # 14000a0a0 <.rdata+0x40>
   140001757:	e9 73 ff ff ff       	jmp    1400016cf <_matherr+0x3f>
   14000175c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001760:	48 8d 1d a9 89 00 00 	lea    rbx,[rip+0x89a9]        # 14000a110 <.rdata+0xb0>
   140001767:	e9 63 ff ff ff       	jmp    1400016cf <_matherr+0x3f>
   14000176c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001770:	48 8d 1d 71 89 00 00 	lea    rbx,[rip+0x8971]        # 14000a0e8 <.rdata+0x88>
   140001777:	e9 53 ff ff ff       	jmp    1400016cf <_matherr+0x3f>
   14000177c:	48 8d 1d c3 89 00 00 	lea    rbx,[rip+0x89c3]        # 14000a146 <.rdata+0xe6>
   140001783:	e9 47 ff ff ff       	jmp    1400016cf <_matherr+0x3f>
   140001788:	90                   	nop
   140001789:	90                   	nop
   14000178a:	90                   	nop
   14000178b:	90                   	nop
   14000178c:	90                   	nop
   14000178d:	90                   	nop
   14000178e:	90                   	nop
   14000178f:	90                   	nop

0000000140001790 <__report_error>:
   140001790:	56                   	push   rsi
   140001791:	53                   	push   rbx
   140001792:	48 83 ec 38          	sub    rsp,0x38
   140001796:	48 89 cb             	mov    rbx,rcx
   140001799:	48 8d 44 24 58       	lea    rax,[rsp+0x58]
   14000179e:	b9 02 00 00 00       	mov    ecx,0x2
   1400017a3:	4c 89 44 24 60       	mov    QWORD PTR [rsp+0x60],r8
   1400017a8:	4c 89 4c 24 68       	mov    QWORD PTR [rsp+0x68],r9
   1400017ad:	48 89 54 24 58       	mov    QWORD PTR [rsp+0x58],rdx
   1400017b2:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   1400017b7:	e8 b4 63 00 00       	call   140007b70 <__acrt_iob_func>
   1400017bc:	48 8d 15 dd 89 00 00 	lea    rdx,[rip+0x89dd]        # 14000a1a0 <.rdata>
   1400017c3:	48 89 c1             	mov    rcx,rax
   1400017c6:	e8 75 62 00 00       	call   140007a40 <fprintf>
   1400017cb:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
   1400017d0:	b9 02 00 00 00       	mov    ecx,0x2
   1400017d5:	e8 96 63 00 00       	call   140007b70 <__acrt_iob_func>
   1400017da:	48 89 da             	mov    rdx,rbx
   1400017dd:	49 89 f0             	mov    r8,rsi
   1400017e0:	48 89 c1             	mov    rcx,rax
   1400017e3:	e8 18 62 00 00       	call   140007a00 <vfprintf>
   1400017e8:	e8 4b 64 00 00       	call   140007c38 <abort>
   1400017ed:	90                   	nop
   1400017ee:	66 90                	xchg   ax,ax

00000001400017f0 <mark_section_writable>:
   1400017f0:	57                   	push   rdi
   1400017f1:	56                   	push   rsi
   1400017f2:	53                   	push   rbx
   1400017f3:	48 83 ec 50          	sub    rsp,0x50
   1400017f7:	8b 35 87 b8 00 00    	mov    esi,DWORD PTR [rip+0xb887]        # 14000d084 <maxSections>
   1400017fd:	48 89 cb             	mov    rbx,rcx
   140001800:	85 f6                	test   esi,esi
   140001802:	0f 8e 18 01 00 00    	jle    140001920 <mark_section_writable+0x130>
   140001808:	48 8b 05 79 b8 00 00 	mov    rax,QWORD PTR [rip+0xb879]        # 14000d088 <the_secs>
   14000180f:	45 31 c9             	xor    r9d,r9d
   140001812:	48 83 c0 18          	add    rax,0x18
   140001816:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000181d:	00 00 00 
   140001820:	4c 8b 00             	mov    r8,QWORD PTR [rax]
   140001823:	4c 39 c3             	cmp    rbx,r8
   140001826:	72 13                	jb     14000183b <mark_section_writable+0x4b>
   140001828:	48 8b 50 08          	mov    rdx,QWORD PTR [rax+0x8]
   14000182c:	8b 52 08             	mov    edx,DWORD PTR [rdx+0x8]
   14000182f:	49 01 d0             	add    r8,rdx
   140001832:	4c 39 c3             	cmp    rbx,r8
   140001835:	0f 82 8a 00 00 00    	jb     1400018c5 <mark_section_writable+0xd5>
   14000183b:	41 83 c1 01          	add    r9d,0x1
   14000183f:	48 83 c0 28          	add    rax,0x28
   140001843:	41 39 f1             	cmp    r9d,esi
   140001846:	75 d8                	jne    140001820 <mark_section_writable+0x30>
   140001848:	48 89 d9             	mov    rcx,rbx
   14000184b:	e8 10 05 00 00       	call   140001d60 <__mingw_GetSectionForAddress>
   140001850:	48 89 c7             	mov    rdi,rax
   140001853:	48 85 c0             	test   rax,rax
   140001856:	0f 84 e6 00 00 00    	je     140001942 <mark_section_writable+0x152>
   14000185c:	48 8b 05 25 b8 00 00 	mov    rax,QWORD PTR [rip+0xb825]        # 14000d088 <the_secs>
   140001863:	48 8d 1c b6          	lea    rbx,[rsi+rsi*4]
   140001867:	48 c1 e3 03          	shl    rbx,0x3
   14000186b:	48 01 d8             	add    rax,rbx
   14000186e:	48 89 78 20          	mov    QWORD PTR [rax+0x20],rdi
   140001872:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140001878:	e8 93 05 00 00       	call   140001e10 <_GetPEImageBase>
   14000187d:	8b 57 0c             	mov    edx,DWORD PTR [rdi+0xc]
   140001880:	41 b8 30 00 00 00    	mov    r8d,0x30
   140001886:	48 8d 0c 10          	lea    rcx,[rax+rdx*1]
   14000188a:	48 8b 05 f7 b7 00 00 	mov    rax,QWORD PTR [rip+0xb7f7]        # 14000d088 <the_secs>
   140001891:	48 8d 54 24 20       	lea    rdx,[rsp+0x20]
   140001896:	48 89 4c 18 18       	mov    QWORD PTR [rax+rbx*1+0x18],rcx
   14000189b:	ff 15 c7 ca 00 00    	call   QWORD PTR [rip+0xcac7]        # 14000e368 <__imp_VirtualQuery>
   1400018a1:	48 85 c0             	test   rax,rax
   1400018a4:	0f 84 7d 00 00 00    	je     140001927 <mark_section_writable+0x137>
   1400018aa:	8b 44 24 44          	mov    eax,DWORD PTR [rsp+0x44]
   1400018ae:	8d 50 fc             	lea    edx,[rax-0x4]
   1400018b1:	83 e2 fb             	and    edx,0xfffffffb
   1400018b4:	74 08                	je     1400018be <mark_section_writable+0xce>
   1400018b6:	8d 50 c0             	lea    edx,[rax-0x40]
   1400018b9:	83 e2 bf             	and    edx,0xffffffbf
   1400018bc:	75 12                	jne    1400018d0 <mark_section_writable+0xe0>
   1400018be:	83 05 bf b7 00 00 01 	add    DWORD PTR [rip+0xb7bf],0x1        # 14000d084 <maxSections>
   1400018c5:	48 83 c4 50          	add    rsp,0x50
   1400018c9:	5b                   	pop    rbx
   1400018ca:	5e                   	pop    rsi
   1400018cb:	5f                   	pop    rdi
   1400018cc:	c3                   	ret
   1400018cd:	0f 1f 00             	nop    DWORD PTR [rax]
   1400018d0:	83 f8 02             	cmp    eax,0x2
   1400018d3:	48 8b 4c 24 20       	mov    rcx,QWORD PTR [rsp+0x20]
   1400018d8:	48 8b 54 24 38       	mov    rdx,QWORD PTR [rsp+0x38]
   1400018dd:	41 b8 40 00 00 00    	mov    r8d,0x40
   1400018e3:	b8 04 00 00 00       	mov    eax,0x4
   1400018e8:	44 0f 44 c0          	cmove  r8d,eax
   1400018ec:	48 03 1d 95 b7 00 00 	add    rbx,QWORD PTR [rip+0xb795]        # 14000d088 <the_secs>
   1400018f3:	48 89 4b 08          	mov    QWORD PTR [rbx+0x8],rcx
   1400018f7:	49 89 d9             	mov    r9,rbx
   1400018fa:	48 89 53 10          	mov    QWORD PTR [rbx+0x10],rdx
   1400018fe:	ff 15 5c ca 00 00    	call   QWORD PTR [rip+0xca5c]        # 14000e360 <__imp_VirtualProtect>
   140001904:	85 c0                	test   eax,eax
   140001906:	75 b6                	jne    1400018be <mark_section_writable+0xce>
   140001908:	ff 15 2a ca 00 00    	call   QWORD PTR [rip+0xca2a]        # 14000e338 <__imp_GetLastError>
   14000190e:	48 8d 0d 03 89 00 00 	lea    rcx,[rip+0x8903]        # 14000a218 <.rdata+0x78>
   140001915:	89 c2                	mov    edx,eax
   140001917:	e8 74 fe ff ff       	call   140001790 <__report_error>
   14000191c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001920:	31 f6                	xor    esi,esi
   140001922:	e9 21 ff ff ff       	jmp    140001848 <mark_section_writable+0x58>
   140001927:	48 8b 05 5a b7 00 00 	mov    rax,QWORD PTR [rip+0xb75a]        # 14000d088 <the_secs>
   14000192e:	8b 57 08             	mov    edx,DWORD PTR [rdi+0x8]
   140001931:	48 8d 0d a8 88 00 00 	lea    rcx,[rip+0x88a8]        # 14000a1e0 <.rdata+0x40>
   140001938:	4c 8b 44 18 18       	mov    r8,QWORD PTR [rax+rbx*1+0x18]
   14000193d:	e8 4e fe ff ff       	call   140001790 <__report_error>
   140001942:	48 89 da             	mov    rdx,rbx
   140001945:	48 8d 0d 74 88 00 00 	lea    rcx,[rip+0x8874]        # 14000a1c0 <.rdata+0x20>
   14000194c:	e8 3f fe ff ff       	call   140001790 <__report_error>
   140001951:	90                   	nop
   140001952:	0f 1f 00             	nop    DWORD PTR [rax]
   140001955:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000195c:	00 00 00 00 

0000000140001960 <_pei386_runtime_relocator>:
   140001960:	55                   	push   rbp
   140001961:	41 56                	push   r14
   140001963:	41 55                	push   r13
   140001965:	41 54                	push   r12
   140001967:	57                   	push   rdi
   140001968:	56                   	push   rsi
   140001969:	53                   	push   rbx
   14000196a:	48 83 ec 40          	sub    rsp,0x40
   14000196e:	48 8d 6c 24 40       	lea    rbp,[rsp+0x40]
   140001973:	8b 35 07 b7 00 00    	mov    esi,DWORD PTR [rip+0xb707]        # 14000d080 <was_init.0>
   140001979:	85 f6                	test   esi,esi
   14000197b:	74 13                	je     140001990 <_pei386_runtime_relocator+0x30>
   14000197d:	48 89 ec             	mov    rsp,rbp
   140001980:	5b                   	pop    rbx
   140001981:	5e                   	pop    rsi
   140001982:	5f                   	pop    rdi
   140001983:	41 5c                	pop    r12
   140001985:	41 5d                	pop    r13
   140001987:	41 5e                	pop    r14
   140001989:	5d                   	pop    rbp
   14000198a:	c3                   	ret
   14000198b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001990:	c7 05 e6 b6 00 00 01 	mov    DWORD PTR [rip+0xb6e6],0x1        # 14000d080 <was_init.0>
   140001997:	00 00 00 
   14000199a:	e8 41 04 00 00       	call   140001de0 <__mingw_GetSectionCount>
   14000199f:	48 98                	cdqe
   1400019a1:	48 8d 04 80          	lea    rax,[rax+rax*4]
   1400019a5:	48 8d 04 c5 0f 00 00 	lea    rax,[rax*8+0xf]
   1400019ac:	00 
   1400019ad:	48 83 e0 f0          	and    rax,0xfffffffffffffff0
   1400019b1:	e8 8a 04 00 00       	call   140001e40 <___chkstk_ms>
   1400019b6:	4c 8b 2d 13 8d 00 00 	mov    r13,QWORD PTR [rip+0x8d13]        # 14000a6d0 <.refptr.__RUNTIME_PSEUDO_RELOC_LIST_END__>
   1400019bd:	48 8b 1d 1c 8d 00 00 	mov    rbx,QWORD PTR [rip+0x8d1c]        # 14000a6e0 <.refptr.__RUNTIME_PSEUDO_RELOC_LIST__>
   1400019c4:	48 29 c4             	sub    rsp,rax
   1400019c7:	c7 05 b3 b6 00 00 00 	mov    DWORD PTR [rip+0xb6b3],0x0        # 14000d084 <maxSections>
   1400019ce:	00 00 00 
   1400019d1:	48 8d 44 24 30       	lea    rax,[rsp+0x30]
   1400019d6:	48 89 05 ab b6 00 00 	mov    QWORD PTR [rip+0xb6ab],rax        # 14000d088 <the_secs>
   1400019dd:	4c 89 e8             	mov    rax,r13
   1400019e0:	48 29 d8             	sub    rax,rbx
   1400019e3:	48 83 f8 07          	cmp    rax,0x7
   1400019e7:	7e 94                	jle    14000197d <_pei386_runtime_relocator+0x1d>
   1400019e9:	48 83 f8 0b          	cmp    rax,0xb
   1400019ed:	0f 8f 6d 01 00 00    	jg     140001b60 <_pei386_runtime_relocator+0x200>
   1400019f3:	8b 13                	mov    edx,DWORD PTR [rbx]
   1400019f5:	85 d2                	test   edx,edx
   1400019f7:	0f 85 78 01 00 00    	jne    140001b75 <_pei386_runtime_relocator+0x215>
   1400019fd:	8b 43 04             	mov    eax,DWORD PTR [rbx+0x4]
   140001a00:	85 c0                	test   eax,eax
   140001a02:	0f 85 6d 01 00 00    	jne    140001b75 <_pei386_runtime_relocator+0x215>
   140001a08:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140001a0b:	83 fa 01             	cmp    edx,0x1
   140001a0e:	0f 85 df 02 00 00    	jne    140001cf3 <_pei386_runtime_relocator+0x393>
   140001a14:	48 83 c3 0c          	add    rbx,0xc
   140001a18:	48 8b 3d a1 8c 00 00 	mov    rdi,QWORD PTR [rip+0x8ca1]        # 14000a6c0 <.refptr.__ImageBase>
   140001a1f:	4c 39 eb             	cmp    rbx,r13
   140001a22:	72 79                	jb     140001a9d <_pei386_runtime_relocator+0x13d>
   140001a24:	e9 54 ff ff ff       	jmp    14000197d <_pei386_runtime_relocator+0x1d>
   140001a29:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001a30:	83 fa 08             	cmp    edx,0x8
   140001a33:	0f 84 8f 01 00 00    	je     140001bc8 <_pei386_runtime_relocator+0x268>
   140001a39:	83 fa 10             	cmp    edx,0x10
   140001a3c:	0f 85 9d 02 00 00    	jne    140001cdf <_pei386_runtime_relocator+0x37f>
   140001a42:	41 0f b7 06          	movzx  eax,WORD PTR [r14]
   140001a46:	66 85 c0             	test   ax,ax
   140001a49:	0f 89 31 02 00 00    	jns    140001c80 <_pei386_runtime_relocator+0x320>
   140001a4f:	48 0d 00 00 ff ff    	or     rax,0xffffffffffff0000
   140001a55:	48 29 c8             	sub    rax,rcx
   140001a58:	4c 01 c8             	add    rax,r9
   140001a5b:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140001a5f:	48 3d 00 80 ff ff    	cmp    rax,0xffffffffffff8000
   140001a65:	0f 8c 2b 02 00 00    	jl     140001c96 <_pei386_runtime_relocator+0x336>
   140001a6b:	48 3d ff ff 00 00    	cmp    rax,0xffff
   140001a71:	0f 8f 1f 02 00 00    	jg     140001c96 <_pei386_runtime_relocator+0x336>
   140001a77:	4c 89 f1             	mov    rcx,r14
   140001a7a:	4c 8d 65 f8          	lea    r12,[rbp-0x8]
   140001a7e:	e8 6d fd ff ff       	call   1400017f0 <mark_section_writable>
   140001a83:	41 b8 02 00 00 00    	mov    r8d,0x2
   140001a89:	4c 89 e2             	mov    rdx,r12
   140001a8c:	4c 89 f1             	mov    rcx,r14
   140001a8f:	e8 bc 61 00 00       	call   140007c50 <memcpy>
   140001a94:	48 83 c3 0c          	add    rbx,0xc
   140001a98:	4c 39 eb             	cmp    rbx,r13
   140001a9b:	73 63                	jae    140001b00 <_pei386_runtime_relocator+0x1a0>
   140001a9d:	8b 0b                	mov    ecx,DWORD PTR [rbx]
   140001a9f:	44 8b 73 04          	mov    r14d,DWORD PTR [rbx+0x4]
   140001aa3:	0f b6 53 08          	movzx  edx,BYTE PTR [rbx+0x8]
   140001aa7:	48 01 f9             	add    rcx,rdi
   140001aaa:	49 01 fe             	add    r14,rdi
   140001aad:	4c 8b 09             	mov    r9,QWORD PTR [rcx]
   140001ab0:	83 fa 20             	cmp    edx,0x20
   140001ab3:	0f 84 67 01 00 00    	je     140001c20 <_pei386_runtime_relocator+0x2c0>
   140001ab9:	0f 86 71 ff ff ff    	jbe    140001a30 <_pei386_runtime_relocator+0xd0>
   140001abf:	83 fa 40             	cmp    edx,0x40
   140001ac2:	0f 85 17 02 00 00    	jne    140001cdf <_pei386_runtime_relocator+0x37f>
   140001ac8:	49 8b 06             	mov    rax,QWORD PTR [r14]
   140001acb:	4c 8d 65 f8          	lea    r12,[rbp-0x8]
   140001acf:	48 83 c3 0c          	add    rbx,0xc
   140001ad3:	48 29 c8             	sub    rax,rcx
   140001ad6:	4c 89 f1             	mov    rcx,r14
   140001ad9:	4c 01 c8             	add    rax,r9
   140001adc:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140001ae0:	e8 0b fd ff ff       	call   1400017f0 <mark_section_writable>
   140001ae5:	41 b8 08 00 00 00    	mov    r8d,0x8
   140001aeb:	4c 89 e2             	mov    rdx,r12
   140001aee:	4c 89 f1             	mov    rcx,r14
   140001af1:	e8 5a 61 00 00       	call   140007c50 <memcpy>
   140001af6:	4c 39 eb             	cmp    rbx,r13
   140001af9:	72 a2                	jb     140001a9d <_pei386_runtime_relocator+0x13d>
   140001afb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001b00:	8b 05 7e b5 00 00    	mov    eax,DWORD PTR [rip+0xb57e]        # 14000d084 <maxSections>
   140001b06:	85 c0                	test   eax,eax
   140001b08:	0f 8e 6f fe ff ff    	jle    14000197d <_pei386_runtime_relocator+0x1d>
   140001b0e:	48 8b 3d 4b c8 00 00 	mov    rdi,QWORD PTR [rip+0xc84b]        # 14000e360 <__imp_VirtualProtect>
   140001b15:	31 db                	xor    ebx,ebx
   140001b17:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140001b1e:	00 00 
   140001b20:	48 8b 05 61 b5 00 00 	mov    rax,QWORD PTR [rip+0xb561]        # 14000d088 <the_secs>
   140001b27:	48 01 d8             	add    rax,rbx
   140001b2a:	44 8b 00             	mov    r8d,DWORD PTR [rax]
   140001b2d:	45 85 c0             	test   r8d,r8d
   140001b30:	74 0d                	je     140001b3f <_pei386_runtime_relocator+0x1df>
   140001b32:	48 8b 50 10          	mov    rdx,QWORD PTR [rax+0x10]
   140001b36:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   140001b3a:	4d 89 e1             	mov    r9,r12
   140001b3d:	ff d7                	call   rdi
   140001b3f:	83 c6 01             	add    esi,0x1
   140001b42:	48 83 c3 28          	add    rbx,0x28
   140001b46:	3b 35 38 b5 00 00    	cmp    esi,DWORD PTR [rip+0xb538]        # 14000d084 <maxSections>
   140001b4c:	7c d2                	jl     140001b20 <_pei386_runtime_relocator+0x1c0>
   140001b4e:	48 89 ec             	mov    rsp,rbp
   140001b51:	5b                   	pop    rbx
   140001b52:	5e                   	pop    rsi
   140001b53:	5f                   	pop    rdi
   140001b54:	41 5c                	pop    r12
   140001b56:	41 5d                	pop    r13
   140001b58:	41 5e                	pop    r14
   140001b5a:	5d                   	pop    rbp
   140001b5b:	c3                   	ret
   140001b5c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001b60:	44 8b 0b             	mov    r9d,DWORD PTR [rbx]
   140001b63:	45 85 c9             	test   r9d,r9d
   140001b66:	75 0d                	jne    140001b75 <_pei386_runtime_relocator+0x215>
   140001b68:	44 8b 43 04          	mov    r8d,DWORD PTR [rbx+0x4]
   140001b6c:	45 85 c0             	test   r8d,r8d
   140001b6f:	0f 84 56 01 00 00    	je     140001ccb <_pei386_runtime_relocator+0x36b>
   140001b75:	4c 39 eb             	cmp    rbx,r13
   140001b78:	0f 83 ff fd ff ff    	jae    14000197d <_pei386_runtime_relocator+0x1d>
   140001b7e:	4c 8b 35 3b 8b 00 00 	mov    r14,QWORD PTR [rip+0x8b3b]        # 14000a6c0 <.refptr.__ImageBase>
   140001b85:	4c 8d 65 f8          	lea    r12,[rbp-0x8]
   140001b89:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001b90:	8b 7b 04             	mov    edi,DWORD PTR [rbx+0x4]
   140001b93:	8b 03                	mov    eax,DWORD PTR [rbx]
   140001b95:	48 83 c3 08          	add    rbx,0x8
   140001b99:	41 03 04 3e          	add    eax,DWORD PTR [r14+rdi*1]
   140001b9d:	4a 8d 0c 37          	lea    rcx,[rdi+r14*1]
   140001ba1:	89 45 f8             	mov    DWORD PTR [rbp-0x8],eax
   140001ba4:	e8 47 fc ff ff       	call   1400017f0 <mark_section_writable>
   140001ba9:	41 b8 04 00 00 00    	mov    r8d,0x4
   140001baf:	4c 89 e2             	mov    rdx,r12
   140001bb2:	4a 8d 0c 37          	lea    rcx,[rdi+r14*1]
   140001bb6:	e8 95 60 00 00       	call   140007c50 <memcpy>
   140001bbb:	4c 39 eb             	cmp    rbx,r13
   140001bbe:	72 d0                	jb     140001b90 <_pei386_runtime_relocator+0x230>
   140001bc0:	e9 3b ff ff ff       	jmp    140001b00 <_pei386_runtime_relocator+0x1a0>
   140001bc5:	0f 1f 00             	nop    DWORD PTR [rax]
   140001bc8:	41 0f b6 06          	movzx  eax,BYTE PTR [r14]
   140001bcc:	84 c0                	test   al,al
   140001bce:	0f 89 ec 00 00 00    	jns    140001cc0 <_pei386_runtime_relocator+0x360>
   140001bd4:	48 0d 00 ff ff ff    	or     rax,0xffffffffffffff00
   140001bda:	48 29 c8             	sub    rax,rcx
   140001bdd:	4c 01 c8             	add    rax,r9
   140001be0:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140001be4:	48 83 f8 80          	cmp    rax,0xffffffffffffff80
   140001be8:	0f 8c a8 00 00 00    	jl     140001c96 <_pei386_runtime_relocator+0x336>
   140001bee:	48 3d ff 00 00 00    	cmp    rax,0xff
   140001bf4:	0f 8f 9c 00 00 00    	jg     140001c96 <_pei386_runtime_relocator+0x336>
   140001bfa:	4c 89 f1             	mov    rcx,r14
   140001bfd:	4c 8d 65 f8          	lea    r12,[rbp-0x8]
   140001c01:	e8 ea fb ff ff       	call   1400017f0 <mark_section_writable>
   140001c06:	41 b8 01 00 00 00    	mov    r8d,0x1
   140001c0c:	4c 89 e2             	mov    rdx,r12
   140001c0f:	4c 89 f1             	mov    rcx,r14
   140001c12:	e8 39 60 00 00       	call   140007c50 <memcpy>
   140001c17:	e9 78 fe ff ff       	jmp    140001a94 <_pei386_runtime_relocator+0x134>
   140001c1c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001c20:	41 8b 06             	mov    eax,DWORD PTR [r14]
   140001c23:	85 c0                	test   eax,eax
   140001c25:	0f 89 85 00 00 00    	jns    140001cb0 <_pei386_runtime_relocator+0x350>
   140001c2b:	49 ba 00 00 00 00 ff 	movabs r10,0xffffffff00000000
   140001c32:	ff ff ff 
   140001c35:	4c 09 d0             	or     rax,r10
   140001c38:	48 29 c8             	sub    rax,rcx
   140001c3b:	4c 01 c8             	add    rax,r9
   140001c3e:	b9 ff ff ff ff       	mov    ecx,0xffffffff
   140001c43:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140001c47:	48 39 c8             	cmp    rax,rcx
   140001c4a:	7f 4a                	jg     140001c96 <_pei386_runtime_relocator+0x336>
   140001c4c:	48 3d 00 00 00 80    	cmp    rax,0xffffffff80000000
   140001c52:	7c 42                	jl     140001c96 <_pei386_runtime_relocator+0x336>
   140001c54:	4c 89 f1             	mov    rcx,r14
   140001c57:	4c 8d 65 f8          	lea    r12,[rbp-0x8]
   140001c5b:	e8 90 fb ff ff       	call   1400017f0 <mark_section_writable>
   140001c60:	41 b8 04 00 00 00    	mov    r8d,0x4
   140001c66:	4c 89 e2             	mov    rdx,r12
   140001c69:	4c 89 f1             	mov    rcx,r14
   140001c6c:	e8 df 5f 00 00       	call   140007c50 <memcpy>
   140001c71:	e9 1e fe ff ff       	jmp    140001a94 <_pei386_runtime_relocator+0x134>
   140001c76:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140001c7d:	00 00 00 
   140001c80:	48 29 c8             	sub    rax,rcx
   140001c83:	4c 01 c8             	add    rax,r9
   140001c86:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140001c8a:	48 3d 00 80 ff ff    	cmp    rax,0xffffffffffff8000
   140001c90:	0f 8d d5 fd ff ff    	jge    140001a6b <_pei386_runtime_relocator+0x10b>
   140001c96:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   140001c9b:	4d 89 f0             	mov    r8,r14
   140001c9e:	48 8d 0d 03 86 00 00 	lea    rcx,[rip+0x8603]        # 14000a2a8 <.rdata+0x108>
   140001ca5:	e8 e6 fa ff ff       	call   140001790 <__report_error>
   140001caa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140001cb0:	48 29 c8             	sub    rax,rcx
   140001cb3:	4c 01 c8             	add    rax,r9
   140001cb6:	eb 86                	jmp    140001c3e <_pei386_runtime_relocator+0x2de>
   140001cb8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140001cbf:	00 
   140001cc0:	48 29 c8             	sub    rax,rcx
   140001cc3:	4c 01 c8             	add    rax,r9
   140001cc6:	e9 15 ff ff ff       	jmp    140001be0 <_pei386_runtime_relocator+0x280>
   140001ccb:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   140001cce:	85 c9                	test   ecx,ecx
   140001cd0:	0f 85 32 fd ff ff    	jne    140001a08 <_pei386_runtime_relocator+0xa8>
   140001cd6:	48 83 c3 0c          	add    rbx,0xc
   140001cda:	e9 14 fd ff ff       	jmp    1400019f3 <_pei386_runtime_relocator+0x93>
   140001cdf:	48 8d 0d 92 85 00 00 	lea    rcx,[rip+0x8592]        # 14000a278 <.rdata+0xd8>
   140001ce6:	48 c7 45 f8 00 00 00 	mov    QWORD PTR [rbp-0x8],0x0
   140001ced:	00 
   140001cee:	e8 9d fa ff ff       	call   140001790 <__report_error>
   140001cf3:	48 8d 0d 46 85 00 00 	lea    rcx,[rip+0x8546]        # 14000a240 <.rdata+0xa0>
   140001cfa:	e8 91 fa ff ff       	call   140001790 <__report_error>
   140001cff:	90                   	nop

0000000140001d00 <__mingw_raise_matherr>:
   140001d00:	48 83 ec 58          	sub    rsp,0x58
   140001d04:	48 8b 05 85 b3 00 00 	mov    rax,QWORD PTR [rip+0xb385]        # 14000d090 <stUserMathErr>
   140001d0b:	48 85 c0             	test   rax,rax
   140001d0e:	74 29                	je     140001d39 <__mingw_raise_matherr+0x39>
   140001d10:	f2 0f 10 84 24 80 00 	movsd  xmm0,QWORD PTR [rsp+0x80]
   140001d17:	00 00 
   140001d19:	66 0f 14 d3          	unpcklpd xmm2,xmm3
   140001d1d:	89 4c 24 20          	mov    DWORD PTR [rsp+0x20],ecx
   140001d21:	48 8d 4c 24 20       	lea    rcx,[rsp+0x20]
   140001d26:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   140001d2b:	0f 11 54 24 30       	movups XMMWORD PTR [rsp+0x30],xmm2
   140001d30:	f2 0f 11 44 24 40    	movsd  QWORD PTR [rsp+0x40],xmm0
   140001d36:	ff d0                	call   rax
   140001d38:	90                   	nop
   140001d39:	48 83 c4 58          	add    rsp,0x58
   140001d3d:	c3                   	ret
   140001d3e:	66 90                	xchg   ax,ax

0000000140001d40 <__mingw_setusermatherr>:
   140001d40:	48 89 0d 49 b3 00 00 	mov    QWORD PTR [rip+0xb349],rcx        # 14000d090 <stUserMathErr>
   140001d47:	e9 14 5f 00 00       	jmp    140007c60 <__setusermatherr>
   140001d4c:	90                   	nop
   140001d4d:	90                   	nop
   140001d4e:	90                   	nop
   140001d4f:	90                   	nop

0000000140001d50 <_fpreset>:
   140001d50:	db e3                	fninit
   140001d52:	c3                   	ret
   140001d53:	90                   	nop
   140001d54:	90                   	nop
   140001d55:	90                   	nop
   140001d56:	90                   	nop
   140001d57:	90                   	nop
   140001d58:	90                   	nop
   140001d59:	90                   	nop
   140001d5a:	90                   	nop
   140001d5b:	90                   	nop
   140001d5c:	90                   	nop
   140001d5d:	90                   	nop
   140001d5e:	90                   	nop
   140001d5f:	90                   	nop

0000000140001d60 <__mingw_GetSectionForAddress>:
   140001d60:	48 8b 05 59 89 00 00 	mov    rax,QWORD PTR [rip+0x8959]        # 14000a6c0 <.refptr.__ImageBase>
   140001d67:	66 81 38 4d 5a       	cmp    WORD PTR [rax],0x5a4d
   140001d6c:	75 0f                	jne    140001d7d <__mingw_GetSectionForAddress+0x1d>
   140001d6e:	48 63 50 3c          	movsxd rdx,DWORD PTR [rax+0x3c]
   140001d72:	48 01 c2             	add    rdx,rax
   140001d75:	81 3a 50 45 00 00    	cmp    DWORD PTR [rdx],0x4550
   140001d7b:	74 03                	je     140001d80 <__mingw_GetSectionForAddress+0x20>
   140001d7d:	31 c0                	xor    eax,eax
   140001d7f:	c3                   	ret
   140001d80:	66 81 7a 18 0b 02    	cmp    WORD PTR [rdx+0x18],0x20b
   140001d86:	75 f5                	jne    140001d7d <__mingw_GetSectionForAddress+0x1d>
   140001d88:	44 0f b7 42 06       	movzx  r8d,WORD PTR [rdx+0x6]
   140001d8d:	66 45 85 c0          	test   r8w,r8w
   140001d91:	74 ea                	je     140001d7d <__mingw_GetSectionForAddress+0x1d>
   140001d93:	48 29 c1             	sub    rcx,rax
   140001d96:	0f b7 42 14          	movzx  eax,WORD PTR [rdx+0x14]
   140001d9a:	48 8d 44 02 18       	lea    rax,[rdx+rax*1+0x18]
   140001d9f:	41 8d 50 ff          	lea    edx,[r8-0x1]
   140001da3:	48 8d 14 92          	lea    rdx,[rdx+rdx*4]
   140001da7:	4c 8d 4c d0 28       	lea    r9,[rax+rdx*8+0x28]
   140001dac:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001db0:	44 8b 40 0c          	mov    r8d,DWORD PTR [rax+0xc]
   140001db4:	4c 89 c2             	mov    rdx,r8
   140001db7:	4c 39 c1             	cmp    rcx,r8
   140001dba:	72 08                	jb     140001dc4 <__mingw_GetSectionForAddress+0x64>
   140001dbc:	03 50 08             	add    edx,DWORD PTR [rax+0x8]
   140001dbf:	48 39 d1             	cmp    rcx,rdx
   140001dc2:	72 bb                	jb     140001d7f <__mingw_GetSectionForAddress+0x1f>
   140001dc4:	48 83 c0 28          	add    rax,0x28
   140001dc8:	4c 39 c8             	cmp    rax,r9
   140001dcb:	75 e3                	jne    140001db0 <__mingw_GetSectionForAddress+0x50>
   140001dcd:	31 c0                	xor    eax,eax
   140001dcf:	eb ae                	jmp    140001d7f <__mingw_GetSectionForAddress+0x1f>
   140001dd1:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001dd5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140001ddc:	00 00 00 00 

0000000140001de0 <__mingw_GetSectionCount>:
   140001de0:	48 8b 05 d9 88 00 00 	mov    rax,QWORD PTR [rip+0x88d9]        # 14000a6c0 <.refptr.__ImageBase>
   140001de7:	66 81 38 4d 5a       	cmp    WORD PTR [rax],0x5a4d
   140001dec:	75 0f                	jne    140001dfd <__mingw_GetSectionCount+0x1d>
   140001dee:	48 63 50 3c          	movsxd rdx,DWORD PTR [rax+0x3c]
   140001df2:	48 01 d0             	add    rax,rdx
   140001df5:	81 38 50 45 00 00    	cmp    DWORD PTR [rax],0x4550
   140001dfb:	74 03                	je     140001e00 <__mingw_GetSectionCount+0x20>
   140001dfd:	31 c0                	xor    eax,eax
   140001dff:	c3                   	ret
   140001e00:	66 81 78 18 0b 02    	cmp    WORD PTR [rax+0x18],0x20b
   140001e06:	75 f5                	jne    140001dfd <__mingw_GetSectionCount+0x1d>
   140001e08:	0f b7 40 06          	movzx  eax,WORD PTR [rax+0x6]
   140001e0c:	c3                   	ret
   140001e0d:	0f 1f 00             	nop    DWORD PTR [rax]

0000000140001e10 <_GetPEImageBase>:
   140001e10:	48 8b 05 a9 88 00 00 	mov    rax,QWORD PTR [rip+0x88a9]        # 14000a6c0 <.refptr.__ImageBase>
   140001e17:	66 81 38 4d 5a       	cmp    WORD PTR [rax],0x5a4d
   140001e1c:	75 0f                	jne    140001e2d <_GetPEImageBase+0x1d>
   140001e1e:	48 63 50 3c          	movsxd rdx,DWORD PTR [rax+0x3c]
   140001e22:	48 01 c2             	add    rdx,rax
   140001e25:	81 3a 50 45 00 00    	cmp    DWORD PTR [rdx],0x4550
   140001e2b:	74 03                	je     140001e30 <_GetPEImageBase+0x20>
   140001e2d:	31 c0                	xor    eax,eax
   140001e2f:	c3                   	ret
   140001e30:	66 81 7a 18 0b 02    	cmp    WORD PTR [rdx+0x18],0x20b
   140001e36:	ba 00 00 00 00       	mov    edx,0x0
   140001e3b:	48 0f 45 c2          	cmovne rax,rdx
   140001e3f:	c3                   	ret

0000000140001e40 <___chkstk_ms>:
   140001e40:	51                   	push   rcx
   140001e41:	50                   	push   rax
   140001e42:	48 3d 00 10 00 00    	cmp    rax,0x1000
   140001e48:	48 8d 4c 24 18       	lea    rcx,[rsp+0x18]
   140001e4d:	72 19                	jb     140001e68 <___chkstk_ms+0x28>
   140001e4f:	48 81 e9 00 10 00 00 	sub    rcx,0x1000
   140001e56:	48 83 09 00          	or     QWORD PTR [rcx],0x0
   140001e5a:	48 2d 00 10 00 00    	sub    rax,0x1000
   140001e60:	48 3d 00 10 00 00    	cmp    rax,0x1000
   140001e66:	77 e7                	ja     140001e4f <___chkstk_ms+0xf>
   140001e68:	48 29 c1             	sub    rcx,rax
   140001e6b:	48 83 09 00          	or     QWORD PTR [rcx],0x0
   140001e6f:	58                   	pop    rax
   140001e70:	59                   	pop    rcx
   140001e71:	c3                   	ret
   140001e72:	90                   	nop
   140001e73:	90                   	nop
   140001e74:	90                   	nop
   140001e75:	90                   	nop
   140001e76:	90                   	nop
   140001e77:	90                   	nop
   140001e78:	90                   	nop
   140001e79:	90                   	nop
   140001e7a:	90                   	nop
   140001e7b:	90                   	nop
   140001e7c:	90                   	nop
   140001e7d:	90                   	nop
   140001e7e:	90                   	nop
   140001e7f:	90                   	nop

0000000140001e80 <__mingw_printf>:
   140001e80:	56                   	push   rsi
   140001e81:	53                   	push   rbx
   140001e82:	48 83 ec 48          	sub    rsp,0x48
   140001e86:	48 89 cb             	mov    rbx,rcx
   140001e89:	48 8d 44 24 68       	lea    rax,[rsp+0x68]
   140001e8e:	b9 01 00 00 00       	mov    ecx,0x1
   140001e93:	48 89 54 24 68       	mov    QWORD PTR [rsp+0x68],rdx
   140001e98:	4c 89 44 24 70       	mov    QWORD PTR [rsp+0x70],r8
   140001e9d:	4c 89 4c 24 78       	mov    QWORD PTR [rsp+0x78],r9
   140001ea2:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
   140001ea7:	e8 c4 5c 00 00       	call   140007b70 <__acrt_iob_func>
   140001eac:	48 89 c1             	mov    rcx,rax
   140001eaf:	e8 fc 5d 00 00       	call   140007cb0 <_lock_file>
   140001eb4:	48 8b 74 24 38       	mov    rsi,QWORD PTR [rsp+0x38]
   140001eb9:	b9 01 00 00 00       	mov    ecx,0x1
   140001ebe:	e8 ad 5c 00 00       	call   140007b70 <__acrt_iob_func>
   140001ec3:	49 89 d9             	mov    r9,rbx
   140001ec6:	45 31 c0             	xor    r8d,r8d
   140001ec9:	b9 00 60 00 00       	mov    ecx,0x6000
   140001ece:	48 89 74 24 20       	mov    QWORD PTR [rsp+0x20],rsi
   140001ed3:	48 89 c2             	mov    rdx,rax
   140001ed6:	e8 d5 20 00 00       	call   140003fb0 <__mingw_pformat>
   140001edb:	b9 01 00 00 00       	mov    ecx,0x1
   140001ee0:	89 c3                	mov    ebx,eax
   140001ee2:	e8 89 5c 00 00       	call   140007b70 <__acrt_iob_func>
   140001ee7:	48 89 c1             	mov    rcx,rax
   140001eea:	e8 c9 5d 00 00       	call   140007cb8 <_unlock_file>
   140001eef:	89 d8                	mov    eax,ebx
   140001ef1:	48 83 c4 48          	add    rsp,0x48
   140001ef5:	5b                   	pop    rbx
   140001ef6:	5e                   	pop    rsi
   140001ef7:	c3                   	ret
   140001ef8:	90                   	nop
   140001ef9:	90                   	nop
   140001efa:	90                   	nop
   140001efb:	90                   	nop
   140001efc:	90                   	nop
   140001efd:	90                   	nop
   140001efe:	90                   	nop
   140001eff:	90                   	nop

0000000140001f00 <__pformat_cvt>:
   140001f00:	48 83 ec 78          	sub    rsp,0x78
   140001f04:	48 8b 02             	mov    rax,QWORD PTR [rdx]
   140001f07:	8b 52 08             	mov    edx,DWORD PTR [rdx+0x8]
   140001f0a:	41 89 d3             	mov    r11d,edx
   140001f0d:	48 89 44 24 60       	mov    QWORD PTR [rsp+0x60],rax
   140001f12:	41 89 ca             	mov    r10d,ecx
   140001f15:	48 89 d1             	mov    rcx,rdx
   140001f18:	89 54 24 68          	mov    DWORD PTR [rsp+0x68],edx
   140001f1c:	f3 0f 6f 44 24 60    	movdqu xmm0,XMMWORD PTR [rsp+0x60]
   140001f22:	0f 11 44 24 50       	movups XMMWORD PTR [rsp+0x50],xmm0
   140001f27:	66 41 81 e3 ff 7f    	and    r11w,0x7fff
   140001f2d:	75 71                	jne    140001fa0 <__pformat_cvt+0xa0>
   140001f2f:	48 89 c2             	mov    rdx,rax
   140001f32:	48 c1 ea 20          	shr    rdx,0x20
   140001f36:	09 d0                	or     eax,edx
   140001f38:	0f 84 92 00 00 00    	je     140001fd0 <__pformat_cvt+0xd0>
   140001f3e:	85 d2                	test   edx,edx
   140001f40:	0f 89 9a 00 00 00    	jns    140001fe0 <__pformat_cvt+0xe0>
   140001f46:	41 8d 93 c2 bf ff ff 	lea    edx,[r11-0x403e]
   140001f4d:	b8 01 00 00 00       	mov    eax,0x1
   140001f52:	0f bf d2             	movsx  edx,dx
   140001f55:	89 44 24 4c          	mov    DWORD PTR [rsp+0x4c],eax
   140001f59:	81 e1 00 80 00 00    	and    ecx,0x8000
   140001f5f:	48 8b 84 24 a0 00 00 	mov    rax,QWORD PTR [rsp+0xa0]
   140001f66:	00 
   140001f67:	89 08                	mov    DWORD PTR [rax],ecx
   140001f69:	48 8d 44 24 60       	lea    rax,[rsp+0x60]
   140001f6e:	48 8d 0d cb 70 00 00 	lea    rcx,[rip+0x70cb]        # 140009040 <fpi.0>
   140001f75:	4c 89 4c 24 30       	mov    QWORD PTR [rsp+0x30],r9
   140001f7a:	4c 8d 4c 24 4c       	lea    r9,[rsp+0x4c]
   140001f7f:	44 89 44 24 28       	mov    DWORD PTR [rsp+0x28],r8d
   140001f84:	4c 8d 44 24 50       	lea    r8,[rsp+0x50]
   140001f89:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
   140001f8e:	44 89 54 24 20       	mov    DWORD PTR [rsp+0x20],r10d
   140001f93:	e8 e8 2e 00 00       	call   140004e80 <__gdtoa>
   140001f98:	48 83 c4 78          	add    rsp,0x78
   140001f9c:	c3                   	ret
   140001f9d:	0f 1f 00             	nop    DWORD PTR [rax]
   140001fa0:	66 41 81 fb ff 7f    	cmp    r11w,0x7fff
   140001fa6:	75 9e                	jne    140001f46 <__pformat_cvt+0x46>
   140001fa8:	48 89 c2             	mov    rdx,rax
   140001fab:	48 c1 ea 20          	shr    rdx,0x20
   140001faf:	81 e2 ff ff ff 7f    	and    edx,0x7fffffff
   140001fb5:	09 c2                	or     edx,eax
   140001fb7:	74 37                	je     140001ff0 <__pformat_cvt+0xf0>
   140001fb9:	c7 44 24 4c 04 00 00 	mov    DWORD PTR [rsp+0x4c],0x4
   140001fc0:	00 
   140001fc1:	31 d2                	xor    edx,edx
   140001fc3:	31 c9                	xor    ecx,ecx
   140001fc5:	eb 98                	jmp    140001f5f <__pformat_cvt+0x5f>
   140001fc7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140001fce:	00 00 
   140001fd0:	31 c0                	xor    eax,eax
   140001fd2:	31 d2                	xor    edx,edx
   140001fd4:	e9 7c ff ff ff       	jmp    140001f55 <__pformat_cvt+0x55>
   140001fd9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001fe0:	b8 02 00 00 00       	mov    eax,0x2
   140001fe5:	ba c3 bf ff ff       	mov    edx,0xffffbfc3
   140001fea:	e9 66 ff ff ff       	jmp    140001f55 <__pformat_cvt+0x55>
   140001fef:	90                   	nop
   140001ff0:	b8 03 00 00 00       	mov    eax,0x3
   140001ff5:	31 d2                	xor    edx,edx
   140001ff7:	e9 59 ff ff ff       	jmp    140001f55 <__pformat_cvt+0x55>
   140001ffc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000140002000 <__pformat_putc>:
   140002000:	48 83 ec 28          	sub    rsp,0x28
   140002004:	49 89 d0             	mov    r8,rdx
   140002007:	8b 52 08             	mov    edx,DWORD PTR [rdx+0x8]
   14000200a:	f6 c6 40             	test   dh,0x40
   14000200d:	75 0a                	jne    140002019 <__pformat_putc+0x19>
   14000200f:	41 8b 40 24          	mov    eax,DWORD PTR [r8+0x24]
   140002013:	41 39 40 28          	cmp    DWORD PTR [r8+0x28],eax
   140002017:	7e 13                	jle    14000202c <__pformat_putc+0x2c>
   140002019:	49 8b 00             	mov    rax,QWORD PTR [r8]
   14000201c:	80 e6 20             	and    dh,0x20
   14000201f:	75 1f                	jne    140002040 <__pformat_putc+0x40>
   140002021:	49 63 50 24          	movsxd rdx,DWORD PTR [r8+0x24]
   140002025:	88 0c 10             	mov    BYTE PTR [rax+rdx*1],cl
   140002028:	41 8b 40 24          	mov    eax,DWORD PTR [r8+0x24]
   14000202c:	83 c0 01             	add    eax,0x1
   14000202f:	41 89 40 24          	mov    DWORD PTR [r8+0x24],eax
   140002033:	48 83 c4 28          	add    rsp,0x28
   140002037:	c3                   	ret
   140002038:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000203f:	00 
   140002040:	48 89 c2             	mov    rdx,rax
   140002043:	4c 89 44 24 38       	mov    QWORD PTR [rsp+0x38],r8
   140002048:	e8 5b 5b 00 00       	call   140007ba8 <fputc>
   14000204d:	4c 8b 44 24 38       	mov    r8,QWORD PTR [rsp+0x38]
   140002052:	41 8b 40 24          	mov    eax,DWORD PTR [r8+0x24]
   140002056:	83 c0 01             	add    eax,0x1
   140002059:	41 89 40 24          	mov    DWORD PTR [r8+0x24],eax
   14000205d:	48 83 c4 28          	add    rsp,0x28
   140002061:	c3                   	ret
   140002062:	0f 1f 00             	nop    DWORD PTR [rax]
   140002065:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000206c:	00 00 00 00 

0000000140002070 <__pformat_wputchars>:
   140002070:	41 54                	push   r12
   140002072:	55                   	push   rbp
   140002073:	57                   	push   rdi
   140002074:	56                   	push   rsi
   140002075:	53                   	push   rbx
   140002076:	48 83 ec 40          	sub    rsp,0x40
   14000207a:	41 8b 40 10          	mov    eax,DWORD PTR [r8+0x10]
   14000207e:	89 d7                	mov    edi,edx
   140002080:	39 c2                	cmp    edx,eax
   140002082:	89 c2                	mov    edx,eax
   140002084:	48 89 cd             	mov    rbp,rcx
   140002087:	48 c7 44 24 28 00 00 	mov    QWORD PTR [rsp+0x28],0x0
   14000208e:	00 00 
   140002090:	0f 4e d7             	cmovle edx,edi
   140002093:	85 c0                	test   eax,eax
   140002095:	41 8b 40 0c          	mov    eax,DWORD PTR [r8+0xc]
   140002099:	4c 89 c3             	mov    rbx,r8
   14000209c:	0f 49 fa             	cmovns edi,edx
   14000209f:	39 f8                	cmp    eax,edi
   1400020a1:	0f 8f ce 00 00 00    	jg     140002175 <__pformat_wputchars+0x105>
   1400020a7:	85 ff                	test   edi,edi
   1400020a9:	0f 8e 1c 01 00 00    	jle    1400021cb <__pformat_wputchars+0x15b>
   1400020af:	41 c7 40 0c ff ff ff 	mov    DWORD PTR [r8+0xc],0xffffffff
   1400020b6:	ff 
   1400020b7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   1400020be:	00 00 
   1400020c0:	0f b7 55 00          	movzx  edx,WORD PTR [rbp+0x0]
   1400020c4:	4c 8d 44 24 28       	lea    r8,[rsp+0x28]
   1400020c9:	48 8d 4c 24 30       	lea    rcx,[rsp+0x30]
   1400020ce:	e8 05 5c 00 00       	call   140007cd8 <wcrtomb>
   1400020d3:	85 c0                	test   eax,eax
   1400020d5:	0f 8e 82 00 00 00    	jle    14000215d <__pformat_wputchars+0xed>
   1400020db:	83 e8 01             	sub    eax,0x1
   1400020de:	48 83 c5 02          	add    rbp,0x2
   1400020e2:	48 8d 74 24 30       	lea    rsi,[rsp+0x30]
   1400020e7:	4c 8d 64 04 31       	lea    r12,[rsp+rax*1+0x31]
   1400020ec:	eb 17                	jmp    140002105 <__pformat_wputchars+0x95>
   1400020ee:	66 90                	xchg   ax,ax
   1400020f0:	48 63 53 24          	movsxd rdx,DWORD PTR [rbx+0x24]
   1400020f4:	88 0c 10             	mov    BYTE PTR [rax+rdx*1],cl
   1400020f7:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   1400020fa:	83 c0 01             	add    eax,0x1
   1400020fd:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140002100:	49 39 f4             	cmp    r12,rsi
   140002103:	74 36                	je     14000213b <__pformat_wputchars+0xcb>
   140002105:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140002108:	48 83 c6 01          	add    rsi,0x1
   14000210c:	f6 c6 40             	test   dh,0x40
   14000210f:	75 08                	jne    140002119 <__pformat_wputchars+0xa9>
   140002111:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002114:	39 43 28             	cmp    DWORD PTR [rbx+0x28],eax
   140002117:	7e e1                	jle    1400020fa <__pformat_wputchars+0x8a>
   140002119:	0f be 4e ff          	movsx  ecx,BYTE PTR [rsi-0x1]
   14000211d:	48 8b 03             	mov    rax,QWORD PTR [rbx]
   140002120:	80 e6 20             	and    dh,0x20
   140002123:	74 cb                	je     1400020f0 <__pformat_wputchars+0x80>
   140002125:	48 89 c2             	mov    rdx,rax
   140002128:	e8 7b 5a 00 00       	call   140007ba8 <fputc>
   14000212d:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002130:	83 c0 01             	add    eax,0x1
   140002133:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140002136:	49 39 f4             	cmp    r12,rsi
   140002139:	75 ca                	jne    140002105 <__pformat_wputchars+0x95>
   14000213b:	83 ef 01             	sub    edi,0x1
   14000213e:	75 80                	jne    1400020c0 <__pformat_wputchars+0x50>
   140002140:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140002143:	8d 50 ff             	lea    edx,[rax-0x1]
   140002146:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140002149:	85 c0                	test   eax,eax
   14000214b:	7e 1d                	jle    14000216a <__pformat_wputchars+0xfa>
   14000214d:	0f 1f 00             	nop    DWORD PTR [rax]
   140002150:	48 89 da             	mov    rdx,rbx
   140002153:	b9 20 00 00 00       	mov    ecx,0x20
   140002158:	e8 a3 fe ff ff       	call   140002000 <__pformat_putc>
   14000215d:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140002160:	8d 50 ff             	lea    edx,[rax-0x1]
   140002163:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140002166:	85 c0                	test   eax,eax
   140002168:	7f e6                	jg     140002150 <__pformat_wputchars+0xe0>
   14000216a:	48 83 c4 40          	add    rsp,0x40
   14000216e:	5b                   	pop    rbx
   14000216f:	5e                   	pop    rsi
   140002170:	5f                   	pop    rdi
   140002171:	5d                   	pop    rbp
   140002172:	41 5c                	pop    r12
   140002174:	c3                   	ret
   140002175:	29 f8                	sub    eax,edi
   140002177:	41 f6 40 09 04       	test   BYTE PTR [r8+0x9],0x4
   14000217c:	75 3a                	jne    1400021b8 <__pformat_wputchars+0x148>
   14000217e:	83 e8 01             	sub    eax,0x1
   140002181:	41 89 40 0c          	mov    DWORD PTR [r8+0xc],eax
   140002185:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000218c:	00 00 00 00 
   140002190:	48 89 da             	mov    rdx,rbx
   140002193:	b9 20 00 00 00       	mov    ecx,0x20
   140002198:	e8 63 fe ff ff       	call   140002000 <__pformat_putc>
   14000219d:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   1400021a0:	8d 50 ff             	lea    edx,[rax-0x1]
   1400021a3:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   1400021a6:	85 c0                	test   eax,eax
   1400021a8:	75 e6                	jne    140002190 <__pformat_wputchars+0x120>
   1400021aa:	85 ff                	test   edi,edi
   1400021ac:	0f 8f 0e ff ff ff    	jg     1400020c0 <__pformat_wputchars+0x50>
   1400021b2:	eb a9                	jmp    14000215d <__pformat_wputchars+0xed>
   1400021b4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400021b8:	41 89 40 0c          	mov    DWORD PTR [r8+0xc],eax
   1400021bc:	85 ff                	test   edi,edi
   1400021be:	0f 8f fc fe ff ff    	jg     1400020c0 <__pformat_wputchars+0x50>
   1400021c4:	41 83 68 0c 01       	sub    DWORD PTR [r8+0xc],0x1
   1400021c9:	eb 85                	jmp    140002150 <__pformat_wputchars+0xe0>
   1400021cb:	41 c7 40 0c fe ff ff 	mov    DWORD PTR [r8+0xc],0xfffffffe
   1400021d2:	ff 
   1400021d3:	eb 95                	jmp    14000216a <__pformat_wputchars+0xfa>
   1400021d5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400021dc:	00 00 00 00 

00000001400021e0 <__pformat_putchars>:
   1400021e0:	57                   	push   rdi
   1400021e1:	56                   	push   rsi
   1400021e2:	53                   	push   rbx
   1400021e3:	48 83 ec 20          	sub    rsp,0x20
   1400021e7:	41 8b 40 10          	mov    eax,DWORD PTR [r8+0x10]
   1400021eb:	89 c7                	mov    edi,eax
   1400021ed:	39 c2                	cmp    edx,eax
   1400021ef:	48 89 ce             	mov    rsi,rcx
   1400021f2:	4c 89 c3             	mov    rbx,r8
   1400021f5:	0f 4e fa             	cmovle edi,edx
   1400021f8:	85 c0                	test   eax,eax
   1400021fa:	41 8b 40 0c          	mov    eax,DWORD PTR [r8+0xc]
   1400021fe:	0f 48 fa             	cmovs  edi,edx
   140002201:	39 f8                	cmp    eax,edi
   140002203:	7f 63                	jg     140002268 <__pformat_putchars+0x88>
   140002205:	85 ff                	test   edi,edi
   140002207:	0f 84 f6 00 00 00    	je     140002303 <__pformat_putchars+0x123>
   14000220d:	41 c7 40 0c ff ff ff 	mov    DWORD PTR [r8+0xc],0xffffffff
   140002214:	ff 
   140002215:	8b 43 08             	mov    eax,DWORD PTR [rbx+0x8]
   140002218:	89 ff                	mov    edi,edi
   14000221a:	48 01 f7             	add    rdi,rsi
   14000221d:	eb 1d                	jmp    14000223c <__pformat_putchars+0x5c>
   14000221f:	90                   	nop
   140002220:	48 63 43 24          	movsxd rax,DWORD PTR [rbx+0x24]
   140002224:	88 0c 02             	mov    BYTE PTR [rdx+rax*1],cl
   140002227:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   14000222a:	83 c2 01             	add    edx,0x1
   14000222d:	89 53 24             	mov    DWORD PTR [rbx+0x24],edx
   140002230:	48 39 fe             	cmp    rsi,rdi
   140002233:	0f 84 80 00 00 00    	je     1400022b9 <__pformat_putchars+0xd9>
   140002239:	8b 43 08             	mov    eax,DWORD PTR [rbx+0x8]
   14000223c:	48 83 c6 01          	add    rsi,0x1
   140002240:	f6 c4 40             	test   ah,0x40
   140002243:	75 08                	jne    14000224d <__pformat_putchars+0x6d>
   140002245:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   140002248:	39 53 28             	cmp    DWORD PTR [rbx+0x28],edx
   14000224b:	7e dd                	jle    14000222a <__pformat_putchars+0x4a>
   14000224d:	0f be 4e ff          	movsx  ecx,BYTE PTR [rsi-0x1]
   140002251:	48 8b 13             	mov    rdx,QWORD PTR [rbx]
   140002254:	f6 c4 20             	test   ah,0x20
   140002257:	74 c7                	je     140002220 <__pformat_putchars+0x40>
   140002259:	e8 4a 59 00 00       	call   140007ba8 <fputc>
   14000225e:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   140002261:	eb c7                	jmp    14000222a <__pformat_putchars+0x4a>
   140002263:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140002268:	29 f8                	sub    eax,edi
   14000226a:	89 c2                	mov    edx,eax
   14000226c:	41 8b 40 08          	mov    eax,DWORD PTR [r8+0x8]
   140002270:	f6 c4 04             	test   ah,0x4
   140002273:	75 7b                	jne    1400022f0 <__pformat_putchars+0x110>
   140002275:	8d 42 ff             	lea    eax,[rdx-0x1]
   140002278:	41 89 40 0c          	mov    DWORD PTR [r8+0xc],eax
   14000227c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002280:	48 89 da             	mov    rdx,rbx
   140002283:	b9 20 00 00 00       	mov    ecx,0x20
   140002288:	e8 73 fd ff ff       	call   140002000 <__pformat_putc>
   14000228d:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140002290:	8d 50 ff             	lea    edx,[rax-0x1]
   140002293:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140002296:	85 c0                	test   eax,eax
   140002298:	75 e6                	jne    140002280 <__pformat_putchars+0xa0>
   14000229a:	85 ff                	test   edi,edi
   14000229c:	0f 85 73 ff ff ff    	jne    140002215 <__pformat_putchars+0x35>
   1400022a2:	eb 15                	jmp    1400022b9 <__pformat_putchars+0xd9>
   1400022a4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400022a8:	48 63 43 24          	movsxd rax,DWORD PTR [rbx+0x24]
   1400022ac:	c6 04 02 20          	mov    BYTE PTR [rdx+rax*1],0x20
   1400022b0:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   1400022b3:	83 c2 01             	add    edx,0x1
   1400022b6:	89 53 24             	mov    DWORD PTR [rbx+0x24],edx
   1400022b9:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   1400022bc:	8d 50 ff             	lea    edx,[rax-0x1]
   1400022bf:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   1400022c2:	85 c0                	test   eax,eax
   1400022c4:	7e 45                	jle    14000230b <__pformat_putchars+0x12b>
   1400022c6:	8b 43 08             	mov    eax,DWORD PTR [rbx+0x8]
   1400022c9:	f6 c4 40             	test   ah,0x40
   1400022cc:	75 08                	jne    1400022d6 <__pformat_putchars+0xf6>
   1400022ce:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   1400022d1:	39 53 28             	cmp    DWORD PTR [rbx+0x28],edx
   1400022d4:	7e dd                	jle    1400022b3 <__pformat_putchars+0xd3>
   1400022d6:	48 8b 13             	mov    rdx,QWORD PTR [rbx]
   1400022d9:	f6 c4 20             	test   ah,0x20
   1400022dc:	74 ca                	je     1400022a8 <__pformat_putchars+0xc8>
   1400022de:	b9 20 00 00 00       	mov    ecx,0x20
   1400022e3:	e8 c0 58 00 00       	call   140007ba8 <fputc>
   1400022e8:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   1400022eb:	eb c6                	jmp    1400022b3 <__pformat_putchars+0xd3>
   1400022ed:	0f 1f 00             	nop    DWORD PTR [rax]
   1400022f0:	41 89 50 0c          	mov    DWORD PTR [r8+0xc],edx
   1400022f4:	85 ff                	test   edi,edi
   1400022f6:	0f 85 1c ff ff ff    	jne    140002218 <__pformat_putchars+0x38>
   1400022fc:	41 83 68 0c 01       	sub    DWORD PTR [r8+0xc],0x1
   140002301:	eb c6                	jmp    1400022c9 <__pformat_putchars+0xe9>
   140002303:	41 c7 40 0c fe ff ff 	mov    DWORD PTR [r8+0xc],0xfffffffe
   14000230a:	ff 
   14000230b:	48 83 c4 20          	add    rsp,0x20
   14000230f:	5b                   	pop    rbx
   140002310:	5e                   	pop    rsi
   140002311:	5f                   	pop    rdi
   140002312:	c3                   	ret
   140002313:	66 90                	xchg   ax,ax
   140002315:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000231c:	00 00 00 00 

0000000140002320 <__pformat_puts>:
   140002320:	56                   	push   rsi
   140002321:	53                   	push   rbx
   140002322:	48 83 ec 28          	sub    rsp,0x28
   140002326:	48 8d 05 d3 7f 00 00 	lea    rax,[rip+0x7fd3]        # 14000a300 <.rdata>
   14000232d:	48 85 c9             	test   rcx,rcx
   140002330:	48 89 d6             	mov    rsi,rdx
   140002333:	8b 52 10             	mov    edx,DWORD PTR [rdx+0x10]
   140002336:	48 0f 45 c1          	cmovne rax,rcx
   14000233a:	48 89 c3             	mov    rbx,rax
   14000233d:	48 89 c1             	mov    rcx,rax
   140002340:	85 d2                	test   edx,edx
   140002342:	78 1c                	js     140002360 <__pformat_puts+0x40>
   140002344:	e8 07 58 00 00       	call   140007b50 <strnlen>
   140002349:	49 89 f0             	mov    r8,rsi
   14000234c:	89 c2                	mov    edx,eax
   14000234e:	48 89 d9             	mov    rcx,rbx
   140002351:	48 83 c4 28          	add    rsp,0x28
   140002355:	5b                   	pop    rbx
   140002356:	5e                   	pop    rsi
   140002357:	e9 84 fe ff ff       	jmp    1400021e0 <__pformat_putchars>
   14000235c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002360:	e8 e3 57 00 00       	call   140007b48 <strlen>
   140002365:	eb e2                	jmp    140002349 <__pformat_puts+0x29>
   140002367:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000236e:	00 00 

0000000140002370 <__pformat_emit_inf_or_nan>:
   140002370:	48 83 ec 38          	sub    rsp,0x38
   140002374:	45 8b 50 08          	mov    r10d,DWORD PTR [r8+0x8]
   140002378:	41 c7 40 10 ff ff ff 	mov    DWORD PTR [r8+0x10],0xffffffff
   14000237f:	ff 
   140002380:	85 c9                	test   ecx,ecx
   140002382:	74 4c                	je     1400023d0 <__pformat_emit_inf_or_nan+0x60>
   140002384:	c6 44 24 2c 2d       	mov    BYTE PTR [rsp+0x2c],0x2d
   140002389:	4c 8d 4c 24 2d       	lea    r9,[rsp+0x2d]
   14000238e:	4c 8d 5c 24 2c       	lea    r11,[rsp+0x2c]
   140002393:	41 83 e2 20          	and    r10d,0x20
   140002397:	31 c9                	xor    ecx,ecx
   140002399:	0f b6 04 0a          	movzx  eax,BYTE PTR [rdx+rcx*1]
   14000239d:	83 e0 df             	and    eax,0xffffffdf
   1400023a0:	44 09 d0             	or     eax,r10d
   1400023a3:	41 88 04 09          	mov    BYTE PTR [r9+rcx*1],al
   1400023a7:	48 83 c1 01          	add    rcx,0x1
   1400023ab:	48 83 f9 03          	cmp    rcx,0x3
   1400023af:	75 e8                	jne    140002399 <__pformat_emit_inf_or_nan+0x29>
   1400023b1:	49 8d 51 03          	lea    rdx,[r9+0x3]
   1400023b5:	4c 89 d9             	mov    rcx,r11
   1400023b8:	44 29 da             	sub    edx,r11d
   1400023bb:	e8 20 fe ff ff       	call   1400021e0 <__pformat_putchars>
   1400023c0:	90                   	nop
   1400023c1:	48 83 c4 38          	add    rsp,0x38
   1400023c5:	c3                   	ret
   1400023c6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   1400023cd:	00 00 00 
   1400023d0:	41 f7 c2 00 01 00 00 	test   r10d,0x100
   1400023d7:	74 07                	je     1400023e0 <__pformat_emit_inf_or_nan+0x70>
   1400023d9:	c6 44 24 2c 2b       	mov    BYTE PTR [rsp+0x2c],0x2b
   1400023de:	eb a9                	jmp    140002389 <__pformat_emit_inf_or_nan+0x19>
   1400023e0:	41 f6 c2 40          	test   r10b,0x40
   1400023e4:	74 0a                	je     1400023f0 <__pformat_emit_inf_or_nan+0x80>
   1400023e6:	c6 44 24 2c 20       	mov    BYTE PTR [rsp+0x2c],0x20
   1400023eb:	eb 9c                	jmp    140002389 <__pformat_emit_inf_or_nan+0x19>
   1400023ed:	0f 1f 00             	nop    DWORD PTR [rax]
   1400023f0:	4c 8d 5c 24 2c       	lea    r11,[rsp+0x2c]
   1400023f5:	4d 89 d9             	mov    r9,r11
   1400023f8:	eb 99                	jmp    140002393 <__pformat_emit_inf_or_nan+0x23>
   1400023fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000140002400 <__pformat_int.isra.0>:
   140002400:	55                   	push   rbp
   140002401:	41 57                	push   r15
   140002403:	41 56                	push   r14
   140002405:	41 55                	push   r13
   140002407:	41 54                	push   r12
   140002409:	57                   	push   rdi
   14000240a:	56                   	push   rsi
   14000240b:	53                   	push   rbx
   14000240c:	48 83 ec 28          	sub    rsp,0x28
   140002410:	48 8d 6c 24 20       	lea    rbp,[rsp+0x20]
   140002415:	31 c0                	xor    eax,eax
   140002417:	44 8b 6a 10          	mov    r13d,DWORD PTR [rdx+0x10]
   14000241b:	44 8b 42 08          	mov    r8d,DWORD PTR [rdx+0x8]
   14000241f:	45 85 ed             	test   r13d,r13d
   140002422:	41 0f 49 c5          	cmovns eax,r13d
   140002426:	48 89 d3             	mov    rbx,rdx
   140002429:	83 c0 17             	add    eax,0x17
   14000242c:	41 f7 c0 00 10 00 00 	test   r8d,0x1000
   140002433:	74 1a                	je     14000244f <__pformat_int.isra.0+0x4f>
   140002435:	89 c2                	mov    edx,eax
   140002437:	41 b9 ab aa aa aa    	mov    r9d,0xaaaaaaab
   14000243d:	49 0f af d1          	imul   rdx,r9
   140002441:	48 c1 ea 21          	shr    rdx,0x21
   140002445:	01 c2                	add    edx,eax
   140002447:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   14000244c:	0f 45 c2             	cmovne eax,edx
   14000244f:	44 8b 5b 0c          	mov    r11d,DWORD PTR [rbx+0xc]
   140002453:	ba 30 30 30 30       	mov    edx,0x30303030
   140002458:	66 0f 6e d2          	movd   xmm2,edx
   14000245c:	41 39 c3             	cmp    r11d,eax
   14000245f:	66 0f 70 c2 00       	pshufd xmm0,xmm2,0x0
   140002464:	41 0f 4d c3          	cmovge eax,r11d
   140002468:	48 83 c0 0f          	add    rax,0xf
   14000246c:	48 c1 e8 04          	shr    rax,0x4
   140002470:	48 c1 e0 04          	shl    rax,0x4
   140002474:	e8 c7 f9 ff ff       	call   140001e40 <___chkstk_ms>
   140002479:	48 29 c4             	sub    rsp,rax
   14000247c:	4c 8d 64 24 20       	lea    r12,[rsp+0x20]
   140002481:	41 f6 c0 80          	test   r8b,0x80
   140002485:	74 11                	je     140002498 <__pformat_int.isra.0+0x98>
   140002487:	48 85 c9             	test   rcx,rcx
   14000248a:	0f 88 a0 02 00 00    	js     140002730 <__pformat_int.isra.0+0x330>
   140002490:	41 80 e0 7f          	and    r8b,0x7f
   140002494:	44 89 43 08          	mov    DWORD PTR [rbx+0x8],r8d
   140002498:	48 85 c9             	test   rcx,rcx
   14000249b:	0f 84 47 03 00 00    	je     1400027e8 <__pformat_int.isra.0+0x3e8>
   1400024a1:	49 ba cd cc cc cc cc 	movabs r10,0xcccccccccccccccd
   1400024a8:	cc cc cc 
   1400024ab:	44 89 c6             	mov    esi,r8d
   1400024ae:	4d 89 e1             	mov    r9,r12
   1400024b1:	49 be 03 00 00 00 00 	movabs r14,0x8000000000000003
   1400024b8:	00 00 80 
   1400024bb:	81 e6 00 10 00 00    	and    esi,0x1000
   1400024c1:	eb 30                	jmp    1400024f3 <__pformat_int.isra.0+0xf3>
   1400024c3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400024c8:	48 89 d1             	mov    rcx,rdx
   1400024cb:	49 39 fc             	cmp    r12,rdi
   1400024ce:	74 20                	je     1400024f0 <__pformat_int.isra.0+0xf0>
   1400024d0:	85 f6                	test   esi,esi
   1400024d2:	74 1c                	je     1400024f0 <__pformat_int.isra.0+0xf0>
   1400024d4:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   1400024d9:	74 15                	je     1400024f0 <__pformat_int.isra.0+0xf0>
   1400024db:	48 89 f8             	mov    rax,rdi
   1400024de:	4c 29 e0             	sub    rax,r12
   1400024e1:	4c 21 f0             	and    rax,r14
   1400024e4:	48 83 f8 03          	cmp    rax,0x3
   1400024e8:	0f 84 52 02 00 00    	je     140002740 <__pformat_int.isra.0+0x340>
   1400024ee:	66 90                	xchg   ax,ax
   1400024f0:	49 89 f9             	mov    r9,rdi
   1400024f3:	48 89 c8             	mov    rax,rcx
   1400024f6:	49 8d 79 01          	lea    rdi,[r9+0x1]
   1400024fa:	49 f7 e2             	mul    r10
   1400024fd:	48 89 c8             	mov    rax,rcx
   140002500:	48 c1 ea 03          	shr    rdx,0x3
   140002504:	4c 8d 3c 92          	lea    r15,[rdx+rdx*4]
   140002508:	4d 01 ff             	add    r15,r15
   14000250b:	4c 29 f8             	sub    rax,r15
   14000250e:	83 c0 30             	add    eax,0x30
   140002511:	41 88 01             	mov    BYTE PTR [r9],al
   140002514:	48 83 f9 09          	cmp    rcx,0x9
   140002518:	77 ae                	ja     1400024c8 <__pformat_int.isra.0+0xc8>
   14000251a:	45 85 ed             	test   r13d,r13d
   14000251d:	0f 8e 2d 02 00 00    	jle    140002750 <__pformat_int.isra.0+0x350>
   140002523:	48 89 f8             	mov    rax,rdi
   140002526:	44 89 e9             	mov    ecx,r13d
   140002529:	4c 29 e0             	sub    rax,r12
   14000252c:	29 c1                	sub    ecx,eax
   14000252e:	85 c9                	test   ecx,ecx
   140002530:	0f 8e 92 00 00 00    	jle    1400025c8 <__pformat_int.isra.0+0x1c8>
   140002536:	44 8d 49 ff          	lea    r9d,[rcx-0x1]
   14000253a:	41 83 f9 0e          	cmp    r9d,0xe
   14000253e:	0f 8e 4b 03 00 00    	jle    14000288f <__pformat_int.isra.0+0x48f>
   140002544:	41 89 ca             	mov    r10d,ecx
   140002547:	48 89 fa             	mov    rdx,rdi
   14000254a:	66 0f 6f c8          	movdqa xmm1,xmm0
   14000254e:	41 c1 ea 04          	shr    r10d,0x4
   140002552:	44 89 d6             	mov    esi,r10d
   140002555:	48 c1 e6 04          	shl    rsi,0x4
   140002559:	48 8d 04 37          	lea    rax,[rdi+rsi*1]
   14000255d:	83 e6 10             	and    esi,0x10
   140002560:	74 0e                	je     140002570 <__pformat_int.isra.0+0x170>
   140002562:	48 8d 57 10          	lea    rdx,[rdi+0x10]
   140002566:	0f 11 07             	movups XMMWORD PTR [rdi],xmm0
   140002569:	48 39 c2             	cmp    rdx,rax
   14000256c:	74 12                	je     140002580 <__pformat_int.isra.0+0x180>
   14000256e:	66 90                	xchg   ax,ax
   140002570:	0f 11 0a             	movups XMMWORD PTR [rdx],xmm1
   140002573:	48 83 c2 20          	add    rdx,0x20
   140002577:	0f 11 4a f0          	movups XMMWORD PTR [rdx-0x10],xmm1
   14000257b:	48 39 c2             	cmp    rdx,rax
   14000257e:	75 f0                	jne    140002570 <__pformat_int.isra.0+0x170>
   140002580:	41 c1 e2 04          	shl    r10d,0x4
   140002584:	41 39 ca             	cmp    r10d,ecx
   140002587:	74 37                	je     1400025c0 <__pformat_int.isra.0+0x1c0>
   140002589:	44 89 c9             	mov    ecx,r9d
   14000258c:	44 29 d1             	sub    ecx,r10d
   14000258f:	48 8d 54 08 01       	lea    rdx,[rax+rcx*1+0x1]
   140002594:	83 e1 01             	and    ecx,0x1
   140002597:	75 17                	jne    1400025b0 <__pformat_int.isra.0+0x1b0>
   140002599:	48 83 c0 01          	add    rax,0x1
   14000259d:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   1400025a1:	48 39 d0             	cmp    rax,rdx
   1400025a4:	74 1a                	je     1400025c0 <__pformat_int.isra.0+0x1c0>
   1400025a6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   1400025ad:	00 00 00 
   1400025b0:	c6 00 30             	mov    BYTE PTR [rax],0x30
   1400025b3:	48 83 c0 02          	add    rax,0x2
   1400025b7:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   1400025bb:	48 39 d0             	cmp    rax,rdx
   1400025be:	75 f0                	jne    1400025b0 <__pformat_int.isra.0+0x1b0>
   1400025c0:	45 89 c9             	mov    r9d,r9d
   1400025c3:	4a 8d 7c 0f 01       	lea    rdi,[rdi+r9*1+0x1]
   1400025c8:	49 39 fc             	cmp    r12,rdi
   1400025cb:	0f 84 bf 01 00 00    	je     140002790 <__pformat_int.isra.0+0x390>
   1400025d1:	45 85 db             	test   r11d,r11d
   1400025d4:	7e 4a                	jle    140002620 <__pformat_int.isra.0+0x220>
   1400025d6:	48 89 f8             	mov    rax,rdi
   1400025d9:	4c 29 e0             	sub    rax,r12
   1400025dc:	41 29 c3             	sub    r11d,eax
   1400025df:	44 89 5b 0c          	mov    DWORD PTR [rbx+0xc],r11d
   1400025e3:	45 85 db             	test   r11d,r11d
   1400025e6:	7e 38                	jle    140002620 <__pformat_int.isra.0+0x220>
   1400025e8:	41 f7 c0 c0 01 00 00 	test   r8d,0x1c0
   1400025ef:	74 08                	je     1400025f9 <__pformat_int.isra.0+0x1f9>
   1400025f1:	41 83 eb 01          	sub    r11d,0x1
   1400025f5:	44 89 5b 0c          	mov    DWORD PTR [rbx+0xc],r11d
   1400025f9:	45 85 ed             	test   r13d,r13d
   1400025fc:	79 13                	jns    140002611 <__pformat_int.isra.0+0x211>
   1400025fe:	44 89 c0             	mov    eax,r8d
   140002601:	25 00 06 00 00       	and    eax,0x600
   140002606:	3d 00 02 00 00       	cmp    eax,0x200
   14000260b:	0f 84 eb 01 00 00    	je     1400027fc <__pformat_int.isra.0+0x3fc>
   140002611:	41 f7 c0 00 04 00 00 	test   r8d,0x400
   140002618:	0f 84 82 01 00 00    	je     1400027a0 <__pformat_int.isra.0+0x3a0>
   14000261e:	66 90                	xchg   ax,ax
   140002620:	41 f6 c0 80          	test   r8b,0x80
   140002624:	0f 84 ce 00 00 00    	je     1400026f8 <__pformat_int.isra.0+0x2f8>
   14000262a:	c6 07 2d             	mov    BYTE PTR [rdi],0x2d
   14000262d:	48 8d 77 01          	lea    rsi,[rdi+0x1]
   140002631:	49 39 f4             	cmp    r12,rsi
   140002634:	72 23                	jb     140002659 <__pformat_int.isra.0+0x259>
   140002636:	eb 69                	jmp    1400026a1 <__pformat_int.isra.0+0x2a1>
   140002638:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000263f:	00 
   140002640:	48 63 43 24          	movsxd rax,DWORD PTR [rbx+0x24]
   140002644:	88 0c 02             	mov    BYTE PTR [rdx+rax*1],cl
   140002647:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   14000264a:	83 c0 01             	add    eax,0x1
   14000264d:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140002650:	49 39 f4             	cmp    r12,rsi
   140002653:	74 4c                	je     1400026a1 <__pformat_int.isra.0+0x2a1>
   140002655:	44 8b 43 08          	mov    r8d,DWORD PTR [rbx+0x8]
   140002659:	48 83 ee 01          	sub    rsi,0x1
   14000265d:	41 f7 c0 00 40 00 00 	test   r8d,0x4000
   140002664:	75 08                	jne    14000266e <__pformat_int.isra.0+0x26e>
   140002666:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002669:	39 43 28             	cmp    DWORD PTR [rbx+0x28],eax
   14000266c:	7e dc                	jle    14000264a <__pformat_int.isra.0+0x24a>
   14000266e:	41 81 e0 00 20 00 00 	and    r8d,0x2000
   140002675:	0f be 0e             	movsx  ecx,BYTE PTR [rsi]
   140002678:	48 8b 13             	mov    rdx,QWORD PTR [rbx]
   14000267b:	74 c3                	je     140002640 <__pformat_int.isra.0+0x240>
   14000267d:	e8 26 55 00 00       	call   140007ba8 <fputc>
   140002682:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002685:	eb c3                	jmp    14000264a <__pformat_int.isra.0+0x24a>
   140002687:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000268e:	00 00 
   140002690:	48 63 53 24          	movsxd rdx,DWORD PTR [rbx+0x24]
   140002694:	c6 04 10 20          	mov    BYTE PTR [rax+rdx*1],0x20
   140002698:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   14000269b:	83 c0 01             	add    eax,0x1
   14000269e:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   1400026a1:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   1400026a4:	8d 50 ff             	lea    edx,[rax-0x1]
   1400026a7:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   1400026aa:	85 c0                	test   eax,eax
   1400026ac:	7e 32                	jle    1400026e0 <__pformat_int.isra.0+0x2e0>
   1400026ae:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   1400026b1:	f6 c6 40             	test   dh,0x40
   1400026b4:	75 08                	jne    1400026be <__pformat_int.isra.0+0x2be>
   1400026b6:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   1400026b9:	39 43 28             	cmp    DWORD PTR [rbx+0x28],eax
   1400026bc:	7e dd                	jle    14000269b <__pformat_int.isra.0+0x29b>
   1400026be:	48 8b 03             	mov    rax,QWORD PTR [rbx]
   1400026c1:	80 e6 20             	and    dh,0x20
   1400026c4:	74 ca                	je     140002690 <__pformat_int.isra.0+0x290>
   1400026c6:	48 89 c2             	mov    rdx,rax
   1400026c9:	b9 20 00 00 00       	mov    ecx,0x20
   1400026ce:	e8 d5 54 00 00       	call   140007ba8 <fputc>
   1400026d3:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   1400026d6:	eb c3                	jmp    14000269b <__pformat_int.isra.0+0x29b>
   1400026d8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400026df:	00 
   1400026e0:	48 8d 65 08          	lea    rsp,[rbp+0x8]
   1400026e4:	5b                   	pop    rbx
   1400026e5:	5e                   	pop    rsi
   1400026e6:	5f                   	pop    rdi
   1400026e7:	41 5c                	pop    r12
   1400026e9:	41 5d                	pop    r13
   1400026eb:	41 5e                	pop    r14
   1400026ed:	41 5f                	pop    r15
   1400026ef:	5d                   	pop    rbp
   1400026f0:	c3                   	ret
   1400026f1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400026f8:	41 f7 c0 00 01 00 00 	test   r8d,0x100
   1400026ff:	74 0f                	je     140002710 <__pformat_int.isra.0+0x310>
   140002701:	c6 07 2b             	mov    BYTE PTR [rdi],0x2b
   140002704:	48 8d 77 01          	lea    rsi,[rdi+0x1]
   140002708:	e9 24 ff ff ff       	jmp    140002631 <__pformat_int.isra.0+0x231>
   14000270d:	0f 1f 00             	nop    DWORD PTR [rax]
   140002710:	48 89 fe             	mov    rsi,rdi
   140002713:	41 f6 c0 40          	test   r8b,0x40
   140002717:	0f 84 14 ff ff ff    	je     140002631 <__pformat_int.isra.0+0x231>
   14000271d:	c6 07 20             	mov    BYTE PTR [rdi],0x20
   140002720:	48 83 c6 01          	add    rsi,0x1
   140002724:	e9 08 ff ff ff       	jmp    140002631 <__pformat_int.isra.0+0x231>
   140002729:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002730:	48 f7 d9             	neg    rcx
   140002733:	e9 69 fd ff ff       	jmp    1400024a1 <__pformat_int.isra.0+0xa1>
   140002738:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000273f:	00 
   140002740:	41 c6 41 01 2c       	mov    BYTE PTR [r9+0x1],0x2c
   140002745:	49 83 c1 02          	add    r9,0x2
   140002749:	e9 a5 fd ff ff       	jmp    1400024f3 <__pformat_int.isra.0+0xf3>
   14000274e:	66 90                	xchg   ax,ax
   140002750:	49 39 fc             	cmp    r12,rdi
   140002753:	0f 85 78 fe ff ff    	jne    1400025d1 <__pformat_int.isra.0+0x1d1>
   140002759:	45 85 ed             	test   r13d,r13d
   14000275c:	75 32                	jne    140002790 <__pformat_int.isra.0+0x390>
   14000275e:	45 85 db             	test   r11d,r11d
   140002761:	0f 8e b9 fe ff ff    	jle    140002620 <__pformat_int.isra.0+0x220>
   140002767:	44 89 5b 0c          	mov    DWORD PTR [rbx+0xc],r11d
   14000276b:	41 f7 c0 c0 01 00 00 	test   r8d,0x1c0
   140002772:	0f 85 0a 01 00 00    	jne    140002882 <__pformat_int.isra.0+0x482>
   140002778:	41 f7 c0 00 04 00 00 	test   r8d,0x400
   14000277f:	0f 85 9b fe ff ff    	jne    140002620 <__pformat_int.isra.0+0x220>
   140002785:	83 6b 0c 01          	sub    DWORD PTR [rbx+0xc],0x1
   140002789:	eb 35                	jmp    1400027c0 <__pformat_int.isra.0+0x3c0>
   14000278b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140002790:	c6 07 30             	mov    BYTE PTR [rdi],0x30
   140002793:	48 83 c7 01          	add    rdi,0x1
   140002797:	e9 35 fe ff ff       	jmp    1400025d1 <__pformat_int.isra.0+0x1d1>
   14000279c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400027a0:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   1400027a3:	8d 50 ff             	lea    edx,[rax-0x1]
   1400027a6:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   1400027a9:	85 c0                	test   eax,eax
   1400027ab:	0f 8e 6f fe ff ff    	jle    140002620 <__pformat_int.isra.0+0x220>
   1400027b1:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400027b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400027bc:	00 00 00 00 
   1400027c0:	48 89 da             	mov    rdx,rbx
   1400027c3:	b9 20 00 00 00       	mov    ecx,0x20
   1400027c8:	e8 33 f8 ff ff       	call   140002000 <__pformat_putc>
   1400027cd:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   1400027d0:	8d 50 ff             	lea    edx,[rax-0x1]
   1400027d3:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   1400027d6:	85 c0                	test   eax,eax
   1400027d8:	7f e6                	jg     1400027c0 <__pformat_int.isra.0+0x3c0>
   1400027da:	44 8b 43 08          	mov    r8d,DWORD PTR [rbx+0x8]
   1400027de:	e9 3d fe ff ff       	jmp    140002620 <__pformat_int.isra.0+0x220>
   1400027e3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400027e8:	4c 89 e7             	mov    rdi,r12
   1400027eb:	44 89 e9             	mov    ecx,r13d
   1400027ee:	45 85 ed             	test   r13d,r13d
   1400027f1:	0f 8f 3f fd ff ff    	jg     140002536 <__pformat_int.isra.0+0x136>
   1400027f7:	e9 5d ff ff ff       	jmp    140002759 <__pformat_int.isra.0+0x359>
   1400027fc:	44 8b 4b 0c          	mov    r9d,DWORD PTR [rbx+0xc]
   140002800:	41 8d 49 ff          	lea    ecx,[r9-0x1]
   140002804:	89 4b 0c             	mov    DWORD PTR [rbx+0xc],ecx
   140002807:	45 85 c9             	test   r9d,r9d
   14000280a:	0f 8e 10 fe ff ff    	jle    140002620 <__pformat_int.isra.0+0x220>
   140002810:	83 f9 0e             	cmp    ecx,0xe
   140002813:	0f 86 81 00 00 00    	jbe    14000289a <__pformat_int.isra.0+0x49a>
   140002819:	45 89 ca             	mov    r10d,r9d
   14000281c:	48 89 fa             	mov    rdx,rdi
   14000281f:	41 c1 ea 04          	shr    r10d,0x4
   140002823:	45 89 d3             	mov    r11d,r10d
   140002826:	49 c1 e3 04          	shl    r11,0x4
   14000282a:	49 8d 04 3b          	lea    rax,[r11+rdi*1]
   14000282e:	41 83 e3 10          	and    r11d,0x10
   140002832:	74 0c                	je     140002840 <__pformat_int.isra.0+0x440>
   140002834:	48 8d 57 10          	lea    rdx,[rdi+0x10]
   140002838:	0f 11 07             	movups XMMWORD PTR [rdi],xmm0
   14000283b:	48 39 d0             	cmp    rax,rdx
   14000283e:	74 10                	je     140002850 <__pformat_int.isra.0+0x450>
   140002840:	0f 11 02             	movups XMMWORD PTR [rdx],xmm0
   140002843:	48 83 c2 20          	add    rdx,0x20
   140002847:	0f 11 42 f0          	movups XMMWORD PTR [rdx-0x10],xmm0
   14000284b:	48 39 d0             	cmp    rax,rdx
   14000284e:	75 f0                	jne    140002840 <__pformat_int.isra.0+0x440>
   140002850:	41 c1 e2 04          	shl    r10d,0x4
   140002854:	45 39 ca             	cmp    r10d,r9d
   140002857:	74 17                	je     140002870 <__pformat_int.isra.0+0x470>
   140002859:	44 29 d1             	sub    ecx,r10d
   14000285c:	8d 4c 01 01          	lea    ecx,[rcx+rax*1+0x1]
   140002860:	48 83 c0 01          	add    rax,0x1
   140002864:	89 ca                	mov    edx,ecx
   140002866:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   14000286a:	29 c2                	sub    edx,eax
   14000286c:	85 d2                	test   edx,edx
   14000286e:	7f f0                	jg     140002860 <__pformat_int.isra.0+0x460>
   140002870:	45 89 c9             	mov    r9d,r9d
   140002873:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   14000287a:	4c 01 cf             	add    rdi,r9
   14000287d:	e9 9e fd ff ff       	jmp    140002620 <__pformat_int.isra.0+0x220>
   140002882:	41 83 eb 01          	sub    r11d,0x1
   140002886:	44 89 5b 0c          	mov    DWORD PTR [rbx+0xc],r11d
   14000288a:	e9 82 fd ff ff       	jmp    140002611 <__pformat_int.isra.0+0x211>
   14000288f:	44 89 c9             	mov    ecx,r9d
   140002892:	48 89 f8             	mov    rax,rdi
   140002895:	e9 f5 fc ff ff       	jmp    14000258f <__pformat_int.isra.0+0x18f>
   14000289a:	48 89 f8             	mov    rax,rdi
   14000289d:	eb bd                	jmp    14000285c <__pformat_int.isra.0+0x45c>
   14000289f:	90                   	nop

00000001400028a0 <__pformat_xint.isra.0>:
   1400028a0:	55                   	push   rbp
   1400028a1:	41 57                	push   r15
   1400028a3:	41 56                	push   r14
   1400028a5:	41 55                	push   r13
   1400028a7:	41 54                	push   r12
   1400028a9:	57                   	push   rdi
   1400028aa:	56                   	push   rsi
   1400028ab:	53                   	push   rbx
   1400028ac:	48 83 ec 38          	sub    rsp,0x38
   1400028b0:	48 8d 6c 24 30       	lea    rbp,[rsp+0x30]
   1400028b5:	b8 30 30 30 30       	mov    eax,0x30303030
   1400028ba:	66 0f 6e d0          	movd   xmm2,eax
   1400028be:	66 0f 70 c2 00       	pshufd xmm0,xmm2,0x0
   1400028c3:	41 89 cb             	mov    r11d,ecx
   1400028c6:	49 89 d1             	mov    r9,rdx
   1400028c9:	4c 89 c3             	mov    rbx,r8
   1400028cc:	83 f9 62             	cmp    ecx,0x62
   1400028cf:	0f 84 9b 05 00 00    	je     140002e70 <__pformat_xint.isra.0+0x5d0>
   1400028d5:	83 f9 6f             	cmp    ecx,0x6f
   1400028d8:	74 5e                	je     140002938 <__pformat_xint.isra.0+0x98>
   1400028da:	83 f9 42             	cmp    ecx,0x42
   1400028dd:	0f 84 bd 01 00 00    	je     140002aa0 <__pformat_xint.isra.0+0x200>
   1400028e3:	45 8b 68 10          	mov    r13d,DWORD PTR [r8+0x10]
   1400028e7:	31 c0                	xor    eax,eax
   1400028e9:	45 8b 60 08          	mov    r12d,DWORD PTR [r8+0x8]
   1400028ed:	45 85 ed             	test   r13d,r13d
   1400028f0:	44 89 e2             	mov    edx,r12d
   1400028f3:	41 0f 49 c5          	cmovns eax,r13d
   1400028f7:	83 c0 12             	add    eax,0x12
   1400028fa:	41 f7 c4 00 10 00 00 	test   r12d,0x1000
   140002901:	0f 85 41 03 00 00    	jne    140002c48 <__pformat_xint.isra.0+0x3a8>
   140002907:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   14000290a:	39 c7                	cmp    edi,eax
   14000290c:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   14000290f:	0f 4d c7             	cmovge eax,edi
   140002912:	48 83 c0 0f          	add    rax,0xf
   140002916:	48 c1 e8 04          	shr    rax,0x4
   14000291a:	48 c1 e0 04          	shl    rax,0x4
   14000291e:	e8 1d f5 ff ff       	call   140001e40 <___chkstk_ms>
   140002923:	b9 04 00 00 00       	mov    ecx,0x4
   140002928:	48 29 c4             	sub    rsp,rax
   14000292b:	48 8d 7c 24 20       	lea    rdi,[rsp+0x20]
   140002930:	e9 5b 03 00 00       	jmp    140002c90 <__pformat_xint.isra.0+0x3f0>
   140002935:	0f 1f 00             	nop    DWORD PTR [rax]
   140002938:	45 8b 68 10          	mov    r13d,DWORD PTR [r8+0x10]
   14000293c:	31 c0                	xor    eax,eax
   14000293e:	45 8b 60 08          	mov    r12d,DWORD PTR [r8+0x8]
   140002942:	45 85 ed             	test   r13d,r13d
   140002945:	44 89 e2             	mov    edx,r12d
   140002948:	41 0f 49 c5          	cmovns eax,r13d
   14000294c:	83 c0 18             	add    eax,0x18
   14000294f:	41 f7 c4 00 10 00 00 	test   r12d,0x1000
   140002956:	0f 85 24 01 00 00    	jne    140002a80 <__pformat_xint.isra.0+0x1e0>
   14000295c:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   14000295f:	39 c7                	cmp    edi,eax
   140002961:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   140002964:	0f 4d c7             	cmovge eax,edi
   140002967:	48 83 c0 0f          	add    rax,0xf
   14000296b:	48 c1 e8 04          	shr    rax,0x4
   14000296f:	48 c1 e0 04          	shl    rax,0x4
   140002973:	e8 c8 f4 ff ff       	call   140001e40 <___chkstk_ms>
   140002978:	b9 03 00 00 00       	mov    ecx,0x3
   14000297d:	48 29 c4             	sub    rsp,rax
   140002980:	48 8d 7c 24 20       	lea    rdi,[rsp+0x20]
   140002985:	41 b8 07 00 00 00    	mov    r8d,0x7
   14000298b:	4d 85 c9             	test   r9,r9
   14000298e:	0f 84 62 07 00 00    	je     1400030f6 <__pformat_xint.isra.0+0x856>
   140002994:	45 89 da             	mov    r10d,r11d
   140002997:	48 89 fe             	mov    rsi,rdi
   14000299a:	41 83 e2 20          	and    r10d,0x20
   14000299e:	90                   	nop
   14000299f:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400029a6:	00 00 00 00 
   1400029aa:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400029b1:	00 00 00 00 
   1400029b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400029bc:	00 00 00 00 
   1400029c0:	44 89 c0             	mov    eax,r8d
   1400029c3:	49 89 f6             	mov    r14,rsi
   1400029c6:	48 83 c6 01          	add    rsi,0x1
   1400029ca:	44 21 c8             	and    eax,r9d
   1400029cd:	44 8d 78 30          	lea    r15d,[rax+0x30]
   1400029d1:	83 c0 37             	add    eax,0x37
   1400029d4:	44 09 d0             	or     eax,r10d
   1400029d7:	41 80 ff 39          	cmp    r15b,0x39
   1400029db:	41 0f 46 c7          	cmovbe eax,r15d
   1400029df:	49 d3 e9             	shr    r9,cl
   1400029e2:	88 46 ff             	mov    BYTE PTR [rsi-0x1],al
   1400029e5:	4d 85 c9             	test   r9,r9
   1400029e8:	75 d6                	jne    1400029c0 <__pformat_xint.isra.0+0x120>
   1400029ea:	48 39 fe             	cmp    rsi,rdi
   1400029ed:	0f 84 ed 04 00 00    	je     140002ee0 <__pformat_xint.isra.0+0x640>
   1400029f3:	45 85 ed             	test   r13d,r13d
   1400029f6:	0f 8e 44 04 00 00    	jle    140002e40 <__pformat_xint.isra.0+0x5a0>
   1400029fc:	49 89 f0             	mov    r8,rsi
   1400029ff:	44 89 e9             	mov    ecx,r13d
   140002a02:	49 29 f8             	sub    r8,rdi
   140002a05:	44 29 c1             	sub    ecx,r8d
   140002a08:	85 c9                	test   ecx,ecx
   140002a0a:	0f 8f 30 01 00 00    	jg     140002b40 <__pformat_xint.isra.0+0x2a0>
   140002a10:	44 89 e0             	mov    eax,r12d
   140002a13:	25 00 08 00 00       	and    eax,0x800
   140002a18:	41 83 fb 6f          	cmp    r11d,0x6f
   140002a1c:	0f 84 9a 05 00 00    	je     140002fbc <__pformat_xint.isra.0+0x71c>
   140002a22:	44 3b 45 fc          	cmp    r8d,DWORD PTR [rbp-0x4]
   140002a26:	0f 8d 4c 05 00 00    	jge    140002f78 <__pformat_xint.isra.0+0x6d8>
   140002a2c:	44 8b 75 fc          	mov    r14d,DWORD PTR [rbp-0x4]
   140002a30:	45 29 c6             	sub    r14d,r8d
   140002a33:	44 89 73 0c          	mov    DWORD PTR [rbx+0xc],r14d
   140002a37:	85 c0                	test   eax,eax
   140002a39:	0f 84 a9 02 00 00    	je     140002ce8 <__pformat_xint.isra.0+0x448>
   140002a3f:	41 83 ee 02          	sub    r14d,0x2
   140002a43:	45 85 f6             	test   r14d,r14d
   140002a46:	0f 8e dd 03 00 00    	jle    140002e29 <__pformat_xint.isra.0+0x589>
   140002a4c:	44 88 1e             	mov    BYTE PTR [rsi],r11b
   140002a4f:	48 89 f0             	mov    rax,rsi
   140002a52:	48 83 c6 02          	add    rsi,0x2
   140002a56:	41 81 e4 00 04 00 00 	and    r12d,0x400
   140002a5d:	c6 40 01 30          	mov    BYTE PTR [rax+0x1],0x30
   140002a61:	0f 84 8a 02 00 00    	je     140002cf1 <__pformat_xint.isra.0+0x451>
   140002a67:	45 8d 6e ff          	lea    r13d,[r14-0x1]
   140002a6b:	48 39 f7             	cmp    rdi,rsi
   140002a6e:	0f 82 d4 02 00 00    	jb     140002d48 <__pformat_xint.isra.0+0x4a8>
   140002a74:	e9 2c 03 00 00       	jmp    140002da5 <__pformat_xint.isra.0+0x505>
   140002a79:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002a80:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   140002a85:	0f 85 27 05 00 00    	jne    140002fb2 <__pformat_xint.isra.0+0x712>
   140002a8b:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   140002a8e:	39 f8                	cmp    eax,edi
   140002a90:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   140002a93:	0f 4c c7             	cmovl  eax,edi
   140002a96:	e9 cc fe ff ff       	jmp    140002967 <__pformat_xint.isra.0+0xc7>
   140002a9b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140002aa0:	45 8b 68 10          	mov    r13d,DWORD PTR [r8+0x10]
   140002aa4:	31 c0                	xor    eax,eax
   140002aa6:	45 8b 60 08          	mov    r12d,DWORD PTR [r8+0x8]
   140002aaa:	45 85 ed             	test   r13d,r13d
   140002aad:	44 89 e2             	mov    edx,r12d
   140002ab0:	41 0f 49 c5          	cmovns eax,r13d
   140002ab4:	83 c0 42             	add    eax,0x42
   140002ab7:	41 f7 c4 00 10 00 00 	test   r12d,0x1000
   140002abe:	0f 84 d7 03 00 00    	je     140002e9b <__pformat_xint.isra.0+0x5fb>
   140002ac4:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   140002ac9:	0f 84 e6 05 00 00    	je     1400030b5 <__pformat_xint.isra.0+0x815>
   140002acf:	b9 01 00 00 00       	mov    ecx,0x1
   140002ad4:	41 89 c0             	mov    r8d,eax
   140002ad7:	41 ba ab aa aa aa    	mov    r10d,0xaaaaaaab
   140002add:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   140002ae0:	4d 0f af c2          	imul   r8,r10
   140002ae4:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   140002ae7:	49 c1 e8 21          	shr    r8,0x21
   140002aeb:	44 01 c0             	add    eax,r8d
   140002aee:	39 f8                	cmp    eax,edi
   140002af0:	0f 4c c7             	cmovl  eax,edi
   140002af3:	48 83 c0 0f          	add    rax,0xf
   140002af7:	48 c1 e8 04          	shr    rax,0x4
   140002afb:	48 c1 e0 04          	shl    rax,0x4
   140002aff:	e8 3c f3 ff ff       	call   140001e40 <___chkstk_ms>
   140002b04:	48 29 c4             	sub    rsp,rax
   140002b07:	48 8d 7c 24 20       	lea    rdi,[rsp+0x20]
   140002b0c:	41 83 fb 62          	cmp    r11d,0x62
   140002b10:	0f 85 66 01 00 00    	jne    140002c7c <__pformat_xint.isra.0+0x3dc>
   140002b16:	41 b8 01 00 00 00    	mov    r8d,0x1
   140002b1c:	4d 85 c9             	test   r9,r9
   140002b1f:	0f 85 6f fe ff ff    	jne    140002994 <__pformat_xint.isra.0+0xf4>
   140002b25:	44 89 e2             	mov    edx,r12d
   140002b28:	48 89 fe             	mov    rsi,rdi
   140002b2b:	44 89 e9             	mov    ecx,r13d
   140002b2e:	80 e6 f7             	and    dh,0xf7
   140002b31:	89 53 08             	mov    DWORD PTR [rbx+0x8],edx
   140002b34:	45 85 ed             	test   r13d,r13d
   140002b37:	0f 8e a0 05 00 00    	jle    1400030dd <__pformat_xint.isra.0+0x83d>
   140002b3d:	0f 1f 00             	nop    DWORD PTR [rax]
   140002b40:	44 8d 41 ff          	lea    r8d,[rcx-0x1]
   140002b44:	41 83 f8 0e          	cmp    r8d,0xe
   140002b48:	0f 8e c7 05 00 00    	jle    140003115 <__pformat_xint.isra.0+0x875>
   140002b4e:	41 89 c9             	mov    r9d,ecx
   140002b51:	48 89 f2             	mov    rdx,rsi
   140002b54:	66 0f 6f c8          	movdqa xmm1,xmm0
   140002b58:	41 c1 e9 04          	shr    r9d,0x4
   140002b5c:	45 89 ca             	mov    r10d,r9d
   140002b5f:	49 c1 e2 04          	shl    r10,0x4
   140002b63:	49 8d 04 32          	lea    rax,[r10+rsi*1]
   140002b67:	41 83 e2 10          	and    r10d,0x10
   140002b6b:	74 13                	je     140002b80 <__pformat_xint.isra.0+0x2e0>
   140002b6d:	48 8d 56 10          	lea    rdx,[rsi+0x10]
   140002b71:	0f 11 06             	movups XMMWORD PTR [rsi],xmm0
   140002b74:	48 39 c2             	cmp    rdx,rax
   140002b77:	74 17                	je     140002b90 <__pformat_xint.isra.0+0x2f0>
   140002b79:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002b80:	0f 11 0a             	movups XMMWORD PTR [rdx],xmm1
   140002b83:	48 83 c2 20          	add    rdx,0x20
   140002b87:	0f 11 4a f0          	movups XMMWORD PTR [rdx-0x10],xmm1
   140002b8b:	48 39 c2             	cmp    rdx,rax
   140002b8e:	75 f0                	jne    140002b80 <__pformat_xint.isra.0+0x2e0>
   140002b90:	41 c1 e1 04          	shl    r9d,0x4
   140002b94:	41 39 c9             	cmp    r9d,ecx
   140002b97:	74 37                	je     140002bd0 <__pformat_xint.isra.0+0x330>
   140002b99:	44 89 c1             	mov    ecx,r8d
   140002b9c:	44 29 c9             	sub    ecx,r9d
   140002b9f:	48 8d 54 08 01       	lea    rdx,[rax+rcx*1+0x1]
   140002ba4:	83 e1 01             	and    ecx,0x1
   140002ba7:	75 17                	jne    140002bc0 <__pformat_xint.isra.0+0x320>
   140002ba9:	48 83 c0 01          	add    rax,0x1
   140002bad:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   140002bb1:	48 39 c2             	cmp    rdx,rax
   140002bb4:	74 1a                	je     140002bd0 <__pformat_xint.isra.0+0x330>
   140002bb6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140002bbd:	00 00 00 
   140002bc0:	c6 00 30             	mov    BYTE PTR [rax],0x30
   140002bc3:	48 83 c0 02          	add    rax,0x2
   140002bc7:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   140002bcb:	48 39 c2             	cmp    rdx,rax
   140002bce:	75 f0                	jne    140002bc0 <__pformat_xint.isra.0+0x320>
   140002bd0:	45 89 c0             	mov    r8d,r8d
   140002bd3:	4a 8d 74 06 01       	lea    rsi,[rsi+r8*1+0x1]
   140002bd8:	48 39 fe             	cmp    rsi,rdi
   140002bdb:	0f 84 5f 03 00 00    	je     140002f40 <__pformat_xint.isra.0+0x6a0>
   140002be1:	48 89 f0             	mov    rax,rsi
   140002be4:	48 29 f8             	sub    rax,rdi
   140002be7:	3b 45 fc             	cmp    eax,DWORD PTR [rbp-0x4]
   140002bea:	0f 8c 00 02 00 00    	jl     140002df0 <__pformat_xint.isra.0+0x550>
   140002bf0:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   140002bf7:	41 83 fb 6f          	cmp    r11d,0x6f
   140002bfb:	0f 84 56 03 00 00    	je     140002f57 <__pformat_xint.isra.0+0x6b7>
   140002c01:	44 8b 63 08          	mov    r12d,DWORD PTR [rbx+0x8]
   140002c05:	44 89 e0             	mov    eax,r12d
   140002c08:	44 89 e2             	mov    edx,r12d
   140002c0b:	25 00 08 00 00       	and    eax,0x800
   140002c10:	85 c0                	test   eax,eax
   140002c12:	0f 84 08 03 00 00    	je     140002f20 <__pformat_xint.isra.0+0x680>
   140002c18:	44 88 1e             	mov    BYTE PTR [rsi],r11b
   140002c1b:	48 8d 46 02          	lea    rax,[rsi+0x2]
   140002c1f:	41 be ff ff ff ff    	mov    r14d,0xffffffff
   140002c25:	c6 46 01 30          	mov    BYTE PTR [rsi+0x1],0x30
   140002c29:	48 39 c7             	cmp    rdi,rax
   140002c2c:	0f 83 a3 01 00 00    	jae    140002dd5 <__pformat_xint.isra.0+0x535>
   140002c32:	45 8d 6e ff          	lea    r13d,[r14-0x1]
   140002c36:	44 89 e2             	mov    edx,r12d
   140002c39:	48 89 c6             	mov    rsi,rax
   140002c3c:	e9 07 01 00 00       	jmp    140002d48 <__pformat_xint.isra.0+0x4a8>
   140002c41:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002c48:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   140002c4d:	0f 85 55 03 00 00    	jne    140002fa8 <__pformat_xint.isra.0+0x708>
   140002c53:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   140002c56:	39 f8                	cmp    eax,edi
   140002c58:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   140002c5b:	0f 4c c7             	cmovl  eax,edi
   140002c5e:	48 83 c0 0f          	add    rax,0xf
   140002c62:	48 c1 e8 04          	shr    rax,0x4
   140002c66:	48 c1 e0 04          	shl    rax,0x4
   140002c6a:	e8 d1 f1 ff ff       	call   140001e40 <___chkstk_ms>
   140002c6f:	b9 04 00 00 00       	mov    ecx,0x4
   140002c74:	48 29 c4             	sub    rsp,rax
   140002c77:	48 8d 7c 24 20       	lea    rdi,[rsp+0x20]
   140002c7c:	41 83 fb 6f          	cmp    r11d,0x6f
   140002c80:	0f 84 ff fc ff ff    	je     140002985 <__pformat_xint.isra.0+0xe5>
   140002c86:	41 83 fb 42          	cmp    r11d,0x42
   140002c8a:	0f 84 86 fe ff ff    	je     140002b16 <__pformat_xint.isra.0+0x276>
   140002c90:	41 b8 0f 00 00 00    	mov    r8d,0xf
   140002c96:	4d 85 c9             	test   r9,r9
   140002c99:	0f 85 f5 fc ff ff    	jne    140002994 <__pformat_xint.isra.0+0xf4>
   140002c9f:	e9 81 fe ff ff       	jmp    140002b25 <__pformat_xint.isra.0+0x285>
   140002ca4:	85 c0                	test   eax,eax
   140002ca6:	0f 85 d8 02 00 00    	jne    140002f84 <__pformat_xint.isra.0+0x6e4>
   140002cac:	48 89 f0             	mov    rax,rsi
   140002caf:	48 29 f8             	sub    rax,rdi
   140002cb2:	3b 45 fc             	cmp    eax,DWORD PTR [rbp-0x4]
   140002cb5:	0f 8d 95 02 00 00    	jge    140002f50 <__pformat_xint.isra.0+0x6b0>
   140002cbb:	44 8b 75 fc          	mov    r14d,DWORD PTR [rbp-0x4]
   140002cbf:	44 89 e2             	mov    edx,r12d
   140002cc2:	41 29 c6             	sub    r14d,eax
   140002cc5:	44 89 73 0c          	mov    DWORD PTR [rbx+0xc],r14d
   140002cc9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002cd0:	45 85 ed             	test   r13d,r13d
   140002cd3:	79 13                	jns    140002ce8 <__pformat_xint.isra.0+0x448>
   140002cd5:	44 89 e0             	mov    eax,r12d
   140002cd8:	25 00 06 00 00       	and    eax,0x600
   140002cdd:	3d 00 02 00 00       	cmp    eax,0x200
   140002ce2:	0f 84 11 03 00 00    	je     140002ff9 <__pformat_xint.isra.0+0x759>
   140002ce8:	f6 c6 04             	test   dh,0x4
   140002ceb:	0f 85 76 fd ff ff    	jne    140002a67 <__pformat_xint.isra.0+0x1c7>
   140002cf1:	41 83 ee 01          	sub    r14d,0x1
   140002cf5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002cfc:	00 00 00 00 
   140002d00:	48 89 da             	mov    rdx,rbx
   140002d03:	b9 20 00 00 00       	mov    ecx,0x20
   140002d08:	e8 f3 f2 ff ff       	call   140002000 <__pformat_putc>
   140002d0d:	41 83 ee 01          	sub    r14d,0x1
   140002d11:	73 ed                	jae    140002d00 <__pformat_xint.isra.0+0x460>
   140002d13:	48 39 f7             	cmp    rdi,rsi
   140002d16:	0f 83 b9 00 00 00    	jae    140002dd5 <__pformat_xint.isra.0+0x535>
   140002d1c:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140002d1f:	41 bd fe ff ff ff    	mov    r13d,0xfffffffe
   140002d25:	eb 21                	jmp    140002d48 <__pformat_xint.isra.0+0x4a8>
   140002d27:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140002d2e:	00 00 
   140002d30:	48 63 53 24          	movsxd rdx,DWORD PTR [rbx+0x24]
   140002d34:	88 0c 10             	mov    BYTE PTR [rax+rdx*1],cl
   140002d37:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002d3a:	83 c0 01             	add    eax,0x1
   140002d3d:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140002d40:	48 39 f7             	cmp    rdi,rsi
   140002d43:	73 35                	jae    140002d7a <__pformat_xint.isra.0+0x4da>
   140002d45:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140002d48:	48 83 ee 01          	sub    rsi,0x1
   140002d4c:	f6 c6 40             	test   dh,0x40
   140002d4f:	75 08                	jne    140002d59 <__pformat_xint.isra.0+0x4b9>
   140002d51:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002d54:	39 43 28             	cmp    DWORD PTR [rbx+0x28],eax
   140002d57:	7e e1                	jle    140002d3a <__pformat_xint.isra.0+0x49a>
   140002d59:	0f be 0e             	movsx  ecx,BYTE PTR [rsi]
   140002d5c:	48 8b 03             	mov    rax,QWORD PTR [rbx]
   140002d5f:	80 e6 20             	and    dh,0x20
   140002d62:	74 cc                	je     140002d30 <__pformat_xint.isra.0+0x490>
   140002d64:	48 89 c2             	mov    rdx,rax
   140002d67:	e8 3c 4e 00 00       	call   140007ba8 <fputc>
   140002d6c:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002d6f:	83 c0 01             	add    eax,0x1
   140002d72:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140002d75:	48 39 f7             	cmp    rdi,rsi
   140002d78:	72 cb                	jb     140002d45 <__pformat_xint.isra.0+0x4a5>
   140002d7a:	45 85 f6             	test   r14d,r14d
   140002d7d:	7e 56                	jle    140002dd5 <__pformat_xint.isra.0+0x535>
   140002d7f:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140002d82:	eb 21                	jmp    140002da5 <__pformat_xint.isra.0+0x505>
   140002d84:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002d88:	48 63 53 24          	movsxd rdx,DWORD PTR [rbx+0x24]
   140002d8c:	c6 04 10 20          	mov    BYTE PTR [rax+rdx*1],0x20
   140002d90:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002d93:	83 c0 01             	add    eax,0x1
   140002d96:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140002d99:	45 85 ed             	test   r13d,r13d
   140002d9c:	74 37                	je     140002dd5 <__pformat_xint.isra.0+0x535>
   140002d9e:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140002da1:	41 83 ed 01          	sub    r13d,0x1
   140002da5:	f6 c6 40             	test   dh,0x40
   140002da8:	75 08                	jne    140002db2 <__pformat_xint.isra.0+0x512>
   140002daa:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002dad:	39 43 28             	cmp    DWORD PTR [rbx+0x28],eax
   140002db0:	7e e1                	jle    140002d93 <__pformat_xint.isra.0+0x4f3>
   140002db2:	48 8b 03             	mov    rax,QWORD PTR [rbx]
   140002db5:	80 e6 20             	and    dh,0x20
   140002db8:	74 ce                	je     140002d88 <__pformat_xint.isra.0+0x4e8>
   140002dba:	48 89 c2             	mov    rdx,rax
   140002dbd:	b9 20 00 00 00       	mov    ecx,0x20
   140002dc2:	e8 e1 4d 00 00       	call   140007ba8 <fputc>
   140002dc7:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002dca:	83 c0 01             	add    eax,0x1
   140002dcd:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140002dd0:	45 85 ed             	test   r13d,r13d
   140002dd3:	75 c9                	jne    140002d9e <__pformat_xint.isra.0+0x4fe>
   140002dd5:	48 8d 65 08          	lea    rsp,[rbp+0x8]
   140002dd9:	5b                   	pop    rbx
   140002dda:	5e                   	pop    rsi
   140002ddb:	5f                   	pop    rdi
   140002ddc:	41 5c                	pop    r12
   140002dde:	41 5d                	pop    r13
   140002de0:	41 5e                	pop    r14
   140002de2:	41 5f                	pop    r15
   140002de4:	5d                   	pop    rbp
   140002de5:	c3                   	ret
   140002de6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140002ded:	00 00 00 
   140002df0:	44 8b 63 08          	mov    r12d,DWORD PTR [rbx+0x8]
   140002df4:	44 8b 75 fc          	mov    r14d,DWORD PTR [rbp-0x4]
   140002df8:	41 29 c6             	sub    r14d,eax
   140002dfb:	44 89 e0             	mov    eax,r12d
   140002dfe:	44 89 e2             	mov    edx,r12d
   140002e01:	44 89 73 0c          	mov    DWORD PTR [rbx+0xc],r14d
   140002e05:	25 00 08 00 00       	and    eax,0x800
   140002e0a:	41 83 fb 6f          	cmp    r11d,0x6f
   140002e0e:	0f 84 bc fe ff ff    	je     140002cd0 <__pformat_xint.isra.0+0x430>
   140002e14:	85 c0                	test   eax,eax
   140002e16:	0f 84 b4 fe ff ff    	je     140002cd0 <__pformat_xint.isra.0+0x430>
   140002e1c:	41 83 ee 02          	sub    r14d,0x2
   140002e20:	45 85 f6             	test   r14d,r14d
   140002e23:	0f 8f b4 01 00 00    	jg     140002fdd <__pformat_xint.isra.0+0x73d>
   140002e29:	44 88 1e             	mov    BYTE PTR [rsi],r11b
   140002e2c:	48 8d 46 02          	lea    rax,[rsi+0x2]
   140002e30:	c6 46 01 30          	mov    BYTE PTR [rsi+0x1],0x30
   140002e34:	e9 f0 fd ff ff       	jmp    140002c29 <__pformat_xint.isra.0+0x389>
   140002e39:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002e40:	44 89 e0             	mov    eax,r12d
   140002e43:	25 00 08 00 00       	and    eax,0x800
   140002e48:	41 83 fb 6f          	cmp    r11d,0x6f
   140002e4c:	0f 84 52 fe ff ff    	je     140002ca4 <__pformat_xint.isra.0+0x404>
   140002e52:	48 89 f1             	mov    rcx,rsi
   140002e55:	48 29 f9             	sub    rcx,rdi
   140002e58:	3b 4d fc             	cmp    ecx,DWORD PTR [rbp-0x4]
   140002e5b:	0f 8d 17 01 00 00    	jge    140002f78 <__pformat_xint.isra.0+0x6d8>
   140002e61:	44 8b 75 fc          	mov    r14d,DWORD PTR [rbp-0x4]
   140002e65:	41 29 ce             	sub    r14d,ecx
   140002e68:	44 89 73 0c          	mov    DWORD PTR [rbx+0xc],r14d
   140002e6c:	eb a6                	jmp    140002e14 <__pformat_xint.isra.0+0x574>
   140002e6e:	66 90                	xchg   ax,ax
   140002e70:	45 8b 68 10          	mov    r13d,DWORD PTR [r8+0x10]
   140002e74:	31 c0                	xor    eax,eax
   140002e76:	45 8b 60 08          	mov    r12d,DWORD PTR [r8+0x8]
   140002e7a:	45 85 ed             	test   r13d,r13d
   140002e7d:	44 89 e2             	mov    edx,r12d
   140002e80:	41 0f 49 c5          	cmovns eax,r13d
   140002e84:	83 c0 42             	add    eax,0x42
   140002e87:	41 f7 c4 00 10 00 00 	test   r12d,0x1000
   140002e8e:	74 0b                	je     140002e9b <__pformat_xint.isra.0+0x5fb>
   140002e90:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   140002e95:	0f 85 34 fc ff ff    	jne    140002acf <__pformat_xint.isra.0+0x22f>
   140002e9b:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   140002e9e:	39 c7                	cmp    edi,eax
   140002ea0:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   140002ea3:	0f 4d c7             	cmovge eax,edi
   140002ea6:	48 83 c0 0f          	add    rax,0xf
   140002eaa:	48 c1 e8 04          	shr    rax,0x4
   140002eae:	48 c1 e0 04          	shl    rax,0x4
   140002eb2:	e8 89 ef ff ff       	call   140001e40 <___chkstk_ms>
   140002eb7:	b9 01 00 00 00       	mov    ecx,0x1
   140002ebc:	41 b8 01 00 00 00    	mov    r8d,0x1
   140002ec2:	48 29 c4             	sub    rsp,rax
   140002ec5:	48 8d 7c 24 20       	lea    rdi,[rsp+0x20]
   140002eca:	4d 85 c9             	test   r9,r9
   140002ecd:	0f 85 c1 fa ff ff    	jne    140002994 <__pformat_xint.isra.0+0xf4>
   140002ed3:	e9 4d fc ff ff       	jmp    140002b25 <__pformat_xint.isra.0+0x285>
   140002ed8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140002edf:	00 
   140002ee0:	44 89 e2             	mov    edx,r12d
   140002ee3:	44 89 e9             	mov    ecx,r13d
   140002ee6:	80 e6 f7             	and    dh,0xf7
   140002ee9:	89 53 08             	mov    DWORD PTR [rbx+0x8],edx
   140002eec:	45 85 ed             	test   r13d,r13d
   140002eef:	0f 8f 4b fc ff ff    	jg     140002b40 <__pformat_xint.isra.0+0x2a0>
   140002ef5:	41 83 fb 6f          	cmp    r11d,0x6f
   140002ef9:	0f 84 95 00 00 00    	je     140002f94 <__pformat_xint.isra.0+0x6f4>
   140002eff:	45 85 ed             	test   r13d,r13d
   140002f02:	75 3c                	jne    140002f40 <__pformat_xint.isra.0+0x6a0>
   140002f04:	44 3b 6d fc          	cmp    r13d,DWORD PTR [rbp-0x4]
   140002f08:	0f 8c 12 02 00 00    	jl     140003120 <__pformat_xint.isra.0+0x880>
   140002f0e:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   140002f15:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002f1c:	00 00 00 00 
   140002f20:	41 bd fe ff ff ff    	mov    r13d,0xfffffffe
   140002f26:	41 be ff ff ff ff    	mov    r14d,0xffffffff
   140002f2c:	48 39 f7             	cmp    rdi,rsi
   140002f2f:	0f 82 13 fe ff ff    	jb     140002d48 <__pformat_xint.isra.0+0x4a8>
   140002f35:	e9 9b fe ff ff       	jmp    140002dd5 <__pformat_xint.isra.0+0x535>
   140002f3a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140002f40:	49 89 fe             	mov    r14,rdi
   140002f43:	41 c6 06 30          	mov    BYTE PTR [r14],0x30
   140002f47:	49 8d 76 01          	lea    rsi,[r14+0x1]
   140002f4b:	e9 91 fc ff ff       	jmp    140002be1 <__pformat_xint.isra.0+0x341>
   140002f50:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   140002f57:	48 39 f7             	cmp    rdi,rsi
   140002f5a:	0f 83 75 fe ff ff    	jae    140002dd5 <__pformat_xint.isra.0+0x535>
   140002f60:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140002f63:	41 bd fe ff ff ff    	mov    r13d,0xfffffffe
   140002f69:	41 be ff ff ff ff    	mov    r14d,0xffffffff
   140002f6f:	e9 d4 fd ff ff       	jmp    140002d48 <__pformat_xint.isra.0+0x4a8>
   140002f74:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002f78:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   140002f7f:	e9 8c fc ff ff       	jmp    140002c10 <__pformat_xint.isra.0+0x370>
   140002f84:	c6 06 30             	mov    BYTE PTR [rsi],0x30
   140002f87:	49 8d 76 02          	lea    rsi,[r14+0x2]
   140002f8b:	48 39 fe             	cmp    rsi,rdi
   140002f8e:	0f 85 4d fc ff ff    	jne    140002be1 <__pformat_xint.isra.0+0x341>
   140002f94:	45 85 ed             	test   r13d,r13d
   140002f97:	0f 84 44 fc ff ff    	je     140002be1 <__pformat_xint.isra.0+0x341>
   140002f9d:	49 89 f6             	mov    r14,rsi
   140002fa0:	eb a1                	jmp    140002f43 <__pformat_xint.isra.0+0x6a3>
   140002fa2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140002fa8:	b9 04 00 00 00       	mov    ecx,0x4
   140002fad:	e9 22 fb ff ff       	jmp    140002ad4 <__pformat_xint.isra.0+0x234>
   140002fb2:	b9 03 00 00 00       	mov    ecx,0x3
   140002fb7:	e9 18 fb ff ff       	jmp    140002ad4 <__pformat_xint.isra.0+0x234>
   140002fbc:	85 c0                	test   eax,eax
   140002fbe:	0f 85 01 01 00 00    	jne    1400030c5 <__pformat_xint.isra.0+0x825>
   140002fc4:	44 39 45 fc          	cmp    DWORD PTR [rbp-0x4],r8d
   140002fc8:	7e 86                	jle    140002f50 <__pformat_xint.isra.0+0x6b0>
   140002fca:	44 8b 75 fc          	mov    r14d,DWORD PTR [rbp-0x4]
   140002fce:	44 89 e2             	mov    edx,r12d
   140002fd1:	45 29 c6             	sub    r14d,r8d
   140002fd4:	44 89 73 0c          	mov    DWORD PTR [rbx+0xc],r14d
   140002fd8:	e9 f3 fc ff ff       	jmp    140002cd0 <__pformat_xint.isra.0+0x430>
   140002fdd:	45 85 ed             	test   r13d,r13d
   140002fe0:	0f 89 66 fa ff ff    	jns    140002a4c <__pformat_xint.isra.0+0x1ac>
   140002fe6:	44 89 e0             	mov    eax,r12d
   140002fe9:	25 00 06 00 00       	and    eax,0x600
   140002fee:	3d 00 02 00 00       	cmp    eax,0x200
   140002ff3:	0f 85 53 fa ff ff    	jne    140002a4c <__pformat_xint.isra.0+0x1ac>
   140002ff9:	41 8d 4e ff          	lea    ecx,[r14-0x1]
   140002ffd:	83 f9 0e             	cmp    ecx,0xe
   140003000:	0f 8e 27 01 00 00    	jle    14000312d <__pformat_xint.isra.0+0x88d>
   140003006:	45 89 f0             	mov    r8d,r14d
   140003009:	48 89 f2             	mov    rdx,rsi
   14000300c:	41 c1 e8 04          	shr    r8d,0x4
   140003010:	45 89 c1             	mov    r9d,r8d
   140003013:	49 c1 e1 04          	shl    r9,0x4
   140003017:	4a 8d 04 0e          	lea    rax,[rsi+r9*1]
   14000301b:	41 83 e1 10          	and    r9d,0x10
   14000301f:	74 0f                	je     140003030 <__pformat_xint.isra.0+0x790>
   140003021:	48 8d 56 10          	lea    rdx,[rsi+0x10]
   140003025:	0f 11 06             	movups XMMWORD PTR [rsi],xmm0
   140003028:	48 39 c2             	cmp    rdx,rax
   14000302b:	74 13                	je     140003040 <__pformat_xint.isra.0+0x7a0>
   14000302d:	0f 1f 00             	nop    DWORD PTR [rax]
   140003030:	0f 11 02             	movups XMMWORD PTR [rdx],xmm0
   140003033:	48 83 c2 20          	add    rdx,0x20
   140003037:	0f 11 42 f0          	movups XMMWORD PTR [rdx-0x10],xmm0
   14000303b:	48 39 c2             	cmp    rdx,rax
   14000303e:	75 f0                	jne    140003030 <__pformat_xint.isra.0+0x790>
   140003040:	41 c1 e0 04          	shl    r8d,0x4
   140003044:	45 39 f0             	cmp    r8d,r14d
   140003047:	74 37                	je     140003080 <__pformat_xint.isra.0+0x7e0>
   140003049:	89 ca                	mov    edx,ecx
   14000304b:	44 29 c2             	sub    edx,r8d
   14000304e:	4c 8d 44 10 01       	lea    r8,[rax+rdx*1+0x1]
   140003053:	83 e2 01             	and    edx,0x1
   140003056:	75 18                	jne    140003070 <__pformat_xint.isra.0+0x7d0>
   140003058:	48 83 c0 01          	add    rax,0x1
   14000305c:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   140003060:	49 39 c0             	cmp    r8,rax
   140003063:	74 1b                	je     140003080 <__pformat_xint.isra.0+0x7e0>
   140003065:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000306c:	00 00 00 00 
   140003070:	c6 00 30             	mov    BYTE PTR [rax],0x30
   140003073:	48 83 c0 02          	add    rax,0x2
   140003077:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   14000307b:	49 39 c0             	cmp    r8,rax
   14000307e:	75 f0                	jne    140003070 <__pformat_xint.isra.0+0x7d0>
   140003080:	89 c9                	mov    ecx,ecx
   140003082:	41 be ff ff ff ff    	mov    r14d,0xffffffff
   140003088:	48 8d 44 0e 01       	lea    rax,[rsi+rcx*1+0x1]
   14000308d:	41 83 fb 6f          	cmp    r11d,0x6f
   140003091:	0f 84 92 fb ff ff    	je     140002c29 <__pformat_xint.isra.0+0x389>
   140003097:	41 f7 c4 00 08 00 00 	test   r12d,0x800
   14000309e:	0f 84 85 fb ff ff    	je     140002c29 <__pformat_xint.isra.0+0x389>
   1400030a4:	44 88 18             	mov    BYTE PTR [rax],r11b
   1400030a7:	c6 40 01 30          	mov    BYTE PTR [rax+0x1],0x30
   1400030ab:	48 8d 44 0e 03       	lea    rax,[rsi+rcx*1+0x3]
   1400030b0:	e9 74 fb ff ff       	jmp    140002c29 <__pformat_xint.isra.0+0x389>
   1400030b5:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   1400030b8:	39 f8                	cmp    eax,edi
   1400030ba:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   1400030bd:	0f 4c c7             	cmovl  eax,edi
   1400030c0:	e9 e1 fd ff ff       	jmp    140002ea6 <__pformat_xint.isra.0+0x606>
   1400030c5:	49 83 c6 02          	add    r14,0x2
   1400030c9:	c6 06 30             	mov    BYTE PTR [rsi],0x30
   1400030cc:	4c 89 f6             	mov    rsi,r14
   1400030cf:	4c 39 f7             	cmp    rdi,r14
   1400030d2:	0f 84 6b fe ff ff    	je     140002f43 <__pformat_xint.isra.0+0x6a3>
   1400030d8:	e9 04 fb ff ff       	jmp    140002be1 <__pformat_xint.isra.0+0x341>
   1400030dd:	0f 85 5d fe ff ff    	jne    140002f40 <__pformat_xint.isra.0+0x6a0>
   1400030e3:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   1400030e6:	85 c0                	test   eax,eax
   1400030e8:	7f 36                	jg     140003120 <__pformat_xint.isra.0+0x880>
   1400030ea:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   1400030f1:	e9 df fc ff ff       	jmp    140002dd5 <__pformat_xint.isra.0+0x535>
   1400030f6:	41 81 e4 ff f7 ff ff 	and    r12d,0xfffff7ff
   1400030fd:	48 89 fe             	mov    rsi,rdi
   140003100:	44 89 e9             	mov    ecx,r13d
   140003103:	44 89 63 08          	mov    DWORD PTR [rbx+0x8],r12d
   140003107:	45 85 ed             	test   r13d,r13d
   14000310a:	0f 8f 30 fa ff ff    	jg     140002b40 <__pformat_xint.isra.0+0x2a0>
   140003110:	e9 7f fe ff ff       	jmp    140002f94 <__pformat_xint.isra.0+0x6f4>
   140003115:	44 89 c1             	mov    ecx,r8d
   140003118:	48 89 f0             	mov    rax,rsi
   14000311b:	e9 7f fa ff ff       	jmp    140002b9f <__pformat_xint.isra.0+0x2ff>
   140003120:	44 8b 75 fc          	mov    r14d,DWORD PTR [rbp-0x4]
   140003124:	44 89 73 0c          	mov    DWORD PTR [rbx+0xc],r14d
   140003128:	e9 bb fb ff ff       	jmp    140002ce8 <__pformat_xint.isra.0+0x448>
   14000312d:	89 ca                	mov    edx,ecx
   14000312f:	48 89 f0             	mov    rax,rsi
   140003132:	e9 17 ff ff ff       	jmp    14000304e <__pformat_xint.isra.0+0x7ae>
   140003137:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000313e:	00 00 

0000000140003140 <__pformat_emit_radix_point>:
   140003140:	55                   	push   rbp
   140003141:	41 56                	push   r14
   140003143:	57                   	push   rdi
   140003144:	56                   	push   rsi
   140003145:	53                   	push   rbx
   140003146:	48 83 ec 30          	sub    rsp,0x30
   14000314a:	48 8d 6c 24 30       	lea    rbp,[rsp+0x30]
   14000314f:	48 89 cb             	mov    rbx,rcx
   140003152:	83 79 14 fd          	cmp    DWORD PTR [rcx+0x14],0xfffffffd
   140003156:	0f 84 d4 00 00 00    	je     140003230 <__pformat_emit_radix_point+0xf0>
   14000315c:	0f b7 51 18          	movzx  edx,WORD PTR [rcx+0x18]
   140003160:	66 85 d2             	test   dx,dx
   140003163:	0f 84 a7 00 00 00    	je     140003210 <__pformat_emit_radix_point+0xd0>
   140003169:	48 63 43 14          	movsxd rax,DWORD PTR [rbx+0x14]
   14000316d:	49 89 e6             	mov    r14,rsp
   140003170:	48 83 c0 0f          	add    rax,0xf
   140003174:	48 83 e0 f0          	and    rax,0xfffffffffffffff0
   140003178:	e8 c3 ec ff ff       	call   140001e40 <___chkstk_ms>
   14000317d:	48 29 c4             	sub    rsp,rax
   140003180:	4c 8d 45 f8          	lea    r8,[rbp-0x8]
   140003184:	48 c7 45 f8 00 00 00 	mov    QWORD PTR [rbp-0x8],0x0
   14000318b:	00 
   14000318c:	48 8d 74 24 20       	lea    rsi,[rsp+0x20]
   140003191:	48 89 f1             	mov    rcx,rsi
   140003194:	e8 3f 4b 00 00       	call   140007cd8 <wcrtomb>
   140003199:	85 c0                	test   eax,eax
   14000319b:	0f 8e cf 00 00 00    	jle    140003270 <__pformat_emit_radix_point+0x130>
   1400031a1:	83 e8 01             	sub    eax,0x1
   1400031a4:	48 8d 7c 06 01       	lea    rdi,[rsi+rax*1+0x1]
   1400031a9:	eb 1a                	jmp    1400031c5 <__pformat_emit_radix_point+0x85>
   1400031ab:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400031b0:	48 63 53 24          	movsxd rdx,DWORD PTR [rbx+0x24]
   1400031b4:	88 0c 10             	mov    BYTE PTR [rax+rdx*1],cl
   1400031b7:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   1400031ba:	83 c0 01             	add    eax,0x1
   1400031bd:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   1400031c0:	48 39 f7             	cmp    rdi,rsi
   1400031c3:	74 36                	je     1400031fb <__pformat_emit_radix_point+0xbb>
   1400031c5:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   1400031c8:	48 83 c6 01          	add    rsi,0x1
   1400031cc:	f6 c6 40             	test   dh,0x40
   1400031cf:	75 08                	jne    1400031d9 <__pformat_emit_radix_point+0x99>
   1400031d1:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   1400031d4:	39 43 28             	cmp    DWORD PTR [rbx+0x28],eax
   1400031d7:	7e e1                	jle    1400031ba <__pformat_emit_radix_point+0x7a>
   1400031d9:	0f be 4e ff          	movsx  ecx,BYTE PTR [rsi-0x1]
   1400031dd:	48 8b 03             	mov    rax,QWORD PTR [rbx]
   1400031e0:	80 e6 20             	and    dh,0x20
   1400031e3:	74 cb                	je     1400031b0 <__pformat_emit_radix_point+0x70>
   1400031e5:	48 89 c2             	mov    rdx,rax
   1400031e8:	e8 bb 49 00 00       	call   140007ba8 <fputc>
   1400031ed:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   1400031f0:	83 c0 01             	add    eax,0x1
   1400031f3:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   1400031f6:	48 39 f7             	cmp    rdi,rsi
   1400031f9:	75 ca                	jne    1400031c5 <__pformat_emit_radix_point+0x85>
   1400031fb:	4c 89 f4             	mov    rsp,r14
   1400031fe:	48 89 ec             	mov    rsp,rbp
   140003201:	5b                   	pop    rbx
   140003202:	5e                   	pop    rsi
   140003203:	5f                   	pop    rdi
   140003204:	41 5e                	pop    r14
   140003206:	5d                   	pop    rbp
   140003207:	c3                   	ret
   140003208:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000320f:	00 
   140003210:	48 89 da             	mov    rdx,rbx
   140003213:	b9 2e 00 00 00       	mov    ecx,0x2e
   140003218:	e8 e3 ed ff ff       	call   140002000 <__pformat_putc>
   14000321d:	90                   	nop
   14000321e:	48 89 ec             	mov    rsp,rbp
   140003221:	5b                   	pop    rbx
   140003222:	5e                   	pop    rsi
   140003223:	5f                   	pop    rdi
   140003224:	41 5e                	pop    r14
   140003226:	5d                   	pop    rbp
   140003227:	c3                   	ret
   140003228:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000322f:	00 
   140003230:	48 c7 45 f8 00 00 00 	mov    QWORD PTR [rbp-0x8],0x0
   140003237:	00 
   140003238:	e8 3b 4a 00 00       	call   140007c78 <localeconv>
   14000323d:	48 8d 4d f6          	lea    rcx,[rbp-0xa]
   140003241:	4c 8d 4d f8          	lea    r9,[rbp-0x8]
   140003245:	41 b8 10 00 00 00    	mov    r8d,0x10
   14000324b:	48 8b 10             	mov    rdx,QWORD PTR [rax]
   14000324e:	e8 7d 4a 00 00       	call   140007cd0 <mbrtowc>
   140003253:	85 c0                	test   eax,eax
   140003255:	7e 31                	jle    140003288 <__pformat_emit_radix_point+0x148>
   140003257:	0f b7 55 f6          	movzx  edx,WORD PTR [rbp-0xa]
   14000325b:	66 89 53 18          	mov    WORD PTR [rbx+0x18],dx
   14000325f:	89 43 14             	mov    DWORD PTR [rbx+0x14],eax
   140003262:	e9 f9 fe ff ff       	jmp    140003160 <__pformat_emit_radix_point+0x20>
   140003267:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000326e:	00 00 
   140003270:	48 89 da             	mov    rdx,rbx
   140003273:	b9 2e 00 00 00       	mov    ecx,0x2e
   140003278:	e8 83 ed ff ff       	call   140002000 <__pformat_putc>
   14000327d:	4c 89 f4             	mov    rsp,r14
   140003280:	e9 79 ff ff ff       	jmp    1400031fe <__pformat_emit_radix_point+0xbe>
   140003285:	0f 1f 00             	nop    DWORD PTR [rax]
   140003288:	0f b7 53 18          	movzx  edx,WORD PTR [rbx+0x18]
   14000328c:	eb d1                	jmp    14000325f <__pformat_emit_radix_point+0x11f>
   14000328e:	66 90                	xchg   ax,ax

0000000140003290 <__pformat_emit_float>:
   140003290:	55                   	push   rbp
   140003291:	57                   	push   rdi
   140003292:	56                   	push   rsi
   140003293:	53                   	push   rbx
   140003294:	48 83 ec 28          	sub    rsp,0x28
   140003298:	41 8b 41 0c          	mov    eax,DWORD PTR [r9+0xc]
   14000329c:	89 cd                	mov    ebp,ecx
   14000329e:	48 89 d6             	mov    rsi,rdx
   1400032a1:	44 89 c7             	mov    edi,r8d
   1400032a4:	4c 89 cb             	mov    rbx,r9
   1400032a7:	45 85 c0             	test   r8d,r8d
   1400032aa:	0f 8e f0 01 00 00    	jle    1400034a0 <__pformat_emit_float+0x210>
   1400032b0:	41 39 c0             	cmp    r8d,eax
   1400032b3:	0f 8f 37 01 00 00    	jg     1400033f0 <__pformat_emit_float+0x160>
   1400032b9:	41 8b 51 10          	mov    edx,DWORD PTR [r9+0x10]
   1400032bd:	44 29 c0             	sub    eax,r8d
   1400032c0:	39 c2                	cmp    edx,eax
   1400032c2:	0f 8c 28 03 00 00    	jl     1400035f0 <__pformat_emit_float+0x360>
   1400032c8:	41 c7 41 0c ff ff ff 	mov    DWORD PTR [r9+0xc],0xffffffff
   1400032cf:	ff 
   1400032d0:	41 8b 51 08          	mov    edx,DWORD PTR [r9+0x8]
   1400032d4:	b8 ff ff ff ff       	mov    eax,0xffffffff
   1400032d9:	80 e6 10             	and    dh,0x10
   1400032dc:	0f 84 ee 01 00 00    	je     1400034d0 <__pformat_emit_float+0x240>
   1400032e2:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   1400032e7:	0f 84 e3 01 00 00    	je     1400034d0 <__pformat_emit_float+0x240>
   1400032ed:	8d 57 02             	lea    edx,[rdi+0x2]
   1400032f0:	41 b8 ab aa aa aa    	mov    r8d,0xaaaaaaab
   1400032f6:	89 c1                	mov    ecx,eax
   1400032f8:	49 0f af d0          	imul   rdx,r8
   1400032fc:	48 c1 ea 21          	shr    rdx,0x21
   140003300:	83 fa 01             	cmp    edx,0x1
   140003303:	0f 84 c7 01 00 00    	je     1400034d0 <__pformat_emit_float+0x240>
   140003309:	83 ea 01             	sub    edx,0x1
   14000330c:	89 c8                	mov    eax,ecx
   14000330e:	29 ca                	sub    edx,ecx
   140003310:	eb 1e                	jmp    140003330 <__pformat_emit_float+0xa0>
   140003312:	0f 1f 00             	nop    DWORD PTR [rax]
   140003315:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000331c:	00 00 00 00 
   140003320:	83 e8 01             	sub    eax,0x1
   140003323:	89 d1                	mov    ecx,edx
   140003325:	01 c1                	add    ecx,eax
   140003327:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   14000332a:	0f 84 a0 01 00 00    	je     1400034d0 <__pformat_emit_float+0x240>
   140003330:	85 c0                	test   eax,eax
   140003332:	7f ec                	jg     140003320 <__pformat_emit_float+0x90>
   140003334:	90                   	nop
   140003335:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000333c:	00 00 00 00 
   140003340:	85 ed                	test   ebp,ebp
   140003342:	0f 85 e8 01 00 00    	jne    140003530 <__pformat_emit_float+0x2a0>
   140003348:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   14000334b:	f6 c6 01             	test   dh,0x1
   14000334e:	0f 85 5c 02 00 00    	jne    1400035b0 <__pformat_emit_float+0x320>
   140003354:	83 e2 40             	and    edx,0x40
   140003357:	74 17                	je     140003370 <__pformat_emit_float+0xe0>
   140003359:	48 89 da             	mov    rdx,rbx
   14000335c:	b9 20 00 00 00       	mov    ecx,0x20
   140003361:	e8 9a ec ff ff       	call   140002000 <__pformat_putc>
   140003366:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000336d:	00 00 00 
   140003370:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003373:	85 c0                	test   eax,eax
   140003375:	7e 15                	jle    14000338c <__pformat_emit_float+0xfc>
   140003377:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   14000337a:	81 e2 00 06 00 00    	and    edx,0x600
   140003380:	81 fa 00 02 00 00    	cmp    edx,0x200
   140003386:	0f 84 3c 02 00 00    	je     1400035c8 <__pformat_emit_float+0x338>
   14000338c:	85 ff                	test   edi,edi
   14000338e:	0f 8e b4 01 00 00    	jle    140003548 <__pformat_emit_float+0x2b8>
   140003394:	90                   	nop
   140003395:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000339c:	00 00 00 00 
   1400033a0:	0f be 06             	movsx  eax,BYTE PTR [rsi]
   1400033a3:	b9 30 00 00 00       	mov    ecx,0x30
   1400033a8:	48 8d 56 01          	lea    rdx,[rsi+0x1]
   1400033ac:	84 c0                	test   al,al
   1400033ae:	0f 45 c8             	cmovne ecx,eax
   1400033b1:	48 0f 45 f2          	cmovne rsi,rdx
   1400033b5:	48 89 da             	mov    rdx,rbx
   1400033b8:	e8 43 ec ff ff       	call   140002000 <__pformat_putc>
   1400033bd:	83 ef 01             	sub    edi,0x1
   1400033c0:	74 76                	je     140003438 <__pformat_emit_float+0x1a8>
   1400033c2:	f6 43 09 10          	test   BYTE PTR [rbx+0x9],0x10
   1400033c6:	74 d8                	je     1400033a0 <__pformat_emit_float+0x110>
   1400033c8:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   1400033cd:	74 d1                	je     1400033a0 <__pformat_emit_float+0x110>
   1400033cf:	69 c7 ab aa aa aa    	imul   eax,edi,0xaaaaaaab
   1400033d5:	3d 55 55 55 55       	cmp    eax,0x55555555
   1400033da:	77 c4                	ja     1400033a0 <__pformat_emit_float+0x110>
   1400033dc:	48 8d 4b 20          	lea    rcx,[rbx+0x20]
   1400033e0:	49 89 d8             	mov    r8,rbx
   1400033e3:	ba 01 00 00 00       	mov    edx,0x1
   1400033e8:	e8 83 ec ff ff       	call   140002070 <__pformat_wputchars>
   1400033ed:	eb b1                	jmp    1400033a0 <__pformat_emit_float+0x110>
   1400033ef:	90                   	nop
   1400033f0:	41 c7 41 0c ff ff ff 	mov    DWORD PTR [r9+0xc],0xffffffff
   1400033f7:	ff 
   1400033f8:	41 f6 41 09 10       	test   BYTE PTR [r9+0x9],0x10
   1400033fd:	0f 84 3d ff ff ff    	je     140003340 <__pformat_emit_float+0xb0>
   140003403:	66 41 83 79 20 00    	cmp    WORD PTR [r9+0x20],0x0
   140003409:	0f 84 31 ff ff ff    	je     140003340 <__pformat_emit_float+0xb0>
   14000340f:	41 8d 50 02          	lea    edx,[r8+0x2]
   140003413:	b8 ab aa aa aa       	mov    eax,0xaaaaaaab
   140003418:	b9 ff ff ff ff       	mov    ecx,0xffffffff
   14000341d:	48 0f af d0          	imul   rdx,rax
   140003421:	48 c1 ea 21          	shr    rdx,0x21
   140003425:	83 fa 01             	cmp    edx,0x1
   140003428:	0f 85 db fe ff ff    	jne    140003309 <__pformat_emit_float+0x79>
   14000342e:	e9 0d ff ff ff       	jmp    140003340 <__pformat_emit_float+0xb0>
   140003433:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140003438:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   14000343b:	85 c0                	test   eax,eax
   14000343d:	7f 19                	jg     140003458 <__pformat_emit_float+0x1c8>
   14000343f:	f6 43 09 08          	test   BYTE PTR [rbx+0x9],0x8
   140003443:	75 13                	jne    140003458 <__pformat_emit_float+0x1c8>
   140003445:	83 e8 01             	sub    eax,0x1
   140003448:	89 43 10             	mov    DWORD PTR [rbx+0x10],eax
   14000344b:	48 83 c4 28          	add    rsp,0x28
   14000344f:	5b                   	pop    rbx
   140003450:	5e                   	pop    rsi
   140003451:	5f                   	pop    rdi
   140003452:	5d                   	pop    rbp
   140003453:	c3                   	ret
   140003454:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003458:	48 89 d9             	mov    rcx,rbx
   14000345b:	e8 e0 fc ff ff       	call   140003140 <__pformat_emit_radix_point>
   140003460:	eb 23                	jmp    140003485 <__pformat_emit_float+0x1f5>
   140003462:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003468:	0f be 06             	movsx  eax,BYTE PTR [rsi]
   14000346b:	b9 30 00 00 00       	mov    ecx,0x30
   140003470:	48 8d 56 01          	lea    rdx,[rsi+0x1]
   140003474:	84 c0                	test   al,al
   140003476:	0f 45 c8             	cmovne ecx,eax
   140003479:	48 0f 45 f2          	cmovne rsi,rdx
   14000347d:	48 89 da             	mov    rdx,rbx
   140003480:	e8 7b eb ff ff       	call   140002000 <__pformat_putc>
   140003485:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   140003488:	8d 50 ff             	lea    edx,[rax-0x1]
   14000348b:	89 53 10             	mov    DWORD PTR [rbx+0x10],edx
   14000348e:	85 c0                	test   eax,eax
   140003490:	7f d6                	jg     140003468 <__pformat_emit_float+0x1d8>
   140003492:	48 83 c4 28          	add    rsp,0x28
   140003496:	5b                   	pop    rbx
   140003497:	5e                   	pop    rsi
   140003498:	5f                   	pop    rdi
   140003499:	5d                   	pop    rbp
   14000349a:	c3                   	ret
   14000349b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400034a0:	85 c0                	test   eax,eax
   1400034a2:	0f 8e 68 01 00 00    	jle    140003610 <__pformat_emit_float+0x380>
   1400034a8:	41 8b 51 10          	mov    edx,DWORD PTR [r9+0x10]
   1400034ac:	83 e8 01             	sub    eax,0x1
   1400034af:	39 d0                	cmp    eax,edx
   1400034b1:	0f 8e 67 01 00 00    	jle    14000361e <__pformat_emit_float+0x38e>
   1400034b7:	29 d0                	sub    eax,edx
   1400034b9:	85 d2                	test   edx,edx
   1400034bb:	0f 8e 8f 01 00 00    	jle    140003650 <__pformat_emit_float+0x3c0>
   1400034c1:	83 e8 01             	sub    eax,0x1
   1400034c4:	41 89 41 0c          	mov    DWORD PTR [r9+0xc],eax
   1400034c8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400034cf:	00 
   1400034d0:	85 c0                	test   eax,eax
   1400034d2:	0f 8e 68 fe ff ff    	jle    140003340 <__pformat_emit_float+0xb0>
   1400034d8:	85 ed                	test   ebp,ebp
   1400034da:	0f 85 50 01 00 00    	jne    140003630 <__pformat_emit_float+0x3a0>
   1400034e0:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   1400034e3:	f7 c2 c0 01 00 00    	test   edx,0x1c0
   1400034e9:	0f 85 a9 01 00 00    	jne    140003698 <__pformat_emit_float+0x408>
   1400034ef:	80 e6 06             	and    dh,0x6
   1400034f2:	0f 85 78 fe ff ff    	jne    140003370 <__pformat_emit_float+0xe0>
   1400034f8:	83 e8 01             	sub    eax,0x1
   1400034fb:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   1400034fe:	66 90                	xchg   ax,ax
   140003500:	48 89 da             	mov    rdx,rbx
   140003503:	b9 20 00 00 00       	mov    ecx,0x20
   140003508:	e8 f3 ea ff ff       	call   140002000 <__pformat_putc>
   14000350d:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003510:	8d 50 ff             	lea    edx,[rax-0x1]
   140003513:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140003516:	85 c0                	test   eax,eax
   140003518:	7f e6                	jg     140003500 <__pformat_emit_float+0x270>
   14000351a:	85 ed                	test   ebp,ebp
   14000351c:	0f 84 26 fe ff ff    	je     140003348 <__pformat_emit_float+0xb8>
   140003522:	0f 1f 00             	nop    DWORD PTR [rax]
   140003525:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000352c:	00 00 00 00 
   140003530:	48 89 da             	mov    rdx,rbx
   140003533:	b9 2d 00 00 00       	mov    ecx,0x2d
   140003538:	e8 c3 ea ff ff       	call   140002000 <__pformat_putc>
   14000353d:	e9 2e fe ff ff       	jmp    140003370 <__pformat_emit_float+0xe0>
   140003542:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003548:	48 89 da             	mov    rdx,rbx
   14000354b:	b9 30 00 00 00       	mov    ecx,0x30
   140003550:	e8 ab ea ff ff       	call   140002000 <__pformat_putc>
   140003555:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   140003558:	85 c0                	test   eax,eax
   14000355a:	0f 8f 58 01 00 00    	jg     1400036b8 <__pformat_emit_float+0x428>
   140003560:	f6 43 09 08          	test   BYTE PTR [rbx+0x9],0x8
   140003564:	0f 85 4e 01 00 00    	jne    1400036b8 <__pformat_emit_float+0x428>
   14000356a:	85 ff                	test   edi,edi
   14000356c:	0f 84 d3 fe ff ff    	je     140003445 <__pformat_emit_float+0x1b5>
   140003572:	0f 1f 00             	nop    DWORD PTR [rax]
   140003575:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000357c:	00 00 00 00 
   140003580:	01 f8                	add    eax,edi
   140003582:	89 43 10             	mov    DWORD PTR [rbx+0x10],eax
   140003585:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000358c:	00 00 00 00 
   140003590:	48 89 da             	mov    rdx,rbx
   140003593:	b9 30 00 00 00       	mov    ecx,0x30
   140003598:	e8 63 ea ff ff       	call   140002000 <__pformat_putc>
   14000359d:	83 c7 01             	add    edi,0x1
   1400035a0:	75 ee                	jne    140003590 <__pformat_emit_float+0x300>
   1400035a2:	e9 de fe ff ff       	jmp    140003485 <__pformat_emit_float+0x1f5>
   1400035a7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   1400035ae:	00 00 
   1400035b0:	48 89 da             	mov    rdx,rbx
   1400035b3:	b9 2b 00 00 00       	mov    ecx,0x2b
   1400035b8:	e8 43 ea ff ff       	call   140002000 <__pformat_putc>
   1400035bd:	e9 ae fd ff ff       	jmp    140003370 <__pformat_emit_float+0xe0>
   1400035c2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400035c8:	83 e8 01             	sub    eax,0x1
   1400035cb:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   1400035ce:	66 90                	xchg   ax,ax
   1400035d0:	48 89 da             	mov    rdx,rbx
   1400035d3:	b9 30 00 00 00       	mov    ecx,0x30
   1400035d8:	e8 23 ea ff ff       	call   140002000 <__pformat_putc>
   1400035dd:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   1400035e0:	8d 50 ff             	lea    edx,[rax-0x1]
   1400035e3:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   1400035e6:	85 c0                	test   eax,eax
   1400035e8:	7f e6                	jg     1400035d0 <__pformat_emit_float+0x340>
   1400035ea:	e9 9d fd ff ff       	jmp    14000338c <__pformat_emit_float+0xfc>
   1400035ef:	90                   	nop
   1400035f0:	29 d0                	sub    eax,edx
   1400035f2:	85 d2                	test   edx,edx
   1400035f4:	7e 5a                	jle    140003650 <__pformat_emit_float+0x3c0>
   1400035f6:	83 e8 01             	sub    eax,0x1
   1400035f9:	41 8b 51 08          	mov    edx,DWORD PTR [r9+0x8]
   1400035fd:	41 89 41 0c          	mov    DWORD PTR [r9+0xc],eax
   140003601:	e9 d3 fc ff ff       	jmp    1400032d9 <__pformat_emit_float+0x49>
   140003606:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000360d:	00 00 00 
   140003610:	75 0c                	jne    14000361e <__pformat_emit_float+0x38e>
   140003612:	41 8b 41 10          	mov    eax,DWORD PTR [r9+0x10]
   140003616:	85 c0                	test   eax,eax
   140003618:	0f 88 b2 00 00 00    	js     1400036d0 <__pformat_emit_float+0x440>
   14000361e:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   140003625:	e9 16 fd ff ff       	jmp    140003340 <__pformat_emit_float+0xb0>
   14000362a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003630:	89 c2                	mov    edx,eax
   140003632:	83 ea 01             	sub    edx,0x1
   140003635:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140003638:	0f 84 f2 fe ff ff    	je     140003530 <__pformat_emit_float+0x2a0>
   14000363e:	f6 43 09 06          	test   BYTE PTR [rbx+0x9],0x6
   140003642:	0f 85 e8 fe ff ff    	jne    140003530 <__pformat_emit_float+0x2a0>
   140003648:	83 e8 02             	sub    eax,0x2
   14000364b:	e9 ab fe ff ff       	jmp    1400034fb <__pformat_emit_float+0x26b>
   140003650:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140003653:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   140003656:	f6 c6 08             	test   dh,0x8
   140003659:	75 25                	jne    140003680 <__pformat_emit_float+0x3f0>
   14000365b:	85 ff                	test   edi,edi
   14000365d:	0f 8e 75 fe ff ff    	jle    1400034d8 <__pformat_emit_float+0x248>
   140003663:	80 e6 10             	and    dh,0x10
   140003666:	0f 84 6c fe ff ff    	je     1400034d8 <__pformat_emit_float+0x248>
   14000366c:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   140003671:	0f 85 76 fc ff ff    	jne    1400032ed <__pformat_emit_float+0x5d>
   140003677:	e9 5c fe ff ff       	jmp    1400034d8 <__pformat_emit_float+0x248>
   14000367c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003680:	83 e8 01             	sub    eax,0x1
   140003683:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   140003686:	85 ff                	test   edi,edi
   140003688:	0f 8f 4b fc ff ff    	jg     1400032d9 <__pformat_emit_float+0x49>
   14000368e:	e9 3d fe ff ff       	jmp    1400034d0 <__pformat_emit_float+0x240>
   140003693:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140003698:	89 c1                	mov    ecx,eax
   14000369a:	83 e9 01             	sub    ecx,0x1
   14000369d:	89 4b 0c             	mov    DWORD PTR [rbx+0xc],ecx
   1400036a0:	0f 84 a5 fc ff ff    	je     14000334b <__pformat_emit_float+0xbb>
   1400036a6:	f6 c6 06             	test   dh,0x6
   1400036a9:	0f 85 9c fc ff ff    	jne    14000334b <__pformat_emit_float+0xbb>
   1400036af:	eb 97                	jmp    140003648 <__pformat_emit_float+0x3b8>
   1400036b1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400036b8:	48 89 d9             	mov    rcx,rbx
   1400036bb:	e8 80 fa ff ff       	call   140003140 <__pformat_emit_radix_point>
   1400036c0:	85 ff                	test   edi,edi
   1400036c2:	0f 84 bd fd ff ff    	je     140003485 <__pformat_emit_float+0x1f5>
   1400036c8:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   1400036cb:	e9 b0 fe ff ff       	jmp    140003580 <__pformat_emit_float+0x2f0>
   1400036d0:	41 f6 41 09 08       	test   BYTE PTR [r9+0x9],0x8
   1400036d5:	75 0b                	jne    1400036e2 <__pformat_emit_float+0x452>
   1400036d7:	f7 d8                	neg    eax
   1400036d9:	41 89 41 0c          	mov    DWORD PTR [r9+0xc],eax
   1400036dd:	e9 f6 fd ff ff       	jmp    1400034d8 <__pformat_emit_float+0x248>
   1400036e2:	f7 d0                	not    eax
   1400036e4:	41 89 41 0c          	mov    DWORD PTR [r9+0xc],eax
   1400036e8:	e9 e3 fd ff ff       	jmp    1400034d0 <__pformat_emit_float+0x240>
   1400036ed:	0f 1f 00             	nop    DWORD PTR [rax]

00000001400036f0 <__pformat_emit_efloat>:
   1400036f0:	57                   	push   rdi
   1400036f1:	56                   	push   rsi
   1400036f2:	53                   	push   rbx
   1400036f3:	48 83 ec 20          	sub    rsp,0x20
   1400036f7:	41 83 e8 01          	sub    r8d,0x1
   1400036fb:	49 89 d3             	mov    r11,rdx
   1400036fe:	41 89 ca             	mov    r10d,ecx
   140003701:	4c 89 ce             	mov    rsi,r9
   140003704:	49 63 f8             	movsxd rdi,r8d
   140003707:	41 c1 f8 1f          	sar    r8d,0x1f
   14000370b:	48 69 d7 67 66 66 66 	imul   rdx,rdi,0x66666667
   140003712:	48 c1 fa 22          	sar    rdx,0x22
   140003716:	44 29 c2             	sub    edx,r8d
   140003719:	41 b8 01 00 00 00    	mov    r8d,0x1
   14000371f:	74 3c                	je     14000375d <__pformat_emit_efloat+0x6d>
   140003721:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140003728:	00 00 
   14000372a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140003731:	00 00 00 00 
   140003735:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000373c:	00 00 00 00 
   140003740:	48 63 c2             	movsxd rax,edx
   140003743:	89 d1                	mov    ecx,edx
   140003745:	41 83 c0 01          	add    r8d,0x1
   140003749:	48 69 c0 67 66 66 66 	imul   rax,rax,0x66666667
   140003750:	c1 f9 1f             	sar    ecx,0x1f
   140003753:	48 c1 f8 22          	sar    rax,0x22
   140003757:	29 c8                	sub    eax,ecx
   140003759:	89 c2                	mov    edx,eax
   14000375b:	75 e3                	jne    140003740 <__pformat_emit_efloat+0x50>
   14000375d:	8b 46 2c             	mov    eax,DWORD PTR [rsi+0x2c]
   140003760:	83 f8 ff             	cmp    eax,0xffffffff
   140003763:	75 0c                	jne    140003771 <__pformat_emit_efloat+0x81>
   140003765:	c7 46 2c 02 00 00 00 	mov    DWORD PTR [rsi+0x2c],0x2
   14000376c:	b8 02 00 00 00       	mov    eax,0x2
   140003771:	41 39 c0             	cmp    r8d,eax
   140003774:	8b 4e 0c             	mov    ecx,DWORD PTR [rsi+0xc]
   140003777:	49 89 f1             	mov    r9,rsi
   14000377a:	41 0f 4d c0          	cmovge eax,r8d
   14000377e:	41 b8 01 00 00 00    	mov    r8d,0x1
   140003784:	8d 50 02             	lea    edx,[rax+0x2]
   140003787:	89 c3                	mov    ebx,eax
   140003789:	89 c8                	mov    eax,ecx
   14000378b:	29 d0                	sub    eax,edx
   14000378d:	39 d1                	cmp    ecx,edx
   14000378f:	ba ff ff ff ff       	mov    edx,0xffffffff
   140003794:	44 89 d1             	mov    ecx,r10d
   140003797:	0f 4e c2             	cmovle eax,edx
   14000379a:	4c 89 da             	mov    rdx,r11
   14000379d:	89 46 0c             	mov    DWORD PTR [rsi+0xc],eax
   1400037a0:	e8 eb fa ff ff       	call   140003290 <__pformat_emit_float>
   1400037a5:	8b 4e 08             	mov    ecx,DWORD PTR [rsi+0x8]
   1400037a8:	8b 46 2c             	mov    eax,DWORD PTR [rsi+0x2c]
   1400037ab:	48 89 f2             	mov    rdx,rsi
   1400037ae:	89 46 10             	mov    DWORD PTR [rsi+0x10],eax
   1400037b1:	89 c8                	mov    eax,ecx
   1400037b3:	83 e1 20             	and    ecx,0x20
   1400037b6:	0d c0 01 00 00       	or     eax,0x1c0
   1400037bb:	83 c9 45             	or     ecx,0x45
   1400037be:	89 46 08             	mov    DWORD PTR [rsi+0x8],eax
   1400037c1:	e8 3a e8 ff ff       	call   140002000 <__pformat_putc>
   1400037c6:	44 8d 43 01          	lea    r8d,[rbx+0x1]
   1400037ca:	44 01 46 0c          	add    DWORD PTR [rsi+0xc],r8d
   1400037ce:	48 89 f2             	mov    rdx,rsi
   1400037d1:	48 89 f9             	mov    rcx,rdi
   1400037d4:	48 83 c4 20          	add    rsp,0x20
   1400037d8:	5b                   	pop    rbx
   1400037d9:	5e                   	pop    rsi
   1400037da:	5f                   	pop    rdi
   1400037db:	e9 20 ec ff ff       	jmp    140002400 <__pformat_int.isra.0>

00000001400037e0 <__pformat_efloat>:
   1400037e0:	56                   	push   rsi
   1400037e1:	53                   	push   rbx
   1400037e2:	48 83 ec 58          	sub    rsp,0x58
   1400037e6:	44 8b 42 10          	mov    r8d,DWORD PTR [rdx+0x10]
   1400037ea:	db 29                	fld    TBYTE PTR [rcx]
   1400037ec:	48 89 d3             	mov    rbx,rdx
   1400037ef:	45 85 c0             	test   r8d,r8d
   1400037f2:	78 5c                	js     140003850 <__pformat_efloat+0x70>
   1400037f4:	41 83 c0 01          	add    r8d,0x1
   1400037f8:	48 8d 44 24 48       	lea    rax,[rsp+0x48]
   1400037fd:	b9 02 00 00 00       	mov    ecx,0x2
   140003802:	48 8d 54 24 30       	lea    rdx,[rsp+0x30]
   140003807:	db 7c 24 30          	fstp   TBYTE PTR [rsp+0x30]
   14000380b:	4c 8d 4c 24 4c       	lea    r9,[rsp+0x4c]
   140003810:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   140003815:	e8 e6 e6 ff ff       	call   140001f00 <__pformat_cvt>
   14000381a:	44 8b 44 24 4c       	mov    r8d,DWORD PTR [rsp+0x4c]
   14000381f:	8b 4c 24 48          	mov    ecx,DWORD PTR [rsp+0x48]
   140003823:	48 89 c6             	mov    rsi,rax
   140003826:	41 81 f8 00 80 ff ff 	cmp    r8d,0xffff8000
   14000382d:	74 31                	je     140003860 <__pformat_efloat+0x80>
   14000382f:	49 89 d9             	mov    r9,rbx
   140003832:	48 89 c2             	mov    rdx,rax
   140003835:	e8 b6 fe ff ff       	call   1400036f0 <__pformat_emit_efloat>
   14000383a:	48 89 f1             	mov    rcx,rsi
   14000383d:	e8 5e 14 00 00       	call   140004ca0 <__freedtoa>
   140003842:	90                   	nop
   140003843:	48 83 c4 58          	add    rsp,0x58
   140003847:	5b                   	pop    rbx
   140003848:	5e                   	pop    rsi
   140003849:	c3                   	ret
   14000384a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003850:	c7 42 10 06 00 00 00 	mov    DWORD PTR [rdx+0x10],0x6
   140003857:	41 b8 07 00 00 00    	mov    r8d,0x7
   14000385d:	eb 99                	jmp    1400037f8 <__pformat_efloat+0x18>
   14000385f:	90                   	nop
   140003860:	49 89 d8             	mov    r8,rbx
   140003863:	48 89 c2             	mov    rdx,rax
   140003866:	e8 05 eb ff ff       	call   140002370 <__pformat_emit_inf_or_nan>
   14000386b:	48 89 f1             	mov    rcx,rsi
   14000386e:	e8 2d 14 00 00       	call   140004ca0 <__freedtoa>
   140003873:	90                   	nop
   140003874:	48 83 c4 58          	add    rsp,0x58
   140003878:	5b                   	pop    rbx
   140003879:	5e                   	pop    rsi
   14000387a:	c3                   	ret
   14000387b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

0000000140003880 <__pformat_float>:
   140003880:	56                   	push   rsi
   140003881:	53                   	push   rbx
   140003882:	48 83 ec 58          	sub    rsp,0x58
   140003886:	44 8b 42 10          	mov    r8d,DWORD PTR [rdx+0x10]
   14000388a:	db 29                	fld    TBYTE PTR [rcx]
   14000388c:	48 89 d3             	mov    rbx,rdx
   14000388f:	45 85 c0             	test   r8d,r8d
   140003892:	79 0d                	jns    1400038a1 <__pformat_float+0x21>
   140003894:	c7 42 10 06 00 00 00 	mov    DWORD PTR [rdx+0x10],0x6
   14000389b:	41 b8 06 00 00 00    	mov    r8d,0x6
   1400038a1:	48 8d 44 24 48       	lea    rax,[rsp+0x48]
   1400038a6:	b9 03 00 00 00       	mov    ecx,0x3
   1400038ab:	48 8d 54 24 30       	lea    rdx,[rsp+0x30]
   1400038b0:	db 7c 24 30          	fstp   TBYTE PTR [rsp+0x30]
   1400038b4:	4c 8d 4c 24 4c       	lea    r9,[rsp+0x4c]
   1400038b9:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   1400038be:	e8 3d e6 ff ff       	call   140001f00 <__pformat_cvt>
   1400038c3:	44 8b 44 24 4c       	mov    r8d,DWORD PTR [rsp+0x4c]
   1400038c8:	8b 4c 24 48          	mov    ecx,DWORD PTR [rsp+0x48]
   1400038cc:	48 89 c6             	mov    rsi,rax
   1400038cf:	41 81 f8 00 80 ff ff 	cmp    r8d,0xffff8000
   1400038d6:	74 68                	je     140003940 <__pformat_float+0xc0>
   1400038d8:	48 89 c2             	mov    rdx,rax
   1400038db:	49 89 d9             	mov    r9,rbx
   1400038de:	e8 ad f9 ff ff       	call   140003290 <__pformat_emit_float>
   1400038e3:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   1400038e6:	eb 1c                	jmp    140003904 <__pformat_float+0x84>
   1400038e8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400038ef:	00 
   1400038f0:	48 63 43 24          	movsxd rax,DWORD PTR [rbx+0x24]
   1400038f4:	c6 04 02 20          	mov    BYTE PTR [rdx+rax*1],0x20
   1400038f8:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   1400038fb:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   1400038fe:	83 c2 01             	add    edx,0x1
   140003901:	89 53 24             	mov    DWORD PTR [rbx+0x24],edx
   140003904:	89 c2                	mov    edx,eax
   140003906:	83 e8 01             	sub    eax,0x1
   140003909:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   14000390c:	85 d2                	test   edx,edx
   14000390e:	7e 3b                	jle    14000394b <__pformat_float+0xcb>
   140003910:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   140003913:	f6 c5 40             	test   ch,0x40
   140003916:	75 08                	jne    140003920 <__pformat_float+0xa0>
   140003918:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   14000391b:	39 53 28             	cmp    DWORD PTR [rbx+0x28],edx
   14000391e:	7e de                	jle    1400038fe <__pformat_float+0x7e>
   140003920:	48 8b 13             	mov    rdx,QWORD PTR [rbx]
   140003923:	80 e5 20             	and    ch,0x20
   140003926:	74 c8                	je     1400038f0 <__pformat_float+0x70>
   140003928:	b9 20 00 00 00       	mov    ecx,0x20
   14000392d:	e8 76 42 00 00       	call   140007ba8 <fputc>
   140003932:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   140003935:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003938:	eb c4                	jmp    1400038fe <__pformat_float+0x7e>
   14000393a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003940:	49 89 d8             	mov    r8,rbx
   140003943:	48 89 c2             	mov    rdx,rax
   140003946:	e8 25 ea ff ff       	call   140002370 <__pformat_emit_inf_or_nan>
   14000394b:	48 89 f1             	mov    rcx,rsi
   14000394e:	e8 4d 13 00 00       	call   140004ca0 <__freedtoa>
   140003953:	90                   	nop
   140003954:	48 83 c4 58          	add    rsp,0x58
   140003958:	5b                   	pop    rbx
   140003959:	5e                   	pop    rsi
   14000395a:	c3                   	ret
   14000395b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

0000000140003960 <__pformat_gfloat>:
   140003960:	56                   	push   rsi
   140003961:	53                   	push   rbx
   140003962:	48 83 ec 68          	sub    rsp,0x68
   140003966:	44 8b 42 10          	mov    r8d,DWORD PTR [rdx+0x10]
   14000396a:	db 29                	fld    TBYTE PTR [rcx]
   14000396c:	48 89 d3             	mov    rbx,rdx
   14000396f:	45 85 c0             	test   r8d,r8d
   140003972:	0f 88 f0 00 00 00    	js     140003a68 <__pformat_gfloat+0x108>
   140003978:	0f 84 d2 00 00 00    	je     140003a50 <__pformat_gfloat+0xf0>
   14000397e:	48 8d 44 24 58       	lea    rax,[rsp+0x58]
   140003983:	48 8d 54 24 40       	lea    rdx,[rsp+0x40]
   140003988:	b9 02 00 00 00       	mov    ecx,0x2
   14000398d:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   140003991:	4c 8d 4c 24 5c       	lea    r9,[rsp+0x5c]
   140003996:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   14000399b:	e8 60 e5 ff ff       	call   140001f00 <__pformat_cvt>
   1400039a0:	44 8b 44 24 5c       	mov    r8d,DWORD PTR [rsp+0x5c]
   1400039a5:	44 8b 54 24 58       	mov    r10d,DWORD PTR [rsp+0x58]
   1400039aa:	48 89 c6             	mov    rsi,rax
   1400039ad:	41 81 f8 00 80 ff ff 	cmp    r8d,0xffff8000
   1400039b4:	0f 84 c6 00 00 00    	je     140003a80 <__pformat_gfloat+0x120>
   1400039ba:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   1400039bd:	81 e2 00 08 00 00    	and    edx,0x800
   1400039c3:	41 83 f8 fd          	cmp    r8d,0xfffffffd
   1400039c7:	7c 57                	jl     140003a20 <__pformat_gfloat+0xc0>
   1400039c9:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   1400039cc:	41 39 c0             	cmp    r8d,eax
   1400039cf:	7f 4f                	jg     140003a20 <__pformat_gfloat+0xc0>
   1400039d1:	44 29 c0             	sub    eax,r8d
   1400039d4:	85 d2                	test   edx,edx
   1400039d6:	0f 84 e4 00 00 00    	je     140003ac0 <__pformat_gfloat+0x160>
   1400039dc:	89 43 10             	mov    DWORD PTR [rbx+0x10],eax
   1400039df:	49 89 d9             	mov    r9,rbx
   1400039e2:	48 89 f2             	mov    rdx,rsi
   1400039e5:	44 89 d1             	mov    ecx,r10d
   1400039e8:	e8 a3 f8 ff ff       	call   140003290 <__pformat_emit_float>
   1400039ed:	eb 0e                	jmp    1400039fd <__pformat_gfloat+0x9d>
   1400039ef:	90                   	nop
   1400039f0:	48 89 da             	mov    rdx,rbx
   1400039f3:	b9 20 00 00 00       	mov    ecx,0x20
   1400039f8:	e8 03 e6 ff ff       	call   140002000 <__pformat_putc>
   1400039fd:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003a00:	8d 50 ff             	lea    edx,[rax-0x1]
   140003a03:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140003a06:	85 c0                	test   eax,eax
   140003a08:	7f e6                	jg     1400039f0 <__pformat_gfloat+0x90>
   140003a0a:	48 89 f1             	mov    rcx,rsi
   140003a0d:	e8 8e 12 00 00       	call   140004ca0 <__freedtoa>
   140003a12:	90                   	nop
   140003a13:	48 83 c4 68          	add    rsp,0x68
   140003a17:	5b                   	pop    rbx
   140003a18:	5e                   	pop    rsi
   140003a19:	c3                   	ret
   140003a1a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003a20:	85 d2                	test   edx,edx
   140003a22:	74 7c                	je     140003aa0 <__pformat_gfloat+0x140>
   140003a24:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   140003a27:	83 e8 01             	sub    eax,0x1
   140003a2a:	89 43 10             	mov    DWORD PTR [rbx+0x10],eax
   140003a2d:	44 89 d1             	mov    ecx,r10d
   140003a30:	49 89 d9             	mov    r9,rbx
   140003a33:	48 89 f2             	mov    rdx,rsi
   140003a36:	e8 b5 fc ff ff       	call   1400036f0 <__pformat_emit_efloat>
   140003a3b:	48 89 f1             	mov    rcx,rsi
   140003a3e:	e8 5d 12 00 00       	call   140004ca0 <__freedtoa>
   140003a43:	90                   	nop
   140003a44:	48 83 c4 68          	add    rsp,0x68
   140003a48:	5b                   	pop    rbx
   140003a49:	5e                   	pop    rsi
   140003a4a:	c3                   	ret
   140003a4b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140003a50:	c7 42 10 01 00 00 00 	mov    DWORD PTR [rdx+0x10],0x1
   140003a57:	41 b8 01 00 00 00    	mov    r8d,0x1
   140003a5d:	e9 1c ff ff ff       	jmp    14000397e <__pformat_gfloat+0x1e>
   140003a62:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003a68:	c7 42 10 06 00 00 00 	mov    DWORD PTR [rdx+0x10],0x6
   140003a6f:	41 b8 06 00 00 00    	mov    r8d,0x6
   140003a75:	e9 04 ff ff ff       	jmp    14000397e <__pformat_gfloat+0x1e>
   140003a7a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003a80:	44 89 d1             	mov    ecx,r10d
   140003a83:	49 89 d8             	mov    r8,rbx
   140003a86:	48 89 c2             	mov    rdx,rax
   140003a89:	e8 e2 e8 ff ff       	call   140002370 <__pformat_emit_inf_or_nan>
   140003a8e:	48 89 f1             	mov    rcx,rsi
   140003a91:	e8 0a 12 00 00       	call   140004ca0 <__freedtoa>
   140003a96:	90                   	nop
   140003a97:	48 83 c4 68          	add    rsp,0x68
   140003a9b:	5b                   	pop    rbx
   140003a9c:	5e                   	pop    rsi
   140003a9d:	c3                   	ret
   140003a9e:	66 90                	xchg   ax,ax
   140003aa0:	48 89 f1             	mov    rcx,rsi
   140003aa3:	44 89 54 24 3c       	mov    DWORD PTR [rsp+0x3c],r10d
   140003aa8:	e8 9b 40 00 00       	call   140007b48 <strlen>
   140003aad:	44 8b 44 24 5c       	mov    r8d,DWORD PTR [rsp+0x5c]
   140003ab2:	44 8b 54 24 3c       	mov    r10d,DWORD PTR [rsp+0x3c]
   140003ab7:	83 e8 01             	sub    eax,0x1
   140003aba:	e9 6b ff ff ff       	jmp    140003a2a <__pformat_gfloat+0xca>
   140003abf:	90                   	nop
   140003ac0:	48 89 f1             	mov    rcx,rsi
   140003ac3:	44 89 54 24 3c       	mov    DWORD PTR [rsp+0x3c],r10d
   140003ac8:	e8 7b 40 00 00       	call   140007b48 <strlen>
   140003acd:	44 8b 44 24 5c       	mov    r8d,DWORD PTR [rsp+0x5c]
   140003ad2:	ba 00 00 00 00       	mov    edx,0x0
   140003ad7:	44 8b 54 24 3c       	mov    r10d,DWORD PTR [rsp+0x3c]
   140003adc:	44 29 c0             	sub    eax,r8d
   140003adf:	0f 48 c2             	cmovs  eax,edx
   140003ae2:	e9 f5 fe ff ff       	jmp    1400039dc <__pformat_gfloat+0x7c>
   140003ae7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140003aee:	00 00 

0000000140003af0 <__pformat_emit_xfloat.isra.0>:
   140003af0:	41 54                	push   r12
   140003af2:	55                   	push   rbp
   140003af3:	57                   	push   rdi
   140003af4:	56                   	push   rsi
   140003af5:	53                   	push   rbx
   140003af6:	48 83 ec 50          	sub    rsp,0x50
   140003afa:	41 89 d2             	mov    r10d,edx
   140003afd:	49 89 c9             	mov    r9,rcx
   140003b00:	41 8b 50 10          	mov    edx,DWORD PTR [r8+0x10]
   140003b04:	4c 89 c3             	mov    rbx,r8
   140003b07:	48 85 c9             	test   rcx,rcx
   140003b0a:	75 0a                	jne    140003b16 <__pformat_emit_xfloat.isra.0+0x26>
   140003b0c:	66 45 85 d2          	test   r10w,r10w
   140003b10:	0f 84 e2 00 00 00    	je     140003bf8 <__pformat_emit_xfloat.isra.0+0x108>
   140003b16:	45 8d 42 fd          	lea    r8d,[r10-0x3]
   140003b1a:	83 fa 0e             	cmp    edx,0xe
   140003b1d:	0f 86 8d 00 00 00    	jbe    140003bb0 <__pformat_emit_xfloat.isra.0+0xc0>
   140003b23:	49 0f bf e8          	movsx  rbp,r8w
   140003b27:	4d 85 c9             	test   r9,r9
   140003b2a:	0f 84 00 04 00 00    	je     140003f30 <__pformat_emit_xfloat.isra.0+0x440>
   140003b30:	ba 10 00 00 00       	mov    edx,0x10
   140003b35:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   140003b38:	48 8d 7c 24 30       	lea    rdi,[rsp+0x30]
   140003b3d:	48 89 fe             	mov    rsi,rdi
   140003b40:	41 89 cb             	mov    r11d,ecx
   140003b43:	41 83 e3 20          	and    r11d,0x20
   140003b47:	eb 2f                	jmp    140003b78 <__pformat_emit_xfloat.isra.0+0x88>
   140003b49:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003b50:	48 39 f7             	cmp    rdi,rsi
   140003b53:	72 09                	jb     140003b5e <__pformat_emit_xfloat.isra.0+0x6e>
   140003b55:	44 8b 53 10          	mov    r10d,DWORD PTR [rbx+0x10]
   140003b59:	45 85 d2             	test   r10d,r10d
   140003b5c:	78 0d                	js     140003b6b <__pformat_emit_xfloat.isra.0+0x7b>
   140003b5e:	83 c0 30             	add    eax,0x30
   140003b61:	49 89 f2             	mov    r10,rsi
   140003b64:	41 88 02             	mov    BYTE PTR [r10],al
   140003b67:	48 83 c6 01          	add    rsi,0x1
   140003b6b:	49 c1 e9 04          	shr    r9,0x4
   140003b6f:	83 ea 01             	sub    edx,0x1
   140003b72:	0f 84 e8 01 00 00    	je     140003d60 <__pformat_emit_xfloat.isra.0+0x270>
   140003b78:	44 89 c8             	mov    eax,r9d
   140003b7b:	83 e0 0f             	and    eax,0xf
   140003b7e:	83 fa 01             	cmp    edx,0x1
   140003b81:	0f 84 a1 01 00 00    	je     140003d28 <__pformat_emit_xfloat.isra.0+0x238>
   140003b87:	44 8b 53 10          	mov    r10d,DWORD PTR [rbx+0x10]
   140003b8b:	45 85 d2             	test   r10d,r10d
   140003b8e:	7e 08                	jle    140003b98 <__pformat_emit_xfloat.isra.0+0xa8>
   140003b90:	41 83 ea 01          	sub    r10d,0x1
   140003b94:	44 89 53 10          	mov    DWORD PTR [rbx+0x10],r10d
   140003b98:	85 c0                	test   eax,eax
   140003b9a:	74 b4                	je     140003b50 <__pformat_emit_xfloat.isra.0+0x60>
   140003b9c:	83 f8 09             	cmp    eax,0x9
   140003b9f:	76 bd                	jbe    140003b5e <__pformat_emit_xfloat.isra.0+0x6e>
   140003ba1:	83 c0 37             	add    eax,0x37
   140003ba4:	49 89 f2             	mov    r10,rsi
   140003ba7:	44 09 d8             	or     eax,r11d
   140003baa:	eb b8                	jmp    140003b64 <__pformat_emit_xfloat.isra.0+0x74>
   140003bac:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003bb0:	b9 0e 00 00 00       	mov    ecx,0xe
   140003bb5:	b8 04 00 00 00       	mov    eax,0x4
   140003bba:	49 d1 e9             	shr    r9,1
   140003bbd:	29 d1                	sub    ecx,edx
   140003bbf:	c1 e1 02             	shl    ecx,0x2
   140003bc2:	48 d3 e0             	shl    rax,cl
   140003bc5:	4c 01 c8             	add    rax,r9
   140003bc8:	0f 89 52 03 00 00    	jns    140003f20 <__pformat_emit_xfloat.isra.0+0x430>
   140003bce:	b9 0f 00 00 00       	mov    ecx,0xf
   140003bd3:	48 c1 e8 03          	shr    rax,0x3
   140003bd7:	45 8d 42 01          	lea    r8d,[r10+0x1]
   140003bdb:	29 d1                	sub    ecx,edx
   140003bdd:	49 0f bf e8          	movsx  rbp,r8w
   140003be1:	c1 e1 02             	shl    ecx,0x2
   140003be4:	48 d3 e8             	shr    rax,cl
   140003be7:	49 89 c1             	mov    r9,rax
   140003bea:	83 c2 01             	add    edx,0x1
   140003bed:	e9 43 ff ff ff       	jmp    140003b35 <__pformat_emit_xfloat.isra.0+0x45>
   140003bf2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003bf8:	83 fa 0e             	cmp    edx,0xe
   140003bfb:	0f 87 07 03 00 00    	ja     140003f08 <__pformat_emit_xfloat.isra.0+0x418>
   140003c01:	b9 0e 00 00 00       	mov    ecx,0xe
   140003c06:	b8 04 00 00 00       	mov    eax,0x4
   140003c0b:	31 ed                	xor    ebp,ebp
   140003c0d:	45 31 c0             	xor    r8d,r8d
   140003c10:	29 d1                	sub    ecx,edx
   140003c12:	c1 e1 02             	shl    ecx,0x2
   140003c15:	48 d3 e0             	shl    rax,cl
   140003c18:	b9 0f 00 00 00       	mov    ecx,0xf
   140003c1d:	48 01 c0             	add    rax,rax
   140003c20:	29 d1                	sub    ecx,edx
   140003c22:	c1 e1 02             	shl    ecx,0x2
   140003c25:	48 d3 e8             	shr    rax,cl
   140003c28:	49 89 c1             	mov    r9,rax
   140003c2b:	48 85 c0             	test   rax,rax
   140003c2e:	75 ba                	jne    140003bea <__pformat_emit_xfloat.isra.0+0xfa>
   140003c30:	85 d2                	test   edx,edx
   140003c32:	75 b6                	jne    140003bea <__pformat_emit_xfloat.isra.0+0xfa>
   140003c34:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   140003c37:	48 8d 7c 24 30       	lea    rdi,[rsp+0x30]
   140003c3c:	48 89 f8             	mov    rax,rdi
   140003c3f:	f6 c5 08             	test   ch,0x8
   140003c42:	74 0a                	je     140003c4e <__pformat_emit_xfloat.isra.0+0x15e>
   140003c44:	c6 44 24 30 2e       	mov    BYTE PTR [rsp+0x30],0x2e
   140003c49:	48 8d 44 24 31       	lea    rax,[rsp+0x31]
   140003c4e:	44 8b 53 0c          	mov    r10d,DWORD PTR [rbx+0xc]
   140003c52:	c6 00 30             	mov    BYTE PTR [rax],0x30
   140003c55:	48 8d 70 01          	lea    rsi,[rax+0x1]
   140003c59:	41 bc 02 00 00 00    	mov    r12d,0x2
   140003c5f:	45 85 d2             	test   r10d,r10d
   140003c62:	0f 8f 14 01 00 00    	jg     140003d7c <__pformat_emit_xfloat.isra.0+0x28c>
   140003c68:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140003c6f:	00 
   140003c70:	f6 c1 80             	test   cl,0x80
   140003c73:	0f 85 c7 01 00 00    	jne    140003e40 <__pformat_emit_xfloat.isra.0+0x350>
   140003c79:	f6 c5 01             	test   ch,0x1
   140003c7c:	0f 85 5e 02 00 00    	jne    140003ee0 <__pformat_emit_xfloat.isra.0+0x3f0>
   140003c82:	83 e1 40             	and    ecx,0x40
   140003c85:	0f 85 b5 02 00 00    	jne    140003f40 <__pformat_emit_xfloat.isra.0+0x450>
   140003c8b:	48 89 da             	mov    rdx,rbx
   140003c8e:	b9 30 00 00 00       	mov    ecx,0x30
   140003c93:	e8 68 e3 ff ff       	call   140002000 <__pformat_putc>
   140003c98:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   140003c9b:	48 89 da             	mov    rdx,rbx
   140003c9e:	83 e1 20             	and    ecx,0x20
   140003ca1:	83 c9 58             	or     ecx,0x58
   140003ca4:	e8 57 e3 ff ff       	call   140002000 <__pformat_putc>
   140003ca9:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003cac:	85 c0                	test   eax,eax
   140003cae:	7e 2a                	jle    140003cda <__pformat_emit_xfloat.isra.0+0x1ea>
   140003cb0:	f6 43 09 02          	test   BYTE PTR [rbx+0x9],0x2
   140003cb4:	74 24                	je     140003cda <__pformat_emit_xfloat.isra.0+0x1ea>
   140003cb6:	83 e8 01             	sub    eax,0x1
   140003cb9:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   140003cbc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003cc0:	48 89 da             	mov    rdx,rbx
   140003cc3:	b9 30 00 00 00       	mov    ecx,0x30
   140003cc8:	e8 33 e3 ff ff       	call   140002000 <__pformat_putc>
   140003ccd:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003cd0:	8d 50 ff             	lea    edx,[rax-0x1]
   140003cd3:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140003cd6:	85 c0                	test   eax,eax
   140003cd8:	7f e6                	jg     140003cc0 <__pformat_emit_xfloat.isra.0+0x1d0>
   140003cda:	48 39 f7             	cmp    rdi,rsi
   140003cdd:	72 24                	jb     140003d03 <__pformat_emit_xfloat.isra.0+0x213>
   140003cdf:	e9 81 01 00 00       	jmp    140003e65 <__pformat_emit_xfloat.isra.0+0x375>
   140003ce4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003ce8:	0f b7 43 20          	movzx  eax,WORD PTR [rbx+0x20]
   140003cec:	66 89 44 24 2e       	mov    WORD PTR [rsp+0x2e],ax
   140003cf1:	66 85 c0             	test   ax,ax
   140003cf4:	0f 85 be 01 00 00    	jne    140003eb8 <__pformat_emit_xfloat.isra.0+0x3c8>
   140003cfa:	48 39 fe             	cmp    rsi,rdi
   140003cfd:	0f 84 62 01 00 00    	je     140003e65 <__pformat_emit_xfloat.isra.0+0x375>
   140003d03:	0f be 4e ff          	movsx  ecx,BYTE PTR [rsi-0x1]
   140003d07:	48 83 ee 01          	sub    rsi,0x1
   140003d0b:	83 f9 2e             	cmp    ecx,0x2e
   140003d0e:	0f 84 94 01 00 00    	je     140003ea8 <__pformat_emit_xfloat.isra.0+0x3b8>
   140003d14:	83 f9 2c             	cmp    ecx,0x2c
   140003d17:	74 cf                	je     140003ce8 <__pformat_emit_xfloat.isra.0+0x1f8>
   140003d19:	48 89 da             	mov    rdx,rbx
   140003d1c:	e8 df e2 ff ff       	call   140002000 <__pformat_putc>
   140003d21:	eb d7                	jmp    140003cfa <__pformat_emit_xfloat.isra.0+0x20a>
   140003d23:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140003d28:	48 39 f7             	cmp    rdi,rsi
   140003d2b:	72 13                	jb     140003d40 <__pformat_emit_xfloat.isra.0+0x250>
   140003d2d:	f6 c5 08             	test   ch,0x8
   140003d30:	75 0e                	jne    140003d40 <__pformat_emit_xfloat.isra.0+0x250>
   140003d32:	44 8b 53 10          	mov    r10d,DWORD PTR [rbx+0x10]
   140003d36:	45 85 d2             	test   r10d,r10d
   140003d39:	0f 8e 19 02 00 00    	jle    140003f58 <__pformat_emit_xfloat.isra.0+0x468>
   140003d3f:	90                   	nop
   140003d40:	c6 06 2e             	mov    BYTE PTR [rsi],0x2e
   140003d43:	48 83 c6 01          	add    rsi,0x1
   140003d47:	e9 4c fe ff ff       	jmp    140003b98 <__pformat_emit_xfloat.isra.0+0xa8>
   140003d4c:	45 85 d2             	test   r10d,r10d
   140003d4f:	75 0f                	jne    140003d60 <__pformat_emit_xfloat.isra.0+0x270>
   140003d51:	c6 06 30             	mov    BYTE PTR [rsi],0x30
   140003d54:	48 83 c6 01          	add    rsi,0x1
   140003d58:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140003d5f:	00 
   140003d60:	48 39 fe             	cmp    rsi,rdi
   140003d63:	0f 84 17 02 00 00    	je     140003f80 <__pformat_emit_xfloat.isra.0+0x490>
   140003d69:	44 8b 53 0c          	mov    r10d,DWORD PTR [rbx+0xc]
   140003d6d:	41 bc 02 00 00 00    	mov    r12d,0x2
   140003d73:	45 85 d2             	test   r10d,r10d
   140003d76:	0f 8e f4 fe ff ff    	jle    140003c70 <__pformat_emit_xfloat.isra.0+0x180>
   140003d7c:	8b 53 10             	mov    edx,DWORD PTR [rbx+0x10]
   140003d7f:	49 89 f1             	mov    r9,rsi
   140003d82:	41 0f bf c0          	movsx  eax,r8w
   140003d86:	49 29 f9             	sub    r9,rdi
   140003d89:	46 8d 1c 0a          	lea    r11d,[rdx+r9*1]
   140003d8d:	85 d2                	test   edx,edx
   140003d8f:	89 ca                	mov    edx,ecx
   140003d91:	45 0f 4f cb          	cmovg  r9d,r11d
   140003d95:	81 e2 c0 01 00 00    	and    edx,0x1c0
   140003d9b:	83 fa 01             	cmp    edx,0x1
   140003d9e:	49 0f bf d0          	movsx  rdx,r8w
   140003da2:	41 83 d9 fa          	sbb    r9d,0xfffffffa
   140003da6:	48 69 d2 67 66 66 66 	imul   rdx,rdx,0x66666667
   140003dad:	c1 f8 1f             	sar    eax,0x1f
   140003db0:	45 89 cb             	mov    r11d,r9d
   140003db3:	48 c1 fa 22          	sar    rdx,0x22
   140003db7:	29 c2                	sub    edx,eax
   140003db9:	74 2e                	je     140003de9 <__pformat_emit_xfloat.isra.0+0x2f9>
   140003dbb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140003dc0:	48 63 c2             	movsxd rax,edx
   140003dc3:	c1 fa 1f             	sar    edx,0x1f
   140003dc6:	41 83 c3 01          	add    r11d,0x1
   140003dca:	48 69 c0 67 66 66 66 	imul   rax,rax,0x66666667
   140003dd1:	48 c1 f8 22          	sar    rax,0x22
   140003dd5:	29 d0                	sub    eax,edx
   140003dd7:	89 c2                	mov    edx,eax
   140003dd9:	75 e5                	jne    140003dc0 <__pformat_emit_xfloat.isra.0+0x2d0>
   140003ddb:	45 89 dc             	mov    r12d,r11d
   140003dde:	45 29 cc             	sub    r12d,r9d
   140003de1:	41 83 c4 02          	add    r12d,0x2
   140003de5:	45 0f bf e4          	movsx  r12d,r12w
   140003de9:	45 39 da             	cmp    r10d,r11d
   140003dec:	0f 8e de 00 00 00    	jle    140003ed0 <__pformat_emit_xfloat.isra.0+0x3e0>
   140003df2:	45 29 da             	sub    r10d,r11d
   140003df5:	f6 c5 06             	test   ch,0x6
   140003df8:	0f 85 fa 00 00 00    	jne    140003ef8 <__pformat_emit_xfloat.isra.0+0x408>
   140003dfe:	41 83 ea 01          	sub    r10d,0x1
   140003e02:	44 89 53 0c          	mov    DWORD PTR [rbx+0xc],r10d
   140003e06:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140003e0d:	00 00 00 
   140003e10:	48 89 da             	mov    rdx,rbx
   140003e13:	b9 20 00 00 00       	mov    ecx,0x20
   140003e18:	e8 e3 e1 ff ff       	call   140002000 <__pformat_putc>
   140003e1d:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003e20:	8d 50 ff             	lea    edx,[rax-0x1]
   140003e23:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140003e26:	85 c0                	test   eax,eax
   140003e28:	7f e6                	jg     140003e10 <__pformat_emit_xfloat.isra.0+0x320>
   140003e2a:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   140003e2d:	f6 c1 80             	test   cl,0x80
   140003e30:	0f 84 43 fe ff ff    	je     140003c79 <__pformat_emit_xfloat.isra.0+0x189>
   140003e36:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140003e3d:	00 00 00 
   140003e40:	48 89 da             	mov    rdx,rbx
   140003e43:	b9 2d 00 00 00       	mov    ecx,0x2d
   140003e48:	e8 b3 e1 ff ff       	call   140002000 <__pformat_putc>
   140003e4d:	e9 39 fe ff ff       	jmp    140003c8b <__pformat_emit_xfloat.isra.0+0x19b>
   140003e52:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003e58:	48 89 da             	mov    rdx,rbx
   140003e5b:	b9 30 00 00 00       	mov    ecx,0x30
   140003e60:	e8 9b e1 ff ff       	call   140002000 <__pformat_putc>
   140003e65:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   140003e68:	8d 50 ff             	lea    edx,[rax-0x1]
   140003e6b:	89 53 10             	mov    DWORD PTR [rbx+0x10],edx
   140003e6e:	85 c0                	test   eax,eax
   140003e70:	7f e6                	jg     140003e58 <__pformat_emit_xfloat.isra.0+0x368>
   140003e72:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   140003e75:	48 89 da             	mov    rdx,rbx
   140003e78:	83 e1 20             	and    ecx,0x20
   140003e7b:	83 c9 50             	or     ecx,0x50
   140003e7e:	e8 7d e1 ff ff       	call   140002000 <__pformat_putc>
   140003e83:	44 01 63 0c          	add    DWORD PTR [rbx+0xc],r12d
   140003e87:	48 89 da             	mov    rdx,rbx
   140003e8a:	48 89 e9             	mov    rcx,rbp
   140003e8d:	81 4b 08 c0 01 00 00 	or     DWORD PTR [rbx+0x8],0x1c0
   140003e94:	48 83 c4 50          	add    rsp,0x50
   140003e98:	5b                   	pop    rbx
   140003e99:	5e                   	pop    rsi
   140003e9a:	5f                   	pop    rdi
   140003e9b:	5d                   	pop    rbp
   140003e9c:	41 5c                	pop    r12
   140003e9e:	e9 5d e5 ff ff       	jmp    140002400 <__pformat_int.isra.0>
   140003ea3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140003ea8:	48 89 d9             	mov    rcx,rbx
   140003eab:	e8 90 f2 ff ff       	call   140003140 <__pformat_emit_radix_point>
   140003eb0:	e9 45 fe ff ff       	jmp    140003cfa <__pformat_emit_xfloat.isra.0+0x20a>
   140003eb5:	0f 1f 00             	nop    DWORD PTR [rax]
   140003eb8:	49 89 d8             	mov    r8,rbx
   140003ebb:	ba 01 00 00 00       	mov    edx,0x1
   140003ec0:	48 8d 4c 24 2e       	lea    rcx,[rsp+0x2e]
   140003ec5:	e8 a6 e1 ff ff       	call   140002070 <__pformat_wputchars>
   140003eca:	e9 2b fe ff ff       	jmp    140003cfa <__pformat_emit_xfloat.isra.0+0x20a>
   140003ecf:	90                   	nop
   140003ed0:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   140003ed7:	e9 94 fd ff ff       	jmp    140003c70 <__pformat_emit_xfloat.isra.0+0x180>
   140003edc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003ee0:	48 89 da             	mov    rdx,rbx
   140003ee3:	b9 2b 00 00 00       	mov    ecx,0x2b
   140003ee8:	e8 13 e1 ff ff       	call   140002000 <__pformat_putc>
   140003eed:	e9 99 fd ff ff       	jmp    140003c8b <__pformat_emit_xfloat.isra.0+0x19b>
   140003ef2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003ef8:	44 89 53 0c          	mov    DWORD PTR [rbx+0xc],r10d
   140003efc:	e9 6f fd ff ff       	jmp    140003c70 <__pformat_emit_xfloat.isra.0+0x180>
   140003f01:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003f08:	85 d2                	test   edx,edx
   140003f0a:	0f 8e 80 00 00 00    	jle    140003f90 <__pformat_emit_xfloat.isra.0+0x4a0>
   140003f10:	31 ed                	xor    ebp,ebp
   140003f12:	45 31 c0             	xor    r8d,r8d
   140003f15:	45 31 c9             	xor    r9d,r9d
   140003f18:	e9 13 fc ff ff       	jmp    140003b30 <__pformat_emit_xfloat.isra.0+0x40>
   140003f1d:	0f 1f 00             	nop    DWORD PTR [rax]
   140003f20:	49 0f bf e8          	movsx  rbp,r8w
   140003f24:	e9 ef fc ff ff       	jmp    140003c18 <__pformat_emit_xfloat.isra.0+0x128>
   140003f29:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003f30:	85 d2                	test   edx,edx
   140003f32:	0f 8f f8 fb ff ff    	jg     140003b30 <__pformat_emit_xfloat.isra.0+0x40>
   140003f38:	e9 f7 fc ff ff       	jmp    140003c34 <__pformat_emit_xfloat.isra.0+0x144>
   140003f3d:	0f 1f 00             	nop    DWORD PTR [rax]
   140003f40:	48 89 da             	mov    rdx,rbx
   140003f43:	b9 20 00 00 00       	mov    ecx,0x20
   140003f48:	e8 b3 e0 ff ff       	call   140002000 <__pformat_putc>
   140003f4d:	e9 39 fd ff ff       	jmp    140003c8b <__pformat_emit_xfloat.isra.0+0x19b>
   140003f52:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003f58:	85 c0                	test   eax,eax
   140003f5a:	0f 84 ec fd ff ff    	je     140003d4c <__pformat_emit_xfloat.isra.0+0x25c>
   140003f60:	83 f8 09             	cmp    eax,0x9
   140003f63:	0f 87 38 fc ff ff    	ja     140003ba1 <__pformat_emit_xfloat.isra.0+0xb1>
   140003f69:	83 c0 30             	add    eax,0x30
   140003f6c:	48 83 c6 01          	add    rsi,0x1
   140003f70:	88 46 ff             	mov    BYTE PTR [rsi-0x1],al
   140003f73:	e9 e8 fd ff ff       	jmp    140003d60 <__pformat_emit_xfloat.isra.0+0x270>
   140003f78:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140003f7f:	00 
   140003f80:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   140003f83:	85 c0                	test   eax,eax
   140003f85:	0f 8f b9 fc ff ff    	jg     140003c44 <__pformat_emit_xfloat.isra.0+0x154>
   140003f8b:	e9 ac fc ff ff       	jmp    140003c3c <__pformat_emit_xfloat.isra.0+0x14c>
   140003f90:	41 8b 48 08          	mov    ecx,DWORD PTR [r8+0x8]
   140003f94:	31 ed                	xor    ebp,ebp
   140003f96:	45 31 c0             	xor    r8d,r8d
   140003f99:	48 8d 7c 24 30       	lea    rdi,[rsp+0x30]
   140003f9e:	e9 99 fc ff ff       	jmp    140003c3c <__pformat_emit_xfloat.isra.0+0x14c>
   140003fa3:	66 90                	xchg   ax,ax
   140003fa5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140003fac:	00 00 00 00 

0000000140003fb0 <__mingw_pformat>:
   140003fb0:	41 57                	push   r15
   140003fb2:	41 56                	push   r14
   140003fb4:	41 55                	push   r13
   140003fb6:	41 54                	push   r12
   140003fb8:	55                   	push   rbp
   140003fb9:	57                   	push   rdi
   140003fba:	56                   	push   rsi
   140003fbb:	53                   	push   rbx
   140003fbc:	48 81 ec a8 00 00 00 	sub    rsp,0xa8
   140003fc3:	48 8b ac 24 10 01 00 	mov    rbp,QWORD PTR [rsp+0x110]
   140003fca:	00 
   140003fcb:	4c 89 cb             	mov    rbx,r9
   140003fce:	89 cf                	mov    edi,ecx
   140003fd0:	49 89 d4             	mov    r12,rdx
   140003fd3:	44 89 c6             	mov    esi,r8d
   140003fd6:	e8 1d 3c 00 00       	call   140007bf8 <_errno>
   140003fdb:	0f be 0b             	movsx  ecx,BYTE PTR [rbx]
   140003fde:	81 e7 00 60 00 00    	and    edi,0x6000
   140003fe4:	31 d2                	xor    edx,edx
   140003fe6:	44 8b 38             	mov    r15d,DWORD PTR [rax]
   140003fe9:	31 c0                	xor    eax,eax
   140003feb:	4c 89 64 24 70       	mov    QWORD PTR [rsp+0x70],r12
   140003ff0:	66 89 84 24 88 00 00 	mov    WORD PTR [rsp+0x88],ax
   140003ff7:	00 
   140003ff8:	89 c8                	mov    eax,ecx
   140003ffa:	89 7c 24 78          	mov    DWORD PTR [rsp+0x78],edi
   140003ffe:	c7 84 24 84 00 00 00 	mov    DWORD PTR [rsp+0x84],0xfffffffd
   140004005:	fd ff ff ff 
   140004009:	c7 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],0x0
   140004010:	00 00 00 00 
   140004014:	66 89 94 24 90 00 00 	mov    WORD PTR [rsp+0x90],dx
   14000401b:	00 
   14000401c:	c7 84 24 94 00 00 00 	mov    DWORD PTR [rsp+0x94],0x0
   140004023:	00 00 00 00 
   140004027:	89 b4 24 98 00 00 00 	mov    DWORD PTR [rsp+0x98],esi
   14000402e:	c7 84 24 9c 00 00 00 	mov    DWORD PTR [rsp+0x9c],0xffffffff
   140004035:	ff ff ff ff 
   140004039:	85 c9                	test   ecx,ecx
   14000403b:	0f 84 36 01 00 00    	je     140004177 <__mingw_pformat+0x1c7>
   140004041:	48 83 c3 01          	add    rbx,0x1
   140004045:	4c 8d 25 d4 62 00 00 	lea    r12,[rip+0x62d4]        # 14000a320 <.rdata+0x20>
   14000404c:	eb 48                	jmp    140004096 <__mingw_pformat+0xe6>
   14000404e:	66 90                	xchg   ax,ax
   140004050:	8b 54 24 78          	mov    edx,DWORD PTR [rsp+0x78]
   140004054:	8b b4 24 94 00 00 00 	mov    esi,DWORD PTR [rsp+0x94]
   14000405b:	f6 c6 40             	test   dh,0x40
   14000405e:	75 09                	jne    140004069 <__mingw_pformat+0xb9>
   140004060:	39 b4 24 98 00 00 00 	cmp    DWORD PTR [rsp+0x98],esi
   140004067:	7e 11                	jle    14000407a <__mingw_pformat+0xca>
   140004069:	4c 8b 44 24 70       	mov    r8,QWORD PTR [rsp+0x70]
   14000406e:	80 e6 20             	and    dh,0x20
   140004071:	75 6d                	jne    1400040e0 <__mingw_pformat+0x130>
   140004073:	48 63 d6             	movsxd rdx,esi
   140004076:	41 88 04 10          	mov    BYTE PTR [r8+rdx*1],al
   14000407a:	83 c6 01             	add    esi,0x1
   14000407d:	89 b4 24 94 00 00 00 	mov    DWORD PTR [rsp+0x94],esi
   140004084:	0f b6 03             	movzx  eax,BYTE PTR [rbx]
   140004087:	48 83 c3 01          	add    rbx,0x1
   14000408b:	0f be c8             	movsx  ecx,al
   14000408e:	85 c9                	test   ecx,ecx
   140004090:	0f 84 da 00 00 00    	je     140004170 <__mingw_pformat+0x1c0>
   140004096:	83 f9 25             	cmp    ecx,0x25
   140004099:	75 b5                	jne    140004050 <__mingw_pformat+0xa0>
   14000409b:	0f b6 03             	movzx  eax,BYTE PTR [rbx]
   14000409e:	89 7c 24 78          	mov    DWORD PTR [rsp+0x78],edi
   1400040a2:	48 c7 44 24 7c ff ff 	mov    QWORD PTR [rsp+0x7c],0xffffffffffffffff
   1400040a9:	ff ff 
   1400040ab:	84 c0                	test   al,al
   1400040ad:	0f 84 bd 00 00 00    	je     140004170 <__mingw_pformat+0x1c0>
   1400040b3:	48 89 de             	mov    rsi,rbx
   1400040b6:	4c 8d 74 24 7c       	lea    r14,[rsp+0x7c]
   1400040bb:	45 31 db             	xor    r11d,r11d
   1400040be:	45 31 d2             	xor    r10d,r10d
   1400040c1:	8d 50 e0             	lea    edx,[rax-0x20]
   1400040c4:	4c 8d 6e 01          	lea    r13,[rsi+0x1]
   1400040c8:	0f be c8             	movsx  ecx,al
   1400040cb:	80 fa 5a             	cmp    dl,0x5a
   1400040ce:	77 40                	ja     140004110 <__mingw_pformat+0x160>
   1400040d0:	0f b6 d2             	movzx  edx,dl
   1400040d3:	49 63 14 94          	movsxd rdx,DWORD PTR [r12+rdx*4]
   1400040d7:	4c 01 e2             	add    rdx,r12
   1400040da:	ff e2                	jmp    rdx
   1400040dc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400040e0:	4c 89 c2             	mov    rdx,r8
   1400040e3:	e8 c0 3a 00 00       	call   140007ba8 <fputc>
   1400040e8:	eb 90                	jmp    14000407a <__mingw_pformat+0xca>
   1400040ea:	80 7e 02 34          	cmp    BYTE PTR [rsi+0x2],0x34
   1400040ee:	0f 84 e5 09 00 00    	je     140004ad9 <__mingw_pformat+0xb29>
   1400040f4:	4c 8d 6e 02          	lea    r13,[rsi+0x2]
   1400040f8:	41 ba 04 00 00 00    	mov    r10d,0x4
   1400040fe:	41 bb 03 00 00 00    	mov    r11d,0x3
   140004104:	b9 36 00 00 00       	mov    ecx,0x36
   140004109:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140004110:	83 e8 30             	sub    eax,0x30
   140004113:	3c 09                	cmp    al,0x9
   140004115:	0f 87 34 0a 00 00    	ja     140004b4f <__mingw_pformat+0xb9f>
   14000411b:	41 83 fa 04          	cmp    r10d,0x4
   14000411f:	0f 84 2a 0a 00 00    	je     140004b4f <__mingw_pformat+0xb9f>
   140004125:	45 85 d2             	test   r10d,r10d
   140004128:	0f 85 2e 07 00 00    	jne    14000485c <__mingw_pformat+0x8ac>
   14000412e:	41 ba 01 00 00 00    	mov    r10d,0x1
   140004134:	41 0f b6 45 00       	movzx  eax,BYTE PTR [r13+0x0]
   140004139:	4d 85 f6             	test   r14,r14
   14000413c:	74 19                	je     140004157 <__mingw_pformat+0x1a7>
   14000413e:	45 8b 06             	mov    r8d,DWORD PTR [r14]
   140004141:	43 8d 14 80          	lea    edx,[r8+r8*4]
   140004145:	45 85 c0             	test   r8d,r8d
   140004148:	44 8d 4c 51 d0       	lea    r9d,[rcx+rdx*2-0x30]
   14000414d:	8d 51 d0             	lea    edx,[rcx-0x30]
   140004150:	41 0f 49 d1          	cmovns edx,r9d
   140004154:	41 89 16             	mov    DWORD PTR [r14],edx
   140004157:	4c 89 ee             	mov    rsi,r13
   14000415a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140004160:	84 c0                	test   al,al
   140004162:	0f 85 59 ff ff ff    	jne    1400040c1 <__mingw_pformat+0x111>
   140004168:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000416f:	00 
   140004170:	8b 8c 24 94 00 00 00 	mov    ecx,DWORD PTR [rsp+0x94]
   140004177:	89 c8                	mov    eax,ecx
   140004179:	48 81 c4 a8 00 00 00 	add    rsp,0xa8
   140004180:	5b                   	pop    rbx
   140004181:	5e                   	pop    rsi
   140004182:	5f                   	pop    rdi
   140004183:	5d                   	pop    rbp
   140004184:	41 5c                	pop    r12
   140004186:	41 5d                	pop    r13
   140004188:	41 5e                	pop    r14
   14000418a:	41 5f                	pop    r15
   14000418c:	c3                   	ret
   14000418d:	0f 1f 00             	nop    DWORD PTR [rax]
   140004190:	81 64 24 78 ff fe ff 	and    DWORD PTR [rsp+0x78],0xfffffeff
   140004197:	ff 
   140004198:	48 8d 5d 08          	lea    rbx,[rbp+0x8]
   14000419c:	41 83 fb 03          	cmp    r11d,0x3
   1400041a0:	0f 84 8b 08 00 00    	je     140004a31 <__mingw_pformat+0xa81>
   1400041a6:	41 83 fb 02          	cmp    r11d,0x2
   1400041aa:	0f 84 9f 07 00 00    	je     14000494f <__mingw_pformat+0x99f>
   1400041b0:	8b 45 00             	mov    eax,DWORD PTR [rbp+0x0]
   1400041b3:	41 83 fb 01          	cmp    r11d,0x1
   1400041b7:	0f 84 f5 08 00 00    	je     140004ab2 <__mingw_pformat+0xb02>
   1400041bd:	89 c2                	mov    edx,eax
   1400041bf:	41 83 fb 05          	cmp    r11d,0x5
   1400041c3:	0f b6 c0             	movzx  eax,al
   1400041c6:	48 0f 45 c2          	cmovne rax,rdx
   1400041ca:	48 89 44 24 60       	mov    QWORD PTR [rsp+0x60],rax
   1400041cf:	83 f9 75             	cmp    ecx,0x75
   1400041d2:	0f 84 f9 07 00 00    	je     1400049d1 <__mingw_pformat+0xa21>
   1400041d8:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   1400041dd:	48 89 c2             	mov    rdx,rax
   1400041e0:	48 89 dd             	mov    rbp,rbx
   1400041e3:	4c 89 eb             	mov    rbx,r13
   1400041e6:	e8 b5 e6 ff ff       	call   1400028a0 <__pformat_xint.isra.0>
   1400041eb:	e9 94 fe ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   1400041f0:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   1400041f4:	41 bb 03 00 00 00    	mov    r11d,0x3
   1400041fa:	4c 89 ee             	mov    rsi,r13
   1400041fd:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004203:	e9 58 ff ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   140004208:	81 4c 24 78 80 00 00 	or     DWORD PTR [rsp+0x78],0x80
   14000420f:	00 
   140004210:	48 8d 5d 08          	lea    rbx,[rbp+0x8]
   140004214:	41 83 fb 03          	cmp    r11d,0x3
   140004218:	0f 84 0a 08 00 00    	je     140004a28 <__mingw_pformat+0xa78>
   14000421e:	41 83 fb 02          	cmp    r11d,0x2
   140004222:	0f 84 1e 07 00 00    	je     140004946 <__mingw_pformat+0x996>
   140004228:	8b 4d 00             	mov    ecx,DWORD PTR [rbp+0x0]
   14000422b:	41 83 fb 01          	cmp    r11d,0x1
   14000422f:	0f 84 74 08 00 00    	je     140004aa9 <__mingw_pformat+0xaf9>
   140004235:	48 63 c1             	movsxd rax,ecx
   140004238:	41 83 fb 05          	cmp    r11d,0x5
   14000423c:	48 0f be c9          	movsx  rcx,cl
   140004240:	48 0f 45 c8          	cmovne rcx,rax
   140004244:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   140004249:	48 89 dd             	mov    rbp,rbx
   14000424c:	4c 89 eb             	mov    rbx,r13
   14000424f:	e8 ac e1 ff ff       	call   140002400 <__pformat_int.isra.0>
   140004254:	e9 2b fe ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   140004259:	41 83 eb 02          	sub    r11d,0x2
   14000425d:	41 83 fb 01          	cmp    r11d,0x1
   140004261:	0f 87 66 06 00 00    	ja     1400048cd <__mingw_pformat+0x91d>
   140004267:	48 8b 5d 00          	mov    rbx,QWORD PTR [rbp+0x0]
   14000426b:	48 8d 05 96 60 00 00 	lea    rax,[rip+0x6096]        # 14000a308 <.rdata+0x8>
   140004272:	48 85 db             	test   rbx,rbx
   140004275:	48 0f 44 d8          	cmove  rbx,rax
   140004279:	8b 84 24 80 00 00 00 	mov    eax,DWORD PTR [rsp+0x80]
   140004280:	85 c0                	test   eax,eax
   140004282:	0f 88 1a 06 00 00    	js     1400048a2 <__mingw_pformat+0x8f2>
   140004288:	89 c2                	mov    edx,eax
   14000428a:	48 89 d9             	mov    rcx,rbx
   14000428d:	e8 ce 38 00 00       	call   140007b60 <wcsnlen>
   140004292:	48 89 d9             	mov    rcx,rbx
   140004295:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   14000429a:	89 c2                	mov    edx,eax
   14000429c:	48 83 c5 08          	add    rbp,0x8
   1400042a0:	e8 cb dd ff ff       	call   140002070 <__pformat_wputchars>
   1400042a5:	4c 89 eb             	mov    rbx,r13
   1400042a8:	e9 d7 fd ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   1400042ad:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   1400042b1:	4c 89 ee             	mov    rsi,r13
   1400042b4:	45 85 d2             	test   r10d,r10d
   1400042b7:	0f 85 a3 fe ff ff    	jne    140004160 <__mingw_pformat+0x1b0>
   1400042bd:	83 4c 24 78 40       	or     DWORD PTR [rsp+0x78],0x40
   1400042c2:	e9 99 fe ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   1400042c7:	48 63 84 24 94 00 00 	movsxd rax,DWORD PTR [rsp+0x94]
   1400042ce:	00 
   1400042cf:	48 8b 4d 00          	mov    rcx,QWORD PTR [rbp+0x0]
   1400042d3:	48 8d 55 08          	lea    rdx,[rbp+0x8]
   1400042d7:	41 83 fb 05          	cmp    r11d,0x5
   1400042db:	0f 84 08 07 00 00    	je     1400049e9 <__mingw_pformat+0xa39>
   1400042e1:	41 83 fb 01          	cmp    r11d,0x1
   1400042e5:	0f 84 4d 06 00 00    	je     140004938 <__mingw_pformat+0x988>
   1400042eb:	41 83 fb 02          	cmp    r11d,0x2
   1400042ef:	74 0a                	je     1400042fb <__mingw_pformat+0x34b>
   1400042f1:	41 83 fb 03          	cmp    r11d,0x3
   1400042f5:	0f 84 b0 06 00 00    	je     1400049ab <__mingw_pformat+0x9fb>
   1400042fb:	89 01                	mov    DWORD PTR [rcx],eax
   1400042fd:	e9 39 06 00 00       	jmp    14000493b <__mingw_pformat+0x98b>
   140004302:	45 85 d2             	test   r10d,r10d
   140004305:	75 0a                	jne    140004311 <__mingw_pformat+0x361>
   140004307:	39 7c 24 78          	cmp    DWORD PTR [rsp+0x78],edi
   14000430b:	0f 84 5f 06 00 00    	je     140004970 <__mingw_pformat+0x9c0>
   140004311:	48 8b 55 00          	mov    rdx,QWORD PTR [rbp+0x0]
   140004315:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   14000431a:	48 83 c5 08          	add    rbp,0x8
   14000431e:	4c 89 eb             	mov    rbx,r13
   140004321:	b9 78 00 00 00       	mov    ecx,0x78
   140004326:	e8 75 e5 ff ff       	call   1400028a0 <__pformat_xint.isra.0>
   14000432b:	e9 54 fd ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   140004330:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004334:	83 4c 24 78 04       	or     DWORD PTR [rsp+0x78],0x4
   140004339:	4c 89 ee             	mov    rsi,r13
   14000433c:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004342:	e9 19 fe ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   140004347:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   14000434b:	83 c8 20             	or     eax,0x20
   14000434e:	89 44 24 78          	mov    DWORD PTR [rsp+0x78],eax
   140004352:	a8 04                	test   al,0x4
   140004354:	0f 84 19 03 00 00    	je     140004673 <__mingw_pformat+0x6c3>
   14000435a:	48 8b 45 00          	mov    rax,QWORD PTR [rbp+0x0]
   14000435e:	db 28                	fld    TBYTE PTR [rax]
   140004360:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   140004364:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   140004369:	48 8d 4c 24 40       	lea    rcx,[rsp+0x40]
   14000436e:	48 83 c5 08          	add    rbp,0x8
   140004372:	4c 89 eb             	mov    rbx,r13
   140004375:	e8 06 f5 ff ff       	call   140003880 <__pformat_float>
   14000437a:	e9 05 fd ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   14000437f:	c7 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],0xffffffff
   140004386:	ff ff ff ff 
   14000438a:	41 83 eb 02          	sub    r11d,0x2
   14000438e:	41 83 fb 01          	cmp    r11d,0x1
   140004392:	0f 86 42 04 00 00    	jbe    1400047da <__mingw_pformat+0x82a>
   140004398:	8b 45 00             	mov    eax,DWORD PTR [rbp+0x0]
   14000439b:	48 8d 4c 24 60       	lea    rcx,[rsp+0x60]
   1400043a0:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   1400043a5:	4c 89 eb             	mov    rbx,r13
   1400043a8:	ba 01 00 00 00       	mov    edx,0x1
   1400043ad:	48 83 c5 08          	add    rbp,0x8
   1400043b1:	88 44 24 60          	mov    BYTE PTR [rsp+0x60],al
   1400043b5:	e8 26 de ff ff       	call   1400021e0 <__pformat_putchars>
   1400043ba:	e9 c5 fc ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   1400043bf:	8b 54 24 78          	mov    edx,DWORD PTR [rsp+0x78]
   1400043c3:	48 8d 5d 08          	lea    rbx,[rbp+0x8]
   1400043c7:	83 ca 20             	or     edx,0x20
   1400043ca:	89 54 24 78          	mov    DWORD PTR [rsp+0x78],edx
   1400043ce:	f6 c2 04             	test   dl,0x4
   1400043d1:	0f 84 16 03 00 00    	je     1400046ed <__mingw_pformat+0x73d>
   1400043d7:	48 8b 45 00          	mov    rax,QWORD PTR [rbp+0x0]
   1400043db:	44 8b 48 08          	mov    r9d,DWORD PTR [rax+0x8]
   1400043df:	4c 8b 00             	mov    r8,QWORD PTR [rax]
   1400043e2:	45 0f bf d1          	movsx  r10d,r9w
   1400043e6:	4c 89 c9             	mov    rcx,r9
   1400043e9:	4d 89 c1             	mov    r9,r8
   1400043ec:	49 c1 e8 20          	shr    r8,0x20
   1400043f0:	41 81 e0 ff ff ff 7f 	and    r8d,0x7fffffff
   1400043f7:	47 8d 1c 12          	lea    r11d,[r10+r10*1]
   1400043fb:	45 09 c8             	or     r8d,r9d
   1400043fe:	45 0f b7 db          	movzx  r11d,r11w
   140004402:	44 89 c0             	mov    eax,r8d
   140004405:	f7 d8                	neg    eax
   140004407:	44 09 c0             	or     eax,r8d
   14000440a:	c1 e8 1f             	shr    eax,0x1f
   14000440d:	44 09 d8             	or     eax,r11d
   140004410:	41 bb fe ff 00 00    	mov    r11d,0xfffe
   140004416:	41 29 c3             	sub    r11d,eax
   140004419:	41 c1 eb 10          	shr    r11d,0x10
   14000441d:	0f 85 8c 04 00 00    	jne    1400048af <__mingw_pformat+0x8ff>
   140004423:	66 85 c9             	test   cx,cx
   140004426:	0f 88 00 05 00 00    	js     14000492c <__mingw_pformat+0x97c>
   14000442c:	66 81 e1 ff 7f       	and    cx,0x7fff
   140004431:	0f 84 c1 04 00 00    	je     1400048f8 <__mingw_pformat+0x948>
   140004437:	66 81 f9 ff 7f       	cmp    cx,0x7fff
   14000443c:	75 09                	jne    140004447 <__mingw_pformat+0x497>
   14000443e:	45 85 c0             	test   r8d,r8d
   140004441:	0f 84 e3 06 00 00    	je     140004b2a <__mingw_pformat+0xb7a>
   140004447:	66 81 e9 ff 3f       	sub    cx,0x3fff
   14000444c:	0f bf d1             	movsx  edx,cx
   14000444f:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   140004454:	4c 89 c9             	mov    rcx,r9
   140004457:	e8 94 f6 ff ff       	call   140003af0 <__pformat_emit_xfloat.isra.0>
   14000445c:	e9 61 04 00 00       	jmp    1400048c2 <__mingw_pformat+0x912>
   140004461:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004465:	3c 6c                	cmp    al,0x6c
   140004467:	0f 84 89 05 00 00    	je     1400049f6 <__mingw_pformat+0xa46>
   14000446d:	4c 89 ee             	mov    rsi,r13
   140004470:	41 bb 02 00 00 00    	mov    r11d,0x2
   140004476:	41 ba 04 00 00 00    	mov    r10d,0x4
   14000447c:	e9 df fc ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   140004481:	b8 0d 00 00 00       	mov    eax,0xd
   140004486:	48 8d 5d 08          	lea    rbx,[rbp+0x8]
   14000448a:	4c 0f a3 d8          	bt     rax,r11
   14000448e:	48 8b 45 00          	mov    rax,QWORD PTR [rbp+0x0]
   140004492:	0f 82 d6 03 00 00    	jb     14000486e <__mingw_pformat+0x8be>
   140004498:	48 85 c0             	test   rax,rax
   14000449b:	0f 84 f9 04 00 00    	je     14000499a <__mingw_pformat+0x9ea>
   1400044a1:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   1400044a5:	48 85 c9             	test   rcx,rcx
   1400044a8:	0f 84 ec 04 00 00    	je     14000499a <__mingw_pformat+0x9ea>
   1400044ae:	0f b7 10             	movzx  edx,WORD PTR [rax]
   1400044b1:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   1400044b6:	48 89 dd             	mov    rbp,rbx
   1400044b9:	4c 89 eb             	mov    rbx,r13
   1400044bc:	e8 1f dd ff ff       	call   1400021e0 <__pformat_putchars>
   1400044c1:	e9 be fb ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   1400044c6:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   1400044ca:	3c 68                	cmp    al,0x68
   1400044cc:	0f 84 3d 05 00 00    	je     140004a0f <__mingw_pformat+0xa5f>
   1400044d2:	4c 89 ee             	mov    rsi,r13
   1400044d5:	41 bb 01 00 00 00    	mov    r11d,0x1
   1400044db:	41 ba 04 00 00 00    	mov    r10d,0x4
   1400044e1:	e9 7a fc ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   1400044e6:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   1400044ea:	83 c8 20             	or     eax,0x20
   1400044ed:	89 44 24 78          	mov    DWORD PTR [rsp+0x78],eax
   1400044f1:	a8 04                	test   al,0x4
   1400044f3:	0f 84 92 01 00 00    	je     14000468b <__mingw_pformat+0x6db>
   1400044f9:	48 8b 45 00          	mov    rax,QWORD PTR [rbp+0x0]
   1400044fd:	db 28                	fld    TBYTE PTR [rax]
   1400044ff:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   140004503:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   140004508:	48 8d 4c 24 40       	lea    rcx,[rsp+0x40]
   14000450d:	48 83 c5 08          	add    rbp,0x8
   140004511:	4c 89 eb             	mov    rbx,r13
   140004514:	e8 47 f4 ff ff       	call   140003960 <__pformat_gfloat>
   140004519:	e9 66 fb ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   14000451e:	44 89 f9             	mov    ecx,r15d
   140004521:	4c 89 eb             	mov    rbx,r13
   140004524:	e8 1f 37 00 00       	call   140007c48 <strerror>
   140004529:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   14000452e:	48 89 c1             	mov    rcx,rax
   140004531:	e8 ea dd ff ff       	call   140002320 <__pformat_puts>
   140004536:	e9 49 fb ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   14000453b:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   14000453f:	4c 89 ee             	mov    rsi,r13
   140004542:	45 85 d2             	test   r10d,r10d
   140004545:	0f 85 15 fc ff ff    	jne    140004160 <__mingw_pformat+0x1b0>
   14000454b:	81 4c 24 78 00 08 00 	or     DWORD PTR [rsp+0x78],0x800
   140004552:	00 
   140004553:	e9 08 fc ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   140004558:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   14000455c:	8b 9c 24 94 00 00 00 	mov    ebx,DWORD PTR [rsp+0x94]
   140004563:	f6 c4 40             	test   ah,0x40
   140004566:	75 09                	jne    140004571 <__mingw_pformat+0x5c1>
   140004568:	39 9c 24 98 00 00 00 	cmp    DWORD PTR [rsp+0x98],ebx
   14000456f:	7e 15                	jle    140004586 <__mingw_pformat+0x5d6>
   140004571:	48 8b 54 24 70       	mov    rdx,QWORD PTR [rsp+0x70]
   140004576:	f6 c4 20             	test   ah,0x20
   140004579:	0f 85 1b 05 00 00    	jne    140004a9a <__mingw_pformat+0xaea>
   14000457f:	48 63 c3             	movsxd rax,ebx
   140004582:	c6 04 02 25          	mov    BYTE PTR [rdx+rax*1],0x25
   140004586:	83 c3 01             	add    ebx,0x1
   140004589:	89 9c 24 94 00 00 00 	mov    DWORD PTR [rsp+0x94],ebx
   140004590:	4c 89 eb             	mov    rbx,r13
   140004593:	e9 ec fa ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   140004598:	45 85 d2             	test   r10d,r10d
   14000459b:	0f 84 99 04 00 00    	je     140004a3a <__mingw_pformat+0xa8a>
   1400045a1:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   1400045a5:	e9 ad fb ff ff       	jmp    140004157 <__mingw_pformat+0x1a7>
   1400045aa:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   1400045ae:	4d 85 f6             	test   r14,r14
   1400045b1:	74 58                	je     14000460b <__mingw_pformat+0x65b>
   1400045b3:	41 f7 c2 fd ff ff ff 	test   r10d,0xfffffffd
   1400045ba:	0f 85 27 03 00 00    	jne    1400048e7 <__mingw_pformat+0x937>
   1400045c0:	8b 55 00             	mov    edx,DWORD PTR [rbp+0x0]
   1400045c3:	48 8d 4d 08          	lea    rcx,[rbp+0x8]
   1400045c7:	41 89 16             	mov    DWORD PTR [r14],edx
   1400045ca:	85 d2                	test   edx,edx
   1400045cc:	0f 88 e8 04 00 00    	js     140004aba <__mingw_pformat+0xb0a>
   1400045d2:	48 89 cd             	mov    rbp,rcx
   1400045d5:	4c 89 ee             	mov    rsi,r13
   1400045d8:	45 31 f6             	xor    r14d,r14d
   1400045db:	e9 80 fb ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   1400045e0:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   1400045e4:	4c 89 ee             	mov    rsi,r13
   1400045e7:	45 85 d2             	test   r10d,r10d
   1400045ea:	0f 85 70 fb ff ff    	jne    140004160 <__mingw_pformat+0x1b0>
   1400045f0:	81 4c 24 78 00 01 00 	or     DWORD PTR [rsp+0x78],0x100
   1400045f7:	00 
   1400045f8:	e9 63 fb ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   1400045fd:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004601:	41 83 fa 01          	cmp    r10d,0x1
   140004605:	0f 86 a5 03 00 00    	jbe    1400049b0 <__mingw_pformat+0xa00>
   14000460b:	4c 89 ee             	mov    rsi,r13
   14000460e:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004614:	e9 47 fb ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   140004619:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   14000461d:	a8 04                	test   al,0x4
   14000461f:	0f 84 9e 01 00 00    	je     1400047c3 <__mingw_pformat+0x813>
   140004625:	48 8b 45 00          	mov    rax,QWORD PTR [rbp+0x0]
   140004629:	db 28                	fld    TBYTE PTR [rax]
   14000462b:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   14000462f:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   140004634:	48 8d 4c 24 40       	lea    rcx,[rsp+0x40]
   140004639:	48 83 c5 08          	add    rbp,0x8
   14000463d:	4c 89 eb             	mov    rbx,r13
   140004640:	e8 9b f1 ff ff       	call   1400037e0 <__pformat_efloat>
   140004645:	e9 3a fa ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   14000464a:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   14000464e:	4c 89 ee             	mov    rsi,r13
   140004651:	45 85 d2             	test   r10d,r10d
   140004654:	0f 85 06 fb ff ff    	jne    140004160 <__mingw_pformat+0x1b0>
   14000465a:	81 4c 24 78 00 04 00 	or     DWORD PTR [rsp+0x78],0x400
   140004661:	00 
   140004662:	e9 f9 fa ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   140004667:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   14000466b:	a8 04                	test   al,0x4
   14000466d:	0f 85 e7 fc ff ff    	jne    14000435a <__mingw_pformat+0x3aa>
   140004673:	dd 45 00             	fld    QWORD PTR [rbp+0x0]
   140004676:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   14000467a:	e9 e5 fc ff ff       	jmp    140004364 <__mingw_pformat+0x3b4>
   14000467f:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   140004683:	a8 04                	test   al,0x4
   140004685:	0f 85 6e fe ff ff    	jne    1400044f9 <__mingw_pformat+0x549>
   14000468b:	dd 45 00             	fld    QWORD PTR [rbp+0x0]
   14000468e:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   140004692:	e9 6c fe ff ff       	jmp    140004503 <__mingw_pformat+0x553>
   140004697:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   14000469b:	3c 36                	cmp    al,0x36
   14000469d:	0f 84 47 fa ff ff    	je     1400040ea <__mingw_pformat+0x13a>
   1400046a3:	3c 33                	cmp    al,0x33
   1400046a5:	0f 84 5d 02 00 00    	je     140004908 <__mingw_pformat+0x958>
   1400046ab:	4c 89 ee             	mov    rsi,r13
   1400046ae:	41 bb 03 00 00 00    	mov    r11d,0x3
   1400046b4:	41 ba 04 00 00 00    	mov    r10d,0x4
   1400046ba:	e9 a1 fa ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   1400046bf:	45 85 d2             	test   r10d,r10d
   1400046c2:	0f 85 85 01 00 00    	jne    14000484d <__mingw_pformat+0x89d>
   1400046c8:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   1400046cc:	81 4c 24 78 00 02 00 	or     DWORD PTR [rsp+0x78],0x200
   1400046d3:	00 
   1400046d4:	4c 89 ee             	mov    rsi,r13
   1400046d7:	e9 84 fa ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   1400046dc:	8b 54 24 78          	mov    edx,DWORD PTR [rsp+0x78]
   1400046e0:	48 8d 5d 08          	lea    rbx,[rbp+0x8]
   1400046e4:	f6 c2 04             	test   dl,0x4
   1400046e7:	0f 85 ea fc ff ff    	jne    1400043d7 <__mingw_pformat+0x427>
   1400046ed:	f2 0f 10 45 00       	movsd  xmm0,QWORD PTR [rbp+0x0]
   1400046f2:	66 48 0f 7e c1       	movq   rcx,xmm0
   1400046f7:	49 89 c8             	mov    r8,rcx
   1400046fa:	89 c8                	mov    eax,ecx
   1400046fc:	49 c1 e8 20          	shr    r8,0x20
   140004700:	f7 d8                	neg    eax
   140004702:	45 89 c1             	mov    r9d,r8d
   140004705:	09 c8                	or     eax,ecx
   140004707:	41 81 e1 ff ff ff 7f 	and    r9d,0x7fffffff
   14000470e:	c1 e8 1f             	shr    eax,0x1f
   140004711:	44 09 c8             	or     eax,r9d
   140004714:	41 b9 00 00 f0 7f    	mov    r9d,0x7ff00000
   14000471a:	41 39 c1             	cmp    r9d,eax
   14000471d:	0f 88 8c 01 00 00    	js     1400048af <__mingw_pformat+0x8ff>
   140004723:	f2 0f 11 44 24 20    	movsd  QWORD PTR [rsp+0x20],xmm0
   140004729:	dd 44 24 20          	fld    QWORD PTR [rsp+0x20]
   14000472d:	db 7c 24 20          	fstp   TBYTE PTR [rsp+0x20]
   140004731:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   140004736:	66 85 c0             	test   ax,ax
   140004739:	79 07                	jns    140004742 <__mingw_pformat+0x792>
   14000473b:	80 ca 80             	or     dl,0x80
   14000473e:	89 54 24 78          	mov    DWORD PTR [rsp+0x78],edx
   140004742:	44 89 c2             	mov    edx,r8d
   140004745:	41 81 e0 00 00 f0 7f 	and    r8d,0x7ff00000
   14000474c:	81 e2 ff ff 0f 00    	and    edx,0xfffff
   140004752:	41 81 f8 00 00 f0 7f 	cmp    r8d,0x7ff00000
   140004759:	41 0f 95 c1          	setne  r9b
   14000475d:	09 ca                	or     edx,ecx
   14000475f:	0f 95 c1             	setne  cl
   140004762:	41 08 c9             	or     r9b,cl
   140004765:	0f 85 97 00 00 00    	jne    140004802 <__mingw_pformat+0x852>
   14000476b:	44 09 c2             	or     edx,r8d
   14000476e:	0f 84 8e 00 00 00    	je     140004802 <__mingw_pformat+0x852>
   140004774:	89 c1                	mov    ecx,eax
   140004776:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   14000477b:	48 8d 15 98 5b 00 00 	lea    rdx,[rip+0x5b98]        # 14000a31a <.rdata+0x1a>
   140004782:	81 e1 00 80 00 00    	and    ecx,0x8000
   140004788:	e8 e3 db ff ff       	call   140002370 <__pformat_emit_inf_or_nan>
   14000478d:	e9 30 01 00 00       	jmp    1400048c2 <__mingw_pformat+0x912>
   140004792:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140004798:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   14000479c:	41 bb 02 00 00 00    	mov    r11d,0x2
   1400047a2:	4c 89 ee             	mov    rsi,r13
   1400047a5:	41 ba 04 00 00 00    	mov    r10d,0x4
   1400047ab:	e9 b0 f9 ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   1400047b0:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   1400047b4:	83 c8 20             	or     eax,0x20
   1400047b7:	89 44 24 78          	mov    DWORD PTR [rsp+0x78],eax
   1400047bb:	a8 04                	test   al,0x4
   1400047bd:	0f 85 62 fe ff ff    	jne    140004625 <__mingw_pformat+0x675>
   1400047c3:	dd 45 00             	fld    QWORD PTR [rbp+0x0]
   1400047c6:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   1400047ca:	e9 60 fe ff ff       	jmp    14000462f <__mingw_pformat+0x67f>
   1400047cf:	c7 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],0xffffffff
   1400047d6:	ff ff ff ff 
   1400047da:	8b 45 00             	mov    eax,DWORD PTR [rbp+0x0]
   1400047dd:	48 8d 4c 24 60       	lea    rcx,[rsp+0x60]
   1400047e2:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   1400047e7:	4c 89 eb             	mov    rbx,r13
   1400047ea:	ba 01 00 00 00       	mov    edx,0x1
   1400047ef:	48 83 c5 08          	add    rbp,0x8
   1400047f3:	66 89 44 24 60       	mov    WORD PTR [rsp+0x60],ax
   1400047f8:	e8 73 d8 ff ff       	call   140002070 <__pformat_wputchars>
   1400047fd:	e9 82 f8 ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   140004802:	4c 8b 44 24 20       	mov    r8,QWORD PTR [rsp+0x20]
   140004807:	66 25 ff 7f          	and    ax,0x7fff
   14000480b:	0f 84 4f 01 00 00    	je     140004960 <__mingw_pformat+0x9b0>
   140004811:	66 3d 00 3c          	cmp    ax,0x3c00
   140004815:	0f 8f 3c 01 00 00    	jg     140004957 <__mingw_pformat+0x9a7>
   14000481b:	0f bf d0             	movsx  edx,ax
   14000481e:	b9 01 3c 00 00       	mov    ecx,0x3c01
   140004823:	29 d1                	sub    ecx,edx
   140004825:	49 d3 e8             	shr    r8,cl
   140004828:	01 c8                	add    eax,ecx
   14000482a:	66 2d fc 3f          	sub    ax,0x3ffc
   14000482e:	4c 89 c1             	mov    rcx,r8
   140004831:	0f bf d0             	movsx  edx,ax
   140004834:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   140004839:	48 89 dd             	mov    rbp,rbx
   14000483c:	48 c1 e9 03          	shr    rcx,0x3
   140004840:	4c 89 eb             	mov    rbx,r13
   140004843:	e8 a8 f2 ff ff       	call   140003af0 <__pformat_emit_xfloat.isra.0>
   140004848:	e9 37 f8 ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   14000484d:	41 83 fa 04          	cmp    r10d,0x4
   140004851:	0f 84 f8 02 00 00    	je     140004b4f <__mingw_pformat+0xb9f>
   140004857:	b9 30 00 00 00       	mov    ecx,0x30
   14000485c:	41 83 fa 02          	cmp    r10d,0x2
   140004860:	b8 03 00 00 00       	mov    eax,0x3
   140004865:	44 0f 44 d0          	cmove  r10d,eax
   140004869:	e9 c6 f8 ff ff       	jmp    140004134 <__mingw_pformat+0x184>
   14000486e:	48 85 c0             	test   rax,rax
   140004871:	0f 84 12 01 00 00    	je     140004989 <__mingw_pformat+0x9d9>
   140004877:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   14000487b:	48 85 c9             	test   rcx,rcx
   14000487e:	0f 84 05 01 00 00    	je     140004989 <__mingw_pformat+0x9d9>
   140004884:	0f b7 10             	movzx  edx,WORD PTR [rax]
   140004887:	66 d1 ea             	shr    dx,1
   14000488a:	0f b7 d2             	movzx  edx,dx
   14000488d:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   140004892:	48 89 dd             	mov    rbp,rbx
   140004895:	4c 89 eb             	mov    rbx,r13
   140004898:	e8 d3 d7 ff ff       	call   140002070 <__pformat_wputchars>
   14000489d:	e9 e2 f7 ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   1400048a2:	48 89 d9             	mov    rcx,rbx
   1400048a5:	e8 ae 32 00 00       	call   140007b58 <wcslen>
   1400048aa:	e9 e3 f9 ff ff       	jmp    140004292 <__mingw_pformat+0x2e2>
   1400048af:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   1400048b4:	48 8d 15 5b 5a 00 00 	lea    rdx,[rip+0x5a5b]        # 14000a316 <.rdata+0x16>
   1400048bb:	31 c9                	xor    ecx,ecx
   1400048bd:	e8 ae da ff ff       	call   140002370 <__pformat_emit_inf_or_nan>
   1400048c2:	48 89 dd             	mov    rbp,rbx
   1400048c5:	4c 89 eb             	mov    rbx,r13
   1400048c8:	e9 b7 f7 ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   1400048cd:	48 8b 4d 00          	mov    rcx,QWORD PTR [rbp+0x0]
   1400048d1:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   1400048d6:	48 83 c5 08          	add    rbp,0x8
   1400048da:	4c 89 eb             	mov    rbx,r13
   1400048dd:	e8 3e da ff ff       	call   140002320 <__pformat_puts>
   1400048e2:	e9 9d f7 ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   1400048e7:	4c 89 ee             	mov    rsi,r13
   1400048ea:	45 31 f6             	xor    r14d,r14d
   1400048ed:	41 ba 04 00 00 00    	mov    r10d,0x4
   1400048f3:	e9 68 f8 ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   1400048f8:	4d 85 c9             	test   r9,r9
   1400048fb:	b8 02 c0 ff ff       	mov    eax,0xffffc002
   140004900:	0f 45 c8             	cmovne ecx,eax
   140004903:	e9 44 fb ff ff       	jmp    14000444c <__mingw_pformat+0x49c>
   140004908:	80 7e 02 32          	cmp    BYTE PTR [rsi+0x2],0x32
   14000490c:	0f 84 e0 01 00 00    	je     140004af2 <__mingw_pformat+0xb42>
   140004912:	4c 8d 6e 02          	lea    r13,[rsi+0x2]
   140004916:	41 ba 04 00 00 00    	mov    r10d,0x4
   14000491c:	41 bb 03 00 00 00    	mov    r11d,0x3
   140004922:	b9 33 00 00 00       	mov    ecx,0x33
   140004927:	e9 e4 f7 ff ff       	jmp    140004110 <__mingw_pformat+0x160>
   14000492c:	80 ca 80             	or     dl,0x80
   14000492f:	89 54 24 78          	mov    DWORD PTR [rsp+0x78],edx
   140004933:	e9 f4 fa ff ff       	jmp    14000442c <__mingw_pformat+0x47c>
   140004938:	66 89 01             	mov    WORD PTR [rcx],ax
   14000493b:	48 89 d5             	mov    rbp,rdx
   14000493e:	4c 89 eb             	mov    rbx,r13
   140004941:	e9 3e f7 ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   140004946:	48 63 4d 00          	movsxd rcx,DWORD PTR [rbp+0x0]
   14000494a:	e9 f5 f8 ff ff       	jmp    140004244 <__mingw_pformat+0x294>
   14000494f:	8b 45 00             	mov    eax,DWORD PTR [rbp+0x0]
   140004952:	e9 73 f8 ff ff       	jmp    1400041ca <__mingw_pformat+0x21a>
   140004957:	66 85 c0             	test   ax,ax
   14000495a:	0f 85 ca fe ff ff    	jne    14000482a <__mingw_pformat+0x87a>
   140004960:	4d 85 c0             	test   r8,r8
   140004963:	ba 05 fc ff ff       	mov    edx,0xfffffc05
   140004968:	0f 45 c2             	cmovne eax,edx
   14000496b:	e9 be fe ff ff       	jmp    14000482e <__mingw_pformat+0x87e>
   140004970:	c7 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],0x10
   140004977:	10 00 00 00 
   14000497b:	89 f8                	mov    eax,edi
   14000497d:	80 cc 02             	or     ah,0x2
   140004980:	89 44 24 78          	mov    DWORD PTR [rsp+0x78],eax
   140004984:	e9 88 f9 ff ff       	jmp    140004311 <__mingw_pformat+0x361>
   140004989:	48 8d 0d 78 59 00 00 	lea    rcx,[rip+0x5978]        # 14000a308 <.rdata+0x8>
   140004990:	ba 06 00 00 00       	mov    edx,0x6
   140004995:	e9 f3 fe ff ff       	jmp    14000488d <__mingw_pformat+0x8dd>
   14000499a:	48 8d 0d 5f 59 00 00 	lea    rcx,[rip+0x595f]        # 14000a300 <.rdata>
   1400049a1:	ba 06 00 00 00       	mov    edx,0x6
   1400049a6:	e9 06 fb ff ff       	jmp    1400044b1 <__mingw_pformat+0x501>
   1400049ab:	48 89 01             	mov    QWORD PTR [rcx],rax
   1400049ae:	eb 8b                	jmp    14000493b <__mingw_pformat+0x98b>
   1400049b0:	c7 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],0x0
   1400049b7:	00 00 00 00 
   1400049bb:	4c 89 ee             	mov    rsi,r13
   1400049be:	4c 8d b4 24 80 00 00 	lea    r14,[rsp+0x80]
   1400049c5:	00 
   1400049c6:	41 ba 02 00 00 00    	mov    r10d,0x2
   1400049cc:	e9 8f f7 ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   1400049d1:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   1400049d6:	48 89 c1             	mov    rcx,rax
   1400049d9:	48 89 dd             	mov    rbp,rbx
   1400049dc:	4c 89 eb             	mov    rbx,r13
   1400049df:	e8 1c da ff ff       	call   140002400 <__pformat_int.isra.0>
   1400049e4:	e9 9b f6 ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   1400049e9:	88 01                	mov    BYTE PTR [rcx],al
   1400049eb:	48 89 d5             	mov    rbp,rdx
   1400049ee:	4c 89 eb             	mov    rbx,r13
   1400049f1:	e9 8e f6 ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   1400049f6:	0f b6 46 02          	movzx  eax,BYTE PTR [rsi+0x2]
   1400049fa:	41 bb 03 00 00 00    	mov    r11d,0x3
   140004a00:	48 83 c6 02          	add    rsi,0x2
   140004a04:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004a0a:	e9 51 f7 ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   140004a0f:	0f b6 46 02          	movzx  eax,BYTE PTR [rsi+0x2]
   140004a13:	41 bb 05 00 00 00    	mov    r11d,0x5
   140004a19:	48 83 c6 02          	add    rsi,0x2
   140004a1d:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004a23:	e9 38 f7 ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   140004a28:	48 8b 4d 00          	mov    rcx,QWORD PTR [rbp+0x0]
   140004a2c:	e9 13 f8 ff ff       	jmp    140004244 <__mingw_pformat+0x294>
   140004a31:	48 8b 45 00          	mov    rax,QWORD PTR [rbp+0x0]
   140004a35:	e9 90 f7 ff ff       	jmp    1400041ca <__mingw_pformat+0x21a>
   140004a3a:	44 89 54 24 3c       	mov    DWORD PTR [rsp+0x3c],r10d
   140004a3f:	44 89 5c 24 20       	mov    DWORD PTR [rsp+0x20],r11d
   140004a44:	81 4c 24 78 00 10 00 	or     DWORD PTR [rsp+0x78],0x1000
   140004a4b:	00 
   140004a4c:	48 c7 44 24 60 00 00 	mov    QWORD PTR [rsp+0x60],0x0
   140004a53:	00 00 
   140004a55:	e8 1e 32 00 00       	call   140007c78 <localeconv>
   140004a5a:	48 8d 4c 24 5e       	lea    rcx,[rsp+0x5e]
   140004a5f:	4c 8d 4c 24 60       	lea    r9,[rsp+0x60]
   140004a64:	41 b8 10 00 00 00    	mov    r8d,0x10
   140004a6a:	48 8b 50 08          	mov    rdx,QWORD PTR [rax+0x8]
   140004a6e:	e8 5d 32 00 00       	call   140007cd0 <mbrtowc>
   140004a73:	44 8b 5c 24 20       	mov    r11d,DWORD PTR [rsp+0x20]
   140004a78:	44 8b 54 24 3c       	mov    r10d,DWORD PTR [rsp+0x3c]
   140004a7d:	85 c0                	test   eax,eax
   140004a7f:	7e 0d                	jle    140004a8e <__mingw_pformat+0xade>
   140004a81:	0f b7 54 24 5e       	movzx  edx,WORD PTR [rsp+0x5e]
   140004a86:	66 89 94 24 90 00 00 	mov    WORD PTR [rsp+0x90],dx
   140004a8d:	00 
   140004a8e:	89 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],eax
   140004a95:	e9 07 fb ff ff       	jmp    1400045a1 <__mingw_pformat+0x5f1>
   140004a9a:	b9 25 00 00 00       	mov    ecx,0x25
   140004a9f:	e8 04 31 00 00       	call   140007ba8 <fputc>
   140004aa4:	e9 dd fa ff ff       	jmp    140004586 <__mingw_pformat+0x5d6>
   140004aa9:	48 0f bf c9          	movsx  rcx,cx
   140004aad:	e9 92 f7 ff ff       	jmp    140004244 <__mingw_pformat+0x294>
   140004ab2:	0f b7 c0             	movzx  eax,ax
   140004ab5:	e9 10 f7 ff ff       	jmp    1400041ca <__mingw_pformat+0x21a>
   140004aba:	45 85 d2             	test   r10d,r10d
   140004abd:	75 4c                	jne    140004b0b <__mingw_pformat+0xb5b>
   140004abf:	f7 5c 24 7c          	neg    DWORD PTR [rsp+0x7c]
   140004ac3:	48 89 cd             	mov    rbp,rcx
   140004ac6:	4c 89 ee             	mov    rsi,r13
   140004ac9:	45 31 f6             	xor    r14d,r14d
   140004acc:	81 4c 24 78 00 04 00 	or     DWORD PTR [rsp+0x78],0x400
   140004ad3:	00 
   140004ad4:	e9 87 f6 ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   140004ad9:	0f b6 46 03          	movzx  eax,BYTE PTR [rsi+0x3]
   140004add:	41 bb 03 00 00 00    	mov    r11d,0x3
   140004ae3:	48 83 c6 03          	add    rsi,0x3
   140004ae7:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004aed:	e9 6e f6 ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   140004af2:	0f b6 46 03          	movzx  eax,BYTE PTR [rsi+0x3]
   140004af6:	41 bb 02 00 00 00    	mov    r11d,0x2
   140004afc:	48 83 c6 03          	add    rsi,0x3
   140004b00:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004b06:	e9 55 f6 ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   140004b0b:	48 89 cd             	mov    rbp,rcx
   140004b0e:	4c 89 ee             	mov    rsi,r13
   140004b11:	45 31 f6             	xor    r14d,r14d
   140004b14:	41 ba 02 00 00 00    	mov    r10d,0x2
   140004b1a:	c7 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],0xffffffff
   140004b21:	ff ff ff ff 
   140004b25:	e9 36 f6 ff ff       	jmp    140004160 <__mingw_pformat+0x1b0>
   140004b2a:	44 89 d1             	mov    ecx,r10d
   140004b2d:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   140004b32:	48 8d 15 e1 57 00 00 	lea    rdx,[rip+0x57e1]        # 14000a31a <.rdata+0x1a>
   140004b39:	48 89 dd             	mov    rbp,rbx
   140004b3c:	81 e1 00 80 00 00    	and    ecx,0x8000
   140004b42:	4c 89 eb             	mov    rbx,r13
   140004b45:	e8 26 d8 ff ff       	call   140002370 <__pformat_emit_inf_or_nan>
   140004b4a:	e9 35 f5 ff ff       	jmp    140004084 <__mingw_pformat+0xd4>
   140004b4f:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   140004b53:	8b b4 24 94 00 00 00 	mov    esi,DWORD PTR [rsp+0x94]
   140004b5a:	f6 c4 40             	test   ah,0x40
   140004b5d:	75 0d                	jne    140004b6c <__mingw_pformat+0xbbc>
   140004b5f:	39 b4 24 98 00 00 00 	cmp    DWORD PTR [rsp+0x98],esi
   140004b66:	0f 8e 0e f5 ff ff    	jle    14000407a <__mingw_pformat+0xca>
   140004b6c:	48 8b 54 24 70       	mov    rdx,QWORD PTR [rsp+0x70]
   140004b71:	f6 c4 20             	test   ah,0x20
   140004b74:	75 0c                	jne    140004b82 <__mingw_pformat+0xbd2>
   140004b76:	48 63 c6             	movsxd rax,esi
   140004b79:	c6 04 02 25          	mov    BYTE PTR [rdx+rax*1],0x25
   140004b7d:	e9 f8 f4 ff ff       	jmp    14000407a <__mingw_pformat+0xca>
   140004b82:	b9 25 00 00 00       	mov    ecx,0x25
   140004b87:	e8 1c 30 00 00       	call   140007ba8 <fputc>
   140004b8c:	e9 e9 f4 ff ff       	jmp    14000407a <__mingw_pformat+0xca>
   140004b91:	90                   	nop
   140004b92:	90                   	nop
   140004b93:	90                   	nop
   140004b94:	90                   	nop
   140004b95:	90                   	nop
   140004b96:	90                   	nop
   140004b97:	90                   	nop
   140004b98:	90                   	nop
   140004b99:	90                   	nop
   140004b9a:	90                   	nop
   140004b9b:	90                   	nop
   140004b9c:	90                   	nop
   140004b9d:	90                   	nop
   140004b9e:	90                   	nop
   140004b9f:	90                   	nop
   140004ba0:	90                   	nop
   140004ba1:	90                   	nop
   140004ba2:	90                   	nop
   140004ba3:	90                   	nop
   140004ba4:	90                   	nop
   140004ba5:	90                   	nop
   140004ba6:	90                   	nop
   140004ba7:	90                   	nop
   140004ba8:	90                   	nop
   140004ba9:	90                   	nop
   140004baa:	90                   	nop
   140004bab:	90                   	nop
   140004bac:	90                   	nop
   140004bad:	90                   	nop
   140004bae:	90                   	nop
   140004baf:	90                   	nop
   140004bb0:	90                   	nop
   140004bb1:	90                   	nop
   140004bb2:	90                   	nop
   140004bb3:	90                   	nop
   140004bb4:	90                   	nop
   140004bb5:	90                   	nop
   140004bb6:	90                   	nop
   140004bb7:	90                   	nop
   140004bb8:	90                   	nop
   140004bb9:	90                   	nop
   140004bba:	90                   	nop
   140004bbb:	90                   	nop
   140004bbc:	90                   	nop
   140004bbd:	90                   	nop
   140004bbe:	90                   	nop
   140004bbf:	90                   	nop

0000000140004bc0 <__rv_alloc_D2A>:
   140004bc0:	53                   	push   rbx
   140004bc1:	48 83 ec 20          	sub    rsp,0x20
   140004bc5:	31 db                	xor    ebx,ebx
   140004bc7:	83 f9 1b             	cmp    ecx,0x1b
   140004bca:	7e 20                	jle    140004bec <__rv_alloc_D2A+0x2c>
   140004bcc:	b8 04 00 00 00       	mov    eax,0x4
   140004bd1:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140004bd5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140004bdc:	00 00 00 00 
   140004be0:	01 c0                	add    eax,eax
   140004be2:	83 c3 01             	add    ebx,0x1
   140004be5:	8d 50 17             	lea    edx,[rax+0x17]
   140004be8:	39 ca                	cmp    edx,ecx
   140004bea:	7c f4                	jl     140004be0 <__rv_alloc_D2A+0x20>
   140004bec:	89 d9                	mov    ecx,ebx
   140004bee:	e8 cd 20 00 00       	call   140006cc0 <__Balloc_D2A>
   140004bf3:	89 18                	mov    DWORD PTR [rax],ebx
   140004bf5:	48 83 c0 04          	add    rax,0x4
   140004bf9:	48 83 c4 20          	add    rsp,0x20
   140004bfd:	5b                   	pop    rbx
   140004bfe:	c3                   	ret
   140004bff:	90                   	nop

0000000140004c00 <__nrv_alloc_D2A>:
   140004c00:	57                   	push   rdi
   140004c01:	56                   	push   rsi
   140004c02:	53                   	push   rbx
   140004c03:	48 83 ec 20          	sub    rsp,0x20
   140004c07:	48 89 cb             	mov    rbx,rcx
   140004c0a:	48 89 d7             	mov    rdi,rdx
   140004c0d:	41 83 f8 1b          	cmp    r8d,0x1b
   140004c11:	7e 75                	jle    140004c88 <__nrv_alloc_D2A+0x88>
   140004c13:	b8 04 00 00 00       	mov    eax,0x4
   140004c18:	31 f6                	xor    esi,esi
   140004c1a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140004c20:	01 c0                	add    eax,eax
   140004c22:	83 c6 01             	add    esi,0x1
   140004c25:	8d 50 17             	lea    edx,[rax+0x17]
   140004c28:	41 39 d0             	cmp    r8d,edx
   140004c2b:	7f f3                	jg     140004c20 <__nrv_alloc_D2A+0x20>
   140004c2d:	89 f1                	mov    ecx,esi
   140004c2f:	e8 8c 20 00 00       	call   140006cc0 <__Balloc_D2A>
   140004c34:	89 30                	mov    DWORD PTR [rax],esi
   140004c36:	0f b6 13             	movzx  edx,BYTE PTR [rbx]
   140004c39:	4c 8d 40 04          	lea    r8,[rax+0x4]
   140004c3d:	88 50 04             	mov    BYTE PTR [rax+0x4],dl
   140004c40:	84 d2                	test   dl,dl
   140004c42:	74 4c                	je     140004c90 <__nrv_alloc_D2A+0x90>
   140004c44:	48 8d 4b 01          	lea    rcx,[rbx+0x1]
   140004c48:	4c 89 c0             	mov    rax,r8
   140004c4b:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140004c52:	00 00 00 
   140004c55:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140004c5c:	00 00 00 00 
   140004c60:	0f b6 11             	movzx  edx,BYTE PTR [rcx]
   140004c63:	48 83 c0 01          	add    rax,0x1
   140004c67:	48 83 c1 01          	add    rcx,0x1
   140004c6b:	88 10                	mov    BYTE PTR [rax],dl
   140004c6d:	84 d2                	test   dl,dl
   140004c6f:	75 ef                	jne    140004c60 <__nrv_alloc_D2A+0x60>
   140004c71:	48 85 ff             	test   rdi,rdi
   140004c74:	74 03                	je     140004c79 <__nrv_alloc_D2A+0x79>
   140004c76:	48 89 07             	mov    QWORD PTR [rdi],rax
   140004c79:	4c 89 c0             	mov    rax,r8
   140004c7c:	48 83 c4 20          	add    rsp,0x20
   140004c80:	5b                   	pop    rbx
   140004c81:	5e                   	pop    rsi
   140004c82:	5f                   	pop    rdi
   140004c83:	c3                   	ret
   140004c84:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140004c88:	31 f6                	xor    esi,esi
   140004c8a:	eb a1                	jmp    140004c2d <__nrv_alloc_D2A+0x2d>
   140004c8c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140004c90:	4c 89 c0             	mov    rax,r8
   140004c93:	eb dc                	jmp    140004c71 <__nrv_alloc_D2A+0x71>
   140004c95:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140004c9c:	00 00 00 00 

0000000140004ca0 <__freedtoa>:
   140004ca0:	ba 01 00 00 00       	mov    edx,0x1
   140004ca5:	48 89 c8             	mov    rax,rcx
   140004ca8:	8b 49 fc             	mov    ecx,DWORD PTR [rcx-0x4]
   140004cab:	d3 e2                	shl    edx,cl
   140004cad:	89 48 04             	mov    DWORD PTR [rax+0x4],ecx
   140004cb0:	48 8d 48 fc          	lea    rcx,[rax-0x4]
   140004cb4:	89 50 08             	mov    DWORD PTR [rax+0x8],edx
   140004cb7:	e9 04 21 00 00       	jmp    140006dc0 <__Bfree_D2A>
   140004cbc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000140004cc0 <__quorem_D2A>:
   140004cc0:	41 57                	push   r15
   140004cc2:	41 56                	push   r14
   140004cc4:	41 55                	push   r13
   140004cc6:	41 54                	push   r12
   140004cc8:	55                   	push   rbp
   140004cc9:	57                   	push   rdi
   140004cca:	56                   	push   rsi
   140004ccb:	53                   	push   rbx
   140004ccc:	48 83 ec 38          	sub    rsp,0x38
   140004cd0:	31 c0                	xor    eax,eax
   140004cd2:	8b 72 14             	mov    esi,DWORD PTR [rdx+0x14]
   140004cd5:	49 89 cc             	mov    r12,rcx
   140004cd8:	49 89 d3             	mov    r11,rdx
   140004cdb:	39 71 14             	cmp    DWORD PTR [rcx+0x14],esi
   140004cde:	0f 8c 37 01 00 00    	jl     140004e1b <__quorem_D2A+0x15b>
   140004ce4:	83 ee 01             	sub    esi,0x1
   140004ce7:	48 8d 5a 18          	lea    rbx,[rdx+0x18]
   140004ceb:	48 8d 69 18          	lea    rbp,[rcx+0x18]
   140004cef:	31 d2                	xor    edx,edx
   140004cf1:	4c 63 d6             	movsxd r10,esi
   140004cf4:	49 c1 e2 02          	shl    r10,0x2
   140004cf8:	4a 8d 3c 13          	lea    rdi,[rbx+r10*1]
   140004cfc:	49 01 ea             	add    r10,rbp
   140004cff:	8b 07                	mov    eax,DWORD PTR [rdi]
   140004d01:	45 8b 02             	mov    r8d,DWORD PTR [r10]
   140004d04:	8d 48 01             	lea    ecx,[rax+0x1]
   140004d07:	44 89 c0             	mov    eax,r8d
   140004d0a:	f7 f1                	div    ecx
   140004d0c:	89 44 24 2c          	mov    DWORD PTR [rsp+0x2c],eax
   140004d10:	41 89 c5             	mov    r13d,eax
   140004d13:	41 39 c8             	cmp    r8d,ecx
   140004d16:	72 6e                	jb     140004d86 <__quorem_D2A+0xc6>
   140004d18:	41 89 c7             	mov    r15d,eax
   140004d1b:	49 89 d9             	mov    r9,rbx
   140004d1e:	49 89 e8             	mov    r8,rbp
   140004d21:	45 31 f6             	xor    r14d,r14d
   140004d24:	31 c9                	xor    ecx,ecx
   140004d26:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140004d2a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140004d31:	00 00 00 00 
   140004d35:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140004d3c:	00 00 00 00 
   140004d40:	41 8b 01             	mov    eax,DWORD PTR [r9]
   140004d43:	41 8b 10             	mov    edx,DWORD PTR [r8]
   140004d46:	49 83 c1 04          	add    r9,0x4
   140004d4a:	49 83 c0 04          	add    r8,0x4
   140004d4e:	49 0f af c7          	imul   rax,r15
   140004d52:	4c 01 f0             	add    rax,r14
   140004d55:	49 89 c6             	mov    r14,rax
   140004d58:	89 c0                	mov    eax,eax
   140004d5a:	48 29 c2             	sub    rdx,rax
   140004d5d:	49 c1 ee 20          	shr    r14,0x20
   140004d61:	48 89 d0             	mov    rax,rdx
   140004d64:	48 29 c8             	sub    rax,rcx
   140004d67:	48 89 c1             	mov    rcx,rax
   140004d6a:	41 89 40 fc          	mov    DWORD PTR [r8-0x4],eax
   140004d6e:	48 c1 e9 20          	shr    rcx,0x20
   140004d72:	83 e1 01             	and    ecx,0x1
   140004d75:	4c 39 cf             	cmp    rdi,r9
   140004d78:	73 c6                	jae    140004d40 <__quorem_D2A+0x80>
   140004d7a:	45 8b 0a             	mov    r9d,DWORD PTR [r10]
   140004d7d:	45 85 c9             	test   r9d,r9d
   140004d80:	0f 84 c5 00 00 00    	je     140004e4b <__quorem_D2A+0x18b>
   140004d86:	4c 89 da             	mov    rdx,r11
   140004d89:	4c 89 e1             	mov    rcx,r12
   140004d8c:	e8 ef 26 00 00       	call   140007480 <__cmp_D2A>
   140004d91:	85 c0                	test   eax,eax
   140004d93:	0f 88 7e 00 00 00    	js     140004e17 <__quorem_D2A+0x157>
   140004d99:	41 8d 45 01          	lea    eax,[r13+0x1]
   140004d9d:	48 89 e9             	mov    rcx,rbp
   140004da0:	31 d2                	xor    edx,edx
   140004da2:	89 44 24 2c          	mov    DWORD PTR [rsp+0x2c],eax
   140004da6:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140004daa:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140004db1:	00 00 00 00 
   140004db5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140004dbc:	00 00 00 00 
   140004dc0:	8b 01                	mov    eax,DWORD PTR [rcx]
   140004dc2:	44 8b 03             	mov    r8d,DWORD PTR [rbx]
   140004dc5:	48 83 c3 04          	add    rbx,0x4
   140004dc9:	48 83 c1 04          	add    rcx,0x4
   140004dcd:	4c 29 c0             	sub    rax,r8
   140004dd0:	48 29 d0             	sub    rax,rdx
   140004dd3:	48 89 c2             	mov    rdx,rax
   140004dd6:	89 41 fc             	mov    DWORD PTR [rcx-0x4],eax
   140004dd9:	48 c1 ea 20          	shr    rdx,0x20
   140004ddd:	83 e2 01             	and    edx,0x1
   140004de0:	48 39 df             	cmp    rdi,rbx
   140004de3:	73 db                	jae    140004dc0 <__quorem_D2A+0x100>
   140004de5:	48 63 c6             	movsxd rax,esi
   140004de8:	8b 4c 85 00          	mov    ecx,DWORD PTR [rbp+rax*4+0x0]
   140004dec:	85 c9                	test   ecx,ecx
   140004dee:	75 27                	jne    140004e17 <__quorem_D2A+0x157>
   140004df0:	48 8d 44 85 fc       	lea    rax,[rbp+rax*4-0x4]
   140004df5:	48 39 c5             	cmp    rbp,rax
   140004df8:	72 12                	jb     140004e0c <__quorem_D2A+0x14c>
   140004dfa:	eb 16                	jmp    140004e12 <__quorem_D2A+0x152>
   140004dfc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140004e00:	48 83 e8 04          	sub    rax,0x4
   140004e04:	83 ee 01             	sub    esi,0x1
   140004e07:	48 39 c5             	cmp    rbp,rax
   140004e0a:	73 06                	jae    140004e12 <__quorem_D2A+0x152>
   140004e0c:	8b 10                	mov    edx,DWORD PTR [rax]
   140004e0e:	85 d2                	test   edx,edx
   140004e10:	74 ee                	je     140004e00 <__quorem_D2A+0x140>
   140004e12:	41 89 74 24 14       	mov    DWORD PTR [r12+0x14],esi
   140004e17:	8b 44 24 2c          	mov    eax,DWORD PTR [rsp+0x2c]
   140004e1b:	48 83 c4 38          	add    rsp,0x38
   140004e1f:	5b                   	pop    rbx
   140004e20:	5e                   	pop    rsi
   140004e21:	5f                   	pop    rdi
   140004e22:	5d                   	pop    rbp
   140004e23:	41 5c                	pop    r12
   140004e25:	41 5d                	pop    r13
   140004e27:	41 5e                	pop    r14
   140004e29:	41 5f                	pop    r15
   140004e2b:	c3                   	ret
   140004e2c:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140004e33:	00 00 
   140004e35:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140004e3c:	00 00 00 00 
   140004e40:	45 8b 02             	mov    r8d,DWORD PTR [r10]
   140004e43:	45 85 c0             	test   r8d,r8d
   140004e46:	75 0c                	jne    140004e54 <__quorem_D2A+0x194>
   140004e48:	83 ee 01             	sub    esi,0x1
   140004e4b:	49 83 ea 04          	sub    r10,0x4
   140004e4f:	4c 39 d5             	cmp    rbp,r10
   140004e52:	72 ec                	jb     140004e40 <__quorem_D2A+0x180>
   140004e54:	41 89 74 24 14       	mov    DWORD PTR [r12+0x14],esi
   140004e59:	4c 89 da             	mov    rdx,r11
   140004e5c:	4c 89 e1             	mov    rcx,r12
   140004e5f:	e8 1c 26 00 00       	call   140007480 <__cmp_D2A>
   140004e64:	85 c0                	test   eax,eax
   140004e66:	0f 89 2d ff ff ff    	jns    140004d99 <__quorem_D2A+0xd9>
   140004e6c:	eb a9                	jmp    140004e17 <__quorem_D2A+0x157>
   140004e6e:	90                   	nop
   140004e6f:	90                   	nop
   140004e70:	90                   	nop
   140004e71:	90                   	nop
   140004e72:	90                   	nop
   140004e73:	90                   	nop
   140004e74:	90                   	nop
   140004e75:	90                   	nop
   140004e76:	90                   	nop
   140004e77:	90                   	nop
   140004e78:	90                   	nop
   140004e79:	90                   	nop
   140004e7a:	90                   	nop
   140004e7b:	90                   	nop
   140004e7c:	90                   	nop
   140004e7d:	90                   	nop
   140004e7e:	90                   	nop
   140004e7f:	90                   	nop

0000000140004e80 <__gdtoa>:
   140004e80:	41 57                	push   r15
   140004e82:	41 56                	push   r14
   140004e84:	41 55                	push   r13
   140004e86:	41 54                	push   r12
   140004e88:	55                   	push   rbp
   140004e89:	57                   	push   rdi
   140004e8a:	56                   	push   rsi
   140004e8b:	53                   	push   rbx
   140004e8c:	48 81 ec b8 00 00 00 	sub    rsp,0xb8
   140004e93:	8b 84 24 28 01 00 00 	mov    eax,DWORD PTR [rsp+0x128]
   140004e9a:	8b bc 24 20 01 00 00 	mov    edi,DWORD PTR [rsp+0x120]
   140004ea1:	4c 8b ac 24 30 01 00 	mov    r13,QWORD PTR [rsp+0x130]
   140004ea8:	00 
   140004ea9:	4c 8b b4 24 38 01 00 	mov    r14,QWORD PTR [rsp+0x138]
   140004eb0:	00 
   140004eb1:	4d 89 cc             	mov    r12,r9
   140004eb4:	45 8b 09             	mov    r9d,DWORD PTR [r9]
   140004eb7:	89 44 24 30          	mov    DWORD PTR [rsp+0x30],eax
   140004ebb:	4c 89 c5             	mov    rbp,r8
   140004ebe:	48 89 4c 24 38       	mov    QWORD PTR [rsp+0x38],rcx
   140004ec3:	44 89 c8             	mov    eax,r9d
   140004ec6:	89 54 24 28          	mov    DWORD PTR [rsp+0x28],edx
   140004eca:	83 e0 cf             	and    eax,0xffffffcf
   140004ecd:	41 89 04 24          	mov    DWORD PTR [r12],eax
   140004ed1:	44 89 c8             	mov    eax,r9d
   140004ed4:	83 e0 07             	and    eax,0x7
   140004ed7:	83 f8 03             	cmp    eax,0x3
   140004eda:	0f 84 00 03 00 00    	je     1400051e0 <__gdtoa+0x360>
   140004ee0:	44 89 cb             	mov    ebx,r9d
   140004ee3:	83 e3 04             	and    ebx,0x4
   140004ee6:	89 5c 24 40          	mov    DWORD PTR [rsp+0x40],ebx
   140004eea:	0f 85 70 02 00 00    	jne    140005160 <__gdtoa+0x2e0>
   140004ef0:	85 c0                	test   eax,eax
   140004ef2:	0f 84 b0 02 00 00    	je     1400051a8 <__gdtoa+0x328>
   140004ef8:	44 8b 11             	mov    r10d,DWORD PTR [rcx]
   140004efb:	b8 20 00 00 00       	mov    eax,0x20
   140004f00:	31 c9                	xor    ecx,ecx
   140004f02:	41 83 fa 20          	cmp    r10d,0x20
   140004f06:	7e 12                	jle    140004f1a <__gdtoa+0x9a>
   140004f08:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140004f0f:	00 
   140004f10:	01 c0                	add    eax,eax
   140004f12:	83 c1 01             	add    ecx,0x1
   140004f15:	41 39 c2             	cmp    r10d,eax
   140004f18:	7f f6                	jg     140004f10 <__gdtoa+0x90>
   140004f1a:	44 89 54 24 60       	mov    DWORD PTR [rsp+0x60],r10d
   140004f1f:	44 89 4c 24 4c       	mov    DWORD PTR [rsp+0x4c],r9d
   140004f24:	e8 97 1d 00 00       	call   140006cc0 <__Balloc_D2A>
   140004f29:	44 8b 54 24 60       	mov    r10d,DWORD PTR [rsp+0x60]
   140004f2e:	44 8b 4c 24 4c       	mov    r9d,DWORD PTR [rsp+0x4c]
   140004f33:	48 89 c3             	mov    rbx,rax
   140004f36:	48 8d 50 18          	lea    rdx,[rax+0x18]
   140004f3a:	48 89 e8             	mov    rax,rbp
   140004f3d:	41 8d 4a ff          	lea    ecx,[r10-0x1]
   140004f41:	c1 f9 05             	sar    ecx,0x5
   140004f44:	48 63 c9             	movsxd rcx,ecx
   140004f47:	48 c1 e1 02          	shl    rcx,0x2
   140004f4b:	4c 8d 44 0d 00       	lea    r8,[rbp+rcx*1+0x0]
   140004f50:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140004f55:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140004f5c:	00 00 00 00 
   140004f60:	44 8b 18             	mov    r11d,DWORD PTR [rax]
   140004f63:	48 83 c0 04          	add    rax,0x4
   140004f67:	48 83 c2 04          	add    rdx,0x4
   140004f6b:	44 89 5a fc          	mov    DWORD PTR [rdx-0x4],r11d
   140004f6f:	49 39 c0             	cmp    r8,rax
   140004f72:	73 ec                	jae    140004f60 <__gdtoa+0xe0>
   140004f74:	48 8d 45 01          	lea    rax,[rbp+0x1]
   140004f78:	49 83 c0 01          	add    r8,0x1
   140004f7c:	49 39 c0             	cmp    r8,rax
   140004f7f:	b8 00 00 00 00       	mov    eax,0x0
   140004f84:	48 0f 42 c8          	cmovb  rcx,rax
   140004f88:	48 83 c1 04          	add    rcx,0x4
   140004f8c:	48 c1 f9 02          	sar    rcx,0x2
   140004f90:	41 89 cf             	mov    r15d,ecx
   140004f93:	48 8d 04 8b          	lea    rax,[rbx+rcx*4]
   140004f97:	eb 14                	jmp    140004fad <__gdtoa+0x12d>
   140004f99:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140004fa0:	48 83 e8 04          	sub    rax,0x4
   140004fa4:	45 85 ff             	test   r15d,r15d
   140004fa7:	0f 84 53 02 00 00    	je     140005200 <__gdtoa+0x380>
   140004fad:	8b 70 14             	mov    esi,DWORD PTR [rax+0x14]
   140004fb0:	44 89 fa             	mov    edx,r15d
   140004fb3:	41 83 ef 01          	sub    r15d,0x1
   140004fb7:	85 f6                	test   esi,esi
   140004fb9:	74 e5                	je     140004fa0 <__gdtoa+0x120>
   140004fbb:	4d 63 c7             	movsxd r8,r15d
   140004fbe:	89 53 14             	mov    DWORD PTR [rbx+0x14],edx
   140004fc1:	c1 e2 05             	shl    edx,0x5
   140004fc4:	42 0f bd 44 83 18    	bsr    eax,DWORD PTR [rbx+r8*4+0x18]
   140004fca:	83 f0 1f             	xor    eax,0x1f
   140004fcd:	29 c2                	sub    edx,eax
   140004fcf:	41 89 d7             	mov    r15d,edx
   140004fd2:	48 89 d9             	mov    rcx,rbx
   140004fd5:	44 89 54 24 60       	mov    DWORD PTR [rsp+0x60],r10d
   140004fda:	44 89 4c 24 4c       	mov    DWORD PTR [rsp+0x4c],r9d
   140004fdf:	e8 bc 1b 00 00       	call   140006ba0 <__trailz_D2A>
   140004fe4:	8b 74 24 28          	mov    esi,DWORD PTR [rsp+0x28]
   140004fe8:	44 8b 4c 24 4c       	mov    r9d,DWORD PTR [rsp+0x4c]
   140004fed:	85 c0                	test   eax,eax
   140004fef:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140004ff6:	44 8b 54 24 60       	mov    r10d,DWORD PTR [rsp+0x60]
   140004ffb:	89 74 24 50          	mov    DWORD PTR [rsp+0x50],esi
   140004fff:	0f 85 0b 02 00 00    	jne    140005210 <__gdtoa+0x390>
   140005005:	44 8b 5b 14          	mov    r11d,DWORD PTR [rbx+0x14]
   140005009:	45 85 db             	test   r11d,r11d
   14000500c:	0f 84 8e 01 00 00    	je     1400051a0 <__gdtoa+0x320>
   140005012:	48 8d 94 24 ac 00 00 	lea    rdx,[rsp+0xac]
   140005019:	00 
   14000501a:	48 89 d9             	mov    rcx,rbx
   14000501d:	44 89 54 24 60       	mov    DWORD PTR [rsp+0x60],r10d
   140005022:	44 89 4c 24 4c       	mov    DWORD PTR [rsp+0x4c],r9d
   140005027:	e8 a4 26 00 00       	call   1400076d0 <__b2d_D2A>
   14000502c:	8b 74 24 50          	mov    esi,DWORD PTR [rsp+0x50]
   140005030:	66 0f ef c9          	pxor   xmm1,xmm1
   140005034:	44 8b 4c 24 4c       	mov    r9d,DWORD PTR [rsp+0x4c]
   140005039:	66 48 0f 7e c2       	movq   rdx,xmm0
   14000503e:	66 0f 7e c0          	movd   eax,xmm0
   140005042:	44 8b 54 24 60       	mov    r10d,DWORD PTR [rsp+0x60]
   140005047:	48 c1 ea 20          	shr    rdx,0x20
   14000504b:	46 8d 1c 3e          	lea    r11d,[rsi+r15*1]
   14000504f:	81 e2 ff ff 0f 00    	and    edx,0xfffff
   140005055:	41 8d 4b ff          	lea    ecx,[r11-0x1]
   140005059:	81 ca 00 00 f0 3f    	or     edx,0x3ff00000
   14000505f:	f2 0f 2a c9          	cvtsi2sd xmm1,ecx
   140005063:	f2 0f 59 0d 4d 54 00 	mulsd  xmm1,QWORD PTR [rip+0x544d]        # 14000a4b8 <.rdata+0x28>
   14000506a:	00 
   14000506b:	48 89 d6             	mov    rsi,rdx
   14000506e:	48 c1 e6 20          	shl    rsi,0x20
   140005072:	48 09 f0             	or     rax,rsi
   140005075:	be 01 00 00 00       	mov    esi,0x1
   14000507a:	44 29 de             	sub    esi,r11d
   14000507d:	85 c9                	test   ecx,ecx
   14000507f:	66 48 0f 6e c0       	movq   xmm0,rax
   140005084:	0f 49 f1             	cmovns esi,ecx
   140005087:	f2 0f 5c 05 11 54 00 	subsd  xmm0,QWORD PTR [rip+0x5411]        # 14000a4a0 <.rdata+0x10>
   14000508e:	00 
   14000508f:	f2 0f 59 05 11 54 00 	mulsd  xmm0,QWORD PTR [rip+0x5411]        # 14000a4a8 <.rdata+0x18>
   140005096:	00 
   140005097:	81 ee 35 04 00 00    	sub    esi,0x435
   14000509d:	f2 0f 58 05 0b 54 00 	addsd  xmm0,QWORD PTR [rip+0x540b]        # 14000a4b0 <.rdata+0x20>
   1400050a4:	00 
   1400050a5:	85 f6                	test   esi,esi
   1400050a7:	f2 0f 58 c1          	addsd  xmm0,xmm1
   1400050ab:	7e 14                	jle    1400050c1 <__gdtoa+0x241>
   1400050ad:	66 0f ef c9          	pxor   xmm1,xmm1
   1400050b1:	f2 0f 2a ce          	cvtsi2sd xmm1,esi
   1400050b5:	f2 0f 59 0d 03 54 00 	mulsd  xmm1,QWORD PTR [rip+0x5403]        # 14000a4c0 <.rdata+0x30>
   1400050bc:	00 
   1400050bd:	f2 0f 58 c1          	addsd  xmm0,xmm1
   1400050c1:	f2 0f 2c f0          	cvttsd2si esi,xmm0
   1400050c5:	66 0f ef c9          	pxor   xmm1,xmm1
   1400050c9:	66 0f 2f c8          	comisd xmm1,xmm0
   1400050cd:	89 74 24 4c          	mov    DWORD PTR [rsp+0x4c],esi
   1400050d1:	0f 87 d1 05 00 00    	ja     1400056a8 <__gdtoa+0x828>
   1400050d7:	89 ce                	mov    esi,ecx
   1400050d9:	89 c0                	mov    eax,eax
   1400050db:	c1 e6 14             	shl    esi,0x14
   1400050de:	01 f2                	add    edx,esi
   1400050e0:	89 d2                	mov    edx,edx
   1400050e2:	48 c1 e2 20          	shl    rdx,0x20
   1400050e6:	48 09 d0             	or     rax,rdx
   1400050e9:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
   1400050f0:	00 
   1400050f1:	48 89 c6             	mov    rsi,rax
   1400050f4:	44 89 f8             	mov    eax,r15d
   1400050f7:	29 c8                	sub    eax,ecx
   1400050f9:	8b 4c 24 4c          	mov    ecx,DWORD PTR [rsp+0x4c]
   1400050fd:	44 8d 40 ff          	lea    r8d,[rax-0x1]
   140005101:	83 f9 16             	cmp    ecx,0x16
   140005104:	0f 87 36 01 00 00    	ja     140005240 <__gdtoa+0x3c0>
   14000510a:	48 8b 15 2f 56 00 00 	mov    rdx,QWORD PTR [rip+0x562f]        # 14000a740 <.refptr.__tens_D2A>
   140005111:	66 48 0f 6e ee       	movq   xmm5,rsi
   140005116:	f2 0f 10 04 ca       	movsd  xmm0,QWORD PTR [rdx+rcx*8]
   14000511b:	66 0f 2f c5          	comisd xmm0,xmm5
   14000511f:	0f 87 ab 05 00 00    	ja     1400056d0 <__gdtoa+0x850>
   140005125:	85 c0                	test   eax,eax
   140005127:	0f 8e 9f 10 00 00    	jle    1400061cc <__gdtoa+0x134c>
   14000512d:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140005131:	c7 44 24 78 00 00 00 	mov    DWORD PTR [rsp+0x78],0x0
   140005138:	00 
   140005139:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x0
   140005140:	00 00 00 00 
   140005144:	89 44 24 68          	mov    DWORD PTR [rsp+0x68],eax
   140005148:	41 01 c0             	add    r8d,eax
   14000514b:	c7 44 24 58 00 00 00 	mov    DWORD PTR [rsp+0x58],0x0
   140005152:	00 
   140005153:	e9 31 01 00 00       	jmp    140005289 <__gdtoa+0x409>
   140005158:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000515f:	00 
   140005160:	31 f6                	xor    esi,esi
   140005162:	83 f8 04             	cmp    eax,0x4
   140005165:	75 61                	jne    1400051c8 <__gdtoa+0x348>
   140005167:	41 b8 03 00 00 00    	mov    r8d,0x3
   14000516d:	41 c7 45 00 00 80 ff 	mov    DWORD PTR [r13+0x0],0xffff8000
   140005174:	ff 
   140005175:	4c 89 f2             	mov    rdx,r14
   140005178:	48 8d 0d 1a 53 00 00 	lea    rcx,[rip+0x531a]        # 14000a499 <.rdata+0x9>
   14000517f:	48 81 c4 b8 00 00 00 	add    rsp,0xb8
   140005186:	5b                   	pop    rbx
   140005187:	5e                   	pop    rsi
   140005188:	5f                   	pop    rdi
   140005189:	5d                   	pop    rbp
   14000518a:	41 5c                	pop    r12
   14000518c:	41 5d                	pop    r13
   14000518e:	41 5e                	pop    r14
   140005190:	41 5f                	pop    r15
   140005192:	e9 69 fa ff ff       	jmp    140004c00 <__nrv_alloc_D2A>
   140005197:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000519e:	00 00 
   1400051a0:	48 89 d9             	mov    rcx,rbx
   1400051a3:	e8 18 1c 00 00       	call   140006dc0 <__Bfree_D2A>
   1400051a8:	41 b8 01 00 00 00    	mov    r8d,0x1
   1400051ae:	41 c7 45 00 01 00 00 	mov    DWORD PTR [r13+0x0],0x1
   1400051b5:	00 
   1400051b6:	4c 89 f2             	mov    rdx,r14
   1400051b9:	48 8d 0d dd 52 00 00 	lea    rcx,[rip+0x52dd]        # 14000a49d <.rdata+0xd>
   1400051c0:	e8 3b fa ff ff       	call   140004c00 <__nrv_alloc_D2A>
   1400051c5:	48 89 c6             	mov    rsi,rax
   1400051c8:	48 89 f0             	mov    rax,rsi
   1400051cb:	48 81 c4 b8 00 00 00 	add    rsp,0xb8
   1400051d2:	5b                   	pop    rbx
   1400051d3:	5e                   	pop    rsi
   1400051d4:	5f                   	pop    rdi
   1400051d5:	5d                   	pop    rbp
   1400051d6:	41 5c                	pop    r12
   1400051d8:	41 5d                	pop    r13
   1400051da:	41 5e                	pop    r14
   1400051dc:	41 5f                	pop    r15
   1400051de:	c3                   	ret
   1400051df:	90                   	nop
   1400051e0:	41 b8 08 00 00 00    	mov    r8d,0x8
   1400051e6:	41 c7 45 00 00 80 ff 	mov    DWORD PTR [r13+0x0],0xffff8000
   1400051ed:	ff 
   1400051ee:	4c 89 f2             	mov    rdx,r14
   1400051f1:	48 8d 0d 98 52 00 00 	lea    rcx,[rip+0x5298]        # 14000a490 <.rdata>
   1400051f8:	eb 85                	jmp    14000517f <__gdtoa+0x2ff>
   1400051fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140005200:	c7 43 14 00 00 00 00 	mov    DWORD PTR [rbx+0x14],0x0
   140005207:	e9 c6 fd ff ff       	jmp    140004fd2 <__gdtoa+0x152>
   14000520c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005210:	89 c2                	mov    edx,eax
   140005212:	48 89 d9             	mov    rcx,rbx
   140005215:	e8 66 18 00 00       	call   140006a80 <__rshift_D2A>
   14000521a:	8b 84 24 ac 00 00 00 	mov    eax,DWORD PTR [rsp+0xac]
   140005221:	8b 74 24 28          	mov    esi,DWORD PTR [rsp+0x28]
   140005225:	44 8b 54 24 60       	mov    r10d,DWORD PTR [rsp+0x60]
   14000522a:	44 8b 4c 24 4c       	mov    r9d,DWORD PTR [rsp+0x4c]
   14000522f:	01 c6                	add    esi,eax
   140005231:	41 29 c7             	sub    r15d,eax
   140005234:	89 74 24 50          	mov    DWORD PTR [rsp+0x50],esi
   140005238:	e9 c8 fd ff ff       	jmp    140005005 <__gdtoa+0x185>
   14000523d:	0f 1f 00             	nop    DWORD PTR [rax]
   140005240:	c7 44 24 78 01 00 00 	mov    DWORD PTR [rsp+0x78],0x1
   140005247:	00 
   140005248:	ba 01 00 00 00       	mov    edx,0x1
   14000524d:	31 f6                	xor    esi,esi
   14000524f:	29 c2                	sub    edx,eax
   140005251:	45 85 c0             	test   r8d,r8d
   140005254:	b8 00 00 00 00       	mov    eax,0x0
   140005259:	0f 49 d6             	cmovns edx,esi
   14000525c:	44 0f 48 c0          	cmovs  r8d,eax
   140005260:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140005264:	89 54 24 58          	mov    DWORD PTR [rsp+0x58],edx
   140005268:	85 c0                	test   eax,eax
   14000526a:	0f 89 10 09 00 00    	jns    140005b80 <__gdtoa+0xd00>
   140005270:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140005274:	29 44 24 58          	sub    DWORD PTR [rsp+0x58],eax
   140005278:	c7 44 24 68 00 00 00 	mov    DWORD PTR [rsp+0x68],0x0
   14000527f:	00 
   140005280:	f7 d8                	neg    eax
   140005282:	89 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],eax
   140005289:	83 ff 09             	cmp    edi,0x9
   14000528c:	0f 87 86 02 00 00    	ja     140005518 <__gdtoa+0x698>
   140005292:	83 ff 05             	cmp    edi,0x5
   140005295:	0f 8f 4d 04 00 00    	jg     1400056e8 <__gdtoa+0x868>
   14000529b:	41 81 c3 fd 03 00 00 	add    r11d,0x3fd
   1400052a2:	31 c0                	xor    eax,eax
   1400052a4:	41 81 fb f7 07 00 00 	cmp    r11d,0x7f7
   1400052ab:	0f 96 c0             	setbe  al
   1400052ae:	89 84 24 90 00 00 00 	mov    DWORD PTR [rsp+0x90],eax
   1400052b5:	83 ff 04             	cmp    edi,0x4
   1400052b8:	0f 84 59 08 00 00    	je     140005b17 <__gdtoa+0xc97>
   1400052be:	83 ff 05             	cmp    edi,0x5
   1400052c1:	0f 84 9b 0e 00 00    	je     140006162 <__gdtoa+0x12e2>
   1400052c7:	c7 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],0x0
   1400052ce:	00 00 00 00 
   1400052d2:	83 ff 02             	cmp    edi,0x2
   1400052d5:	0f 84 47 08 00 00    	je     140005b22 <__gdtoa+0xca2>
   1400052db:	83 ff 03             	cmp    edi,0x3
   1400052de:	0f 85 36 02 00 00    	jne    14000551a <__gdtoa+0x69a>
   1400052e4:	8b 44 24 30          	mov    eax,DWORD PTR [rsp+0x30]
   1400052e8:	03 44 24 4c          	add    eax,DWORD PTR [rsp+0x4c]
   1400052ec:	44 89 4c 24 64       	mov    DWORD PTR [rsp+0x64],r9d
   1400052f1:	89 44 24 70          	mov    DWORD PTR [rsp+0x70],eax
   1400052f5:	83 c0 01             	add    eax,0x1
   1400052f8:	89 44 24 60          	mov    DWORD PTR [rsp+0x60],eax
   1400052fc:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140005303:	44 89 84 24 9c 00 00 	mov    DWORD PTR [rsp+0x9c],r8d
   14000530a:	00 
   14000530b:	44 89 94 24 98 00 00 	mov    DWORD PTR [rsp+0x98],r10d
   140005312:	00 
   140005313:	85 c0                	test   eax,eax
   140005315:	0f 8e e5 0c 00 00    	jle    140006000 <__gdtoa+0x1180>
   14000531b:	8b 4c 24 60          	mov    ecx,DWORD PTR [rsp+0x60]
   14000531f:	e8 9c f8 ff ff       	call   140004bc0 <__rv_alloc_D2A>
   140005324:	44 8b 84 24 9c 00 00 	mov    r8d,DWORD PTR [rsp+0x9c]
   14000532b:	00 
   14000532c:	44 8b 4c 24 64       	mov    r9d,DWORD PTR [rsp+0x64]
   140005331:	44 8b 94 24 98 00 00 	mov    r10d,DWORD PTR [rsp+0x98]
   140005338:	00 
   140005339:	48 89 c6             	mov    rsi,rax
   14000533c:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   140005341:	8b 48 0c             	mov    ecx,DWORD PTR [rax+0xc]
   140005344:	83 e9 01             	sub    ecx,0x1
   140005347:	89 4c 24 64          	mov    DWORD PTR [rsp+0x64],ecx
   14000534b:	74 21                	je     14000536e <__gdtoa+0x4ee>
   14000534d:	b8 02 00 00 00       	mov    eax,0x2
   140005352:	0f 48 c8             	cmovs  ecx,eax
   140005355:	41 83 e1 08          	and    r9d,0x8
   140005359:	89 4c 24 64          	mov    DWORD PTR [rsp+0x64],ecx
   14000535d:	0f 84 bd 06 00 00    	je     140005a20 <__gdtoa+0xba0>
   140005363:	b8 03 00 00 00       	mov    eax,0x3
   140005368:	29 c8                	sub    eax,ecx
   14000536a:	89 44 24 64          	mov    DWORD PTR [rsp+0x64],eax
   14000536e:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
   140005372:	83 f8 0e             	cmp    eax,0xe
   140005375:	0f 87 a5 06 00 00    	ja     140005a20 <__gdtoa+0xba0>
   14000537b:	8b 8c 24 90 00 00 00 	mov    ecx,DWORD PTR [rsp+0x90]
   140005382:	85 c9                	test   ecx,ecx
   140005384:	0f 84 96 06 00 00    	je     140005a20 <__gdtoa+0xba0>
   14000538a:	8b 4c 24 64          	mov    ecx,DWORD PTR [rsp+0x64]
   14000538e:	0b 4c 24 4c          	or     ecx,DWORD PTR [rsp+0x4c]
   140005392:	0f 85 88 06 00 00    	jne    140005a20 <__gdtoa+0xba0>
   140005398:	c7 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],0x0
   14000539f:	00 00 00 00 
   1400053a3:	8b 54 24 78          	mov    edx,DWORD PTR [rsp+0x78]
   1400053a7:	f2 0f 10 84 24 80 00 	movsd  xmm0,QWORD PTR [rsp+0x80]
   1400053ae:	00 00 
   1400053b0:	85 d2                	test   edx,edx
   1400053b2:	74 12                	je     1400053c6 <__gdtoa+0x546>
   1400053b4:	f2 0f 10 25 14 51 00 	movsd  xmm4,QWORD PTR [rip+0x5114]        # 14000a4d0 <.rdata+0x40>
   1400053bb:	00 
   1400053bc:	66 0f 2f e0          	comisd xmm4,xmm0
   1400053c0:	0f 87 e7 05 00 00    	ja     1400059ad <__gdtoa+0xb2d>
   1400053c6:	66 0f 28 c8          	movapd xmm1,xmm0
   1400053ca:	f2 0f 58 c8          	addsd  xmm1,xmm0
   1400053ce:	f2 0f 58 0d 02 51 00 	addsd  xmm1,QWORD PTR [rip+0x5102]        # 14000a4d8 <.rdata+0x48>
   1400053d5:	00 
   1400053d6:	66 48 0f 7e c8       	movq   rax,xmm1
   1400053db:	66 0f 7e ca          	movd   edx,xmm1
   1400053df:	48 c1 e8 20          	shr    rax,0x20
   1400053e3:	2d 00 00 40 03       	sub    eax,0x3400000
   1400053e8:	48 c1 e0 20          	shl    rax,0x20
   1400053ec:	48 09 c2             	or     rdx,rax
   1400053ef:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
   1400053f3:	49 89 d1             	mov    r9,rdx
   1400053f6:	85 c0                	test   eax,eax
   1400053f8:	0f 84 e3 05 00 00    	je     1400059e1 <__gdtoa+0xb61>
   1400053fe:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140005405:	00 
   140005406:	8b 4c 24 60          	mov    ecx,DWORD PTR [rsp+0x60]
   14000540a:	48 8b 15 2f 53 00 00 	mov    rdx,QWORD PTR [rip+0x532f]        # 14000a740 <.refptr.__tens_D2A>
   140005411:	44 8b 9c 24 8c 00 00 	mov    r11d,DWORD PTR [rsp+0x8c]
   140005418:	00 
   140005419:	8d 41 ff             	lea    eax,[rcx-0x1]
   14000541c:	f2 0f 10 14 c2       	movsd  xmm2,QWORD PTR [rdx+rax*8]
   140005421:	45 85 db             	test   r11d,r11d
   140005424:	0f 84 36 0f 00 00    	je     140006360 <__gdtoa+0x14e0>
   14000542a:	f2 0f 10 0d de 50 00 	movsd  xmm1,QWORD PTR [rip+0x50de]        # 14000a510 <.rdata+0x80>
   140005431:	00 
   140005432:	f2 0f 2c c0          	cvttsd2si eax,xmm0
   140005436:	66 49 0f 6e e9       	movq   xmm5,r9
   14000543b:	4c 8d 5e 01          	lea    r11,[rsi+0x1]
   14000543f:	f2 0f 5e ca          	divsd  xmm1,xmm2
   140005443:	66 0f ef d2          	pxor   xmm2,xmm2
   140005447:	f2 0f 2a d0          	cvtsi2sd xmm2,eax
   14000544b:	f2 0f 5c c2          	subsd  xmm0,xmm2
   14000544f:	83 c0 30             	add    eax,0x30
   140005452:	88 06                	mov    BYTE PTR [rsi],al
   140005454:	f2 0f 5c cd          	subsd  xmm1,xmm5
   140005458:	66 0f 2f c8          	comisd xmm1,xmm0
   14000545c:	0f 87 84 15 00 00    	ja     1400069e6 <__gdtoa+0x1b66>
   140005462:	f2 0f 10 25 66 50 00 	movsd  xmm4,QWORD PTR [rip+0x5066]        # 14000a4d0 <.rdata+0x40>
   140005469:	00 
   14000546a:	f2 0f 10 1d 6e 50 00 	movsd  xmm3,QWORD PTR [rip+0x506e]        # 14000a4e0 <.rdata+0x50>
   140005471:	00 
   140005472:	eb 4a                	jmp    1400054be <__gdtoa+0x63e>
   140005474:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005478:	8b 84 24 ac 00 00 00 	mov    eax,DWORD PTR [rsp+0xac]
   14000547f:	83 c0 01             	add    eax,0x1
   140005482:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140005489:	39 c8                	cmp    eax,ecx
   14000548b:	0f 8d d5 13 00 00    	jge    140006866 <__gdtoa+0x19e6>
   140005491:	f2 0f 59 c3          	mulsd  xmm0,xmm3
   140005495:	66 0f ef d2          	pxor   xmm2,xmm2
   140005499:	49 83 c3 01          	add    r11,0x1
   14000549d:	f2 0f 59 cb          	mulsd  xmm1,xmm3
   1400054a1:	f2 0f 2c c0          	cvttsd2si eax,xmm0
   1400054a5:	f2 0f 2a d0          	cvtsi2sd xmm2,eax
   1400054a9:	f2 0f 5c c2          	subsd  xmm0,xmm2
   1400054ad:	83 c0 30             	add    eax,0x30
   1400054b0:	41 88 43 ff          	mov    BYTE PTR [r11-0x1],al
   1400054b4:	66 0f 2f c8          	comisd xmm1,xmm0
   1400054b8:	0f 87 2c 12 00 00    	ja     1400066ea <__gdtoa+0x186a>
   1400054be:	66 0f 28 d4          	movapd xmm2,xmm4
   1400054c2:	f2 0f 5c d0          	subsd  xmm2,xmm0
   1400054c6:	66 0f 2f ca          	comisd xmm1,xmm2
   1400054ca:	76 ac                	jbe    140005478 <__gdtoa+0x5f8>
   1400054cc:	41 0f b6 43 ff       	movzx  eax,BYTE PTR [r11-0x1]
   1400054d1:	eb 1d                	jmp    1400054f0 <__gdtoa+0x670>
   1400054d3:	66 90                	xchg   ax,ax
   1400054d5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400054dc:	00 00 00 00 
   1400054e0:	48 39 f2             	cmp    rdx,rsi
   1400054e3:	0f 84 ef 11 00 00    	je     1400066d8 <__gdtoa+0x1858>
   1400054e9:	0f b6 42 ff          	movzx  eax,BYTE PTR [rdx-0x1]
   1400054ed:	49 89 d3             	mov    r11,rdx
   1400054f0:	49 8d 53 ff          	lea    rdx,[r11-0x1]
   1400054f4:	3c 39                	cmp    al,0x39
   1400054f6:	74 e8                	je     1400054e0 <__gdtoa+0x660>
   1400054f8:	83 c0 01             	add    eax,0x1
   1400054fb:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   140005502:	00 
   140005503:	88 02                	mov    BYTE PTR [rdx],al
   140005505:	8b 44 24 64          	mov    eax,DWORD PTR [rsp+0x64]
   140005509:	83 c0 01             	add    eax,0x1
   14000550c:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140005510:	e9 4b 01 00 00       	jmp    140005660 <__gdtoa+0x7e0>
   140005515:	0f 1f 00             	nop    DWORD PTR [rax]
   140005518:	31 ff                	xor    edi,edi
   14000551a:	66 0f ef c0          	pxor   xmm0,xmm0
   14000551e:	44 89 44 24 60       	mov    DWORD PTR [rsp+0x60],r8d
   140005523:	f2 41 0f 2a c2       	cvtsi2sd xmm0,r10d
   140005528:	f2 0f 59 05 98 4f 00 	mulsd  xmm0,QWORD PTR [rip+0x4f98]        # 14000a4c8 <.rdata+0x38>
   14000552f:	00 
   140005530:	44 89 54 24 30       	mov    DWORD PTR [rsp+0x30],r10d
   140005535:	f2 0f 2c c8          	cvttsd2si ecx,xmm0
   140005539:	83 c1 03             	add    ecx,0x3
   14000553c:	89 8c 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],ecx
   140005543:	e8 78 f6 ff ff       	call   140004bc0 <__rv_alloc_D2A>
   140005548:	44 8b 44 24 50       	mov    r8d,DWORD PTR [rsp+0x50]
   14000554d:	44 8b 54 24 30       	mov    r10d,DWORD PTR [rsp+0x30]
   140005552:	48 89 c6             	mov    rsi,rax
   140005555:	45 85 c0             	test   r8d,r8d
   140005558:	44 8b 44 24 60       	mov    r8d,DWORD PTR [rsp+0x60]
   14000555d:	0f 88 e6 01 00 00    	js     140005749 <__gdtoa+0x8c9>
   140005563:	48 8b 4c 24 38       	mov    rcx,QWORD PTR [rsp+0x38]
   140005568:	48 63 44 24 4c       	movsxd rax,DWORD PTR [rsp+0x4c]
   14000556d:	3b 41 14             	cmp    eax,DWORD PTR [rcx+0x14]
   140005570:	0f 8f d3 01 00 00    	jg     140005749 <__gdtoa+0x8c9>
   140005576:	48 8b 15 c3 51 00 00 	mov    rdx,QWORD PTR [rip+0x51c3]        # 14000a740 <.refptr.__tens_D2A>
   14000557d:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140005584:	00 
   140005585:	c7 44 24 60 ff ff ff 	mov    DWORD PTR [rsp+0x60],0xffffffff
   14000558c:	ff 
   14000558d:	f2 0f 10 14 c2       	movsd  xmm2,QWORD PTR [rdx+rax*8]
   140005592:	f2 0f 10 84 24 80 00 	movsd  xmm0,QWORD PTR [rsp+0x80]
   140005599:	00 00 
   14000559b:	8b 7c 24 4c          	mov    edi,DWORD PTR [rsp+0x4c]
   14000559f:	4c 8d 5e 01          	lea    r11,[rsi+0x1]
   1400055a3:	c7 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],0x1
   1400055aa:	01 00 00 00 
   1400055ae:	66 0f 28 c8          	movapd xmm1,xmm0
   1400055b2:	83 c7 01             	add    edi,0x1
   1400055b5:	f2 0f 5e ca          	divsd  xmm1,xmm2
   1400055b9:	89 7c 24 38          	mov    DWORD PTR [rsp+0x38],edi
   1400055bd:	f2 0f 2c c1          	cvttsd2si eax,xmm1
   1400055c1:	66 0f ef c9          	pxor   xmm1,xmm1
   1400055c5:	f2 0f 2a c8          	cvtsi2sd xmm1,eax
   1400055c9:	f2 0f 59 ca          	mulsd  xmm1,xmm2
   1400055cd:	8d 50 30             	lea    edx,[rax+0x30]
   1400055d0:	88 16                	mov    BYTE PTR [rsi],dl
   1400055d2:	f2 0f 5c c1          	subsd  xmm0,xmm1
   1400055d6:	66 0f ef c9          	pxor   xmm1,xmm1
   1400055da:	66 0f 2e c1          	ucomisd xmm0,xmm1
   1400055de:	7a 06                	jp     1400055e6 <__gdtoa+0x766>
   1400055e0:	0f 84 57 01 00 00    	je     14000573d <__gdtoa+0x8bd>
   1400055e6:	f2 0f 10 25 f2 4e 00 	movsd  xmm4,QWORD PTR [rip+0x4ef2]        # 14000a4e0 <.rdata+0x50>
   1400055ed:	00 
   1400055ee:	66 0f ef db          	pxor   xmm3,xmm3
   1400055f2:	eb 41                	jmp    140005635 <__gdtoa+0x7b5>
   1400055f4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400055f8:	f2 0f 59 c4          	mulsd  xmm0,xmm4
   1400055fc:	83 c2 01             	add    edx,0x1
   1400055ff:	49 83 c3 01          	add    r11,0x1
   140005603:	89 94 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],edx
   14000560a:	66 0f 28 c8          	movapd xmm1,xmm0
   14000560e:	f2 0f 5e ca          	divsd  xmm1,xmm2
   140005612:	f2 0f 2c c1          	cvttsd2si eax,xmm1
   140005616:	66 0f ef c9          	pxor   xmm1,xmm1
   14000561a:	f2 0f 2a c8          	cvtsi2sd xmm1,eax
   14000561e:	f2 0f 59 ca          	mulsd  xmm1,xmm2
   140005622:	8d 50 30             	lea    edx,[rax+0x30]
   140005625:	41 88 53 ff          	mov    BYTE PTR [r11-0x1],dl
   140005629:	f2 0f 5c c1          	subsd  xmm0,xmm1
   14000562d:	66 0f 2e c3          	ucomisd xmm0,xmm3
   140005631:	7a 02                	jp     140005635 <__gdtoa+0x7b5>
   140005633:	74 2b                	je     140005660 <__gdtoa+0x7e0>
   140005635:	8b 94 24 ac 00 00 00 	mov    edx,DWORD PTR [rsp+0xac]
   14000563c:	3b 54 24 60          	cmp    edx,DWORD PTR [rsp+0x60]
   140005640:	75 b6                	jne    1400055f8 <__gdtoa+0x778>
   140005642:	8b 7c 24 64          	mov    edi,DWORD PTR [rsp+0x64]
   140005646:	85 ff                	test   edi,edi
   140005648:	0f 84 4b 11 00 00    	je     140006799 <__gdtoa+0x1919>
   14000564e:	83 ff 01             	cmp    edi,0x1
   140005651:	0f 84 64 11 00 00    	je     1400067bb <__gdtoa+0x193b>
   140005657:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   14000565e:	00 
   14000565f:	90                   	nop
   140005660:	4c 39 de             	cmp    rsi,r11
   140005663:	0f 82 d4 00 00 00    	jb     14000573d <__gdtoa+0x8bd>
   140005669:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140005670:	48 89 d9             	mov    rcx,rbx
   140005673:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   140005678:	e8 43 17 00 00       	call   140006dc0 <__Bfree_D2A>
   14000567d:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   140005682:	8b 44 24 38          	mov    eax,DWORD PTR [rsp+0x38]
   140005686:	41 c6 03 00          	mov    BYTE PTR [r11],0x0
   14000568a:	41 89 45 00          	mov    DWORD PTR [r13+0x0],eax
   14000568e:	4d 85 f6             	test   r14,r14
   140005691:	74 03                	je     140005696 <__gdtoa+0x816>
   140005693:	4d 89 1e             	mov    QWORD PTR [r14],r11
   140005696:	8b 44 24 40          	mov    eax,DWORD PTR [rsp+0x40]
   14000569a:	41 09 04 24          	or     DWORD PTR [r12],eax
   14000569e:	e9 25 fb ff ff       	jmp    1400051c8 <__gdtoa+0x348>
   1400056a3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400056a8:	66 0f ef c9          	pxor   xmm1,xmm1
   1400056ac:	f2 0f 2a ce          	cvtsi2sd xmm1,esi
   1400056b0:	66 0f 2e c8          	ucomisd xmm1,xmm0
   1400056b4:	7a 06                	jp     1400056bc <__gdtoa+0x83c>
   1400056b6:	0f 84 1b fa ff ff    	je     1400050d7 <__gdtoa+0x257>
   1400056bc:	83 6c 24 4c 01       	sub    DWORD PTR [rsp+0x4c],0x1
   1400056c1:	e9 11 fa ff ff       	jmp    1400050d7 <__gdtoa+0x257>
   1400056c6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   1400056cd:	00 00 00 
   1400056d0:	83 6c 24 4c 01       	sub    DWORD PTR [rsp+0x4c],0x1
   1400056d5:	c7 44 24 78 00 00 00 	mov    DWORD PTR [rsp+0x78],0x0
   1400056dc:	00 
   1400056dd:	e9 66 fb ff ff       	jmp    140005248 <__gdtoa+0x3c8>
   1400056e2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400056e8:	c7 84 24 90 00 00 00 	mov    DWORD PTR [rsp+0x90],0x0
   1400056ef:	00 00 00 00 
   1400056f3:	83 ef 04             	sub    edi,0x4
   1400056f6:	83 ff 04             	cmp    edi,0x4
   1400056f9:	0f 84 18 04 00 00    	je     140005b17 <__gdtoa+0xc97>
   1400056ff:	83 ff 05             	cmp    edi,0x5
   140005702:	0f 84 5a 0a 00 00    	je     140006162 <__gdtoa+0x12e2>
   140005708:	c7 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],0x0
   14000570f:	00 00 00 00 
   140005713:	83 ff 02             	cmp    edi,0x2
   140005716:	0f 84 06 04 00 00    	je     140005b22 <__gdtoa+0xca2>
   14000571c:	bf 03 00 00 00       	mov    edi,0x3
   140005721:	e9 be fb ff ff       	jmp    1400052e4 <__gdtoa+0x464>
   140005726:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000572d:	00 00 00 
   140005730:	49 83 eb 01          	sub    r11,0x1
   140005734:	49 39 f3             	cmp    r11,rsi
   140005737:	0f 84 33 ff ff ff    	je     140005670 <__gdtoa+0x7f0>
   14000573d:	41 80 7b ff 30       	cmp    BYTE PTR [r11-0x1],0x30
   140005742:	74 ec                	je     140005730 <__gdtoa+0x8b0>
   140005744:	e9 27 ff ff ff       	jmp    140005670 <__gdtoa+0x7f0>
   140005749:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   14000574e:	8b 4c 24 50          	mov    ecx,DWORD PTR [rsp+0x50]
   140005752:	45 29 fa             	sub    r10d,r15d
   140005755:	41 8d 52 01          	lea    edx,[r10+0x1]
   140005759:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   14000575c:	44 29 d1             	sub    ecx,r10d
   14000575f:	89 94 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],edx
   140005766:	39 c1                	cmp    ecx,eax
   140005768:	0f 8d a2 0c 00 00    	jge    140006410 <__gdtoa+0x1590>
   14000576e:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140005775:	00 
   140005776:	c7 44 24 30 00 00 00 	mov    DWORD PTR [rsp+0x30],0x0
   14000577d:	00 
   14000577e:	c7 44 24 70 ff ff ff 	mov    DWORD PTR [rsp+0x70],0xffffffff
   140005785:	ff 
   140005786:	c7 44 24 60 ff ff ff 	mov    DWORD PTR [rsp+0x60],0xffffffff
   14000578d:	ff 
   14000578e:	8b 54 24 50          	mov    edx,DWORD PTR [rsp+0x50]
   140005792:	44 8b 54 24 60       	mov    r10d,DWORD PTR [rsp+0x60]
   140005797:	29 c2                	sub    edx,eax
   140005799:	83 ff 01             	cmp    edi,0x1
   14000579c:	0f 9f c1             	setg   cl
   14000579f:	45 85 d2             	test   r10d,r10d
   1400057a2:	8d 42 01             	lea    eax,[rdx+0x1]
   1400057a5:	0f 9f c2             	setg   dl
   1400057a8:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   1400057af:	84 d1                	test   cl,dl
   1400057b1:	74 09                	je     1400057bc <__gdtoa+0x93c>
   1400057b3:	44 39 d0             	cmp    eax,r10d
   1400057b6:	0f 8f 46 11 00 00    	jg     140006902 <__gdtoa+0x1a82>
   1400057bc:	8b 8c 24 88 00 00 00 	mov    ecx,DWORD PTR [rsp+0x88]
   1400057c3:	41 01 c0             	add    r8d,eax
   1400057c6:	89 8c 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],ecx
   1400057cd:	8b 4c 24 58          	mov    ecx,DWORD PTR [rsp+0x58]
   1400057d1:	01 c8                	add    eax,ecx
   1400057d3:	89 8c 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],ecx
   1400057da:	89 44 24 58          	mov    DWORD PTR [rsp+0x58],eax
   1400057de:	b9 01 00 00 00       	mov    ecx,0x1
   1400057e3:	44 89 84 24 90 00 00 	mov    DWORD PTR [rsp+0x90],r8d
   1400057ea:	00 
   1400057eb:	e8 40 17 00 00       	call   140006f30 <__i2b_D2A>
   1400057f0:	44 8b 84 24 8c 00 00 	mov    r8d,DWORD PTR [rsp+0x8c]
   1400057f7:	00 
   1400057f8:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   1400057fd:	45 85 c0             	test   r8d,r8d
   140005800:	44 8b 84 24 90 00 00 	mov    r8d,DWORD PTR [rsp+0x90]
   140005807:	00 
   140005808:	74 2c                	je     140005836 <__gdtoa+0x9b6>
   14000580a:	45 85 c0             	test   r8d,r8d
   14000580d:	7e 27                	jle    140005836 <__gdtoa+0x9b6>
   14000580f:	8b 8c 24 8c 00 00 00 	mov    ecx,DWORD PTR [rsp+0x8c]
   140005816:	44 39 c1             	cmp    ecx,r8d
   140005819:	89 c8                	mov    eax,ecx
   14000581b:	41 0f 4f c0          	cmovg  eax,r8d
   14000581f:	29 44 24 58          	sub    DWORD PTR [rsp+0x58],eax
   140005823:	29 c1                	sub    ecx,eax
   140005825:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   14000582c:	41 29 c0             	sub    r8d,eax
   14000582f:	89 8c 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],ecx
   140005836:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
   14000583d:	85 c0                	test   eax,eax
   14000583f:	0f 85 83 08 00 00    	jne    1400060c8 <__gdtoa+0x1248>
   140005845:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x1
   14000584c:	01 00 00 00 
   140005850:	b9 01 00 00 00       	mov    ecx,0x1
   140005855:	44 89 84 24 80 00 00 	mov    DWORD PTR [rsp+0x80],r8d
   14000585c:	00 
   14000585d:	e8 ce 16 00 00       	call   140006f30 <__i2b_D2A>
   140005862:	83 ff 01             	cmp    edi,0x1
   140005865:	44 8b 84 24 80 00 00 	mov    r8d,DWORD PTR [rsp+0x80]
   14000586c:	00 
   14000586d:	0f 9e c2             	setle  dl
   140005870:	41 83 ff 01          	cmp    r15d,0x1
   140005874:	49 89 c1             	mov    r9,rax
   140005877:	0f 94 c0             	sete   al
   14000587a:	21 c2                	and    edx,eax
   14000587c:	8b 44 24 68          	mov    eax,DWORD PTR [rsp+0x68]
   140005880:	41 89 d7             	mov    r15d,edx
   140005883:	85 c0                	test   eax,eax
   140005885:	0f 85 2d 07 00 00    	jne    140005fb8 <__gdtoa+0x1138>
   14000588b:	84 d2                	test   dl,dl
   14000588d:	0f 85 de 0c 00 00    	jne    140006571 <__gdtoa+0x16f1>
   140005893:	41 ba 1f 00 00 00    	mov    r10d,0x1f
   140005899:	45 29 c2             	sub    r10d,r8d
   14000589c:	8b 44 24 58          	mov    eax,DWORD PTR [rsp+0x58]
   1400058a0:	41 83 ea 04          	sub    r10d,0x4
   1400058a4:	41 83 e2 1f          	and    r10d,0x1f
   1400058a8:	44 01 d0             	add    eax,r10d
   1400058ab:	44 89 94 24 ac 00 00 	mov    DWORD PTR [rsp+0xac],r10d
   1400058b2:	00 
   1400058b3:	45 89 d7             	mov    r15d,r10d
   1400058b6:	44 89 d2             	mov    edx,r10d
   1400058b9:	85 c0                	test   eax,eax
   1400058bb:	7e 28                	jle    1400058e5 <__gdtoa+0xa65>
   1400058bd:	89 c2                	mov    edx,eax
   1400058bf:	48 89 d9             	mov    rcx,rbx
   1400058c2:	44 89 44 24 38       	mov    DWORD PTR [rsp+0x38],r8d
   1400058c7:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   1400058cc:	e8 6f 1a 00 00       	call   140007340 <__lshift_D2A>
   1400058d1:	44 8b 44 24 38       	mov    r8d,DWORD PTR [rsp+0x38]
   1400058d6:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   1400058db:	8b 94 24 ac 00 00 00 	mov    edx,DWORD PTR [rsp+0xac]
   1400058e2:	48 89 c3             	mov    rbx,rax
   1400058e5:	44 01 c2             	add    edx,r8d
   1400058e8:	85 d2                	test   edx,edx
   1400058ea:	7e 0b                	jle    1400058f7 <__gdtoa+0xa77>
   1400058ec:	4c 89 c9             	mov    rcx,r9
   1400058ef:	e8 4c 1a 00 00       	call   140007340 <__lshift_D2A>
   1400058f4:	49 89 c1             	mov    r9,rax
   1400058f7:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   1400058fb:	83 ff 02             	cmp    edi,0x2
   1400058fe:	41 0f 9f c3          	setg   r11b
   140005902:	85 c0                	test   eax,eax
   140005904:	0f 85 5e 05 00 00    	jne    140005e68 <__gdtoa+0xfe8>
   14000590a:	44 8b 54 24 60       	mov    r10d,DWORD PTR [rsp+0x60]
   14000590f:	45 85 d2             	test   r10d,r10d
   140005912:	0f 8f 88 02 00 00    	jg     140005ba0 <__gdtoa+0xd20>
   140005918:	45 84 db             	test   r11b,r11b
   14000591b:	0f 84 7f 02 00 00    	je     140005ba0 <__gdtoa+0xd20>
   140005921:	44 8b 44 24 60       	mov    r8d,DWORD PTR [rsp+0x60]
   140005926:	45 85 c0             	test   r8d,r8d
   140005929:	0f 85 01 05 00 00    	jne    140005e30 <__gdtoa+0xfb0>
   14000592f:	4c 89 c9             	mov    rcx,r9
   140005932:	45 31 c0             	xor    r8d,r8d
   140005935:	ba 05 00 00 00       	mov    edx,0x5
   14000593a:	e8 f1 14 00 00       	call   140006e30 <__multadd_D2A>
   14000593f:	48 89 d9             	mov    rcx,rbx
   140005942:	48 89 c2             	mov    rdx,rax
   140005945:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   14000594a:	e8 31 1b 00 00       	call   140007480 <__cmp_D2A>
   14000594f:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140005954:	85 c0                	test   eax,eax
   140005956:	0f 8e d4 04 00 00    	jle    140005e30 <__gdtoa+0xfb0>
   14000595c:	c6 06 31             	mov    BYTE PTR [rsi],0x31
   14000595f:	4c 8d 5e 01          	lea    r11,[rsi+0x1]
   140005963:	4c 89 c9             	mov    rcx,r9
   140005966:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   14000596b:	e8 50 14 00 00       	call   140006dc0 <__Bfree_D2A>
   140005970:	48 83 7c 24 50 00    	cmp    QWORD PTR [rsp+0x50],0x0
   140005976:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   14000597b:	0f 84 b8 10 00 00    	je     140006a39 <__gdtoa+0x1bb9>
   140005981:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140005985:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   14000598a:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   14000598f:	83 c0 02             	add    eax,0x2
   140005992:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140005996:	e8 25 14 00 00       	call   140006dc0 <__Bfree_D2A>
   14000599b:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   1400059a2:	00 
   1400059a3:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   1400059a8:	e9 90 fd ff ff       	jmp    14000573d <__gdtoa+0x8bd>
   1400059ad:	85 c0                	test   eax,eax
   1400059af:	0f 85 60 0e 00 00    	jne    140006815 <__gdtoa+0x1995>
   1400059b5:	66 0f 28 c8          	movapd xmm1,xmm0
   1400059b9:	f2 0f 58 c8          	addsd  xmm1,xmm0
   1400059bd:	f2 0f 58 0d 13 4b 00 	addsd  xmm1,QWORD PTR [rip+0x4b13]        # 14000a4d8 <.rdata+0x48>
   1400059c4:	00 
   1400059c5:	66 48 0f 7e c8       	movq   rax,xmm1
   1400059ca:	66 0f 7e ca          	movd   edx,xmm1
   1400059ce:	48 c1 e8 20          	shr    rax,0x20
   1400059d2:	2d 00 00 40 03       	sub    eax,0x3400000
   1400059d7:	48 c1 e0 20          	shl    rax,0x20
   1400059db:	48 09 c2             	or     rdx,rax
   1400059de:	49 89 d1             	mov    r9,rdx
   1400059e1:	f2 0f 5c 05 07 4b 00 	subsd  xmm0,QWORD PTR [rip+0x4b07]        # 14000a4f0 <.rdata+0x60>
   1400059e8:	00 
   1400059e9:	66 49 0f 6e c9       	movq   xmm1,r9
   1400059ee:	66 0f 2f c1          	comisd xmm0,xmm1
   1400059f2:	0f 87 2b 0c 00 00    	ja     140006623 <__gdtoa+0x17a3>
   1400059f8:	66 0f 57 0d 00 4b 00 	xorpd  xmm1,XMMWORD PTR [rip+0x4b00]        # 14000a500 <.rdata+0x70>
   1400059ff:	00 
   140005a00:	66 0f 2f c8          	comisd xmm1,xmm0
   140005a04:	0f 87 68 07 00 00    	ja     140006172 <__gdtoa+0x12f2>
   140005a0a:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140005a11:	00 
   140005a12:	0f 1f 00             	nop    DWORD PTR [rax]
   140005a15:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140005a1c:	00 00 00 00 
   140005a20:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   140005a24:	85 c0                	test   eax,eax
   140005a26:	0f 88 84 00 00 00    	js     140005ab0 <__gdtoa+0xc30>
   140005a2c:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   140005a31:	8b 4c 24 4c          	mov    ecx,DWORD PTR [rsp+0x4c]
   140005a35:	39 48 14             	cmp    DWORD PTR [rax+0x14],ecx
   140005a38:	7c 76                	jl     140005ab0 <__gdtoa+0xc30>
   140005a3a:	48 8b 15 ff 4c 00 00 	mov    rdx,QWORD PTR [rip+0x4cff]        # 14000a740 <.refptr.__tens_D2A>
   140005a41:	48 63 44 24 4c       	movsxd rax,DWORD PTR [rsp+0x4c]
   140005a46:	8b 7c 24 30          	mov    edi,DWORD PTR [rsp+0x30]
   140005a4a:	f2 0f 10 14 c2       	movsd  xmm2,QWORD PTR [rdx+rax*8]
   140005a4f:	85 ff                	test   edi,edi
   140005a51:	0f 89 3b fb ff ff    	jns    140005592 <__gdtoa+0x712>
   140005a57:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
   140005a5b:	85 c0                	test   eax,eax
   140005a5d:	0f 8f 2f fb ff ff    	jg     140005592 <__gdtoa+0x712>
   140005a63:	0f 85 09 07 00 00    	jne    140006172 <__gdtoa+0x12f2>
   140005a69:	f2 0f 59 15 7f 4a 00 	mulsd  xmm2,QWORD PTR [rip+0x4a7f]        # 14000a4f0 <.rdata+0x60>
   140005a70:	00 
   140005a71:	66 0f 2f 94 24 80 00 	comisd xmm2,QWORD PTR [rsp+0x80]
   140005a78:	00 00 
   140005a7a:	0f 83 f2 06 00 00    	jae    140006172 <__gdtoa+0x12f2>
   140005a80:	c6 06 31             	mov    BYTE PTR [rsi],0x31
   140005a83:	4c 8d 5e 01          	lea    r11,[rsi+0x1]
   140005a87:	31 c9                	xor    ecx,ecx
   140005a89:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   140005a8e:	e8 2d 13 00 00       	call   140006dc0 <__Bfree_D2A>
   140005a93:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140005a97:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   140005a9c:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   140005aa3:	00 
   140005aa4:	83 c0 02             	add    eax,0x2
   140005aa7:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140005aab:	e9 8d fc ff ff       	jmp    14000573d <__gdtoa+0x8bd>
   140005ab0:	44 8b 9c 24 8c 00 00 	mov    r11d,DWORD PTR [rsp+0x8c]
   140005ab7:	00 
   140005ab8:	45 85 db             	test   r11d,r11d
   140005abb:	0f 85 7f 05 00 00    	jne    140006040 <__gdtoa+0x11c0>
   140005ac1:	8b 4c 24 58          	mov    ecx,DWORD PTR [rsp+0x58]
   140005ac5:	85 c9                	test   ecx,ecx
   140005ac7:	0f 84 d3 05 00 00    	je     1400060a0 <__gdtoa+0x1220>
   140005acd:	45 85 c0             	test   r8d,r8d
   140005ad0:	0f 84 ca 05 00 00    	je     1400060a0 <__gdtoa+0x1220>
   140005ad6:	8b 4c 24 58          	mov    ecx,DWORD PTR [rsp+0x58]
   140005ada:	44 39 c1             	cmp    ecx,r8d
   140005add:	89 c8                	mov    eax,ecx
   140005adf:	41 0f 4f c0          	cmovg  eax,r8d
   140005ae3:	29 c1                	sub    ecx,eax
   140005ae5:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140005aec:	41 29 c0             	sub    r8d,eax
   140005aef:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
   140005af6:	89 4c 24 58          	mov    DWORD PTR [rsp+0x58],ecx
   140005afa:	85 c0                	test   eax,eax
   140005afc:	0f 85 fe 06 00 00    	jne    140006200 <__gdtoa+0x1380>
   140005b02:	89 8c 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],ecx
   140005b09:	48 c7 44 24 50 00 00 	mov    QWORD PTR [rsp+0x50],0x0
   140005b10:	00 00 
   140005b12:	e9 39 fd ff ff       	jmp    140005850 <__gdtoa+0x9d0>
   140005b17:	c7 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],0x1
   140005b1e:	01 00 00 00 
   140005b22:	8b 74 24 30          	mov    esi,DWORD PTR [rsp+0x30]
   140005b26:	b8 01 00 00 00       	mov    eax,0x1
   140005b2b:	44 89 84 24 9c 00 00 	mov    DWORD PTR [rsp+0x9c],r8d
   140005b32:	00 
   140005b33:	44 89 94 24 98 00 00 	mov    DWORD PTR [rsp+0x98],r10d
   140005b3a:	00 
   140005b3b:	85 f6                	test   esi,esi
   140005b3d:	44 89 4c 24 64       	mov    DWORD PTR [rsp+0x64],r9d
   140005b42:	0f 4f c6             	cmovg  eax,esi
   140005b45:	89 c1                	mov    ecx,eax
   140005b47:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140005b4e:	89 44 24 70          	mov    DWORD PTR [rsp+0x70],eax
   140005b52:	e8 69 f0 ff ff       	call   140004bc0 <__rv_alloc_D2A>
   140005b57:	44 8b 4c 24 64       	mov    r9d,DWORD PTR [rsp+0x64]
   140005b5c:	44 8b 94 24 98 00 00 	mov    r10d,DWORD PTR [rsp+0x98]
   140005b63:	00 
   140005b64:	48 89 c6             	mov    rsi,rax
   140005b67:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
   140005b6b:	44 8b 84 24 9c 00 00 	mov    r8d,DWORD PTR [rsp+0x9c]
   140005b72:	00 
   140005b73:	89 44 24 60          	mov    DWORD PTR [rsp+0x60],eax
   140005b77:	89 44 24 30          	mov    DWORD PTR [rsp+0x30],eax
   140005b7b:	e9 bc f7 ff ff       	jmp    14000533c <__gdtoa+0x4bc>
   140005b80:	89 44 24 68          	mov    DWORD PTR [rsp+0x68],eax
   140005b84:	41 01 c0             	add    r8d,eax
   140005b87:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x0
   140005b8e:	00 00 00 00 
   140005b92:	e9 f2 f6 ff ff       	jmp    140005289 <__gdtoa+0x409>
   140005b97:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140005b9e:	00 00 
   140005ba0:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140005ba4:	8b 8c 24 88 00 00 00 	mov    ecx,DWORD PTR [rsp+0x88]
   140005bab:	83 c0 01             	add    eax,0x1
   140005bae:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140005bb2:	85 c9                	test   ecx,ecx
   140005bb4:	0f 84 56 03 00 00    	je     140005f10 <__gdtoa+0x1090>
   140005bba:	8b 94 24 8c 00 00 00 	mov    edx,DWORD PTR [rsp+0x8c]
   140005bc1:	44 01 fa             	add    edx,r15d
   140005bc4:	85 d2                	test   edx,edx
   140005bc6:	7e 19                	jle    140005be1 <__gdtoa+0xd61>
   140005bc8:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   140005bcd:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   140005bd2:	e8 69 17 00 00       	call   140007340 <__lshift_D2A>
   140005bd7:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140005bdc:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140005be1:	48 8b 44 24 50       	mov    rax,QWORD PTR [rsp+0x50]
   140005be6:	8b 54 24 68          	mov    edx,DWORD PTR [rsp+0x68]
   140005bea:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
   140005bef:	85 d2                	test   edx,edx
   140005bf1:	0f 85 a9 09 00 00    	jne    1400065a0 <__gdtoa+0x1720>
   140005bf7:	49 89 f2             	mov    r10,rsi
   140005bfa:	83 7c 24 64 02       	cmp    DWORD PTR [rsp+0x64],0x2
   140005bff:	48 89 74 24 68       	mov    QWORD PTR [rsp+0x68],rsi
   140005c04:	ba 01 00 00 00       	mov    edx,0x1
   140005c09:	89 7c 24 30          	mov    DWORD PTR [rsp+0x30],edi
   140005c0d:	48 8b 74 24 50       	mov    rsi,QWORD PTR [rsp+0x50]
   140005c12:	4c 89 74 24 78       	mov    QWORD PTR [rsp+0x78],r14
   140005c17:	48 8b 7c 24 58       	mov    rdi,QWORD PTR [rsp+0x58]
   140005c1c:	4d 89 d6             	mov    r14,r10
   140005c1f:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   140005c24:	4c 89 6c 24 70       	mov    QWORD PTR [rsp+0x70],r13
   140005c29:	4c 89 a4 24 80 00 00 	mov    QWORD PTR [rsp+0x80],r12
   140005c30:	00 
   140005c31:	0f 95 84 24 88 00 00 	setne  BYTE PTR [rsp+0x88]
   140005c38:	00 
   140005c39:	e9 a6 00 00 00       	jmp    140005ce4 <__gdtoa+0xe64>
   140005c3e:	66 90                	xchg   ax,ax
   140005c40:	48 89 d1             	mov    rcx,rdx
   140005c43:	e8 78 11 00 00       	call   140006dc0 <__Bfree_D2A>
   140005c48:	ba 01 00 00 00       	mov    edx,0x1
   140005c4d:	45 85 ff             	test   r15d,r15d
   140005c50:	0f 88 01 08 00 00    	js     140006457 <__gdtoa+0x15d7>
   140005c56:	44 0b 7c 24 30       	or     r15d,DWORD PTR [rsp+0x30]
   140005c5b:	75 0a                	jne    140005c67 <__gdtoa+0xde7>
   140005c5d:	f6 45 00 01          	test   BYTE PTR [rbp+0x0],0x1
   140005c61:	0f 84 f0 07 00 00    	je     140006457 <__gdtoa+0x15d7>
   140005c67:	4d 8d 7e 01          	lea    r15,[r14+0x1]
   140005c6b:	4d 89 fb             	mov    r11,r15
   140005c6e:	85 d2                	test   edx,edx
   140005c70:	7e 0e                	jle    140005c80 <__gdtoa+0xe00>
   140005c72:	80 bc 24 88 00 00 00 	cmp    BYTE PTR [rsp+0x88],0x0
   140005c79:	00 
   140005c7a:	0f 85 d0 09 00 00    	jne    140006650 <__gdtoa+0x17d0>
   140005c80:	45 88 6f ff          	mov    BYTE PTR [r15-0x1],r13b
   140005c84:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
   140005c88:	39 84 24 ac 00 00 00 	cmp    DWORD PTR [rsp+0xac],eax
   140005c8f:	0f 84 14 0a 00 00    	je     1400066a9 <__gdtoa+0x1829>
   140005c95:	48 89 d9             	mov    rcx,rbx
   140005c98:	45 31 c0             	xor    r8d,r8d
   140005c9b:	ba 0a 00 00 00       	mov    edx,0xa
   140005ca0:	e8 8b 11 00 00       	call   140006e30 <__multadd_D2A>
   140005ca5:	45 31 c0             	xor    r8d,r8d
   140005ca8:	ba 0a 00 00 00       	mov    edx,0xa
   140005cad:	48 89 f1             	mov    rcx,rsi
   140005cb0:	48 89 c3             	mov    rbx,rax
   140005cb3:	48 39 fe             	cmp    rsi,rdi
   140005cb6:	0f 84 64 01 00 00    	je     140005e20 <__gdtoa+0xfa0>
   140005cbc:	e8 6f 11 00 00       	call   140006e30 <__multadd_D2A>
   140005cc1:	48 89 f9             	mov    rcx,rdi
   140005cc4:	45 31 c0             	xor    r8d,r8d
   140005cc7:	ba 0a 00 00 00       	mov    edx,0xa
   140005ccc:	48 89 c6             	mov    rsi,rax
   140005ccf:	e8 5c 11 00 00       	call   140006e30 <__multadd_D2A>
   140005cd4:	48 89 c7             	mov    rdi,rax
   140005cd7:	8b 84 24 ac 00 00 00 	mov    eax,DWORD PTR [rsp+0xac]
   140005cde:	4d 89 fe             	mov    r14,r15
   140005ce1:	8d 50 01             	lea    edx,[rax+0x1]
   140005ce4:	89 94 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],edx
   140005ceb:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
   140005cf0:	48 89 d9             	mov    rcx,rbx
   140005cf3:	e8 c8 ef ff ff       	call   140004cc0 <__quorem_D2A>
   140005cf8:	48 89 f2             	mov    rdx,rsi
   140005cfb:	48 89 d9             	mov    rcx,rbx
   140005cfe:	41 89 c4             	mov    r12d,eax
   140005d01:	44 8d 68 30          	lea    r13d,[rax+0x30]
   140005d05:	e8 76 17 00 00       	call   140007480 <__cmp_D2A>
   140005d0a:	48 8b 4c 24 28       	mov    rcx,QWORD PTR [rsp+0x28]
   140005d0f:	48 89 fa             	mov    rdx,rdi
   140005d12:	41 89 c7             	mov    r15d,eax
   140005d15:	e8 c6 17 00 00       	call   1400074e0 <__diff_D2A>
   140005d1a:	48 89 c2             	mov    rdx,rax
   140005d1d:	8b 40 10             	mov    eax,DWORD PTR [rax+0x10]
   140005d20:	85 c0                	test   eax,eax
   140005d22:	0f 85 18 ff ff ff    	jne    140005c40 <__gdtoa+0xdc0>
   140005d28:	48 89 d9             	mov    rcx,rbx
   140005d2b:	48 89 54 24 58       	mov    QWORD PTR [rsp+0x58],rdx
   140005d30:	e8 4b 17 00 00       	call   140007480 <__cmp_D2A>
   140005d35:	48 8b 4c 24 58       	mov    rcx,QWORD PTR [rsp+0x58]
   140005d3a:	89 44 24 50          	mov    DWORD PTR [rsp+0x50],eax
   140005d3e:	e8 7d 10 00 00       	call   140006dc0 <__Bfree_D2A>
   140005d43:	8b 54 24 30          	mov    edx,DWORD PTR [rsp+0x30]
   140005d47:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   140005d4b:	09 c2                	or     edx,eax
   140005d4d:	0f 85 40 04 00 00    	jne    140006193 <__gdtoa+0x1313>
   140005d53:	8b 45 00             	mov    eax,DWORD PTR [rbp+0x0]
   140005d56:	83 e0 01             	and    eax,0x1
   140005d59:	0b 44 24 64          	or     eax,DWORD PTR [rsp+0x64]
   140005d5d:	0f 85 ea fe ff ff    	jne    140005c4d <__gdtoa+0xdcd>
   140005d63:	45 89 e8             	mov    r8d,r13d
   140005d66:	48 89 74 24 50       	mov    QWORD PTR [rsp+0x50],rsi
   140005d6b:	4d 89 f2             	mov    r10,r14
   140005d6e:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140005d73:	48 8b 74 24 68       	mov    rsi,QWORD PTR [rsp+0x68]
   140005d78:	4c 8b 6c 24 70       	mov    r13,QWORD PTR [rsp+0x70]
   140005d7d:	48 89 7c 24 58       	mov    QWORD PTR [rsp+0x58],rdi
   140005d82:	44 89 e7             	mov    edi,r12d
   140005d85:	4c 8b 74 24 78       	mov    r14,QWORD PTR [rsp+0x78]
   140005d8a:	4c 8b a4 24 80 00 00 	mov    r12,QWORD PTR [rsp+0x80]
   140005d91:	00 
   140005d92:	41 83 f8 39          	cmp    r8d,0x39
   140005d96:	0f 84 47 0b 00 00    	je     1400068e3 <__gdtoa+0x1a63>
   140005d9c:	45 85 ff             	test   r15d,r15d
   140005d9f:	0f 8e 6d 0c 00 00    	jle    140006a12 <__gdtoa+0x1b92>
   140005da5:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   140005dac:	00 
   140005dad:	44 8d 47 31          	lea    r8d,[rdi+0x31]
   140005db1:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   140005db6:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   140005dbb:	45 88 02             	mov    BYTE PTR [r10],r8b
   140005dbe:	4d 8d 5a 01          	lea    r11,[r10+0x1]
   140005dc2:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140005dc7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140005dce:	00 00 
   140005dd0:	4c 89 c9             	mov    rcx,r9
   140005dd3:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   140005dd8:	e8 e3 0f 00 00       	call   140006dc0 <__Bfree_D2A>
   140005ddd:	48 8b 44 24 50       	mov    rax,QWORD PTR [rsp+0x50]
   140005de2:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   140005de7:	48 85 c0             	test   rax,rax
   140005dea:	0f 84 70 f8 ff ff    	je     140005660 <__gdtoa+0x7e0>
   140005df0:	48 85 ff             	test   rdi,rdi
   140005df3:	74 12                	je     140005e07 <__gdtoa+0xf87>
   140005df5:	48 39 c7             	cmp    rdi,rax
   140005df8:	74 0d                	je     140005e07 <__gdtoa+0xf87>
   140005dfa:	48 89 f9             	mov    rcx,rdi
   140005dfd:	e8 be 0f 00 00       	call   140006dc0 <__Bfree_D2A>
   140005e02:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   140005e07:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   140005e0c:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   140005e11:	e8 aa 0f 00 00       	call   140006dc0 <__Bfree_D2A>
   140005e16:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   140005e1b:	e9 40 f8 ff ff       	jmp    140005660 <__gdtoa+0x7e0>
   140005e20:	e8 0b 10 00 00       	call   140006e30 <__multadd_D2A>
   140005e25:	48 89 c6             	mov    rsi,rax
   140005e28:	48 89 c7             	mov    rdi,rax
   140005e2b:	e9 a7 fe ff ff       	jmp    140005cd7 <__gdtoa+0xe57>
   140005e30:	4c 89 c9             	mov    rcx,r9
   140005e33:	e8 88 0f 00 00       	call   140006dc0 <__Bfree_D2A>
   140005e38:	8b 44 24 30          	mov    eax,DWORD PTR [rsp+0x30]
   140005e3c:	f7 d8                	neg    eax
   140005e3e:	48 83 7c 24 50 00    	cmp    QWORD PTR [rsp+0x50],0x0
   140005e44:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140005e48:	74 0a                	je     140005e54 <__gdtoa+0xfd4>
   140005e4a:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   140005e4f:	e8 6c 0f 00 00       	call   140006dc0 <__Bfree_D2A>
   140005e54:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   140005e5b:	00 
   140005e5c:	49 89 f3             	mov    r11,rsi
   140005e5f:	e9 0c f8 ff ff       	jmp    140005670 <__gdtoa+0x7f0>
   140005e64:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005e68:	4c 89 ca             	mov    rdx,r9
   140005e6b:	48 89 d9             	mov    rcx,rbx
   140005e6e:	44 88 5c 24 38       	mov    BYTE PTR [rsp+0x38],r11b
   140005e73:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   140005e78:	e8 03 16 00 00       	call   140007480 <__cmp_D2A>
   140005e7d:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140005e82:	44 0f b6 5c 24 38    	movzx  r11d,BYTE PTR [rsp+0x38]
   140005e88:	85 c0                	test   eax,eax
   140005e8a:	0f 89 7a fa ff ff    	jns    14000590a <__gdtoa+0xa8a>
   140005e90:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140005e94:	45 31 c0             	xor    r8d,r8d
   140005e97:	48 89 d9             	mov    rcx,rbx
   140005e9a:	ba 0a 00 00 00       	mov    edx,0xa
   140005e9f:	44 88 5c 24 60       	mov    BYTE PTR [rsp+0x60],r11b
   140005ea4:	83 e8 01             	sub    eax,0x1
   140005ea7:	4c 89 4c 24 38       	mov    QWORD PTR [rsp+0x38],r9
   140005eac:	89 44 24 28          	mov    DWORD PTR [rsp+0x28],eax
   140005eb0:	e8 7b 0f 00 00       	call   140006e30 <__multadd_D2A>
   140005eb5:	44 8b 5c 24 70       	mov    r11d,DWORD PTR [rsp+0x70]
   140005eba:	4c 8b 4c 24 38       	mov    r9,QWORD PTR [rsp+0x38]
   140005ebf:	48 89 c3             	mov    rbx,rax
   140005ec2:	45 85 db             	test   r11d,r11d
   140005ec5:	44 0f b6 5c 24 60    	movzx  r11d,BYTE PTR [rsp+0x60]
   140005ecb:	0f 9e c0             	setle  al
   140005ece:	41 21 c3             	and    r11d,eax
   140005ed1:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
   140005ed8:	85 c0                	test   eax,eax
   140005eda:	0f 85 ba 09 00 00    	jne    14000689a <__gdtoa+0x1a1a>
   140005ee0:	45 84 db             	test   r11b,r11b
   140005ee3:	0f 85 17 09 00 00    	jne    140006800 <__gdtoa+0x1980>
   140005ee9:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140005eed:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140005ef1:	8b 44 24 28          	mov    eax,DWORD PTR [rsp+0x28]
   140005ef5:	89 44 24 4c          	mov    DWORD PTR [rsp+0x4c],eax
   140005ef9:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
   140005efd:	89 44 24 60          	mov    DWORD PTR [rsp+0x60],eax
   140005f01:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005f05:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140005f0c:	00 00 00 00 
   140005f10:	8b 6c 24 60          	mov    ebp,DWORD PTR [rsp+0x60]
   140005f14:	b8 01 00 00 00       	mov    eax,0x1
   140005f19:	4d 89 cf             	mov    r15,r9
   140005f1c:	48 89 f7             	mov    rdi,rsi
   140005f1f:	eb 24                	jmp    140005f45 <__gdtoa+0x10c5>
   140005f21:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140005f28:	48 89 d9             	mov    rcx,rbx
   140005f2b:	45 31 c0             	xor    r8d,r8d
   140005f2e:	ba 0a 00 00 00       	mov    edx,0xa
   140005f33:	e8 f8 0e 00 00       	call   140006e30 <__multadd_D2A>
   140005f38:	48 89 c3             	mov    rbx,rax
   140005f3b:	8b 84 24 ac 00 00 00 	mov    eax,DWORD PTR [rsp+0xac]
   140005f42:	83 c0 01             	add    eax,0x1
   140005f45:	4c 89 fa             	mov    rdx,r15
   140005f48:	48 89 d9             	mov    rcx,rbx
   140005f4b:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140005f52:	48 83 c7 01          	add    rdi,0x1
   140005f56:	e8 65 ed ff ff       	call   140004cc0 <__quorem_D2A>
   140005f5b:	44 8d 40 30          	lea    r8d,[rax+0x30]
   140005f5f:	44 88 47 ff          	mov    BYTE PTR [rdi-0x1],r8b
   140005f63:	39 ac 24 ac 00 00 00 	cmp    DWORD PTR [rsp+0xac],ebp
   140005f6a:	7c bc                	jl     140005f28 <__gdtoa+0x10a8>
   140005f6c:	49 89 fb             	mov    r11,rdi
   140005f6f:	4d 89 f9             	mov    r9,r15
   140005f72:	31 ff                	xor    edi,edi
   140005f74:	8b 44 24 64          	mov    eax,DWORD PTR [rsp+0x64]
   140005f78:	85 c0                	test   eax,eax
   140005f7a:	0f 84 7b 03 00 00    	je     1400062fb <__gdtoa+0x147b>
   140005f80:	83 f8 02             	cmp    eax,0x2
   140005f83:	0f 84 bd 03 00 00    	je     140006346 <__gdtoa+0x14c6>
   140005f89:	83 7b 14 01          	cmp    DWORD PTR [rbx+0x14],0x1
   140005f8d:	0f 8f 07 02 00 00    	jg     14000619a <__gdtoa+0x131a>
   140005f93:	8b 43 18             	mov    eax,DWORD PTR [rbx+0x18]
   140005f96:	85 c0                	test   eax,eax
   140005f98:	0f 85 fc 01 00 00    	jne    14000619a <__gdtoa+0x131a>
   140005f9e:	85 c0                	test   eax,eax
   140005fa0:	0f 95 c0             	setne  al
   140005fa3:	0f b6 c0             	movzx  eax,al
   140005fa6:	c1 e0 04             	shl    eax,0x4
   140005fa9:	89 44 24 40          	mov    DWORD PTR [rsp+0x40],eax
   140005fad:	e9 1e fe ff ff       	jmp    140005dd0 <__gdtoa+0xf50>
   140005fb2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140005fb8:	8b 54 24 68          	mov    edx,DWORD PTR [rsp+0x68]
   140005fbc:	4c 89 c9             	mov    rcx,r9
   140005fbf:	e8 fc 11 00 00       	call   1400071c0 <__pow5mult_D2A>
   140005fc4:	45 84 ff             	test   r15b,r15b
   140005fc7:	44 8b 84 24 80 00 00 	mov    r8d,DWORD PTR [rsp+0x80]
   140005fce:	00 
   140005fcf:	49 89 c1             	mov    r9,rax
   140005fd2:	0f 85 f5 07 00 00    	jne    1400067cd <__gdtoa+0x194d>
   140005fd8:	c7 44 24 68 00 00 00 	mov    DWORD PTR [rsp+0x68],0x0
   140005fdf:	00 
   140005fe0:	41 8b 41 14          	mov    eax,DWORD PTR [r9+0x14]
   140005fe4:	83 e8 01             	sub    eax,0x1
   140005fe7:	48 98                	cdqe
   140005fe9:	45 0f bd 54 81 18    	bsr    r10d,DWORD PTR [r9+rax*4+0x18]
   140005fef:	41 83 f2 1f          	xor    r10d,0x1f
   140005ff3:	e9 a1 f8 ff ff       	jmp    140005899 <__gdtoa+0xa19>
   140005ff8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140005fff:	00 
   140006000:	c7 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],0x1
   140006007:	01 00 00 00 
   14000600b:	b9 01 00 00 00       	mov    ecx,0x1
   140006010:	e8 ab eb ff ff       	call   140004bc0 <__rv_alloc_D2A>
   140006015:	44 8b 4c 24 64       	mov    r9d,DWORD PTR [rsp+0x64]
   14000601a:	44 8b 94 24 98 00 00 	mov    r10d,DWORD PTR [rsp+0x98]
   140006021:	00 
   140006022:	44 8b 84 24 9c 00 00 	mov    r8d,DWORD PTR [rsp+0x9c]
   140006029:	00 
   14000602a:	48 89 c6             	mov    rsi,rax
   14000602d:	e9 0a f3 ff ff       	jmp    14000533c <__gdtoa+0x4bc>
   140006032:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140006039:	00 
   14000603a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140006040:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   140006045:	8b 54 24 50          	mov    edx,DWORD PTR [rsp+0x50]
   140006049:	45 29 fa             	sub    r10d,r15d
   14000604c:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   14000604f:	44 29 d2             	sub    edx,r10d
   140006052:	39 c2                	cmp    edx,eax
   140006054:	0f 8c 72 02 00 00    	jl     1400062cc <__gdtoa+0x144c>
   14000605a:	8b 4c 24 60          	mov    ecx,DWORD PTR [rsp+0x60]
   14000605e:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
   140006065:	8d 51 ff             	lea    edx,[rcx-0x1]
   140006068:	39 d0                	cmp    eax,edx
   14000606a:	0f 8c d6 01 00 00    	jl     140006246 <__gdtoa+0x13c6>
   140006070:	29 d0                	sub    eax,edx
   140006072:	89 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],eax
   140006079:	85 c9                	test   ecx,ecx
   14000607b:	0f 89 ff 08 00 00    	jns    140006980 <__gdtoa+0x1b00>
   140006081:	c7 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],0x0
   140006088:	00 00 00 00 
   14000608c:	8b 44 24 58          	mov    eax,DWORD PTR [rsp+0x58]
   140006090:	2b 44 24 60          	sub    eax,DWORD PTR [rsp+0x60]
   140006094:	89 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],eax
   14000609b:	e9 3e f7 ff ff       	jmp    1400057de <__gdtoa+0x95e>
   1400060a0:	8b 94 24 88 00 00 00 	mov    edx,DWORD PTR [rsp+0x88]
   1400060a7:	85 d2                	test   edx,edx
   1400060a9:	0f 85 51 01 00 00    	jne    140006200 <__gdtoa+0x1380>
   1400060af:	48 c7 44 24 50 00 00 	mov    QWORD PTR [rsp+0x50],0x0
   1400060b6:	00 00 
   1400060b8:	8b 44 24 58          	mov    eax,DWORD PTR [rsp+0x58]
   1400060bc:	89 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],eax
   1400060c3:	e9 88 f7 ff ff       	jmp    140005850 <__gdtoa+0x9d0>
   1400060c8:	8b 84 24 80 00 00 00 	mov    eax,DWORD PTR [rsp+0x80]
   1400060cf:	85 c0                	test   eax,eax
   1400060d1:	74 5d                	je     140006130 <__gdtoa+0x12b0>
   1400060d3:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   1400060d8:	89 c2                	mov    edx,eax
   1400060da:	44 89 84 24 98 00 00 	mov    DWORD PTR [rsp+0x98],r8d
   1400060e1:	00 
   1400060e2:	e8 d9 10 00 00       	call   1400071c0 <__pow5mult_D2A>
   1400060e7:	48 89 da             	mov    rdx,rbx
   1400060ea:	48 89 c1             	mov    rcx,rax
   1400060ed:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   1400060f2:	e8 f9 0e 00 00       	call   140006ff0 <__mult_D2A>
   1400060f7:	48 89 d9             	mov    rcx,rbx
   1400060fa:	48 89 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rax
   140006101:	00 
   140006102:	e8 b9 0c 00 00       	call   140006dc0 <__Bfree_D2A>
   140006107:	8b 84 24 80 00 00 00 	mov    eax,DWORD PTR [rsp+0x80]
   14000610e:	29 84 24 88 00 00 00 	sub    DWORD PTR [rsp+0x88],eax
   140006115:	44 8b 84 24 98 00 00 	mov    r8d,DWORD PTR [rsp+0x98]
   14000611c:	00 
   14000611d:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
   140006124:	00 
   140006125:	0f 84 1a f7 ff ff    	je     140005845 <__gdtoa+0x9c5>
   14000612b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140006130:	8b 94 24 88 00 00 00 	mov    edx,DWORD PTR [rsp+0x88]
   140006137:	48 89 d9             	mov    rcx,rbx
   14000613a:	44 89 84 24 80 00 00 	mov    DWORD PTR [rsp+0x80],r8d
   140006141:	00 
   140006142:	e8 79 10 00 00       	call   1400071c0 <__pow5mult_D2A>
   140006147:	44 8b 84 24 80 00 00 	mov    r8d,DWORD PTR [rsp+0x80]
   14000614e:	00 
   14000614f:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x1
   140006156:	01 00 00 00 
   14000615a:	48 89 c3             	mov    rbx,rax
   14000615d:	e9 ee f6 ff ff       	jmp    140005850 <__gdtoa+0x9d0>
   140006162:	c7 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],0x1
   140006169:	01 00 00 00 
   14000616d:	e9 72 f1 ff ff       	jmp    1400052e4 <__gdtoa+0x464>
   140006172:	31 c9                	xor    ecx,ecx
   140006174:	e8 47 0c 00 00       	call   140006dc0 <__Bfree_D2A>
   140006179:	8b 44 24 30          	mov    eax,DWORD PTR [rsp+0x30]
   14000617d:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   140006184:	00 
   140006185:	49 89 f3             	mov    r11,rsi
   140006188:	f7 d8                	neg    eax
   14000618a:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   14000618e:	e9 dd f4 ff ff       	jmp    140005670 <__gdtoa+0x7f0>
   140006193:	89 c2                	mov    edx,eax
   140006195:	e9 b3 fa ff ff       	jmp    140005c4d <__gdtoa+0xdcd>
   14000619a:	4c 89 d8             	mov    rax,r11
   14000619d:	eb 0a                	jmp    1400061a9 <__gdtoa+0x1329>
   14000619f:	90                   	nop
   1400061a0:	48 39 f0             	cmp    rax,rsi
   1400061a3:	0f 84 37 01 00 00    	je     1400062e0 <__gdtoa+0x1460>
   1400061a9:	49 89 c3             	mov    r11,rax
   1400061ac:	48 8d 40 ff          	lea    rax,[rax-0x1]
   1400061b0:	41 0f b6 53 ff       	movzx  edx,BYTE PTR [r11-0x1]
   1400061b5:	80 fa 39             	cmp    dl,0x39
   1400061b8:	74 e6                	je     1400061a0 <__gdtoa+0x1320>
   1400061ba:	83 c2 01             	add    edx,0x1
   1400061bd:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   1400061c4:	00 
   1400061c5:	88 10                	mov    BYTE PTR [rax],dl
   1400061c7:	e9 04 fc ff ff       	jmp    140005dd0 <__gdtoa+0xf50>
   1400061cc:	44 8b 44 24 4c       	mov    r8d,DWORD PTR [rsp+0x4c]
   1400061d1:	ba 01 00 00 00       	mov    edx,0x1
   1400061d6:	c7 44 24 78 00 00 00 	mov    DWORD PTR [rsp+0x78],0x0
   1400061dd:	00 
   1400061de:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x0
   1400061e5:	00 00 00 00 
   1400061e9:	29 c2                	sub    edx,eax
   1400061eb:	89 54 24 58          	mov    DWORD PTR [rsp+0x58],edx
   1400061ef:	44 89 44 24 68       	mov    DWORD PTR [rsp+0x68],r8d
   1400061f4:	e9 90 f0 ff ff       	jmp    140005289 <__gdtoa+0x409>
   1400061f9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140006200:	8b 94 24 88 00 00 00 	mov    edx,DWORD PTR [rsp+0x88]
   140006207:	48 89 d9             	mov    rcx,rbx
   14000620a:	44 89 84 24 80 00 00 	mov    DWORD PTR [rsp+0x80],r8d
   140006211:	00 
   140006212:	e8 a9 0f 00 00       	call   1400071c0 <__pow5mult_D2A>
   140006217:	44 8b 84 24 80 00 00 	mov    r8d,DWORD PTR [rsp+0x80]
   14000621e:	00 
   14000621f:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x0
   140006226:	00 00 00 00 
   14000622a:	48 c7 44 24 50 00 00 	mov    QWORD PTR [rsp+0x50],0x0
   140006231:	00 00 
   140006233:	48 89 c3             	mov    rbx,rax
   140006236:	8b 44 24 58          	mov    eax,DWORD PTR [rsp+0x58]
   14000623a:	89 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],eax
   140006241:	e9 0a f6 ff ff       	jmp    140005850 <__gdtoa+0x9d0>
   140006246:	8b 4c 24 58          	mov    ecx,DWORD PTR [rsp+0x58]
   14000624a:	89 d0                	mov    eax,edx
   14000624c:	2b 84 24 88 00 00 00 	sub    eax,DWORD PTR [rsp+0x88]
   140006253:	89 94 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],edx
   14000625a:	01 44 24 68          	add    DWORD PTR [rsp+0x68],eax
   14000625e:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
   140006262:	8d 14 01             	lea    edx,[rcx+rax*1]
   140006265:	41 01 c0             	add    r8d,eax
   140006268:	b9 01 00 00 00       	mov    ecx,0x1
   14000626d:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140006274:	89 94 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],edx
   14000627b:	44 89 84 24 80 00 00 	mov    DWORD PTR [rsp+0x80],r8d
   140006282:	00 
   140006283:	e8 a8 0c 00 00       	call   140006f30 <__i2b_D2A>
   140006288:	44 8b 4c 24 58       	mov    r9d,DWORD PTR [rsp+0x58]
   14000628d:	44 8b 84 24 80 00 00 	mov    r8d,DWORD PTR [rsp+0x80]
   140006294:	00 
   140006295:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   14000629a:	8b 94 24 8c 00 00 00 	mov    edx,DWORD PTR [rsp+0x8c]
   1400062a1:	45 85 c9             	test   r9d,r9d
   1400062a4:	0f 85 40 03 00 00    	jne    1400065ea <__gdtoa+0x176a>
   1400062aa:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
   1400062b1:	c7 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],0x0
   1400062b8:	00 00 00 00 
   1400062bc:	89 94 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],edx
   1400062c3:	89 44 24 58          	mov    DWORD PTR [rsp+0x58],eax
   1400062c7:	e9 64 fe ff ff       	jmp    140006130 <__gdtoa+0x12b0>
   1400062cc:	8d 57 fd             	lea    edx,[rdi-0x3]
   1400062cf:	83 e2 fd             	and    edx,0xfffffffd
   1400062d2:	0f 84 82 fd ff ff    	je     14000605a <__gdtoa+0x11da>
   1400062d8:	e9 b1 f4 ff ff       	jmp    14000578e <__gdtoa+0x90e>
   1400062dd:	0f 1f 00             	nop    DWORD PTR [rax]
   1400062e0:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   1400062e4:	c6 06 31             	mov    BYTE PTR [rsi],0x31
   1400062e7:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   1400062ee:	00 
   1400062ef:	83 c0 02             	add    eax,0x2
   1400062f2:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   1400062f6:	e9 d5 fa ff ff       	jmp    140005dd0 <__gdtoa+0xf50>
   1400062fb:	48 89 d9             	mov    rcx,rbx
   1400062fe:	ba 01 00 00 00       	mov    edx,0x1
   140006303:	4c 89 5c 24 40       	mov    QWORD PTR [rsp+0x40],r11
   140006308:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   14000630d:	44 89 44 24 30       	mov    DWORD PTR [rsp+0x30],r8d
   140006312:	e8 29 10 00 00       	call   140007340 <__lshift_D2A>
   140006317:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
   14000631c:	48 89 c1             	mov    rcx,rax
   14000631f:	48 89 c3             	mov    rbx,rax
   140006322:	e8 59 11 00 00       	call   140007480 <__cmp_D2A>
   140006327:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   14000632c:	4c 8b 5c 24 40       	mov    r11,QWORD PTR [rsp+0x40]
   140006331:	85 c0                	test   eax,eax
   140006333:	0f 8f 61 fe ff ff    	jg     14000619a <__gdtoa+0x131a>
   140006339:	75 0b                	jne    140006346 <__gdtoa+0x14c6>
   14000633b:	f6 44 24 30 01       	test   BYTE PTR [rsp+0x30],0x1
   140006340:	0f 85 54 fe ff ff    	jne    14000619a <__gdtoa+0x131a>
   140006346:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   14000634d:	00 
   14000634e:	83 7b 14 01          	cmp    DWORD PTR [rbx+0x14],0x1
   140006352:	0f 8f 78 fa ff ff    	jg     140005dd0 <__gdtoa+0xf50>
   140006358:	8b 43 18             	mov    eax,DWORD PTR [rbx+0x18]
   14000635b:	e9 3e fc ff ff       	jmp    140005f9e <__gdtoa+0x111e>
   140006360:	66 49 0f 6e d9       	movq   xmm3,r9
   140006365:	f2 0f 10 0d 73 41 00 	movsd  xmm1,QWORD PTR [rip+0x4173]        # 14000a4e0 <.rdata+0x50>
   14000636c:	00 
   14000636d:	49 89 f3             	mov    r11,rsi
   140006370:	b8 01 00 00 00       	mov    eax,0x1
   140006375:	f2 0f 59 da          	mulsd  xmm3,xmm2
   140006379:	eb 0d                	jmp    140006388 <__gdtoa+0x1508>
   14000637b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140006380:	f2 0f 59 c1          	mulsd  xmm0,xmm1
   140006384:	41 8d 41 01          	lea    eax,[r9+0x1]
   140006388:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   14000638f:	f2 0f 2c c0          	cvttsd2si eax,xmm0
   140006393:	85 c0                	test   eax,eax
   140006395:	74 0c                	je     1400063a3 <__gdtoa+0x1523>
   140006397:	66 0f ef d2          	pxor   xmm2,xmm2
   14000639b:	f2 0f 2a d0          	cvtsi2sd xmm2,eax
   14000639f:	f2 0f 5c c2          	subsd  xmm0,xmm2
   1400063a3:	49 83 c3 01          	add    r11,0x1
   1400063a7:	83 c0 30             	add    eax,0x30
   1400063aa:	41 88 43 ff          	mov    BYTE PTR [r11-0x1],al
   1400063ae:	44 8b 8c 24 ac 00 00 	mov    r9d,DWORD PTR [rsp+0xac]
   1400063b5:	00 
   1400063b6:	41 39 c9             	cmp    r9d,ecx
   1400063b9:	75 c5                	jne    140006380 <__gdtoa+0x1500>
   1400063bb:	f2 0f 10 0d 4d 41 00 	movsd  xmm1,QWORD PTR [rip+0x414d]        # 14000a510 <.rdata+0x80>
   1400063c2:	00 
   1400063c3:	66 0f 28 d3          	movapd xmm2,xmm3
   1400063c7:	f2 0f 58 d1          	addsd  xmm2,xmm1
   1400063cb:	66 0f 2f c2          	comisd xmm0,xmm2
   1400063cf:	0f 87 1b f1 ff ff    	ja     1400054f0 <__gdtoa+0x670>
   1400063d5:	f2 0f 5c cb          	subsd  xmm1,xmm3
   1400063d9:	66 0f 2f c8          	comisd xmm1,xmm0
   1400063dd:	0f 87 07 03 00 00    	ja     1400066ea <__gdtoa+0x186a>
   1400063e3:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   1400063e7:	85 c0                	test   eax,eax
   1400063e9:	0f 88 9e 04 00 00    	js     14000688d <__gdtoa+0x1a0d>
   1400063ef:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   1400063f4:	8b 40 14             	mov    eax,DWORD PTR [rax+0x14]
   1400063f7:	85 c0                	test   eax,eax
   1400063f9:	0f 88 8e 04 00 00    	js     14000688d <__gdtoa+0x1a0d>
   1400063ff:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140006406:	00 
   140006407:	f2 0f 10 12          	movsd  xmm2,QWORD PTR [rdx]
   14000640b:	e9 82 f1 ff ff       	jmp    140005592 <__gdtoa+0x712>
   140006410:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
   140006417:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   14000641e:	00 
   14000641f:	41 01 d0             	add    r8d,edx
   140006422:	c7 44 24 30 00 00 00 	mov    DWORD PTR [rsp+0x30],0x0
   140006429:	00 
   14000642a:	89 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],eax
   140006431:	8b 44 24 58          	mov    eax,DWORD PTR [rsp+0x58]
   140006435:	c7 44 24 70 ff ff ff 	mov    DWORD PTR [rsp+0x70],0xffffffff
   14000643c:	ff 
   14000643d:	89 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],eax
   140006444:	01 d0                	add    eax,edx
   140006446:	89 44 24 58          	mov    DWORD PTR [rsp+0x58],eax
   14000644a:	c7 44 24 60 ff ff ff 	mov    DWORD PTR [rsp+0x60],0xffffffff
   140006451:	ff 
   140006452:	e9 87 f3 ff ff       	jmp    1400057de <__gdtoa+0x95e>
   140006457:	44 8b 5c 24 64       	mov    r11d,DWORD PTR [rsp+0x64]
   14000645c:	48 89 74 24 50       	mov    QWORD PTR [rsp+0x50],rsi
   140006461:	45 89 e8             	mov    r8d,r13d
   140006464:	4d 89 f2             	mov    r10,r14
   140006467:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   14000646c:	48 8b 74 24 68       	mov    rsi,QWORD PTR [rsp+0x68]
   140006471:	48 89 7c 24 58       	mov    QWORD PTR [rsp+0x58],rdi
   140006476:	44 89 e7             	mov    edi,r12d
   140006479:	4c 8b 6c 24 70       	mov    r13,QWORD PTR [rsp+0x70]
   14000647e:	4c 8b 74 24 78       	mov    r14,QWORD PTR [rsp+0x78]
   140006483:	4c 8b a4 24 80 00 00 	mov    r12,QWORD PTR [rsp+0x80]
   14000648a:	00 
   14000648b:	45 85 db             	test   r11d,r11d
   14000648e:	0f 84 82 02 00 00    	je     140006716 <__gdtoa+0x1896>
   140006494:	83 7b 14 01          	cmp    DWORD PTR [rbx+0x14],0x1
   140006498:	0f 8e a3 04 00 00    	jle    140006941 <__gdtoa+0x1ac1>
   14000649e:	83 7c 24 64 02       	cmp    DWORD PTR [rsp+0x64],0x2
   1400064a3:	0f 84 d4 02 00 00    	je     14000677d <__gdtoa+0x18fd>
   1400064a9:	48 89 74 24 28       	mov    QWORD PTR [rsp+0x28],rsi
   1400064ae:	48 8b 6c 24 50       	mov    rbp,QWORD PTR [rsp+0x50]
   1400064b3:	44 89 c7             	mov    edi,r8d
   1400064b6:	4d 89 cf             	mov    r15,r9
   1400064b9:	4c 89 6c 24 30       	mov    QWORD PTR [rsp+0x30],r13
   1400064be:	48 8b 74 24 58       	mov    rsi,QWORD PTR [rsp+0x58]
   1400064c3:	4d 89 d5             	mov    r13,r10
   1400064c6:	4c 89 64 24 40       	mov    QWORD PTR [rsp+0x40],r12
   1400064cb:	eb 46                	jmp    140006513 <__gdtoa+0x1693>
   1400064cd:	0f 1f 00             	nop    DWORD PTR [rax]
   1400064d0:	41 88 7d 00          	mov    BYTE PTR [r13+0x0],dil
   1400064d4:	45 31 c0             	xor    r8d,r8d
   1400064d7:	48 89 f1             	mov    rcx,rsi
   1400064da:	ba 0a 00 00 00       	mov    edx,0xa
   1400064df:	49 83 c5 01          	add    r13,0x1
   1400064e3:	e8 48 09 00 00       	call   140006e30 <__multadd_D2A>
   1400064e8:	48 39 f5             	cmp    rbp,rsi
   1400064eb:	48 89 d9             	mov    rcx,rbx
   1400064ee:	ba 0a 00 00 00       	mov    edx,0xa
   1400064f3:	48 0f 44 e8          	cmove  rbp,rax
   1400064f7:	45 31 c0             	xor    r8d,r8d
   1400064fa:	48 89 c6             	mov    rsi,rax
   1400064fd:	e8 2e 09 00 00       	call   140006e30 <__multadd_D2A>
   140006502:	4c 89 fa             	mov    rdx,r15
   140006505:	48 89 c1             	mov    rcx,rax
   140006508:	48 89 c3             	mov    rbx,rax
   14000650b:	e8 b0 e7 ff ff       	call   140004cc0 <__quorem_D2A>
   140006510:	8d 78 30             	lea    edi,[rax+0x30]
   140006513:	48 89 f2             	mov    rdx,rsi
   140006516:	4c 89 f9             	mov    rcx,r15
   140006519:	e8 62 0f 00 00       	call   140007480 <__cmp_D2A>
   14000651e:	85 c0                	test   eax,eax
   140006520:	7f ae                	jg     1400064d0 <__gdtoa+0x1650>
   140006522:	41 89 f8             	mov    r8d,edi
   140006525:	48 89 74 24 58       	mov    QWORD PTR [rsp+0x58],rsi
   14000652a:	48 89 f0             	mov    rax,rsi
   14000652d:	4d 89 ea             	mov    r10,r13
   140006530:	48 89 6c 24 50       	mov    QWORD PTR [rsp+0x50],rbp
   140006535:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
   14000653a:	48 89 ef             	mov    rdi,rbp
   14000653d:	4d 89 f9             	mov    r9,r15
   140006540:	4c 8b 6c 24 30       	mov    r13,QWORD PTR [rsp+0x30]
   140006545:	4c 8b 64 24 40       	mov    r12,QWORD PTR [rsp+0x40]
   14000654a:	41 83 f8 39          	cmp    r8d,0x39
   14000654e:	0f 84 14 04 00 00    	je     140006968 <__gdtoa+0x1ae8>
   140006554:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140006559:	41 83 c0 01          	add    r8d,0x1
   14000655d:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   140006564:	00 
   140006565:	45 88 02             	mov    BYTE PTR [r10],r8b
   140006568:	4d 8d 5a 01          	lea    r11,[r10+0x1]
   14000656c:	e9 5f f8 ff ff       	jmp    140005dd0 <__gdtoa+0xf50>
   140006571:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   140006576:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   140006579:	83 c0 01             	add    eax,0x1
   14000657c:	39 44 24 28          	cmp    DWORD PTR [rsp+0x28],eax
   140006580:	0f 8e 0d f3 ff ff    	jle    140005893 <__gdtoa+0xa13>
   140006586:	83 44 24 58 01       	add    DWORD PTR [rsp+0x58],0x1
   14000658b:	41 83 c0 01          	add    r8d,0x1
   14000658f:	c7 44 24 68 01 00 00 	mov    DWORD PTR [rsp+0x68],0x1
   140006596:	00 
   140006597:	e9 f7 f2 ff ff       	jmp    140005893 <__gdtoa+0xa13>
   14000659c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400065a0:	8b 48 08             	mov    ecx,DWORD PTR [rax+0x8]
   1400065a3:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   1400065a8:	e8 13 07 00 00       	call   140006cc0 <__Balloc_D2A>
   1400065ad:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   1400065b2:	49 89 c7             	mov    r15,rax
   1400065b5:	48 63 41 14          	movsxd rax,DWORD PTR [rcx+0x14]
   1400065b9:	48 8d 51 10          	lea    rdx,[rcx+0x10]
   1400065bd:	49 8d 4f 10          	lea    rcx,[r15+0x10]
   1400065c1:	4c 8d 04 85 08 00 00 	lea    r8,[rax*4+0x8]
   1400065c8:	00 
   1400065c9:	e8 82 16 00 00       	call   140007c50 <memcpy>
   1400065ce:	ba 01 00 00 00       	mov    edx,0x1
   1400065d3:	4c 89 f9             	mov    rcx,r15
   1400065d6:	e8 65 0d 00 00       	call   140007340 <__lshift_D2A>
   1400065db:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   1400065e0:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
   1400065e5:	e9 0d f6 ff ff       	jmp    140005bf7 <__gdtoa+0xd77>
   1400065ea:	8b 4c 24 58          	mov    ecx,DWORD PTR [rsp+0x58]
   1400065ee:	44 39 c1             	cmp    ecx,r8d
   1400065f1:	89 c8                	mov    eax,ecx
   1400065f3:	41 0f 4f c0          	cmovg  eax,r8d
   1400065f7:	29 c1                	sub    ecx,eax
   1400065f9:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140006600:	41 29 c0             	sub    r8d,eax
   140006603:	89 8c 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],ecx
   14000660a:	8b 8c 24 88 00 00 00 	mov    ecx,DWORD PTR [rsp+0x88]
   140006611:	89 94 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],edx
   140006618:	29 c1                	sub    ecx,eax
   14000661a:	89 4c 24 58          	mov    DWORD PTR [rsp+0x58],ecx
   14000661e:	e9 0d fb ff ff       	jmp    140006130 <__gdtoa+0x12b0>
   140006623:	c6 06 31             	mov    BYTE PTR [rsi],0x31
   140006626:	4c 8d 5e 01          	lea    r11,[rsi+0x1]
   14000662a:	31 c9                	xor    ecx,ecx
   14000662c:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   140006631:	e8 8a 07 00 00       	call   140006dc0 <__Bfree_D2A>
   140006636:	c7 44 24 38 02 00 00 	mov    DWORD PTR [rsp+0x38],0x2
   14000663d:	00 
   14000663e:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   140006643:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   14000664a:	00 
   14000664b:	e9 ed f0 ff ff       	jmp    14000573d <__gdtoa+0x8bd>
   140006650:	45 89 e8             	mov    r8d,r13d
   140006653:	48 89 74 24 50       	mov    QWORD PTR [rsp+0x50],rsi
   140006658:	4d 89 f2             	mov    r10,r14
   14000665b:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140006660:	48 8b 74 24 68       	mov    rsi,QWORD PTR [rsp+0x68]
   140006665:	4c 8b 6c 24 70       	mov    r13,QWORD PTR [rsp+0x70]
   14000666a:	48 89 7c 24 58       	mov    QWORD PTR [rsp+0x58],rdi
   14000666f:	4c 8b 74 24 78       	mov    r14,QWORD PTR [rsp+0x78]
   140006674:	4c 8b a4 24 80 00 00 	mov    r12,QWORD PTR [rsp+0x80]
   14000667b:	00 
   14000667c:	41 83 f8 39          	cmp    r8d,0x39
   140006680:	0f 84 61 02 00 00    	je     1400068e7 <__gdtoa+0x1a67>
   140006686:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   14000668b:	41 83 c0 01          	add    r8d,0x1
   14000668f:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   140006694:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   14000669b:	00 
   14000669c:	45 88 02             	mov    BYTE PTR [r10],r8b
   14000669f:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   1400066a4:	e9 27 f7 ff ff       	jmp    140005dd0 <__gdtoa+0xf50>
   1400066a9:	48 89 f8             	mov    rax,rdi
   1400066ac:	45 89 e8             	mov    r8d,r13d
   1400066af:	48 89 f7             	mov    rdi,rsi
   1400066b2:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   1400066b7:	48 8b 74 24 68       	mov    rsi,QWORD PTR [rsp+0x68]
   1400066bc:	4c 8b 6c 24 70       	mov    r13,QWORD PTR [rsp+0x70]
   1400066c1:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   1400066c6:	4c 8b 74 24 78       	mov    r14,QWORD PTR [rsp+0x78]
   1400066cb:	4c 8b a4 24 80 00 00 	mov    r12,QWORD PTR [rsp+0x80]
   1400066d2:	00 
   1400066d3:	e9 9c f8 ff ff       	jmp    140005f74 <__gdtoa+0x10f4>
   1400066d8:	83 44 24 64 01       	add    DWORD PTR [rsp+0x64],0x1
   1400066dd:	b8 30 00 00 00       	mov    eax,0x30
   1400066e2:	c6 06 30             	mov    BYTE PTR [rsi],0x30
   1400066e5:	e9 0e ee ff ff       	jmp    1400054f8 <__gdtoa+0x678>
   1400066ea:	66 0f ef c9          	pxor   xmm1,xmm1
   1400066ee:	31 c0                	xor    eax,eax
   1400066f0:	ba 01 00 00 00       	mov    edx,0x1
   1400066f5:	66 0f 2e c1          	ucomisd xmm0,xmm1
   1400066f9:	0f 9a c0             	setp   al
   1400066fc:	0f 45 c2             	cmovne eax,edx
   1400066ff:	c1 e0 04             	shl    eax,0x4
   140006702:	89 44 24 40          	mov    DWORD PTR [rsp+0x40],eax
   140006706:	8b 44 24 64          	mov    eax,DWORD PTR [rsp+0x64]
   14000670a:	83 c0 01             	add    eax,0x1
   14000670d:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140006711:	e9 4a ef ff ff       	jmp    140005660 <__gdtoa+0x7e0>
   140006716:	85 d2                	test   edx,edx
   140006718:	7e 59                	jle    140006773 <__gdtoa+0x18f3>
   14000671a:	48 89 d9             	mov    rcx,rbx
   14000671d:	ba 01 00 00 00       	mov    edx,0x1
   140006722:	4c 89 54 24 40       	mov    QWORD PTR [rsp+0x40],r10
   140006727:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   14000672c:	44 89 44 24 30       	mov    DWORD PTR [rsp+0x30],r8d
   140006731:	e8 0a 0c 00 00       	call   140007340 <__lshift_D2A>
   140006736:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
   14000673b:	48 89 c1             	mov    rcx,rax
   14000673e:	48 89 c3             	mov    rbx,rax
   140006741:	e8 3a 0d 00 00       	call   140007480 <__cmp_D2A>
   140006746:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   14000674b:	44 8b 44 24 30       	mov    r8d,DWORD PTR [rsp+0x30]
   140006750:	85 c0                	test   eax,eax
   140006752:	4c 8b 54 24 40       	mov    r10,QWORD PTR [rsp+0x40]
   140006757:	0f 8e 67 02 00 00    	jle    1400069c4 <__gdtoa+0x1b44>
   14000675d:	41 83 f8 39          	cmp    r8d,0x39
   140006761:	0f 84 01 02 00 00    	je     140006968 <__gdtoa+0x1ae8>
   140006767:	44 8d 47 31          	lea    r8d,[rdi+0x31]
   14000676b:	c7 44 24 64 20 00 00 	mov    DWORD PTR [rsp+0x64],0x20
   140006772:	00 
   140006773:	83 7b 14 01          	cmp    DWORD PTR [rbx+0x14],0x1
   140006777:	0f 8e 24 02 00 00    	jle    1400069a1 <__gdtoa+0x1b21>
   14000677d:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   140006782:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   140006787:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   14000678e:	00 
   14000678f:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140006794:	e9 cc fd ff ff       	jmp    140006565 <__gdtoa+0x16e5>
   140006799:	f2 0f 58 c0          	addsd  xmm0,xmm0
   14000679d:	66 0f 2f c2          	comisd xmm0,xmm2
   1400067a1:	77 18                	ja     1400067bb <__gdtoa+0x193b>
   1400067a3:	66 0f 2e c2          	ucomisd xmm0,xmm2
   1400067a7:	0f 8a aa ee ff ff    	jp     140005657 <__gdtoa+0x7d7>
   1400067ad:	0f 85 a4 ee ff ff    	jne    140005657 <__gdtoa+0x7d7>
   1400067b3:	a8 01                	test   al,0x1
   1400067b5:	0f 84 9c ee ff ff    	je     140005657 <__gdtoa+0x7d7>
   1400067bb:	8b 7c 24 4c          	mov    edi,DWORD PTR [rsp+0x4c]
   1400067bf:	41 0f b6 43 ff       	movzx  eax,BYTE PTR [r11-0x1]
   1400067c4:	89 7c 24 64          	mov    DWORD PTR [rsp+0x64],edi
   1400067c8:	e9 23 ed ff ff       	jmp    1400054f0 <__gdtoa+0x670>
   1400067cd:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   1400067d2:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   1400067d5:	83 c0 01             	add    eax,0x1
   1400067d8:	39 44 24 28          	cmp    DWORD PTR [rsp+0x28],eax
   1400067dc:	0f 8e f6 f7 ff ff    	jle    140005fd8 <__gdtoa+0x1158>
   1400067e2:	83 44 24 58 01       	add    DWORD PTR [rsp+0x58],0x1
   1400067e7:	41 83 c0 01          	add    r8d,0x1
   1400067eb:	c7 44 24 68 01 00 00 	mov    DWORD PTR [rsp+0x68],0x1
   1400067f2:	00 
   1400067f3:	e9 e8 f7 ff ff       	jmp    140005fe0 <__gdtoa+0x1160>
   1400067f8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400067ff:	00 
   140006800:	8b 44 24 28          	mov    eax,DWORD PTR [rsp+0x28]
   140006804:	89 44 24 4c          	mov    DWORD PTR [rsp+0x4c],eax
   140006808:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
   14000680c:	89 44 24 60          	mov    DWORD PTR [rsp+0x60],eax
   140006810:	e9 0c f1 ff ff       	jmp    140005921 <__gdtoa+0xaa1>
   140006815:	8b 4c 24 70          	mov    ecx,DWORD PTR [rsp+0x70]
   140006819:	85 c9                	test   ecx,ecx
   14000681b:	0f 8e e9 f1 ff ff    	jle    140005a0a <__gdtoa+0xb8a>
   140006821:	f2 0f 59 05 b7 3c 00 	mulsd  xmm0,QWORD PTR [rip+0x3cb7]        # 14000a4e0 <.rdata+0x50>
   140006828:	00 
   140006829:	f2 0f 10 0d b7 3c 00 	movsd  xmm1,QWORD PTR [rip+0x3cb7]        # 14000a4e8 <.rdata+0x58>
   140006830:	00 
   140006831:	c7 44 24 64 ff ff ff 	mov    DWORD PTR [rsp+0x64],0xffffffff
   140006838:	ff 
   140006839:	f2 0f 59 c8          	mulsd  xmm1,xmm0
   14000683d:	f2 0f 58 0d 93 3c 00 	addsd  xmm1,QWORD PTR [rip+0x3c93]        # 14000a4d8 <.rdata+0x48>
   140006844:	00 
   140006845:	66 48 0f 7e c8       	movq   rax,xmm1
   14000684a:	66 0f 7e ca          	movd   edx,xmm1
   14000684e:	48 c1 e8 20          	shr    rax,0x20
   140006852:	2d 00 00 40 03       	sub    eax,0x3400000
   140006857:	48 c1 e0 20          	shl    rax,0x20
   14000685b:	48 09 c2             	or     rdx,rax
   14000685e:	49 89 d1             	mov    r9,rdx
   140006861:	e9 a4 eb ff ff       	jmp    14000540a <__gdtoa+0x58a>
   140006866:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   14000686a:	85 c0                	test   eax,eax
   14000686c:	0f 88 c0 f7 ff ff    	js     140006032 <__gdtoa+0x11b2>
   140006872:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   140006877:	8b 40 14             	mov    eax,DWORD PTR [rax+0x14]
   14000687a:	85 c0                	test   eax,eax
   14000687c:	0f 88 b0 f7 ff ff    	js     140006032 <__gdtoa+0x11b2>
   140006882:	31 ed                	xor    ebp,ebp
   140006884:	89 6c 24 64          	mov    DWORD PTR [rsp+0x64],ebp
   140006888:	e9 b4 f1 ff ff       	jmp    140005a41 <__gdtoa+0xbc1>
   14000688d:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140006894:	00 
   140006895:	e9 27 f2 ff ff       	jmp    140005ac1 <__gdtoa+0xc41>
   14000689a:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   14000689f:	45 31 c0             	xor    r8d,r8d
   1400068a2:	ba 0a 00 00 00       	mov    edx,0xa
   1400068a7:	44 88 5c 24 60       	mov    BYTE PTR [rsp+0x60],r11b
   1400068ac:	e8 7f 05 00 00       	call   140006e30 <__multadd_D2A>
   1400068b1:	80 7c 24 60 00       	cmp    BYTE PTR [rsp+0x60],0x0
   1400068b6:	4c 8b 4c 24 38       	mov    r9,QWORD PTR [rsp+0x38]
   1400068bb:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   1400068c0:	0f 85 3a ff ff ff    	jne    140006800 <__gdtoa+0x1980>
   1400068c6:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   1400068ca:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   1400068ce:	8b 44 24 28          	mov    eax,DWORD PTR [rsp+0x28]
   1400068d2:	89 44 24 4c          	mov    DWORD PTR [rsp+0x4c],eax
   1400068d6:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
   1400068da:	89 44 24 60          	mov    DWORD PTR [rsp+0x60],eax
   1400068de:	e9 d7 f2 ff ff       	jmp    140005bba <__gdtoa+0xd3a>
   1400068e3:	4d 8d 7a 01          	lea    r15,[r10+0x1]
   1400068e7:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   1400068ec:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   1400068f1:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   1400068f6:	41 c6 02 39          	mov    BYTE PTR [r10],0x39
   1400068fa:	4c 89 f8             	mov    rax,r15
   1400068fd:	e9 a7 f8 ff ff       	jmp    1400061a9 <__gdtoa+0x1329>
   140006902:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
   140006906:	8b 8c 24 88 00 00 00 	mov    ecx,DWORD PTR [rsp+0x88]
   14000690d:	8d 50 ff             	lea    edx,[rax-0x1]
   140006910:	39 d1                	cmp    ecx,edx
   140006912:	0f 8c 2e f9 ff ff    	jl     140006246 <__gdtoa+0x13c6>
   140006918:	29 d1                	sub    ecx,edx
   14000691a:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140006921:	41 01 c0             	add    r8d,eax
   140006924:	89 8c 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],ecx
   14000692b:	8b 4c 24 58          	mov    ecx,DWORD PTR [rsp+0x58]
   14000692f:	01 c8                	add    eax,ecx
   140006931:	89 8c 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],ecx
   140006938:	89 44 24 58          	mov    DWORD PTR [rsp+0x58],eax
   14000693c:	e9 9d ee ff ff       	jmp    1400057de <__gdtoa+0x95e>
   140006941:	8b 4b 18             	mov    ecx,DWORD PTR [rbx+0x18]
   140006944:	85 c9                	test   ecx,ecx
   140006946:	0f 85 52 fb ff ff    	jne    14000649e <__gdtoa+0x161e>
   14000694c:	85 d2                	test   edx,edx
   14000694e:	0f 8f c6 fd ff ff    	jg     14000671a <__gdtoa+0x189a>
   140006954:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   140006959:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   14000695e:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140006963:	e9 fd fb ff ff       	jmp    140006565 <__gdtoa+0x16e5>
   140006968:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   14000696d:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   140006972:	4d 8d 7a 01          	lea    r15,[r10+0x1]
   140006976:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   14000697b:	e9 76 ff ff ff       	jmp    1400068f6 <__gdtoa+0x1a76>
   140006980:	8b 54 24 58          	mov    edx,DWORD PTR [rsp+0x58]
   140006984:	89 8c 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],ecx
   14000698b:	41 01 c8             	add    r8d,ecx
   14000698e:	8d 04 0a             	lea    eax,[rdx+rcx*1]
   140006991:	89 94 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],edx
   140006998:	89 44 24 58          	mov    DWORD PTR [rsp+0x58],eax
   14000699c:	e9 3d ee ff ff       	jmp    1400057de <__gdtoa+0x95e>
   1400069a1:	8b 53 18             	mov    edx,DWORD PTR [rbx+0x18]
   1400069a4:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   1400069a9:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   1400069ae:	85 d2                	test   edx,edx
   1400069b0:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   1400069b5:	74 22                	je     1400069d9 <__gdtoa+0x1b59>
   1400069b7:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   1400069be:	00 
   1400069bf:	e9 a1 fb ff ff       	jmp    140006565 <__gdtoa+0x16e5>
   1400069c4:	0f 85 a1 fd ff ff    	jne    14000676b <__gdtoa+0x18eb>
   1400069ca:	41 f6 c0 01          	test   r8b,0x1
   1400069ce:	0f 85 89 fd ff ff    	jne    14000675d <__gdtoa+0x18dd>
   1400069d4:	e9 92 fd ff ff       	jmp    14000676b <__gdtoa+0x18eb>
   1400069d9:	8b 44 24 64          	mov    eax,DWORD PTR [rsp+0x64]
   1400069dd:	89 44 24 40          	mov    DWORD PTR [rsp+0x40],eax
   1400069e1:	e9 7f fb ff ff       	jmp    140006565 <__gdtoa+0x16e5>
   1400069e6:	66 0f ef c9          	pxor   xmm1,xmm1
   1400069ea:	31 c0                	xor    eax,eax
   1400069ec:	ba 01 00 00 00       	mov    edx,0x1
   1400069f1:	66 0f 2e c1          	ucomisd xmm0,xmm1
   1400069f5:	0f 9a c0             	setp   al
   1400069f8:	0f 45 c2             	cmovne eax,edx
   1400069fb:	c1 e0 04             	shl    eax,0x4
   1400069fe:	89 44 24 40          	mov    DWORD PTR [rsp+0x40],eax
   140006a02:	8b 44 24 64          	mov    eax,DWORD PTR [rsp+0x64]
   140006a06:	83 c0 01             	add    eax,0x1
   140006a09:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140006a0d:	e9 2b ed ff ff       	jmp    14000573d <__gdtoa+0x8bd>
   140006a12:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   140006a19:	00 
   140006a1a:	83 7b 14 01          	cmp    DWORD PTR [rbx+0x14],0x1
   140006a1e:	0f 8f 8d f3 ff ff    	jg     140005db1 <__gdtoa+0xf31>
   140006a24:	31 c0                	xor    eax,eax
   140006a26:	83 7b 18 00          	cmp    DWORD PTR [rbx+0x18],0x0
   140006a2a:	0f 95 c0             	setne  al
   140006a2d:	c1 e0 04             	shl    eax,0x4
   140006a30:	89 44 24 40          	mov    DWORD PTR [rsp+0x40],eax
   140006a34:	e9 78 f3 ff ff       	jmp    140005db1 <__gdtoa+0xf31>
   140006a39:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140006a3d:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   140006a44:	00 
   140006a45:	83 c0 02             	add    eax,0x2
   140006a48:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140006a4c:	e9 ec ec ff ff       	jmp    14000573d <__gdtoa+0x8bd>
   140006a51:	90                   	nop
   140006a52:	90                   	nop
   140006a53:	90                   	nop
   140006a54:	90                   	nop
   140006a55:	90                   	nop
   140006a56:	90                   	nop
   140006a57:	90                   	nop
   140006a58:	90                   	nop
   140006a59:	90                   	nop
   140006a5a:	90                   	nop
   140006a5b:	90                   	nop
   140006a5c:	90                   	nop
   140006a5d:	90                   	nop
   140006a5e:	90                   	nop
   140006a5f:	90                   	nop
   140006a60:	90                   	nop
   140006a61:	90                   	nop
   140006a62:	90                   	nop
   140006a63:	90                   	nop
   140006a64:	90                   	nop
   140006a65:	90                   	nop
   140006a66:	90                   	nop
   140006a67:	90                   	nop
   140006a68:	90                   	nop
   140006a69:	90                   	nop
   140006a6a:	90                   	nop
   140006a6b:	90                   	nop
   140006a6c:	90                   	nop
   140006a6d:	90                   	nop
   140006a6e:	90                   	nop
   140006a6f:	90                   	nop
   140006a70:	90                   	nop
   140006a71:	90                   	nop
   140006a72:	90                   	nop
   140006a73:	90                   	nop
   140006a74:	90                   	nop
   140006a75:	90                   	nop
   140006a76:	90                   	nop
   140006a77:	90                   	nop
   140006a78:	90                   	nop
   140006a79:	90                   	nop
   140006a7a:	90                   	nop
   140006a7b:	90                   	nop
   140006a7c:	90                   	nop
   140006a7d:	90                   	nop
   140006a7e:	90                   	nop
   140006a7f:	90                   	nop

0000000140006a80 <__rshift_D2A>:
   140006a80:	41 54                	push   r12
   140006a82:	55                   	push   rbp
   140006a83:	57                   	push   rdi
   140006a84:	56                   	push   rsi
   140006a85:	53                   	push   rbx
   140006a86:	4c 63 59 14          	movsxd r11,DWORD PTR [rcx+0x14]
   140006a8a:	89 d3                	mov    ebx,edx
   140006a8c:	49 89 c9             	mov    r9,rcx
   140006a8f:	c1 fb 05             	sar    ebx,0x5
   140006a92:	41 39 db             	cmp    r11d,ebx
   140006a95:	7f 19                	jg     140006ab0 <__rshift_D2A+0x30>
   140006a97:	41 c7 41 14 00 00 00 	mov    DWORD PTR [r9+0x14],0x0
   140006a9e:	00 
   140006a9f:	41 c7 41 18 00 00 00 	mov    DWORD PTR [r9+0x18],0x0
   140006aa6:	00 
   140006aa7:	5b                   	pop    rbx
   140006aa8:	5e                   	pop    rsi
   140006aa9:	5f                   	pop    rdi
   140006aaa:	5d                   	pop    rbp
   140006aab:	41 5c                	pop    r12
   140006aad:	c3                   	ret
   140006aae:	66 90                	xchg   ax,ax
   140006ab0:	48 8d 69 18          	lea    rbp,[rcx+0x18]
   140006ab4:	48 63 db             	movsxd rbx,ebx
   140006ab7:	89 d7                	mov    edi,edx
   140006ab9:	4e 8d 54 9d 00       	lea    r10,[rbp+r11*4+0x0]
   140006abe:	48 8d 74 9d 00       	lea    rsi,[rbp+rbx*4+0x0]
   140006ac3:	83 e7 1f             	and    edi,0x1f
   140006ac6:	74 78                	je     140006b40 <__rshift_D2A+0xc0>
   140006ac8:	44 8b 06             	mov    r8d,DWORD PTR [rsi]
   140006acb:	89 f9                	mov    ecx,edi
   140006acd:	48 8d 56 04          	lea    rdx,[rsi+0x4]
   140006ad1:	41 d3 e8             	shr    r8d,cl
   140006ad4:	4c 39 d2             	cmp    rdx,r10
   140006ad7:	0f 83 a3 00 00 00    	jae    140006b80 <__rshift_D2A+0x100>
   140006add:	41 bc 20 00 00 00    	mov    r12d,0x20
   140006ae3:	48 89 ee             	mov    rsi,rbp
   140006ae6:	41 29 fc             	sub    r12d,edi
   140006ae9:	90                   	nop
   140006aea:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140006af1:	00 00 00 00 
   140006af5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140006afc:	00 00 00 00 
   140006b00:	8b 02                	mov    eax,DWORD PTR [rdx]
   140006b02:	44 89 e1             	mov    ecx,r12d
   140006b05:	48 83 c6 04          	add    rsi,0x4
   140006b09:	48 83 c2 04          	add    rdx,0x4
   140006b0d:	d3 e0                	shl    eax,cl
   140006b0f:	89 f9                	mov    ecx,edi
   140006b11:	44 09 c0             	or     eax,r8d
   140006b14:	89 46 fc             	mov    DWORD PTR [rsi-0x4],eax
   140006b17:	44 8b 42 fc          	mov    r8d,DWORD PTR [rdx-0x4]
   140006b1b:	41 d3 e8             	shr    r8d,cl
   140006b1e:	4c 39 d2             	cmp    rdx,r10
   140006b21:	72 dd                	jb     140006b00 <__rshift_D2A+0x80>
   140006b23:	49 29 db             	sub    r11,rbx
   140006b26:	4a 8d 44 9d fc       	lea    rax,[rbp+r11*4-0x4]
   140006b2b:	44 89 00             	mov    DWORD PTR [rax],r8d
   140006b2e:	45 85 c0             	test   r8d,r8d
   140006b31:	74 2b                	je     140006b5e <__rshift_D2A+0xde>
   140006b33:	48 83 c0 04          	add    rax,0x4
   140006b37:	eb 25                	jmp    140006b5e <__rshift_D2A+0xde>
   140006b39:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140006b40:	48 89 ef             	mov    rdi,rbp
   140006b43:	4c 39 d6             	cmp    rsi,r10
   140006b46:	0f 83 4b ff ff ff    	jae    140006a97 <__rshift_D2A+0x17>
   140006b4c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140006b50:	a5                   	movs   DWORD PTR [rdi],DWORD PTR [rsi]
   140006b51:	4c 39 d6             	cmp    rsi,r10
   140006b54:	72 fa                	jb     140006b50 <__rshift_D2A+0xd0>
   140006b56:	49 29 db             	sub    r11,rbx
   140006b59:	4a 8d 44 9d 00       	lea    rax,[rbp+r11*4+0x0]
   140006b5e:	48 29 e8             	sub    rax,rbp
   140006b61:	48 c1 f8 02          	sar    rax,0x2
   140006b65:	41 89 41 14          	mov    DWORD PTR [r9+0x14],eax
   140006b69:	85 c0                	test   eax,eax
   140006b6b:	0f 84 2e ff ff ff    	je     140006a9f <__rshift_D2A+0x1f>
   140006b71:	5b                   	pop    rbx
   140006b72:	5e                   	pop    rsi
   140006b73:	5f                   	pop    rdi
   140006b74:	5d                   	pop    rbp
   140006b75:	41 5c                	pop    r12
   140006b77:	c3                   	ret
   140006b78:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140006b7f:	00 
   140006b80:	45 89 41 18          	mov    DWORD PTR [r9+0x18],r8d
   140006b84:	45 85 c0             	test   r8d,r8d
   140006b87:	0f 84 0a ff ff ff    	je     140006a97 <__rshift_D2A+0x17>
   140006b8d:	48 89 e8             	mov    rax,rbp
   140006b90:	eb a1                	jmp    140006b33 <__rshift_D2A+0xb3>
   140006b92:	0f 1f 00             	nop    DWORD PTR [rax]
   140006b95:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140006b9c:	00 00 00 00 

0000000140006ba0 <__trailz_D2A>:
   140006ba0:	48 63 51 14          	movsxd rdx,DWORD PTR [rcx+0x14]
   140006ba4:	48 8d 41 18          	lea    rax,[rcx+0x18]
   140006ba8:	48 8d 0c 90          	lea    rcx,[rax+rdx*4]
   140006bac:	31 d2                	xor    edx,edx
   140006bae:	48 39 c8             	cmp    rax,rcx
   140006bb1:	72 19                	jb     140006bcc <__trailz_D2A+0x2c>
   140006bb3:	eb 2a                	jmp    140006bdf <__trailz_D2A+0x3f>
   140006bb5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140006bbc:	00 00 00 00 
   140006bc0:	48 83 c0 04          	add    rax,0x4
   140006bc4:	83 c2 20             	add    edx,0x20
   140006bc7:	48 39 c8             	cmp    rax,rcx
   140006bca:	73 13                	jae    140006bdf <__trailz_D2A+0x3f>
   140006bcc:	44 8b 00             	mov    r8d,DWORD PTR [rax]
   140006bcf:	45 85 c0             	test   r8d,r8d
   140006bd2:	74 ec                	je     140006bc0 <__trailz_D2A+0x20>
   140006bd4:	48 39 c8             	cmp    rax,rcx
   140006bd7:	73 06                	jae    140006bdf <__trailz_D2A+0x3f>
   140006bd9:	f3 0f bc 00          	tzcnt  eax,DWORD PTR [rax]
   140006bdd:	01 c2                	add    edx,eax
   140006bdf:	89 d0                	mov    eax,edx
   140006be1:	c3                   	ret
   140006be2:	90                   	nop
   140006be3:	90                   	nop
   140006be4:	90                   	nop
   140006be5:	90                   	nop
   140006be6:	90                   	nop
   140006be7:	90                   	nop
   140006be8:	90                   	nop
   140006be9:	90                   	nop
   140006bea:	90                   	nop
   140006beb:	90                   	nop
   140006bec:	90                   	nop
   140006bed:	90                   	nop
   140006bee:	90                   	nop
   140006bef:	90                   	nop
   140006bf0:	90                   	nop
   140006bf1:	90                   	nop
   140006bf2:	90                   	nop
   140006bf3:	90                   	nop
   140006bf4:	90                   	nop
   140006bf5:	90                   	nop
   140006bf6:	90                   	nop
   140006bf7:	90                   	nop
   140006bf8:	90                   	nop
   140006bf9:	90                   	nop
   140006bfa:	90                   	nop
   140006bfb:	90                   	nop
   140006bfc:	90                   	nop
   140006bfd:	90                   	nop
   140006bfe:	90                   	nop
   140006bff:	90                   	nop

0000000140006c00 <dtoa_lock>:
   140006c00:	56                   	push   rsi
   140006c01:	53                   	push   rbx
   140006c02:	48 83 ec 28          	sub    rsp,0x28
   140006c06:	8b 05 44 6e 00 00    	mov    eax,DWORD PTR [rip+0x6e44]        # 14000da50 <dtoa_CS_init>
   140006c0c:	89 ce                	mov    esi,ecx
   140006c0e:	83 f8 02             	cmp    eax,0x2
   140006c11:	74 3d                	je     140006c50 <dtoa_lock+0x50>
   140006c13:	85 c0                	test   eax,eax
   140006c15:	74 59                	je     140006c70 <dtoa_lock+0x70>
   140006c17:	83 f8 01             	cmp    eax,0x1
   140006c1a:	75 2b                	jne    140006c47 <dtoa_lock+0x47>
   140006c1c:	48 8b 1d 35 77 00 00 	mov    rbx,QWORD PTR [rip+0x7735]        # 14000e358 <__imp_Sleep>
   140006c23:	66 90                	xchg   ax,ax
   140006c25:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140006c2c:	00 00 00 00 
   140006c30:	b9 01 00 00 00       	mov    ecx,0x1
   140006c35:	ff d3                	call   rbx
   140006c37:	8b 05 13 6e 00 00    	mov    eax,DWORD PTR [rip+0x6e13]        # 14000da50 <dtoa_CS_init>
   140006c3d:	83 f8 01             	cmp    eax,0x1
   140006c40:	74 ee                	je     140006c30 <dtoa_lock+0x30>
   140006c42:	83 f8 02             	cmp    eax,0x2
   140006c45:	74 09                	je     140006c50 <dtoa_lock+0x50>
   140006c47:	48 83 c4 28          	add    rsp,0x28
   140006c4b:	5b                   	pop    rbx
   140006c4c:	5e                   	pop    rsi
   140006c4d:	c3                   	ret
   140006c4e:	66 90                	xchg   ax,ax
   140006c50:	48 89 f1             	mov    rcx,rsi
   140006c53:	48 8d 05 06 6e 00 00 	lea    rax,[rip+0x6e06]        # 14000da60 <dtoa_CritSec>
   140006c5a:	48 f7 d9             	neg    rcx
   140006c5d:	83 e1 28             	and    ecx,0x28
   140006c60:	48 01 c1             	add    rcx,rax
   140006c63:	48 83 c4 28          	add    rsp,0x28
   140006c67:	5b                   	pop    rbx
   140006c68:	5e                   	pop    rsi
   140006c69:	48 ff 25 c0 76 00 00 	rex.W jmp QWORD PTR [rip+0x76c0]        # 14000e330 <__imp_EnterCriticalSection>
   140006c70:	ba 01 00 00 00       	mov    edx,0x1
   140006c75:	f0 0f b1 15 d3 6d 00 	lock cmpxchg DWORD PTR [rip+0x6dd3],edx        # 14000da50 <dtoa_CS_init>
   140006c7c:	00 
   140006c7d:	85 c0                	test   eax,eax
   140006c7f:	75 24                	jne    140006ca5 <dtoa_lock+0xa5>
   140006c81:	48 8b 1d b8 76 00 00 	mov    rbx,QWORD PTR [rip+0x76b8]        # 14000e340 <__imp_InitializeCriticalSection>
   140006c88:	48 8d 0d d1 6d 00 00 	lea    rcx,[rip+0x6dd1]        # 14000da60 <dtoa_CritSec>
   140006c8f:	ff d3                	call   rbx
   140006c91:	48 8d 0d f0 6d 00 00 	lea    rcx,[rip+0x6df0]        # 14000da88 <dtoa_CritSec+0x28>
   140006c98:	ff d3                	call   rbx
   140006c9a:	b8 02 00 00 00       	mov    eax,0x2
   140006c9f:	87 05 ab 6d 00 00    	xchg   DWORD PTR [rip+0x6dab],eax        # 14000da50 <dtoa_CS_init>
   140006ca5:	8b 05 a5 6d 00 00    	mov    eax,DWORD PTR [rip+0x6da5]        # 14000da50 <dtoa_CS_init>
   140006cab:	83 f8 01             	cmp    eax,0x1
   140006cae:	0f 84 68 ff ff ff    	je     140006c1c <dtoa_lock+0x1c>
   140006cb4:	eb 8c                	jmp    140006c42 <dtoa_lock+0x42>
   140006cb6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140006cbd:	00 00 00 

0000000140006cc0 <__Balloc_D2A>:
   140006cc0:	56                   	push   rsi
   140006cc1:	53                   	push   rbx
   140006cc2:	48 83 ec 38          	sub    rsp,0x38
   140006cc6:	89 cb                	mov    ebx,ecx
   140006cc8:	31 c9                	xor    ecx,ecx
   140006cca:	e8 31 ff ff ff       	call   140006c00 <dtoa_lock>
   140006ccf:	83 fb 09             	cmp    ebx,0x9
   140006cd2:	7f 3c                	jg     140006d10 <__Balloc_D2A+0x50>
   140006cd4:	48 8d 15 25 6d 00 00 	lea    rdx,[rip+0x6d25]        # 14000da00 <freelist>
   140006cdb:	48 63 cb             	movsxd rcx,ebx
   140006cde:	48 8b 04 ca          	mov    rax,QWORD PTR [rdx+rcx*8]
   140006ce2:	48 85 c0             	test   rax,rax
   140006ce5:	74 79                	je     140006d60 <__Balloc_D2A+0xa0>
   140006ce7:	4c 8b 00             	mov    r8,QWORD PTR [rax]
   140006cea:	83 3d 5f 6d 00 00 02 	cmp    DWORD PTR [rip+0x6d5f],0x2        # 14000da50 <dtoa_CS_init>
   140006cf1:	4c 89 04 ca          	mov    QWORD PTR [rdx+rcx*8],r8
   140006cf5:	75 55                	jne    140006d4c <__Balloc_D2A+0x8c>
   140006cf7:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   140006cfc:	48 8d 0d 5d 6d 00 00 	lea    rcx,[rip+0x6d5d]        # 14000da60 <dtoa_CritSec>
   140006d03:	ff 15 3f 76 00 00    	call   QWORD PTR [rip+0x763f]        # 14000e348 <__imp_LeaveCriticalSection>
   140006d09:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   140006d0e:	eb 3c                	jmp    140006d4c <__Balloc_D2A+0x8c>
   140006d10:	89 d9                	mov    ecx,ebx
   140006d12:	be 01 00 00 00       	mov    esi,0x1
   140006d17:	d3 e6                	shl    esi,cl
   140006d19:	8d 46 ff             	lea    eax,[rsi-0x1]
   140006d1c:	48 98                	cdqe
   140006d1e:	48 8d 0c 85 27 00 00 	lea    rcx,[rax*4+0x27]
   140006d25:	00 
   140006d26:	48 b8 f8 ff ff ff 07 	movabs rax,0x7fffffff8
   140006d2d:	00 00 00 
   140006d30:	48 21 c1             	and    rcx,rax
   140006d33:	e8 68 0f 00 00       	call   140007ca0 <malloc>
   140006d38:	48 85 c0             	test   rax,rax
   140006d3b:	74 17                	je     140006d54 <__Balloc_D2A+0x94>
   140006d3d:	83 3d 0c 6d 00 00 02 	cmp    DWORD PTR [rip+0x6d0c],0x2        # 14000da50 <dtoa_CS_init>
   140006d44:	89 58 08             	mov    DWORD PTR [rax+0x8],ebx
   140006d47:	89 70 0c             	mov    DWORD PTR [rax+0xc],esi
   140006d4a:	74 ab                	je     140006cf7 <__Balloc_D2A+0x37>
   140006d4c:	48 c7 40 10 00 00 00 	mov    QWORD PTR [rax+0x10],0x0
   140006d53:	00 
   140006d54:	48 83 c4 38          	add    rsp,0x38
   140006d58:	5b                   	pop    rbx
   140006d59:	5e                   	pop    rsi
   140006d5a:	c3                   	ret
   140006d5b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140006d60:	89 d9                	mov    ecx,ebx
   140006d62:	be 01 00 00 00       	mov    esi,0x1
   140006d67:	4c 8d 05 92 63 00 00 	lea    r8,[rip+0x6392]        # 14000d100 <private_mem>
   140006d6e:	d3 e6                	shl    esi,cl
   140006d70:	8d 46 ff             	lea    eax,[rsi-0x1]
   140006d73:	48 8d 0c 85 27 00 00 	lea    rcx,[rax*4+0x27]
   140006d7a:	00 
   140006d7b:	48 8b 05 de 22 00 00 	mov    rax,QWORD PTR [rip+0x22de]        # 140009060 <pmem_next>
   140006d82:	48 89 c2             	mov    rdx,rax
   140006d85:	4c 29 c2             	sub    rdx,r8
   140006d88:	49 89 c8             	mov    r8,rcx
   140006d8b:	48 c1 fa 03          	sar    rdx,0x3
   140006d8f:	49 c1 e8 03          	shr    r8,0x3
   140006d93:	4c 01 c2             	add    rdx,r8
   140006d96:	48 81 fa 20 01 00 00 	cmp    rdx,0x120
   140006d9d:	0f 87 6d ff ff ff    	ja     140006d10 <__Balloc_D2A+0x50>
   140006da3:	48 ba f8 ff ff ff 07 	movabs rdx,0x7fffffff8
   140006daa:	00 00 00 
   140006dad:	48 21 d1             	and    rcx,rdx
   140006db0:	48 01 c1             	add    rcx,rax
   140006db3:	48 89 0d a6 22 00 00 	mov    QWORD PTR [rip+0x22a6],rcx        # 140009060 <pmem_next>
   140006dba:	eb 81                	jmp    140006d3d <__Balloc_D2A+0x7d>
   140006dbc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000140006dc0 <__Bfree_D2A>:
   140006dc0:	48 83 ec 38          	sub    rsp,0x38
   140006dc4:	48 85 c9             	test   rcx,rcx
   140006dc7:	74 47                	je     140006e10 <__Bfree_D2A+0x50>
   140006dc9:	83 79 08 09          	cmp    DWORD PTR [rcx+0x8],0x9
   140006dcd:	7e 11                	jle    140006de0 <__Bfree_D2A+0x20>
   140006dcf:	48 83 c4 38          	add    rsp,0x38
   140006dd3:	e9 c0 0e 00 00       	jmp    140007c98 <free>
   140006dd8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140006ddf:	00 
   140006de0:	48 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],rcx
   140006de5:	31 c9                	xor    ecx,ecx
   140006de7:	e8 14 fe ff ff       	call   140006c00 <dtoa_lock>
   140006dec:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   140006df1:	48 8d 15 08 6c 00 00 	lea    rdx,[rip+0x6c08]        # 14000da00 <freelist>
   140006df8:	83 3d 51 6c 00 00 02 	cmp    DWORD PTR [rip+0x6c51],0x2        # 14000da50 <dtoa_CS_init>
   140006dff:	48 63 48 08          	movsxd rcx,DWORD PTR [rax+0x8]
   140006e03:	4c 8b 04 ca          	mov    r8,QWORD PTR [rdx+rcx*8]
   140006e07:	48 89 04 ca          	mov    QWORD PTR [rdx+rcx*8],rax
   140006e0b:	4c 89 00             	mov    QWORD PTR [rax],r8
   140006e0e:	74 08                	je     140006e18 <__Bfree_D2A+0x58>
   140006e10:	48 83 c4 38          	add    rsp,0x38
   140006e14:	c3                   	ret
   140006e15:	0f 1f 00             	nop    DWORD PTR [rax]
   140006e18:	48 8d 0d 41 6c 00 00 	lea    rcx,[rip+0x6c41]        # 14000da60 <dtoa_CritSec>
   140006e1f:	48 83 c4 38          	add    rsp,0x38
   140006e23:	48 ff 25 1e 75 00 00 	rex.W jmp QWORD PTR [rip+0x751e]        # 14000e348 <__imp_LeaveCriticalSection>
   140006e2a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000140006e30 <__multadd_D2A>:
   140006e30:	53                   	push   rbx
   140006e31:	48 83 ec 30          	sub    rsp,0x30
   140006e35:	44 8b 59 14          	mov    r11d,DWORD PTR [rcx+0x14]
   140006e39:	49 89 c9             	mov    r9,rcx
   140006e3c:	4d 63 d0             	movsxd r10,r8d
   140006e3f:	48 63 d2             	movsxd rdx,edx
   140006e42:	31 c9                	xor    ecx,ecx
   140006e44:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140006e49:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140006e50:	00 00 00 00 
   140006e54:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140006e5b:	00 00 00 00 
   140006e5f:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140006e66:	00 00 00 00 
   140006e6a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140006e71:	00 00 00 00 
   140006e75:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140006e7c:	00 00 00 00 
   140006e80:	41 8b 44 89 18       	mov    eax,DWORD PTR [r9+rcx*4+0x18]
   140006e85:	48 0f af c2          	imul   rax,rdx
   140006e89:	4c 01 d0             	add    rax,r10
   140006e8c:	41 89 44 89 18       	mov    DWORD PTR [r9+rcx*4+0x18],eax
   140006e91:	49 89 c2             	mov    r10,rax
   140006e94:	48 83 c1 01          	add    rcx,0x1
   140006e98:	49 c1 ea 20          	shr    r10,0x20
   140006e9c:	41 39 cb             	cmp    r11d,ecx
   140006e9f:	7f df                	jg     140006e80 <__multadd_D2A+0x50>
   140006ea1:	4c 89 cb             	mov    rbx,r9
   140006ea4:	4d 85 d2             	test   r10,r10
   140006ea7:	74 19                	je     140006ec2 <__multadd_D2A+0x92>
   140006ea9:	45 39 59 0c          	cmp    DWORD PTR [r9+0xc],r11d
   140006ead:	7e 21                	jle    140006ed0 <__multadd_D2A+0xa0>
   140006eaf:	49 63 c3             	movsxd rax,r11d
   140006eb2:	41 83 c3 01          	add    r11d,0x1
   140006eb6:	4c 89 cb             	mov    rbx,r9
   140006eb9:	45 89 54 81 18       	mov    DWORD PTR [r9+rax*4+0x18],r10d
   140006ebe:	45 89 59 14          	mov    DWORD PTR [r9+0x14],r11d
   140006ec2:	48 89 d8             	mov    rax,rbx
   140006ec5:	48 83 c4 30          	add    rsp,0x30
   140006ec9:	5b                   	pop    rbx
   140006eca:	c3                   	ret
   140006ecb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140006ed0:	41 8b 41 08          	mov    eax,DWORD PTR [r9+0x8]
   140006ed4:	44 89 5c 24 2c       	mov    DWORD PTR [rsp+0x2c],r11d
   140006ed9:	4c 89 54 24 20       	mov    QWORD PTR [rsp+0x20],r10
   140006ede:	8d 48 01             	lea    ecx,[rax+0x1]
   140006ee1:	4c 89 4c 24 40       	mov    QWORD PTR [rsp+0x40],r9
   140006ee6:	e8 d5 fd ff ff       	call   140006cc0 <__Balloc_D2A>
   140006eeb:	48 89 c3             	mov    rbx,rax
   140006eee:	48 85 c0             	test   rax,rax
   140006ef1:	74 cf                	je     140006ec2 <__multadd_D2A+0x92>
   140006ef3:	4c 8b 4c 24 40       	mov    r9,QWORD PTR [rsp+0x40]
   140006ef8:	48 8d 4b 10          	lea    rcx,[rbx+0x10]
   140006efc:	49 63 41 14          	movsxd rax,DWORD PTR [r9+0x14]
   140006f00:	49 8d 51 10          	lea    rdx,[r9+0x10]
   140006f04:	4c 8d 04 85 08 00 00 	lea    r8,[rax*4+0x8]
   140006f0b:	00 
   140006f0c:	e8 3f 0d 00 00       	call   140007c50 <memcpy>
   140006f11:	48 8b 4c 24 40       	mov    rcx,QWORD PTR [rsp+0x40]
   140006f16:	e8 a5 fe ff ff       	call   140006dc0 <__Bfree_D2A>
   140006f1b:	44 8b 5c 24 2c       	mov    r11d,DWORD PTR [rsp+0x2c]
   140006f20:	4c 8b 54 24 20       	mov    r10,QWORD PTR [rsp+0x20]
   140006f25:	49 89 d9             	mov    r9,rbx
   140006f28:	eb 85                	jmp    140006eaf <__multadd_D2A+0x7f>
   140006f2a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000140006f30 <__i2b_D2A>:
   140006f30:	53                   	push   rbx
   140006f31:	48 83 ec 30          	sub    rsp,0x30
   140006f35:	89 cb                	mov    ebx,ecx
   140006f37:	31 c9                	xor    ecx,ecx
   140006f39:	e8 c2 fc ff ff       	call   140006c00 <dtoa_lock>
   140006f3e:	48 8b 05 c3 6a 00 00 	mov    rax,QWORD PTR [rip+0x6ac3]        # 14000da08 <freelist+0x8>
   140006f45:	48 85 c0             	test   rax,rax
   140006f48:	74 2e                	je     140006f78 <__i2b_D2A+0x48>
   140006f4a:	48 8b 10             	mov    rdx,QWORD PTR [rax]
   140006f4d:	83 3d fc 6a 00 00 02 	cmp    DWORD PTR [rip+0x6afc],0x2        # 14000da50 <dtoa_CS_init>
   140006f54:	48 89 15 ad 6a 00 00 	mov    QWORD PTR [rip+0x6aad],rdx        # 14000da08 <freelist+0x8>
   140006f5b:	74 66                	je     140006fc3 <__i2b_D2A+0x93>
   140006f5d:	48 ba 00 00 00 00 01 	movabs rdx,0x100000000
   140006f64:	00 00 00 
   140006f67:	89 58 18             	mov    DWORD PTR [rax+0x18],ebx
   140006f6a:	48 89 50 10          	mov    QWORD PTR [rax+0x10],rdx
   140006f6e:	48 83 c4 30          	add    rsp,0x30
   140006f72:	5b                   	pop    rbx
   140006f73:	c3                   	ret
   140006f74:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140006f78:	48 8b 05 e1 20 00 00 	mov    rax,QWORD PTR [rip+0x20e1]        # 140009060 <pmem_next>
   140006f7f:	48 8d 0d 7a 61 00 00 	lea    rcx,[rip+0x617a]        # 14000d100 <private_mem>
   140006f86:	48 89 c2             	mov    rdx,rax
   140006f89:	48 29 ca             	sub    rdx,rcx
   140006f8c:	48 c1 fa 03          	sar    rdx,0x3
   140006f90:	48 83 c2 05          	add    rdx,0x5
   140006f94:	48 81 fa 20 01 00 00 	cmp    rdx,0x120
   140006f9b:	76 43                	jbe    140006fe0 <__i2b_D2A+0xb0>
   140006f9d:	b9 28 00 00 00       	mov    ecx,0x28
   140006fa2:	e8 f9 0c 00 00       	call   140007ca0 <malloc>
   140006fa7:	48 85 c0             	test   rax,rax
   140006faa:	74 c2                	je     140006f6e <__i2b_D2A+0x3e>
   140006fac:	48 ba 01 00 00 00 02 	movabs rdx,0x200000001
   140006fb3:	00 00 00 
   140006fb6:	83 3d 93 6a 00 00 02 	cmp    DWORD PTR [rip+0x6a93],0x2        # 14000da50 <dtoa_CS_init>
   140006fbd:	48 89 50 08          	mov    QWORD PTR [rax+0x8],rdx
   140006fc1:	75 9a                	jne    140006f5d <__i2b_D2A+0x2d>
   140006fc3:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   140006fc8:	48 8d 0d 91 6a 00 00 	lea    rcx,[rip+0x6a91]        # 14000da60 <dtoa_CritSec>
   140006fcf:	ff 15 73 73 00 00    	call   QWORD PTR [rip+0x7373]        # 14000e348 <__imp_LeaveCriticalSection>
   140006fd5:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   140006fda:	eb 81                	jmp    140006f5d <__i2b_D2A+0x2d>
   140006fdc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140006fe0:	48 8d 50 28          	lea    rdx,[rax+0x28]
   140006fe4:	48 89 15 75 20 00 00 	mov    QWORD PTR [rip+0x2075],rdx        # 140009060 <pmem_next>
   140006feb:	eb bf                	jmp    140006fac <__i2b_D2A+0x7c>
   140006fed:	0f 1f 00             	nop    DWORD PTR [rax]

0000000140006ff0 <__mult_D2A>:
   140006ff0:	41 57                	push   r15
   140006ff2:	41 56                	push   r14
   140006ff4:	41 55                	push   r13
   140006ff6:	41 54                	push   r12
   140006ff8:	55                   	push   rbp
   140006ff9:	57                   	push   rdi
   140006ffa:	56                   	push   rsi
   140006ffb:	53                   	push   rbx
   140006ffc:	48 83 ec 38          	sub    rsp,0x38
   140007000:	48 63 79 14          	movsxd rdi,DWORD PTR [rcx+0x14]
   140007004:	48 63 42 14          	movsxd rax,DWORD PTR [rdx+0x14]
   140007008:	4c 63 ef             	movsxd r13,edi
   14000700b:	39 c7                	cmp    edi,eax
   14000700d:	4c 0f 4c e8          	cmovl  r13,rax
   140007011:	48 0f 4d f8          	cmovge rdi,rax
   140007015:	49 89 ce             	mov    r14,rcx
   140007018:	4c 0f 4c f2          	cmovl  r14,rdx
   14000701c:	41 8d 5c 3d 00       	lea    ebx,[r13+rdi*1+0x0]
   140007021:	48 0f 4c d1          	cmovl  rdx,rcx
   140007025:	31 c9                	xor    ecx,ecx
   140007027:	41 39 5e 0c          	cmp    DWORD PTR [r14+0xc],ebx
   14000702b:	48 89 d5             	mov    rbp,rdx
   14000702e:	0f 9c c1             	setl   cl
   140007031:	41 03 4e 08          	add    ecx,DWORD PTR [r14+0x8]
   140007035:	e8 86 fc ff ff       	call   140006cc0 <__Balloc_D2A>
   14000703a:	48 89 c1             	mov    rcx,rax
   14000703d:	48 85 c0             	test   rax,rax
   140007040:	0f 84 5d 01 00 00    	je     1400071a3 <__mult_D2A+0x1b3>
   140007046:	48 8d 70 18          	lea    rsi,[rax+0x18]
   14000704a:	48 63 c3             	movsxd rax,ebx
   14000704d:	48 8d 14 86          	lea    rdx,[rsi+rax*4]
   140007051:	48 39 d6             	cmp    rsi,rdx
   140007054:	73 60                	jae    1400070b6 <__mult_D2A+0xc6>
   140007056:	48 89 f0             	mov    rax,rsi
   140007059:	c7 06 00 00 00 00    	mov    DWORD PTR [rsi],0x0
   14000705f:	48 f7 d0             	not    rax
   140007062:	48 01 d0             	add    rax,rdx
   140007065:	48 c1 e8 02          	shr    rax,0x2
   140007069:	49 89 c0             	mov    r8,rax
   14000706c:	48 8d 41 1c          	lea    rax,[rcx+0x1c]
   140007070:	48 39 d0             	cmp    rax,rdx
   140007073:	73 41                	jae    1400070b6 <__mult_D2A+0xc6>
   140007075:	41 83 e0 01          	and    r8d,0x1
   140007079:	74 25                	je     1400070a0 <__mult_D2A+0xb0>
   14000707b:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140007081:	48 8d 41 20          	lea    rax,[rcx+0x20]
   140007085:	48 39 d0             	cmp    rax,rdx
   140007088:	73 2c                	jae    1400070b6 <__mult_D2A+0xc6>
   14000708a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007091:	00 00 00 00 
   140007095:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000709c:	00 00 00 00 
   1400070a0:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   1400070a6:	48 83 c0 08          	add    rax,0x8
   1400070aa:	c7 40 fc 00 00 00 00 	mov    DWORD PTR [rax-0x4],0x0
   1400070b1:	48 39 d0             	cmp    rax,rdx
   1400070b4:	72 ea                	jb     1400070a0 <__mult_D2A+0xb0>
   1400070b6:	4c 8d 4d 18          	lea    r9,[rbp+0x18]
   1400070ba:	49 8d 2c b9          	lea    rbp,[r9+rdi*4]
   1400070be:	49 39 e9             	cmp    r9,rbp
   1400070c1:	0f 83 c3 00 00 00    	jae    14000718a <__mult_D2A+0x19a>
   1400070c7:	4d 8d 66 18          	lea    r12,[r14+0x18]
   1400070cb:	49 8d 46 19          	lea    rax,[r14+0x19]
   1400070cf:	89 5c 24 2c          	mov    DWORD PTR [rsp+0x2c],ebx
   1400070d3:	48 89 d3             	mov    rbx,rdx
   1400070d6:	4b 8d 3c ac          	lea    rdi,[r12+r13*4]
   1400070da:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   1400070df:	48 39 c7             	cmp    rdi,rax
   1400070e2:	48 89 f8             	mov    rax,rdi
   1400070e5:	41 0f 93 c5          	setae  r13b
   1400070e9:	4c 29 f0             	sub    rax,r14
   1400070ec:	45 31 ff             	xor    r15d,r15d
   1400070ef:	48 83 e8 19          	sub    rax,0x19
   1400070f3:	48 c1 e8 02          	shr    rax,0x2
   1400070f7:	49 89 c6             	mov    r14,rax
   1400070fa:	eb 0d                	jmp    140007109 <__mult_D2A+0x119>
   1400070fc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140007100:	48 83 c6 04          	add    rsi,0x4
   140007104:	49 39 e9             	cmp    r9,rbp
   140007107:	73 7a                	jae    140007183 <__mult_D2A+0x193>
   140007109:	45 8b 19             	mov    r11d,DWORD PTR [r9]
   14000710c:	49 83 c1 04          	add    r9,0x4
   140007110:	45 85 db             	test   r11d,r11d
   140007113:	74 eb                	je     140007100 <__mult_D2A+0x110>
   140007115:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   14000711a:	49 89 f0             	mov    r8,rsi
   14000711d:	45 31 d2             	xor    r10d,r10d
   140007120:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140007127:	00 00 00 
   14000712a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007131:	00 00 00 00 
   140007135:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000713c:	00 00 00 00 
   140007140:	8b 02                	mov    eax,DWORD PTR [rdx]
   140007142:	45 8b 20             	mov    r12d,DWORD PTR [r8]
   140007145:	48 83 c2 04          	add    rdx,0x4
   140007149:	49 83 c0 04          	add    r8,0x4
   14000714d:	49 0f af c3          	imul   rax,r11
   140007151:	4c 01 e0             	add    rax,r12
   140007154:	4c 01 d0             	add    rax,r10
   140007157:	49 89 c2             	mov    r10,rax
   14000715a:	41 89 40 fc          	mov    DWORD PTR [r8-0x4],eax
   14000715e:	49 c1 ea 20          	shr    r10,0x20
   140007162:	48 39 fa             	cmp    rdx,rdi
   140007165:	72 d9                	jb     140007140 <__mult_D2A+0x150>
   140007167:	45 84 ed             	test   r13b,r13b
   14000716a:	4a 8d 04 b5 00 00 00 	lea    rax,[r14*4+0x0]
   140007171:	00 
   140007172:	49 0f 44 c7          	cmove  rax,r15
   140007176:	48 83 c6 04          	add    rsi,0x4
   14000717a:	44 89 14 06          	mov    DWORD PTR [rsi+rax*1],r10d
   14000717e:	49 39 e9             	cmp    r9,rbp
   140007181:	72 86                	jb     140007109 <__mult_D2A+0x119>
   140007183:	48 89 da             	mov    rdx,rbx
   140007186:	8b 5c 24 2c          	mov    ebx,DWORD PTR [rsp+0x2c]
   14000718a:	85 db                	test   ebx,ebx
   14000718c:	7f 07                	jg     140007195 <__mult_D2A+0x1a5>
   14000718e:	eb 10                	jmp    1400071a0 <__mult_D2A+0x1b0>
   140007190:	83 eb 01             	sub    ebx,0x1
   140007193:	74 0b                	je     1400071a0 <__mult_D2A+0x1b0>
   140007195:	8b 42 fc             	mov    eax,DWORD PTR [rdx-0x4]
   140007198:	48 83 ea 04          	sub    rdx,0x4
   14000719c:	85 c0                	test   eax,eax
   14000719e:	74 f0                	je     140007190 <__mult_D2A+0x1a0>
   1400071a0:	89 59 14             	mov    DWORD PTR [rcx+0x14],ebx
   1400071a3:	48 89 c8             	mov    rax,rcx
   1400071a6:	48 83 c4 38          	add    rsp,0x38
   1400071aa:	5b                   	pop    rbx
   1400071ab:	5e                   	pop    rsi
   1400071ac:	5f                   	pop    rdi
   1400071ad:	5d                   	pop    rbp
   1400071ae:	41 5c                	pop    r12
   1400071b0:	41 5d                	pop    r13
   1400071b2:	41 5e                	pop    r14
   1400071b4:	41 5f                	pop    r15
   1400071b6:	c3                   	ret
   1400071b7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   1400071be:	00 00 

00000001400071c0 <__pow5mult_D2A>:
   1400071c0:	55                   	push   rbp
   1400071c1:	57                   	push   rdi
   1400071c2:	56                   	push   rsi
   1400071c3:	53                   	push   rbx
   1400071c4:	48 83 ec 28          	sub    rsp,0x28
   1400071c8:	89 d0                	mov    eax,edx
   1400071ca:	48 89 cd             	mov    rbp,rcx
   1400071cd:	89 d6                	mov    esi,edx
   1400071cf:	83 e0 03             	and    eax,0x3
   1400071d2:	0f 85 98 00 00 00    	jne    140007270 <__pow5mult_D2A+0xb0>
   1400071d8:	c1 fe 02             	sar    esi,0x2
   1400071db:	48 89 eb             	mov    rbx,rbp
   1400071de:	0f 84 af 00 00 00    	je     140007293 <__pow5mult_D2A+0xd3>
   1400071e4:	48 8b 3d f5 5e 00 00 	mov    rdi,QWORD PTR [rip+0x5ef5]        # 14000d0e0 <p5s>
   1400071eb:	48 85 ff             	test   rdi,rdi
   1400071ee:	75 1d                	jne    14000720d <__pow5mult_D2A+0x4d>
   1400071f0:	e9 ca 00 00 00       	jmp    1400072bf <__pow5mult_D2A+0xff>
   1400071f5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400071fc:	00 00 00 00 
   140007200:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
   140007203:	d1 fe                	sar    esi,1
   140007205:	48 85 db             	test   rbx,rbx
   140007208:	74 33                	je     14000723d <__pow5mult_D2A+0x7d>
   14000720a:	48 89 df             	mov    rdi,rbx
   14000720d:	40 f6 c6 01          	test   sil,0x1
   140007211:	74 ed                	je     140007200 <__pow5mult_D2A+0x40>
   140007213:	48 89 fa             	mov    rdx,rdi
   140007216:	48 89 e9             	mov    rcx,rbp
   140007219:	e8 d2 fd ff ff       	call   140006ff0 <__mult_D2A>
   14000721e:	48 89 c3             	mov    rbx,rax
   140007221:	48 85 c0             	test   rax,rax
   140007224:	74 6d                	je     140007293 <__pow5mult_D2A+0xd3>
   140007226:	48 89 e9             	mov    rcx,rbp
   140007229:	e8 92 fb ff ff       	call   140006dc0 <__Bfree_D2A>
   14000722e:	d1 fe                	sar    esi,1
   140007230:	74 61                	je     140007293 <__pow5mult_D2A+0xd3>
   140007232:	48 89 dd             	mov    rbp,rbx
   140007235:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
   140007238:	48 85 db             	test   rbx,rbx
   14000723b:	75 cd                	jne    14000720a <__pow5mult_D2A+0x4a>
   14000723d:	b9 01 00 00 00       	mov    ecx,0x1
   140007242:	e8 b9 f9 ff ff       	call   140006c00 <dtoa_lock>
   140007247:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
   14000724a:	48 85 db             	test   rbx,rbx
   14000724d:	74 51                	je     1400072a0 <__pow5mult_D2A+0xe0>
   14000724f:	83 3d fa 67 00 00 02 	cmp    DWORD PTR [rip+0x67fa],0x2        # 14000da50 <dtoa_CS_init>
   140007256:	75 b2                	jne    14000720a <__pow5mult_D2A+0x4a>
   140007258:	48 8d 0d 29 68 00 00 	lea    rcx,[rip+0x6829]        # 14000da88 <dtoa_CritSec+0x28>
   14000725f:	ff 15 e3 70 00 00    	call   QWORD PTR [rip+0x70e3]        # 14000e348 <__imp_LeaveCriticalSection>
   140007265:	eb a3                	jmp    14000720a <__pow5mult_D2A+0x4a>
   140007267:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000726e:	00 00 
   140007270:	8d 50 ff             	lea    edx,[rax-0x1]
   140007273:	48 8d 05 a6 32 00 00 	lea    rax,[rip+0x32a6]        # 14000a520 <p05.0>
   14000727a:	45 31 c0             	xor    r8d,r8d
   14000727d:	8b 14 90             	mov    edx,DWORD PTR [rax+rdx*4]
   140007280:	e8 ab fb ff ff       	call   140006e30 <__multadd_D2A>
   140007285:	48 89 c5             	mov    rbp,rax
   140007288:	48 85 c0             	test   rax,rax
   14000728b:	0f 85 47 ff ff ff    	jne    1400071d8 <__pow5mult_D2A+0x18>
   140007291:	31 db                	xor    ebx,ebx
   140007293:	48 89 d8             	mov    rax,rbx
   140007296:	48 83 c4 28          	add    rsp,0x28
   14000729a:	5b                   	pop    rbx
   14000729b:	5e                   	pop    rsi
   14000729c:	5f                   	pop    rdi
   14000729d:	5d                   	pop    rbp
   14000729e:	c3                   	ret
   14000729f:	90                   	nop
   1400072a0:	48 89 fa             	mov    rdx,rdi
   1400072a3:	48 89 f9             	mov    rcx,rdi
   1400072a6:	e8 45 fd ff ff       	call   140006ff0 <__mult_D2A>
   1400072ab:	48 89 07             	mov    QWORD PTR [rdi],rax
   1400072ae:	48 89 c3             	mov    rbx,rax
   1400072b1:	48 85 c0             	test   rax,rax
   1400072b4:	74 dd                	je     140007293 <__pow5mult_D2A+0xd3>
   1400072b6:	48 c7 00 00 00 00 00 	mov    QWORD PTR [rax],0x0
   1400072bd:	eb 90                	jmp    14000724f <__pow5mult_D2A+0x8f>
   1400072bf:	b9 01 00 00 00       	mov    ecx,0x1
   1400072c4:	e8 37 f9 ff ff       	call   140006c00 <dtoa_lock>
   1400072c9:	48 8b 3d 10 5e 00 00 	mov    rdi,QWORD PTR [rip+0x5e10]        # 14000d0e0 <p5s>
   1400072d0:	48 85 ff             	test   rdi,rdi
   1400072d3:	74 1f                	je     1400072f4 <__pow5mult_D2A+0x134>
   1400072d5:	83 3d 74 67 00 00 02 	cmp    DWORD PTR [rip+0x6774],0x2        # 14000da50 <dtoa_CS_init>
   1400072dc:	0f 85 2b ff ff ff    	jne    14000720d <__pow5mult_D2A+0x4d>
   1400072e2:	48 8d 0d 9f 67 00 00 	lea    rcx,[rip+0x679f]        # 14000da88 <dtoa_CritSec+0x28>
   1400072e9:	ff 15 59 70 00 00    	call   QWORD PTR [rip+0x7059]        # 14000e348 <__imp_LeaveCriticalSection>
   1400072ef:	e9 19 ff ff ff       	jmp    14000720d <__pow5mult_D2A+0x4d>
   1400072f4:	b9 01 00 00 00       	mov    ecx,0x1
   1400072f9:	e8 c2 f9 ff ff       	call   140006cc0 <__Balloc_D2A>
   1400072fe:	48 89 c7             	mov    rdi,rax
   140007301:	48 85 c0             	test   rax,rax
   140007304:	74 1e                	je     140007324 <__pow5mult_D2A+0x164>
   140007306:	48 b8 01 00 00 00 71 	movabs rax,0x27100000001
   14000730d:	02 00 00 
   140007310:	48 89 3d c9 5d 00 00 	mov    QWORD PTR [rip+0x5dc9],rdi        # 14000d0e0 <p5s>
   140007317:	48 89 47 14          	mov    QWORD PTR [rdi+0x14],rax
   14000731b:	48 c7 07 00 00 00 00 	mov    QWORD PTR [rdi],0x0
   140007322:	eb b1                	jmp    1400072d5 <__pow5mult_D2A+0x115>
   140007324:	48 c7 05 b1 5d 00 00 	mov    QWORD PTR [rip+0x5db1],0x0        # 14000d0e0 <p5s>
   14000732b:	00 00 00 00 
   14000732f:	31 db                	xor    ebx,ebx
   140007331:	e9 5d ff ff ff       	jmp    140007293 <__pow5mult_D2A+0xd3>
   140007336:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000733d:	00 00 00 

0000000140007340 <__lshift_D2A>:
   140007340:	41 56                	push   r14
   140007342:	41 55                	push   r13
   140007344:	41 54                	push   r12
   140007346:	55                   	push   rbp
   140007347:	57                   	push   rdi
   140007348:	56                   	push   rsi
   140007349:	53                   	push   rbx
   14000734a:	48 83 ec 20          	sub    rsp,0x20
   14000734e:	48 89 cb             	mov    rbx,rcx
   140007351:	89 d6                	mov    esi,edx
   140007353:	8b 49 08             	mov    ecx,DWORD PTR [rcx+0x8]
   140007356:	41 89 d6             	mov    r14d,edx
   140007359:	8b 6b 14             	mov    ebp,DWORD PTR [rbx+0x14]
   14000735c:	c1 fe 05             	sar    esi,0x5
   14000735f:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140007362:	01 f5                	add    ebp,esi
   140007364:	44 8d 65 01          	lea    r12d,[rbp+0x1]
   140007368:	41 39 c4             	cmp    r12d,eax
   14000736b:	7e 0d                	jle    14000737a <__lshift_D2A+0x3a>
   14000736d:	0f 1f 00             	nop    DWORD PTR [rax]
   140007370:	01 c0                	add    eax,eax
   140007372:	83 c1 01             	add    ecx,0x1
   140007375:	41 39 c4             	cmp    r12d,eax
   140007378:	7f f6                	jg     140007370 <__lshift_D2A+0x30>
   14000737a:	e8 41 f9 ff ff       	call   140006cc0 <__Balloc_D2A>
   14000737f:	49 89 c5             	mov    r13,rax
   140007382:	48 85 c0             	test   rax,rax
   140007385:	0f 84 cb 00 00 00    	je     140007456 <__lshift_D2A+0x116>
   14000738b:	48 8d 78 18          	lea    rdi,[rax+0x18]
   14000738f:	85 f6                	test   esi,esi
   140007391:	7e 49                	jle    1400073dc <__lshift_D2A+0x9c>
   140007393:	8d 46 06             	lea    eax,[rsi+0x6]
   140007396:	49 8d 54 85 00       	lea    rdx,[r13+rax*4+0x0]
   14000739b:	48 89 f8             	mov    rax,rdi
   14000739e:	48 89 d1             	mov    rcx,rdx
   1400073a1:	48 29 f9             	sub    rcx,rdi
   1400073a4:	83 e1 04             	and    ecx,0x4
   1400073a7:	74 17                	je     1400073c0 <__lshift_D2A+0x80>
   1400073a9:	49 8d 45 1c          	lea    rax,[r13+0x1c]
   1400073ad:	c7 40 fc 00 00 00 00 	mov    DWORD PTR [rax-0x4],0x0
   1400073b4:	48 39 d0             	cmp    rax,rdx
   1400073b7:	74 1d                	je     1400073d6 <__lshift_D2A+0x96>
   1400073b9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400073c0:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   1400073c6:	48 83 c0 08          	add    rax,0x8
   1400073ca:	c7 40 fc 00 00 00 00 	mov    DWORD PTR [rax-0x4],0x0
   1400073d1:	48 39 d0             	cmp    rax,rdx
   1400073d4:	75 ea                	jne    1400073c0 <__lshift_D2A+0x80>
   1400073d6:	89 f6                	mov    esi,esi
   1400073d8:	48 8d 3c b7          	lea    rdi,[rdi+rsi*4]
   1400073dc:	48 63 43 14          	movsxd rax,DWORD PTR [rbx+0x14]
   1400073e0:	48 8d 73 18          	lea    rsi,[rbx+0x18]
   1400073e4:	4c 8d 0c 86          	lea    r9,[rsi+rax*4]
   1400073e8:	41 83 e6 1f          	and    r14d,0x1f
   1400073ec:	0f 84 7e 00 00 00    	je     140007470 <__lshift_D2A+0x130>
   1400073f2:	41 ba 20 00 00 00    	mov    r10d,0x20
   1400073f8:	49 89 f8             	mov    r8,rdi
   1400073fb:	31 d2                	xor    edx,edx
   1400073fd:	45 29 f2             	sub    r10d,r14d
   140007400:	8b 06                	mov    eax,DWORD PTR [rsi]
   140007402:	44 89 f1             	mov    ecx,r14d
   140007405:	49 83 c0 04          	add    r8,0x4
   140007409:	48 83 c6 04          	add    rsi,0x4
   14000740d:	d3 e0                	shl    eax,cl
   14000740f:	44 89 d1             	mov    ecx,r10d
   140007412:	09 d0                	or     eax,edx
   140007414:	41 89 40 fc          	mov    DWORD PTR [r8-0x4],eax
   140007418:	8b 56 fc             	mov    edx,DWORD PTR [rsi-0x4]
   14000741b:	d3 ea                	shr    edx,cl
   14000741d:	4c 39 ce             	cmp    rsi,r9
   140007420:	72 de                	jb     140007400 <__lshift_D2A+0xc0>
   140007422:	4c 89 c8             	mov    rax,r9
   140007425:	48 8d 4b 19          	lea    rcx,[rbx+0x19]
   140007429:	48 29 d8             	sub    rax,rbx
   14000742c:	48 83 e8 19          	sub    rax,0x19
   140007430:	48 83 e0 fc          	and    rax,0xfffffffffffffffc
   140007434:	49 39 c9             	cmp    r9,rcx
   140007437:	b9 00 00 00 00       	mov    ecx,0x0
   14000743c:	48 0f 42 c1          	cmovb  rax,rcx
   140007440:	85 d2                	test   edx,edx
   140007442:	41 0f 45 ec          	cmovne ebp,r12d
   140007446:	89 54 07 04          	mov    DWORD PTR [rdi+rax*1+0x4],edx
   14000744a:	41 89 6d 14          	mov    DWORD PTR [r13+0x14],ebp
   14000744e:	48 89 d9             	mov    rcx,rbx
   140007451:	e8 6a f9 ff ff       	call   140006dc0 <__Bfree_D2A>
   140007456:	4c 89 e8             	mov    rax,r13
   140007459:	48 83 c4 20          	add    rsp,0x20
   14000745d:	5b                   	pop    rbx
   14000745e:	5e                   	pop    rsi
   14000745f:	5f                   	pop    rdi
   140007460:	5d                   	pop    rbp
   140007461:	41 5c                	pop    r12
   140007463:	41 5d                	pop    r13
   140007465:	41 5e                	pop    r14
   140007467:	c3                   	ret
   140007468:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000746f:	00 
   140007470:	a5                   	movs   DWORD PTR [rdi],DWORD PTR [rsi]
   140007471:	4c 39 ce             	cmp    rsi,r9
   140007474:	73 d4                	jae    14000744a <__lshift_D2A+0x10a>
   140007476:	a5                   	movs   DWORD PTR [rdi],DWORD PTR [rsi]
   140007477:	4c 39 ce             	cmp    rsi,r9
   14000747a:	72 f4                	jb     140007470 <__lshift_D2A+0x130>
   14000747c:	eb cc                	jmp    14000744a <__lshift_D2A+0x10a>
   14000747e:	66 90                	xchg   ax,ax

0000000140007480 <__cmp_D2A>:
   140007480:	48 63 42 14          	movsxd rax,DWORD PTR [rdx+0x14]
   140007484:	44 8b 41 14          	mov    r8d,DWORD PTR [rcx+0x14]
   140007488:	49 89 d1             	mov    r9,rdx
   14000748b:	41 29 c0             	sub    r8d,eax
   14000748e:	75 4c                	jne    1400074dc <__cmp_D2A+0x5c>
   140007490:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
   140007497:	00 
   140007498:	48 83 c1 18          	add    rcx,0x18
   14000749c:	48 8d 04 11          	lea    rax,[rcx+rdx*1]
   1400074a0:	49 8d 54 11 18       	lea    rdx,[r9+rdx*1+0x18]
   1400074a5:	eb 1e                	jmp    1400074c5 <__cmp_D2A+0x45>
   1400074a7:	0f 1f 00             	nop    DWORD PTR [rax]
   1400074aa:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400074b1:	00 00 00 00 
   1400074b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400074bc:	00 00 00 00 
   1400074c0:	48 39 c1             	cmp    rcx,rax
   1400074c3:	73 17                	jae    1400074dc <__cmp_D2A+0x5c>
   1400074c5:	48 83 e8 04          	sub    rax,0x4
   1400074c9:	48 83 ea 04          	sub    rdx,0x4
   1400074cd:	44 8b 12             	mov    r10d,DWORD PTR [rdx]
   1400074d0:	44 39 10             	cmp    DWORD PTR [rax],r10d
   1400074d3:	74 eb                	je     1400074c0 <__cmp_D2A+0x40>
   1400074d5:	45 19 c0             	sbb    r8d,r8d
   1400074d8:	41 83 c8 01          	or     r8d,0x1
   1400074dc:	44 89 c0             	mov    eax,r8d
   1400074df:	c3                   	ret

00000001400074e0 <__diff_D2A>:
   1400074e0:	41 55                	push   r13
   1400074e2:	41 54                	push   r12
   1400074e4:	55                   	push   rbp
   1400074e5:	57                   	push   rdi
   1400074e6:	56                   	push   rsi
   1400074e7:	53                   	push   rbx
   1400074e8:	48 83 ec 28          	sub    rsp,0x28
   1400074ec:	48 63 42 14          	movsxd rax,DWORD PTR [rdx+0x14]
   1400074f0:	48 89 ce             	mov    rsi,rcx
   1400074f3:	48 89 d3             	mov    rbx,rdx
   1400074f6:	39 41 14             	cmp    DWORD PTR [rcx+0x14],eax
   1400074f9:	75 55                	jne    140007550 <__diff_D2A+0x70>
   1400074fb:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
   140007502:	00 
   140007503:	48 8d 49 18          	lea    rcx,[rcx+0x18]
   140007507:	48 8d 04 11          	lea    rax,[rcx+rdx*1]
   14000750b:	48 8d 54 13 18       	lea    rdx,[rbx+rdx*1+0x18]
   140007510:	eb 17                	jmp    140007529 <__diff_D2A+0x49>
   140007512:	0f 1f 00             	nop    DWORD PTR [rax]
   140007515:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000751c:	00 00 00 00 
   140007520:	48 39 c1             	cmp    rcx,rax
   140007523:	0f 83 7f 01 00 00    	jae    1400076a8 <__diff_D2A+0x1c8>
   140007529:	48 83 e8 04          	sub    rax,0x4
   14000752d:	48 83 ea 04          	sub    rdx,0x4
   140007531:	8b 3a                	mov    edi,DWORD PTR [rdx]
   140007533:	39 38                	cmp    DWORD PTR [rax],edi
   140007535:	74 e9                	je     140007520 <__diff_D2A+0x40>
   140007537:	48 89 d8             	mov    rax,rbx
   14000753a:	40 0f 92 c7          	setb   dil
   14000753e:	48 0f 43 de          	cmovae rbx,rsi
   140007542:	40 0f b6 ff          	movzx  edi,dil
   140007546:	48 0f 43 f0          	cmovae rsi,rax
   14000754a:	eb 14                	jmp    140007560 <__diff_D2A+0x80>
   14000754c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140007550:	40 0f 98 c7          	sets   dil
   140007554:	48 0f 49 d9          	cmovns rbx,rcx
   140007558:	48 0f 49 f2          	cmovns rsi,rdx
   14000755c:	40 0f b6 ff          	movzx  edi,dil
   140007560:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   140007563:	e8 58 f7 ff ff       	call   140006cc0 <__Balloc_D2A>
   140007568:	49 89 c1             	mov    r9,rax
   14000756b:	48 85 c0             	test   rax,rax
   14000756e:	0f 84 1f 01 00 00    	je     140007693 <__diff_D2A+0x1b3>
   140007574:	89 78 10             	mov    DWORD PTR [rax+0x10],edi
   140007577:	48 63 43 14          	movsxd rax,DWORD PTR [rbx+0x14]
   14000757b:	4c 8d 63 18          	lea    r12,[rbx+0x18]
   14000757f:	48 8d 4e 18          	lea    rcx,[rsi+0x18]
   140007583:	49 8d 69 18          	lea    rbp,[r9+0x18]
   140007587:	45 31 c0             	xor    r8d,r8d
   14000758a:	31 d2                	xor    edx,edx
   14000758c:	49 89 c2             	mov    r10,rax
   14000758f:	49 8d 3c 84          	lea    rdi,[r12+rax*4]
   140007593:	48 63 46 14          	movsxd rax,DWORD PTR [rsi+0x14]
   140007597:	4c 8d 2c 81          	lea    r13,[rcx+rax*4]
   14000759b:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   14000759f:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400075a6:	00 00 00 00 
   1400075aa:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400075b1:	00 00 00 00 
   1400075b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400075bc:	00 00 00 00 
   1400075c0:	42 8b 44 03 18       	mov    eax,DWORD PTR [rbx+r8*1+0x18]
   1400075c5:	44 8b 19             	mov    r11d,DWORD PTR [rcx]
   1400075c8:	48 83 c1 04          	add    rcx,0x4
   1400075cc:	4c 29 d8             	sub    rax,r11
   1400075cf:	48 29 d0             	sub    rax,rdx
   1400075d2:	48 89 c2             	mov    rdx,rax
   1400075d5:	43 89 44 01 18       	mov    DWORD PTR [r9+r8*1+0x18],eax
   1400075da:	41 89 c3             	mov    r11d,eax
   1400075dd:	49 83 c0 04          	add    r8,0x4
   1400075e1:	48 c1 ea 20          	shr    rdx,0x20
   1400075e5:	83 e2 01             	and    edx,0x1
   1400075e8:	4c 39 e9             	cmp    rcx,r13
   1400075eb:	72 d3                	jb     1400075c0 <__diff_D2A+0xe0>
   1400075ed:	4c 89 e8             	mov    rax,r13
   1400075f0:	31 c9                	xor    ecx,ecx
   1400075f2:	48 29 f0             	sub    rax,rsi
   1400075f5:	48 83 c6 19          	add    rsi,0x19
   1400075f9:	48 83 e8 19          	sub    rax,0x19
   1400075fd:	48 83 e0 fc          	and    rax,0xfffffffffffffffc
   140007601:	49 39 f5             	cmp    r13,rsi
   140007604:	48 0f 42 c1          	cmovb  rax,rcx
   140007608:	4c 8d 04 28          	lea    r8,[rax+rbp*1]
   14000760c:	49 8d 74 04 04       	lea    rsi,[r12+rax*1+0x4]
   140007611:	4c 29 e5             	sub    rbp,r12
   140007614:	48 89 f1             	mov    rcx,rsi
   140007617:	4c 89 c0             	mov    rax,r8
   14000761a:	48 39 fe             	cmp    rsi,rdi
   14000761d:	73 55                	jae    140007674 <__diff_D2A+0x194>
   14000761f:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007626:	00 00 00 00 
   14000762a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007631:	00 00 00 00 
   140007635:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000763c:	00 00 00 00 
   140007640:	48 89 c8             	mov    rax,rcx
   140007643:	48 8d 1c 29          	lea    rbx,[rcx+rbp*1]
   140007647:	48 83 c1 04          	add    rcx,0x4
   14000764b:	8b 00                	mov    eax,DWORD PTR [rax]
   14000764d:	48 29 d0             	sub    rax,rdx
   140007650:	48 89 c2             	mov    rdx,rax
   140007653:	89 03                	mov    DWORD PTR [rbx],eax
   140007655:	41 89 c3             	mov    r11d,eax
   140007658:	48 c1 ea 20          	shr    rdx,0x20
   14000765c:	83 e2 01             	and    edx,0x1
   14000765f:	48 39 f9             	cmp    rcx,rdi
   140007662:	72 dc                	jb     140007640 <__diff_D2A+0x160>
   140007664:	48 83 ef 01          	sub    rdi,0x1
   140007668:	48 29 f7             	sub    rdi,rsi
   14000766b:	48 83 e7 fc          	and    rdi,0xfffffffffffffffc
   14000766f:	49 8d 44 38 04       	lea    rax,[r8+rdi*1+0x4]
   140007674:	45 85 db             	test   r11d,r11d
   140007677:	75 16                	jne    14000768f <__diff_D2A+0x1af>
   140007679:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140007680:	8b 50 fc             	mov    edx,DWORD PTR [rax-0x4]
   140007683:	48 83 e8 04          	sub    rax,0x4
   140007687:	41 83 ea 01          	sub    r10d,0x1
   14000768b:	85 d2                	test   edx,edx
   14000768d:	74 f1                	je     140007680 <__diff_D2A+0x1a0>
   14000768f:	45 89 51 14          	mov    DWORD PTR [r9+0x14],r10d
   140007693:	4c 89 c8             	mov    rax,r9
   140007696:	48 83 c4 28          	add    rsp,0x28
   14000769a:	5b                   	pop    rbx
   14000769b:	5e                   	pop    rsi
   14000769c:	5f                   	pop    rdi
   14000769d:	5d                   	pop    rbp
   14000769e:	41 5c                	pop    r12
   1400076a0:	41 5d                	pop    r13
   1400076a2:	c3                   	ret
   1400076a3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400076a8:	31 c9                	xor    ecx,ecx
   1400076aa:	e8 11 f6 ff ff       	call   140006cc0 <__Balloc_D2A>
   1400076af:	49 89 c1             	mov    r9,rax
   1400076b2:	48 85 c0             	test   rax,rax
   1400076b5:	74 dc                	je     140007693 <__diff_D2A+0x1b3>
   1400076b7:	48 c7 40 14 01 00 00 	mov    QWORD PTR [rax+0x14],0x1
   1400076be:	00 
   1400076bf:	4c 89 c8             	mov    rax,r9
   1400076c2:	48 83 c4 28          	add    rsp,0x28
   1400076c6:	5b                   	pop    rbx
   1400076c7:	5e                   	pop    rsi
   1400076c8:	5f                   	pop    rdi
   1400076c9:	5d                   	pop    rbp
   1400076ca:	41 5c                	pop    r12
   1400076cc:	41 5d                	pop    r13
   1400076ce:	c3                   	ret
   1400076cf:	90                   	nop

00000001400076d0 <__b2d_D2A>:
   1400076d0:	57                   	push   rdi
   1400076d1:	56                   	push   rsi
   1400076d2:	53                   	push   rbx
   1400076d3:	48 63 41 14          	movsxd rax,DWORD PTR [rcx+0x14]
   1400076d7:	4c 8d 51 18          	lea    r10,[rcx+0x18]
   1400076db:	49 8d 1c 82          	lea    rbx,[r10+rax*4]
   1400076df:	44 8b 5b fc          	mov    r11d,DWORD PTR [rbx-0x4]
   1400076e3:	48 8d 73 fc          	lea    rsi,[rbx-0x4]
   1400076e7:	41 0f bd cb          	bsr    ecx,r11d
   1400076eb:	89 cf                	mov    edi,ecx
   1400076ed:	b9 20 00 00 00       	mov    ecx,0x20
   1400076f2:	83 f7 1f             	xor    edi,0x1f
   1400076f5:	41 89 c8             	mov    r8d,ecx
   1400076f8:	41 29 f8             	sub    r8d,edi
   1400076fb:	44 89 02             	mov    DWORD PTR [rdx],r8d
   1400076fe:	83 ff 0a             	cmp    edi,0xa
   140007701:	7e 7d                	jle    140007780 <__b2d_D2A+0xb0>
   140007703:	44 8d 4f f5          	lea    r9d,[rdi-0xb]
   140007707:	49 39 f2             	cmp    r10,rsi
   14000770a:	73 54                	jae    140007760 <__b2d_D2A+0x90>
   14000770c:	8b 53 f8             	mov    edx,DWORD PTR [rbx-0x8]
   14000770f:	45 85 c9             	test   r9d,r9d
   140007712:	74 53                	je     140007767 <__b2d_D2A+0x97>
   140007714:	44 29 c9             	sub    ecx,r9d
   140007717:	44 89 d8             	mov    eax,r11d
   14000771a:	89 d6                	mov    esi,edx
   14000771c:	41 89 c8             	mov    r8d,ecx
   14000771f:	44 89 c9             	mov    ecx,r9d
   140007722:	d3 e0                	shl    eax,cl
   140007724:	44 89 c1             	mov    ecx,r8d
   140007727:	d3 ee                	shr    esi,cl
   140007729:	44 89 c9             	mov    ecx,r9d
   14000772c:	09 f0                	or     eax,esi
   14000772e:	d3 e2                	shl    edx,cl
   140007730:	48 8d 4b f8          	lea    rcx,[rbx-0x8]
   140007734:	0d 00 00 f0 3f       	or     eax,0x3ff00000
   140007739:	48 c1 e0 20          	shl    rax,0x20
   14000773d:	49 39 ca             	cmp    r10,rcx
   140007740:	73 31                	jae    140007773 <__b2d_D2A+0xa3>
   140007742:	44 8b 4b f4          	mov    r9d,DWORD PTR [rbx-0xc]
   140007746:	44 89 c1             	mov    ecx,r8d
   140007749:	41 d3 e9             	shr    r9d,cl
   14000774c:	44 09 ca             	or     edx,r9d
   14000774f:	48 09 d0             	or     rax,rdx
   140007752:	66 48 0f 6e c0       	movq   xmm0,rax
   140007757:	5b                   	pop    rbx
   140007758:	5e                   	pop    rsi
   140007759:	5f                   	pop    rdi
   14000775a:	c3                   	ret
   14000775b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140007760:	31 d2                	xor    edx,edx
   140007762:	83 ff 0b             	cmp    edi,0xb
   140007765:	75 59                	jne    1400077c0 <__b2d_D2A+0xf0>
   140007767:	44 89 d8             	mov    eax,r11d
   14000776a:	0d 00 00 f0 3f       	or     eax,0x3ff00000
   14000776f:	48 c1 e0 20          	shl    rax,0x20
   140007773:	48 09 d0             	or     rax,rdx
   140007776:	66 48 0f 6e c0       	movq   xmm0,rax
   14000777b:	5b                   	pop    rbx
   14000777c:	5e                   	pop    rsi
   14000777d:	5f                   	pop    rdi
   14000777e:	c3                   	ret
   14000777f:	90                   	nop
   140007780:	b9 0b 00 00 00       	mov    ecx,0xb
   140007785:	44 89 d8             	mov    eax,r11d
   140007788:	45 31 c0             	xor    r8d,r8d
   14000778b:	29 f9                	sub    ecx,edi
   14000778d:	d3 e8                	shr    eax,cl
   14000778f:	0d 00 00 f0 3f       	or     eax,0x3ff00000
   140007794:	48 c1 e0 20          	shl    rax,0x20
   140007798:	49 39 f2             	cmp    r10,rsi
   14000779b:	73 07                	jae    1400077a4 <__b2d_D2A+0xd4>
   14000779d:	44 8b 43 f8          	mov    r8d,DWORD PTR [rbx-0x8]
   1400077a1:	41 d3 e8             	shr    r8d,cl
   1400077a4:	8d 4f 15             	lea    ecx,[rdi+0x15]
   1400077a7:	44 89 da             	mov    edx,r11d
   1400077aa:	d3 e2                	shl    edx,cl
   1400077ac:	44 09 c2             	or     edx,r8d
   1400077af:	48 09 d0             	or     rax,rdx
   1400077b2:	66 48 0f 6e c0       	movq   xmm0,rax
   1400077b7:	5b                   	pop    rbx
   1400077b8:	5e                   	pop    rsi
   1400077b9:	5f                   	pop    rdi
   1400077ba:	c3                   	ret
   1400077bb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400077c0:	44 89 d8             	mov    eax,r11d
   1400077c3:	44 89 c9             	mov    ecx,r9d
   1400077c6:	31 d2                	xor    edx,edx
   1400077c8:	d3 e0                	shl    eax,cl
   1400077ca:	0d 00 00 f0 3f       	or     eax,0x3ff00000
   1400077cf:	48 c1 e0 20          	shl    rax,0x20
   1400077d3:	48 09 d0             	or     rax,rdx
   1400077d6:	66 48 0f 6e c0       	movq   xmm0,rax
   1400077db:	5b                   	pop    rbx
   1400077dc:	5e                   	pop    rsi
   1400077dd:	5f                   	pop    rdi
   1400077de:	c3                   	ret
   1400077df:	90                   	nop

00000001400077e0 <__d2b_D2A>:
   1400077e0:	56                   	push   rsi
   1400077e1:	53                   	push   rbx
   1400077e2:	48 83 ec 28          	sub    rsp,0x28
   1400077e6:	b9 01 00 00 00       	mov    ecx,0x1
   1400077eb:	4c 89 c3             	mov    rbx,r8
   1400077ee:	f2 0f 11 44 24 40    	movsd  QWORD PTR [rsp+0x40],xmm0
   1400077f4:	48 89 d6             	mov    rsi,rdx
   1400077f7:	e8 c4 f4 ff ff       	call   140006cc0 <__Balloc_D2A>
   1400077fc:	49 89 c0             	mov    r8,rax
   1400077ff:	48 85 c0             	test   rax,rax
   140007802:	74 5c                	je     140007860 <__d2b_D2A+0x80>
   140007804:	48 8b 44 24 40       	mov    rax,QWORD PTR [rsp+0x40]
   140007809:	48 89 c1             	mov    rcx,rax
   14000780c:	48 c1 e9 20          	shr    rcx,0x20
   140007810:	89 ca                	mov    edx,ecx
   140007812:	c1 e9 14             	shr    ecx,0x14
   140007815:	81 e2 ff ff 0f 00    	and    edx,0xfffff
   14000781b:	81 e1 ff 07 00 00    	and    ecx,0x7ff
   140007821:	41 89 c9             	mov    r9d,ecx
   140007824:	74 4a                	je     140007870 <__d2b_D2A+0x90>
   140007826:	81 ca 00 00 10 00    	or     edx,0x100000
   14000782c:	85 c0                	test   eax,eax
   14000782e:	0f 85 c4 00 00 00    	jne    1400078f8 <__d2b_D2A+0x118>
   140007834:	31 c9                	xor    ecx,ecx
   140007836:	41 c7 40 14 01 00 00 	mov    DWORD PTR [r8+0x14],0x1
   14000783d:	00 
   14000783e:	b8 35 00 00 00       	mov    eax,0x35
   140007843:	f3 0f bc ca          	tzcnt  ecx,edx
   140007847:	d3 ea                	shr    edx,cl
   140007849:	44 8d 51 20          	lea    r10d,[rcx+0x20]
   14000784d:	41 89 50 18          	mov    DWORD PTR [r8+0x18],edx
   140007851:	44 29 d0             	sub    eax,r10d
   140007854:	43 8d 94 11 cd fb ff 	lea    edx,[r9+r10*1-0x433]
   14000785b:	ff 
   14000785c:	89 16                	mov    DWORD PTR [rsi],edx
   14000785e:	89 03                	mov    DWORD PTR [rbx],eax
   140007860:	4c 89 c0             	mov    rax,r8
   140007863:	48 83 c4 28          	add    rsp,0x28
   140007867:	5b                   	pop    rbx
   140007868:	5e                   	pop    rsi
   140007869:	c3                   	ret
   14000786a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140007870:	85 c0                	test   eax,eax
   140007872:	75 3c                	jne    1400078b0 <__d2b_D2A+0xd0>
   140007874:	31 c9                	xor    ecx,ecx
   140007876:	41 c7 40 14 01 00 00 	mov    DWORD PTR [r8+0x14],0x1
   14000787d:	00 
   14000787e:	b8 20 00 00 00       	mov    eax,0x20
   140007883:	f3 0f bc ca          	tzcnt  ecx,edx
   140007887:	d3 ea                	shr    edx,cl
   140007889:	44 8d 89 ee fb ff ff 	lea    r9d,[rcx-0x412]
   140007890:	41 89 50 18          	mov    DWORD PTR [r8+0x18],edx
   140007894:	0f bd d2             	bsr    edx,edx
   140007897:	44 89 0e             	mov    DWORD PTR [rsi],r9d
   14000789a:	83 f2 1f             	xor    edx,0x1f
   14000789d:	29 d0                	sub    eax,edx
   14000789f:	89 03                	mov    DWORD PTR [rbx],eax
   1400078a1:	4c 89 c0             	mov    rax,r8
   1400078a4:	48 83 c4 28          	add    rsp,0x28
   1400078a8:	5b                   	pop    rbx
   1400078a9:	5e                   	pop    rsi
   1400078aa:	c3                   	ret
   1400078ab:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400078b0:	45 31 c9             	xor    r9d,r9d
   1400078b3:	f3 44 0f bc c8       	tzcnt  r9d,eax
   1400078b8:	45 85 c9             	test   r9d,r9d
   1400078bb:	0f 85 9f 00 00 00    	jne    140007960 <__d2b_D2A+0x180>
   1400078c1:	41 89 40 18          	mov    DWORD PTR [r8+0x18],eax
   1400078c5:	41 89 50 1c          	mov    DWORD PTR [r8+0x1c],edx
   1400078c9:	85 d2                	test   edx,edx
   1400078cb:	0f 85 bf 00 00 00    	jne    140007990 <__d2b_D2A+0x1b0>
   1400078d1:	b8 01 00 00 00       	mov    eax,0x1
   1400078d6:	ba 01 00 00 00       	mov    edx,0x1
   1400078db:	41 89 40 14          	mov    DWORD PTR [r8+0x14],eax
   1400078df:	89 d0                	mov    eax,edx
   1400078e1:	41 81 e9 32 04 00 00 	sub    r9d,0x432
   1400078e8:	41 8b 54 90 14       	mov    edx,DWORD PTR [r8+rdx*4+0x14]
   1400078ed:	c1 e0 05             	shl    eax,0x5
   1400078f0:	eb a2                	jmp    140007894 <__d2b_D2A+0xb4>
   1400078f2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400078f8:	45 31 d2             	xor    r10d,r10d
   1400078fb:	f3 44 0f bc d0       	tzcnt  r10d,eax
   140007900:	45 85 d2             	test   r10d,r10d
   140007903:	74 3b                	je     140007940 <__d2b_D2A+0x160>
   140007905:	44 89 d1             	mov    ecx,r10d
   140007908:	41 89 d3             	mov    r11d,edx
   14000790b:	f7 d9                	neg    ecx
   14000790d:	41 d3 e3             	shl    r11d,cl
   140007910:	44 89 d1             	mov    ecx,r10d
   140007913:	d3 e8                	shr    eax,cl
   140007915:	d3 ea                	shr    edx,cl
   140007917:	b9 01 00 00 00       	mov    ecx,0x1
   14000791c:	44 09 d8             	or     eax,r11d
   14000791f:	83 fa 01             	cmp    edx,0x1
   140007922:	41 89 50 1c          	mov    DWORD PTR [r8+0x1c],edx
   140007926:	83 d9 ff             	sbb    ecx,0xffffffff
   140007929:	41 89 40 18          	mov    DWORD PTR [r8+0x18],eax
   14000792d:	b8 35 00 00 00       	mov    eax,0x35
   140007932:	41 89 48 14          	mov    DWORD PTR [r8+0x14],ecx
   140007936:	44 29 d0             	sub    eax,r10d
   140007939:	e9 16 ff ff ff       	jmp    140007854 <__d2b_D2A+0x74>
   14000793e:	66 90                	xchg   ax,ax
   140007940:	41 89 40 18          	mov    DWORD PTR [r8+0x18],eax
   140007944:	b8 35 00 00 00       	mov    eax,0x35
   140007949:	41 89 50 1c          	mov    DWORD PTR [r8+0x1c],edx
   14000794d:	41 c7 40 14 02 00 00 	mov    DWORD PTR [r8+0x14],0x2
   140007954:	00 
   140007955:	e9 fa fe ff ff       	jmp    140007854 <__d2b_D2A+0x74>
   14000795a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140007960:	41 89 d2             	mov    r10d,edx
   140007963:	44 89 c9             	mov    ecx,r9d
   140007966:	41 d3 ea             	shr    r10d,cl
   140007969:	f7 d9                	neg    ecx
   14000796b:	d3 e2                	shl    edx,cl
   14000796d:	44 89 c9             	mov    ecx,r9d
   140007970:	45 89 50 1c          	mov    DWORD PTR [r8+0x1c],r10d
   140007974:	d3 e8                	shr    eax,cl
   140007976:	09 c2                	or     edx,eax
   140007978:	41 83 fa 01          	cmp    r10d,0x1
   14000797c:	19 c0                	sbb    eax,eax
   14000797e:	41 89 50 18          	mov    DWORD PTR [r8+0x18],edx
   140007982:	83 c0 02             	add    eax,0x2
   140007985:	89 c2                	mov    edx,eax
   140007987:	e9 4f ff ff ff       	jmp    1400078db <__d2b_D2A+0xfb>
   14000798c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140007990:	41 c7 40 14 02 00 00 	mov    DWORD PTR [r8+0x14],0x2
   140007997:	00 
   140007998:	b8 40 00 00 00       	mov    eax,0x40
   14000799d:	41 b9 ce fb ff ff    	mov    r9d,0xfffffbce
   1400079a3:	e9 ec fe ff ff       	jmp    140007894 <__d2b_D2A+0xb4>
   1400079a8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400079af:	00 

00000001400079b0 <__strcp_D2A>:
   1400079b0:	48 89 c8             	mov    rax,rcx
   1400079b3:	0f b6 0a             	movzx  ecx,BYTE PTR [rdx]
   1400079b6:	88 08                	mov    BYTE PTR [rax],cl
   1400079b8:	84 c9                	test   cl,cl
   1400079ba:	74 15                	je     1400079d1 <__strcp_D2A+0x21>
   1400079bc:	48 83 c2 01          	add    rdx,0x1
   1400079c0:	0f b6 0a             	movzx  ecx,BYTE PTR [rdx]
   1400079c3:	48 83 c0 01          	add    rax,0x1
   1400079c7:	48 83 c2 01          	add    rdx,0x1
   1400079cb:	88 08                	mov    BYTE PTR [rax],cl
   1400079cd:	84 c9                	test   cl,cl
   1400079cf:	75 ef                	jne    1400079c0 <__strcp_D2A+0x10>
   1400079d1:	c3                   	ret
   1400079d2:	90                   	nop
   1400079d3:	90                   	nop
   1400079d4:	90                   	nop
   1400079d5:	90                   	nop
   1400079d6:	90                   	nop
   1400079d7:	90                   	nop
   1400079d8:	90                   	nop
   1400079d9:	90                   	nop
   1400079da:	90                   	nop
   1400079db:	90                   	nop
   1400079dc:	90                   	nop
   1400079dd:	90                   	nop
   1400079de:	90                   	nop
   1400079df:	90                   	nop
   1400079e0:	90                   	nop
   1400079e1:	90                   	nop
   1400079e2:	90                   	nop
   1400079e3:	90                   	nop
   1400079e4:	90                   	nop
   1400079e5:	90                   	nop
   1400079e6:	90                   	nop
   1400079e7:	90                   	nop
   1400079e8:	90                   	nop
   1400079e9:	90                   	nop
   1400079ea:	90                   	nop
   1400079eb:	90                   	nop
   1400079ec:	90                   	nop
   1400079ed:	90                   	nop
   1400079ee:	90                   	nop
   1400079ef:	90                   	nop
   1400079f0:	90                   	nop
   1400079f1:	90                   	nop
   1400079f2:	90                   	nop
   1400079f3:	90                   	nop
   1400079f4:	90                   	nop
   1400079f5:	90                   	nop
   1400079f6:	90                   	nop
   1400079f7:	90                   	nop
   1400079f8:	90                   	nop
   1400079f9:	90                   	nop
   1400079fa:	90                   	nop
   1400079fb:	90                   	nop
   1400079fc:	90                   	nop
   1400079fd:	90                   	nop
   1400079fe:	90                   	nop
   1400079ff:	90                   	nop

0000000140007a00 <vfprintf>:
   140007a00:	57                   	push   rdi
   140007a01:	56                   	push   rsi
   140007a02:	53                   	push   rbx
   140007a03:	48 83 ec 30          	sub    rsp,0x30
   140007a07:	48 89 cb             	mov    rbx,rcx
   140007a0a:	48 89 d6             	mov    rsi,rdx
   140007a0d:	4c 89 c7             	mov    rdi,r8
   140007a10:	e8 7b 00 00 00       	call   140007a90 <__local_stdio_printf_options>
   140007a15:	45 31 c9             	xor    r9d,r9d
   140007a18:	49 89 f0             	mov    r8,rsi
   140007a1b:	48 89 da             	mov    rdx,rbx
   140007a1e:	48 8b 08             	mov    rcx,QWORD PTR [rax]
   140007a21:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   140007a26:	e8 5d 01 00 00       	call   140007b88 <__stdio_common_vfprintf>
   140007a2b:	48 83 c4 30          	add    rsp,0x30
   140007a2f:	5b                   	pop    rbx
   140007a30:	5e                   	pop    rsi
   140007a31:	5f                   	pop    rdi
   140007a32:	c3                   	ret
   140007a33:	90                   	nop
   140007a34:	90                   	nop
   140007a35:	90                   	nop
   140007a36:	90                   	nop
   140007a37:	90                   	nop
   140007a38:	90                   	nop
   140007a39:	90                   	nop
   140007a3a:	90                   	nop
   140007a3b:	90                   	nop
   140007a3c:	90                   	nop
   140007a3d:	90                   	nop
   140007a3e:	90                   	nop
   140007a3f:	90                   	nop

0000000140007a40 <fprintf>:
   140007a40:	57                   	push   rdi
   140007a41:	56                   	push   rsi
   140007a42:	53                   	push   rbx
   140007a43:	48 83 ec 40          	sub    rsp,0x40
   140007a47:	48 8d 7c 24 70       	lea    rdi,[rsp+0x70]
   140007a4c:	48 89 cb             	mov    rbx,rcx
   140007a4f:	48 89 d6             	mov    rsi,rdx
   140007a52:	4c 89 44 24 70       	mov    QWORD PTR [rsp+0x70],r8
   140007a57:	4c 89 4c 24 78       	mov    QWORD PTR [rsp+0x78],r9
   140007a5c:	48 89 7c 24 38       	mov    QWORD PTR [rsp+0x38],rdi
   140007a61:	e8 2a 00 00 00       	call   140007a90 <__local_stdio_printf_options>
   140007a66:	45 31 c9             	xor    r9d,r9d
   140007a69:	49 89 f0             	mov    r8,rsi
   140007a6c:	48 89 da             	mov    rdx,rbx
   140007a6f:	48 8b 08             	mov    rcx,QWORD PTR [rax]
   140007a72:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   140007a77:	e8 0c 01 00 00       	call   140007b88 <__stdio_common_vfprintf>
   140007a7c:	48 83 c4 40          	add    rsp,0x40
   140007a80:	5b                   	pop    rbx
   140007a81:	5e                   	pop    rsi
   140007a82:	5f                   	pop    rdi
   140007a83:	c3                   	ret
   140007a84:	90                   	nop
   140007a85:	90                   	nop
   140007a86:	90                   	nop
   140007a87:	90                   	nop
   140007a88:	90                   	nop
   140007a89:	90                   	nop
   140007a8a:	90                   	nop
   140007a8b:	90                   	nop
   140007a8c:	90                   	nop
   140007a8d:	90                   	nop
   140007a8e:	90                   	nop
   140007a8f:	90                   	nop

0000000140007a90 <__local_stdio_printf_options>:
   140007a90:	48 8d 05 d9 15 00 00 	lea    rax,[rip+0x15d9]        # 140009070 <options>
   140007a97:	c3                   	ret
   140007a98:	90                   	nop
   140007a99:	90                   	nop
   140007a9a:	90                   	nop
   140007a9b:	90                   	nop
   140007a9c:	90                   	nop
   140007a9d:	90                   	nop
   140007a9e:	90                   	nop
   140007a9f:	90                   	nop

0000000140007aa0 <__p___initenv>:
   140007aa0:	48 8b 05 59 2c 00 00 	mov    rax,QWORD PTR [rip+0x2c59]        # 14000a700 <.refptr.__imp___initenv>
   140007aa7:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140007aaa:	c3                   	ret
   140007aab:	90                   	nop
   140007aac:	90                   	nop
   140007aad:	90                   	nop
   140007aae:	90                   	nop
   140007aaf:	90                   	nop

0000000140007ab0 <_amsg_exit>:
   140007ab0:	53                   	push   rbx
   140007ab1:	48 83 ec 20          	sub    rsp,0x20
   140007ab5:	89 cb                	mov    ebx,ecx
   140007ab7:	b9 02 00 00 00       	mov    ecx,0x2
   140007abc:	e8 af 00 00 00       	call   140007b70 <__acrt_iob_func>
   140007ac1:	41 89 d8             	mov    r8d,ebx
   140007ac4:	48 8d 15 b5 2b 00 00 	lea    rdx,[rip+0x2bb5]        # 14000a680 <.rdata>
   140007acb:	48 89 c1             	mov    rcx,rax
   140007ace:	e8 6d ff ff ff       	call   140007a40 <fprintf>
   140007ad3:	b9 ff 00 00 00       	mov    ecx,0xff
   140007ad8:	e8 23 01 00 00       	call   140007c00 <_exit>
   140007add:	90                   	nop
   140007ade:	90                   	nop
   140007adf:	90                   	nop

0000000140007ae0 <__getmainargs>:
   140007ae0:	55                   	push   rbp
   140007ae1:	57                   	push   rdi
   140007ae2:	56                   	push   rsi
   140007ae3:	53                   	push   rbx
   140007ae4:	48 83 ec 28          	sub    rsp,0x28
   140007ae8:	44 89 cd             	mov    ebp,r9d
   140007aeb:	48 89 d6             	mov    rsi,rdx
   140007aee:	4c 89 c3             	mov    rbx,r8
   140007af1:	48 89 cf             	mov    rdi,rcx
   140007af4:	e8 0f 01 00 00       	call   140007c08 <_initialize_narrow_environment>
   140007af9:	83 fd 01             	cmp    ebp,0x1
   140007afc:	b9 01 00 00 00       	mov    ecx,0x1
   140007b01:	83 d9 ff             	sbb    ecx,0xffffffff
   140007b04:	e8 df 00 00 00       	call   140007be8 <_configure_narrow_argv>
   140007b09:	e8 c2 00 00 00       	call   140007bd0 <__p___argc>
   140007b0e:	8b 00                	mov    eax,DWORD PTR [rax]
   140007b10:	89 07                	mov    DWORD PTR [rdi],eax
   140007b12:	e8 c1 00 00 00       	call   140007bd8 <__p___argv>
   140007b17:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140007b1a:	48 89 06             	mov    QWORD PTR [rsi],rax
   140007b1d:	e8 9e 01 00 00       	call   140007cc0 <__p__environ>
   140007b22:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140007b25:	48 89 03             	mov    QWORD PTR [rbx],rax
   140007b28:	48 8b 44 24 70       	mov    rax,QWORD PTR [rsp+0x70]
   140007b2d:	8b 08                	mov    ecx,DWORD PTR [rax]
   140007b2f:	e8 5c 01 00 00       	call   140007c90 <_set_new_mode>
   140007b34:	31 c0                	xor    eax,eax
   140007b36:	48 83 c4 28          	add    rsp,0x28
   140007b3a:	5b                   	pop    rbx
   140007b3b:	5e                   	pop    rsi
   140007b3c:	5f                   	pop    rdi
   140007b3d:	5d                   	pop    rbp
   140007b3e:	c3                   	ret
   140007b3f:	90                   	nop

0000000140007b40 <memset>:
   140007b40:	ff 25 c2 69 00 00    	jmp    QWORD PTR [rip+0x69c2]        # 14000e508 <__imp_memset>
   140007b46:	90                   	nop
   140007b47:	90                   	nop

0000000140007b48 <strlen>:
   140007b48:	ff 25 c2 69 00 00    	jmp    QWORD PTR [rip+0x69c2]        # 14000e510 <__imp_strlen>
   140007b4e:	90                   	nop
   140007b4f:	90                   	nop

0000000140007b50 <strnlen>:
   140007b50:	ff 25 c2 69 00 00    	jmp    QWORD PTR [rip+0x69c2]        # 14000e518 <__imp_strnlen>
   140007b56:	90                   	nop
   140007b57:	90                   	nop

0000000140007b58 <wcslen>:
   140007b58:	ff 25 c2 69 00 00    	jmp    QWORD PTR [rip+0x69c2]        # 14000e520 <__imp_wcslen>
   140007b5e:	90                   	nop
   140007b5f:	90                   	nop

0000000140007b60 <wcsnlen>:
   140007b60:	ff 25 c2 69 00 00    	jmp    QWORD PTR [rip+0x69c2]        # 14000e528 <__imp_wcsnlen>
   140007b66:	90                   	nop
   140007b67:	90                   	nop
   140007b68:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140007b6f:	00 

0000000140007b70 <__acrt_iob_func>:
   140007b70:	ff 25 32 69 00 00    	jmp    QWORD PTR [rip+0x6932]        # 14000e4a8 <__imp___acrt_iob_func>
   140007b76:	90                   	nop
   140007b77:	90                   	nop

0000000140007b78 <__p__commode>:
   140007b78:	ff 25 32 69 00 00    	jmp    QWORD PTR [rip+0x6932]        # 14000e4b0 <__imp___p__commode>
   140007b7e:	90                   	nop
   140007b7f:	90                   	nop

0000000140007b80 <__p__fmode>:
   140007b80:	ff 25 32 69 00 00    	jmp    QWORD PTR [rip+0x6932]        # 14000e4b8 <__imp___p__fmode>
   140007b86:	90                   	nop
   140007b87:	90                   	nop

0000000140007b88 <__stdio_common_vfprintf>:
   140007b88:	ff 25 32 69 00 00    	jmp    QWORD PTR [rip+0x6932]        # 14000e4c0 <__imp___stdio_common_vfprintf>
   140007b8e:	90                   	nop
   140007b8f:	90                   	nop

0000000140007b90 <fclose>:
   140007b90:	ff 25 32 69 00 00    	jmp    QWORD PTR [rip+0x6932]        # 14000e4c8 <__imp_fclose>
   140007b96:	90                   	nop
   140007b97:	90                   	nop

0000000140007b98 <fflush>:
   140007b98:	ff 25 32 69 00 00    	jmp    QWORD PTR [rip+0x6932]        # 14000e4d0 <__imp_fflush>
   140007b9e:	90                   	nop
   140007b9f:	90                   	nop

0000000140007ba0 <fopen>:
   140007ba0:	ff 25 32 69 00 00    	jmp    QWORD PTR [rip+0x6932]        # 14000e4d8 <__imp_fopen>
   140007ba6:	90                   	nop
   140007ba7:	90                   	nop

0000000140007ba8 <fputc>:
   140007ba8:	ff 25 32 69 00 00    	jmp    QWORD PTR [rip+0x6932]        # 14000e4e0 <__imp_fputc>
   140007bae:	90                   	nop
   140007baf:	90                   	nop

0000000140007bb0 <fread>:
   140007bb0:	ff 25 32 69 00 00    	jmp    QWORD PTR [rip+0x6932]        # 14000e4e8 <__imp_fread>
   140007bb6:	90                   	nop
   140007bb7:	90                   	nop

0000000140007bb8 <fwrite>:
   140007bb8:	ff 25 32 69 00 00    	jmp    QWORD PTR [rip+0x6932]        # 14000e4f0 <__imp_fwrite>
   140007bbe:	90                   	nop
   140007bbf:	90                   	nop

0000000140007bc0 <setvbuf>:
   140007bc0:	ff 25 32 69 00 00    	jmp    QWORD PTR [rip+0x6932]        # 14000e4f8 <__imp_setvbuf>
   140007bc6:	90                   	nop
   140007bc7:	90                   	nop
   140007bc8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140007bcf:	00 

0000000140007bd0 <__p___argc>:
   140007bd0:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e420 <__imp___p___argc>
   140007bd6:	90                   	nop
   140007bd7:	90                   	nop

0000000140007bd8 <__p___argv>:
   140007bd8:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e428 <__imp___p___argv>
   140007bde:	90                   	nop
   140007bdf:	90                   	nop

0000000140007be0 <_cexit>:
   140007be0:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e430 <__imp__cexit>
   140007be6:	90                   	nop
   140007be7:	90                   	nop

0000000140007be8 <_configure_narrow_argv>:
   140007be8:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e438 <__imp__configure_narrow_argv>
   140007bee:	90                   	nop
   140007bef:	90                   	nop

0000000140007bf0 <_crt_atexit>:
   140007bf0:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e440 <__imp__crt_atexit>
   140007bf6:	90                   	nop
   140007bf7:	90                   	nop

0000000140007bf8 <_errno>:
   140007bf8:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e448 <__imp__errno>
   140007bfe:	90                   	nop
   140007bff:	90                   	nop

0000000140007c00 <_exit>:
   140007c00:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e450 <__imp__exit>
   140007c06:	90                   	nop
   140007c07:	90                   	nop

0000000140007c08 <_initialize_narrow_environment>:
   140007c08:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e458 <__imp__initialize_narrow_environment>
   140007c0e:	90                   	nop
   140007c0f:	90                   	nop

0000000140007c10 <_XcptFilter>:
   140007c10:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e460 <__imp__XcptFilter>
   140007c16:	90                   	nop
   140007c17:	90                   	nop

0000000140007c18 <_initterm>:
   140007c18:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e468 <__imp__initterm>
   140007c1e:	90                   	nop
   140007c1f:	90                   	nop

0000000140007c20 <_initterm_e>:
   140007c20:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e470 <__imp__initterm_e>
   140007c26:	90                   	nop
   140007c27:	90                   	nop

0000000140007c28 <__set_app_type>:
   140007c28:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e478 <__imp___set_app_type>
   140007c2e:	90                   	nop
   140007c2f:	90                   	nop

0000000140007c30 <_set_invalid_parameter_handler>:
   140007c30:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e480 <__imp__set_invalid_parameter_handler>
   140007c36:	90                   	nop
   140007c37:	90                   	nop

0000000140007c38 <abort>:
   140007c38:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e488 <__imp_abort>
   140007c3e:	90                   	nop
   140007c3f:	90                   	nop

0000000140007c40 <exit>:
   140007c40:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e490 <__imp_exit>
   140007c46:	90                   	nop
   140007c47:	90                   	nop

0000000140007c48 <strerror>:
   140007c48:	ff 25 4a 68 00 00    	jmp    QWORD PTR [rip+0x684a]        # 14000e498 <__imp_strerror>
   140007c4e:	90                   	nop
   140007c4f:	90                   	nop

0000000140007c50 <memcpy>:
   140007c50:	ff 25 ba 67 00 00    	jmp    QWORD PTR [rip+0x67ba]        # 14000e410 <__imp_memcpy>
   140007c56:	90                   	nop
   140007c57:	90                   	nop
   140007c58:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140007c5f:	00 

0000000140007c60 <__setusermatherr>:
   140007c60:	ff 25 9a 67 00 00    	jmp    QWORD PTR [rip+0x679a]        # 14000e400 <__imp___setusermatherr>
   140007c66:	90                   	nop
   140007c67:	90                   	nop
   140007c68:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140007c6f:	00 

0000000140007c70 <_configthreadlocale>:
   140007c70:	ff 25 72 67 00 00    	jmp    QWORD PTR [rip+0x6772]        # 14000e3e8 <__imp__configthreadlocale>
   140007c76:	90                   	nop
   140007c77:	90                   	nop

0000000140007c78 <localeconv>:
   140007c78:	ff 25 72 67 00 00    	jmp    QWORD PTR [rip+0x6772]        # 14000e3f0 <__imp_localeconv>
   140007c7e:	90                   	nop
   140007c7f:	90                   	nop

0000000140007c80 <_aligned_free>:
   140007c80:	ff 25 32 67 00 00    	jmp    QWORD PTR [rip+0x6732]        # 14000e3b8 <__imp__aligned_free>
   140007c86:	90                   	nop
   140007c87:	90                   	nop

0000000140007c88 <_aligned_malloc>:
   140007c88:	ff 25 32 67 00 00    	jmp    QWORD PTR [rip+0x6732]        # 14000e3c0 <__imp__aligned_malloc>
   140007c8e:	90                   	nop
   140007c8f:	90                   	nop

0000000140007c90 <_set_new_mode>:
   140007c90:	ff 25 32 67 00 00    	jmp    QWORD PTR [rip+0x6732]        # 14000e3c8 <__imp__set_new_mode>
   140007c96:	90                   	nop
   140007c97:	90                   	nop

0000000140007c98 <free>:
   140007c98:	ff 25 32 67 00 00    	jmp    QWORD PTR [rip+0x6732]        # 14000e3d0 <__imp_free>
   140007c9e:	90                   	nop
   140007c9f:	90                   	nop

0000000140007ca0 <malloc>:
   140007ca0:	ff 25 32 67 00 00    	jmp    QWORD PTR [rip+0x6732]        # 14000e3d8 <__imp_malloc>
   140007ca6:	90                   	nop
   140007ca7:	90                   	nop
   140007ca8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140007caf:	00 

0000000140007cb0 <_lock_file>:
   140007cb0:	ff 25 ea 66 00 00    	jmp    QWORD PTR [rip+0x66ea]        # 14000e3a0 <__imp__lock_file>
   140007cb6:	90                   	nop
   140007cb7:	90                   	nop

0000000140007cb8 <_unlock_file>:
   140007cb8:	ff 25 ea 66 00 00    	jmp    QWORD PTR [rip+0x66ea]        # 14000e3a8 <__imp__unlock_file>
   140007cbe:	90                   	nop
   140007cbf:	90                   	nop

0000000140007cc0 <__p__environ>:
   140007cc0:	ff 25 ca 66 00 00    	jmp    QWORD PTR [rip+0x66ca]        # 14000e390 <__imp___p__environ>
   140007cc6:	90                   	nop
   140007cc7:	90                   	nop
   140007cc8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140007ccf:	00 

0000000140007cd0 <mbrtowc>:
   140007cd0:	ff 25 a2 66 00 00    	jmp    QWORD PTR [rip+0x66a2]        # 14000e378 <__imp_mbrtowc>
   140007cd6:	90                   	nop
   140007cd7:	90                   	nop

0000000140007cd8 <wcrtomb>:
   140007cd8:	ff 25 a2 66 00 00    	jmp    QWORD PTR [rip+0x66a2]        # 14000e380 <__imp_wcrtomb>
   140007cde:	90                   	nop
   140007cdf:	90                   	nop

0000000140007ce0 <VirtualQuery>:
   140007ce0:	ff 25 82 66 00 00    	jmp    QWORD PTR [rip+0x6682]        # 14000e368 <__imp_VirtualQuery>
   140007ce6:	90                   	nop
   140007ce7:	90                   	nop

0000000140007ce8 <VirtualProtect>:
   140007ce8:	ff 25 72 66 00 00    	jmp    QWORD PTR [rip+0x6672]        # 14000e360 <__imp_VirtualProtect>
   140007cee:	90                   	nop
   140007cef:	90                   	nop

0000000140007cf0 <Sleep>:
   140007cf0:	ff 25 62 66 00 00    	jmp    QWORD PTR [rip+0x6662]        # 14000e358 <__imp_Sleep>
   140007cf6:	90                   	nop
   140007cf7:	90                   	nop

0000000140007cf8 <SetUnhandledExceptionFilter>:
   140007cf8:	ff 25 52 66 00 00    	jmp    QWORD PTR [rip+0x6652]        # 14000e350 <__imp_SetUnhandledExceptionFilter>
   140007cfe:	90                   	nop
   140007cff:	90                   	nop

0000000140007d00 <LeaveCriticalSection>:
   140007d00:	ff 25 42 66 00 00    	jmp    QWORD PTR [rip+0x6642]        # 14000e348 <__imp_LeaveCriticalSection>
   140007d06:	90                   	nop
   140007d07:	90                   	nop

0000000140007d08 <InitializeCriticalSection>:
   140007d08:	ff 25 32 66 00 00    	jmp    QWORD PTR [rip+0x6632]        # 14000e340 <__imp_InitializeCriticalSection>
   140007d0e:	90                   	nop
   140007d0f:	90                   	nop

0000000140007d10 <GetLastError>:
   140007d10:	ff 25 22 66 00 00    	jmp    QWORD PTR [rip+0x6622]        # 14000e338 <__imp_GetLastError>
   140007d16:	90                   	nop
   140007d17:	90                   	nop

0000000140007d18 <EnterCriticalSection>:
   140007d18:	ff 25 12 66 00 00    	jmp    QWORD PTR [rip+0x6612]        # 14000e330 <__imp_EnterCriticalSection>
   140007d1e:	90                   	nop
   140007d1f:	90                   	nop

0000000140007d20 <DeleteCriticalSection>:
   140007d20:	ff 25 02 66 00 00    	jmp    QWORD PTR [rip+0x6602]        # 14000e328 <__IAT_start__>
   140007d26:	90                   	nop
   140007d27:	90                   	nop
   140007d28:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140007d2f:	00 

0000000140007d30 <clock_gettime64>:
   140007d30:	ff 25 02 68 00 00    	jmp    QWORD PTR [rip+0x6802]        # 14000e538 <__imp_clock_gettime64>
   140007d36:	90                   	nop
   140007d37:	90                   	nop
   140007d38:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140007d3f:	00 

0000000140007d40 <main>:
   140007d40:	41 57                	push   r15
   140007d42:	41 56                	push   r14
   140007d44:	41 55                	push   r13
   140007d46:	41 54                	push   r12
   140007d48:	55                   	push   rbp
   140007d49:	57                   	push   rdi
   140007d4a:	56                   	push   rsi
   140007d4b:	53                   	push   rbx
   140007d4c:	48 81 ec a8 01 00 00 	sub    rsp,0x1a8
   140007d53:	c5 f8 11 b4 24 10 01 	vmovups XMMWORD PTR [rsp+0x110],xmm6
   140007d5a:	00 00 
   140007d5c:	c5 f8 11 bc 24 20 01 	vmovups XMMWORD PTR [rsp+0x120],xmm7
   140007d63:	00 00 
   140007d65:	c5 78 11 84 24 30 01 	vmovups XMMWORD PTR [rsp+0x130],xmm8
   140007d6c:	00 00 
   140007d6e:	c5 78 11 8c 24 40 01 	vmovups XMMWORD PTR [rsp+0x140],xmm9
   140007d75:	00 00 
   140007d77:	c5 78 11 94 24 50 01 	vmovups XMMWORD PTR [rsp+0x150],xmm10
   140007d7e:	00 00 
   140007d80:	c5 78 11 9c 24 60 01 	vmovups XMMWORD PTR [rsp+0x160],xmm11
   140007d87:	00 00 
   140007d89:	c5 78 11 a4 24 70 01 	vmovups XMMWORD PTR [rsp+0x170],xmm12
   140007d90:	00 00 
   140007d92:	c5 78 11 ac 24 80 01 	vmovups XMMWORD PTR [rsp+0x180],xmm13
   140007d99:	00 00 
   140007d9b:	c5 78 11 b4 24 90 01 	vmovups XMMWORD PTR [rsp+0x190],xmm14
   140007da2:	00 00 
   140007da4:	89 ce                	mov    esi,ecx
   140007da6:	48 89 d3             	mov    rbx,rdx
   140007da9:	e8 b2 98 ff ff       	call   140001660 <__main>
   140007dae:	83 fe 04             	cmp    esi,0x4
   140007db1:	74 6a                	je     140007e1d <main+0xdd>
   140007db3:	b8 01 00 00 00       	mov    eax,0x1
   140007db8:	c5 f8 10 b4 24 10 01 	vmovups xmm6,XMMWORD PTR [rsp+0x110]
   140007dbf:	00 00 
   140007dc1:	c5 f8 10 bc 24 20 01 	vmovups xmm7,XMMWORD PTR [rsp+0x120]
   140007dc8:	00 00 
   140007dca:	c5 78 10 84 24 30 01 	vmovups xmm8,XMMWORD PTR [rsp+0x130]
   140007dd1:	00 00 
   140007dd3:	c5 78 10 8c 24 40 01 	vmovups xmm9,XMMWORD PTR [rsp+0x140]
   140007dda:	00 00 
   140007ddc:	c5 78 10 94 24 50 01 	vmovups xmm10,XMMWORD PTR [rsp+0x150]
   140007de3:	00 00 
   140007de5:	c5 78 10 9c 24 60 01 	vmovups xmm11,XMMWORD PTR [rsp+0x160]
   140007dec:	00 00 
   140007dee:	c5 78 10 a4 24 70 01 	vmovups xmm12,XMMWORD PTR [rsp+0x170]
   140007df5:	00 00 
   140007df7:	c5 78 10 ac 24 80 01 	vmovups xmm13,XMMWORD PTR [rsp+0x180]
   140007dfe:	00 00 
   140007e00:	c5 78 10 b4 24 90 01 	vmovups xmm14,XMMWORD PTR [rsp+0x190]
   140007e07:	00 00 
   140007e09:	48 81 c4 a8 01 00 00 	add    rsp,0x1a8
   140007e10:	5b                   	pop    rbx
   140007e11:	5e                   	pop    rsi
   140007e12:	5f                   	pop    rdi
   140007e13:	5d                   	pop    rbp
   140007e14:	41 5c                	pop    r12
   140007e16:	41 5d                	pop    r13
   140007e18:	41 5e                	pop    r14
   140007e1a:	41 5f                	pop    r15
   140007e1c:	c3                   	ret
   140007e1d:	48 8d 94 24 00 01 00 	lea    rdx,[rsp+0x100]
   140007e24:	00 
   140007e25:	b9 01 00 00 00       	mov    ecx,0x1
   140007e2a:	e8 01 ff ff ff       	call   140007d30 <clock_gettime64>
   140007e2f:	48 8b 4b 08          	mov    rcx,QWORD PTR [rbx+0x8]
   140007e33:	4c 8d 84 24 e8 00 00 	lea    r8,[rsp+0xe8]
   140007e3a:	00 
   140007e3b:	48 8d 94 24 e0 00 00 	lea    rdx,[rsp+0xe0]
   140007e42:	00 
   140007e43:	48 8b bc 24 00 01 00 	mov    rdi,QWORD PTR [rsp+0x100]
   140007e4a:	00 
   140007e4b:	44 8b a4 24 08 01 00 	mov    r12d,DWORD PTR [rsp+0x108]
   140007e52:	00 
   140007e53:	e8 78 96 ff ff       	call   1400014d0 <carregar_matriz>
   140007e58:	48 8b 4b 10          	mov    rcx,QWORD PTR [rbx+0x10]
   140007e5c:	48 8d 94 24 f0 00 00 	lea    rdx,[rsp+0xf0]
   140007e63:	00 
   140007e64:	4c 8d 84 24 f8 00 00 	lea    r8,[rsp+0xf8]
   140007e6b:	00 
   140007e6c:	c4 61 f9 6e d0       	vmovq  xmm10,rax
   140007e71:	e8 5a 96 ff ff       	call   1400014d0 <carregar_matriz>
   140007e76:	49 89 c5             	mov    r13,rax
   140007e79:	c4 61 f9 7e d0       	vmovq  rax,xmm10
   140007e7e:	48 85 c0             	test   rax,rax
   140007e81:	74 17                	je     140007e9a <main+0x15a>
   140007e83:	4d 85 ed             	test   r13,r13
   140007e86:	74 12                	je     140007e9a <main+0x15a>
   140007e88:	48 8b ac 24 e8 00 00 	mov    rbp,QWORD PTR [rsp+0xe8]
   140007e8f:	00 
   140007e90:	48 3b ac 24 f0 00 00 	cmp    rbp,QWORD PTR [rsp+0xf0]
   140007e97:	00 
   140007e98:	74 18                	je     140007eb2 <main+0x172>
   140007e9a:	48 8b 3d 17 65 00 00 	mov    rdi,QWORD PTR [rip+0x6517]        # 14000e3b8 <__imp__aligned_free>
   140007ea1:	c4 61 f9 7e d1       	vmovq  rcx,xmm10
   140007ea6:	ff d7                	call   rdi
   140007ea8:	4c 89 e9             	mov    rcx,r13
   140007eab:	ff d7                	call   rdi
   140007ead:	e9 01 ff ff ff       	jmp    140007db3 <main+0x73>
   140007eb2:	48 8b 8c 24 e0 00 00 	mov    rcx,QWORD PTR [rsp+0xe0]
   140007eb9:	00 
   140007eba:	ba 40 00 00 00       	mov    edx,0x40
   140007ebf:	48 0f af 8c 24 f8 00 	imul   rcx,QWORD PTR [rsp+0xf8]
   140007ec6:	00 00 
   140007ec8:	48 c1 e1 02          	shl    rcx,0x2
   140007ecc:	ff 15 ee 64 00 00    	call   QWORD PTR [rip+0x64ee]        # 14000e3c0 <__imp__aligned_malloc>
   140007ed2:	49 89 c6             	mov    r14,rax
   140007ed5:	48 85 c0             	test   rax,rax
   140007ed8:	74 c0                	je     140007e9a <main+0x15a>
   140007eda:	4c 8b 84 24 e0 00 00 	mov    r8,QWORD PTR [rsp+0xe0]
   140007ee1:	00 
   140007ee2:	c5 c8 57 f6          	vxorps xmm6,xmm6,xmm6
   140007ee6:	4c 0f af 84 24 f8 00 	imul   r8,QWORD PTR [rsp+0xf8]
   140007eed:	00 00 
   140007eef:	c4 61 cb 2a df       	vcvtsi2sd xmm11,xmm6,rdi
   140007ef4:	c4 41 4b 2a e4       	vcvtsi2sd xmm12,xmm6,r12d
   140007ef9:	4d 85 c0             	test   r8,r8
   140007efc:	74 0e                	je     140007f0c <main+0x1cc>
   140007efe:	49 c1 e0 02          	shl    r8,0x2
   140007f02:	31 d2                	xor    edx,edx
   140007f04:	48 89 c1             	mov    rcx,rax
   140007f07:	e8 34 fc ff ff       	call   140007b40 <memset>
   140007f0c:	b9 01 00 00 00       	mov    ecx,0x1
   140007f11:	48 8d 94 24 00 01 00 	lea    rdx,[rsp+0x100]
   140007f18:	00 
   140007f19:	e8 12 fe ff ff       	call   140007d30 <clock_gettime64>
   140007f1e:	8b b4 24 08 01 00 00 	mov    esi,DWORD PTR [rsp+0x108]
   140007f25:	b9 20 00 00 00       	mov    ecx,0x20
   140007f2a:	c4 61 cb 2a b4 24 00 	vcvtsi2sd xmm14,xmm6,QWORD PTR [rsp+0x100]
   140007f31:	01 00 00 
   140007f34:	48 6b d1 0c          	imul   rdx,rcx,0xc
   140007f38:	49 89 cf             	mov    r15,rcx
   140007f3b:	48 83 c1 10          	add    rcx,0x10
   140007f3f:	48 81 c2 c0 00 00 00 	add    rdx,0xc0
   140007f46:	48 0f af d1          	imul   rdx,rcx
   140007f4a:	48 81 fa 00 00 0c 00 	cmp    rdx,0xc0000
   140007f51:	76 e1                	jbe    140007f34 <main+0x1f4>
   140007f53:	48 8d 94 24 00 01 00 	lea    rdx,[rsp+0x100]
   140007f5a:	00 
   140007f5b:	b9 01 00 00 00       	mov    ecx,0x1
   140007f60:	e8 cb fd ff ff       	call   140007d30 <clock_gettime64>
   140007f65:	c5 7b 10 05 e3 20 00 	vmovsd xmm8,QWORD PTR [rip+0x20e3]        # 14000a050 <.rdata+0x40>
   140007f6c:	00 
   140007f6d:	4c 8b 84 24 e0 00 00 	mov    r8,QWORD PTR [rsp+0xe0]
   140007f74:	00 
   140007f75:	c5 cb 2a bc 24 08 01 	vcvtsi2sd xmm7,xmm6,DWORD PTR [rsp+0x108]
   140007f7c:	00 00 
   140007f7e:	c4 61 cb 2a ac 24 00 	vcvtsi2sd xmm13,xmm6,QWORD PTR [rsp+0x100]
   140007f85:	01 00 00 
   140007f88:	c4 c1 43 59 f8       	vmulsd xmm7,xmm7,xmm8
   140007f8d:	4d 85 c0             	test   r8,r8
   140007f90:	0f 84 96 06 00 00    	je     14000862c <main+0x8ec>
   140007f96:	48 85 ed             	test   rbp,rbp
   140007f99:	0f 84 8d 06 00 00    	je     14000862c <main+0x8ec>
   140007f9f:	4c 8b a4 24 f8 00 00 	mov    r12,QWORD PTR [rsp+0xf8]
   140007fa6:	00 
   140007fa7:	4c 89 64 24 38       	mov    QWORD PTR [rsp+0x38],r12
   140007fac:	4d 85 e4             	test   r12,r12
   140007faf:	0f 84 77 06 00 00    	je     14000862c <main+0x8ec>
   140007fb5:	41 b9 00 04 00 00    	mov    r9d,0x400
   140007fbb:	41 ba 10 00 00 00    	mov    r10d,0x10
   140007fc1:	4a 8d 04 a5 00 00 00 	lea    rax,[r12*4+0x0]
   140007fc8:	00 
   140007fc9:	62 61 7d 08 6e c6    	vmovd  xmm24,esi
   140007fcf:	4d 39 cf             	cmp    r15,r9
   140007fd2:	48 8d 14 ad 00 00 00 	lea    rdx,[rbp*4+0x0]
   140007fd9:	00 
   140007fda:	62 e1 fd 08 6e f8    	vmovq  xmm23,rax
   140007fe0:	4d 0f 47 f9          	cmova  r15,r9
   140007fe4:	4d 89 f1             	mov    r9,r14
   140007fe7:	62 61 fd 08 6e e2    	vmovq  xmm28,rdx
   140007fed:	4c 89 ea             	mov    rdx,r13
   140007ff0:	4d 39 d7             	cmp    r15,r10
   140007ff3:	4d 0f 43 d7          	cmovae r10,r15
   140007ff7:	4d 29 e9             	sub    r9,r13
   140007ffa:	4c 89 d7             	mov    rdi,r10
   140007ffd:	4d 89 d3             	mov    r11,r10
   140008000:	4c 89 d1             	mov    rcx,r10
   140008003:	c4 c1 f9 6e d2       	vmovq  xmm2,r10
   140008008:	4c 0f af d8          	imul   r11,rax
   14000800c:	62 61 fd 08 6f ea    	vmovdqa64 xmm29,xmm2
   140008012:	31 c0                	xor    eax,eax
   140008014:	4d 0f af e2          	imul   r12,r10
   140008018:	45 31 d2             	xor    r10d,r10d
   14000801b:	48 0f af fd          	imul   rdi,rbp
   14000801f:	48 c1 e1 02          	shl    rcx,0x2
   140008023:	62 41 fd 08 6e db    	vmovq  xmm27,r11
   140008029:	62 41 fd 08 6e cc    	vmovq  xmm25,r12
   14000802f:	c4 e1 f9 6e e9       	vmovq  xmm5,rcx
   140008034:	4d 89 f3             	mov    r11,r14
   140008037:	31 c9                	xor    ecx,ecx
   140008039:	62 61 fd 08 6e d7    	vmovq  xmm26,rdi
   14000803f:	49 89 ee             	mov    r14,rbp
   140008042:	62 41 fd 08 7e ed    	vmovq  r13,xmm29
   140008048:	48 89 8c 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rcx
   14000804f:	00 
   140008050:	48 89 cd             	mov    rbp,rcx
   140008053:	4d 89 c7             	mov    r15,r8
   140008056:	4c 01 e9             	add    rcx,r13
   140008059:	4c 39 c1             	cmp    rcx,r8
   14000805c:	4c 0f 46 f9          	cmovbe r15,rcx
   140008060:	4c 39 fd             	cmp    rbp,r15
   140008063:	0f 83 8d 05 00 00    	jae    1400085f6 <main+0x8b6>
   140008069:	45 31 e4             	xor    r12d,r12d
   14000806c:	48 89 8c 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rcx
   140008073:	00 
   140008074:	48 89 9c 24 f8 01 00 	mov    QWORD PTR [rsp+0x1f8],rbx
   14000807b:	00 
   14000807c:	4c 89 fe             	mov    rsi,r15
   14000807f:	4c 89 a4 24 88 00 00 	mov    QWORD PTR [rsp+0x88],r12
   140008086:	00 
   140008087:	4d 89 df             	mov    r15,r11
   14000808a:	62 81 fd 08 6f cc    	vmovdqa64 xmm17,xmm28
   140008090:	62 81 fd 08 6f d9    	vmovdqa64 xmm19,xmm25
   140008096:	31 db                	xor    ebx,ebx
   140008098:	62 81 fd 08 6f d5    	vmovdqa64 xmm18,xmm29
   14000809e:	48 89 d5             	mov    rbp,rdx
   1400080a1:	4d 89 cb             	mov    r11,r9
   1400080a4:	4c 8b 8c 24 88 00 00 	mov    r9,QWORD PTR [rsp+0x88]
   1400080ab:	00 
   1400080ac:	62 e1 fd 08 7e d7    	vmovq  rdi,xmm18
   1400080b2:	4c 89 ca             	mov    rdx,r9
   1400080b5:	49 01 f9             	add    r9,rdi
   1400080b8:	4d 39 ce             	cmp    r14,r9
   1400080bb:	4c 89 8c 24 88 00 00 	mov    QWORD PTR [rsp+0x88],r9
   1400080c2:	00 
   1400080c3:	4d 0f 46 ce          	cmovbe r9,r14
   1400080c7:	4c 39 ca             	cmp    rdx,r9
   1400080ca:	0f 83 f6 04 00 00    	jae    1400085c6 <main+0x886>
   1400080d0:	48 89 6c 24 58       	mov    QWORD PTR [rsp+0x58],rbp
   1400080d5:	4c 89 b4 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],r14
   1400080dc:	00 
   1400080dd:	4c 89 84 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],r8
   1400080e4:	00 
   1400080e5:	4f 8d 2c 11          	lea    r13,[r9+r10*1]
   1400080e9:	48 89 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rax
   1400080f0:	00 
   1400080f1:	4c 89 94 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],r10
   1400080f8:	00 
   1400080f9:	4c 29 ca             	sub    rdx,r9
   1400080fc:	c4 61 f9 7e d1       	vmovq  rcx,xmm10
   140008101:	4e 8d 24 a9          	lea    r12,[rcx+r13*4]
   140008105:	48 8d 14 95 00 00 00 	lea    rdx,[rdx*4+0x0]
   14000810c:	00 
   14000810d:	4c 89 a4 24 98 00 00 	mov    QWORD PTR [rsp+0x98],r12
   140008114:	00 
   140008115:	c4 e1 f9 6e e2       	vmovq  xmm4,rdx
   14000811a:	4d 89 dc             	mov    r12,r11
   14000811d:	45 31 c9             	xor    r9d,r9d
   140008120:	49 89 c3             	mov    r11,rax
   140008123:	48 8b 7c 24 38       	mov    rdi,QWORD PTR [rsp+0x38]
   140008128:	62 c1 fd 08 7e d0    	vmovq  r8,xmm18
   14000812e:	4d 89 ce             	mov    r14,r9
   140008131:	4d 01 c1             	add    r9,r8
   140008134:	49 39 f9             	cmp    r9,rdi
   140008137:	49 0f 46 f9          	cmovbe rdi,r9
   14000813b:	48 89 7c 24 48       	mov    QWORD PTR [rsp+0x48],rdi
   140008140:	49 39 fe             	cmp    r14,rdi
   140008143:	0f 83 3c 04 00 00    	jae    140008585 <main+0x845>
   140008149:	48 8b 94 24 98 00 00 	mov    rdx,QWORD PTR [rsp+0x98]
   140008150:	00 
   140008151:	4c 29 f7             	sub    rdi,r14
   140008154:	4c 89 5c 24 20       	mov    QWORD PTR [rsp+0x20],r11
   140008159:	4c 8b 84 24 90 00 00 	mov    r8,QWORD PTR [rsp+0x90]
   140008160:	00 
   140008161:	4c 8d 6f ff          	lea    r13,[rdi-0x1]
   140008165:	48 89 7c 24 28       	mov    QWORD PTR [rsp+0x28],rdi
   14000816a:	4c 89 8c 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],r9
   140008171:	00 
   140008172:	48 89 74 24 78       	mov    QWORD PTR [rsp+0x78],rsi
   140008177:	4c 89 9c 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],r11
   14000817e:	00 
   14000817f:	48 89 9c 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rbx
   140008186:	00 
   140008187:	4c 89 a4 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],r12
   14000818e:	00 
   14000818f:	4e 8d 54 25 00       	lea    r10,[rbp+r12*1+0x0]
   140008194:	4c 89 6c 24 50       	mov    QWORD PTR [rsp+0x50],r13
   140008199:	4b 8d 04 9f          	lea    rax,[r15+r11*4]
   14000819d:	4c 89 e1             	mov    rcx,r12
   1400081a0:	48 c1 ef 04          	shr    rdi,0x4
   1400081a4:	48 89 54 24 30       	mov    QWORD PTR [rsp+0x30],rdx
   1400081a9:	49 89 fd             	mov    r13,rdi
   1400081ac:	49 c1 e5 04          	shl    r13,0x4
   1400081b0:	48 c1 e7 06          	shl    rdi,0x6
   1400081b4:	90                   	nop
   1400081b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400081bc:	00 00 00 00 
   1400081c0:	c4 c1 f9 7e e3       	vmovq  r11,xmm4
   1400081c5:	48 8b 5c 24 20       	mov    rbx,QWORD PTR [rsp+0x20]
   1400081ca:	48 8b 74 24 30       	mov    rsi,QWORD PTR [rsp+0x30]
   1400081cf:	4c 8d 61 fc          	lea    r12,[rcx-0x4]
   1400081d3:	4c 8b 8c 24 80 00 00 	mov    r9,QWORD PTR [rsp+0x80]
   1400081da:	00 
   1400081db:	4c 89 64 24 40       	mov    QWORD PTR [rsp+0x40],r12
   1400081e0:	4c 89 44 24 68       	mov    QWORD PTR [rsp+0x68],r8
   1400081e5:	48 89 4c 24 70       	mov    QWORD PTR [rsp+0x70],rcx
   1400081ea:	4c 29 f3             	sub    rbx,r14
   1400081ed:	4e 8d 1c 1e          	lea    r11,[rsi+r11*1]
   1400081f1:	48 89 5c 24 60       	mov    QWORD PTR [rsp+0x60],rbx
   1400081f6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   1400081fd:	00 00 00 
   140008200:	c4 c1 7a 10 0b       	vmovss xmm1,DWORD PTR [r11]
   140008205:	48 8b 4c 24 40       	mov    rcx,QWORD PTR [rsp+0x40]
   14000820a:	4e 8d 04 8d 00 00 00 	lea    r8,[r9*4+0x0]
   140008211:	00 
   140008212:	4c 29 c1             	sub    rcx,r8
   140008215:	62 72 7d 48 18 c9    	vbroadcastss zmm9,xmm1
   14000821b:	48 83 f9 38          	cmp    rcx,0x38
   14000821f:	0f 86 ab 05 00 00    	jbe    1400087d0 <main+0xa90>
   140008225:	48 83 7c 24 50 0e    	cmp    QWORD PTR [rsp+0x50],0xe
   14000822b:	0f 86 3b 07 00 00    	jbe    14000896c <main+0xc2c>
   140008231:	48 8d 57 c0          	lea    rdx,[rdi-0x40]
   140008235:	4c 03 44 24 58       	add    r8,QWORD PTR [rsp+0x58]
   14000823a:	62 d1 7c 48 28 c1    	vmovaps zmm0,zmm9
   140008240:	31 f6                	xor    esi,esi
   140008242:	48 c1 ea 06          	shr    rdx,0x6
   140008246:	48 ff c2             	inc    rdx
   140008249:	83 e2 07             	and    edx,0x7
   14000824c:	0f 84 e2 00 00 00    	je     140008334 <main+0x5f4>
   140008252:	48 83 fa 01          	cmp    rdx,0x1
   140008256:	0f 84 b6 00 00 00    	je     140008312 <main+0x5d2>
   14000825c:	48 83 fa 02          	cmp    rdx,0x2
   140008260:	0f 84 93 00 00 00    	je     1400082f9 <main+0x5b9>
   140008266:	48 83 fa 03          	cmp    rdx,0x3
   14000826a:	74 74                	je     1400082e0 <main+0x5a0>
   14000826c:	48 83 fa 04          	cmp    rdx,0x4
   140008270:	74 55                	je     1400082c7 <main+0x587>
   140008272:	48 83 fa 05          	cmp    rdx,0x5
   140008276:	74 36                	je     1400082ae <main+0x56e>
   140008278:	48 83 fa 06          	cmp    rdx,0x6
   14000827c:	74 17                	je     140008295 <main+0x555>
   14000827e:	62 c1 7c 48 10 00    	vmovups zmm16,ZMMWORD PTR [r8]
   140008284:	62 e2 35 48 a8 00    	vfmadd213ps zmm16,zmm9,ZMMWORD PTR [rax]
   14000828a:	be 40 00 00 00       	mov    esi,0x40
   14000828f:	62 e1 7c 48 11 00    	vmovups ZMMWORD PTR [rax],zmm16
   140008295:	62 c1 7c 48 10 24 30 	vmovups zmm20,ZMMWORD PTR [r8+rsi*1]
   14000829c:	62 e2 7d 48 a8 24 30 	vfmadd213ps zmm20,zmm0,ZMMWORD PTR [rax+rsi*1]
   1400082a3:	62 e1 7c 48 11 24 30 	vmovups ZMMWORD PTR [rax+rsi*1],zmm20
   1400082aa:	48 83 c6 40          	add    rsi,0x40
   1400082ae:	62 c1 7c 48 10 2c 30 	vmovups zmm21,ZMMWORD PTR [r8+rsi*1]
   1400082b5:	62 e2 7d 48 a8 2c 30 	vfmadd213ps zmm21,zmm0,ZMMWORD PTR [rax+rsi*1]
   1400082bc:	62 e1 7c 48 11 2c 30 	vmovups ZMMWORD PTR [rax+rsi*1],zmm21
   1400082c3:	48 83 c6 40          	add    rsi,0x40
   1400082c7:	62 c1 7c 48 10 34 30 	vmovups zmm22,ZMMWORD PTR [r8+rsi*1]
   1400082ce:	62 e2 7d 48 a8 34 30 	vfmadd213ps zmm22,zmm0,ZMMWORD PTR [rax+rsi*1]
   1400082d5:	62 e1 7c 48 11 34 30 	vmovups ZMMWORD PTR [rax+rsi*1],zmm22
   1400082dc:	48 83 c6 40          	add    rsi,0x40
   1400082e0:	62 41 7c 48 10 34 30 	vmovups zmm30,ZMMWORD PTR [r8+rsi*1]
   1400082e7:	62 62 7d 48 a8 34 30 	vfmadd213ps zmm30,zmm0,ZMMWORD PTR [rax+rsi*1]
   1400082ee:	62 61 7c 48 11 34 30 	vmovups ZMMWORD PTR [rax+rsi*1],zmm30
   1400082f5:	48 83 c6 40          	add    rsi,0x40
   1400082f9:	62 41 7c 48 10 3c 30 	vmovups zmm31,ZMMWORD PTR [r8+rsi*1]
   140008300:	62 62 7d 48 a8 3c 30 	vfmadd213ps zmm31,zmm0,ZMMWORD PTR [rax+rsi*1]
   140008307:	62 61 7c 48 11 3c 30 	vmovups ZMMWORD PTR [rax+rsi*1],zmm31
   14000830e:	48 83 c6 40          	add    rsi,0x40
   140008312:	62 c1 7c 48 10 04 30 	vmovups zmm16,ZMMWORD PTR [r8+rsi*1]
   140008319:	62 e2 7d 48 a8 04 30 	vfmadd213ps zmm16,zmm0,ZMMWORD PTR [rax+rsi*1]
   140008320:	62 e1 7c 48 11 04 30 	vmovups ZMMWORD PTR [rax+rsi*1],zmm16
   140008327:	48 83 c6 40          	add    rsi,0x40
   14000832b:	48 39 fe             	cmp    rsi,rdi
   14000832e:	0f 84 cd 00 00 00    	je     140008401 <main+0x6c1>
   140008334:	62 c1 7c 48 10 24 30 	vmovups zmm20,ZMMWORD PTR [r8+rsi*1]
   14000833b:	62 e2 7d 48 a8 24 30 	vfmadd213ps zmm20,zmm0,ZMMWORD PTR [rax+rsi*1]
   140008342:	62 e1 7c 48 11 24 30 	vmovups ZMMWORD PTR [rax+rsi*1],zmm20
   140008349:	62 c1 7c 48 10 6c 30 	vmovups zmm21,ZMMWORD PTR [r8+rsi*1+0x40]
   140008350:	01 
   140008351:	62 e2 7d 48 a8 6c 06 	vfmadd213ps zmm21,zmm0,ZMMWORD PTR [rsi+rax*1+0x40]
   140008358:	01 
   140008359:	62 e1 7c 48 11 6c 06 	vmovups ZMMWORD PTR [rsi+rax*1+0x40],zmm21
   140008360:	01 
   140008361:	62 c1 7c 48 10 74 30 	vmovups zmm22,ZMMWORD PTR [r8+rsi*1+0x80]
   140008368:	02 
   140008369:	62 e2 7d 48 a8 74 06 	vfmadd213ps zmm22,zmm0,ZMMWORD PTR [rsi+rax*1+0x80]
   140008370:	02 
   140008371:	62 e1 7c 48 11 74 06 	vmovups ZMMWORD PTR [rsi+rax*1+0x80],zmm22
   140008378:	02 
   140008379:	62 d1 7c 48 10 5c 30 	vmovups zmm3,ZMMWORD PTR [r8+rsi*1+0xc0]
   140008380:	03 
   140008381:	62 f2 7d 48 a8 5c 06 	vfmadd213ps zmm3,zmm0,ZMMWORD PTR [rsi+rax*1+0xc0]
   140008388:	03 
   140008389:	62 f1 7c 48 11 5c 06 	vmovups ZMMWORD PTR [rsi+rax*1+0xc0],zmm3
   140008390:	03 
   140008391:	62 d1 7c 48 10 54 30 	vmovups zmm2,ZMMWORD PTR [r8+rsi*1+0x100]
   140008398:	04 
   140008399:	62 f2 7d 48 a8 54 06 	vfmadd213ps zmm2,zmm0,ZMMWORD PTR [rsi+rax*1+0x100]
   1400083a0:	04 
   1400083a1:	62 f1 7c 48 11 54 06 	vmovups ZMMWORD PTR [rsi+rax*1+0x100],zmm2
   1400083a8:	04 
   1400083a9:	62 d1 7c 48 10 5c 30 	vmovups zmm3,ZMMWORD PTR [r8+rsi*1+0x140]
   1400083b0:	05 
   1400083b1:	62 f2 7d 48 a8 5c 06 	vfmadd213ps zmm3,zmm0,ZMMWORD PTR [rsi+rax*1+0x140]
   1400083b8:	05 
   1400083b9:	62 f1 7c 48 11 5c 06 	vmovups ZMMWORD PTR [rsi+rax*1+0x140],zmm3
   1400083c0:	05 
   1400083c1:	62 d1 7c 48 10 54 30 	vmovups zmm2,ZMMWORD PTR [r8+rsi*1+0x180]
   1400083c8:	06 
   1400083c9:	62 f2 7d 48 a8 54 06 	vfmadd213ps zmm2,zmm0,ZMMWORD PTR [rsi+rax*1+0x180]
   1400083d0:	06 
   1400083d1:	62 f1 7c 48 11 54 06 	vmovups ZMMWORD PTR [rsi+rax*1+0x180],zmm2
   1400083d8:	06 
   1400083d9:	62 d1 7c 48 10 5c 30 	vmovups zmm3,ZMMWORD PTR [r8+rsi*1+0x1c0]
   1400083e0:	07 
   1400083e1:	62 f2 7d 48 a8 5c 06 	vfmadd213ps zmm3,zmm0,ZMMWORD PTR [rsi+rax*1+0x1c0]
   1400083e8:	07 
   1400083e9:	48 81 c6 00 02 00 00 	add    rsi,0x200
   1400083f0:	62 f1 7c 48 11 5c 06 	vmovups ZMMWORD PTR [rsi+rax*1-0x40],zmm3
   1400083f7:	ff 
   1400083f8:	48 39 fe             	cmp    rsi,rdi
   1400083fb:	0f 85 33 ff ff ff    	jne    140008334 <main+0x5f4>
   140008401:	4c 89 eb             	mov    rbx,r13
   140008404:	4c 3b 6c 24 28       	cmp    r13,QWORD PTR [rsp+0x28]
   140008409:	0f 84 01 01 00 00    	je     140008510 <main+0x7d0>
   14000840f:	4b 8d 4c 35 00       	lea    rcx,[r13+r14*1+0x0]
   140008414:	4c 8b 44 24 28       	mov    r8,QWORD PTR [rsp+0x28]
   140008419:	4b 8d 34 31          	lea    rsi,[r9+r14*1]
   14000841d:	49 29 d8             	sub    r8,rbx
   140008420:	4d 8d 60 ff          	lea    r12,[r8-0x1]
   140008424:	49 83 fc 06          	cmp    r12,0x6
   140008428:	0f 86 48 05 00 00    	jbe    140008976 <main+0xc36>
   14000842e:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   140008433:	c5 7c 29 c8          	vmovaps ymm0,ymm9
   140008437:	4c 8d 24 13          	lea    r12,[rbx+rdx*1]
   14000843b:	48 8d 14 1e          	lea    rdx,[rsi+rbx*1]
   14000843f:	c4 81 7c 10 14 a7    	vmovups ymm2,YMMWORD PTR [r15+r12*4]
   140008445:	c4 e2 6d 98 44 95 00 	vfmadd132ps ymm0,ymm2,YMMWORD PTR [rbp+rdx*4+0x0]
   14000844c:	c4 81 7c 11 04 a7    	vmovups YMMWORD PTR [r15+r12*4],ymm0
   140008452:	4d 89 c4             	mov    r12,r8
   140008455:	49 83 e4 f8          	and    r12,0xfffffffffffffff8
   140008459:	41 f6 c0 07          	test   r8b,0x7
   14000845d:	0f 84 ad 00 00 00    	je     140008510 <main+0x7d0>
   140008463:	4c 01 e1             	add    rcx,r12
   140008466:	4d 29 e0             	sub    r8,r12
   140008469:	49 8d 50 ff          	lea    rdx,[r8-0x1]
   14000846d:	48 83 fa 02          	cmp    rdx,0x2
   140008471:	76 32                	jbe    1400084a5 <main+0x765>
   140008473:	4c 01 e3             	add    rbx,r12
   140008476:	4c 8b 64 24 20       	mov    r12,QWORD PTR [rsp+0x20]
   14000847b:	48 01 de             	add    rsi,rbx
   14000847e:	49 8d 14 1c          	lea    rdx,[r12+rbx*1]
   140008482:	4c 89 c3             	mov    rbx,r8
   140008485:	c4 c1 78 10 1c 97    	vmovups xmm3,XMMWORD PTR [r15+rdx*4]
   14000848b:	c4 62 61 98 4c b5 00 	vfmadd132ps xmm9,xmm3,XMMWORD PTR [rbp+rsi*4+0x0]
   140008492:	48 83 e3 fc          	and    rbx,0xfffffffffffffffc
   140008496:	41 83 e0 03          	and    r8d,0x3
   14000849a:	c4 41 78 11 0c 97    	vmovups XMMWORD PTR [r15+rdx*4],xmm9
   1400084a0:	74 6e                	je     140008510 <main+0x7d0>
   1400084a2:	48 01 d9             	add    rcx,rbx
   1400084a5:	48 8b 74 24 60       	mov    rsi,QWORD PTR [rsp+0x60]
   1400084aa:	4d 8d 24 09          	lea    r12,[r9+rcx*1]
   1400084ae:	48 8b 54 24 48       	mov    rdx,QWORD PTR [rsp+0x48]
   1400084b3:	c4 21 7a 10 4c a5 00 	vmovss xmm9,DWORD PTR [rbp+r12*4+0x0]
   1400084ba:	4c 8d 04 0e          	lea    r8,[rsi+rcx*1]
   1400084be:	c4 02 71 a9 0c 87    	vfmadd213ss xmm9,xmm1,DWORD PTR [r15+r8*4]
   1400084c4:	c4 01 7a 11 0c 87    	vmovss DWORD PTR [r15+r8*4],xmm9
   1400084ca:	4c 8d 41 01          	lea    r8,[rcx+0x1]
   1400084ce:	49 39 d0             	cmp    r8,rdx
   1400084d1:	73 3d                	jae    140008510 <main+0x7d0>
   1400084d3:	4a 8d 1c 06          	lea    rbx,[rsi+r8*1]
   1400084d7:	4d 01 c8             	add    r8,r9
   1400084da:	48 83 c1 02          	add    rcx,0x2
   1400084de:	c4 a1 7a 10 44 85 00 	vmovss xmm0,DWORD PTR [rbp+r8*4+0x0]
   1400084e5:	c4 c2 71 a9 04 9f    	vfmadd213ss xmm0,xmm1,DWORD PTR [r15+rbx*4]
   1400084eb:	c4 c1 7a 11 04 9f    	vmovss DWORD PTR [r15+rbx*4],xmm0
   1400084f1:	48 39 d1             	cmp    rcx,rdx
   1400084f4:	73 1a                	jae    140008510 <main+0x7d0>
   1400084f6:	48 8d 34 0e          	lea    rsi,[rsi+rcx*1]
   1400084fa:	4c 01 c9             	add    rcx,r9
   1400084fd:	c4 c1 7a 10 14 b7    	vmovss xmm2,DWORD PTR [r15+rsi*4]
   140008503:	c4 e2 69 99 4c 8d 00 	vfmadd132ss xmm1,xmm2,DWORD PTR [rbp+rcx*4+0x0]
   14000850a:	c4 c1 7a 11 0c b7    	vmovss DWORD PTR [r15+rsi*4],xmm1
   140008510:	4c 03 4c 24 38       	add    r9,QWORD PTR [rsp+0x38]
   140008515:	49 83 c3 04          	add    r11,0x4
   140008519:	4c 39 5c 24 30       	cmp    QWORD PTR [rsp+0x30],r11
   14000851e:	0f 85 dc fc ff ff    	jne    140008200 <main+0x4c0>
   140008524:	4c 8b 44 24 68       	mov    r8,QWORD PTR [rsp+0x68]
   140008529:	48 8b 4c 24 70       	mov    rcx,QWORD PTR [rsp+0x70]
   14000852e:	62 c1 fd 08 7e f9    	vmovq  r9,xmm23
   140008534:	48 8b 54 24 38       	mov    rdx,QWORD PTR [rsp+0x38]
   140008539:	62 c1 fd 08 7e cb    	vmovq  r11,xmm17
   14000853f:	48 01 54 24 20       	add    QWORD PTR [rsp+0x20],rdx
   140008544:	4c 01 5c 24 30       	add    QWORD PTR [rsp+0x30],r11
   140008549:	4d 01 ca             	add    r10,r9
   14000854c:	4c 01 c8             	add    rax,r9
   14000854f:	49 ff c0             	inc    r8
   140008552:	4c 01 c9             	add    rcx,r9
   140008555:	4c 39 44 24 78       	cmp    QWORD PTR [rsp+0x78],r8
   14000855a:	0f 85 60 fc ff ff    	jne    1400081c0 <main+0x480>
   140008560:	4c 8b 8c 24 c8 00 00 	mov    r9,QWORD PTR [rsp+0xc8]
   140008567:	00 
   140008568:	48 8b 74 24 78       	mov    rsi,QWORD PTR [rsp+0x78]
   14000856d:	4c 8b 9c 24 d0 00 00 	mov    r11,QWORD PTR [rsp+0xd0]
   140008574:	00 
   140008575:	48 8b 9c 24 80 00 00 	mov    rbx,QWORD PTR [rsp+0x80]
   14000857c:	00 
   14000857d:	4c 8b a4 24 d8 00 00 	mov    r12,QWORD PTR [rsp+0xd8]
   140008584:	00 
   140008585:	62 e1 fd 08 7e d0    	vmovq  rax,xmm18
   14000858b:	c4 e1 f9 7e ef       	vmovq  rdi,xmm5
   140008590:	48 01 7c 24 58       	add    QWORD PTR [rsp+0x58],rdi
   140008595:	49 01 c3             	add    r11,rax
   140008598:	4c 3b 4c 24 38       	cmp    r9,QWORD PTR [rsp+0x38]
   14000859d:	0f 82 80 fb ff ff    	jb     140008123 <main+0x3e3>
   1400085a3:	4c 8b b4 24 a8 00 00 	mov    r14,QWORD PTR [rsp+0xa8]
   1400085aa:	00 
   1400085ab:	4c 8b 84 24 b0 00 00 	mov    r8,QWORD PTR [rsp+0xb0]
   1400085b2:	00 
   1400085b3:	4d 89 e3             	mov    r11,r12
   1400085b6:	48 8b 84 24 b8 00 00 	mov    rax,QWORD PTR [rsp+0xb8]
   1400085bd:	00 
   1400085be:	4c 8b 94 24 c0 00 00 	mov    r10,QWORD PTR [rsp+0xc0]
   1400085c5:	00 
   1400085c6:	62 c1 fd 08 7e dd    	vmovq  r13,xmm19
   1400085cc:	4c 01 eb             	add    rbx,r13
   1400085cf:	4c 39 b4 24 88 00 00 	cmp    QWORD PTR [rsp+0x88],r14
   1400085d6:	00 
   1400085d7:	0f 82 c7 fa ff ff    	jb     1400080a4 <main+0x364>
   1400085dd:	48 8b 8c 24 a0 00 00 	mov    rcx,QWORD PTR [rsp+0xa0]
   1400085e4:	00 
   1400085e5:	48 8b 9c 24 f8 01 00 	mov    rbx,QWORD PTR [rsp+0x1f8]
   1400085ec:	00 
   1400085ed:	4d 89 d9             	mov    r9,r11
   1400085f0:	48 89 ea             	mov    rdx,rbp
   1400085f3:	4d 89 fb             	mov    r11,r15
   1400085f6:	62 61 fd 08 7e cd    	vmovq  rbp,xmm25
   1400085fc:	62 41 fd 08 7e d7    	vmovq  r15,xmm26
   140008602:	62 61 fd 08 7e de    	vmovq  rsi,xmm27
   140008608:	48 01 e8             	add    rax,rbp
   14000860b:	4d 01 fa             	add    r10,r15
   14000860e:	49 01 f1             	add    r9,rsi
   140008611:	4c 39 c1             	cmp    rcx,r8
   140008614:	0f 82 28 fa ff ff    	jb     140008042 <main+0x302>
   14000861a:	4c 89 f5             	mov    rbp,r14
   14000861d:	49 89 d5             	mov    r13,rdx
   140008620:	62 61 7d 08 7e c6    	vmovd  esi,xmm24
   140008626:	4d 89 de             	mov    r14,r11
   140008629:	c5 f8 77             	vzeroupper
   14000862c:	48 8d 94 24 00 01 00 	lea    rdx,[rsp+0x100]
   140008633:	00 
   140008634:	b9 01 00 00 00       	mov    ecx,0x1
   140008639:	e8 f2 f6 ff ff       	call   140007d30 <clock_gettime64>
   14000863e:	c5 cb 2a ac 24 08 01 	vcvtsi2sd xmm5,xmm6,DWORD PTR [rsp+0x108]
   140008645:	00 00 
   140008647:	c4 e1 cb 2a a4 24 00 	vcvtsi2sd xmm4,xmm6,QWORD PTR [rsp+0x100]
   14000864e:	01 00 00 
   140008651:	48 8d 94 24 00 01 00 	lea    rdx,[rsp+0x100]
   140008658:	00 
   140008659:	c4 c2 91 9b e8       	vfmsub132sd xmm5,xmm13,xmm8
   14000865e:	c5 db 5c ff          	vsubsd xmm7,xmm4,xmm7
   140008662:	b9 01 00 00 00       	mov    ecx,0x1
   140008667:	c5 43 58 cd          	vaddsd xmm9,xmm7,xmm5
   14000866b:	e8 c0 f6 ff ff       	call   140007d30 <clock_gettime64>
   140008670:	48 8b 4b 18          	mov    rcx,QWORD PTR [rbx+0x18]
   140008674:	48 8d 15 98 19 00 00 	lea    rdx,[rip+0x1998]        # 14000a013 <.rdata+0x3>
   14000867b:	c4 e1 cb 2a bc 24 00 	vcvtsi2sd xmm7,xmm6,QWORD PTR [rsp+0x100]
   140008682:	01 00 00 
   140008685:	c5 4b 2a ac 24 08 01 	vcvtsi2sd xmm13,xmm6,DWORD PTR [rsp+0x108]
   14000868c:	00 00 
   14000868e:	e8 0d f5 ff ff       	call   140007ba0 <fopen>
   140008693:	49 89 c1             	mov    r9,rax
   140008696:	48 85 c0             	test   rax,rax
   140008699:	74 67                	je     140008702 <main+0x9c2>
   14000869b:	41 b8 01 00 00 00    	mov    r8d,0x1
   1400086a1:	ba 08 00 00 00       	mov    edx,0x8
   1400086a6:	48 8d 8c 24 e0 00 00 	lea    rcx,[rsp+0xe0]
   1400086ad:	00 
   1400086ae:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   1400086b3:	e8 00 f5 ff ff       	call   140007bb8 <fwrite>
   1400086b8:	4c 8b 4c 24 20       	mov    r9,QWORD PTR [rsp+0x20]
   1400086bd:	41 b8 01 00 00 00    	mov    r8d,0x1
   1400086c3:	ba 08 00 00 00       	mov    edx,0x8
   1400086c8:	48 8d 8c 24 f8 00 00 	lea    rcx,[rsp+0xf8]
   1400086cf:	00 
   1400086d0:	e8 e3 f4 ff ff       	call   140007bb8 <fwrite>
   1400086d5:	4c 8b 84 24 e0 00 00 	mov    r8,QWORD PTR [rsp+0xe0]
   1400086dc:	00 
   1400086dd:	4c 8b 4c 24 20       	mov    r9,QWORD PTR [rsp+0x20]
   1400086e2:	4c 89 f1             	mov    rcx,r14
   1400086e5:	4c 0f af 84 24 f8 00 	imul   r8,QWORD PTR [rsp+0xf8]
   1400086ec:	00 00 
   1400086ee:	ba 04 00 00 00       	mov    edx,0x4
   1400086f3:	e8 c0 f4 ff ff       	call   140007bb8 <fwrite>
   1400086f8:	48 8b 4c 24 20       	mov    rcx,QWORD PTR [rsp+0x20]
   1400086fd:	e8 8e f4 ff ff       	call   140007b90 <fclose>
   140008702:	48 8d 94 24 00 01 00 	lea    rdx,[rsp+0x100]
   140008709:	00 
   14000870a:	b9 01 00 00 00       	mov    ecx,0x1
   14000870f:	e8 1c f6 ff ff       	call   140007d30 <clock_gettime64>
   140008714:	c5 f9 6e d6          	vmovd  xmm2,esi
   140008718:	c4 e3 69 22 9c 24 08 	vpinsrd xmm3,xmm2,DWORD PTR [rsp+0x108],0x1
   14000871f:	01 00 00 01 
   140008723:	c4 e1 cb 2a 8c 24 00 	vcvtsi2sd xmm1,xmm6,QWORD PTR [rsp+0x100]
   14000872a:	01 00 00 
   14000872d:	c4 41 73 58 f6       	vaddsd xmm14,xmm1,xmm14
   140008732:	62 f1 cf 08 7b 6c 24 	vcvtusi2sd xmm5,xmm6,QWORD PTR [rsp+0xe0]
   140008739:	1c 
   14000873a:	c4 41 1b 58 e5       	vaddsd xmm12,xmm12,xmm13
   14000873f:	c4 41 f9 7e c8       	vmovq  r8,xmm9
   140008744:	c4 41 43 58 db       	vaddsd xmm11,xmm7,xmm11
   140008749:	48 8d 0d c8 18 00 00 	lea    rcx,[rip+0x18c8]        # 14000a018 <.rdata+0x8>
   140008750:	c4 42 a1 99 e0       	vfmadd132sd xmm12,xmm11,xmm8
   140008755:	c5 fa e6 e3          	vcvtdq2pd xmm4,xmm3
   140008759:	c5 d9 15 c4          	vunpckhpd xmm0,xmm4,xmm4
   14000875d:	c5 f9 58 cc          	vaddpd xmm1,xmm0,xmm4
   140008761:	c4 c2 89 99 c8       	vfmadd132sd xmm1,xmm14,xmm8
   140008766:	62 71 cf 08 7b f5    	vcvtusi2sd xmm14,xmm6,rbp
   14000876c:	62 f1 cf 08 7b 74 24 	vcvtusi2sd xmm6,xmm6,QWORD PTR [rsp+0xf8]
   140008773:	1f 
   140008774:	c5 cb 59 1d dc 18 00 	vmulsd xmm3,xmm6,QWORD PTR [rip+0x18dc]        # 14000a058 <.rdata+0x48>
   14000877b:	00 
   14000877c:	c4 c1 53 59 d6       	vmulsd xmm2,xmm5,xmm14
   140008781:	c4 c1 73 5c cc       	vsubsd xmm1,xmm1,xmm12
   140008786:	c4 e1 f9 7e ca       	vmovq  rdx,xmm1
   14000878b:	c5 eb 59 e3          	vmulsd xmm4,xmm2,xmm3
   14000878f:	c5 79 29 ca          	vmovapd xmm2,xmm9
   140008793:	c4 c1 5b 5e c1       	vdivsd xmm0,xmm4,xmm9
   140008798:	c4 c1 f9 7e c1       	vmovq  r9,xmm0
   14000879d:	c5 f9 28 d8          	vmovapd xmm3,xmm0
   1400087a1:	e8 da 96 ff ff       	call   140001e80 <__mingw_printf>
   1400087a6:	4c 8b 25 0b 5c 00 00 	mov    r12,QWORD PTR [rip+0x5c0b]        # 14000e3b8 <__imp__aligned_free>
   1400087ad:	c4 61 f9 7e d1       	vmovq  rcx,xmm10
   1400087b2:	41 ff d4             	call   r12
   1400087b5:	4c 89 e9             	mov    rcx,r13
   1400087b8:	41 ff d4             	call   r12
   1400087bb:	4c 89 f1             	mov    rcx,r14
   1400087be:	41 ff d4             	call   r12
   1400087c1:	31 c0                	xor    eax,eax
   1400087c3:	e9 f0 f5 ff ff       	jmp    140007db8 <main+0x78>
   1400087c8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400087cf:	00 
   1400087d0:	4c 8b 64 24 48       	mov    r12,QWORD PTR [rsp+0x48]
   1400087d5:	49 01 e8             	add    r8,rbp
   1400087d8:	4c 89 f1             	mov    rcx,r14
   1400087db:	4d 29 f4             	sub    r12,r14
   1400087de:	41 83 e4 07          	and    r12d,0x7
   1400087e2:	0f 84 cb 00 00 00    	je     1400088b3 <main+0xb73>
   1400087e8:	49 83 fc 01          	cmp    r12,0x1
   1400087ec:	0f 84 a1 00 00 00    	je     140008893 <main+0xb53>
   1400087f2:	49 83 fc 02          	cmp    r12,0x2
   1400087f6:	0f 84 82 00 00 00    	je     14000887e <main+0xb3e>
   1400087fc:	49 83 fc 03          	cmp    r12,0x3
   140008800:	74 67                	je     140008869 <main+0xb29>
   140008802:	49 83 fc 04          	cmp    r12,0x4
   140008806:	74 4c                	je     140008854 <main+0xb14>
   140008808:	49 83 fc 05          	cmp    r12,0x5
   14000880c:	74 31                	je     14000883f <main+0xaff>
   14000880e:	49 83 fc 06          	cmp    r12,0x6
   140008812:	74 16                	je     14000882a <main+0xaea>
   140008814:	c4 81 7a 10 1c b0    	vmovss xmm3,DWORD PTR [r8+r14*4]
   14000881a:	c4 82 71 a9 1c b2    	vfmadd213ss xmm3,xmm1,DWORD PTR [r10+r14*4]
   140008820:	49 8d 4e 01          	lea    rcx,[r14+0x1]
   140008824:	c4 81 7a 11 1c b2    	vmovss DWORD PTR [r10+r14*4],xmm3
   14000882a:	c4 41 7a 10 0c 88    	vmovss xmm9,DWORD PTR [r8+rcx*4]
   140008830:	c4 42 71 a9 0c 8a    	vfmadd213ss xmm9,xmm1,DWORD PTR [r10+rcx*4]
   140008836:	c4 41 7a 11 0c 8a    	vmovss DWORD PTR [r10+rcx*4],xmm9
   14000883c:	48 ff c1             	inc    rcx
   14000883f:	c4 c1 7a 10 04 88    	vmovss xmm0,DWORD PTR [r8+rcx*4]
   140008845:	c4 c2 71 a9 04 8a    	vfmadd213ss xmm0,xmm1,DWORD PTR [r10+rcx*4]
   14000884b:	c4 c1 7a 11 04 8a    	vmovss DWORD PTR [r10+rcx*4],xmm0
   140008851:	48 ff c1             	inc    rcx
   140008854:	c4 c1 7a 10 14 88    	vmovss xmm2,DWORD PTR [r8+rcx*4]
   14000885a:	c4 c2 71 a9 14 8a    	vfmadd213ss xmm2,xmm1,DWORD PTR [r10+rcx*4]
   140008860:	c4 c1 7a 11 14 8a    	vmovss DWORD PTR [r10+rcx*4],xmm2
   140008866:	48 ff c1             	inc    rcx
   140008869:	c4 c1 7a 10 1c 88    	vmovss xmm3,DWORD PTR [r8+rcx*4]
   14000886f:	c4 c2 71 a9 1c 8a    	vfmadd213ss xmm3,xmm1,DWORD PTR [r10+rcx*4]
   140008875:	c4 c1 7a 11 1c 8a    	vmovss DWORD PTR [r10+rcx*4],xmm3
   14000887b:	48 ff c1             	inc    rcx
   14000887e:	c4 41 7a 10 0c 88    	vmovss xmm9,DWORD PTR [r8+rcx*4]
   140008884:	c4 42 71 a9 0c 8a    	vfmadd213ss xmm9,xmm1,DWORD PTR [r10+rcx*4]
   14000888a:	c4 41 7a 11 0c 8a    	vmovss DWORD PTR [r10+rcx*4],xmm9
   140008890:	48 ff c1             	inc    rcx
   140008893:	c4 c1 7a 10 04 88    	vmovss xmm0,DWORD PTR [r8+rcx*4]
   140008899:	c4 c2 71 a9 04 8a    	vfmadd213ss xmm0,xmm1,DWORD PTR [r10+rcx*4]
   14000889f:	c4 c1 7a 11 04 8a    	vmovss DWORD PTR [r10+rcx*4],xmm0
   1400088a5:	48 ff c1             	inc    rcx
   1400088a8:	48 39 4c 24 48       	cmp    QWORD PTR [rsp+0x48],rcx
   1400088ad:	0f 84 5d fc ff ff    	je     140008510 <main+0x7d0>
   1400088b3:	c4 c1 7a 10 14 88    	vmovss xmm2,DWORD PTR [r8+rcx*4]
   1400088b9:	c4 c2 71 a9 14 8a    	vfmadd213ss xmm2,xmm1,DWORD PTR [r10+rcx*4]
   1400088bf:	c4 c1 7a 11 14 8a    	vmovss DWORD PTR [r10+rcx*4],xmm2
   1400088c5:	c4 c1 7a 10 5c 88 04 	vmovss xmm3,DWORD PTR [r8+rcx*4+0x4]
   1400088cc:	c4 c2 71 a9 5c 8a 04 	vfmadd213ss xmm3,xmm1,DWORD PTR [r10+rcx*4+0x4]
   1400088d3:	c4 c1 7a 11 5c 8a 04 	vmovss DWORD PTR [r10+rcx*4+0x4],xmm3
   1400088da:	c4 41 7a 10 4c 88 08 	vmovss xmm9,DWORD PTR [r8+rcx*4+0x8]
   1400088e1:	c4 42 71 a9 4c 8a 08 	vfmadd213ss xmm9,xmm1,DWORD PTR [r10+rcx*4+0x8]
   1400088e8:	c4 41 7a 11 4c 8a 08 	vmovss DWORD PTR [r10+rcx*4+0x8],xmm9
   1400088ef:	c4 c1 7a 10 44 88 0c 	vmovss xmm0,DWORD PTR [r8+rcx*4+0xc]
   1400088f6:	c4 c2 71 a9 44 8a 0c 	vfmadd213ss xmm0,xmm1,DWORD PTR [r10+rcx*4+0xc]
   1400088fd:	c4 c1 7a 11 44 8a 0c 	vmovss DWORD PTR [r10+rcx*4+0xc],xmm0
   140008904:	c4 c1 7a 10 54 88 10 	vmovss xmm2,DWORD PTR [r8+rcx*4+0x10]
   14000890b:	c4 c2 71 a9 54 8a 10 	vfmadd213ss xmm2,xmm1,DWORD PTR [r10+rcx*4+0x10]
   140008912:	c4 c1 7a 11 54 8a 10 	vmovss DWORD PTR [r10+rcx*4+0x10],xmm2
   140008919:	c4 c1 7a 10 5c 88 14 	vmovss xmm3,DWORD PTR [r8+rcx*4+0x14]
   140008920:	c4 c2 71 a9 5c 8a 14 	vfmadd213ss xmm3,xmm1,DWORD PTR [r10+rcx*4+0x14]
   140008927:	c4 c1 7a 11 5c 8a 14 	vmovss DWORD PTR [r10+rcx*4+0x14],xmm3
   14000892e:	c4 41 7a 10 4c 88 18 	vmovss xmm9,DWORD PTR [r8+rcx*4+0x18]
   140008935:	c4 42 71 a9 4c 8a 18 	vfmadd213ss xmm9,xmm1,DWORD PTR [r10+rcx*4+0x18]
   14000893c:	c4 41 7a 11 4c 8a 18 	vmovss DWORD PTR [r10+rcx*4+0x18],xmm9
   140008943:	c4 c1 7a 10 44 88 1c 	vmovss xmm0,DWORD PTR [r8+rcx*4+0x1c]
   14000894a:	c4 c2 71 a9 44 8a 1c 	vfmadd213ss xmm0,xmm1,DWORD PTR [r10+rcx*4+0x1c]
   140008951:	c4 c1 7a 11 44 8a 1c 	vmovss DWORD PTR [r10+rcx*4+0x1c],xmm0
   140008958:	48 83 c1 08          	add    rcx,0x8
   14000895c:	48 39 4c 24 48       	cmp    QWORD PTR [rsp+0x48],rcx
   140008961:	0f 85 4c ff ff ff    	jne    1400088b3 <main+0xb73>
   140008967:	e9 a4 fb ff ff       	jmp    140008510 <main+0x7d0>
   14000896c:	4c 89 f1             	mov    rcx,r14
   14000896f:	31 db                	xor    ebx,ebx
   140008971:	e9 9e fa ff ff       	jmp    140008414 <main+0x6d4>
   140008976:	45 31 e4             	xor    r12d,r12d
   140008979:	e9 e8 fa ff ff       	jmp    140008466 <main+0x726>
   14000897e:	90                   	nop
   14000897f:	90                   	nop

0000000140008980 <dtoa_lock_cleanup>:
   140008980:	48 83 ec 38          	sub    rsp,0x38
   140008984:	b8 03 00 00 00       	mov    eax,0x3
   140008989:	87 05 c1 50 00 00    	xchg   DWORD PTR [rip+0x50c1],eax        # 14000da50 <dtoa_CS_init>
   14000898f:	83 f8 02             	cmp    eax,0x2
   140008992:	74 05                	je     140008999 <dtoa_lock_cleanup+0x19>
   140008994:	48 83 c4 38          	add    rsp,0x38
   140008998:	c3                   	ret
   140008999:	48 8b 05 88 59 00 00 	mov    rax,QWORD PTR [rip+0x5988]        # 14000e328 <__IAT_start__>
   1400089a0:	48 8d 0d b9 50 00 00 	lea    rcx,[rip+0x50b9]        # 14000da60 <dtoa_CritSec>
   1400089a7:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   1400089ac:	ff d0                	call   rax
   1400089ae:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   1400089b3:	48 8d 0d ce 50 00 00 	lea    rcx,[rip+0x50ce]        # 14000da88 <dtoa_CritSec+0x28>
   1400089ba:	48 83 c4 38          	add    rsp,0x38
   1400089be:	48 ff e0             	rex.W jmp rax
   1400089c1:	90                   	nop
   1400089c2:	90                   	nop
   1400089c3:	90                   	nop
   1400089c4:	90                   	nop
   1400089c5:	90                   	nop
   1400089c6:	90                   	nop
   1400089c7:	90                   	nop
   1400089c8:	90                   	nop
   1400089c9:	90                   	nop
   1400089ca:	90                   	nop
   1400089cb:	90                   	nop
   1400089cc:	90                   	nop
   1400089cd:	90                   	nop
   1400089ce:	90                   	nop
   1400089cf:	90                   	nop

00000001400089d0 <set_fast_math>:
   1400089d0:	48 83 ec 18          	sub    rsp,0x18
   1400089d4:	0f ae 5c 24 0c       	stmxcsr DWORD PTR [rsp+0xc]
   1400089d9:	8b 44 24 0c          	mov    eax,DWORD PTR [rsp+0xc]
   1400089dd:	0d 40 80 00 00       	or     eax,0x8040
   1400089e2:	89 44 24 08          	mov    DWORD PTR [rsp+0x8],eax
   1400089e6:	0f ae 54 24 08       	ldmxcsr DWORD PTR [rsp+0x8]
   1400089eb:	48 83 c4 18          	add    rsp,0x18
   1400089ef:	c3                   	ret

00000001400089f0 <register_frame_ctor>:
   1400089f0:	e9 bb 8a ff ff       	jmp    1400014b0 <__gcc_register_frame>
   1400089f5:	90                   	nop
   1400089f6:	90                   	nop
   1400089f7:	90                   	nop
   1400089f8:	90                   	nop
   1400089f9:	90                   	nop
   1400089fa:	90                   	nop
   1400089fb:	90                   	nop
   1400089fc:	90                   	nop
   1400089fd:	90                   	nop
   1400089fe:	90                   	nop
   1400089ff:	90                   	nop
