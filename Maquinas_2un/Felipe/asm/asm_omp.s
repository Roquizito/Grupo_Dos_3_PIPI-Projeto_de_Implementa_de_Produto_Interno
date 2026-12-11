
matmul_omp.exe:     file format pei-x86-64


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
   140001032:	e9 61 70 00 00       	jmp    140008098 <fflush>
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
   14000107b:	e8 90 70 00 00       	call   140008110 <_XcptFilter>
   140001080:	44 8b 4c 24 2c       	mov    r9d,DWORD PTR [rsp+0x2c]
   140001085:	83 f8 ff             	cmp    eax,0xffffffff
   140001088:	74 cd                	je     140001057 <__mingw_SEH_signal_dispatcher+0x17>
   14000108a:	85 c0                	test   eax,eax
   14000108c:	4c 8b 54 24 50       	mov    r10,QWORD PTR [rsp+0x50]
   140001091:	74 be                	je     140001051 <__mingw_SEH_signal_dispatcher+0x11>
   140001093:	41 8b 0a             	mov    ecx,DWORD PTR [r10]
   140001096:	e8 65 70 00 00       	call   140008100 <_exit>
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
   1400010c4:	48 8b 3d dd d2 00 00 	mov    rdi,QWORD PTR [rip+0xd2dd]        # 14000e3a8 <__imp_Sleep>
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
   140001136:	e8 65 6e 00 00       	call   140007fa0 <__p___initenv>
   14000113b:	4c 8b 05 c6 be 00 00 	mov    r8,QWORD PTR [rip+0xbec6]        # 14000d008 <envp>
   140001142:	8b 0d d0 be 00 00    	mov    ecx,DWORD PTR [rip+0xbed0]        # 14000d018 <argc>
   140001148:	4c 89 00             	mov    QWORD PTR [rax],r8
   14000114b:	48 8b 15 be be 00 00 	mov    rdx,QWORD PTR [rip+0xbebe]        # 14000d010 <argv>
   140001152:	e8 e9 70 00 00       	call   140008240 <main>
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
   140001194:	e8 47 6f 00 00       	call   1400080e0 <_cexit>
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
   1400011bd:	e8 ae 6e 00 00       	call   140008070 <__acrt_iob_func>
   1400011c2:	45 31 c9             	xor    r9d,r9d
   1400011c5:	41 b8 04 00 00 00    	mov    r8d,0x4
   1400011cb:	31 d2                	xor    edx,edx
   1400011cd:	48 89 c1             	mov    rcx,rax
   1400011d0:	e8 eb 6e 00 00       	call   1400080c0 <setvbuf>
   1400011d5:	48 8d 0d 54 fe ff ff 	lea    rcx,[rip+0xfffffffffffffe54]        # 140001030 <safe_flush>
   1400011dc:	e8 0f 6f 00 00       	call   1400080f0 <_crt_atexit>
   1400011e1:	89 c6                	mov    esi,eax
   1400011e3:	85 c0                	test   eax,eax
   1400011e5:	0f 85 49 02 00 00    	jne    140001434 <__tmainCRTStartup+0x394>
   1400011eb:	e8 70 0c 00 00       	call   140001e60 <_pei386_runtime_relocator>
   1400011f0:	48 8d 0d 09 fe ff ff 	lea    rcx,[rip+0xfffffffffffffe09]        # 140001000 <__mingw_invalidParameterHandler>
   1400011f7:	e8 34 6f 00 00       	call   140008130 <_set_invalid_parameter_handler>
   1400011fc:	e8 4f 10 00 00       	call   140002250 <_fpreset>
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
   14000126e:	e8 b5 6e 00 00       	call   140008128 <__set_app_type>
   140001273:	e8 08 6e 00 00       	call   140008080 <__p__fmode>
   140001278:	48 8b 15 31 95 00 00 	mov    rdx,QWORD PTR [rip+0x9531]        # 14000a7b0 <.refptr._fmode>
   14000127f:	8b 12                	mov    edx,DWORD PTR [rdx]
   140001281:	89 10                	mov    DWORD PTR [rax],edx
   140001283:	e8 f0 6d 00 00       	call   140008078 <__p__commode>
   140001288:	48 8b 15 01 95 00 00 	mov    rdx,QWORD PTR [rip+0x9501]        # 14000a790 <.refptr._commode>
   14000128f:	8b 12                	mov    edx,DWORD PTR [rdx]
   140001291:	89 10                	mov    DWORD PTR [rax],edx
   140001293:	e8 e8 08 00 00       	call   140001b80 <_setargv>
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
   1400012ce:	e8 4d 6e 00 00       	call   140008120 <_initterm_e>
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
   140001311:	e8 ca 6c 00 00       	call   140007fe0 <__getmainargs>
   140001316:	85 c0                	test   eax,eax
   140001318:	78 6f                	js     140001389 <__tmainCRTStartup+0x2e9>
   14000131a:	8b 2d f8 bc 00 00    	mov    ebp,DWORD PTR [rip+0xbcf8]        # 14000d018 <argc>
   140001320:	8d 4d 01             	lea    ecx,[rbp+0x1]
   140001323:	48 63 c9             	movsxd rcx,ecx
   140001326:	48 c1 e1 03          	shl    rcx,0x3
   14000132a:	e8 71 6e 00 00       	call   1400081a0 <malloc>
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
   14000135b:	e8 f0 6d 00 00       	call   140008150 <memcpy>
   140001360:	48 39 f5             	cmp    rbp,rsi
   140001363:	74 4b                	je     1400013b0 <__tmainCRTStartup+0x310>
   140001365:	48 83 c6 01          	add    rsi,0x1
   140001369:	49 8b 4c f7 f8       	mov    rcx,QWORD PTR [r15+rsi*8-0x8]
   14000136e:	e8 d5 6c 00 00       	call   140008048 <strlen>
   140001373:	48 8d 78 01          	lea    rdi,[rax+0x1]
   140001377:	48 89 f9             	mov    rcx,rdi
   14000137a:	e8 21 6e 00 00       	call   1400081a0 <malloc>
   14000137f:	49 89 44 f5 f8       	mov    QWORD PTR [r13+rsi*8-0x8],rax
   140001384:	48 85 c0             	test   rax,rax
   140001387:	75 c7                	jne    140001350 <__tmainCRTStartup+0x2b0>
   140001389:	b9 08 00 00 00       	mov    ecx,0x8
   14000138e:	e8 1d 6c 00 00       	call   140007fb0 <_amsg_exit>
   140001393:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001398:	b9 02 00 00 00       	mov    ecx,0x2
   14000139d:	e8 86 6d 00 00       	call   140008128 <__set_app_type>
   1400013a2:	e9 cc fe ff ff       	jmp    140001273 <__tmainCRTStartup+0x1d3>
   1400013a7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   1400013ae:	00 00 
   1400013b0:	49 8d 44 ed 00       	lea    rax,[r13+rbp*8+0x0]
   1400013b5:	48 c7 00 00 00 00 00 	mov    QWORD PTR [rax],0x0
   1400013bc:	48 8d 0d 4d fc ff ff 	lea    rcx,[rip+0xfffffffffffffc4d]        # 140001010 <cpp_unhandled_exception_filter>
   1400013c3:	4c 89 2d 46 bc 00 00 	mov    QWORD PTR [rip+0xbc46],r13        # 14000d010 <argv>
   1400013ca:	ff 15 d0 cf 00 00    	call   QWORD PTR [rip+0xcfd0]        # 14000e3a0 <__imp_SetUnhandledExceptionFilter>
   1400013d0:	48 8b 15 89 93 00 00 	mov    rdx,QWORD PTR [rip+0x9389]        # 14000a760 <.refptr.__xc_z>
   1400013d7:	48 8b 0d 72 93 00 00 	mov    rcx,QWORD PTR [rip+0x9372]        # 14000a750 <.refptr.__xc_a>
   1400013de:	e8 35 6d 00 00       	call   140008118 <_initterm>
   1400013e3:	e8 78 07 00 00       	call   140001b60 <__main>
   1400013e8:	41 c7 04 24 02 00 00 	mov    DWORD PTR [r12],0x2
   1400013ef:	00 
   1400013f0:	e9 20 fd ff ff       	jmp    140001115 <__tmainCRTStartup+0x75>
   1400013f5:	b9 ff ff ff ff       	mov    ecx,0xffffffff
   1400013fa:	e8 71 6d 00 00       	call   140008170 <_configthreadlocale>
   1400013ff:	e9 bc fe ff ff       	jmp    1400012c0 <__tmainCRTStartup+0x220>
   140001404:	48 8d 0d 85 07 00 00 	lea    rcx,[rip+0x785]        # 140001b90 <_matherr>
   14000140b:	e8 30 0e 00 00       	call   140002240 <__mingw_setusermatherr>
   140001410:	e9 9b fe ff ff       	jmp    1400012b0 <__tmainCRTStartup+0x210>
   140001415:	83 78 74 0e          	cmp    DWORD PTR [rax+0x74],0xe
   140001419:	0f 86 31 fe ff ff    	jbe    140001250 <__tmainCRTStartup+0x1b0>
   14000141f:	44 8b 90 e8 00 00 00 	mov    r10d,DWORD PTR [rax+0xe8]
   140001426:	31 f6                	xor    esi,esi
   140001428:	45 85 d2             	test   r10d,r10d
   14000142b:	40 0f 95 c6          	setne  sil
   14000142f:	e9 1c fe ff ff       	jmp    140001250 <__tmainCRTStartup+0x1b0>
   140001434:	b9 1a 00 00 00       	mov    ecx,0x1a
   140001439:	e8 72 6b 00 00       	call   140007fb0 <_amsg_exit>
   14000143e:	b9 0a 00 00 00       	mov    ecx,0xa
   140001443:	e8 68 6b 00 00       	call   140007fb0 <_amsg_exit>
   140001448:	89 c1                	mov    ecx,eax
   14000144a:	e8 f1 6c 00 00       	call   140008140 <exit>
   14000144f:	b9 1f 00 00 00       	mov    ecx,0x1f
   140001454:	e8 57 6b 00 00       	call   140007fb0 <_amsg_exit>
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
   1400014a0:	e9 4b 6c 00 00       	jmp    1400080f0 <_crt_atexit>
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

00000001400014d0 <main._omp_fn.0>:
   1400014d0:	41 57                	push   r15
   1400014d2:	41 56                	push   r14
   1400014d4:	41 55                	push   r13
   1400014d6:	41 54                	push   r12
   1400014d8:	55                   	push   rbp
   1400014d9:	57                   	push   rdi
   1400014da:	56                   	push   rsi
   1400014db:	53                   	push   rbx
   1400014dc:	48 83 ec 48          	sub    rsp,0x48
   1400014e0:	48 8b 41 10          	mov    rax,QWORD PTR [rcx+0x10]
   1400014e4:	48 89 cf             	mov    rdi,rcx
   1400014e7:	48 8b 18             	mov    rbx,QWORD PTR [rax]
   1400014ea:	48 85 db             	test   rbx,rbx
   1400014ed:	0f 84 7d 04 00 00    	je     140001970 <main._omp_fn.0+0x4a0>
   1400014f3:	e8 a0 05 00 00       	call   140001a98 <omp_get_num_threads>
   1400014f8:	89 c6                	mov    esi,eax
   1400014fa:	e8 91 05 00 00       	call   140001a90 <omp_get_thread_num>
   1400014ff:	31 d2                	xor    edx,edx
   140001501:	41 b8 00 00 00 00    	mov    r8d,0x0
   140001507:	48 63 e8             	movsxd rbp,eax
   14000150a:	48 63 ce             	movsxd rcx,esi
   14000150d:	48 89 d8             	mov    rax,rbx
   140001510:	48 f7 f1             	div    rcx
   140001513:	48 39 d5             	cmp    rbp,rdx
   140001516:	4c 8d 60 01          	lea    r12,[rax+0x1]
   14000151a:	4c 0f 43 e0          	cmovae r12,rax
   14000151e:	49 0f 42 d0          	cmovb  rdx,r8
   140001522:	49 0f af ec          	imul   rbp,r12
   140001526:	48 01 d5             	add    rbp,rdx
   140001529:	4d 8d 0c 2c          	lea    r9,[r12+rbp*1]
   14000152d:	4c 89 4c 24 30       	mov    QWORD PTR [rsp+0x30],r9
   140001532:	4c 39 cd             	cmp    rbp,r9
   140001535:	0f 83 35 04 00 00    	jae    140001970 <main._omp_fn.0+0x4a0>
   14000153b:	4c 8b 77 08          	mov    r14,QWORD PTR [rdi+0x8]
   14000153f:	4d 85 f6             	test   r14,r14
   140001542:	0f 84 28 04 00 00    	je     140001970 <main._omp_fn.0+0x4a0>
   140001548:	4c 8b 17             	mov    r10,QWORD PTR [rdi]
   14000154b:	4d 8b 0a             	mov    r9,QWORD PTR [r10]
   14000154e:	4d 85 c9             	test   r9,r9
   140001551:	0f 84 19 04 00 00    	je     140001970 <main._omp_fn.0+0x4a0>
   140001557:	4c 8b 7f 28          	mov    r15,QWORD PTR [rdi+0x28]
   14000155b:	62 e1 fd 08 6e 67 03 	vmovq  xmm20,QWORD PTR [rdi+0x18]
   140001562:	4c 8b 6f 20          	mov    r13,QWORD PTR [rdi+0x20]
   140001566:	4c 89 cf             	mov    rdi,r9
   140001569:	4e 8d 1c b5 00 00 00 	lea    r11,[r14*4+0x0]
   140001570:	00 
   140001571:	48 8d 75 01          	lea    rsi,[rbp+0x1]
   140001575:	62 c1 fd 08 6e de    	vmovq  xmm19,r14
   14000157b:	48 c1 ef 04          	shr    rdi,0x4
   14000157f:	62 c1 fd 08 6e d3    	vmovq  xmm18,r11
   140001585:	62 e1 fd 08 6e ce    	vmovq  xmm17,rsi
   14000158b:	4c 89 db             	mov    rbx,r11
   14000158e:	48 89 7c 24 38       	mov    QWORD PTR [rsp+0x38],rdi
   140001593:	49 89 ea             	mov    r10,rbp
   140001596:	48 89 f9             	mov    rcx,rdi
   140001599:	48 0f af de          	imul   rbx,rsi
   14000159d:	c4 c1 f9 6e e7       	vmovq  xmm4,r15
   1400015a2:	4d 8d 59 ff          	lea    r11,[r9-0x1]
   1400015a6:	49 0f af ee          	imul   rbp,r14
   1400015aa:	48 c1 e1 06          	shl    rcx,0x6
   1400015ae:	4d 0f af d1          	imul   r10,r9
   1400015b2:	4a 8d 34 3b          	lea    rsi,[rbx+r15*1]
   1400015b6:	48 89 e8             	mov    rax,rbp
   1400015b9:	49 89 cf             	mov    r15,rcx
   1400015bc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400015c0:	4c 8b 64 24 38       	mov    r12,QWORD PTR [rsp+0x38]
   1400015c5:	c4 e1 f9 7e e5       	vmovq  rbp,xmm4
   1400015ca:	62 c1 fd 08 7e e6    	vmovq  r14,xmm20
   1400015d0:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   1400015d5:	48 8d 54 85 00       	lea    rdx,[rbp+rax*4+0x0]
   1400015da:	48 89 f7             	mov    rdi,rsi
   1400015dd:	4f 8d 04 96          	lea    r8,[r14+r10*4]
   1400015e1:	31 c0                	xor    eax,eax
   1400015e3:	48 89 d3             	mov    rbx,rdx
   1400015e6:	4c 89 fe             	mov    rsi,r15
   1400015e9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400015f0:	c5 fa 10 0b          	vmovss xmm1,DWORD PTR [rbx]
   1400015f4:	49 83 fb 0e          	cmp    r11,0xe
   1400015f8:	0f 86 92 03 00 00    	jbe    140001990 <main._omp_fn.0+0x4c0>
   1400015fe:	48 8d 6e c0          	lea    rbp,[rsi-0x40]
   140001602:	62 f2 7d 48 18 c1    	vbroadcastss zmm0,xmm1
   140001608:	4d 8d 7c 85 00       	lea    r15,[r13+rax*4+0x0]
   14000160d:	31 d2                	xor    edx,edx
   14000160f:	48 c1 ed 06          	shr    rbp,0x6
   140001613:	48 ff c5             	inc    rbp
   140001616:	83 e5 07             	and    ebp,0x7
   140001619:	0f 84 e2 00 00 00    	je     140001701 <main._omp_fn.0+0x231>
   14000161f:	48 83 fd 01          	cmp    rbp,0x1
   140001623:	0f 84 b6 00 00 00    	je     1400016df <main._omp_fn.0+0x20f>
   140001629:	48 83 fd 02          	cmp    rbp,0x2
   14000162d:	0f 84 93 00 00 00    	je     1400016c6 <main._omp_fn.0+0x1f6>
   140001633:	48 83 fd 03          	cmp    rbp,0x3
   140001637:	74 74                	je     1400016ad <main._omp_fn.0+0x1dd>
   140001639:	48 83 fd 04          	cmp    rbp,0x4
   14000163d:	74 55                	je     140001694 <main._omp_fn.0+0x1c4>
   14000163f:	48 83 fd 05          	cmp    rbp,0x5
   140001643:	74 36                	je     14000167b <main._omp_fn.0+0x1ab>
   140001645:	48 83 fd 06          	cmp    rbp,0x6
   140001649:	74 17                	je     140001662 <main._omp_fn.0+0x192>
   14000164b:	62 d1 7c 48 10 1f    	vmovups zmm3,ZMMWORD PTR [r15]
   140001651:	62 d2 7d 48 a8 18    	vfmadd213ps zmm3,zmm0,ZMMWORD PTR [r8]
   140001657:	ba 40 00 00 00       	mov    edx,0x40
   14000165c:	62 d1 7c 48 11 18    	vmovups ZMMWORD PTR [r8],zmm3
   140001662:	62 d1 7c 48 10 14 17 	vmovups zmm2,ZMMWORD PTR [r15+rdx*1]
   140001669:	62 d2 7d 48 a8 14 10 	vfmadd213ps zmm2,zmm0,ZMMWORD PTR [r8+rdx*1]
   140001670:	62 d1 7c 48 11 14 10 	vmovups ZMMWORD PTR [r8+rdx*1],zmm2
   140001677:	48 83 c2 40          	add    rdx,0x40
   14000167b:	62 d1 7c 48 10 2c 17 	vmovups zmm5,ZMMWORD PTR [r15+rdx*1]
   140001682:	62 d2 7d 48 a8 2c 10 	vfmadd213ps zmm5,zmm0,ZMMWORD PTR [r8+rdx*1]
   140001689:	62 d1 7c 48 11 2c 10 	vmovups ZMMWORD PTR [r8+rdx*1],zmm5
   140001690:	48 83 c2 40          	add    rdx,0x40
   140001694:	62 d1 7c 48 10 1c 17 	vmovups zmm3,ZMMWORD PTR [r15+rdx*1]
   14000169b:	62 d2 7d 48 a8 1c 10 	vfmadd213ps zmm3,zmm0,ZMMWORD PTR [r8+rdx*1]
   1400016a2:	62 d1 7c 48 11 1c 10 	vmovups ZMMWORD PTR [r8+rdx*1],zmm3
   1400016a9:	48 83 c2 40          	add    rdx,0x40
   1400016ad:	62 d1 7c 48 10 14 17 	vmovups zmm2,ZMMWORD PTR [r15+rdx*1]
   1400016b4:	62 d2 7d 48 a8 14 10 	vfmadd213ps zmm2,zmm0,ZMMWORD PTR [r8+rdx*1]
   1400016bb:	62 d1 7c 48 11 14 10 	vmovups ZMMWORD PTR [r8+rdx*1],zmm2
   1400016c2:	48 83 c2 40          	add    rdx,0x40
   1400016c6:	62 d1 7c 48 10 2c 17 	vmovups zmm5,ZMMWORD PTR [r15+rdx*1]
   1400016cd:	62 d2 7d 48 a8 2c 10 	vfmadd213ps zmm5,zmm0,ZMMWORD PTR [r8+rdx*1]
   1400016d4:	62 d1 7c 48 11 2c 10 	vmovups ZMMWORD PTR [r8+rdx*1],zmm5
   1400016db:	48 83 c2 40          	add    rdx,0x40
   1400016df:	62 d1 7c 48 10 1c 17 	vmovups zmm3,ZMMWORD PTR [r15+rdx*1]
   1400016e6:	62 d2 7d 48 a8 1c 10 	vfmadd213ps zmm3,zmm0,ZMMWORD PTR [r8+rdx*1]
   1400016ed:	62 d1 7c 48 11 1c 10 	vmovups ZMMWORD PTR [r8+rdx*1],zmm3
   1400016f4:	48 83 c2 40          	add    rdx,0x40
   1400016f8:	48 39 d6             	cmp    rsi,rdx
   1400016fb:	0f 84 cd 00 00 00    	je     1400017ce <main._omp_fn.0+0x2fe>
   140001701:	62 d1 7c 48 10 14 17 	vmovups zmm2,ZMMWORD PTR [r15+rdx*1]
   140001708:	62 d2 7d 48 a8 14 10 	vfmadd213ps zmm2,zmm0,ZMMWORD PTR [r8+rdx*1]
   14000170f:	62 d1 7c 48 11 14 10 	vmovups ZMMWORD PTR [r8+rdx*1],zmm2
   140001716:	62 d1 7c 48 10 6c 17 	vmovups zmm5,ZMMWORD PTR [r15+rdx*1+0x40]
   14000171d:	01 
   14000171e:	62 d2 7d 48 a8 6c 10 	vfmadd213ps zmm5,zmm0,ZMMWORD PTR [r8+rdx*1+0x40]
   140001725:	01 
   140001726:	62 d1 7c 48 11 6c 10 	vmovups ZMMWORD PTR [r8+rdx*1+0x40],zmm5
   14000172d:	01 
   14000172e:	62 d1 7c 48 10 5c 17 	vmovups zmm3,ZMMWORD PTR [r15+rdx*1+0x80]
   140001735:	02 
   140001736:	62 d2 7d 48 a8 5c 10 	vfmadd213ps zmm3,zmm0,ZMMWORD PTR [r8+rdx*1+0x80]
   14000173d:	02 
   14000173e:	62 d1 7c 48 11 5c 10 	vmovups ZMMWORD PTR [r8+rdx*1+0x80],zmm3
   140001745:	02 
   140001746:	62 d1 7c 48 10 54 17 	vmovups zmm2,ZMMWORD PTR [r15+rdx*1+0xc0]
   14000174d:	03 
   14000174e:	62 d2 7d 48 a8 54 10 	vfmadd213ps zmm2,zmm0,ZMMWORD PTR [r8+rdx*1+0xc0]
   140001755:	03 
   140001756:	62 d1 7c 48 11 54 10 	vmovups ZMMWORD PTR [r8+rdx*1+0xc0],zmm2
   14000175d:	03 
   14000175e:	62 d1 7c 48 10 6c 17 	vmovups zmm5,ZMMWORD PTR [r15+rdx*1+0x100]
   140001765:	04 
   140001766:	62 d2 7d 48 a8 6c 10 	vfmadd213ps zmm5,zmm0,ZMMWORD PTR [r8+rdx*1+0x100]
   14000176d:	04 
   14000176e:	62 d1 7c 48 11 6c 10 	vmovups ZMMWORD PTR [r8+rdx*1+0x100],zmm5
   140001775:	04 
   140001776:	62 d1 7c 48 10 5c 17 	vmovups zmm3,ZMMWORD PTR [r15+rdx*1+0x140]
   14000177d:	05 
   14000177e:	62 d2 7d 48 a8 5c 10 	vfmadd213ps zmm3,zmm0,ZMMWORD PTR [r8+rdx*1+0x140]
   140001785:	05 
   140001786:	62 d1 7c 48 11 5c 10 	vmovups ZMMWORD PTR [r8+rdx*1+0x140],zmm3
   14000178d:	05 
   14000178e:	62 d1 7c 48 10 54 17 	vmovups zmm2,ZMMWORD PTR [r15+rdx*1+0x180]
   140001795:	06 
   140001796:	62 d2 7d 48 a8 54 10 	vfmadd213ps zmm2,zmm0,ZMMWORD PTR [r8+rdx*1+0x180]
   14000179d:	06 
   14000179e:	62 d1 7c 48 11 54 10 	vmovups ZMMWORD PTR [r8+rdx*1+0x180],zmm2
   1400017a5:	06 
   1400017a6:	62 d1 7c 48 10 6c 17 	vmovups zmm5,ZMMWORD PTR [r15+rdx*1+0x1c0]
   1400017ad:	07 
   1400017ae:	62 d2 7d 48 a8 6c 10 	vfmadd213ps zmm5,zmm0,ZMMWORD PTR [r8+rdx*1+0x1c0]
   1400017b5:	07 
   1400017b6:	62 d1 7c 48 11 6c 10 	vmovups ZMMWORD PTR [r8+rdx*1+0x1c0],zmm5
   1400017bd:	07 
   1400017be:	48 81 c2 00 02 00 00 	add    rdx,0x200
   1400017c5:	48 39 d6             	cmp    rsi,rdx
   1400017c8:	0f 85 33 ff ff ff    	jne    140001701 <main._omp_fn.0+0x231>
   1400017ce:	4c 89 e1             	mov    rcx,r12
   1400017d1:	48 c1 e1 04          	shl    rcx,0x4
   1400017d5:	49 39 c9             	cmp    r9,rcx
   1400017d8:	0f 84 b9 01 00 00    	je     140001997 <main._omp_fn.0+0x4c7>
   1400017de:	4c 89 ca             	mov    rdx,r9
   1400017e1:	48 29 ca             	sub    rdx,rcx
   1400017e4:	4c 8d 7a ff          	lea    r15,[rdx-0x1]
   1400017e8:	49 83 ff 06          	cmp    r15,0x6
   1400017ec:	76 35                	jbe    140001823 <main._omp_fn.0+0x353>
   1400017ee:	4a 8d 2c 11          	lea    rbp,[rcx+r10*1]
   1400017f2:	4c 8d 3c 08          	lea    r15,[rax+rcx*1]
   1400017f6:	c4 e2 7d 18 c1       	vbroadcastss ymm0,xmm1
   1400017fb:	49 8d 2c ae          	lea    rbp,[r14+rbp*4]
   1400017ff:	c5 fc 10 5d 00       	vmovups ymm3,YMMWORD PTR [rbp+0x0]
   140001804:	c4 82 65 98 44 bd 00 	vfmadd132ps ymm0,ymm3,YMMWORD PTR [r13+r15*4+0x0]
   14000180b:	c5 fc 11 45 00       	vmovups YMMWORD PTR [rbp+0x0],ymm0
   140001810:	48 89 d5             	mov    rbp,rdx
   140001813:	48 83 e5 f8          	and    rbp,0xfffffffffffffff8
   140001817:	83 e2 07             	and    edx,0x7
   14000181a:	0f 84 02 01 00 00    	je     140001922 <main._omp_fn.0+0x452>
   140001820:	48 01 e9             	add    rcx,rbp
   140001823:	4a 8d 14 11          	lea    rdx,[rcx+r10*1]
   140001827:	48 8d 2c 08          	lea    rbp,[rax+rcx*1]
   14000182b:	4d 8d 3c 96          	lea    r15,[r14+rdx*4]
   14000182f:	c4 c1 7a 10 54 ad 00 	vmovss xmm2,DWORD PTR [r13+rbp*4+0x0]
   140001836:	c4 c2 71 a9 17       	vfmadd213ss xmm2,xmm1,DWORD PTR [r15]
   14000183b:	c4 c1 7a 11 17       	vmovss DWORD PTR [r15],xmm2
   140001840:	4c 8d 79 01          	lea    r15,[rcx+0x1]
   140001844:	4d 39 cf             	cmp    r15,r9
   140001847:	0f 83 d5 00 00 00    	jae    140001922 <main._omp_fn.0+0x452>
   14000184d:	4b 8d 14 17          	lea    rdx,[r15+r10*1]
   140001851:	49 01 c7             	add    r15,rax
   140001854:	48 8d 69 02          	lea    rbp,[rcx+0x2]
   140001858:	c4 81 7a 10 6c bd 00 	vmovss xmm5,DWORD PTR [r13+r15*4+0x0]
   14000185f:	c4 c2 71 a9 2c 96    	vfmadd213ss xmm5,xmm1,DWORD PTR [r14+rdx*4]
   140001865:	c4 c1 7a 11 2c 96    	vmovss DWORD PTR [r14+rdx*4],xmm5
   14000186b:	4c 39 cd             	cmp    rbp,r9
   14000186e:	0f 83 ae 00 00 00    	jae    140001922 <main._omp_fn.0+0x452>
   140001874:	4e 8d 7c 15 00       	lea    r15,[rbp+r10*1+0x0]
   140001879:	48 01 c5             	add    rbp,rax
   14000187c:	c4 c1 7a 10 44 ad 00 	vmovss xmm0,DWORD PTR [r13+rbp*4+0x0]
   140001883:	c4 82 71 a9 04 be    	vfmadd213ss xmm0,xmm1,DWORD PTR [r14+r15*4]
   140001889:	48 8d 69 03          	lea    rbp,[rcx+0x3]
   14000188d:	c4 81 7a 11 04 be    	vmovss DWORD PTR [r14+r15*4],xmm0
   140001893:	4c 39 cd             	cmp    rbp,r9
   140001896:	0f 83 86 00 00 00    	jae    140001922 <main._omp_fn.0+0x452>
   14000189c:	4a 8d 54 15 00       	lea    rdx,[rbp+r10*1+0x0]
   1400018a1:	48 01 c5             	add    rbp,rax
   1400018a4:	4c 8d 79 04          	lea    r15,[rcx+0x4]
   1400018a8:	c4 c1 7a 10 5c ad 00 	vmovss xmm3,DWORD PTR [r13+rbp*4+0x0]
   1400018af:	c4 c2 71 a9 1c 96    	vfmadd213ss xmm3,xmm1,DWORD PTR [r14+rdx*4]
   1400018b5:	c4 c1 7a 11 1c 96    	vmovss DWORD PTR [r14+rdx*4],xmm3
   1400018bb:	4d 39 cf             	cmp    r15,r9
   1400018be:	73 62                	jae    140001922 <main._omp_fn.0+0x452>
   1400018c0:	4b 8d 2c 17          	lea    rbp,[r15+r10*1]
   1400018c4:	49 01 c7             	add    r15,rax
   1400018c7:	c4 81 7a 10 54 bd 00 	vmovss xmm2,DWORD PTR [r13+r15*4+0x0]
   1400018ce:	c4 c2 71 a9 14 ae    	vfmadd213ss xmm2,xmm1,DWORD PTR [r14+rbp*4]
   1400018d4:	4c 8d 79 05          	lea    r15,[rcx+0x5]
   1400018d8:	c4 c1 7a 11 14 ae    	vmovss DWORD PTR [r14+rbp*4],xmm2
   1400018de:	4d 39 cf             	cmp    r15,r9
   1400018e1:	73 3f                	jae    140001922 <main._omp_fn.0+0x452>
   1400018e3:	4b 8d 14 17          	lea    rdx,[r15+r10*1]
   1400018e7:	49 01 c7             	add    r15,rax
   1400018ea:	48 83 c1 06          	add    rcx,0x6
   1400018ee:	c4 81 7a 10 6c bd 00 	vmovss xmm5,DWORD PTR [r13+r15*4+0x0]
   1400018f5:	c4 c2 71 a9 2c 96    	vfmadd213ss xmm5,xmm1,DWORD PTR [r14+rdx*4]
   1400018fb:	c4 c1 7a 11 2c 96    	vmovss DWORD PTR [r14+rdx*4],xmm5
   140001901:	4c 39 c9             	cmp    rcx,r9
   140001904:	73 1c                	jae    140001922 <main._omp_fn.0+0x452>
   140001906:	4a 8d 2c 11          	lea    rbp,[rcx+r10*1]
   14000190a:	48 01 c1             	add    rcx,rax
   14000190d:	4d 8d 3c ae          	lea    r15,[r14+rbp*4]
   140001911:	c4 c1 7a 10 07       	vmovss xmm0,DWORD PTR [r15]
   140001916:	c4 c2 79 99 4c 8d 00 	vfmadd132ss xmm1,xmm0,DWORD PTR [r13+rcx*4+0x0]
   14000191d:	c4 c1 7a 11 0f       	vmovss DWORD PTR [r15],xmm1
   140001922:	48 83 c3 04          	add    rbx,0x4
   140001926:	4c 01 c8             	add    rax,r9
   140001929:	48 39 fb             	cmp    rbx,rdi
   14000192c:	0f 85 be fc ff ff    	jne    1400015f0 <main._omp_fn.0+0x120>
   140001932:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   140001937:	49 89 f7             	mov    r15,rsi
   14000193a:	62 e1 fd 08 7e d1    	vmovq  rcx,xmm18
   140001940:	48 89 fe             	mov    rsi,rdi
   140001943:	62 e1 fd 08 7e da    	vmovq  rdx,xmm19
   140001949:	48 01 ce             	add    rsi,rcx
   14000194c:	4d 01 ca             	add    r10,r9
   14000194f:	62 e1 fd 08 7e cd    	vmovq  rbp,xmm17
   140001955:	48 01 d0             	add    rax,rdx
   140001958:	48 39 6c 24 30       	cmp    QWORD PTR [rsp+0x30],rbp
   14000195d:	74 0e                	je     14000196d <main._omp_fn.0+0x49d>
   14000195f:	48 ff c5             	inc    rbp
   140001962:	62 e1 fd 08 6e cd    	vmovq  xmm17,rbp
   140001968:	e9 53 fc ff ff       	jmp    1400015c0 <main._omp_fn.0+0xf0>
   14000196d:	c5 f8 77             	vzeroupper
   140001970:	48 83 c4 48          	add    rsp,0x48
   140001974:	5b                   	pop    rbx
   140001975:	5e                   	pop    rsi
   140001976:	5f                   	pop    rdi
   140001977:	5d                   	pop    rbp
   140001978:	41 5c                	pop    r12
   14000197a:	41 5d                	pop    r13
   14000197c:	41 5e                	pop    r14
   14000197e:	41 5f                	pop    r15
   140001980:	c3                   	ret
   140001981:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001985:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000198c:	00 00 00 00 
   140001990:	31 c9                	xor    ecx,ecx
   140001992:	e9 47 fe ff ff       	jmp    1400017de <main._omp_fn.0+0x30e>
   140001997:	48 83 c3 04          	add    rbx,0x4
   14000199b:	48 39 fb             	cmp    rbx,rdi
   14000199e:	74 92                	je     140001932 <main._omp_fn.0+0x462>
   1400019a0:	c5 fa 10 0b          	vmovss xmm1,DWORD PTR [rbx]
   1400019a4:	4c 01 c8             	add    rax,r9
   1400019a7:	e9 52 fc ff ff       	jmp    1400015fe <main._omp_fn.0+0x12e>
   1400019ac:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

00000001400019b0 <carregar_matriz>:
   1400019b0:	41 56                	push   r14
   1400019b2:	57                   	push   rdi
   1400019b3:	56                   	push   rsi
   1400019b4:	53                   	push   rbx
   1400019b5:	48 83 ec 28          	sub    rsp,0x28
   1400019b9:	48 89 d6             	mov    rsi,rdx
   1400019bc:	48 8d 15 4d 86 00 00 	lea    rdx,[rip+0x864d]        # 14000a010 <.rdata>
   1400019c3:	4c 89 c7             	mov    rdi,r8
   1400019c6:	e8 d5 66 00 00       	call   1400080a0 <fopen>
   1400019cb:	48 89 c3             	mov    rbx,rax
   1400019ce:	48 85 c0             	test   rax,rax
   1400019d1:	0f 84 92 00 00 00    	je     140001a69 <carregar_matriz+0xb9>
   1400019d7:	49 89 c1             	mov    r9,rax
   1400019da:	41 b8 01 00 00 00    	mov    r8d,0x1
   1400019e0:	ba 08 00 00 00       	mov    edx,0x8
   1400019e5:	48 89 f1             	mov    rcx,rsi
   1400019e8:	e8 c3 66 00 00       	call   1400080b0 <fread>
   1400019ed:	48 83 f8 01          	cmp    rax,0x1
   1400019f1:	75 6c                	jne    140001a5f <carregar_matriz+0xaf>
   1400019f3:	49 89 d9             	mov    r9,rbx
   1400019f6:	41 b8 01 00 00 00    	mov    r8d,0x1
   1400019fc:	ba 08 00 00 00       	mov    edx,0x8
   140001a01:	48 89 f9             	mov    rcx,rdi
   140001a04:	e8 a7 66 00 00       	call   1400080b0 <fread>
   140001a09:	48 ff c8             	dec    rax
   140001a0c:	75 51                	jne    140001a5f <carregar_matriz+0xaf>
   140001a0e:	48 8b 0e             	mov    rcx,QWORD PTR [rsi]
   140001a11:	ba 40 00 00 00       	mov    edx,0x40
   140001a16:	48 0f af 0f          	imul   rcx,QWORD PTR [rdi]
   140001a1a:	48 c1 e1 02          	shl    rcx,0x2
   140001a1e:	ff 15 ec c9 00 00    	call   QWORD PTR [rip+0xc9ec]        # 14000e410 <__imp__aligned_malloc>
   140001a24:	49 89 c6             	mov    r14,rax
   140001a27:	48 85 c0             	test   rax,rax
   140001a2a:	74 26                	je     140001a52 <carregar_matriz+0xa2>
   140001a2c:	4c 8b 06             	mov    r8,QWORD PTR [rsi]
   140001a2f:	ba 04 00 00 00       	mov    edx,0x4
   140001a34:	49 89 d9             	mov    r9,rbx
   140001a37:	48 89 c1             	mov    rcx,rax
   140001a3a:	4c 0f af 07          	imul   r8,QWORD PTR [rdi]
   140001a3e:	e8 6d 66 00 00       	call   1400080b0 <fread>
   140001a43:	48 89 c2             	mov    rdx,rax
   140001a46:	48 8b 06             	mov    rax,QWORD PTR [rsi]
   140001a49:	48 0f af 07          	imul   rax,QWORD PTR [rdi]
   140001a4d:	48 39 c2             	cmp    rdx,rax
   140001a50:	75 24                	jne    140001a76 <carregar_matriz+0xc6>
   140001a52:	48 89 d9             	mov    rcx,rbx
   140001a55:	4c 89 f3             	mov    rbx,r14
   140001a58:	e8 33 66 00 00       	call   140008090 <fclose>
   140001a5d:	eb 0a                	jmp    140001a69 <carregar_matriz+0xb9>
   140001a5f:	48 89 d9             	mov    rcx,rbx
   140001a62:	e8 29 66 00 00       	call   140008090 <fclose>
   140001a67:	31 db                	xor    ebx,ebx
   140001a69:	48 89 d8             	mov    rax,rbx
   140001a6c:	48 83 c4 28          	add    rsp,0x28
   140001a70:	5b                   	pop    rbx
   140001a71:	5e                   	pop    rsi
   140001a72:	5f                   	pop    rdi
   140001a73:	41 5e                	pop    r14
   140001a75:	c3                   	ret
   140001a76:	4c 89 f1             	mov    rcx,r14
   140001a79:	e8 1a 67 00 00       	call   140008198 <free>
   140001a7e:	48 89 d9             	mov    rcx,rbx
   140001a81:	e8 0a 66 00 00       	call   140008090 <fclose>
   140001a86:	eb df                	jmp    140001a67 <carregar_matriz+0xb7>
   140001a88:	90                   	nop
   140001a89:	90                   	nop
   140001a8a:	90                   	nop
   140001a8b:	90                   	nop
   140001a8c:	90                   	nop
   140001a8d:	90                   	nop
   140001a8e:	90                   	nop
   140001a8f:	90                   	nop

0000000140001a90 <omp_get_thread_num>:
   140001a90:	ff 25 d2 c8 00 00    	jmp    QWORD PTR [rip+0xc8d2]        # 14000e368 <__imp_omp_get_thread_num>
   140001a96:	90                   	nop
   140001a97:	90                   	nop

0000000140001a98 <omp_get_num_threads>:
   140001a98:	ff 25 c2 c8 00 00    	jmp    QWORD PTR [rip+0xc8c2]        # 14000e360 <__imp_omp_get_num_threads>
   140001a9e:	90                   	nop
   140001a9f:	90                   	nop

0000000140001aa0 <GOMP_parallel>:
   140001aa0:	ff 25 b2 c8 00 00    	jmp    QWORD PTR [rip+0xc8b2]        # 14000e358 <__IAT_start__>
   140001aa6:	90                   	nop
   140001aa7:	90                   	nop
   140001aa8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140001aaf:	00 

0000000140001ab0 <__do_global_dtors>:
   140001ab0:	48 83 ec 28          	sub    rsp,0x28
   140001ab4:	48 8b 05 45 75 00 00 	mov    rax,QWORD PTR [rip+0x7545]        # 140009000 <__data_start__>
   140001abb:	48 8b 10             	mov    rdx,QWORD PTR [rax]
   140001abe:	48 85 d2             	test   rdx,rdx
   140001ac1:	74 29                	je     140001aec <__do_global_dtors+0x3c>
   140001ac3:	66 90                	xchg   ax,ax
   140001ac5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140001acc:	00 00 00 00 
   140001ad0:	48 83 c0 08          	add    rax,0x8
   140001ad4:	48 89 05 25 75 00 00 	mov    QWORD PTR [rip+0x7525],rax        # 140009000 <__data_start__>
   140001adb:	ff d2                	call   rdx
   140001add:	48 8b 05 1c 75 00 00 	mov    rax,QWORD PTR [rip+0x751c]        # 140009000 <__data_start__>
   140001ae4:	48 8b 10             	mov    rdx,QWORD PTR [rax]
   140001ae7:	48 85 d2             	test   rdx,rdx
   140001aea:	75 e4                	jne    140001ad0 <__do_global_dtors+0x20>
   140001aec:	48 83 c4 28          	add    rsp,0x28
   140001af0:	c3                   	ret
   140001af1:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001af5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140001afc:	00 00 00 00 

0000000140001b00 <__do_global_ctors>:
   140001b00:	56                   	push   rsi
   140001b01:	53                   	push   rbx
   140001b02:	48 83 ec 28          	sub    rsp,0x28
   140001b06:	48 8b 35 a3 8b 00 00 	mov    rsi,QWORD PTR [rip+0x8ba3]        # 14000a6b0 <.refptr.__CTOR_LIST__>
   140001b0d:	48 8b 1e             	mov    rbx,QWORD PTR [rsi]
   140001b10:	48 83 fb ff          	cmp    rbx,0xffffffffffffffff
   140001b14:	74 2a                	je     140001b40 <__do_global_ctors+0x40>
   140001b16:	48 85 db             	test   rbx,rbx
   140001b19:	74 0e                	je     140001b29 <__do_global_ctors+0x29>
   140001b1b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001b20:	ff 14 de             	call   QWORD PTR [rsi+rbx*8]
   140001b23:	48 83 eb 01          	sub    rbx,0x1
   140001b27:	75 f7                	jne    140001b20 <__do_global_ctors+0x20>
   140001b29:	48 8d 0d 80 ff ff ff 	lea    rcx,[rip+0xffffffffffffff80]        # 140001ab0 <__do_global_dtors>
   140001b30:	48 83 c4 28          	add    rsp,0x28
   140001b34:	5b                   	pop    rbx
   140001b35:	5e                   	pop    rsi
   140001b36:	e9 65 f9 ff ff       	jmp    1400014a0 <atexit>
   140001b3b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001b40:	31 c0                	xor    eax,eax
   140001b42:	0f 1f 00             	nop    DWORD PTR [rax]
   140001b45:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140001b4c:	00 00 00 00 
   140001b50:	48 89 c3             	mov    rbx,rax
   140001b53:	48 83 c0 01          	add    rax,0x1
   140001b57:	48 83 3c c6 00       	cmp    QWORD PTR [rsi+rax*8],0x0
   140001b5c:	75 f2                	jne    140001b50 <__do_global_ctors+0x50>
   140001b5e:	eb b6                	jmp    140001b16 <__do_global_ctors+0x16>

0000000140001b60 <__main>:
   140001b60:	8b 05 ba b4 00 00    	mov    eax,DWORD PTR [rip+0xb4ba]        # 14000d020 <initialized.0>
   140001b66:	85 c0                	test   eax,eax
   140001b68:	74 06                	je     140001b70 <__main+0x10>
   140001b6a:	c3                   	ret
   140001b6b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001b70:	c7 05 a6 b4 00 00 01 	mov    DWORD PTR [rip+0xb4a6],0x1        # 14000d020 <initialized.0>
   140001b77:	00 00 00 
   140001b7a:	eb 84                	jmp    140001b00 <__do_global_ctors>
   140001b7c:	90                   	nop
   140001b7d:	90                   	nop
   140001b7e:	90                   	nop
   140001b7f:	90                   	nop

0000000140001b80 <_setargv>:
   140001b80:	31 c0                	xor    eax,eax
   140001b82:	c3                   	ret
   140001b83:	90                   	nop
   140001b84:	90                   	nop
   140001b85:	90                   	nop
   140001b86:	90                   	nop
   140001b87:	90                   	nop
   140001b88:	90                   	nop
   140001b89:	90                   	nop
   140001b8a:	90                   	nop
   140001b8b:	90                   	nop
   140001b8c:	90                   	nop
   140001b8d:	90                   	nop
   140001b8e:	90                   	nop
   140001b8f:	90                   	nop

0000000140001b90 <_matherr>:
   140001b90:	56                   	push   rsi
   140001b91:	53                   	push   rbx
   140001b92:	48 83 ec 78          	sub    rsp,0x78
   140001b96:	0f 11 74 24 40       	movups XMMWORD PTR [rsp+0x40],xmm6
   140001b9b:	0f 11 7c 24 50       	movups XMMWORD PTR [rsp+0x50],xmm7
   140001ba0:	44 0f 11 44 24 60    	movups XMMWORD PTR [rsp+0x60],xmm8
   140001ba6:	83 39 06             	cmp    DWORD PTR [rcx],0x6
   140001ba9:	0f 87 cd 00 00 00    	ja     140001c7c <_matherr+0xec>
   140001baf:	8b 01                	mov    eax,DWORD PTR [rcx]
   140001bb1:	48 8d 15 cc 85 00 00 	lea    rdx,[rip+0x85cc]        # 14000a184 <.rdata+0x124>
   140001bb8:	48 63 04 82          	movsxd rax,DWORD PTR [rdx+rax*4]
   140001bbc:	48 01 d0             	add    rax,rdx
   140001bbf:	ff e0                	jmp    rax
   140001bc1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001bc8:	48 8d 1d b0 84 00 00 	lea    rbx,[rip+0x84b0]        # 14000a07f <.rdata+0x1f>
   140001bcf:	f2 44 0f 10 41 20    	movsd  xmm8,QWORD PTR [rcx+0x20]
   140001bd5:	f2 0f 10 79 18       	movsd  xmm7,QWORD PTR [rcx+0x18]
   140001bda:	f2 0f 10 71 10       	movsd  xmm6,QWORD PTR [rcx+0x10]
   140001bdf:	48 8b 71 08          	mov    rsi,QWORD PTR [rcx+0x8]
   140001be3:	b9 02 00 00 00       	mov    ecx,0x2
   140001be8:	e8 83 64 00 00       	call   140008070 <__acrt_iob_func>
   140001bed:	f2 44 0f 11 44 24 30 	movsd  QWORD PTR [rsp+0x30],xmm8
   140001bf4:	49 89 d8             	mov    r8,rbx
   140001bf7:	48 8d 15 5a 85 00 00 	lea    rdx,[rip+0x855a]        # 14000a158 <.rdata+0xf8>
   140001bfe:	f2 0f 11 7c 24 28    	movsd  QWORD PTR [rsp+0x28],xmm7
   140001c04:	49 89 f1             	mov    r9,rsi
   140001c07:	48 89 c1             	mov    rcx,rax
   140001c0a:	f2 0f 11 74 24 20    	movsd  QWORD PTR [rsp+0x20],xmm6
   140001c10:	e8 2b 63 00 00       	call   140007f40 <fprintf>
   140001c15:	90                   	nop
   140001c16:	0f 10 74 24 40       	movups xmm6,XMMWORD PTR [rsp+0x40]
   140001c1b:	0f 10 7c 24 50       	movups xmm7,XMMWORD PTR [rsp+0x50]
   140001c20:	31 c0                	xor    eax,eax
   140001c22:	44 0f 10 44 24 60    	movups xmm8,XMMWORD PTR [rsp+0x60]
   140001c28:	48 83 c4 78          	add    rsp,0x78
   140001c2c:	5b                   	pop    rbx
   140001c2d:	5e                   	pop    rsi
   140001c2e:	c3                   	ret
   140001c2f:	90                   	nop
   140001c30:	48 8d 1d 29 84 00 00 	lea    rbx,[rip+0x8429]        # 14000a060 <.rdata>
   140001c37:	eb 96                	jmp    140001bcf <_matherr+0x3f>
   140001c39:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001c40:	48 8d 1d 79 84 00 00 	lea    rbx,[rip+0x8479]        # 14000a0c0 <.rdata+0x60>
   140001c47:	eb 86                	jmp    140001bcf <_matherr+0x3f>
   140001c49:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001c50:	48 8d 1d 49 84 00 00 	lea    rbx,[rip+0x8449]        # 14000a0a0 <.rdata+0x40>
   140001c57:	e9 73 ff ff ff       	jmp    140001bcf <_matherr+0x3f>
   140001c5c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001c60:	48 8d 1d a9 84 00 00 	lea    rbx,[rip+0x84a9]        # 14000a110 <.rdata+0xb0>
   140001c67:	e9 63 ff ff ff       	jmp    140001bcf <_matherr+0x3f>
   140001c6c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001c70:	48 8d 1d 71 84 00 00 	lea    rbx,[rip+0x8471]        # 14000a0e8 <.rdata+0x88>
   140001c77:	e9 53 ff ff ff       	jmp    140001bcf <_matherr+0x3f>
   140001c7c:	48 8d 1d c3 84 00 00 	lea    rbx,[rip+0x84c3]        # 14000a146 <.rdata+0xe6>
   140001c83:	e9 47 ff ff ff       	jmp    140001bcf <_matherr+0x3f>
   140001c88:	90                   	nop
   140001c89:	90                   	nop
   140001c8a:	90                   	nop
   140001c8b:	90                   	nop
   140001c8c:	90                   	nop
   140001c8d:	90                   	nop
   140001c8e:	90                   	nop
   140001c8f:	90                   	nop

0000000140001c90 <__report_error>:
   140001c90:	56                   	push   rsi
   140001c91:	53                   	push   rbx
   140001c92:	48 83 ec 38          	sub    rsp,0x38
   140001c96:	48 89 cb             	mov    rbx,rcx
   140001c99:	48 8d 44 24 58       	lea    rax,[rsp+0x58]
   140001c9e:	b9 02 00 00 00       	mov    ecx,0x2
   140001ca3:	4c 89 44 24 60       	mov    QWORD PTR [rsp+0x60],r8
   140001ca8:	4c 89 4c 24 68       	mov    QWORD PTR [rsp+0x68],r9
   140001cad:	48 89 54 24 58       	mov    QWORD PTR [rsp+0x58],rdx
   140001cb2:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   140001cb7:	e8 b4 63 00 00       	call   140008070 <__acrt_iob_func>
   140001cbc:	48 8d 15 dd 84 00 00 	lea    rdx,[rip+0x84dd]        # 14000a1a0 <.rdata>
   140001cc3:	48 89 c1             	mov    rcx,rax
   140001cc6:	e8 75 62 00 00       	call   140007f40 <fprintf>
   140001ccb:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
   140001cd0:	b9 02 00 00 00       	mov    ecx,0x2
   140001cd5:	e8 96 63 00 00       	call   140008070 <__acrt_iob_func>
   140001cda:	48 89 da             	mov    rdx,rbx
   140001cdd:	49 89 f0             	mov    r8,rsi
   140001ce0:	48 89 c1             	mov    rcx,rax
   140001ce3:	e8 18 62 00 00       	call   140007f00 <vfprintf>
   140001ce8:	e8 4b 64 00 00       	call   140008138 <abort>
   140001ced:	90                   	nop
   140001cee:	66 90                	xchg   ax,ax

0000000140001cf0 <mark_section_writable>:
   140001cf0:	57                   	push   rdi
   140001cf1:	56                   	push   rsi
   140001cf2:	53                   	push   rbx
   140001cf3:	48 83 ec 50          	sub    rsp,0x50
   140001cf7:	8b 35 87 b3 00 00    	mov    esi,DWORD PTR [rip+0xb387]        # 14000d084 <maxSections>
   140001cfd:	48 89 cb             	mov    rbx,rcx
   140001d00:	85 f6                	test   esi,esi
   140001d02:	0f 8e 18 01 00 00    	jle    140001e20 <mark_section_writable+0x130>
   140001d08:	48 8b 05 79 b3 00 00 	mov    rax,QWORD PTR [rip+0xb379]        # 14000d088 <the_secs>
   140001d0f:	45 31 c9             	xor    r9d,r9d
   140001d12:	48 83 c0 18          	add    rax,0x18
   140001d16:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140001d1d:	00 00 00 
   140001d20:	4c 8b 00             	mov    r8,QWORD PTR [rax]
   140001d23:	4c 39 c3             	cmp    rbx,r8
   140001d26:	72 13                	jb     140001d3b <mark_section_writable+0x4b>
   140001d28:	48 8b 50 08          	mov    rdx,QWORD PTR [rax+0x8]
   140001d2c:	8b 52 08             	mov    edx,DWORD PTR [rdx+0x8]
   140001d2f:	49 01 d0             	add    r8,rdx
   140001d32:	4c 39 c3             	cmp    rbx,r8
   140001d35:	0f 82 8a 00 00 00    	jb     140001dc5 <mark_section_writable+0xd5>
   140001d3b:	41 83 c1 01          	add    r9d,0x1
   140001d3f:	48 83 c0 28          	add    rax,0x28
   140001d43:	41 39 f1             	cmp    r9d,esi
   140001d46:	75 d8                	jne    140001d20 <mark_section_writable+0x30>
   140001d48:	48 89 d9             	mov    rcx,rbx
   140001d4b:	e8 10 05 00 00       	call   140002260 <__mingw_GetSectionForAddress>
   140001d50:	48 89 c7             	mov    rdi,rax
   140001d53:	48 85 c0             	test   rax,rax
   140001d56:	0f 84 e6 00 00 00    	je     140001e42 <mark_section_writable+0x152>
   140001d5c:	48 8b 05 25 b3 00 00 	mov    rax,QWORD PTR [rip+0xb325]        # 14000d088 <the_secs>
   140001d63:	48 8d 1c b6          	lea    rbx,[rsi+rsi*4]
   140001d67:	48 c1 e3 03          	shl    rbx,0x3
   140001d6b:	48 01 d8             	add    rax,rbx
   140001d6e:	48 89 78 20          	mov    QWORD PTR [rax+0x20],rdi
   140001d72:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140001d78:	e8 93 05 00 00       	call   140002310 <_GetPEImageBase>
   140001d7d:	8b 57 0c             	mov    edx,DWORD PTR [rdi+0xc]
   140001d80:	41 b8 30 00 00 00    	mov    r8d,0x30
   140001d86:	48 8d 0c 10          	lea    rcx,[rax+rdx*1]
   140001d8a:	48 8b 05 f7 b2 00 00 	mov    rax,QWORD PTR [rip+0xb2f7]        # 14000d088 <the_secs>
   140001d91:	48 8d 54 24 20       	lea    rdx,[rsp+0x20]
   140001d96:	48 89 4c 18 18       	mov    QWORD PTR [rax+rbx*1+0x18],rcx
   140001d9b:	ff 15 17 c6 00 00    	call   QWORD PTR [rip+0xc617]        # 14000e3b8 <__imp_VirtualQuery>
   140001da1:	48 85 c0             	test   rax,rax
   140001da4:	0f 84 7d 00 00 00    	je     140001e27 <mark_section_writable+0x137>
   140001daa:	8b 44 24 44          	mov    eax,DWORD PTR [rsp+0x44]
   140001dae:	8d 50 fc             	lea    edx,[rax-0x4]
   140001db1:	83 e2 fb             	and    edx,0xfffffffb
   140001db4:	74 08                	je     140001dbe <mark_section_writable+0xce>
   140001db6:	8d 50 c0             	lea    edx,[rax-0x40]
   140001db9:	83 e2 bf             	and    edx,0xffffffbf
   140001dbc:	75 12                	jne    140001dd0 <mark_section_writable+0xe0>
   140001dbe:	83 05 bf b2 00 00 01 	add    DWORD PTR [rip+0xb2bf],0x1        # 14000d084 <maxSections>
   140001dc5:	48 83 c4 50          	add    rsp,0x50
   140001dc9:	5b                   	pop    rbx
   140001dca:	5e                   	pop    rsi
   140001dcb:	5f                   	pop    rdi
   140001dcc:	c3                   	ret
   140001dcd:	0f 1f 00             	nop    DWORD PTR [rax]
   140001dd0:	83 f8 02             	cmp    eax,0x2
   140001dd3:	48 8b 4c 24 20       	mov    rcx,QWORD PTR [rsp+0x20]
   140001dd8:	48 8b 54 24 38       	mov    rdx,QWORD PTR [rsp+0x38]
   140001ddd:	41 b8 40 00 00 00    	mov    r8d,0x40
   140001de3:	b8 04 00 00 00       	mov    eax,0x4
   140001de8:	44 0f 44 c0          	cmove  r8d,eax
   140001dec:	48 03 1d 95 b2 00 00 	add    rbx,QWORD PTR [rip+0xb295]        # 14000d088 <the_secs>
   140001df3:	48 89 4b 08          	mov    QWORD PTR [rbx+0x8],rcx
   140001df7:	49 89 d9             	mov    r9,rbx
   140001dfa:	48 89 53 10          	mov    QWORD PTR [rbx+0x10],rdx
   140001dfe:	ff 15 ac c5 00 00    	call   QWORD PTR [rip+0xc5ac]        # 14000e3b0 <__imp_VirtualProtect>
   140001e04:	85 c0                	test   eax,eax
   140001e06:	75 b6                	jne    140001dbe <mark_section_writable+0xce>
   140001e08:	ff 15 7a c5 00 00    	call   QWORD PTR [rip+0xc57a]        # 14000e388 <__imp_GetLastError>
   140001e0e:	48 8d 0d 03 84 00 00 	lea    rcx,[rip+0x8403]        # 14000a218 <.rdata+0x78>
   140001e15:	89 c2                	mov    edx,eax
   140001e17:	e8 74 fe ff ff       	call   140001c90 <__report_error>
   140001e1c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001e20:	31 f6                	xor    esi,esi
   140001e22:	e9 21 ff ff ff       	jmp    140001d48 <mark_section_writable+0x58>
   140001e27:	48 8b 05 5a b2 00 00 	mov    rax,QWORD PTR [rip+0xb25a]        # 14000d088 <the_secs>
   140001e2e:	8b 57 08             	mov    edx,DWORD PTR [rdi+0x8]
   140001e31:	48 8d 0d a8 83 00 00 	lea    rcx,[rip+0x83a8]        # 14000a1e0 <.rdata+0x40>
   140001e38:	4c 8b 44 18 18       	mov    r8,QWORD PTR [rax+rbx*1+0x18]
   140001e3d:	e8 4e fe ff ff       	call   140001c90 <__report_error>
   140001e42:	48 89 da             	mov    rdx,rbx
   140001e45:	48 8d 0d 74 83 00 00 	lea    rcx,[rip+0x8374]        # 14000a1c0 <.rdata+0x20>
   140001e4c:	e8 3f fe ff ff       	call   140001c90 <__report_error>
   140001e51:	90                   	nop
   140001e52:	0f 1f 00             	nop    DWORD PTR [rax]
   140001e55:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140001e5c:	00 00 00 00 

0000000140001e60 <_pei386_runtime_relocator>:
   140001e60:	55                   	push   rbp
   140001e61:	41 56                	push   r14
   140001e63:	41 55                	push   r13
   140001e65:	41 54                	push   r12
   140001e67:	57                   	push   rdi
   140001e68:	56                   	push   rsi
   140001e69:	53                   	push   rbx
   140001e6a:	48 83 ec 40          	sub    rsp,0x40
   140001e6e:	48 8d 6c 24 40       	lea    rbp,[rsp+0x40]
   140001e73:	8b 35 07 b2 00 00    	mov    esi,DWORD PTR [rip+0xb207]        # 14000d080 <was_init.0>
   140001e79:	85 f6                	test   esi,esi
   140001e7b:	74 13                	je     140001e90 <_pei386_runtime_relocator+0x30>
   140001e7d:	48 89 ec             	mov    rsp,rbp
   140001e80:	5b                   	pop    rbx
   140001e81:	5e                   	pop    rsi
   140001e82:	5f                   	pop    rdi
   140001e83:	41 5c                	pop    r12
   140001e85:	41 5d                	pop    r13
   140001e87:	41 5e                	pop    r14
   140001e89:	5d                   	pop    rbp
   140001e8a:	c3                   	ret
   140001e8b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001e90:	c7 05 e6 b1 00 00 01 	mov    DWORD PTR [rip+0xb1e6],0x1        # 14000d080 <was_init.0>
   140001e97:	00 00 00 
   140001e9a:	e8 41 04 00 00       	call   1400022e0 <__mingw_GetSectionCount>
   140001e9f:	48 98                	cdqe
   140001ea1:	48 8d 04 80          	lea    rax,[rax+rax*4]
   140001ea5:	48 8d 04 c5 0f 00 00 	lea    rax,[rax*8+0xf]
   140001eac:	00 
   140001ead:	48 83 e0 f0          	and    rax,0xfffffffffffffff0
   140001eb1:	e8 8a 04 00 00       	call   140002340 <___chkstk_ms>
   140001eb6:	4c 8b 2d 13 88 00 00 	mov    r13,QWORD PTR [rip+0x8813]        # 14000a6d0 <.refptr.__RUNTIME_PSEUDO_RELOC_LIST_END__>
   140001ebd:	48 8b 1d 1c 88 00 00 	mov    rbx,QWORD PTR [rip+0x881c]        # 14000a6e0 <.refptr.__RUNTIME_PSEUDO_RELOC_LIST__>
   140001ec4:	48 29 c4             	sub    rsp,rax
   140001ec7:	c7 05 b3 b1 00 00 00 	mov    DWORD PTR [rip+0xb1b3],0x0        # 14000d084 <maxSections>
   140001ece:	00 00 00 
   140001ed1:	48 8d 44 24 30       	lea    rax,[rsp+0x30]
   140001ed6:	48 89 05 ab b1 00 00 	mov    QWORD PTR [rip+0xb1ab],rax        # 14000d088 <the_secs>
   140001edd:	4c 89 e8             	mov    rax,r13
   140001ee0:	48 29 d8             	sub    rax,rbx
   140001ee3:	48 83 f8 07          	cmp    rax,0x7
   140001ee7:	7e 94                	jle    140001e7d <_pei386_runtime_relocator+0x1d>
   140001ee9:	48 83 f8 0b          	cmp    rax,0xb
   140001eed:	0f 8f 6d 01 00 00    	jg     140002060 <_pei386_runtime_relocator+0x200>
   140001ef3:	8b 13                	mov    edx,DWORD PTR [rbx]
   140001ef5:	85 d2                	test   edx,edx
   140001ef7:	0f 85 78 01 00 00    	jne    140002075 <_pei386_runtime_relocator+0x215>
   140001efd:	8b 43 04             	mov    eax,DWORD PTR [rbx+0x4]
   140001f00:	85 c0                	test   eax,eax
   140001f02:	0f 85 6d 01 00 00    	jne    140002075 <_pei386_runtime_relocator+0x215>
   140001f08:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140001f0b:	83 fa 01             	cmp    edx,0x1
   140001f0e:	0f 85 df 02 00 00    	jne    1400021f3 <_pei386_runtime_relocator+0x393>
   140001f14:	48 83 c3 0c          	add    rbx,0xc
   140001f18:	48 8b 3d a1 87 00 00 	mov    rdi,QWORD PTR [rip+0x87a1]        # 14000a6c0 <.refptr.__ImageBase>
   140001f1f:	4c 39 eb             	cmp    rbx,r13
   140001f22:	72 79                	jb     140001f9d <_pei386_runtime_relocator+0x13d>
   140001f24:	e9 54 ff ff ff       	jmp    140001e7d <_pei386_runtime_relocator+0x1d>
   140001f29:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001f30:	83 fa 08             	cmp    edx,0x8
   140001f33:	0f 84 8f 01 00 00    	je     1400020c8 <_pei386_runtime_relocator+0x268>
   140001f39:	83 fa 10             	cmp    edx,0x10
   140001f3c:	0f 85 9d 02 00 00    	jne    1400021df <_pei386_runtime_relocator+0x37f>
   140001f42:	41 0f b7 06          	movzx  eax,WORD PTR [r14]
   140001f46:	66 85 c0             	test   ax,ax
   140001f49:	0f 89 31 02 00 00    	jns    140002180 <_pei386_runtime_relocator+0x320>
   140001f4f:	48 0d 00 00 ff ff    	or     rax,0xffffffffffff0000
   140001f55:	48 29 c8             	sub    rax,rcx
   140001f58:	4c 01 c8             	add    rax,r9
   140001f5b:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140001f5f:	48 3d 00 80 ff ff    	cmp    rax,0xffffffffffff8000
   140001f65:	0f 8c 2b 02 00 00    	jl     140002196 <_pei386_runtime_relocator+0x336>
   140001f6b:	48 3d ff ff 00 00    	cmp    rax,0xffff
   140001f71:	0f 8f 1f 02 00 00    	jg     140002196 <_pei386_runtime_relocator+0x336>
   140001f77:	4c 89 f1             	mov    rcx,r14
   140001f7a:	4c 8d 65 f8          	lea    r12,[rbp-0x8]
   140001f7e:	e8 6d fd ff ff       	call   140001cf0 <mark_section_writable>
   140001f83:	41 b8 02 00 00 00    	mov    r8d,0x2
   140001f89:	4c 89 e2             	mov    rdx,r12
   140001f8c:	4c 89 f1             	mov    rcx,r14
   140001f8f:	e8 bc 61 00 00       	call   140008150 <memcpy>
   140001f94:	48 83 c3 0c          	add    rbx,0xc
   140001f98:	4c 39 eb             	cmp    rbx,r13
   140001f9b:	73 63                	jae    140002000 <_pei386_runtime_relocator+0x1a0>
   140001f9d:	8b 0b                	mov    ecx,DWORD PTR [rbx]
   140001f9f:	44 8b 73 04          	mov    r14d,DWORD PTR [rbx+0x4]
   140001fa3:	0f b6 53 08          	movzx  edx,BYTE PTR [rbx+0x8]
   140001fa7:	48 01 f9             	add    rcx,rdi
   140001faa:	49 01 fe             	add    r14,rdi
   140001fad:	4c 8b 09             	mov    r9,QWORD PTR [rcx]
   140001fb0:	83 fa 20             	cmp    edx,0x20
   140001fb3:	0f 84 67 01 00 00    	je     140002120 <_pei386_runtime_relocator+0x2c0>
   140001fb9:	0f 86 71 ff ff ff    	jbe    140001f30 <_pei386_runtime_relocator+0xd0>
   140001fbf:	83 fa 40             	cmp    edx,0x40
   140001fc2:	0f 85 17 02 00 00    	jne    1400021df <_pei386_runtime_relocator+0x37f>
   140001fc8:	49 8b 06             	mov    rax,QWORD PTR [r14]
   140001fcb:	4c 8d 65 f8          	lea    r12,[rbp-0x8]
   140001fcf:	48 83 c3 0c          	add    rbx,0xc
   140001fd3:	48 29 c8             	sub    rax,rcx
   140001fd6:	4c 89 f1             	mov    rcx,r14
   140001fd9:	4c 01 c8             	add    rax,r9
   140001fdc:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140001fe0:	e8 0b fd ff ff       	call   140001cf0 <mark_section_writable>
   140001fe5:	41 b8 08 00 00 00    	mov    r8d,0x8
   140001feb:	4c 89 e2             	mov    rdx,r12
   140001fee:	4c 89 f1             	mov    rcx,r14
   140001ff1:	e8 5a 61 00 00       	call   140008150 <memcpy>
   140001ff6:	4c 39 eb             	cmp    rbx,r13
   140001ff9:	72 a2                	jb     140001f9d <_pei386_runtime_relocator+0x13d>
   140001ffb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140002000:	8b 05 7e b0 00 00    	mov    eax,DWORD PTR [rip+0xb07e]        # 14000d084 <maxSections>
   140002006:	85 c0                	test   eax,eax
   140002008:	0f 8e 6f fe ff ff    	jle    140001e7d <_pei386_runtime_relocator+0x1d>
   14000200e:	48 8b 3d 9b c3 00 00 	mov    rdi,QWORD PTR [rip+0xc39b]        # 14000e3b0 <__imp_VirtualProtect>
   140002015:	31 db                	xor    ebx,ebx
   140002017:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000201e:	00 00 
   140002020:	48 8b 05 61 b0 00 00 	mov    rax,QWORD PTR [rip+0xb061]        # 14000d088 <the_secs>
   140002027:	48 01 d8             	add    rax,rbx
   14000202a:	44 8b 00             	mov    r8d,DWORD PTR [rax]
   14000202d:	45 85 c0             	test   r8d,r8d
   140002030:	74 0d                	je     14000203f <_pei386_runtime_relocator+0x1df>
   140002032:	48 8b 50 10          	mov    rdx,QWORD PTR [rax+0x10]
   140002036:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   14000203a:	4d 89 e1             	mov    r9,r12
   14000203d:	ff d7                	call   rdi
   14000203f:	83 c6 01             	add    esi,0x1
   140002042:	48 83 c3 28          	add    rbx,0x28
   140002046:	3b 35 38 b0 00 00    	cmp    esi,DWORD PTR [rip+0xb038]        # 14000d084 <maxSections>
   14000204c:	7c d2                	jl     140002020 <_pei386_runtime_relocator+0x1c0>
   14000204e:	48 89 ec             	mov    rsp,rbp
   140002051:	5b                   	pop    rbx
   140002052:	5e                   	pop    rsi
   140002053:	5f                   	pop    rdi
   140002054:	41 5c                	pop    r12
   140002056:	41 5d                	pop    r13
   140002058:	41 5e                	pop    r14
   14000205a:	5d                   	pop    rbp
   14000205b:	c3                   	ret
   14000205c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002060:	44 8b 0b             	mov    r9d,DWORD PTR [rbx]
   140002063:	45 85 c9             	test   r9d,r9d
   140002066:	75 0d                	jne    140002075 <_pei386_runtime_relocator+0x215>
   140002068:	44 8b 43 04          	mov    r8d,DWORD PTR [rbx+0x4]
   14000206c:	45 85 c0             	test   r8d,r8d
   14000206f:	0f 84 56 01 00 00    	je     1400021cb <_pei386_runtime_relocator+0x36b>
   140002075:	4c 39 eb             	cmp    rbx,r13
   140002078:	0f 83 ff fd ff ff    	jae    140001e7d <_pei386_runtime_relocator+0x1d>
   14000207e:	4c 8b 35 3b 86 00 00 	mov    r14,QWORD PTR [rip+0x863b]        # 14000a6c0 <.refptr.__ImageBase>
   140002085:	4c 8d 65 f8          	lea    r12,[rbp-0x8]
   140002089:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002090:	8b 7b 04             	mov    edi,DWORD PTR [rbx+0x4]
   140002093:	8b 03                	mov    eax,DWORD PTR [rbx]
   140002095:	48 83 c3 08          	add    rbx,0x8
   140002099:	41 03 04 3e          	add    eax,DWORD PTR [r14+rdi*1]
   14000209d:	4a 8d 0c 37          	lea    rcx,[rdi+r14*1]
   1400020a1:	89 45 f8             	mov    DWORD PTR [rbp-0x8],eax
   1400020a4:	e8 47 fc ff ff       	call   140001cf0 <mark_section_writable>
   1400020a9:	41 b8 04 00 00 00    	mov    r8d,0x4
   1400020af:	4c 89 e2             	mov    rdx,r12
   1400020b2:	4a 8d 0c 37          	lea    rcx,[rdi+r14*1]
   1400020b6:	e8 95 60 00 00       	call   140008150 <memcpy>
   1400020bb:	4c 39 eb             	cmp    rbx,r13
   1400020be:	72 d0                	jb     140002090 <_pei386_runtime_relocator+0x230>
   1400020c0:	e9 3b ff ff ff       	jmp    140002000 <_pei386_runtime_relocator+0x1a0>
   1400020c5:	0f 1f 00             	nop    DWORD PTR [rax]
   1400020c8:	41 0f b6 06          	movzx  eax,BYTE PTR [r14]
   1400020cc:	84 c0                	test   al,al
   1400020ce:	0f 89 ec 00 00 00    	jns    1400021c0 <_pei386_runtime_relocator+0x360>
   1400020d4:	48 0d 00 ff ff ff    	or     rax,0xffffffffffffff00
   1400020da:	48 29 c8             	sub    rax,rcx
   1400020dd:	4c 01 c8             	add    rax,r9
   1400020e0:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400020e4:	48 83 f8 80          	cmp    rax,0xffffffffffffff80
   1400020e8:	0f 8c a8 00 00 00    	jl     140002196 <_pei386_runtime_relocator+0x336>
   1400020ee:	48 3d ff 00 00 00    	cmp    rax,0xff
   1400020f4:	0f 8f 9c 00 00 00    	jg     140002196 <_pei386_runtime_relocator+0x336>
   1400020fa:	4c 89 f1             	mov    rcx,r14
   1400020fd:	4c 8d 65 f8          	lea    r12,[rbp-0x8]
   140002101:	e8 ea fb ff ff       	call   140001cf0 <mark_section_writable>
   140002106:	41 b8 01 00 00 00    	mov    r8d,0x1
   14000210c:	4c 89 e2             	mov    rdx,r12
   14000210f:	4c 89 f1             	mov    rcx,r14
   140002112:	e8 39 60 00 00       	call   140008150 <memcpy>
   140002117:	e9 78 fe ff ff       	jmp    140001f94 <_pei386_runtime_relocator+0x134>
   14000211c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002120:	41 8b 06             	mov    eax,DWORD PTR [r14]
   140002123:	85 c0                	test   eax,eax
   140002125:	0f 89 85 00 00 00    	jns    1400021b0 <_pei386_runtime_relocator+0x350>
   14000212b:	49 ba 00 00 00 00 ff 	movabs r10,0xffffffff00000000
   140002132:	ff ff ff 
   140002135:	4c 09 d0             	or     rax,r10
   140002138:	48 29 c8             	sub    rax,rcx
   14000213b:	4c 01 c8             	add    rax,r9
   14000213e:	b9 ff ff ff ff       	mov    ecx,0xffffffff
   140002143:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140002147:	48 39 c8             	cmp    rax,rcx
   14000214a:	7f 4a                	jg     140002196 <_pei386_runtime_relocator+0x336>
   14000214c:	48 3d 00 00 00 80    	cmp    rax,0xffffffff80000000
   140002152:	7c 42                	jl     140002196 <_pei386_runtime_relocator+0x336>
   140002154:	4c 89 f1             	mov    rcx,r14
   140002157:	4c 8d 65 f8          	lea    r12,[rbp-0x8]
   14000215b:	e8 90 fb ff ff       	call   140001cf0 <mark_section_writable>
   140002160:	41 b8 04 00 00 00    	mov    r8d,0x4
   140002166:	4c 89 e2             	mov    rdx,r12
   140002169:	4c 89 f1             	mov    rcx,r14
   14000216c:	e8 df 5f 00 00       	call   140008150 <memcpy>
   140002171:	e9 1e fe ff ff       	jmp    140001f94 <_pei386_runtime_relocator+0x134>
   140002176:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000217d:	00 00 00 
   140002180:	48 29 c8             	sub    rax,rcx
   140002183:	4c 01 c8             	add    rax,r9
   140002186:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   14000218a:	48 3d 00 80 ff ff    	cmp    rax,0xffffffffffff8000
   140002190:	0f 8d d5 fd ff ff    	jge    140001f6b <_pei386_runtime_relocator+0x10b>
   140002196:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   14000219b:	4d 89 f0             	mov    r8,r14
   14000219e:	48 8d 0d 03 81 00 00 	lea    rcx,[rip+0x8103]        # 14000a2a8 <.rdata+0x108>
   1400021a5:	e8 e6 fa ff ff       	call   140001c90 <__report_error>
   1400021aa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400021b0:	48 29 c8             	sub    rax,rcx
   1400021b3:	4c 01 c8             	add    rax,r9
   1400021b6:	eb 86                	jmp    14000213e <_pei386_runtime_relocator+0x2de>
   1400021b8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400021bf:	00 
   1400021c0:	48 29 c8             	sub    rax,rcx
   1400021c3:	4c 01 c8             	add    rax,r9
   1400021c6:	e9 15 ff ff ff       	jmp    1400020e0 <_pei386_runtime_relocator+0x280>
   1400021cb:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   1400021ce:	85 c9                	test   ecx,ecx
   1400021d0:	0f 85 32 fd ff ff    	jne    140001f08 <_pei386_runtime_relocator+0xa8>
   1400021d6:	48 83 c3 0c          	add    rbx,0xc
   1400021da:	e9 14 fd ff ff       	jmp    140001ef3 <_pei386_runtime_relocator+0x93>
   1400021df:	48 8d 0d 92 80 00 00 	lea    rcx,[rip+0x8092]        # 14000a278 <.rdata+0xd8>
   1400021e6:	48 c7 45 f8 00 00 00 	mov    QWORD PTR [rbp-0x8],0x0
   1400021ed:	00 
   1400021ee:	e8 9d fa ff ff       	call   140001c90 <__report_error>
   1400021f3:	48 8d 0d 46 80 00 00 	lea    rcx,[rip+0x8046]        # 14000a240 <.rdata+0xa0>
   1400021fa:	e8 91 fa ff ff       	call   140001c90 <__report_error>
   1400021ff:	90                   	nop

0000000140002200 <__mingw_raise_matherr>:
   140002200:	48 83 ec 58          	sub    rsp,0x58
   140002204:	48 8b 05 85 ae 00 00 	mov    rax,QWORD PTR [rip+0xae85]        # 14000d090 <stUserMathErr>
   14000220b:	48 85 c0             	test   rax,rax
   14000220e:	74 29                	je     140002239 <__mingw_raise_matherr+0x39>
   140002210:	f2 0f 10 84 24 80 00 	movsd  xmm0,QWORD PTR [rsp+0x80]
   140002217:	00 00 
   140002219:	66 0f 14 d3          	unpcklpd xmm2,xmm3
   14000221d:	89 4c 24 20          	mov    DWORD PTR [rsp+0x20],ecx
   140002221:	48 8d 4c 24 20       	lea    rcx,[rsp+0x20]
   140002226:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   14000222b:	0f 11 54 24 30       	movups XMMWORD PTR [rsp+0x30],xmm2
   140002230:	f2 0f 11 44 24 40    	movsd  QWORD PTR [rsp+0x40],xmm0
   140002236:	ff d0                	call   rax
   140002238:	90                   	nop
   140002239:	48 83 c4 58          	add    rsp,0x58
   14000223d:	c3                   	ret
   14000223e:	66 90                	xchg   ax,ax

0000000140002240 <__mingw_setusermatherr>:
   140002240:	48 89 0d 49 ae 00 00 	mov    QWORD PTR [rip+0xae49],rcx        # 14000d090 <stUserMathErr>
   140002247:	e9 14 5f 00 00       	jmp    140008160 <__setusermatherr>
   14000224c:	90                   	nop
   14000224d:	90                   	nop
   14000224e:	90                   	nop
   14000224f:	90                   	nop

0000000140002250 <_fpreset>:
   140002250:	db e3                	fninit
   140002252:	c3                   	ret
   140002253:	90                   	nop
   140002254:	90                   	nop
   140002255:	90                   	nop
   140002256:	90                   	nop
   140002257:	90                   	nop
   140002258:	90                   	nop
   140002259:	90                   	nop
   14000225a:	90                   	nop
   14000225b:	90                   	nop
   14000225c:	90                   	nop
   14000225d:	90                   	nop
   14000225e:	90                   	nop
   14000225f:	90                   	nop

0000000140002260 <__mingw_GetSectionForAddress>:
   140002260:	48 8b 05 59 84 00 00 	mov    rax,QWORD PTR [rip+0x8459]        # 14000a6c0 <.refptr.__ImageBase>
   140002267:	66 81 38 4d 5a       	cmp    WORD PTR [rax],0x5a4d
   14000226c:	75 0f                	jne    14000227d <__mingw_GetSectionForAddress+0x1d>
   14000226e:	48 63 50 3c          	movsxd rdx,DWORD PTR [rax+0x3c]
   140002272:	48 01 c2             	add    rdx,rax
   140002275:	81 3a 50 45 00 00    	cmp    DWORD PTR [rdx],0x4550
   14000227b:	74 03                	je     140002280 <__mingw_GetSectionForAddress+0x20>
   14000227d:	31 c0                	xor    eax,eax
   14000227f:	c3                   	ret
   140002280:	66 81 7a 18 0b 02    	cmp    WORD PTR [rdx+0x18],0x20b
   140002286:	75 f5                	jne    14000227d <__mingw_GetSectionForAddress+0x1d>
   140002288:	44 0f b7 42 06       	movzx  r8d,WORD PTR [rdx+0x6]
   14000228d:	66 45 85 c0          	test   r8w,r8w
   140002291:	74 ea                	je     14000227d <__mingw_GetSectionForAddress+0x1d>
   140002293:	48 29 c1             	sub    rcx,rax
   140002296:	0f b7 42 14          	movzx  eax,WORD PTR [rdx+0x14]
   14000229a:	48 8d 44 02 18       	lea    rax,[rdx+rax*1+0x18]
   14000229f:	41 8d 50 ff          	lea    edx,[r8-0x1]
   1400022a3:	48 8d 14 92          	lea    rdx,[rdx+rdx*4]
   1400022a7:	4c 8d 4c d0 28       	lea    r9,[rax+rdx*8+0x28]
   1400022ac:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400022b0:	44 8b 40 0c          	mov    r8d,DWORD PTR [rax+0xc]
   1400022b4:	4c 89 c2             	mov    rdx,r8
   1400022b7:	4c 39 c1             	cmp    rcx,r8
   1400022ba:	72 08                	jb     1400022c4 <__mingw_GetSectionForAddress+0x64>
   1400022bc:	03 50 08             	add    edx,DWORD PTR [rax+0x8]
   1400022bf:	48 39 d1             	cmp    rcx,rdx
   1400022c2:	72 bb                	jb     14000227f <__mingw_GetSectionForAddress+0x1f>
   1400022c4:	48 83 c0 28          	add    rax,0x28
   1400022c8:	4c 39 c8             	cmp    rax,r9
   1400022cb:	75 e3                	jne    1400022b0 <__mingw_GetSectionForAddress+0x50>
   1400022cd:	31 c0                	xor    eax,eax
   1400022cf:	eb ae                	jmp    14000227f <__mingw_GetSectionForAddress+0x1f>
   1400022d1:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400022d5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400022dc:	00 00 00 00 

00000001400022e0 <__mingw_GetSectionCount>:
   1400022e0:	48 8b 05 d9 83 00 00 	mov    rax,QWORD PTR [rip+0x83d9]        # 14000a6c0 <.refptr.__ImageBase>
   1400022e7:	66 81 38 4d 5a       	cmp    WORD PTR [rax],0x5a4d
   1400022ec:	75 0f                	jne    1400022fd <__mingw_GetSectionCount+0x1d>
   1400022ee:	48 63 50 3c          	movsxd rdx,DWORD PTR [rax+0x3c]
   1400022f2:	48 01 d0             	add    rax,rdx
   1400022f5:	81 38 50 45 00 00    	cmp    DWORD PTR [rax],0x4550
   1400022fb:	74 03                	je     140002300 <__mingw_GetSectionCount+0x20>
   1400022fd:	31 c0                	xor    eax,eax
   1400022ff:	c3                   	ret
   140002300:	66 81 78 18 0b 02    	cmp    WORD PTR [rax+0x18],0x20b
   140002306:	75 f5                	jne    1400022fd <__mingw_GetSectionCount+0x1d>
   140002308:	0f b7 40 06          	movzx  eax,WORD PTR [rax+0x6]
   14000230c:	c3                   	ret
   14000230d:	0f 1f 00             	nop    DWORD PTR [rax]

0000000140002310 <_GetPEImageBase>:
   140002310:	48 8b 05 a9 83 00 00 	mov    rax,QWORD PTR [rip+0x83a9]        # 14000a6c0 <.refptr.__ImageBase>
   140002317:	66 81 38 4d 5a       	cmp    WORD PTR [rax],0x5a4d
   14000231c:	75 0f                	jne    14000232d <_GetPEImageBase+0x1d>
   14000231e:	48 63 50 3c          	movsxd rdx,DWORD PTR [rax+0x3c]
   140002322:	48 01 c2             	add    rdx,rax
   140002325:	81 3a 50 45 00 00    	cmp    DWORD PTR [rdx],0x4550
   14000232b:	74 03                	je     140002330 <_GetPEImageBase+0x20>
   14000232d:	31 c0                	xor    eax,eax
   14000232f:	c3                   	ret
   140002330:	66 81 7a 18 0b 02    	cmp    WORD PTR [rdx+0x18],0x20b
   140002336:	ba 00 00 00 00       	mov    edx,0x0
   14000233b:	48 0f 45 c2          	cmovne rax,rdx
   14000233f:	c3                   	ret

0000000140002340 <___chkstk_ms>:
   140002340:	51                   	push   rcx
   140002341:	50                   	push   rax
   140002342:	48 3d 00 10 00 00    	cmp    rax,0x1000
   140002348:	48 8d 4c 24 18       	lea    rcx,[rsp+0x18]
   14000234d:	72 19                	jb     140002368 <___chkstk_ms+0x28>
   14000234f:	48 81 e9 00 10 00 00 	sub    rcx,0x1000
   140002356:	48 83 09 00          	or     QWORD PTR [rcx],0x0
   14000235a:	48 2d 00 10 00 00    	sub    rax,0x1000
   140002360:	48 3d 00 10 00 00    	cmp    rax,0x1000
   140002366:	77 e7                	ja     14000234f <___chkstk_ms+0xf>
   140002368:	48 29 c1             	sub    rcx,rax
   14000236b:	48 83 09 00          	or     QWORD PTR [rcx],0x0
   14000236f:	58                   	pop    rax
   140002370:	59                   	pop    rcx
   140002371:	c3                   	ret
   140002372:	90                   	nop
   140002373:	90                   	nop
   140002374:	90                   	nop
   140002375:	90                   	nop
   140002376:	90                   	nop
   140002377:	90                   	nop
   140002378:	90                   	nop
   140002379:	90                   	nop
   14000237a:	90                   	nop
   14000237b:	90                   	nop
   14000237c:	90                   	nop
   14000237d:	90                   	nop
   14000237e:	90                   	nop
   14000237f:	90                   	nop

0000000140002380 <__mingw_printf>:
   140002380:	56                   	push   rsi
   140002381:	53                   	push   rbx
   140002382:	48 83 ec 48          	sub    rsp,0x48
   140002386:	48 89 cb             	mov    rbx,rcx
   140002389:	48 8d 44 24 68       	lea    rax,[rsp+0x68]
   14000238e:	b9 01 00 00 00       	mov    ecx,0x1
   140002393:	48 89 54 24 68       	mov    QWORD PTR [rsp+0x68],rdx
   140002398:	4c 89 44 24 70       	mov    QWORD PTR [rsp+0x70],r8
   14000239d:	4c 89 4c 24 78       	mov    QWORD PTR [rsp+0x78],r9
   1400023a2:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
   1400023a7:	e8 c4 5c 00 00       	call   140008070 <__acrt_iob_func>
   1400023ac:	48 89 c1             	mov    rcx,rax
   1400023af:	e8 fc 5d 00 00       	call   1400081b0 <_lock_file>
   1400023b4:	48 8b 74 24 38       	mov    rsi,QWORD PTR [rsp+0x38]
   1400023b9:	b9 01 00 00 00       	mov    ecx,0x1
   1400023be:	e8 ad 5c 00 00       	call   140008070 <__acrt_iob_func>
   1400023c3:	49 89 d9             	mov    r9,rbx
   1400023c6:	45 31 c0             	xor    r8d,r8d
   1400023c9:	b9 00 60 00 00       	mov    ecx,0x6000
   1400023ce:	48 89 74 24 20       	mov    QWORD PTR [rsp+0x20],rsi
   1400023d3:	48 89 c2             	mov    rdx,rax
   1400023d6:	e8 d5 20 00 00       	call   1400044b0 <__mingw_pformat>
   1400023db:	b9 01 00 00 00       	mov    ecx,0x1
   1400023e0:	89 c3                	mov    ebx,eax
   1400023e2:	e8 89 5c 00 00       	call   140008070 <__acrt_iob_func>
   1400023e7:	48 89 c1             	mov    rcx,rax
   1400023ea:	e8 c9 5d 00 00       	call   1400081b8 <_unlock_file>
   1400023ef:	89 d8                	mov    eax,ebx
   1400023f1:	48 83 c4 48          	add    rsp,0x48
   1400023f5:	5b                   	pop    rbx
   1400023f6:	5e                   	pop    rsi
   1400023f7:	c3                   	ret
   1400023f8:	90                   	nop
   1400023f9:	90                   	nop
   1400023fa:	90                   	nop
   1400023fb:	90                   	nop
   1400023fc:	90                   	nop
   1400023fd:	90                   	nop
   1400023fe:	90                   	nop
   1400023ff:	90                   	nop

0000000140002400 <__pformat_cvt>:
   140002400:	48 83 ec 78          	sub    rsp,0x78
   140002404:	48 8b 02             	mov    rax,QWORD PTR [rdx]
   140002407:	8b 52 08             	mov    edx,DWORD PTR [rdx+0x8]
   14000240a:	41 89 d3             	mov    r11d,edx
   14000240d:	48 89 44 24 60       	mov    QWORD PTR [rsp+0x60],rax
   140002412:	41 89 ca             	mov    r10d,ecx
   140002415:	48 89 d1             	mov    rcx,rdx
   140002418:	89 54 24 68          	mov    DWORD PTR [rsp+0x68],edx
   14000241c:	f3 0f 6f 44 24 60    	movdqu xmm0,XMMWORD PTR [rsp+0x60]
   140002422:	0f 11 44 24 50       	movups XMMWORD PTR [rsp+0x50],xmm0
   140002427:	66 41 81 e3 ff 7f    	and    r11w,0x7fff
   14000242d:	75 71                	jne    1400024a0 <__pformat_cvt+0xa0>
   14000242f:	48 89 c2             	mov    rdx,rax
   140002432:	48 c1 ea 20          	shr    rdx,0x20
   140002436:	09 d0                	or     eax,edx
   140002438:	0f 84 92 00 00 00    	je     1400024d0 <__pformat_cvt+0xd0>
   14000243e:	85 d2                	test   edx,edx
   140002440:	0f 89 9a 00 00 00    	jns    1400024e0 <__pformat_cvt+0xe0>
   140002446:	41 8d 93 c2 bf ff ff 	lea    edx,[r11-0x403e]
   14000244d:	b8 01 00 00 00       	mov    eax,0x1
   140002452:	0f bf d2             	movsx  edx,dx
   140002455:	89 44 24 4c          	mov    DWORD PTR [rsp+0x4c],eax
   140002459:	81 e1 00 80 00 00    	and    ecx,0x8000
   14000245f:	48 8b 84 24 a0 00 00 	mov    rax,QWORD PTR [rsp+0xa0]
   140002466:	00 
   140002467:	89 08                	mov    DWORD PTR [rax],ecx
   140002469:	48 8d 44 24 60       	lea    rax,[rsp+0x60]
   14000246e:	48 8d 0d cb 6b 00 00 	lea    rcx,[rip+0x6bcb]        # 140009040 <fpi.0>
   140002475:	4c 89 4c 24 30       	mov    QWORD PTR [rsp+0x30],r9
   14000247a:	4c 8d 4c 24 4c       	lea    r9,[rsp+0x4c]
   14000247f:	44 89 44 24 28       	mov    DWORD PTR [rsp+0x28],r8d
   140002484:	4c 8d 44 24 50       	lea    r8,[rsp+0x50]
   140002489:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
   14000248e:	44 89 54 24 20       	mov    DWORD PTR [rsp+0x20],r10d
   140002493:	e8 e8 2e 00 00       	call   140005380 <__gdtoa>
   140002498:	48 83 c4 78          	add    rsp,0x78
   14000249c:	c3                   	ret
   14000249d:	0f 1f 00             	nop    DWORD PTR [rax]
   1400024a0:	66 41 81 fb ff 7f    	cmp    r11w,0x7fff
   1400024a6:	75 9e                	jne    140002446 <__pformat_cvt+0x46>
   1400024a8:	48 89 c2             	mov    rdx,rax
   1400024ab:	48 c1 ea 20          	shr    rdx,0x20
   1400024af:	81 e2 ff ff ff 7f    	and    edx,0x7fffffff
   1400024b5:	09 c2                	or     edx,eax
   1400024b7:	74 37                	je     1400024f0 <__pformat_cvt+0xf0>
   1400024b9:	c7 44 24 4c 04 00 00 	mov    DWORD PTR [rsp+0x4c],0x4
   1400024c0:	00 
   1400024c1:	31 d2                	xor    edx,edx
   1400024c3:	31 c9                	xor    ecx,ecx
   1400024c5:	eb 98                	jmp    14000245f <__pformat_cvt+0x5f>
   1400024c7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   1400024ce:	00 00 
   1400024d0:	31 c0                	xor    eax,eax
   1400024d2:	31 d2                	xor    edx,edx
   1400024d4:	e9 7c ff ff ff       	jmp    140002455 <__pformat_cvt+0x55>
   1400024d9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400024e0:	b8 02 00 00 00       	mov    eax,0x2
   1400024e5:	ba c3 bf ff ff       	mov    edx,0xffffbfc3
   1400024ea:	e9 66 ff ff ff       	jmp    140002455 <__pformat_cvt+0x55>
   1400024ef:	90                   	nop
   1400024f0:	b8 03 00 00 00       	mov    eax,0x3
   1400024f5:	31 d2                	xor    edx,edx
   1400024f7:	e9 59 ff ff ff       	jmp    140002455 <__pformat_cvt+0x55>
   1400024fc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000140002500 <__pformat_putc>:
   140002500:	48 83 ec 28          	sub    rsp,0x28
   140002504:	49 89 d0             	mov    r8,rdx
   140002507:	8b 52 08             	mov    edx,DWORD PTR [rdx+0x8]
   14000250a:	f6 c6 40             	test   dh,0x40
   14000250d:	75 0a                	jne    140002519 <__pformat_putc+0x19>
   14000250f:	41 8b 40 24          	mov    eax,DWORD PTR [r8+0x24]
   140002513:	41 39 40 28          	cmp    DWORD PTR [r8+0x28],eax
   140002517:	7e 13                	jle    14000252c <__pformat_putc+0x2c>
   140002519:	49 8b 00             	mov    rax,QWORD PTR [r8]
   14000251c:	80 e6 20             	and    dh,0x20
   14000251f:	75 1f                	jne    140002540 <__pformat_putc+0x40>
   140002521:	49 63 50 24          	movsxd rdx,DWORD PTR [r8+0x24]
   140002525:	88 0c 10             	mov    BYTE PTR [rax+rdx*1],cl
   140002528:	41 8b 40 24          	mov    eax,DWORD PTR [r8+0x24]
   14000252c:	83 c0 01             	add    eax,0x1
   14000252f:	41 89 40 24          	mov    DWORD PTR [r8+0x24],eax
   140002533:	48 83 c4 28          	add    rsp,0x28
   140002537:	c3                   	ret
   140002538:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000253f:	00 
   140002540:	48 89 c2             	mov    rdx,rax
   140002543:	4c 89 44 24 38       	mov    QWORD PTR [rsp+0x38],r8
   140002548:	e8 5b 5b 00 00       	call   1400080a8 <fputc>
   14000254d:	4c 8b 44 24 38       	mov    r8,QWORD PTR [rsp+0x38]
   140002552:	41 8b 40 24          	mov    eax,DWORD PTR [r8+0x24]
   140002556:	83 c0 01             	add    eax,0x1
   140002559:	41 89 40 24          	mov    DWORD PTR [r8+0x24],eax
   14000255d:	48 83 c4 28          	add    rsp,0x28
   140002561:	c3                   	ret
   140002562:	0f 1f 00             	nop    DWORD PTR [rax]
   140002565:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000256c:	00 00 00 00 

0000000140002570 <__pformat_wputchars>:
   140002570:	41 54                	push   r12
   140002572:	55                   	push   rbp
   140002573:	57                   	push   rdi
   140002574:	56                   	push   rsi
   140002575:	53                   	push   rbx
   140002576:	48 83 ec 40          	sub    rsp,0x40
   14000257a:	41 8b 40 10          	mov    eax,DWORD PTR [r8+0x10]
   14000257e:	89 d7                	mov    edi,edx
   140002580:	39 c2                	cmp    edx,eax
   140002582:	89 c2                	mov    edx,eax
   140002584:	48 89 cd             	mov    rbp,rcx
   140002587:	48 c7 44 24 28 00 00 	mov    QWORD PTR [rsp+0x28],0x0
   14000258e:	00 00 
   140002590:	0f 4e d7             	cmovle edx,edi
   140002593:	85 c0                	test   eax,eax
   140002595:	41 8b 40 0c          	mov    eax,DWORD PTR [r8+0xc]
   140002599:	4c 89 c3             	mov    rbx,r8
   14000259c:	0f 49 fa             	cmovns edi,edx
   14000259f:	39 f8                	cmp    eax,edi
   1400025a1:	0f 8f ce 00 00 00    	jg     140002675 <__pformat_wputchars+0x105>
   1400025a7:	85 ff                	test   edi,edi
   1400025a9:	0f 8e 1c 01 00 00    	jle    1400026cb <__pformat_wputchars+0x15b>
   1400025af:	41 c7 40 0c ff ff ff 	mov    DWORD PTR [r8+0xc],0xffffffff
   1400025b6:	ff 
   1400025b7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   1400025be:	00 00 
   1400025c0:	0f b7 55 00          	movzx  edx,WORD PTR [rbp+0x0]
   1400025c4:	4c 8d 44 24 28       	lea    r8,[rsp+0x28]
   1400025c9:	48 8d 4c 24 30       	lea    rcx,[rsp+0x30]
   1400025ce:	e8 05 5c 00 00       	call   1400081d8 <wcrtomb>
   1400025d3:	85 c0                	test   eax,eax
   1400025d5:	0f 8e 82 00 00 00    	jle    14000265d <__pformat_wputchars+0xed>
   1400025db:	83 e8 01             	sub    eax,0x1
   1400025de:	48 83 c5 02          	add    rbp,0x2
   1400025e2:	48 8d 74 24 30       	lea    rsi,[rsp+0x30]
   1400025e7:	4c 8d 64 04 31       	lea    r12,[rsp+rax*1+0x31]
   1400025ec:	eb 17                	jmp    140002605 <__pformat_wputchars+0x95>
   1400025ee:	66 90                	xchg   ax,ax
   1400025f0:	48 63 53 24          	movsxd rdx,DWORD PTR [rbx+0x24]
   1400025f4:	88 0c 10             	mov    BYTE PTR [rax+rdx*1],cl
   1400025f7:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   1400025fa:	83 c0 01             	add    eax,0x1
   1400025fd:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140002600:	49 39 f4             	cmp    r12,rsi
   140002603:	74 36                	je     14000263b <__pformat_wputchars+0xcb>
   140002605:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140002608:	48 83 c6 01          	add    rsi,0x1
   14000260c:	f6 c6 40             	test   dh,0x40
   14000260f:	75 08                	jne    140002619 <__pformat_wputchars+0xa9>
   140002611:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002614:	39 43 28             	cmp    DWORD PTR [rbx+0x28],eax
   140002617:	7e e1                	jle    1400025fa <__pformat_wputchars+0x8a>
   140002619:	0f be 4e ff          	movsx  ecx,BYTE PTR [rsi-0x1]
   14000261d:	48 8b 03             	mov    rax,QWORD PTR [rbx]
   140002620:	80 e6 20             	and    dh,0x20
   140002623:	74 cb                	je     1400025f0 <__pformat_wputchars+0x80>
   140002625:	48 89 c2             	mov    rdx,rax
   140002628:	e8 7b 5a 00 00       	call   1400080a8 <fputc>
   14000262d:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002630:	83 c0 01             	add    eax,0x1
   140002633:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140002636:	49 39 f4             	cmp    r12,rsi
   140002639:	75 ca                	jne    140002605 <__pformat_wputchars+0x95>
   14000263b:	83 ef 01             	sub    edi,0x1
   14000263e:	75 80                	jne    1400025c0 <__pformat_wputchars+0x50>
   140002640:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140002643:	8d 50 ff             	lea    edx,[rax-0x1]
   140002646:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140002649:	85 c0                	test   eax,eax
   14000264b:	7e 1d                	jle    14000266a <__pformat_wputchars+0xfa>
   14000264d:	0f 1f 00             	nop    DWORD PTR [rax]
   140002650:	48 89 da             	mov    rdx,rbx
   140002653:	b9 20 00 00 00       	mov    ecx,0x20
   140002658:	e8 a3 fe ff ff       	call   140002500 <__pformat_putc>
   14000265d:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140002660:	8d 50 ff             	lea    edx,[rax-0x1]
   140002663:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140002666:	85 c0                	test   eax,eax
   140002668:	7f e6                	jg     140002650 <__pformat_wputchars+0xe0>
   14000266a:	48 83 c4 40          	add    rsp,0x40
   14000266e:	5b                   	pop    rbx
   14000266f:	5e                   	pop    rsi
   140002670:	5f                   	pop    rdi
   140002671:	5d                   	pop    rbp
   140002672:	41 5c                	pop    r12
   140002674:	c3                   	ret
   140002675:	29 f8                	sub    eax,edi
   140002677:	41 f6 40 09 04       	test   BYTE PTR [r8+0x9],0x4
   14000267c:	75 3a                	jne    1400026b8 <__pformat_wputchars+0x148>
   14000267e:	83 e8 01             	sub    eax,0x1
   140002681:	41 89 40 0c          	mov    DWORD PTR [r8+0xc],eax
   140002685:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000268c:	00 00 00 00 
   140002690:	48 89 da             	mov    rdx,rbx
   140002693:	b9 20 00 00 00       	mov    ecx,0x20
   140002698:	e8 63 fe ff ff       	call   140002500 <__pformat_putc>
   14000269d:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   1400026a0:	8d 50 ff             	lea    edx,[rax-0x1]
   1400026a3:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   1400026a6:	85 c0                	test   eax,eax
   1400026a8:	75 e6                	jne    140002690 <__pformat_wputchars+0x120>
   1400026aa:	85 ff                	test   edi,edi
   1400026ac:	0f 8f 0e ff ff ff    	jg     1400025c0 <__pformat_wputchars+0x50>
   1400026b2:	eb a9                	jmp    14000265d <__pformat_wputchars+0xed>
   1400026b4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400026b8:	41 89 40 0c          	mov    DWORD PTR [r8+0xc],eax
   1400026bc:	85 ff                	test   edi,edi
   1400026be:	0f 8f fc fe ff ff    	jg     1400025c0 <__pformat_wputchars+0x50>
   1400026c4:	41 83 68 0c 01       	sub    DWORD PTR [r8+0xc],0x1
   1400026c9:	eb 85                	jmp    140002650 <__pformat_wputchars+0xe0>
   1400026cb:	41 c7 40 0c fe ff ff 	mov    DWORD PTR [r8+0xc],0xfffffffe
   1400026d2:	ff 
   1400026d3:	eb 95                	jmp    14000266a <__pformat_wputchars+0xfa>
   1400026d5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400026dc:	00 00 00 00 

00000001400026e0 <__pformat_putchars>:
   1400026e0:	57                   	push   rdi
   1400026e1:	56                   	push   rsi
   1400026e2:	53                   	push   rbx
   1400026e3:	48 83 ec 20          	sub    rsp,0x20
   1400026e7:	41 8b 40 10          	mov    eax,DWORD PTR [r8+0x10]
   1400026eb:	89 c7                	mov    edi,eax
   1400026ed:	39 c2                	cmp    edx,eax
   1400026ef:	48 89 ce             	mov    rsi,rcx
   1400026f2:	4c 89 c3             	mov    rbx,r8
   1400026f5:	0f 4e fa             	cmovle edi,edx
   1400026f8:	85 c0                	test   eax,eax
   1400026fa:	41 8b 40 0c          	mov    eax,DWORD PTR [r8+0xc]
   1400026fe:	0f 48 fa             	cmovs  edi,edx
   140002701:	39 f8                	cmp    eax,edi
   140002703:	7f 63                	jg     140002768 <__pformat_putchars+0x88>
   140002705:	85 ff                	test   edi,edi
   140002707:	0f 84 f6 00 00 00    	je     140002803 <__pformat_putchars+0x123>
   14000270d:	41 c7 40 0c ff ff ff 	mov    DWORD PTR [r8+0xc],0xffffffff
   140002714:	ff 
   140002715:	8b 43 08             	mov    eax,DWORD PTR [rbx+0x8]
   140002718:	89 ff                	mov    edi,edi
   14000271a:	48 01 f7             	add    rdi,rsi
   14000271d:	eb 1d                	jmp    14000273c <__pformat_putchars+0x5c>
   14000271f:	90                   	nop
   140002720:	48 63 43 24          	movsxd rax,DWORD PTR [rbx+0x24]
   140002724:	88 0c 02             	mov    BYTE PTR [rdx+rax*1],cl
   140002727:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   14000272a:	83 c2 01             	add    edx,0x1
   14000272d:	89 53 24             	mov    DWORD PTR [rbx+0x24],edx
   140002730:	48 39 fe             	cmp    rsi,rdi
   140002733:	0f 84 80 00 00 00    	je     1400027b9 <__pformat_putchars+0xd9>
   140002739:	8b 43 08             	mov    eax,DWORD PTR [rbx+0x8]
   14000273c:	48 83 c6 01          	add    rsi,0x1
   140002740:	f6 c4 40             	test   ah,0x40
   140002743:	75 08                	jne    14000274d <__pformat_putchars+0x6d>
   140002745:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   140002748:	39 53 28             	cmp    DWORD PTR [rbx+0x28],edx
   14000274b:	7e dd                	jle    14000272a <__pformat_putchars+0x4a>
   14000274d:	0f be 4e ff          	movsx  ecx,BYTE PTR [rsi-0x1]
   140002751:	48 8b 13             	mov    rdx,QWORD PTR [rbx]
   140002754:	f6 c4 20             	test   ah,0x20
   140002757:	74 c7                	je     140002720 <__pformat_putchars+0x40>
   140002759:	e8 4a 59 00 00       	call   1400080a8 <fputc>
   14000275e:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   140002761:	eb c7                	jmp    14000272a <__pformat_putchars+0x4a>
   140002763:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140002768:	29 f8                	sub    eax,edi
   14000276a:	89 c2                	mov    edx,eax
   14000276c:	41 8b 40 08          	mov    eax,DWORD PTR [r8+0x8]
   140002770:	f6 c4 04             	test   ah,0x4
   140002773:	75 7b                	jne    1400027f0 <__pformat_putchars+0x110>
   140002775:	8d 42 ff             	lea    eax,[rdx-0x1]
   140002778:	41 89 40 0c          	mov    DWORD PTR [r8+0xc],eax
   14000277c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002780:	48 89 da             	mov    rdx,rbx
   140002783:	b9 20 00 00 00       	mov    ecx,0x20
   140002788:	e8 73 fd ff ff       	call   140002500 <__pformat_putc>
   14000278d:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140002790:	8d 50 ff             	lea    edx,[rax-0x1]
   140002793:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140002796:	85 c0                	test   eax,eax
   140002798:	75 e6                	jne    140002780 <__pformat_putchars+0xa0>
   14000279a:	85 ff                	test   edi,edi
   14000279c:	0f 85 73 ff ff ff    	jne    140002715 <__pformat_putchars+0x35>
   1400027a2:	eb 15                	jmp    1400027b9 <__pformat_putchars+0xd9>
   1400027a4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400027a8:	48 63 43 24          	movsxd rax,DWORD PTR [rbx+0x24]
   1400027ac:	c6 04 02 20          	mov    BYTE PTR [rdx+rax*1],0x20
   1400027b0:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   1400027b3:	83 c2 01             	add    edx,0x1
   1400027b6:	89 53 24             	mov    DWORD PTR [rbx+0x24],edx
   1400027b9:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   1400027bc:	8d 50 ff             	lea    edx,[rax-0x1]
   1400027bf:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   1400027c2:	85 c0                	test   eax,eax
   1400027c4:	7e 45                	jle    14000280b <__pformat_putchars+0x12b>
   1400027c6:	8b 43 08             	mov    eax,DWORD PTR [rbx+0x8]
   1400027c9:	f6 c4 40             	test   ah,0x40
   1400027cc:	75 08                	jne    1400027d6 <__pformat_putchars+0xf6>
   1400027ce:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   1400027d1:	39 53 28             	cmp    DWORD PTR [rbx+0x28],edx
   1400027d4:	7e dd                	jle    1400027b3 <__pformat_putchars+0xd3>
   1400027d6:	48 8b 13             	mov    rdx,QWORD PTR [rbx]
   1400027d9:	f6 c4 20             	test   ah,0x20
   1400027dc:	74 ca                	je     1400027a8 <__pformat_putchars+0xc8>
   1400027de:	b9 20 00 00 00       	mov    ecx,0x20
   1400027e3:	e8 c0 58 00 00       	call   1400080a8 <fputc>
   1400027e8:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   1400027eb:	eb c6                	jmp    1400027b3 <__pformat_putchars+0xd3>
   1400027ed:	0f 1f 00             	nop    DWORD PTR [rax]
   1400027f0:	41 89 50 0c          	mov    DWORD PTR [r8+0xc],edx
   1400027f4:	85 ff                	test   edi,edi
   1400027f6:	0f 85 1c ff ff ff    	jne    140002718 <__pformat_putchars+0x38>
   1400027fc:	41 83 68 0c 01       	sub    DWORD PTR [r8+0xc],0x1
   140002801:	eb c6                	jmp    1400027c9 <__pformat_putchars+0xe9>
   140002803:	41 c7 40 0c fe ff ff 	mov    DWORD PTR [r8+0xc],0xfffffffe
   14000280a:	ff 
   14000280b:	48 83 c4 20          	add    rsp,0x20
   14000280f:	5b                   	pop    rbx
   140002810:	5e                   	pop    rsi
   140002811:	5f                   	pop    rdi
   140002812:	c3                   	ret
   140002813:	66 90                	xchg   ax,ax
   140002815:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000281c:	00 00 00 00 

0000000140002820 <__pformat_puts>:
   140002820:	56                   	push   rsi
   140002821:	53                   	push   rbx
   140002822:	48 83 ec 28          	sub    rsp,0x28
   140002826:	48 8d 05 d3 7a 00 00 	lea    rax,[rip+0x7ad3]        # 14000a300 <.rdata>
   14000282d:	48 85 c9             	test   rcx,rcx
   140002830:	48 89 d6             	mov    rsi,rdx
   140002833:	8b 52 10             	mov    edx,DWORD PTR [rdx+0x10]
   140002836:	48 0f 45 c1          	cmovne rax,rcx
   14000283a:	48 89 c3             	mov    rbx,rax
   14000283d:	48 89 c1             	mov    rcx,rax
   140002840:	85 d2                	test   edx,edx
   140002842:	78 1c                	js     140002860 <__pformat_puts+0x40>
   140002844:	e8 07 58 00 00       	call   140008050 <strnlen>
   140002849:	49 89 f0             	mov    r8,rsi
   14000284c:	89 c2                	mov    edx,eax
   14000284e:	48 89 d9             	mov    rcx,rbx
   140002851:	48 83 c4 28          	add    rsp,0x28
   140002855:	5b                   	pop    rbx
   140002856:	5e                   	pop    rsi
   140002857:	e9 84 fe ff ff       	jmp    1400026e0 <__pformat_putchars>
   14000285c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002860:	e8 e3 57 00 00       	call   140008048 <strlen>
   140002865:	eb e2                	jmp    140002849 <__pformat_puts+0x29>
   140002867:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000286e:	00 00 

0000000140002870 <__pformat_emit_inf_or_nan>:
   140002870:	48 83 ec 38          	sub    rsp,0x38
   140002874:	45 8b 50 08          	mov    r10d,DWORD PTR [r8+0x8]
   140002878:	41 c7 40 10 ff ff ff 	mov    DWORD PTR [r8+0x10],0xffffffff
   14000287f:	ff 
   140002880:	85 c9                	test   ecx,ecx
   140002882:	74 4c                	je     1400028d0 <__pformat_emit_inf_or_nan+0x60>
   140002884:	c6 44 24 2c 2d       	mov    BYTE PTR [rsp+0x2c],0x2d
   140002889:	4c 8d 4c 24 2d       	lea    r9,[rsp+0x2d]
   14000288e:	4c 8d 5c 24 2c       	lea    r11,[rsp+0x2c]
   140002893:	41 83 e2 20          	and    r10d,0x20
   140002897:	31 c9                	xor    ecx,ecx
   140002899:	0f b6 04 0a          	movzx  eax,BYTE PTR [rdx+rcx*1]
   14000289d:	83 e0 df             	and    eax,0xffffffdf
   1400028a0:	44 09 d0             	or     eax,r10d
   1400028a3:	41 88 04 09          	mov    BYTE PTR [r9+rcx*1],al
   1400028a7:	48 83 c1 01          	add    rcx,0x1
   1400028ab:	48 83 f9 03          	cmp    rcx,0x3
   1400028af:	75 e8                	jne    140002899 <__pformat_emit_inf_or_nan+0x29>
   1400028b1:	49 8d 51 03          	lea    rdx,[r9+0x3]
   1400028b5:	4c 89 d9             	mov    rcx,r11
   1400028b8:	44 29 da             	sub    edx,r11d
   1400028bb:	e8 20 fe ff ff       	call   1400026e0 <__pformat_putchars>
   1400028c0:	90                   	nop
   1400028c1:	48 83 c4 38          	add    rsp,0x38
   1400028c5:	c3                   	ret
   1400028c6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   1400028cd:	00 00 00 
   1400028d0:	41 f7 c2 00 01 00 00 	test   r10d,0x100
   1400028d7:	74 07                	je     1400028e0 <__pformat_emit_inf_or_nan+0x70>
   1400028d9:	c6 44 24 2c 2b       	mov    BYTE PTR [rsp+0x2c],0x2b
   1400028de:	eb a9                	jmp    140002889 <__pformat_emit_inf_or_nan+0x19>
   1400028e0:	41 f6 c2 40          	test   r10b,0x40
   1400028e4:	74 0a                	je     1400028f0 <__pformat_emit_inf_or_nan+0x80>
   1400028e6:	c6 44 24 2c 20       	mov    BYTE PTR [rsp+0x2c],0x20
   1400028eb:	eb 9c                	jmp    140002889 <__pformat_emit_inf_or_nan+0x19>
   1400028ed:	0f 1f 00             	nop    DWORD PTR [rax]
   1400028f0:	4c 8d 5c 24 2c       	lea    r11,[rsp+0x2c]
   1400028f5:	4d 89 d9             	mov    r9,r11
   1400028f8:	eb 99                	jmp    140002893 <__pformat_emit_inf_or_nan+0x23>
   1400028fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000140002900 <__pformat_int.isra.0>:
   140002900:	55                   	push   rbp
   140002901:	41 57                	push   r15
   140002903:	41 56                	push   r14
   140002905:	41 55                	push   r13
   140002907:	41 54                	push   r12
   140002909:	57                   	push   rdi
   14000290a:	56                   	push   rsi
   14000290b:	53                   	push   rbx
   14000290c:	48 83 ec 28          	sub    rsp,0x28
   140002910:	48 8d 6c 24 20       	lea    rbp,[rsp+0x20]
   140002915:	31 c0                	xor    eax,eax
   140002917:	44 8b 6a 10          	mov    r13d,DWORD PTR [rdx+0x10]
   14000291b:	44 8b 42 08          	mov    r8d,DWORD PTR [rdx+0x8]
   14000291f:	45 85 ed             	test   r13d,r13d
   140002922:	41 0f 49 c5          	cmovns eax,r13d
   140002926:	48 89 d3             	mov    rbx,rdx
   140002929:	83 c0 17             	add    eax,0x17
   14000292c:	41 f7 c0 00 10 00 00 	test   r8d,0x1000
   140002933:	74 1a                	je     14000294f <__pformat_int.isra.0+0x4f>
   140002935:	89 c2                	mov    edx,eax
   140002937:	41 b9 ab aa aa aa    	mov    r9d,0xaaaaaaab
   14000293d:	49 0f af d1          	imul   rdx,r9
   140002941:	48 c1 ea 21          	shr    rdx,0x21
   140002945:	01 c2                	add    edx,eax
   140002947:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   14000294c:	0f 45 c2             	cmovne eax,edx
   14000294f:	44 8b 5b 0c          	mov    r11d,DWORD PTR [rbx+0xc]
   140002953:	ba 30 30 30 30       	mov    edx,0x30303030
   140002958:	66 0f 6e d2          	movd   xmm2,edx
   14000295c:	41 39 c3             	cmp    r11d,eax
   14000295f:	66 0f 70 c2 00       	pshufd xmm0,xmm2,0x0
   140002964:	41 0f 4d c3          	cmovge eax,r11d
   140002968:	48 83 c0 0f          	add    rax,0xf
   14000296c:	48 c1 e8 04          	shr    rax,0x4
   140002970:	48 c1 e0 04          	shl    rax,0x4
   140002974:	e8 c7 f9 ff ff       	call   140002340 <___chkstk_ms>
   140002979:	48 29 c4             	sub    rsp,rax
   14000297c:	4c 8d 64 24 20       	lea    r12,[rsp+0x20]
   140002981:	41 f6 c0 80          	test   r8b,0x80
   140002985:	74 11                	je     140002998 <__pformat_int.isra.0+0x98>
   140002987:	48 85 c9             	test   rcx,rcx
   14000298a:	0f 88 a0 02 00 00    	js     140002c30 <__pformat_int.isra.0+0x330>
   140002990:	41 80 e0 7f          	and    r8b,0x7f
   140002994:	44 89 43 08          	mov    DWORD PTR [rbx+0x8],r8d
   140002998:	48 85 c9             	test   rcx,rcx
   14000299b:	0f 84 47 03 00 00    	je     140002ce8 <__pformat_int.isra.0+0x3e8>
   1400029a1:	49 ba cd cc cc cc cc 	movabs r10,0xcccccccccccccccd
   1400029a8:	cc cc cc 
   1400029ab:	44 89 c6             	mov    esi,r8d
   1400029ae:	4d 89 e1             	mov    r9,r12
   1400029b1:	49 be 03 00 00 00 00 	movabs r14,0x8000000000000003
   1400029b8:	00 00 80 
   1400029bb:	81 e6 00 10 00 00    	and    esi,0x1000
   1400029c1:	eb 30                	jmp    1400029f3 <__pformat_int.isra.0+0xf3>
   1400029c3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400029c8:	48 89 d1             	mov    rcx,rdx
   1400029cb:	49 39 fc             	cmp    r12,rdi
   1400029ce:	74 20                	je     1400029f0 <__pformat_int.isra.0+0xf0>
   1400029d0:	85 f6                	test   esi,esi
   1400029d2:	74 1c                	je     1400029f0 <__pformat_int.isra.0+0xf0>
   1400029d4:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   1400029d9:	74 15                	je     1400029f0 <__pformat_int.isra.0+0xf0>
   1400029db:	48 89 f8             	mov    rax,rdi
   1400029de:	4c 29 e0             	sub    rax,r12
   1400029e1:	4c 21 f0             	and    rax,r14
   1400029e4:	48 83 f8 03          	cmp    rax,0x3
   1400029e8:	0f 84 52 02 00 00    	je     140002c40 <__pformat_int.isra.0+0x340>
   1400029ee:	66 90                	xchg   ax,ax
   1400029f0:	49 89 f9             	mov    r9,rdi
   1400029f3:	48 89 c8             	mov    rax,rcx
   1400029f6:	49 8d 79 01          	lea    rdi,[r9+0x1]
   1400029fa:	49 f7 e2             	mul    r10
   1400029fd:	48 89 c8             	mov    rax,rcx
   140002a00:	48 c1 ea 03          	shr    rdx,0x3
   140002a04:	4c 8d 3c 92          	lea    r15,[rdx+rdx*4]
   140002a08:	4d 01 ff             	add    r15,r15
   140002a0b:	4c 29 f8             	sub    rax,r15
   140002a0e:	83 c0 30             	add    eax,0x30
   140002a11:	41 88 01             	mov    BYTE PTR [r9],al
   140002a14:	48 83 f9 09          	cmp    rcx,0x9
   140002a18:	77 ae                	ja     1400029c8 <__pformat_int.isra.0+0xc8>
   140002a1a:	45 85 ed             	test   r13d,r13d
   140002a1d:	0f 8e 2d 02 00 00    	jle    140002c50 <__pformat_int.isra.0+0x350>
   140002a23:	48 89 f8             	mov    rax,rdi
   140002a26:	44 89 e9             	mov    ecx,r13d
   140002a29:	4c 29 e0             	sub    rax,r12
   140002a2c:	29 c1                	sub    ecx,eax
   140002a2e:	85 c9                	test   ecx,ecx
   140002a30:	0f 8e 92 00 00 00    	jle    140002ac8 <__pformat_int.isra.0+0x1c8>
   140002a36:	44 8d 49 ff          	lea    r9d,[rcx-0x1]
   140002a3a:	41 83 f9 0e          	cmp    r9d,0xe
   140002a3e:	0f 8e 4b 03 00 00    	jle    140002d8f <__pformat_int.isra.0+0x48f>
   140002a44:	41 89 ca             	mov    r10d,ecx
   140002a47:	48 89 fa             	mov    rdx,rdi
   140002a4a:	66 0f 6f c8          	movdqa xmm1,xmm0
   140002a4e:	41 c1 ea 04          	shr    r10d,0x4
   140002a52:	44 89 d6             	mov    esi,r10d
   140002a55:	48 c1 e6 04          	shl    rsi,0x4
   140002a59:	48 8d 04 37          	lea    rax,[rdi+rsi*1]
   140002a5d:	83 e6 10             	and    esi,0x10
   140002a60:	74 0e                	je     140002a70 <__pformat_int.isra.0+0x170>
   140002a62:	48 8d 57 10          	lea    rdx,[rdi+0x10]
   140002a66:	0f 11 07             	movups XMMWORD PTR [rdi],xmm0
   140002a69:	48 39 c2             	cmp    rdx,rax
   140002a6c:	74 12                	je     140002a80 <__pformat_int.isra.0+0x180>
   140002a6e:	66 90                	xchg   ax,ax
   140002a70:	0f 11 0a             	movups XMMWORD PTR [rdx],xmm1
   140002a73:	48 83 c2 20          	add    rdx,0x20
   140002a77:	0f 11 4a f0          	movups XMMWORD PTR [rdx-0x10],xmm1
   140002a7b:	48 39 c2             	cmp    rdx,rax
   140002a7e:	75 f0                	jne    140002a70 <__pformat_int.isra.0+0x170>
   140002a80:	41 c1 e2 04          	shl    r10d,0x4
   140002a84:	41 39 ca             	cmp    r10d,ecx
   140002a87:	74 37                	je     140002ac0 <__pformat_int.isra.0+0x1c0>
   140002a89:	44 89 c9             	mov    ecx,r9d
   140002a8c:	44 29 d1             	sub    ecx,r10d
   140002a8f:	48 8d 54 08 01       	lea    rdx,[rax+rcx*1+0x1]
   140002a94:	83 e1 01             	and    ecx,0x1
   140002a97:	75 17                	jne    140002ab0 <__pformat_int.isra.0+0x1b0>
   140002a99:	48 83 c0 01          	add    rax,0x1
   140002a9d:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   140002aa1:	48 39 d0             	cmp    rax,rdx
   140002aa4:	74 1a                	je     140002ac0 <__pformat_int.isra.0+0x1c0>
   140002aa6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140002aad:	00 00 00 
   140002ab0:	c6 00 30             	mov    BYTE PTR [rax],0x30
   140002ab3:	48 83 c0 02          	add    rax,0x2
   140002ab7:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   140002abb:	48 39 d0             	cmp    rax,rdx
   140002abe:	75 f0                	jne    140002ab0 <__pformat_int.isra.0+0x1b0>
   140002ac0:	45 89 c9             	mov    r9d,r9d
   140002ac3:	4a 8d 7c 0f 01       	lea    rdi,[rdi+r9*1+0x1]
   140002ac8:	49 39 fc             	cmp    r12,rdi
   140002acb:	0f 84 bf 01 00 00    	je     140002c90 <__pformat_int.isra.0+0x390>
   140002ad1:	45 85 db             	test   r11d,r11d
   140002ad4:	7e 4a                	jle    140002b20 <__pformat_int.isra.0+0x220>
   140002ad6:	48 89 f8             	mov    rax,rdi
   140002ad9:	4c 29 e0             	sub    rax,r12
   140002adc:	41 29 c3             	sub    r11d,eax
   140002adf:	44 89 5b 0c          	mov    DWORD PTR [rbx+0xc],r11d
   140002ae3:	45 85 db             	test   r11d,r11d
   140002ae6:	7e 38                	jle    140002b20 <__pformat_int.isra.0+0x220>
   140002ae8:	41 f7 c0 c0 01 00 00 	test   r8d,0x1c0
   140002aef:	74 08                	je     140002af9 <__pformat_int.isra.0+0x1f9>
   140002af1:	41 83 eb 01          	sub    r11d,0x1
   140002af5:	44 89 5b 0c          	mov    DWORD PTR [rbx+0xc],r11d
   140002af9:	45 85 ed             	test   r13d,r13d
   140002afc:	79 13                	jns    140002b11 <__pformat_int.isra.0+0x211>
   140002afe:	44 89 c0             	mov    eax,r8d
   140002b01:	25 00 06 00 00       	and    eax,0x600
   140002b06:	3d 00 02 00 00       	cmp    eax,0x200
   140002b0b:	0f 84 eb 01 00 00    	je     140002cfc <__pformat_int.isra.0+0x3fc>
   140002b11:	41 f7 c0 00 04 00 00 	test   r8d,0x400
   140002b18:	0f 84 82 01 00 00    	je     140002ca0 <__pformat_int.isra.0+0x3a0>
   140002b1e:	66 90                	xchg   ax,ax
   140002b20:	41 f6 c0 80          	test   r8b,0x80
   140002b24:	0f 84 ce 00 00 00    	je     140002bf8 <__pformat_int.isra.0+0x2f8>
   140002b2a:	c6 07 2d             	mov    BYTE PTR [rdi],0x2d
   140002b2d:	48 8d 77 01          	lea    rsi,[rdi+0x1]
   140002b31:	49 39 f4             	cmp    r12,rsi
   140002b34:	72 23                	jb     140002b59 <__pformat_int.isra.0+0x259>
   140002b36:	eb 69                	jmp    140002ba1 <__pformat_int.isra.0+0x2a1>
   140002b38:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140002b3f:	00 
   140002b40:	48 63 43 24          	movsxd rax,DWORD PTR [rbx+0x24]
   140002b44:	88 0c 02             	mov    BYTE PTR [rdx+rax*1],cl
   140002b47:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002b4a:	83 c0 01             	add    eax,0x1
   140002b4d:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140002b50:	49 39 f4             	cmp    r12,rsi
   140002b53:	74 4c                	je     140002ba1 <__pformat_int.isra.0+0x2a1>
   140002b55:	44 8b 43 08          	mov    r8d,DWORD PTR [rbx+0x8]
   140002b59:	48 83 ee 01          	sub    rsi,0x1
   140002b5d:	41 f7 c0 00 40 00 00 	test   r8d,0x4000
   140002b64:	75 08                	jne    140002b6e <__pformat_int.isra.0+0x26e>
   140002b66:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002b69:	39 43 28             	cmp    DWORD PTR [rbx+0x28],eax
   140002b6c:	7e dc                	jle    140002b4a <__pformat_int.isra.0+0x24a>
   140002b6e:	41 81 e0 00 20 00 00 	and    r8d,0x2000
   140002b75:	0f be 0e             	movsx  ecx,BYTE PTR [rsi]
   140002b78:	48 8b 13             	mov    rdx,QWORD PTR [rbx]
   140002b7b:	74 c3                	je     140002b40 <__pformat_int.isra.0+0x240>
   140002b7d:	e8 26 55 00 00       	call   1400080a8 <fputc>
   140002b82:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002b85:	eb c3                	jmp    140002b4a <__pformat_int.isra.0+0x24a>
   140002b87:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140002b8e:	00 00 
   140002b90:	48 63 53 24          	movsxd rdx,DWORD PTR [rbx+0x24]
   140002b94:	c6 04 10 20          	mov    BYTE PTR [rax+rdx*1],0x20
   140002b98:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002b9b:	83 c0 01             	add    eax,0x1
   140002b9e:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140002ba1:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140002ba4:	8d 50 ff             	lea    edx,[rax-0x1]
   140002ba7:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140002baa:	85 c0                	test   eax,eax
   140002bac:	7e 32                	jle    140002be0 <__pformat_int.isra.0+0x2e0>
   140002bae:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140002bb1:	f6 c6 40             	test   dh,0x40
   140002bb4:	75 08                	jne    140002bbe <__pformat_int.isra.0+0x2be>
   140002bb6:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002bb9:	39 43 28             	cmp    DWORD PTR [rbx+0x28],eax
   140002bbc:	7e dd                	jle    140002b9b <__pformat_int.isra.0+0x29b>
   140002bbe:	48 8b 03             	mov    rax,QWORD PTR [rbx]
   140002bc1:	80 e6 20             	and    dh,0x20
   140002bc4:	74 ca                	je     140002b90 <__pformat_int.isra.0+0x290>
   140002bc6:	48 89 c2             	mov    rdx,rax
   140002bc9:	b9 20 00 00 00       	mov    ecx,0x20
   140002bce:	e8 d5 54 00 00       	call   1400080a8 <fputc>
   140002bd3:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140002bd6:	eb c3                	jmp    140002b9b <__pformat_int.isra.0+0x29b>
   140002bd8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140002bdf:	00 
   140002be0:	48 8d 65 08          	lea    rsp,[rbp+0x8]
   140002be4:	5b                   	pop    rbx
   140002be5:	5e                   	pop    rsi
   140002be6:	5f                   	pop    rdi
   140002be7:	41 5c                	pop    r12
   140002be9:	41 5d                	pop    r13
   140002beb:	41 5e                	pop    r14
   140002bed:	41 5f                	pop    r15
   140002bef:	5d                   	pop    rbp
   140002bf0:	c3                   	ret
   140002bf1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002bf8:	41 f7 c0 00 01 00 00 	test   r8d,0x100
   140002bff:	74 0f                	je     140002c10 <__pformat_int.isra.0+0x310>
   140002c01:	c6 07 2b             	mov    BYTE PTR [rdi],0x2b
   140002c04:	48 8d 77 01          	lea    rsi,[rdi+0x1]
   140002c08:	e9 24 ff ff ff       	jmp    140002b31 <__pformat_int.isra.0+0x231>
   140002c0d:	0f 1f 00             	nop    DWORD PTR [rax]
   140002c10:	48 89 fe             	mov    rsi,rdi
   140002c13:	41 f6 c0 40          	test   r8b,0x40
   140002c17:	0f 84 14 ff ff ff    	je     140002b31 <__pformat_int.isra.0+0x231>
   140002c1d:	c6 07 20             	mov    BYTE PTR [rdi],0x20
   140002c20:	48 83 c6 01          	add    rsi,0x1
   140002c24:	e9 08 ff ff ff       	jmp    140002b31 <__pformat_int.isra.0+0x231>
   140002c29:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002c30:	48 f7 d9             	neg    rcx
   140002c33:	e9 69 fd ff ff       	jmp    1400029a1 <__pformat_int.isra.0+0xa1>
   140002c38:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140002c3f:	00 
   140002c40:	41 c6 41 01 2c       	mov    BYTE PTR [r9+0x1],0x2c
   140002c45:	49 83 c1 02          	add    r9,0x2
   140002c49:	e9 a5 fd ff ff       	jmp    1400029f3 <__pformat_int.isra.0+0xf3>
   140002c4e:	66 90                	xchg   ax,ax
   140002c50:	49 39 fc             	cmp    r12,rdi
   140002c53:	0f 85 78 fe ff ff    	jne    140002ad1 <__pformat_int.isra.0+0x1d1>
   140002c59:	45 85 ed             	test   r13d,r13d
   140002c5c:	75 32                	jne    140002c90 <__pformat_int.isra.0+0x390>
   140002c5e:	45 85 db             	test   r11d,r11d
   140002c61:	0f 8e b9 fe ff ff    	jle    140002b20 <__pformat_int.isra.0+0x220>
   140002c67:	44 89 5b 0c          	mov    DWORD PTR [rbx+0xc],r11d
   140002c6b:	41 f7 c0 c0 01 00 00 	test   r8d,0x1c0
   140002c72:	0f 85 0a 01 00 00    	jne    140002d82 <__pformat_int.isra.0+0x482>
   140002c78:	41 f7 c0 00 04 00 00 	test   r8d,0x400
   140002c7f:	0f 85 9b fe ff ff    	jne    140002b20 <__pformat_int.isra.0+0x220>
   140002c85:	83 6b 0c 01          	sub    DWORD PTR [rbx+0xc],0x1
   140002c89:	eb 35                	jmp    140002cc0 <__pformat_int.isra.0+0x3c0>
   140002c8b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140002c90:	c6 07 30             	mov    BYTE PTR [rdi],0x30
   140002c93:	48 83 c7 01          	add    rdi,0x1
   140002c97:	e9 35 fe ff ff       	jmp    140002ad1 <__pformat_int.isra.0+0x1d1>
   140002c9c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002ca0:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140002ca3:	8d 50 ff             	lea    edx,[rax-0x1]
   140002ca6:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140002ca9:	85 c0                	test   eax,eax
   140002cab:	0f 8e 6f fe ff ff    	jle    140002b20 <__pformat_int.isra.0+0x220>
   140002cb1:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140002cb5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002cbc:	00 00 00 00 
   140002cc0:	48 89 da             	mov    rdx,rbx
   140002cc3:	b9 20 00 00 00       	mov    ecx,0x20
   140002cc8:	e8 33 f8 ff ff       	call   140002500 <__pformat_putc>
   140002ccd:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140002cd0:	8d 50 ff             	lea    edx,[rax-0x1]
   140002cd3:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140002cd6:	85 c0                	test   eax,eax
   140002cd8:	7f e6                	jg     140002cc0 <__pformat_int.isra.0+0x3c0>
   140002cda:	44 8b 43 08          	mov    r8d,DWORD PTR [rbx+0x8]
   140002cde:	e9 3d fe ff ff       	jmp    140002b20 <__pformat_int.isra.0+0x220>
   140002ce3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140002ce8:	4c 89 e7             	mov    rdi,r12
   140002ceb:	44 89 e9             	mov    ecx,r13d
   140002cee:	45 85 ed             	test   r13d,r13d
   140002cf1:	0f 8f 3f fd ff ff    	jg     140002a36 <__pformat_int.isra.0+0x136>
   140002cf7:	e9 5d ff ff ff       	jmp    140002c59 <__pformat_int.isra.0+0x359>
   140002cfc:	44 8b 4b 0c          	mov    r9d,DWORD PTR [rbx+0xc]
   140002d00:	41 8d 49 ff          	lea    ecx,[r9-0x1]
   140002d04:	89 4b 0c             	mov    DWORD PTR [rbx+0xc],ecx
   140002d07:	45 85 c9             	test   r9d,r9d
   140002d0a:	0f 8e 10 fe ff ff    	jle    140002b20 <__pformat_int.isra.0+0x220>
   140002d10:	83 f9 0e             	cmp    ecx,0xe
   140002d13:	0f 86 81 00 00 00    	jbe    140002d9a <__pformat_int.isra.0+0x49a>
   140002d19:	45 89 ca             	mov    r10d,r9d
   140002d1c:	48 89 fa             	mov    rdx,rdi
   140002d1f:	41 c1 ea 04          	shr    r10d,0x4
   140002d23:	45 89 d3             	mov    r11d,r10d
   140002d26:	49 c1 e3 04          	shl    r11,0x4
   140002d2a:	49 8d 04 3b          	lea    rax,[r11+rdi*1]
   140002d2e:	41 83 e3 10          	and    r11d,0x10
   140002d32:	74 0c                	je     140002d40 <__pformat_int.isra.0+0x440>
   140002d34:	48 8d 57 10          	lea    rdx,[rdi+0x10]
   140002d38:	0f 11 07             	movups XMMWORD PTR [rdi],xmm0
   140002d3b:	48 39 d0             	cmp    rax,rdx
   140002d3e:	74 10                	je     140002d50 <__pformat_int.isra.0+0x450>
   140002d40:	0f 11 02             	movups XMMWORD PTR [rdx],xmm0
   140002d43:	48 83 c2 20          	add    rdx,0x20
   140002d47:	0f 11 42 f0          	movups XMMWORD PTR [rdx-0x10],xmm0
   140002d4b:	48 39 d0             	cmp    rax,rdx
   140002d4e:	75 f0                	jne    140002d40 <__pformat_int.isra.0+0x440>
   140002d50:	41 c1 e2 04          	shl    r10d,0x4
   140002d54:	45 39 ca             	cmp    r10d,r9d
   140002d57:	74 17                	je     140002d70 <__pformat_int.isra.0+0x470>
   140002d59:	44 29 d1             	sub    ecx,r10d
   140002d5c:	8d 4c 01 01          	lea    ecx,[rcx+rax*1+0x1]
   140002d60:	48 83 c0 01          	add    rax,0x1
   140002d64:	89 ca                	mov    edx,ecx
   140002d66:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   140002d6a:	29 c2                	sub    edx,eax
   140002d6c:	85 d2                	test   edx,edx
   140002d6e:	7f f0                	jg     140002d60 <__pformat_int.isra.0+0x460>
   140002d70:	45 89 c9             	mov    r9d,r9d
   140002d73:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   140002d7a:	4c 01 cf             	add    rdi,r9
   140002d7d:	e9 9e fd ff ff       	jmp    140002b20 <__pformat_int.isra.0+0x220>
   140002d82:	41 83 eb 01          	sub    r11d,0x1
   140002d86:	44 89 5b 0c          	mov    DWORD PTR [rbx+0xc],r11d
   140002d8a:	e9 82 fd ff ff       	jmp    140002b11 <__pformat_int.isra.0+0x211>
   140002d8f:	44 89 c9             	mov    ecx,r9d
   140002d92:	48 89 f8             	mov    rax,rdi
   140002d95:	e9 f5 fc ff ff       	jmp    140002a8f <__pformat_int.isra.0+0x18f>
   140002d9a:	48 89 f8             	mov    rax,rdi
   140002d9d:	eb bd                	jmp    140002d5c <__pformat_int.isra.0+0x45c>
   140002d9f:	90                   	nop

0000000140002da0 <__pformat_xint.isra.0>:
   140002da0:	55                   	push   rbp
   140002da1:	41 57                	push   r15
   140002da3:	41 56                	push   r14
   140002da5:	41 55                	push   r13
   140002da7:	41 54                	push   r12
   140002da9:	57                   	push   rdi
   140002daa:	56                   	push   rsi
   140002dab:	53                   	push   rbx
   140002dac:	48 83 ec 38          	sub    rsp,0x38
   140002db0:	48 8d 6c 24 30       	lea    rbp,[rsp+0x30]
   140002db5:	b8 30 30 30 30       	mov    eax,0x30303030
   140002dba:	66 0f 6e d0          	movd   xmm2,eax
   140002dbe:	66 0f 70 c2 00       	pshufd xmm0,xmm2,0x0
   140002dc3:	41 89 cb             	mov    r11d,ecx
   140002dc6:	49 89 d1             	mov    r9,rdx
   140002dc9:	4c 89 c3             	mov    rbx,r8
   140002dcc:	83 f9 62             	cmp    ecx,0x62
   140002dcf:	0f 84 9b 05 00 00    	je     140003370 <__pformat_xint.isra.0+0x5d0>
   140002dd5:	83 f9 6f             	cmp    ecx,0x6f
   140002dd8:	74 5e                	je     140002e38 <__pformat_xint.isra.0+0x98>
   140002dda:	83 f9 42             	cmp    ecx,0x42
   140002ddd:	0f 84 bd 01 00 00    	je     140002fa0 <__pformat_xint.isra.0+0x200>
   140002de3:	45 8b 68 10          	mov    r13d,DWORD PTR [r8+0x10]
   140002de7:	31 c0                	xor    eax,eax
   140002de9:	45 8b 60 08          	mov    r12d,DWORD PTR [r8+0x8]
   140002ded:	45 85 ed             	test   r13d,r13d
   140002df0:	44 89 e2             	mov    edx,r12d
   140002df3:	41 0f 49 c5          	cmovns eax,r13d
   140002df7:	83 c0 12             	add    eax,0x12
   140002dfa:	41 f7 c4 00 10 00 00 	test   r12d,0x1000
   140002e01:	0f 85 41 03 00 00    	jne    140003148 <__pformat_xint.isra.0+0x3a8>
   140002e07:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   140002e0a:	39 c7                	cmp    edi,eax
   140002e0c:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   140002e0f:	0f 4d c7             	cmovge eax,edi
   140002e12:	48 83 c0 0f          	add    rax,0xf
   140002e16:	48 c1 e8 04          	shr    rax,0x4
   140002e1a:	48 c1 e0 04          	shl    rax,0x4
   140002e1e:	e8 1d f5 ff ff       	call   140002340 <___chkstk_ms>
   140002e23:	b9 04 00 00 00       	mov    ecx,0x4
   140002e28:	48 29 c4             	sub    rsp,rax
   140002e2b:	48 8d 7c 24 20       	lea    rdi,[rsp+0x20]
   140002e30:	e9 5b 03 00 00       	jmp    140003190 <__pformat_xint.isra.0+0x3f0>
   140002e35:	0f 1f 00             	nop    DWORD PTR [rax]
   140002e38:	45 8b 68 10          	mov    r13d,DWORD PTR [r8+0x10]
   140002e3c:	31 c0                	xor    eax,eax
   140002e3e:	45 8b 60 08          	mov    r12d,DWORD PTR [r8+0x8]
   140002e42:	45 85 ed             	test   r13d,r13d
   140002e45:	44 89 e2             	mov    edx,r12d
   140002e48:	41 0f 49 c5          	cmovns eax,r13d
   140002e4c:	83 c0 18             	add    eax,0x18
   140002e4f:	41 f7 c4 00 10 00 00 	test   r12d,0x1000
   140002e56:	0f 85 24 01 00 00    	jne    140002f80 <__pformat_xint.isra.0+0x1e0>
   140002e5c:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   140002e5f:	39 c7                	cmp    edi,eax
   140002e61:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   140002e64:	0f 4d c7             	cmovge eax,edi
   140002e67:	48 83 c0 0f          	add    rax,0xf
   140002e6b:	48 c1 e8 04          	shr    rax,0x4
   140002e6f:	48 c1 e0 04          	shl    rax,0x4
   140002e73:	e8 c8 f4 ff ff       	call   140002340 <___chkstk_ms>
   140002e78:	b9 03 00 00 00       	mov    ecx,0x3
   140002e7d:	48 29 c4             	sub    rsp,rax
   140002e80:	48 8d 7c 24 20       	lea    rdi,[rsp+0x20]
   140002e85:	41 b8 07 00 00 00    	mov    r8d,0x7
   140002e8b:	4d 85 c9             	test   r9,r9
   140002e8e:	0f 84 62 07 00 00    	je     1400035f6 <__pformat_xint.isra.0+0x856>
   140002e94:	45 89 da             	mov    r10d,r11d
   140002e97:	48 89 fe             	mov    rsi,rdi
   140002e9a:	41 83 e2 20          	and    r10d,0x20
   140002e9e:	90                   	nop
   140002e9f:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002ea6:	00 00 00 00 
   140002eaa:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002eb1:	00 00 00 00 
   140002eb5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140002ebc:	00 00 00 00 
   140002ec0:	44 89 c0             	mov    eax,r8d
   140002ec3:	49 89 f6             	mov    r14,rsi
   140002ec6:	48 83 c6 01          	add    rsi,0x1
   140002eca:	44 21 c8             	and    eax,r9d
   140002ecd:	44 8d 78 30          	lea    r15d,[rax+0x30]
   140002ed1:	83 c0 37             	add    eax,0x37
   140002ed4:	44 09 d0             	or     eax,r10d
   140002ed7:	41 80 ff 39          	cmp    r15b,0x39
   140002edb:	41 0f 46 c7          	cmovbe eax,r15d
   140002edf:	49 d3 e9             	shr    r9,cl
   140002ee2:	88 46 ff             	mov    BYTE PTR [rsi-0x1],al
   140002ee5:	4d 85 c9             	test   r9,r9
   140002ee8:	75 d6                	jne    140002ec0 <__pformat_xint.isra.0+0x120>
   140002eea:	48 39 fe             	cmp    rsi,rdi
   140002eed:	0f 84 ed 04 00 00    	je     1400033e0 <__pformat_xint.isra.0+0x640>
   140002ef3:	45 85 ed             	test   r13d,r13d
   140002ef6:	0f 8e 44 04 00 00    	jle    140003340 <__pformat_xint.isra.0+0x5a0>
   140002efc:	49 89 f0             	mov    r8,rsi
   140002eff:	44 89 e9             	mov    ecx,r13d
   140002f02:	49 29 f8             	sub    r8,rdi
   140002f05:	44 29 c1             	sub    ecx,r8d
   140002f08:	85 c9                	test   ecx,ecx
   140002f0a:	0f 8f 30 01 00 00    	jg     140003040 <__pformat_xint.isra.0+0x2a0>
   140002f10:	44 89 e0             	mov    eax,r12d
   140002f13:	25 00 08 00 00       	and    eax,0x800
   140002f18:	41 83 fb 6f          	cmp    r11d,0x6f
   140002f1c:	0f 84 9a 05 00 00    	je     1400034bc <__pformat_xint.isra.0+0x71c>
   140002f22:	44 3b 45 fc          	cmp    r8d,DWORD PTR [rbp-0x4]
   140002f26:	0f 8d 4c 05 00 00    	jge    140003478 <__pformat_xint.isra.0+0x6d8>
   140002f2c:	44 8b 75 fc          	mov    r14d,DWORD PTR [rbp-0x4]
   140002f30:	45 29 c6             	sub    r14d,r8d
   140002f33:	44 89 73 0c          	mov    DWORD PTR [rbx+0xc],r14d
   140002f37:	85 c0                	test   eax,eax
   140002f39:	0f 84 a9 02 00 00    	je     1400031e8 <__pformat_xint.isra.0+0x448>
   140002f3f:	41 83 ee 02          	sub    r14d,0x2
   140002f43:	45 85 f6             	test   r14d,r14d
   140002f46:	0f 8e dd 03 00 00    	jle    140003329 <__pformat_xint.isra.0+0x589>
   140002f4c:	44 88 1e             	mov    BYTE PTR [rsi],r11b
   140002f4f:	48 89 f0             	mov    rax,rsi
   140002f52:	48 83 c6 02          	add    rsi,0x2
   140002f56:	41 81 e4 00 04 00 00 	and    r12d,0x400
   140002f5d:	c6 40 01 30          	mov    BYTE PTR [rax+0x1],0x30
   140002f61:	0f 84 8a 02 00 00    	je     1400031f1 <__pformat_xint.isra.0+0x451>
   140002f67:	45 8d 6e ff          	lea    r13d,[r14-0x1]
   140002f6b:	48 39 f7             	cmp    rdi,rsi
   140002f6e:	0f 82 d4 02 00 00    	jb     140003248 <__pformat_xint.isra.0+0x4a8>
   140002f74:	e9 2c 03 00 00       	jmp    1400032a5 <__pformat_xint.isra.0+0x505>
   140002f79:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140002f80:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   140002f85:	0f 85 27 05 00 00    	jne    1400034b2 <__pformat_xint.isra.0+0x712>
   140002f8b:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   140002f8e:	39 f8                	cmp    eax,edi
   140002f90:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   140002f93:	0f 4c c7             	cmovl  eax,edi
   140002f96:	e9 cc fe ff ff       	jmp    140002e67 <__pformat_xint.isra.0+0xc7>
   140002f9b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140002fa0:	45 8b 68 10          	mov    r13d,DWORD PTR [r8+0x10]
   140002fa4:	31 c0                	xor    eax,eax
   140002fa6:	45 8b 60 08          	mov    r12d,DWORD PTR [r8+0x8]
   140002faa:	45 85 ed             	test   r13d,r13d
   140002fad:	44 89 e2             	mov    edx,r12d
   140002fb0:	41 0f 49 c5          	cmovns eax,r13d
   140002fb4:	83 c0 42             	add    eax,0x42
   140002fb7:	41 f7 c4 00 10 00 00 	test   r12d,0x1000
   140002fbe:	0f 84 d7 03 00 00    	je     14000339b <__pformat_xint.isra.0+0x5fb>
   140002fc4:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   140002fc9:	0f 84 e6 05 00 00    	je     1400035b5 <__pformat_xint.isra.0+0x815>
   140002fcf:	b9 01 00 00 00       	mov    ecx,0x1
   140002fd4:	41 89 c0             	mov    r8d,eax
   140002fd7:	41 ba ab aa aa aa    	mov    r10d,0xaaaaaaab
   140002fdd:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   140002fe0:	4d 0f af c2          	imul   r8,r10
   140002fe4:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   140002fe7:	49 c1 e8 21          	shr    r8,0x21
   140002feb:	44 01 c0             	add    eax,r8d
   140002fee:	39 f8                	cmp    eax,edi
   140002ff0:	0f 4c c7             	cmovl  eax,edi
   140002ff3:	48 83 c0 0f          	add    rax,0xf
   140002ff7:	48 c1 e8 04          	shr    rax,0x4
   140002ffb:	48 c1 e0 04          	shl    rax,0x4
   140002fff:	e8 3c f3 ff ff       	call   140002340 <___chkstk_ms>
   140003004:	48 29 c4             	sub    rsp,rax
   140003007:	48 8d 7c 24 20       	lea    rdi,[rsp+0x20]
   14000300c:	41 83 fb 62          	cmp    r11d,0x62
   140003010:	0f 85 66 01 00 00    	jne    14000317c <__pformat_xint.isra.0+0x3dc>
   140003016:	41 b8 01 00 00 00    	mov    r8d,0x1
   14000301c:	4d 85 c9             	test   r9,r9
   14000301f:	0f 85 6f fe ff ff    	jne    140002e94 <__pformat_xint.isra.0+0xf4>
   140003025:	44 89 e2             	mov    edx,r12d
   140003028:	48 89 fe             	mov    rsi,rdi
   14000302b:	44 89 e9             	mov    ecx,r13d
   14000302e:	80 e6 f7             	and    dh,0xf7
   140003031:	89 53 08             	mov    DWORD PTR [rbx+0x8],edx
   140003034:	45 85 ed             	test   r13d,r13d
   140003037:	0f 8e a0 05 00 00    	jle    1400035dd <__pformat_xint.isra.0+0x83d>
   14000303d:	0f 1f 00             	nop    DWORD PTR [rax]
   140003040:	44 8d 41 ff          	lea    r8d,[rcx-0x1]
   140003044:	41 83 f8 0e          	cmp    r8d,0xe
   140003048:	0f 8e c7 05 00 00    	jle    140003615 <__pformat_xint.isra.0+0x875>
   14000304e:	41 89 c9             	mov    r9d,ecx
   140003051:	48 89 f2             	mov    rdx,rsi
   140003054:	66 0f 6f c8          	movdqa xmm1,xmm0
   140003058:	41 c1 e9 04          	shr    r9d,0x4
   14000305c:	45 89 ca             	mov    r10d,r9d
   14000305f:	49 c1 e2 04          	shl    r10,0x4
   140003063:	49 8d 04 32          	lea    rax,[r10+rsi*1]
   140003067:	41 83 e2 10          	and    r10d,0x10
   14000306b:	74 13                	je     140003080 <__pformat_xint.isra.0+0x2e0>
   14000306d:	48 8d 56 10          	lea    rdx,[rsi+0x10]
   140003071:	0f 11 06             	movups XMMWORD PTR [rsi],xmm0
   140003074:	48 39 c2             	cmp    rdx,rax
   140003077:	74 17                	je     140003090 <__pformat_xint.isra.0+0x2f0>
   140003079:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003080:	0f 11 0a             	movups XMMWORD PTR [rdx],xmm1
   140003083:	48 83 c2 20          	add    rdx,0x20
   140003087:	0f 11 4a f0          	movups XMMWORD PTR [rdx-0x10],xmm1
   14000308b:	48 39 c2             	cmp    rdx,rax
   14000308e:	75 f0                	jne    140003080 <__pformat_xint.isra.0+0x2e0>
   140003090:	41 c1 e1 04          	shl    r9d,0x4
   140003094:	41 39 c9             	cmp    r9d,ecx
   140003097:	74 37                	je     1400030d0 <__pformat_xint.isra.0+0x330>
   140003099:	44 89 c1             	mov    ecx,r8d
   14000309c:	44 29 c9             	sub    ecx,r9d
   14000309f:	48 8d 54 08 01       	lea    rdx,[rax+rcx*1+0x1]
   1400030a4:	83 e1 01             	and    ecx,0x1
   1400030a7:	75 17                	jne    1400030c0 <__pformat_xint.isra.0+0x320>
   1400030a9:	48 83 c0 01          	add    rax,0x1
   1400030ad:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   1400030b1:	48 39 c2             	cmp    rdx,rax
   1400030b4:	74 1a                	je     1400030d0 <__pformat_xint.isra.0+0x330>
   1400030b6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   1400030bd:	00 00 00 
   1400030c0:	c6 00 30             	mov    BYTE PTR [rax],0x30
   1400030c3:	48 83 c0 02          	add    rax,0x2
   1400030c7:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   1400030cb:	48 39 c2             	cmp    rdx,rax
   1400030ce:	75 f0                	jne    1400030c0 <__pformat_xint.isra.0+0x320>
   1400030d0:	45 89 c0             	mov    r8d,r8d
   1400030d3:	4a 8d 74 06 01       	lea    rsi,[rsi+r8*1+0x1]
   1400030d8:	48 39 fe             	cmp    rsi,rdi
   1400030db:	0f 84 5f 03 00 00    	je     140003440 <__pformat_xint.isra.0+0x6a0>
   1400030e1:	48 89 f0             	mov    rax,rsi
   1400030e4:	48 29 f8             	sub    rax,rdi
   1400030e7:	3b 45 fc             	cmp    eax,DWORD PTR [rbp-0x4]
   1400030ea:	0f 8c 00 02 00 00    	jl     1400032f0 <__pformat_xint.isra.0+0x550>
   1400030f0:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   1400030f7:	41 83 fb 6f          	cmp    r11d,0x6f
   1400030fb:	0f 84 56 03 00 00    	je     140003457 <__pformat_xint.isra.0+0x6b7>
   140003101:	44 8b 63 08          	mov    r12d,DWORD PTR [rbx+0x8]
   140003105:	44 89 e0             	mov    eax,r12d
   140003108:	44 89 e2             	mov    edx,r12d
   14000310b:	25 00 08 00 00       	and    eax,0x800
   140003110:	85 c0                	test   eax,eax
   140003112:	0f 84 08 03 00 00    	je     140003420 <__pformat_xint.isra.0+0x680>
   140003118:	44 88 1e             	mov    BYTE PTR [rsi],r11b
   14000311b:	48 8d 46 02          	lea    rax,[rsi+0x2]
   14000311f:	41 be ff ff ff ff    	mov    r14d,0xffffffff
   140003125:	c6 46 01 30          	mov    BYTE PTR [rsi+0x1],0x30
   140003129:	48 39 c7             	cmp    rdi,rax
   14000312c:	0f 83 a3 01 00 00    	jae    1400032d5 <__pformat_xint.isra.0+0x535>
   140003132:	45 8d 6e ff          	lea    r13d,[r14-0x1]
   140003136:	44 89 e2             	mov    edx,r12d
   140003139:	48 89 c6             	mov    rsi,rax
   14000313c:	e9 07 01 00 00       	jmp    140003248 <__pformat_xint.isra.0+0x4a8>
   140003141:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003148:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   14000314d:	0f 85 55 03 00 00    	jne    1400034a8 <__pformat_xint.isra.0+0x708>
   140003153:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   140003156:	39 f8                	cmp    eax,edi
   140003158:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   14000315b:	0f 4c c7             	cmovl  eax,edi
   14000315e:	48 83 c0 0f          	add    rax,0xf
   140003162:	48 c1 e8 04          	shr    rax,0x4
   140003166:	48 c1 e0 04          	shl    rax,0x4
   14000316a:	e8 d1 f1 ff ff       	call   140002340 <___chkstk_ms>
   14000316f:	b9 04 00 00 00       	mov    ecx,0x4
   140003174:	48 29 c4             	sub    rsp,rax
   140003177:	48 8d 7c 24 20       	lea    rdi,[rsp+0x20]
   14000317c:	41 83 fb 6f          	cmp    r11d,0x6f
   140003180:	0f 84 ff fc ff ff    	je     140002e85 <__pformat_xint.isra.0+0xe5>
   140003186:	41 83 fb 42          	cmp    r11d,0x42
   14000318a:	0f 84 86 fe ff ff    	je     140003016 <__pformat_xint.isra.0+0x276>
   140003190:	41 b8 0f 00 00 00    	mov    r8d,0xf
   140003196:	4d 85 c9             	test   r9,r9
   140003199:	0f 85 f5 fc ff ff    	jne    140002e94 <__pformat_xint.isra.0+0xf4>
   14000319f:	e9 81 fe ff ff       	jmp    140003025 <__pformat_xint.isra.0+0x285>
   1400031a4:	85 c0                	test   eax,eax
   1400031a6:	0f 85 d8 02 00 00    	jne    140003484 <__pformat_xint.isra.0+0x6e4>
   1400031ac:	48 89 f0             	mov    rax,rsi
   1400031af:	48 29 f8             	sub    rax,rdi
   1400031b2:	3b 45 fc             	cmp    eax,DWORD PTR [rbp-0x4]
   1400031b5:	0f 8d 95 02 00 00    	jge    140003450 <__pformat_xint.isra.0+0x6b0>
   1400031bb:	44 8b 75 fc          	mov    r14d,DWORD PTR [rbp-0x4]
   1400031bf:	44 89 e2             	mov    edx,r12d
   1400031c2:	41 29 c6             	sub    r14d,eax
   1400031c5:	44 89 73 0c          	mov    DWORD PTR [rbx+0xc],r14d
   1400031c9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400031d0:	45 85 ed             	test   r13d,r13d
   1400031d3:	79 13                	jns    1400031e8 <__pformat_xint.isra.0+0x448>
   1400031d5:	44 89 e0             	mov    eax,r12d
   1400031d8:	25 00 06 00 00       	and    eax,0x600
   1400031dd:	3d 00 02 00 00       	cmp    eax,0x200
   1400031e2:	0f 84 11 03 00 00    	je     1400034f9 <__pformat_xint.isra.0+0x759>
   1400031e8:	f6 c6 04             	test   dh,0x4
   1400031eb:	0f 85 76 fd ff ff    	jne    140002f67 <__pformat_xint.isra.0+0x1c7>
   1400031f1:	41 83 ee 01          	sub    r14d,0x1
   1400031f5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400031fc:	00 00 00 00 
   140003200:	48 89 da             	mov    rdx,rbx
   140003203:	b9 20 00 00 00       	mov    ecx,0x20
   140003208:	e8 f3 f2 ff ff       	call   140002500 <__pformat_putc>
   14000320d:	41 83 ee 01          	sub    r14d,0x1
   140003211:	73 ed                	jae    140003200 <__pformat_xint.isra.0+0x460>
   140003213:	48 39 f7             	cmp    rdi,rsi
   140003216:	0f 83 b9 00 00 00    	jae    1400032d5 <__pformat_xint.isra.0+0x535>
   14000321c:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   14000321f:	41 bd fe ff ff ff    	mov    r13d,0xfffffffe
   140003225:	eb 21                	jmp    140003248 <__pformat_xint.isra.0+0x4a8>
   140003227:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000322e:	00 00 
   140003230:	48 63 53 24          	movsxd rdx,DWORD PTR [rbx+0x24]
   140003234:	88 0c 10             	mov    BYTE PTR [rax+rdx*1],cl
   140003237:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   14000323a:	83 c0 01             	add    eax,0x1
   14000323d:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140003240:	48 39 f7             	cmp    rdi,rsi
   140003243:	73 35                	jae    14000327a <__pformat_xint.isra.0+0x4da>
   140003245:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140003248:	48 83 ee 01          	sub    rsi,0x1
   14000324c:	f6 c6 40             	test   dh,0x40
   14000324f:	75 08                	jne    140003259 <__pformat_xint.isra.0+0x4b9>
   140003251:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140003254:	39 43 28             	cmp    DWORD PTR [rbx+0x28],eax
   140003257:	7e e1                	jle    14000323a <__pformat_xint.isra.0+0x49a>
   140003259:	0f be 0e             	movsx  ecx,BYTE PTR [rsi]
   14000325c:	48 8b 03             	mov    rax,QWORD PTR [rbx]
   14000325f:	80 e6 20             	and    dh,0x20
   140003262:	74 cc                	je     140003230 <__pformat_xint.isra.0+0x490>
   140003264:	48 89 c2             	mov    rdx,rax
   140003267:	e8 3c 4e 00 00       	call   1400080a8 <fputc>
   14000326c:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   14000326f:	83 c0 01             	add    eax,0x1
   140003272:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140003275:	48 39 f7             	cmp    rdi,rsi
   140003278:	72 cb                	jb     140003245 <__pformat_xint.isra.0+0x4a5>
   14000327a:	45 85 f6             	test   r14d,r14d
   14000327d:	7e 56                	jle    1400032d5 <__pformat_xint.isra.0+0x535>
   14000327f:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140003282:	eb 21                	jmp    1400032a5 <__pformat_xint.isra.0+0x505>
   140003284:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003288:	48 63 53 24          	movsxd rdx,DWORD PTR [rbx+0x24]
   14000328c:	c6 04 10 20          	mov    BYTE PTR [rax+rdx*1],0x20
   140003290:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   140003293:	83 c0 01             	add    eax,0x1
   140003296:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   140003299:	45 85 ed             	test   r13d,r13d
   14000329c:	74 37                	je     1400032d5 <__pformat_xint.isra.0+0x535>
   14000329e:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   1400032a1:	41 83 ed 01          	sub    r13d,0x1
   1400032a5:	f6 c6 40             	test   dh,0x40
   1400032a8:	75 08                	jne    1400032b2 <__pformat_xint.isra.0+0x512>
   1400032aa:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   1400032ad:	39 43 28             	cmp    DWORD PTR [rbx+0x28],eax
   1400032b0:	7e e1                	jle    140003293 <__pformat_xint.isra.0+0x4f3>
   1400032b2:	48 8b 03             	mov    rax,QWORD PTR [rbx]
   1400032b5:	80 e6 20             	and    dh,0x20
   1400032b8:	74 ce                	je     140003288 <__pformat_xint.isra.0+0x4e8>
   1400032ba:	48 89 c2             	mov    rdx,rax
   1400032bd:	b9 20 00 00 00       	mov    ecx,0x20
   1400032c2:	e8 e1 4d 00 00       	call   1400080a8 <fputc>
   1400032c7:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   1400032ca:	83 c0 01             	add    eax,0x1
   1400032cd:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   1400032d0:	45 85 ed             	test   r13d,r13d
   1400032d3:	75 c9                	jne    14000329e <__pformat_xint.isra.0+0x4fe>
   1400032d5:	48 8d 65 08          	lea    rsp,[rbp+0x8]
   1400032d9:	5b                   	pop    rbx
   1400032da:	5e                   	pop    rsi
   1400032db:	5f                   	pop    rdi
   1400032dc:	41 5c                	pop    r12
   1400032de:	41 5d                	pop    r13
   1400032e0:	41 5e                	pop    r14
   1400032e2:	41 5f                	pop    r15
   1400032e4:	5d                   	pop    rbp
   1400032e5:	c3                   	ret
   1400032e6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   1400032ed:	00 00 00 
   1400032f0:	44 8b 63 08          	mov    r12d,DWORD PTR [rbx+0x8]
   1400032f4:	44 8b 75 fc          	mov    r14d,DWORD PTR [rbp-0x4]
   1400032f8:	41 29 c6             	sub    r14d,eax
   1400032fb:	44 89 e0             	mov    eax,r12d
   1400032fe:	44 89 e2             	mov    edx,r12d
   140003301:	44 89 73 0c          	mov    DWORD PTR [rbx+0xc],r14d
   140003305:	25 00 08 00 00       	and    eax,0x800
   14000330a:	41 83 fb 6f          	cmp    r11d,0x6f
   14000330e:	0f 84 bc fe ff ff    	je     1400031d0 <__pformat_xint.isra.0+0x430>
   140003314:	85 c0                	test   eax,eax
   140003316:	0f 84 b4 fe ff ff    	je     1400031d0 <__pformat_xint.isra.0+0x430>
   14000331c:	41 83 ee 02          	sub    r14d,0x2
   140003320:	45 85 f6             	test   r14d,r14d
   140003323:	0f 8f b4 01 00 00    	jg     1400034dd <__pformat_xint.isra.0+0x73d>
   140003329:	44 88 1e             	mov    BYTE PTR [rsi],r11b
   14000332c:	48 8d 46 02          	lea    rax,[rsi+0x2]
   140003330:	c6 46 01 30          	mov    BYTE PTR [rsi+0x1],0x30
   140003334:	e9 f0 fd ff ff       	jmp    140003129 <__pformat_xint.isra.0+0x389>
   140003339:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003340:	44 89 e0             	mov    eax,r12d
   140003343:	25 00 08 00 00       	and    eax,0x800
   140003348:	41 83 fb 6f          	cmp    r11d,0x6f
   14000334c:	0f 84 52 fe ff ff    	je     1400031a4 <__pformat_xint.isra.0+0x404>
   140003352:	48 89 f1             	mov    rcx,rsi
   140003355:	48 29 f9             	sub    rcx,rdi
   140003358:	3b 4d fc             	cmp    ecx,DWORD PTR [rbp-0x4]
   14000335b:	0f 8d 17 01 00 00    	jge    140003478 <__pformat_xint.isra.0+0x6d8>
   140003361:	44 8b 75 fc          	mov    r14d,DWORD PTR [rbp-0x4]
   140003365:	41 29 ce             	sub    r14d,ecx
   140003368:	44 89 73 0c          	mov    DWORD PTR [rbx+0xc],r14d
   14000336c:	eb a6                	jmp    140003314 <__pformat_xint.isra.0+0x574>
   14000336e:	66 90                	xchg   ax,ax
   140003370:	45 8b 68 10          	mov    r13d,DWORD PTR [r8+0x10]
   140003374:	31 c0                	xor    eax,eax
   140003376:	45 8b 60 08          	mov    r12d,DWORD PTR [r8+0x8]
   14000337a:	45 85 ed             	test   r13d,r13d
   14000337d:	44 89 e2             	mov    edx,r12d
   140003380:	41 0f 49 c5          	cmovns eax,r13d
   140003384:	83 c0 42             	add    eax,0x42
   140003387:	41 f7 c4 00 10 00 00 	test   r12d,0x1000
   14000338e:	74 0b                	je     14000339b <__pformat_xint.isra.0+0x5fb>
   140003390:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   140003395:	0f 85 34 fc ff ff    	jne    140002fcf <__pformat_xint.isra.0+0x22f>
   14000339b:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   14000339e:	39 c7                	cmp    edi,eax
   1400033a0:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   1400033a3:	0f 4d c7             	cmovge eax,edi
   1400033a6:	48 83 c0 0f          	add    rax,0xf
   1400033aa:	48 c1 e8 04          	shr    rax,0x4
   1400033ae:	48 c1 e0 04          	shl    rax,0x4
   1400033b2:	e8 89 ef ff ff       	call   140002340 <___chkstk_ms>
   1400033b7:	b9 01 00 00 00       	mov    ecx,0x1
   1400033bc:	41 b8 01 00 00 00    	mov    r8d,0x1
   1400033c2:	48 29 c4             	sub    rsp,rax
   1400033c5:	48 8d 7c 24 20       	lea    rdi,[rsp+0x20]
   1400033ca:	4d 85 c9             	test   r9,r9
   1400033cd:	0f 85 c1 fa ff ff    	jne    140002e94 <__pformat_xint.isra.0+0xf4>
   1400033d3:	e9 4d fc ff ff       	jmp    140003025 <__pformat_xint.isra.0+0x285>
   1400033d8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400033df:	00 
   1400033e0:	44 89 e2             	mov    edx,r12d
   1400033e3:	44 89 e9             	mov    ecx,r13d
   1400033e6:	80 e6 f7             	and    dh,0xf7
   1400033e9:	89 53 08             	mov    DWORD PTR [rbx+0x8],edx
   1400033ec:	45 85 ed             	test   r13d,r13d
   1400033ef:	0f 8f 4b fc ff ff    	jg     140003040 <__pformat_xint.isra.0+0x2a0>
   1400033f5:	41 83 fb 6f          	cmp    r11d,0x6f
   1400033f9:	0f 84 95 00 00 00    	je     140003494 <__pformat_xint.isra.0+0x6f4>
   1400033ff:	45 85 ed             	test   r13d,r13d
   140003402:	75 3c                	jne    140003440 <__pformat_xint.isra.0+0x6a0>
   140003404:	44 3b 6d fc          	cmp    r13d,DWORD PTR [rbp-0x4]
   140003408:	0f 8c 12 02 00 00    	jl     140003620 <__pformat_xint.isra.0+0x880>
   14000340e:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   140003415:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000341c:	00 00 00 00 
   140003420:	41 bd fe ff ff ff    	mov    r13d,0xfffffffe
   140003426:	41 be ff ff ff ff    	mov    r14d,0xffffffff
   14000342c:	48 39 f7             	cmp    rdi,rsi
   14000342f:	0f 82 13 fe ff ff    	jb     140003248 <__pformat_xint.isra.0+0x4a8>
   140003435:	e9 9b fe ff ff       	jmp    1400032d5 <__pformat_xint.isra.0+0x535>
   14000343a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003440:	49 89 fe             	mov    r14,rdi
   140003443:	41 c6 06 30          	mov    BYTE PTR [r14],0x30
   140003447:	49 8d 76 01          	lea    rsi,[r14+0x1]
   14000344b:	e9 91 fc ff ff       	jmp    1400030e1 <__pformat_xint.isra.0+0x341>
   140003450:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   140003457:	48 39 f7             	cmp    rdi,rsi
   14000345a:	0f 83 75 fe ff ff    	jae    1400032d5 <__pformat_xint.isra.0+0x535>
   140003460:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140003463:	41 bd fe ff ff ff    	mov    r13d,0xfffffffe
   140003469:	41 be ff ff ff ff    	mov    r14d,0xffffffff
   14000346f:	e9 d4 fd ff ff       	jmp    140003248 <__pformat_xint.isra.0+0x4a8>
   140003474:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003478:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   14000347f:	e9 8c fc ff ff       	jmp    140003110 <__pformat_xint.isra.0+0x370>
   140003484:	c6 06 30             	mov    BYTE PTR [rsi],0x30
   140003487:	49 8d 76 02          	lea    rsi,[r14+0x2]
   14000348b:	48 39 fe             	cmp    rsi,rdi
   14000348e:	0f 85 4d fc ff ff    	jne    1400030e1 <__pformat_xint.isra.0+0x341>
   140003494:	45 85 ed             	test   r13d,r13d
   140003497:	0f 84 44 fc ff ff    	je     1400030e1 <__pformat_xint.isra.0+0x341>
   14000349d:	49 89 f6             	mov    r14,rsi
   1400034a0:	eb a1                	jmp    140003443 <__pformat_xint.isra.0+0x6a3>
   1400034a2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400034a8:	b9 04 00 00 00       	mov    ecx,0x4
   1400034ad:	e9 22 fb ff ff       	jmp    140002fd4 <__pformat_xint.isra.0+0x234>
   1400034b2:	b9 03 00 00 00       	mov    ecx,0x3
   1400034b7:	e9 18 fb ff ff       	jmp    140002fd4 <__pformat_xint.isra.0+0x234>
   1400034bc:	85 c0                	test   eax,eax
   1400034be:	0f 85 01 01 00 00    	jne    1400035c5 <__pformat_xint.isra.0+0x825>
   1400034c4:	44 39 45 fc          	cmp    DWORD PTR [rbp-0x4],r8d
   1400034c8:	7e 86                	jle    140003450 <__pformat_xint.isra.0+0x6b0>
   1400034ca:	44 8b 75 fc          	mov    r14d,DWORD PTR [rbp-0x4]
   1400034ce:	44 89 e2             	mov    edx,r12d
   1400034d1:	45 29 c6             	sub    r14d,r8d
   1400034d4:	44 89 73 0c          	mov    DWORD PTR [rbx+0xc],r14d
   1400034d8:	e9 f3 fc ff ff       	jmp    1400031d0 <__pformat_xint.isra.0+0x430>
   1400034dd:	45 85 ed             	test   r13d,r13d
   1400034e0:	0f 89 66 fa ff ff    	jns    140002f4c <__pformat_xint.isra.0+0x1ac>
   1400034e6:	44 89 e0             	mov    eax,r12d
   1400034e9:	25 00 06 00 00       	and    eax,0x600
   1400034ee:	3d 00 02 00 00       	cmp    eax,0x200
   1400034f3:	0f 85 53 fa ff ff    	jne    140002f4c <__pformat_xint.isra.0+0x1ac>
   1400034f9:	41 8d 4e ff          	lea    ecx,[r14-0x1]
   1400034fd:	83 f9 0e             	cmp    ecx,0xe
   140003500:	0f 8e 27 01 00 00    	jle    14000362d <__pformat_xint.isra.0+0x88d>
   140003506:	45 89 f0             	mov    r8d,r14d
   140003509:	48 89 f2             	mov    rdx,rsi
   14000350c:	41 c1 e8 04          	shr    r8d,0x4
   140003510:	45 89 c1             	mov    r9d,r8d
   140003513:	49 c1 e1 04          	shl    r9,0x4
   140003517:	4a 8d 04 0e          	lea    rax,[rsi+r9*1]
   14000351b:	41 83 e1 10          	and    r9d,0x10
   14000351f:	74 0f                	je     140003530 <__pformat_xint.isra.0+0x790>
   140003521:	48 8d 56 10          	lea    rdx,[rsi+0x10]
   140003525:	0f 11 06             	movups XMMWORD PTR [rsi],xmm0
   140003528:	48 39 c2             	cmp    rdx,rax
   14000352b:	74 13                	je     140003540 <__pformat_xint.isra.0+0x7a0>
   14000352d:	0f 1f 00             	nop    DWORD PTR [rax]
   140003530:	0f 11 02             	movups XMMWORD PTR [rdx],xmm0
   140003533:	48 83 c2 20          	add    rdx,0x20
   140003537:	0f 11 42 f0          	movups XMMWORD PTR [rdx-0x10],xmm0
   14000353b:	48 39 c2             	cmp    rdx,rax
   14000353e:	75 f0                	jne    140003530 <__pformat_xint.isra.0+0x790>
   140003540:	41 c1 e0 04          	shl    r8d,0x4
   140003544:	45 39 f0             	cmp    r8d,r14d
   140003547:	74 37                	je     140003580 <__pformat_xint.isra.0+0x7e0>
   140003549:	89 ca                	mov    edx,ecx
   14000354b:	44 29 c2             	sub    edx,r8d
   14000354e:	4c 8d 44 10 01       	lea    r8,[rax+rdx*1+0x1]
   140003553:	83 e2 01             	and    edx,0x1
   140003556:	75 18                	jne    140003570 <__pformat_xint.isra.0+0x7d0>
   140003558:	48 83 c0 01          	add    rax,0x1
   14000355c:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   140003560:	49 39 c0             	cmp    r8,rax
   140003563:	74 1b                	je     140003580 <__pformat_xint.isra.0+0x7e0>
   140003565:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000356c:	00 00 00 00 
   140003570:	c6 00 30             	mov    BYTE PTR [rax],0x30
   140003573:	48 83 c0 02          	add    rax,0x2
   140003577:	c6 40 ff 30          	mov    BYTE PTR [rax-0x1],0x30
   14000357b:	49 39 c0             	cmp    r8,rax
   14000357e:	75 f0                	jne    140003570 <__pformat_xint.isra.0+0x7d0>
   140003580:	89 c9                	mov    ecx,ecx
   140003582:	41 be ff ff ff ff    	mov    r14d,0xffffffff
   140003588:	48 8d 44 0e 01       	lea    rax,[rsi+rcx*1+0x1]
   14000358d:	41 83 fb 6f          	cmp    r11d,0x6f
   140003591:	0f 84 92 fb ff ff    	je     140003129 <__pformat_xint.isra.0+0x389>
   140003597:	41 f7 c4 00 08 00 00 	test   r12d,0x800
   14000359e:	0f 84 85 fb ff ff    	je     140003129 <__pformat_xint.isra.0+0x389>
   1400035a4:	44 88 18             	mov    BYTE PTR [rax],r11b
   1400035a7:	c6 40 01 30          	mov    BYTE PTR [rax+0x1],0x30
   1400035ab:	48 8d 44 0e 03       	lea    rax,[rsi+rcx*1+0x3]
   1400035b0:	e9 74 fb ff ff       	jmp    140003129 <__pformat_xint.isra.0+0x389>
   1400035b5:	8b 7b 0c             	mov    edi,DWORD PTR [rbx+0xc]
   1400035b8:	39 f8                	cmp    eax,edi
   1400035ba:	89 7d fc             	mov    DWORD PTR [rbp-0x4],edi
   1400035bd:	0f 4c c7             	cmovl  eax,edi
   1400035c0:	e9 e1 fd ff ff       	jmp    1400033a6 <__pformat_xint.isra.0+0x606>
   1400035c5:	49 83 c6 02          	add    r14,0x2
   1400035c9:	c6 06 30             	mov    BYTE PTR [rsi],0x30
   1400035cc:	4c 89 f6             	mov    rsi,r14
   1400035cf:	4c 39 f7             	cmp    rdi,r14
   1400035d2:	0f 84 6b fe ff ff    	je     140003443 <__pformat_xint.isra.0+0x6a3>
   1400035d8:	e9 04 fb ff ff       	jmp    1400030e1 <__pformat_xint.isra.0+0x341>
   1400035dd:	0f 85 5d fe ff ff    	jne    140003440 <__pformat_xint.isra.0+0x6a0>
   1400035e3:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   1400035e6:	85 c0                	test   eax,eax
   1400035e8:	7f 36                	jg     140003620 <__pformat_xint.isra.0+0x880>
   1400035ea:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   1400035f1:	e9 df fc ff ff       	jmp    1400032d5 <__pformat_xint.isra.0+0x535>
   1400035f6:	41 81 e4 ff f7 ff ff 	and    r12d,0xfffff7ff
   1400035fd:	48 89 fe             	mov    rsi,rdi
   140003600:	44 89 e9             	mov    ecx,r13d
   140003603:	44 89 63 08          	mov    DWORD PTR [rbx+0x8],r12d
   140003607:	45 85 ed             	test   r13d,r13d
   14000360a:	0f 8f 30 fa ff ff    	jg     140003040 <__pformat_xint.isra.0+0x2a0>
   140003610:	e9 7f fe ff ff       	jmp    140003494 <__pformat_xint.isra.0+0x6f4>
   140003615:	44 89 c1             	mov    ecx,r8d
   140003618:	48 89 f0             	mov    rax,rsi
   14000361b:	e9 7f fa ff ff       	jmp    14000309f <__pformat_xint.isra.0+0x2ff>
   140003620:	44 8b 75 fc          	mov    r14d,DWORD PTR [rbp-0x4]
   140003624:	44 89 73 0c          	mov    DWORD PTR [rbx+0xc],r14d
   140003628:	e9 bb fb ff ff       	jmp    1400031e8 <__pformat_xint.isra.0+0x448>
   14000362d:	89 ca                	mov    edx,ecx
   14000362f:	48 89 f0             	mov    rax,rsi
   140003632:	e9 17 ff ff ff       	jmp    14000354e <__pformat_xint.isra.0+0x7ae>
   140003637:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000363e:	00 00 

0000000140003640 <__pformat_emit_radix_point>:
   140003640:	55                   	push   rbp
   140003641:	41 56                	push   r14
   140003643:	57                   	push   rdi
   140003644:	56                   	push   rsi
   140003645:	53                   	push   rbx
   140003646:	48 83 ec 30          	sub    rsp,0x30
   14000364a:	48 8d 6c 24 30       	lea    rbp,[rsp+0x30]
   14000364f:	48 89 cb             	mov    rbx,rcx
   140003652:	83 79 14 fd          	cmp    DWORD PTR [rcx+0x14],0xfffffffd
   140003656:	0f 84 d4 00 00 00    	je     140003730 <__pformat_emit_radix_point+0xf0>
   14000365c:	0f b7 51 18          	movzx  edx,WORD PTR [rcx+0x18]
   140003660:	66 85 d2             	test   dx,dx
   140003663:	0f 84 a7 00 00 00    	je     140003710 <__pformat_emit_radix_point+0xd0>
   140003669:	48 63 43 14          	movsxd rax,DWORD PTR [rbx+0x14]
   14000366d:	49 89 e6             	mov    r14,rsp
   140003670:	48 83 c0 0f          	add    rax,0xf
   140003674:	48 83 e0 f0          	and    rax,0xfffffffffffffff0
   140003678:	e8 c3 ec ff ff       	call   140002340 <___chkstk_ms>
   14000367d:	48 29 c4             	sub    rsp,rax
   140003680:	4c 8d 45 f8          	lea    r8,[rbp-0x8]
   140003684:	48 c7 45 f8 00 00 00 	mov    QWORD PTR [rbp-0x8],0x0
   14000368b:	00 
   14000368c:	48 8d 74 24 20       	lea    rsi,[rsp+0x20]
   140003691:	48 89 f1             	mov    rcx,rsi
   140003694:	e8 3f 4b 00 00       	call   1400081d8 <wcrtomb>
   140003699:	85 c0                	test   eax,eax
   14000369b:	0f 8e cf 00 00 00    	jle    140003770 <__pformat_emit_radix_point+0x130>
   1400036a1:	83 e8 01             	sub    eax,0x1
   1400036a4:	48 8d 7c 06 01       	lea    rdi,[rsi+rax*1+0x1]
   1400036a9:	eb 1a                	jmp    1400036c5 <__pformat_emit_radix_point+0x85>
   1400036ab:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400036b0:	48 63 53 24          	movsxd rdx,DWORD PTR [rbx+0x24]
   1400036b4:	88 0c 10             	mov    BYTE PTR [rax+rdx*1],cl
   1400036b7:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   1400036ba:	83 c0 01             	add    eax,0x1
   1400036bd:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   1400036c0:	48 39 f7             	cmp    rdi,rsi
   1400036c3:	74 36                	je     1400036fb <__pformat_emit_radix_point+0xbb>
   1400036c5:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   1400036c8:	48 83 c6 01          	add    rsi,0x1
   1400036cc:	f6 c6 40             	test   dh,0x40
   1400036cf:	75 08                	jne    1400036d9 <__pformat_emit_radix_point+0x99>
   1400036d1:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   1400036d4:	39 43 28             	cmp    DWORD PTR [rbx+0x28],eax
   1400036d7:	7e e1                	jle    1400036ba <__pformat_emit_radix_point+0x7a>
   1400036d9:	0f be 4e ff          	movsx  ecx,BYTE PTR [rsi-0x1]
   1400036dd:	48 8b 03             	mov    rax,QWORD PTR [rbx]
   1400036e0:	80 e6 20             	and    dh,0x20
   1400036e3:	74 cb                	je     1400036b0 <__pformat_emit_radix_point+0x70>
   1400036e5:	48 89 c2             	mov    rdx,rax
   1400036e8:	e8 bb 49 00 00       	call   1400080a8 <fputc>
   1400036ed:	8b 43 24             	mov    eax,DWORD PTR [rbx+0x24]
   1400036f0:	83 c0 01             	add    eax,0x1
   1400036f3:	89 43 24             	mov    DWORD PTR [rbx+0x24],eax
   1400036f6:	48 39 f7             	cmp    rdi,rsi
   1400036f9:	75 ca                	jne    1400036c5 <__pformat_emit_radix_point+0x85>
   1400036fb:	4c 89 f4             	mov    rsp,r14
   1400036fe:	48 89 ec             	mov    rsp,rbp
   140003701:	5b                   	pop    rbx
   140003702:	5e                   	pop    rsi
   140003703:	5f                   	pop    rdi
   140003704:	41 5e                	pop    r14
   140003706:	5d                   	pop    rbp
   140003707:	c3                   	ret
   140003708:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000370f:	00 
   140003710:	48 89 da             	mov    rdx,rbx
   140003713:	b9 2e 00 00 00       	mov    ecx,0x2e
   140003718:	e8 e3 ed ff ff       	call   140002500 <__pformat_putc>
   14000371d:	90                   	nop
   14000371e:	48 89 ec             	mov    rsp,rbp
   140003721:	5b                   	pop    rbx
   140003722:	5e                   	pop    rsi
   140003723:	5f                   	pop    rdi
   140003724:	41 5e                	pop    r14
   140003726:	5d                   	pop    rbp
   140003727:	c3                   	ret
   140003728:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000372f:	00 
   140003730:	48 c7 45 f8 00 00 00 	mov    QWORD PTR [rbp-0x8],0x0
   140003737:	00 
   140003738:	e8 3b 4a 00 00       	call   140008178 <localeconv>
   14000373d:	48 8d 4d f6          	lea    rcx,[rbp-0xa]
   140003741:	4c 8d 4d f8          	lea    r9,[rbp-0x8]
   140003745:	41 b8 10 00 00 00    	mov    r8d,0x10
   14000374b:	48 8b 10             	mov    rdx,QWORD PTR [rax]
   14000374e:	e8 7d 4a 00 00       	call   1400081d0 <mbrtowc>
   140003753:	85 c0                	test   eax,eax
   140003755:	7e 31                	jle    140003788 <__pformat_emit_radix_point+0x148>
   140003757:	0f b7 55 f6          	movzx  edx,WORD PTR [rbp-0xa]
   14000375b:	66 89 53 18          	mov    WORD PTR [rbx+0x18],dx
   14000375f:	89 43 14             	mov    DWORD PTR [rbx+0x14],eax
   140003762:	e9 f9 fe ff ff       	jmp    140003660 <__pformat_emit_radix_point+0x20>
   140003767:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000376e:	00 00 
   140003770:	48 89 da             	mov    rdx,rbx
   140003773:	b9 2e 00 00 00       	mov    ecx,0x2e
   140003778:	e8 83 ed ff ff       	call   140002500 <__pformat_putc>
   14000377d:	4c 89 f4             	mov    rsp,r14
   140003780:	e9 79 ff ff ff       	jmp    1400036fe <__pformat_emit_radix_point+0xbe>
   140003785:	0f 1f 00             	nop    DWORD PTR [rax]
   140003788:	0f b7 53 18          	movzx  edx,WORD PTR [rbx+0x18]
   14000378c:	eb d1                	jmp    14000375f <__pformat_emit_radix_point+0x11f>
   14000378e:	66 90                	xchg   ax,ax

0000000140003790 <__pformat_emit_float>:
   140003790:	55                   	push   rbp
   140003791:	57                   	push   rdi
   140003792:	56                   	push   rsi
   140003793:	53                   	push   rbx
   140003794:	48 83 ec 28          	sub    rsp,0x28
   140003798:	41 8b 41 0c          	mov    eax,DWORD PTR [r9+0xc]
   14000379c:	89 cd                	mov    ebp,ecx
   14000379e:	48 89 d6             	mov    rsi,rdx
   1400037a1:	44 89 c7             	mov    edi,r8d
   1400037a4:	4c 89 cb             	mov    rbx,r9
   1400037a7:	45 85 c0             	test   r8d,r8d
   1400037aa:	0f 8e f0 01 00 00    	jle    1400039a0 <__pformat_emit_float+0x210>
   1400037b0:	41 39 c0             	cmp    r8d,eax
   1400037b3:	0f 8f 37 01 00 00    	jg     1400038f0 <__pformat_emit_float+0x160>
   1400037b9:	41 8b 51 10          	mov    edx,DWORD PTR [r9+0x10]
   1400037bd:	44 29 c0             	sub    eax,r8d
   1400037c0:	39 c2                	cmp    edx,eax
   1400037c2:	0f 8c 28 03 00 00    	jl     140003af0 <__pformat_emit_float+0x360>
   1400037c8:	41 c7 41 0c ff ff ff 	mov    DWORD PTR [r9+0xc],0xffffffff
   1400037cf:	ff 
   1400037d0:	41 8b 51 08          	mov    edx,DWORD PTR [r9+0x8]
   1400037d4:	b8 ff ff ff ff       	mov    eax,0xffffffff
   1400037d9:	80 e6 10             	and    dh,0x10
   1400037dc:	0f 84 ee 01 00 00    	je     1400039d0 <__pformat_emit_float+0x240>
   1400037e2:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   1400037e7:	0f 84 e3 01 00 00    	je     1400039d0 <__pformat_emit_float+0x240>
   1400037ed:	8d 57 02             	lea    edx,[rdi+0x2]
   1400037f0:	41 b8 ab aa aa aa    	mov    r8d,0xaaaaaaab
   1400037f6:	89 c1                	mov    ecx,eax
   1400037f8:	49 0f af d0          	imul   rdx,r8
   1400037fc:	48 c1 ea 21          	shr    rdx,0x21
   140003800:	83 fa 01             	cmp    edx,0x1
   140003803:	0f 84 c7 01 00 00    	je     1400039d0 <__pformat_emit_float+0x240>
   140003809:	83 ea 01             	sub    edx,0x1
   14000380c:	89 c8                	mov    eax,ecx
   14000380e:	29 ca                	sub    edx,ecx
   140003810:	eb 1e                	jmp    140003830 <__pformat_emit_float+0xa0>
   140003812:	0f 1f 00             	nop    DWORD PTR [rax]
   140003815:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000381c:	00 00 00 00 
   140003820:	83 e8 01             	sub    eax,0x1
   140003823:	89 d1                	mov    ecx,edx
   140003825:	01 c1                	add    ecx,eax
   140003827:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   14000382a:	0f 84 a0 01 00 00    	je     1400039d0 <__pformat_emit_float+0x240>
   140003830:	85 c0                	test   eax,eax
   140003832:	7f ec                	jg     140003820 <__pformat_emit_float+0x90>
   140003834:	90                   	nop
   140003835:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000383c:	00 00 00 00 
   140003840:	85 ed                	test   ebp,ebp
   140003842:	0f 85 e8 01 00 00    	jne    140003a30 <__pformat_emit_float+0x2a0>
   140003848:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   14000384b:	f6 c6 01             	test   dh,0x1
   14000384e:	0f 85 5c 02 00 00    	jne    140003ab0 <__pformat_emit_float+0x320>
   140003854:	83 e2 40             	and    edx,0x40
   140003857:	74 17                	je     140003870 <__pformat_emit_float+0xe0>
   140003859:	48 89 da             	mov    rdx,rbx
   14000385c:	b9 20 00 00 00       	mov    ecx,0x20
   140003861:	e8 9a ec ff ff       	call   140002500 <__pformat_putc>
   140003866:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000386d:	00 00 00 
   140003870:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003873:	85 c0                	test   eax,eax
   140003875:	7e 15                	jle    14000388c <__pformat_emit_float+0xfc>
   140003877:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   14000387a:	81 e2 00 06 00 00    	and    edx,0x600
   140003880:	81 fa 00 02 00 00    	cmp    edx,0x200
   140003886:	0f 84 3c 02 00 00    	je     140003ac8 <__pformat_emit_float+0x338>
   14000388c:	85 ff                	test   edi,edi
   14000388e:	0f 8e b4 01 00 00    	jle    140003a48 <__pformat_emit_float+0x2b8>
   140003894:	90                   	nop
   140003895:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000389c:	00 00 00 00 
   1400038a0:	0f be 06             	movsx  eax,BYTE PTR [rsi]
   1400038a3:	b9 30 00 00 00       	mov    ecx,0x30
   1400038a8:	48 8d 56 01          	lea    rdx,[rsi+0x1]
   1400038ac:	84 c0                	test   al,al
   1400038ae:	0f 45 c8             	cmovne ecx,eax
   1400038b1:	48 0f 45 f2          	cmovne rsi,rdx
   1400038b5:	48 89 da             	mov    rdx,rbx
   1400038b8:	e8 43 ec ff ff       	call   140002500 <__pformat_putc>
   1400038bd:	83 ef 01             	sub    edi,0x1
   1400038c0:	74 76                	je     140003938 <__pformat_emit_float+0x1a8>
   1400038c2:	f6 43 09 10          	test   BYTE PTR [rbx+0x9],0x10
   1400038c6:	74 d8                	je     1400038a0 <__pformat_emit_float+0x110>
   1400038c8:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   1400038cd:	74 d1                	je     1400038a0 <__pformat_emit_float+0x110>
   1400038cf:	69 c7 ab aa aa aa    	imul   eax,edi,0xaaaaaaab
   1400038d5:	3d 55 55 55 55       	cmp    eax,0x55555555
   1400038da:	77 c4                	ja     1400038a0 <__pformat_emit_float+0x110>
   1400038dc:	48 8d 4b 20          	lea    rcx,[rbx+0x20]
   1400038e0:	49 89 d8             	mov    r8,rbx
   1400038e3:	ba 01 00 00 00       	mov    edx,0x1
   1400038e8:	e8 83 ec ff ff       	call   140002570 <__pformat_wputchars>
   1400038ed:	eb b1                	jmp    1400038a0 <__pformat_emit_float+0x110>
   1400038ef:	90                   	nop
   1400038f0:	41 c7 41 0c ff ff ff 	mov    DWORD PTR [r9+0xc],0xffffffff
   1400038f7:	ff 
   1400038f8:	41 f6 41 09 10       	test   BYTE PTR [r9+0x9],0x10
   1400038fd:	0f 84 3d ff ff ff    	je     140003840 <__pformat_emit_float+0xb0>
   140003903:	66 41 83 79 20 00    	cmp    WORD PTR [r9+0x20],0x0
   140003909:	0f 84 31 ff ff ff    	je     140003840 <__pformat_emit_float+0xb0>
   14000390f:	41 8d 50 02          	lea    edx,[r8+0x2]
   140003913:	b8 ab aa aa aa       	mov    eax,0xaaaaaaab
   140003918:	b9 ff ff ff ff       	mov    ecx,0xffffffff
   14000391d:	48 0f af d0          	imul   rdx,rax
   140003921:	48 c1 ea 21          	shr    rdx,0x21
   140003925:	83 fa 01             	cmp    edx,0x1
   140003928:	0f 85 db fe ff ff    	jne    140003809 <__pformat_emit_float+0x79>
   14000392e:	e9 0d ff ff ff       	jmp    140003840 <__pformat_emit_float+0xb0>
   140003933:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140003938:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   14000393b:	85 c0                	test   eax,eax
   14000393d:	7f 19                	jg     140003958 <__pformat_emit_float+0x1c8>
   14000393f:	f6 43 09 08          	test   BYTE PTR [rbx+0x9],0x8
   140003943:	75 13                	jne    140003958 <__pformat_emit_float+0x1c8>
   140003945:	83 e8 01             	sub    eax,0x1
   140003948:	89 43 10             	mov    DWORD PTR [rbx+0x10],eax
   14000394b:	48 83 c4 28          	add    rsp,0x28
   14000394f:	5b                   	pop    rbx
   140003950:	5e                   	pop    rsi
   140003951:	5f                   	pop    rdi
   140003952:	5d                   	pop    rbp
   140003953:	c3                   	ret
   140003954:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003958:	48 89 d9             	mov    rcx,rbx
   14000395b:	e8 e0 fc ff ff       	call   140003640 <__pformat_emit_radix_point>
   140003960:	eb 23                	jmp    140003985 <__pformat_emit_float+0x1f5>
   140003962:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003968:	0f be 06             	movsx  eax,BYTE PTR [rsi]
   14000396b:	b9 30 00 00 00       	mov    ecx,0x30
   140003970:	48 8d 56 01          	lea    rdx,[rsi+0x1]
   140003974:	84 c0                	test   al,al
   140003976:	0f 45 c8             	cmovne ecx,eax
   140003979:	48 0f 45 f2          	cmovne rsi,rdx
   14000397d:	48 89 da             	mov    rdx,rbx
   140003980:	e8 7b eb ff ff       	call   140002500 <__pformat_putc>
   140003985:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   140003988:	8d 50 ff             	lea    edx,[rax-0x1]
   14000398b:	89 53 10             	mov    DWORD PTR [rbx+0x10],edx
   14000398e:	85 c0                	test   eax,eax
   140003990:	7f d6                	jg     140003968 <__pformat_emit_float+0x1d8>
   140003992:	48 83 c4 28          	add    rsp,0x28
   140003996:	5b                   	pop    rbx
   140003997:	5e                   	pop    rsi
   140003998:	5f                   	pop    rdi
   140003999:	5d                   	pop    rbp
   14000399a:	c3                   	ret
   14000399b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400039a0:	85 c0                	test   eax,eax
   1400039a2:	0f 8e 68 01 00 00    	jle    140003b10 <__pformat_emit_float+0x380>
   1400039a8:	41 8b 51 10          	mov    edx,DWORD PTR [r9+0x10]
   1400039ac:	83 e8 01             	sub    eax,0x1
   1400039af:	39 d0                	cmp    eax,edx
   1400039b1:	0f 8e 67 01 00 00    	jle    140003b1e <__pformat_emit_float+0x38e>
   1400039b7:	29 d0                	sub    eax,edx
   1400039b9:	85 d2                	test   edx,edx
   1400039bb:	0f 8e 8f 01 00 00    	jle    140003b50 <__pformat_emit_float+0x3c0>
   1400039c1:	83 e8 01             	sub    eax,0x1
   1400039c4:	41 89 41 0c          	mov    DWORD PTR [r9+0xc],eax
   1400039c8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400039cf:	00 
   1400039d0:	85 c0                	test   eax,eax
   1400039d2:	0f 8e 68 fe ff ff    	jle    140003840 <__pformat_emit_float+0xb0>
   1400039d8:	85 ed                	test   ebp,ebp
   1400039da:	0f 85 50 01 00 00    	jne    140003b30 <__pformat_emit_float+0x3a0>
   1400039e0:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   1400039e3:	f7 c2 c0 01 00 00    	test   edx,0x1c0
   1400039e9:	0f 85 a9 01 00 00    	jne    140003b98 <__pformat_emit_float+0x408>
   1400039ef:	80 e6 06             	and    dh,0x6
   1400039f2:	0f 85 78 fe ff ff    	jne    140003870 <__pformat_emit_float+0xe0>
   1400039f8:	83 e8 01             	sub    eax,0x1
   1400039fb:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   1400039fe:	66 90                	xchg   ax,ax
   140003a00:	48 89 da             	mov    rdx,rbx
   140003a03:	b9 20 00 00 00       	mov    ecx,0x20
   140003a08:	e8 f3 ea ff ff       	call   140002500 <__pformat_putc>
   140003a0d:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003a10:	8d 50 ff             	lea    edx,[rax-0x1]
   140003a13:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140003a16:	85 c0                	test   eax,eax
   140003a18:	7f e6                	jg     140003a00 <__pformat_emit_float+0x270>
   140003a1a:	85 ed                	test   ebp,ebp
   140003a1c:	0f 84 26 fe ff ff    	je     140003848 <__pformat_emit_float+0xb8>
   140003a22:	0f 1f 00             	nop    DWORD PTR [rax]
   140003a25:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140003a2c:	00 00 00 00 
   140003a30:	48 89 da             	mov    rdx,rbx
   140003a33:	b9 2d 00 00 00       	mov    ecx,0x2d
   140003a38:	e8 c3 ea ff ff       	call   140002500 <__pformat_putc>
   140003a3d:	e9 2e fe ff ff       	jmp    140003870 <__pformat_emit_float+0xe0>
   140003a42:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003a48:	48 89 da             	mov    rdx,rbx
   140003a4b:	b9 30 00 00 00       	mov    ecx,0x30
   140003a50:	e8 ab ea ff ff       	call   140002500 <__pformat_putc>
   140003a55:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   140003a58:	85 c0                	test   eax,eax
   140003a5a:	0f 8f 58 01 00 00    	jg     140003bb8 <__pformat_emit_float+0x428>
   140003a60:	f6 43 09 08          	test   BYTE PTR [rbx+0x9],0x8
   140003a64:	0f 85 4e 01 00 00    	jne    140003bb8 <__pformat_emit_float+0x428>
   140003a6a:	85 ff                	test   edi,edi
   140003a6c:	0f 84 d3 fe ff ff    	je     140003945 <__pformat_emit_float+0x1b5>
   140003a72:	0f 1f 00             	nop    DWORD PTR [rax]
   140003a75:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140003a7c:	00 00 00 00 
   140003a80:	01 f8                	add    eax,edi
   140003a82:	89 43 10             	mov    DWORD PTR [rbx+0x10],eax
   140003a85:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140003a8c:	00 00 00 00 
   140003a90:	48 89 da             	mov    rdx,rbx
   140003a93:	b9 30 00 00 00       	mov    ecx,0x30
   140003a98:	e8 63 ea ff ff       	call   140002500 <__pformat_putc>
   140003a9d:	83 c7 01             	add    edi,0x1
   140003aa0:	75 ee                	jne    140003a90 <__pformat_emit_float+0x300>
   140003aa2:	e9 de fe ff ff       	jmp    140003985 <__pformat_emit_float+0x1f5>
   140003aa7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140003aae:	00 00 
   140003ab0:	48 89 da             	mov    rdx,rbx
   140003ab3:	b9 2b 00 00 00       	mov    ecx,0x2b
   140003ab8:	e8 43 ea ff ff       	call   140002500 <__pformat_putc>
   140003abd:	e9 ae fd ff ff       	jmp    140003870 <__pformat_emit_float+0xe0>
   140003ac2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003ac8:	83 e8 01             	sub    eax,0x1
   140003acb:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   140003ace:	66 90                	xchg   ax,ax
   140003ad0:	48 89 da             	mov    rdx,rbx
   140003ad3:	b9 30 00 00 00       	mov    ecx,0x30
   140003ad8:	e8 23 ea ff ff       	call   140002500 <__pformat_putc>
   140003add:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003ae0:	8d 50 ff             	lea    edx,[rax-0x1]
   140003ae3:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140003ae6:	85 c0                	test   eax,eax
   140003ae8:	7f e6                	jg     140003ad0 <__pformat_emit_float+0x340>
   140003aea:	e9 9d fd ff ff       	jmp    14000388c <__pformat_emit_float+0xfc>
   140003aef:	90                   	nop
   140003af0:	29 d0                	sub    eax,edx
   140003af2:	85 d2                	test   edx,edx
   140003af4:	7e 5a                	jle    140003b50 <__pformat_emit_float+0x3c0>
   140003af6:	83 e8 01             	sub    eax,0x1
   140003af9:	41 8b 51 08          	mov    edx,DWORD PTR [r9+0x8]
   140003afd:	41 89 41 0c          	mov    DWORD PTR [r9+0xc],eax
   140003b01:	e9 d3 fc ff ff       	jmp    1400037d9 <__pformat_emit_float+0x49>
   140003b06:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140003b0d:	00 00 00 
   140003b10:	75 0c                	jne    140003b1e <__pformat_emit_float+0x38e>
   140003b12:	41 8b 41 10          	mov    eax,DWORD PTR [r9+0x10]
   140003b16:	85 c0                	test   eax,eax
   140003b18:	0f 88 b2 00 00 00    	js     140003bd0 <__pformat_emit_float+0x440>
   140003b1e:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   140003b25:	e9 16 fd ff ff       	jmp    140003840 <__pformat_emit_float+0xb0>
   140003b2a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003b30:	89 c2                	mov    edx,eax
   140003b32:	83 ea 01             	sub    edx,0x1
   140003b35:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140003b38:	0f 84 f2 fe ff ff    	je     140003a30 <__pformat_emit_float+0x2a0>
   140003b3e:	f6 43 09 06          	test   BYTE PTR [rbx+0x9],0x6
   140003b42:	0f 85 e8 fe ff ff    	jne    140003a30 <__pformat_emit_float+0x2a0>
   140003b48:	83 e8 02             	sub    eax,0x2
   140003b4b:	e9 ab fe ff ff       	jmp    1400039fb <__pformat_emit_float+0x26b>
   140003b50:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140003b53:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   140003b56:	f6 c6 08             	test   dh,0x8
   140003b59:	75 25                	jne    140003b80 <__pformat_emit_float+0x3f0>
   140003b5b:	85 ff                	test   edi,edi
   140003b5d:	0f 8e 75 fe ff ff    	jle    1400039d8 <__pformat_emit_float+0x248>
   140003b63:	80 e6 10             	and    dh,0x10
   140003b66:	0f 84 6c fe ff ff    	je     1400039d8 <__pformat_emit_float+0x248>
   140003b6c:	66 83 7b 20 00       	cmp    WORD PTR [rbx+0x20],0x0
   140003b71:	0f 85 76 fc ff ff    	jne    1400037ed <__pformat_emit_float+0x5d>
   140003b77:	e9 5c fe ff ff       	jmp    1400039d8 <__pformat_emit_float+0x248>
   140003b7c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140003b80:	83 e8 01             	sub    eax,0x1
   140003b83:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   140003b86:	85 ff                	test   edi,edi
   140003b88:	0f 8f 4b fc ff ff    	jg     1400037d9 <__pformat_emit_float+0x49>
   140003b8e:	e9 3d fe ff ff       	jmp    1400039d0 <__pformat_emit_float+0x240>
   140003b93:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140003b98:	89 c1                	mov    ecx,eax
   140003b9a:	83 e9 01             	sub    ecx,0x1
   140003b9d:	89 4b 0c             	mov    DWORD PTR [rbx+0xc],ecx
   140003ba0:	0f 84 a5 fc ff ff    	je     14000384b <__pformat_emit_float+0xbb>
   140003ba6:	f6 c6 06             	test   dh,0x6
   140003ba9:	0f 85 9c fc ff ff    	jne    14000384b <__pformat_emit_float+0xbb>
   140003baf:	eb 97                	jmp    140003b48 <__pformat_emit_float+0x3b8>
   140003bb1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003bb8:	48 89 d9             	mov    rcx,rbx
   140003bbb:	e8 80 fa ff ff       	call   140003640 <__pformat_emit_radix_point>
   140003bc0:	85 ff                	test   edi,edi
   140003bc2:	0f 84 bd fd ff ff    	je     140003985 <__pformat_emit_float+0x1f5>
   140003bc8:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   140003bcb:	e9 b0 fe ff ff       	jmp    140003a80 <__pformat_emit_float+0x2f0>
   140003bd0:	41 f6 41 09 08       	test   BYTE PTR [r9+0x9],0x8
   140003bd5:	75 0b                	jne    140003be2 <__pformat_emit_float+0x452>
   140003bd7:	f7 d8                	neg    eax
   140003bd9:	41 89 41 0c          	mov    DWORD PTR [r9+0xc],eax
   140003bdd:	e9 f6 fd ff ff       	jmp    1400039d8 <__pformat_emit_float+0x248>
   140003be2:	f7 d0                	not    eax
   140003be4:	41 89 41 0c          	mov    DWORD PTR [r9+0xc],eax
   140003be8:	e9 e3 fd ff ff       	jmp    1400039d0 <__pformat_emit_float+0x240>
   140003bed:	0f 1f 00             	nop    DWORD PTR [rax]

0000000140003bf0 <__pformat_emit_efloat>:
   140003bf0:	57                   	push   rdi
   140003bf1:	56                   	push   rsi
   140003bf2:	53                   	push   rbx
   140003bf3:	48 83 ec 20          	sub    rsp,0x20
   140003bf7:	41 83 e8 01          	sub    r8d,0x1
   140003bfb:	49 89 d3             	mov    r11,rdx
   140003bfe:	41 89 ca             	mov    r10d,ecx
   140003c01:	4c 89 ce             	mov    rsi,r9
   140003c04:	49 63 f8             	movsxd rdi,r8d
   140003c07:	41 c1 f8 1f          	sar    r8d,0x1f
   140003c0b:	48 69 d7 67 66 66 66 	imul   rdx,rdi,0x66666667
   140003c12:	48 c1 fa 22          	sar    rdx,0x22
   140003c16:	44 29 c2             	sub    edx,r8d
   140003c19:	41 b8 01 00 00 00    	mov    r8d,0x1
   140003c1f:	74 3c                	je     140003c5d <__pformat_emit_efloat+0x6d>
   140003c21:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140003c28:	00 00 
   140003c2a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140003c31:	00 00 00 00 
   140003c35:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140003c3c:	00 00 00 00 
   140003c40:	48 63 c2             	movsxd rax,edx
   140003c43:	89 d1                	mov    ecx,edx
   140003c45:	41 83 c0 01          	add    r8d,0x1
   140003c49:	48 69 c0 67 66 66 66 	imul   rax,rax,0x66666667
   140003c50:	c1 f9 1f             	sar    ecx,0x1f
   140003c53:	48 c1 f8 22          	sar    rax,0x22
   140003c57:	29 c8                	sub    eax,ecx
   140003c59:	89 c2                	mov    edx,eax
   140003c5b:	75 e3                	jne    140003c40 <__pformat_emit_efloat+0x50>
   140003c5d:	8b 46 2c             	mov    eax,DWORD PTR [rsi+0x2c]
   140003c60:	83 f8 ff             	cmp    eax,0xffffffff
   140003c63:	75 0c                	jne    140003c71 <__pformat_emit_efloat+0x81>
   140003c65:	c7 46 2c 02 00 00 00 	mov    DWORD PTR [rsi+0x2c],0x2
   140003c6c:	b8 02 00 00 00       	mov    eax,0x2
   140003c71:	41 39 c0             	cmp    r8d,eax
   140003c74:	8b 4e 0c             	mov    ecx,DWORD PTR [rsi+0xc]
   140003c77:	49 89 f1             	mov    r9,rsi
   140003c7a:	41 0f 4d c0          	cmovge eax,r8d
   140003c7e:	41 b8 01 00 00 00    	mov    r8d,0x1
   140003c84:	8d 50 02             	lea    edx,[rax+0x2]
   140003c87:	89 c3                	mov    ebx,eax
   140003c89:	89 c8                	mov    eax,ecx
   140003c8b:	29 d0                	sub    eax,edx
   140003c8d:	39 d1                	cmp    ecx,edx
   140003c8f:	ba ff ff ff ff       	mov    edx,0xffffffff
   140003c94:	44 89 d1             	mov    ecx,r10d
   140003c97:	0f 4e c2             	cmovle eax,edx
   140003c9a:	4c 89 da             	mov    rdx,r11
   140003c9d:	89 46 0c             	mov    DWORD PTR [rsi+0xc],eax
   140003ca0:	e8 eb fa ff ff       	call   140003790 <__pformat_emit_float>
   140003ca5:	8b 4e 08             	mov    ecx,DWORD PTR [rsi+0x8]
   140003ca8:	8b 46 2c             	mov    eax,DWORD PTR [rsi+0x2c]
   140003cab:	48 89 f2             	mov    rdx,rsi
   140003cae:	89 46 10             	mov    DWORD PTR [rsi+0x10],eax
   140003cb1:	89 c8                	mov    eax,ecx
   140003cb3:	83 e1 20             	and    ecx,0x20
   140003cb6:	0d c0 01 00 00       	or     eax,0x1c0
   140003cbb:	83 c9 45             	or     ecx,0x45
   140003cbe:	89 46 08             	mov    DWORD PTR [rsi+0x8],eax
   140003cc1:	e8 3a e8 ff ff       	call   140002500 <__pformat_putc>
   140003cc6:	44 8d 43 01          	lea    r8d,[rbx+0x1]
   140003cca:	44 01 46 0c          	add    DWORD PTR [rsi+0xc],r8d
   140003cce:	48 89 f2             	mov    rdx,rsi
   140003cd1:	48 89 f9             	mov    rcx,rdi
   140003cd4:	48 83 c4 20          	add    rsp,0x20
   140003cd8:	5b                   	pop    rbx
   140003cd9:	5e                   	pop    rsi
   140003cda:	5f                   	pop    rdi
   140003cdb:	e9 20 ec ff ff       	jmp    140002900 <__pformat_int.isra.0>

0000000140003ce0 <__pformat_efloat>:
   140003ce0:	56                   	push   rsi
   140003ce1:	53                   	push   rbx
   140003ce2:	48 83 ec 58          	sub    rsp,0x58
   140003ce6:	44 8b 42 10          	mov    r8d,DWORD PTR [rdx+0x10]
   140003cea:	db 29                	fld    TBYTE PTR [rcx]
   140003cec:	48 89 d3             	mov    rbx,rdx
   140003cef:	45 85 c0             	test   r8d,r8d
   140003cf2:	78 5c                	js     140003d50 <__pformat_efloat+0x70>
   140003cf4:	41 83 c0 01          	add    r8d,0x1
   140003cf8:	48 8d 44 24 48       	lea    rax,[rsp+0x48]
   140003cfd:	b9 02 00 00 00       	mov    ecx,0x2
   140003d02:	48 8d 54 24 30       	lea    rdx,[rsp+0x30]
   140003d07:	db 7c 24 30          	fstp   TBYTE PTR [rsp+0x30]
   140003d0b:	4c 8d 4c 24 4c       	lea    r9,[rsp+0x4c]
   140003d10:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   140003d15:	e8 e6 e6 ff ff       	call   140002400 <__pformat_cvt>
   140003d1a:	44 8b 44 24 4c       	mov    r8d,DWORD PTR [rsp+0x4c]
   140003d1f:	8b 4c 24 48          	mov    ecx,DWORD PTR [rsp+0x48]
   140003d23:	48 89 c6             	mov    rsi,rax
   140003d26:	41 81 f8 00 80 ff ff 	cmp    r8d,0xffff8000
   140003d2d:	74 31                	je     140003d60 <__pformat_efloat+0x80>
   140003d2f:	49 89 d9             	mov    r9,rbx
   140003d32:	48 89 c2             	mov    rdx,rax
   140003d35:	e8 b6 fe ff ff       	call   140003bf0 <__pformat_emit_efloat>
   140003d3a:	48 89 f1             	mov    rcx,rsi
   140003d3d:	e8 5e 14 00 00       	call   1400051a0 <__freedtoa>
   140003d42:	90                   	nop
   140003d43:	48 83 c4 58          	add    rsp,0x58
   140003d47:	5b                   	pop    rbx
   140003d48:	5e                   	pop    rsi
   140003d49:	c3                   	ret
   140003d4a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003d50:	c7 42 10 06 00 00 00 	mov    DWORD PTR [rdx+0x10],0x6
   140003d57:	41 b8 07 00 00 00    	mov    r8d,0x7
   140003d5d:	eb 99                	jmp    140003cf8 <__pformat_efloat+0x18>
   140003d5f:	90                   	nop
   140003d60:	49 89 d8             	mov    r8,rbx
   140003d63:	48 89 c2             	mov    rdx,rax
   140003d66:	e8 05 eb ff ff       	call   140002870 <__pformat_emit_inf_or_nan>
   140003d6b:	48 89 f1             	mov    rcx,rsi
   140003d6e:	e8 2d 14 00 00       	call   1400051a0 <__freedtoa>
   140003d73:	90                   	nop
   140003d74:	48 83 c4 58          	add    rsp,0x58
   140003d78:	5b                   	pop    rbx
   140003d79:	5e                   	pop    rsi
   140003d7a:	c3                   	ret
   140003d7b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

0000000140003d80 <__pformat_float>:
   140003d80:	56                   	push   rsi
   140003d81:	53                   	push   rbx
   140003d82:	48 83 ec 58          	sub    rsp,0x58
   140003d86:	44 8b 42 10          	mov    r8d,DWORD PTR [rdx+0x10]
   140003d8a:	db 29                	fld    TBYTE PTR [rcx]
   140003d8c:	48 89 d3             	mov    rbx,rdx
   140003d8f:	45 85 c0             	test   r8d,r8d
   140003d92:	79 0d                	jns    140003da1 <__pformat_float+0x21>
   140003d94:	c7 42 10 06 00 00 00 	mov    DWORD PTR [rdx+0x10],0x6
   140003d9b:	41 b8 06 00 00 00    	mov    r8d,0x6
   140003da1:	48 8d 44 24 48       	lea    rax,[rsp+0x48]
   140003da6:	b9 03 00 00 00       	mov    ecx,0x3
   140003dab:	48 8d 54 24 30       	lea    rdx,[rsp+0x30]
   140003db0:	db 7c 24 30          	fstp   TBYTE PTR [rsp+0x30]
   140003db4:	4c 8d 4c 24 4c       	lea    r9,[rsp+0x4c]
   140003db9:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   140003dbe:	e8 3d e6 ff ff       	call   140002400 <__pformat_cvt>
   140003dc3:	44 8b 44 24 4c       	mov    r8d,DWORD PTR [rsp+0x4c]
   140003dc8:	8b 4c 24 48          	mov    ecx,DWORD PTR [rsp+0x48]
   140003dcc:	48 89 c6             	mov    rsi,rax
   140003dcf:	41 81 f8 00 80 ff ff 	cmp    r8d,0xffff8000
   140003dd6:	74 68                	je     140003e40 <__pformat_float+0xc0>
   140003dd8:	48 89 c2             	mov    rdx,rax
   140003ddb:	49 89 d9             	mov    r9,rbx
   140003dde:	e8 ad f9 ff ff       	call   140003790 <__pformat_emit_float>
   140003de3:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003de6:	eb 1c                	jmp    140003e04 <__pformat_float+0x84>
   140003de8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140003def:	00 
   140003df0:	48 63 43 24          	movsxd rax,DWORD PTR [rbx+0x24]
   140003df4:	c6 04 02 20          	mov    BYTE PTR [rdx+rax*1],0x20
   140003df8:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   140003dfb:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003dfe:	83 c2 01             	add    edx,0x1
   140003e01:	89 53 24             	mov    DWORD PTR [rbx+0x24],edx
   140003e04:	89 c2                	mov    edx,eax
   140003e06:	83 e8 01             	sub    eax,0x1
   140003e09:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   140003e0c:	85 d2                	test   edx,edx
   140003e0e:	7e 3b                	jle    140003e4b <__pformat_float+0xcb>
   140003e10:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   140003e13:	f6 c5 40             	test   ch,0x40
   140003e16:	75 08                	jne    140003e20 <__pformat_float+0xa0>
   140003e18:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   140003e1b:	39 53 28             	cmp    DWORD PTR [rbx+0x28],edx
   140003e1e:	7e de                	jle    140003dfe <__pformat_float+0x7e>
   140003e20:	48 8b 13             	mov    rdx,QWORD PTR [rbx]
   140003e23:	80 e5 20             	and    ch,0x20
   140003e26:	74 c8                	je     140003df0 <__pformat_float+0x70>
   140003e28:	b9 20 00 00 00       	mov    ecx,0x20
   140003e2d:	e8 76 42 00 00       	call   1400080a8 <fputc>
   140003e32:	8b 53 24             	mov    edx,DWORD PTR [rbx+0x24]
   140003e35:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003e38:	eb c4                	jmp    140003dfe <__pformat_float+0x7e>
   140003e3a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003e40:	49 89 d8             	mov    r8,rbx
   140003e43:	48 89 c2             	mov    rdx,rax
   140003e46:	e8 25 ea ff ff       	call   140002870 <__pformat_emit_inf_or_nan>
   140003e4b:	48 89 f1             	mov    rcx,rsi
   140003e4e:	e8 4d 13 00 00       	call   1400051a0 <__freedtoa>
   140003e53:	90                   	nop
   140003e54:	48 83 c4 58          	add    rsp,0x58
   140003e58:	5b                   	pop    rbx
   140003e59:	5e                   	pop    rsi
   140003e5a:	c3                   	ret
   140003e5b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]

0000000140003e60 <__pformat_gfloat>:
   140003e60:	56                   	push   rsi
   140003e61:	53                   	push   rbx
   140003e62:	48 83 ec 68          	sub    rsp,0x68
   140003e66:	44 8b 42 10          	mov    r8d,DWORD PTR [rdx+0x10]
   140003e6a:	db 29                	fld    TBYTE PTR [rcx]
   140003e6c:	48 89 d3             	mov    rbx,rdx
   140003e6f:	45 85 c0             	test   r8d,r8d
   140003e72:	0f 88 f0 00 00 00    	js     140003f68 <__pformat_gfloat+0x108>
   140003e78:	0f 84 d2 00 00 00    	je     140003f50 <__pformat_gfloat+0xf0>
   140003e7e:	48 8d 44 24 58       	lea    rax,[rsp+0x58]
   140003e83:	48 8d 54 24 40       	lea    rdx,[rsp+0x40]
   140003e88:	b9 02 00 00 00       	mov    ecx,0x2
   140003e8d:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   140003e91:	4c 8d 4c 24 5c       	lea    r9,[rsp+0x5c]
   140003e96:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   140003e9b:	e8 60 e5 ff ff       	call   140002400 <__pformat_cvt>
   140003ea0:	44 8b 44 24 5c       	mov    r8d,DWORD PTR [rsp+0x5c]
   140003ea5:	44 8b 54 24 58       	mov    r10d,DWORD PTR [rsp+0x58]
   140003eaa:	48 89 c6             	mov    rsi,rax
   140003ead:	41 81 f8 00 80 ff ff 	cmp    r8d,0xffff8000
   140003eb4:	0f 84 c6 00 00 00    	je     140003f80 <__pformat_gfloat+0x120>
   140003eba:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140003ebd:	81 e2 00 08 00 00    	and    edx,0x800
   140003ec3:	41 83 f8 fd          	cmp    r8d,0xfffffffd
   140003ec7:	7c 57                	jl     140003f20 <__pformat_gfloat+0xc0>
   140003ec9:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   140003ecc:	41 39 c0             	cmp    r8d,eax
   140003ecf:	7f 4f                	jg     140003f20 <__pformat_gfloat+0xc0>
   140003ed1:	44 29 c0             	sub    eax,r8d
   140003ed4:	85 d2                	test   edx,edx
   140003ed6:	0f 84 e4 00 00 00    	je     140003fc0 <__pformat_gfloat+0x160>
   140003edc:	89 43 10             	mov    DWORD PTR [rbx+0x10],eax
   140003edf:	49 89 d9             	mov    r9,rbx
   140003ee2:	48 89 f2             	mov    rdx,rsi
   140003ee5:	44 89 d1             	mov    ecx,r10d
   140003ee8:	e8 a3 f8 ff ff       	call   140003790 <__pformat_emit_float>
   140003eed:	eb 0e                	jmp    140003efd <__pformat_gfloat+0x9d>
   140003eef:	90                   	nop
   140003ef0:	48 89 da             	mov    rdx,rbx
   140003ef3:	b9 20 00 00 00       	mov    ecx,0x20
   140003ef8:	e8 03 e6 ff ff       	call   140002500 <__pformat_putc>
   140003efd:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140003f00:	8d 50 ff             	lea    edx,[rax-0x1]
   140003f03:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140003f06:	85 c0                	test   eax,eax
   140003f08:	7f e6                	jg     140003ef0 <__pformat_gfloat+0x90>
   140003f0a:	48 89 f1             	mov    rcx,rsi
   140003f0d:	e8 8e 12 00 00       	call   1400051a0 <__freedtoa>
   140003f12:	90                   	nop
   140003f13:	48 83 c4 68          	add    rsp,0x68
   140003f17:	5b                   	pop    rbx
   140003f18:	5e                   	pop    rsi
   140003f19:	c3                   	ret
   140003f1a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003f20:	85 d2                	test   edx,edx
   140003f22:	74 7c                	je     140003fa0 <__pformat_gfloat+0x140>
   140003f24:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   140003f27:	83 e8 01             	sub    eax,0x1
   140003f2a:	89 43 10             	mov    DWORD PTR [rbx+0x10],eax
   140003f2d:	44 89 d1             	mov    ecx,r10d
   140003f30:	49 89 d9             	mov    r9,rbx
   140003f33:	48 89 f2             	mov    rdx,rsi
   140003f36:	e8 b5 fc ff ff       	call   140003bf0 <__pformat_emit_efloat>
   140003f3b:	48 89 f1             	mov    rcx,rsi
   140003f3e:	e8 5d 12 00 00       	call   1400051a0 <__freedtoa>
   140003f43:	90                   	nop
   140003f44:	48 83 c4 68          	add    rsp,0x68
   140003f48:	5b                   	pop    rbx
   140003f49:	5e                   	pop    rsi
   140003f4a:	c3                   	ret
   140003f4b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140003f50:	c7 42 10 01 00 00 00 	mov    DWORD PTR [rdx+0x10],0x1
   140003f57:	41 b8 01 00 00 00    	mov    r8d,0x1
   140003f5d:	e9 1c ff ff ff       	jmp    140003e7e <__pformat_gfloat+0x1e>
   140003f62:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003f68:	c7 42 10 06 00 00 00 	mov    DWORD PTR [rdx+0x10],0x6
   140003f6f:	41 b8 06 00 00 00    	mov    r8d,0x6
   140003f75:	e9 04 ff ff ff       	jmp    140003e7e <__pformat_gfloat+0x1e>
   140003f7a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140003f80:	44 89 d1             	mov    ecx,r10d
   140003f83:	49 89 d8             	mov    r8,rbx
   140003f86:	48 89 c2             	mov    rdx,rax
   140003f89:	e8 e2 e8 ff ff       	call   140002870 <__pformat_emit_inf_or_nan>
   140003f8e:	48 89 f1             	mov    rcx,rsi
   140003f91:	e8 0a 12 00 00       	call   1400051a0 <__freedtoa>
   140003f96:	90                   	nop
   140003f97:	48 83 c4 68          	add    rsp,0x68
   140003f9b:	5b                   	pop    rbx
   140003f9c:	5e                   	pop    rsi
   140003f9d:	c3                   	ret
   140003f9e:	66 90                	xchg   ax,ax
   140003fa0:	48 89 f1             	mov    rcx,rsi
   140003fa3:	44 89 54 24 3c       	mov    DWORD PTR [rsp+0x3c],r10d
   140003fa8:	e8 9b 40 00 00       	call   140008048 <strlen>
   140003fad:	44 8b 44 24 5c       	mov    r8d,DWORD PTR [rsp+0x5c]
   140003fb2:	44 8b 54 24 3c       	mov    r10d,DWORD PTR [rsp+0x3c]
   140003fb7:	83 e8 01             	sub    eax,0x1
   140003fba:	e9 6b ff ff ff       	jmp    140003f2a <__pformat_gfloat+0xca>
   140003fbf:	90                   	nop
   140003fc0:	48 89 f1             	mov    rcx,rsi
   140003fc3:	44 89 54 24 3c       	mov    DWORD PTR [rsp+0x3c],r10d
   140003fc8:	e8 7b 40 00 00       	call   140008048 <strlen>
   140003fcd:	44 8b 44 24 5c       	mov    r8d,DWORD PTR [rsp+0x5c]
   140003fd2:	ba 00 00 00 00       	mov    edx,0x0
   140003fd7:	44 8b 54 24 3c       	mov    r10d,DWORD PTR [rsp+0x3c]
   140003fdc:	44 29 c0             	sub    eax,r8d
   140003fdf:	0f 48 c2             	cmovs  eax,edx
   140003fe2:	e9 f5 fe ff ff       	jmp    140003edc <__pformat_gfloat+0x7c>
   140003fe7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140003fee:	00 00 

0000000140003ff0 <__pformat_emit_xfloat.isra.0>:
   140003ff0:	41 54                	push   r12
   140003ff2:	55                   	push   rbp
   140003ff3:	57                   	push   rdi
   140003ff4:	56                   	push   rsi
   140003ff5:	53                   	push   rbx
   140003ff6:	48 83 ec 50          	sub    rsp,0x50
   140003ffa:	41 89 d2             	mov    r10d,edx
   140003ffd:	49 89 c9             	mov    r9,rcx
   140004000:	41 8b 50 10          	mov    edx,DWORD PTR [r8+0x10]
   140004004:	4c 89 c3             	mov    rbx,r8
   140004007:	48 85 c9             	test   rcx,rcx
   14000400a:	75 0a                	jne    140004016 <__pformat_emit_xfloat.isra.0+0x26>
   14000400c:	66 45 85 d2          	test   r10w,r10w
   140004010:	0f 84 e2 00 00 00    	je     1400040f8 <__pformat_emit_xfloat.isra.0+0x108>
   140004016:	45 8d 42 fd          	lea    r8d,[r10-0x3]
   14000401a:	83 fa 0e             	cmp    edx,0xe
   14000401d:	0f 86 8d 00 00 00    	jbe    1400040b0 <__pformat_emit_xfloat.isra.0+0xc0>
   140004023:	49 0f bf e8          	movsx  rbp,r8w
   140004027:	4d 85 c9             	test   r9,r9
   14000402a:	0f 84 00 04 00 00    	je     140004430 <__pformat_emit_xfloat.isra.0+0x440>
   140004030:	ba 10 00 00 00       	mov    edx,0x10
   140004035:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   140004038:	48 8d 7c 24 30       	lea    rdi,[rsp+0x30]
   14000403d:	48 89 fe             	mov    rsi,rdi
   140004040:	41 89 cb             	mov    r11d,ecx
   140004043:	41 83 e3 20          	and    r11d,0x20
   140004047:	eb 2f                	jmp    140004078 <__pformat_emit_xfloat.isra.0+0x88>
   140004049:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140004050:	48 39 f7             	cmp    rdi,rsi
   140004053:	72 09                	jb     14000405e <__pformat_emit_xfloat.isra.0+0x6e>
   140004055:	44 8b 53 10          	mov    r10d,DWORD PTR [rbx+0x10]
   140004059:	45 85 d2             	test   r10d,r10d
   14000405c:	78 0d                	js     14000406b <__pformat_emit_xfloat.isra.0+0x7b>
   14000405e:	83 c0 30             	add    eax,0x30
   140004061:	49 89 f2             	mov    r10,rsi
   140004064:	41 88 02             	mov    BYTE PTR [r10],al
   140004067:	48 83 c6 01          	add    rsi,0x1
   14000406b:	49 c1 e9 04          	shr    r9,0x4
   14000406f:	83 ea 01             	sub    edx,0x1
   140004072:	0f 84 e8 01 00 00    	je     140004260 <__pformat_emit_xfloat.isra.0+0x270>
   140004078:	44 89 c8             	mov    eax,r9d
   14000407b:	83 e0 0f             	and    eax,0xf
   14000407e:	83 fa 01             	cmp    edx,0x1
   140004081:	0f 84 a1 01 00 00    	je     140004228 <__pformat_emit_xfloat.isra.0+0x238>
   140004087:	44 8b 53 10          	mov    r10d,DWORD PTR [rbx+0x10]
   14000408b:	45 85 d2             	test   r10d,r10d
   14000408e:	7e 08                	jle    140004098 <__pformat_emit_xfloat.isra.0+0xa8>
   140004090:	41 83 ea 01          	sub    r10d,0x1
   140004094:	44 89 53 10          	mov    DWORD PTR [rbx+0x10],r10d
   140004098:	85 c0                	test   eax,eax
   14000409a:	74 b4                	je     140004050 <__pformat_emit_xfloat.isra.0+0x60>
   14000409c:	83 f8 09             	cmp    eax,0x9
   14000409f:	76 bd                	jbe    14000405e <__pformat_emit_xfloat.isra.0+0x6e>
   1400040a1:	83 c0 37             	add    eax,0x37
   1400040a4:	49 89 f2             	mov    r10,rsi
   1400040a7:	44 09 d8             	or     eax,r11d
   1400040aa:	eb b8                	jmp    140004064 <__pformat_emit_xfloat.isra.0+0x74>
   1400040ac:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400040b0:	b9 0e 00 00 00       	mov    ecx,0xe
   1400040b5:	b8 04 00 00 00       	mov    eax,0x4
   1400040ba:	49 d1 e9             	shr    r9,1
   1400040bd:	29 d1                	sub    ecx,edx
   1400040bf:	c1 e1 02             	shl    ecx,0x2
   1400040c2:	48 d3 e0             	shl    rax,cl
   1400040c5:	4c 01 c8             	add    rax,r9
   1400040c8:	0f 89 52 03 00 00    	jns    140004420 <__pformat_emit_xfloat.isra.0+0x430>
   1400040ce:	b9 0f 00 00 00       	mov    ecx,0xf
   1400040d3:	48 c1 e8 03          	shr    rax,0x3
   1400040d7:	45 8d 42 01          	lea    r8d,[r10+0x1]
   1400040db:	29 d1                	sub    ecx,edx
   1400040dd:	49 0f bf e8          	movsx  rbp,r8w
   1400040e1:	c1 e1 02             	shl    ecx,0x2
   1400040e4:	48 d3 e8             	shr    rax,cl
   1400040e7:	49 89 c1             	mov    r9,rax
   1400040ea:	83 c2 01             	add    edx,0x1
   1400040ed:	e9 43 ff ff ff       	jmp    140004035 <__pformat_emit_xfloat.isra.0+0x45>
   1400040f2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400040f8:	83 fa 0e             	cmp    edx,0xe
   1400040fb:	0f 87 07 03 00 00    	ja     140004408 <__pformat_emit_xfloat.isra.0+0x418>
   140004101:	b9 0e 00 00 00       	mov    ecx,0xe
   140004106:	b8 04 00 00 00       	mov    eax,0x4
   14000410b:	31 ed                	xor    ebp,ebp
   14000410d:	45 31 c0             	xor    r8d,r8d
   140004110:	29 d1                	sub    ecx,edx
   140004112:	c1 e1 02             	shl    ecx,0x2
   140004115:	48 d3 e0             	shl    rax,cl
   140004118:	b9 0f 00 00 00       	mov    ecx,0xf
   14000411d:	48 01 c0             	add    rax,rax
   140004120:	29 d1                	sub    ecx,edx
   140004122:	c1 e1 02             	shl    ecx,0x2
   140004125:	48 d3 e8             	shr    rax,cl
   140004128:	49 89 c1             	mov    r9,rax
   14000412b:	48 85 c0             	test   rax,rax
   14000412e:	75 ba                	jne    1400040ea <__pformat_emit_xfloat.isra.0+0xfa>
   140004130:	85 d2                	test   edx,edx
   140004132:	75 b6                	jne    1400040ea <__pformat_emit_xfloat.isra.0+0xfa>
   140004134:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   140004137:	48 8d 7c 24 30       	lea    rdi,[rsp+0x30]
   14000413c:	48 89 f8             	mov    rax,rdi
   14000413f:	f6 c5 08             	test   ch,0x8
   140004142:	74 0a                	je     14000414e <__pformat_emit_xfloat.isra.0+0x15e>
   140004144:	c6 44 24 30 2e       	mov    BYTE PTR [rsp+0x30],0x2e
   140004149:	48 8d 44 24 31       	lea    rax,[rsp+0x31]
   14000414e:	44 8b 53 0c          	mov    r10d,DWORD PTR [rbx+0xc]
   140004152:	c6 00 30             	mov    BYTE PTR [rax],0x30
   140004155:	48 8d 70 01          	lea    rsi,[rax+0x1]
   140004159:	41 bc 02 00 00 00    	mov    r12d,0x2
   14000415f:	45 85 d2             	test   r10d,r10d
   140004162:	0f 8f 14 01 00 00    	jg     14000427c <__pformat_emit_xfloat.isra.0+0x28c>
   140004168:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000416f:	00 
   140004170:	f6 c1 80             	test   cl,0x80
   140004173:	0f 85 c7 01 00 00    	jne    140004340 <__pformat_emit_xfloat.isra.0+0x350>
   140004179:	f6 c5 01             	test   ch,0x1
   14000417c:	0f 85 5e 02 00 00    	jne    1400043e0 <__pformat_emit_xfloat.isra.0+0x3f0>
   140004182:	83 e1 40             	and    ecx,0x40
   140004185:	0f 85 b5 02 00 00    	jne    140004440 <__pformat_emit_xfloat.isra.0+0x450>
   14000418b:	48 89 da             	mov    rdx,rbx
   14000418e:	b9 30 00 00 00       	mov    ecx,0x30
   140004193:	e8 68 e3 ff ff       	call   140002500 <__pformat_putc>
   140004198:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   14000419b:	48 89 da             	mov    rdx,rbx
   14000419e:	83 e1 20             	and    ecx,0x20
   1400041a1:	83 c9 58             	or     ecx,0x58
   1400041a4:	e8 57 e3 ff ff       	call   140002500 <__pformat_putc>
   1400041a9:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   1400041ac:	85 c0                	test   eax,eax
   1400041ae:	7e 2a                	jle    1400041da <__pformat_emit_xfloat.isra.0+0x1ea>
   1400041b0:	f6 43 09 02          	test   BYTE PTR [rbx+0x9],0x2
   1400041b4:	74 24                	je     1400041da <__pformat_emit_xfloat.isra.0+0x1ea>
   1400041b6:	83 e8 01             	sub    eax,0x1
   1400041b9:	89 43 0c             	mov    DWORD PTR [rbx+0xc],eax
   1400041bc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400041c0:	48 89 da             	mov    rdx,rbx
   1400041c3:	b9 30 00 00 00       	mov    ecx,0x30
   1400041c8:	e8 33 e3 ff ff       	call   140002500 <__pformat_putc>
   1400041cd:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   1400041d0:	8d 50 ff             	lea    edx,[rax-0x1]
   1400041d3:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   1400041d6:	85 c0                	test   eax,eax
   1400041d8:	7f e6                	jg     1400041c0 <__pformat_emit_xfloat.isra.0+0x1d0>
   1400041da:	48 39 f7             	cmp    rdi,rsi
   1400041dd:	72 24                	jb     140004203 <__pformat_emit_xfloat.isra.0+0x213>
   1400041df:	e9 81 01 00 00       	jmp    140004365 <__pformat_emit_xfloat.isra.0+0x375>
   1400041e4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400041e8:	0f b7 43 20          	movzx  eax,WORD PTR [rbx+0x20]
   1400041ec:	66 89 44 24 2e       	mov    WORD PTR [rsp+0x2e],ax
   1400041f1:	66 85 c0             	test   ax,ax
   1400041f4:	0f 85 be 01 00 00    	jne    1400043b8 <__pformat_emit_xfloat.isra.0+0x3c8>
   1400041fa:	48 39 fe             	cmp    rsi,rdi
   1400041fd:	0f 84 62 01 00 00    	je     140004365 <__pformat_emit_xfloat.isra.0+0x375>
   140004203:	0f be 4e ff          	movsx  ecx,BYTE PTR [rsi-0x1]
   140004207:	48 83 ee 01          	sub    rsi,0x1
   14000420b:	83 f9 2e             	cmp    ecx,0x2e
   14000420e:	0f 84 94 01 00 00    	je     1400043a8 <__pformat_emit_xfloat.isra.0+0x3b8>
   140004214:	83 f9 2c             	cmp    ecx,0x2c
   140004217:	74 cf                	je     1400041e8 <__pformat_emit_xfloat.isra.0+0x1f8>
   140004219:	48 89 da             	mov    rdx,rbx
   14000421c:	e8 df e2 ff ff       	call   140002500 <__pformat_putc>
   140004221:	eb d7                	jmp    1400041fa <__pformat_emit_xfloat.isra.0+0x20a>
   140004223:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140004228:	48 39 f7             	cmp    rdi,rsi
   14000422b:	72 13                	jb     140004240 <__pformat_emit_xfloat.isra.0+0x250>
   14000422d:	f6 c5 08             	test   ch,0x8
   140004230:	75 0e                	jne    140004240 <__pformat_emit_xfloat.isra.0+0x250>
   140004232:	44 8b 53 10          	mov    r10d,DWORD PTR [rbx+0x10]
   140004236:	45 85 d2             	test   r10d,r10d
   140004239:	0f 8e 19 02 00 00    	jle    140004458 <__pformat_emit_xfloat.isra.0+0x468>
   14000423f:	90                   	nop
   140004240:	c6 06 2e             	mov    BYTE PTR [rsi],0x2e
   140004243:	48 83 c6 01          	add    rsi,0x1
   140004247:	e9 4c fe ff ff       	jmp    140004098 <__pformat_emit_xfloat.isra.0+0xa8>
   14000424c:	45 85 d2             	test   r10d,r10d
   14000424f:	75 0f                	jne    140004260 <__pformat_emit_xfloat.isra.0+0x270>
   140004251:	c6 06 30             	mov    BYTE PTR [rsi],0x30
   140004254:	48 83 c6 01          	add    rsi,0x1
   140004258:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000425f:	00 
   140004260:	48 39 fe             	cmp    rsi,rdi
   140004263:	0f 84 17 02 00 00    	je     140004480 <__pformat_emit_xfloat.isra.0+0x490>
   140004269:	44 8b 53 0c          	mov    r10d,DWORD PTR [rbx+0xc]
   14000426d:	41 bc 02 00 00 00    	mov    r12d,0x2
   140004273:	45 85 d2             	test   r10d,r10d
   140004276:	0f 8e f4 fe ff ff    	jle    140004170 <__pformat_emit_xfloat.isra.0+0x180>
   14000427c:	8b 53 10             	mov    edx,DWORD PTR [rbx+0x10]
   14000427f:	49 89 f1             	mov    r9,rsi
   140004282:	41 0f bf c0          	movsx  eax,r8w
   140004286:	49 29 f9             	sub    r9,rdi
   140004289:	46 8d 1c 0a          	lea    r11d,[rdx+r9*1]
   14000428d:	85 d2                	test   edx,edx
   14000428f:	89 ca                	mov    edx,ecx
   140004291:	45 0f 4f cb          	cmovg  r9d,r11d
   140004295:	81 e2 c0 01 00 00    	and    edx,0x1c0
   14000429b:	83 fa 01             	cmp    edx,0x1
   14000429e:	49 0f bf d0          	movsx  rdx,r8w
   1400042a2:	41 83 d9 fa          	sbb    r9d,0xfffffffa
   1400042a6:	48 69 d2 67 66 66 66 	imul   rdx,rdx,0x66666667
   1400042ad:	c1 f8 1f             	sar    eax,0x1f
   1400042b0:	45 89 cb             	mov    r11d,r9d
   1400042b3:	48 c1 fa 22          	sar    rdx,0x22
   1400042b7:	29 c2                	sub    edx,eax
   1400042b9:	74 2e                	je     1400042e9 <__pformat_emit_xfloat.isra.0+0x2f9>
   1400042bb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400042c0:	48 63 c2             	movsxd rax,edx
   1400042c3:	c1 fa 1f             	sar    edx,0x1f
   1400042c6:	41 83 c3 01          	add    r11d,0x1
   1400042ca:	48 69 c0 67 66 66 66 	imul   rax,rax,0x66666667
   1400042d1:	48 c1 f8 22          	sar    rax,0x22
   1400042d5:	29 d0                	sub    eax,edx
   1400042d7:	89 c2                	mov    edx,eax
   1400042d9:	75 e5                	jne    1400042c0 <__pformat_emit_xfloat.isra.0+0x2d0>
   1400042db:	45 89 dc             	mov    r12d,r11d
   1400042de:	45 29 cc             	sub    r12d,r9d
   1400042e1:	41 83 c4 02          	add    r12d,0x2
   1400042e5:	45 0f bf e4          	movsx  r12d,r12w
   1400042e9:	45 39 da             	cmp    r10d,r11d
   1400042ec:	0f 8e de 00 00 00    	jle    1400043d0 <__pformat_emit_xfloat.isra.0+0x3e0>
   1400042f2:	45 29 da             	sub    r10d,r11d
   1400042f5:	f6 c5 06             	test   ch,0x6
   1400042f8:	0f 85 fa 00 00 00    	jne    1400043f8 <__pformat_emit_xfloat.isra.0+0x408>
   1400042fe:	41 83 ea 01          	sub    r10d,0x1
   140004302:	44 89 53 0c          	mov    DWORD PTR [rbx+0xc],r10d
   140004306:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000430d:	00 00 00 
   140004310:	48 89 da             	mov    rdx,rbx
   140004313:	b9 20 00 00 00       	mov    ecx,0x20
   140004318:	e8 e3 e1 ff ff       	call   140002500 <__pformat_putc>
   14000431d:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140004320:	8d 50 ff             	lea    edx,[rax-0x1]
   140004323:	89 53 0c             	mov    DWORD PTR [rbx+0xc],edx
   140004326:	85 c0                	test   eax,eax
   140004328:	7f e6                	jg     140004310 <__pformat_emit_xfloat.isra.0+0x320>
   14000432a:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   14000432d:	f6 c1 80             	test   cl,0x80
   140004330:	0f 84 43 fe ff ff    	je     140004179 <__pformat_emit_xfloat.isra.0+0x189>
   140004336:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000433d:	00 00 00 
   140004340:	48 89 da             	mov    rdx,rbx
   140004343:	b9 2d 00 00 00       	mov    ecx,0x2d
   140004348:	e8 b3 e1 ff ff       	call   140002500 <__pformat_putc>
   14000434d:	e9 39 fe ff ff       	jmp    14000418b <__pformat_emit_xfloat.isra.0+0x19b>
   140004352:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140004358:	48 89 da             	mov    rdx,rbx
   14000435b:	b9 30 00 00 00       	mov    ecx,0x30
   140004360:	e8 9b e1 ff ff       	call   140002500 <__pformat_putc>
   140004365:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   140004368:	8d 50 ff             	lea    edx,[rax-0x1]
   14000436b:	89 53 10             	mov    DWORD PTR [rbx+0x10],edx
   14000436e:	85 c0                	test   eax,eax
   140004370:	7f e6                	jg     140004358 <__pformat_emit_xfloat.isra.0+0x368>
   140004372:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   140004375:	48 89 da             	mov    rdx,rbx
   140004378:	83 e1 20             	and    ecx,0x20
   14000437b:	83 c9 50             	or     ecx,0x50
   14000437e:	e8 7d e1 ff ff       	call   140002500 <__pformat_putc>
   140004383:	44 01 63 0c          	add    DWORD PTR [rbx+0xc],r12d
   140004387:	48 89 da             	mov    rdx,rbx
   14000438a:	48 89 e9             	mov    rcx,rbp
   14000438d:	81 4b 08 c0 01 00 00 	or     DWORD PTR [rbx+0x8],0x1c0
   140004394:	48 83 c4 50          	add    rsp,0x50
   140004398:	5b                   	pop    rbx
   140004399:	5e                   	pop    rsi
   14000439a:	5f                   	pop    rdi
   14000439b:	5d                   	pop    rbp
   14000439c:	41 5c                	pop    r12
   14000439e:	e9 5d e5 ff ff       	jmp    140002900 <__pformat_int.isra.0>
   1400043a3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400043a8:	48 89 d9             	mov    rcx,rbx
   1400043ab:	e8 90 f2 ff ff       	call   140003640 <__pformat_emit_radix_point>
   1400043b0:	e9 45 fe ff ff       	jmp    1400041fa <__pformat_emit_xfloat.isra.0+0x20a>
   1400043b5:	0f 1f 00             	nop    DWORD PTR [rax]
   1400043b8:	49 89 d8             	mov    r8,rbx
   1400043bb:	ba 01 00 00 00       	mov    edx,0x1
   1400043c0:	48 8d 4c 24 2e       	lea    rcx,[rsp+0x2e]
   1400043c5:	e8 a6 e1 ff ff       	call   140002570 <__pformat_wputchars>
   1400043ca:	e9 2b fe ff ff       	jmp    1400041fa <__pformat_emit_xfloat.isra.0+0x20a>
   1400043cf:	90                   	nop
   1400043d0:	c7 43 0c ff ff ff ff 	mov    DWORD PTR [rbx+0xc],0xffffffff
   1400043d7:	e9 94 fd ff ff       	jmp    140004170 <__pformat_emit_xfloat.isra.0+0x180>
   1400043dc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400043e0:	48 89 da             	mov    rdx,rbx
   1400043e3:	b9 2b 00 00 00       	mov    ecx,0x2b
   1400043e8:	e8 13 e1 ff ff       	call   140002500 <__pformat_putc>
   1400043ed:	e9 99 fd ff ff       	jmp    14000418b <__pformat_emit_xfloat.isra.0+0x19b>
   1400043f2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400043f8:	44 89 53 0c          	mov    DWORD PTR [rbx+0xc],r10d
   1400043fc:	e9 6f fd ff ff       	jmp    140004170 <__pformat_emit_xfloat.isra.0+0x180>
   140004401:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140004408:	85 d2                	test   edx,edx
   14000440a:	0f 8e 80 00 00 00    	jle    140004490 <__pformat_emit_xfloat.isra.0+0x4a0>
   140004410:	31 ed                	xor    ebp,ebp
   140004412:	45 31 c0             	xor    r8d,r8d
   140004415:	45 31 c9             	xor    r9d,r9d
   140004418:	e9 13 fc ff ff       	jmp    140004030 <__pformat_emit_xfloat.isra.0+0x40>
   14000441d:	0f 1f 00             	nop    DWORD PTR [rax]
   140004420:	49 0f bf e8          	movsx  rbp,r8w
   140004424:	e9 ef fc ff ff       	jmp    140004118 <__pformat_emit_xfloat.isra.0+0x128>
   140004429:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140004430:	85 d2                	test   edx,edx
   140004432:	0f 8f f8 fb ff ff    	jg     140004030 <__pformat_emit_xfloat.isra.0+0x40>
   140004438:	e9 f7 fc ff ff       	jmp    140004134 <__pformat_emit_xfloat.isra.0+0x144>
   14000443d:	0f 1f 00             	nop    DWORD PTR [rax]
   140004440:	48 89 da             	mov    rdx,rbx
   140004443:	b9 20 00 00 00       	mov    ecx,0x20
   140004448:	e8 b3 e0 ff ff       	call   140002500 <__pformat_putc>
   14000444d:	e9 39 fd ff ff       	jmp    14000418b <__pformat_emit_xfloat.isra.0+0x19b>
   140004452:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140004458:	85 c0                	test   eax,eax
   14000445a:	0f 84 ec fd ff ff    	je     14000424c <__pformat_emit_xfloat.isra.0+0x25c>
   140004460:	83 f8 09             	cmp    eax,0x9
   140004463:	0f 87 38 fc ff ff    	ja     1400040a1 <__pformat_emit_xfloat.isra.0+0xb1>
   140004469:	83 c0 30             	add    eax,0x30
   14000446c:	48 83 c6 01          	add    rsi,0x1
   140004470:	88 46 ff             	mov    BYTE PTR [rsi-0x1],al
   140004473:	e9 e8 fd ff ff       	jmp    140004260 <__pformat_emit_xfloat.isra.0+0x270>
   140004478:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000447f:	00 
   140004480:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   140004483:	85 c0                	test   eax,eax
   140004485:	0f 8f b9 fc ff ff    	jg     140004144 <__pformat_emit_xfloat.isra.0+0x154>
   14000448b:	e9 ac fc ff ff       	jmp    14000413c <__pformat_emit_xfloat.isra.0+0x14c>
   140004490:	41 8b 48 08          	mov    ecx,DWORD PTR [r8+0x8]
   140004494:	31 ed                	xor    ebp,ebp
   140004496:	45 31 c0             	xor    r8d,r8d
   140004499:	48 8d 7c 24 30       	lea    rdi,[rsp+0x30]
   14000449e:	e9 99 fc ff ff       	jmp    14000413c <__pformat_emit_xfloat.isra.0+0x14c>
   1400044a3:	66 90                	xchg   ax,ax
   1400044a5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400044ac:	00 00 00 00 

00000001400044b0 <__mingw_pformat>:
   1400044b0:	41 57                	push   r15
   1400044b2:	41 56                	push   r14
   1400044b4:	41 55                	push   r13
   1400044b6:	41 54                	push   r12
   1400044b8:	55                   	push   rbp
   1400044b9:	57                   	push   rdi
   1400044ba:	56                   	push   rsi
   1400044bb:	53                   	push   rbx
   1400044bc:	48 81 ec a8 00 00 00 	sub    rsp,0xa8
   1400044c3:	48 8b ac 24 10 01 00 	mov    rbp,QWORD PTR [rsp+0x110]
   1400044ca:	00 
   1400044cb:	4c 89 cb             	mov    rbx,r9
   1400044ce:	89 cf                	mov    edi,ecx
   1400044d0:	49 89 d4             	mov    r12,rdx
   1400044d3:	44 89 c6             	mov    esi,r8d
   1400044d6:	e8 1d 3c 00 00       	call   1400080f8 <_errno>
   1400044db:	0f be 0b             	movsx  ecx,BYTE PTR [rbx]
   1400044de:	81 e7 00 60 00 00    	and    edi,0x6000
   1400044e4:	31 d2                	xor    edx,edx
   1400044e6:	44 8b 38             	mov    r15d,DWORD PTR [rax]
   1400044e9:	31 c0                	xor    eax,eax
   1400044eb:	4c 89 64 24 70       	mov    QWORD PTR [rsp+0x70],r12
   1400044f0:	66 89 84 24 88 00 00 	mov    WORD PTR [rsp+0x88],ax
   1400044f7:	00 
   1400044f8:	89 c8                	mov    eax,ecx
   1400044fa:	89 7c 24 78          	mov    DWORD PTR [rsp+0x78],edi
   1400044fe:	c7 84 24 84 00 00 00 	mov    DWORD PTR [rsp+0x84],0xfffffffd
   140004505:	fd ff ff ff 
   140004509:	c7 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],0x0
   140004510:	00 00 00 00 
   140004514:	66 89 94 24 90 00 00 	mov    WORD PTR [rsp+0x90],dx
   14000451b:	00 
   14000451c:	c7 84 24 94 00 00 00 	mov    DWORD PTR [rsp+0x94],0x0
   140004523:	00 00 00 00 
   140004527:	89 b4 24 98 00 00 00 	mov    DWORD PTR [rsp+0x98],esi
   14000452e:	c7 84 24 9c 00 00 00 	mov    DWORD PTR [rsp+0x9c],0xffffffff
   140004535:	ff ff ff ff 
   140004539:	85 c9                	test   ecx,ecx
   14000453b:	0f 84 36 01 00 00    	je     140004677 <__mingw_pformat+0x1c7>
   140004541:	48 83 c3 01          	add    rbx,0x1
   140004545:	4c 8d 25 d4 5d 00 00 	lea    r12,[rip+0x5dd4]        # 14000a320 <.rdata+0x20>
   14000454c:	eb 48                	jmp    140004596 <__mingw_pformat+0xe6>
   14000454e:	66 90                	xchg   ax,ax
   140004550:	8b 54 24 78          	mov    edx,DWORD PTR [rsp+0x78]
   140004554:	8b b4 24 94 00 00 00 	mov    esi,DWORD PTR [rsp+0x94]
   14000455b:	f6 c6 40             	test   dh,0x40
   14000455e:	75 09                	jne    140004569 <__mingw_pformat+0xb9>
   140004560:	39 b4 24 98 00 00 00 	cmp    DWORD PTR [rsp+0x98],esi
   140004567:	7e 11                	jle    14000457a <__mingw_pformat+0xca>
   140004569:	4c 8b 44 24 70       	mov    r8,QWORD PTR [rsp+0x70]
   14000456e:	80 e6 20             	and    dh,0x20
   140004571:	75 6d                	jne    1400045e0 <__mingw_pformat+0x130>
   140004573:	48 63 d6             	movsxd rdx,esi
   140004576:	41 88 04 10          	mov    BYTE PTR [r8+rdx*1],al
   14000457a:	83 c6 01             	add    esi,0x1
   14000457d:	89 b4 24 94 00 00 00 	mov    DWORD PTR [rsp+0x94],esi
   140004584:	0f b6 03             	movzx  eax,BYTE PTR [rbx]
   140004587:	48 83 c3 01          	add    rbx,0x1
   14000458b:	0f be c8             	movsx  ecx,al
   14000458e:	85 c9                	test   ecx,ecx
   140004590:	0f 84 da 00 00 00    	je     140004670 <__mingw_pformat+0x1c0>
   140004596:	83 f9 25             	cmp    ecx,0x25
   140004599:	75 b5                	jne    140004550 <__mingw_pformat+0xa0>
   14000459b:	0f b6 03             	movzx  eax,BYTE PTR [rbx]
   14000459e:	89 7c 24 78          	mov    DWORD PTR [rsp+0x78],edi
   1400045a2:	48 c7 44 24 7c ff ff 	mov    QWORD PTR [rsp+0x7c],0xffffffffffffffff
   1400045a9:	ff ff 
   1400045ab:	84 c0                	test   al,al
   1400045ad:	0f 84 bd 00 00 00    	je     140004670 <__mingw_pformat+0x1c0>
   1400045b3:	48 89 de             	mov    rsi,rbx
   1400045b6:	4c 8d 74 24 7c       	lea    r14,[rsp+0x7c]
   1400045bb:	45 31 db             	xor    r11d,r11d
   1400045be:	45 31 d2             	xor    r10d,r10d
   1400045c1:	8d 50 e0             	lea    edx,[rax-0x20]
   1400045c4:	4c 8d 6e 01          	lea    r13,[rsi+0x1]
   1400045c8:	0f be c8             	movsx  ecx,al
   1400045cb:	80 fa 5a             	cmp    dl,0x5a
   1400045ce:	77 40                	ja     140004610 <__mingw_pformat+0x160>
   1400045d0:	0f b6 d2             	movzx  edx,dl
   1400045d3:	49 63 14 94          	movsxd rdx,DWORD PTR [r12+rdx*4]
   1400045d7:	4c 01 e2             	add    rdx,r12
   1400045da:	ff e2                	jmp    rdx
   1400045dc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400045e0:	4c 89 c2             	mov    rdx,r8
   1400045e3:	e8 c0 3a 00 00       	call   1400080a8 <fputc>
   1400045e8:	eb 90                	jmp    14000457a <__mingw_pformat+0xca>
   1400045ea:	80 7e 02 34          	cmp    BYTE PTR [rsi+0x2],0x34
   1400045ee:	0f 84 e5 09 00 00    	je     140004fd9 <__mingw_pformat+0xb29>
   1400045f4:	4c 8d 6e 02          	lea    r13,[rsi+0x2]
   1400045f8:	41 ba 04 00 00 00    	mov    r10d,0x4
   1400045fe:	41 bb 03 00 00 00    	mov    r11d,0x3
   140004604:	b9 36 00 00 00       	mov    ecx,0x36
   140004609:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140004610:	83 e8 30             	sub    eax,0x30
   140004613:	3c 09                	cmp    al,0x9
   140004615:	0f 87 34 0a 00 00    	ja     14000504f <__mingw_pformat+0xb9f>
   14000461b:	41 83 fa 04          	cmp    r10d,0x4
   14000461f:	0f 84 2a 0a 00 00    	je     14000504f <__mingw_pformat+0xb9f>
   140004625:	45 85 d2             	test   r10d,r10d
   140004628:	0f 85 2e 07 00 00    	jne    140004d5c <__mingw_pformat+0x8ac>
   14000462e:	41 ba 01 00 00 00    	mov    r10d,0x1
   140004634:	41 0f b6 45 00       	movzx  eax,BYTE PTR [r13+0x0]
   140004639:	4d 85 f6             	test   r14,r14
   14000463c:	74 19                	je     140004657 <__mingw_pformat+0x1a7>
   14000463e:	45 8b 06             	mov    r8d,DWORD PTR [r14]
   140004641:	43 8d 14 80          	lea    edx,[r8+r8*4]
   140004645:	45 85 c0             	test   r8d,r8d
   140004648:	44 8d 4c 51 d0       	lea    r9d,[rcx+rdx*2-0x30]
   14000464d:	8d 51 d0             	lea    edx,[rcx-0x30]
   140004650:	41 0f 49 d1          	cmovns edx,r9d
   140004654:	41 89 16             	mov    DWORD PTR [r14],edx
   140004657:	4c 89 ee             	mov    rsi,r13
   14000465a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140004660:	84 c0                	test   al,al
   140004662:	0f 85 59 ff ff ff    	jne    1400045c1 <__mingw_pformat+0x111>
   140004668:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000466f:	00 
   140004670:	8b 8c 24 94 00 00 00 	mov    ecx,DWORD PTR [rsp+0x94]
   140004677:	89 c8                	mov    eax,ecx
   140004679:	48 81 c4 a8 00 00 00 	add    rsp,0xa8
   140004680:	5b                   	pop    rbx
   140004681:	5e                   	pop    rsi
   140004682:	5f                   	pop    rdi
   140004683:	5d                   	pop    rbp
   140004684:	41 5c                	pop    r12
   140004686:	41 5d                	pop    r13
   140004688:	41 5e                	pop    r14
   14000468a:	41 5f                	pop    r15
   14000468c:	c3                   	ret
   14000468d:	0f 1f 00             	nop    DWORD PTR [rax]
   140004690:	81 64 24 78 ff fe ff 	and    DWORD PTR [rsp+0x78],0xfffffeff
   140004697:	ff 
   140004698:	48 8d 5d 08          	lea    rbx,[rbp+0x8]
   14000469c:	41 83 fb 03          	cmp    r11d,0x3
   1400046a0:	0f 84 8b 08 00 00    	je     140004f31 <__mingw_pformat+0xa81>
   1400046a6:	41 83 fb 02          	cmp    r11d,0x2
   1400046aa:	0f 84 9f 07 00 00    	je     140004e4f <__mingw_pformat+0x99f>
   1400046b0:	8b 45 00             	mov    eax,DWORD PTR [rbp+0x0]
   1400046b3:	41 83 fb 01          	cmp    r11d,0x1
   1400046b7:	0f 84 f5 08 00 00    	je     140004fb2 <__mingw_pformat+0xb02>
   1400046bd:	89 c2                	mov    edx,eax
   1400046bf:	41 83 fb 05          	cmp    r11d,0x5
   1400046c3:	0f b6 c0             	movzx  eax,al
   1400046c6:	48 0f 45 c2          	cmovne rax,rdx
   1400046ca:	48 89 44 24 60       	mov    QWORD PTR [rsp+0x60],rax
   1400046cf:	83 f9 75             	cmp    ecx,0x75
   1400046d2:	0f 84 f9 07 00 00    	je     140004ed1 <__mingw_pformat+0xa21>
   1400046d8:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   1400046dd:	48 89 c2             	mov    rdx,rax
   1400046e0:	48 89 dd             	mov    rbp,rbx
   1400046e3:	4c 89 eb             	mov    rbx,r13
   1400046e6:	e8 b5 e6 ff ff       	call   140002da0 <__pformat_xint.isra.0>
   1400046eb:	e9 94 fe ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   1400046f0:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   1400046f4:	41 bb 03 00 00 00    	mov    r11d,0x3
   1400046fa:	4c 89 ee             	mov    rsi,r13
   1400046fd:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004703:	e9 58 ff ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004708:	81 4c 24 78 80 00 00 	or     DWORD PTR [rsp+0x78],0x80
   14000470f:	00 
   140004710:	48 8d 5d 08          	lea    rbx,[rbp+0x8]
   140004714:	41 83 fb 03          	cmp    r11d,0x3
   140004718:	0f 84 0a 08 00 00    	je     140004f28 <__mingw_pformat+0xa78>
   14000471e:	41 83 fb 02          	cmp    r11d,0x2
   140004722:	0f 84 1e 07 00 00    	je     140004e46 <__mingw_pformat+0x996>
   140004728:	8b 4d 00             	mov    ecx,DWORD PTR [rbp+0x0]
   14000472b:	41 83 fb 01          	cmp    r11d,0x1
   14000472f:	0f 84 74 08 00 00    	je     140004fa9 <__mingw_pformat+0xaf9>
   140004735:	48 63 c1             	movsxd rax,ecx
   140004738:	41 83 fb 05          	cmp    r11d,0x5
   14000473c:	48 0f be c9          	movsx  rcx,cl
   140004740:	48 0f 45 c8          	cmovne rcx,rax
   140004744:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   140004749:	48 89 dd             	mov    rbp,rbx
   14000474c:	4c 89 eb             	mov    rbx,r13
   14000474f:	e8 ac e1 ff ff       	call   140002900 <__pformat_int.isra.0>
   140004754:	e9 2b fe ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004759:	41 83 eb 02          	sub    r11d,0x2
   14000475d:	41 83 fb 01          	cmp    r11d,0x1
   140004761:	0f 87 66 06 00 00    	ja     140004dcd <__mingw_pformat+0x91d>
   140004767:	48 8b 5d 00          	mov    rbx,QWORD PTR [rbp+0x0]
   14000476b:	48 8d 05 96 5b 00 00 	lea    rax,[rip+0x5b96]        # 14000a308 <.rdata+0x8>
   140004772:	48 85 db             	test   rbx,rbx
   140004775:	48 0f 44 d8          	cmove  rbx,rax
   140004779:	8b 84 24 80 00 00 00 	mov    eax,DWORD PTR [rsp+0x80]
   140004780:	85 c0                	test   eax,eax
   140004782:	0f 88 1a 06 00 00    	js     140004da2 <__mingw_pformat+0x8f2>
   140004788:	89 c2                	mov    edx,eax
   14000478a:	48 89 d9             	mov    rcx,rbx
   14000478d:	e8 ce 38 00 00       	call   140008060 <wcsnlen>
   140004792:	48 89 d9             	mov    rcx,rbx
   140004795:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   14000479a:	89 c2                	mov    edx,eax
   14000479c:	48 83 c5 08          	add    rbp,0x8
   1400047a0:	e8 cb dd ff ff       	call   140002570 <__pformat_wputchars>
   1400047a5:	4c 89 eb             	mov    rbx,r13
   1400047a8:	e9 d7 fd ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   1400047ad:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   1400047b1:	4c 89 ee             	mov    rsi,r13
   1400047b4:	45 85 d2             	test   r10d,r10d
   1400047b7:	0f 85 a3 fe ff ff    	jne    140004660 <__mingw_pformat+0x1b0>
   1400047bd:	83 4c 24 78 40       	or     DWORD PTR [rsp+0x78],0x40
   1400047c2:	e9 99 fe ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   1400047c7:	48 63 84 24 94 00 00 	movsxd rax,DWORD PTR [rsp+0x94]
   1400047ce:	00 
   1400047cf:	48 8b 4d 00          	mov    rcx,QWORD PTR [rbp+0x0]
   1400047d3:	48 8d 55 08          	lea    rdx,[rbp+0x8]
   1400047d7:	41 83 fb 05          	cmp    r11d,0x5
   1400047db:	0f 84 08 07 00 00    	je     140004ee9 <__mingw_pformat+0xa39>
   1400047e1:	41 83 fb 01          	cmp    r11d,0x1
   1400047e5:	0f 84 4d 06 00 00    	je     140004e38 <__mingw_pformat+0x988>
   1400047eb:	41 83 fb 02          	cmp    r11d,0x2
   1400047ef:	74 0a                	je     1400047fb <__mingw_pformat+0x34b>
   1400047f1:	41 83 fb 03          	cmp    r11d,0x3
   1400047f5:	0f 84 b0 06 00 00    	je     140004eab <__mingw_pformat+0x9fb>
   1400047fb:	89 01                	mov    DWORD PTR [rcx],eax
   1400047fd:	e9 39 06 00 00       	jmp    140004e3b <__mingw_pformat+0x98b>
   140004802:	45 85 d2             	test   r10d,r10d
   140004805:	75 0a                	jne    140004811 <__mingw_pformat+0x361>
   140004807:	39 7c 24 78          	cmp    DWORD PTR [rsp+0x78],edi
   14000480b:	0f 84 5f 06 00 00    	je     140004e70 <__mingw_pformat+0x9c0>
   140004811:	48 8b 55 00          	mov    rdx,QWORD PTR [rbp+0x0]
   140004815:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   14000481a:	48 83 c5 08          	add    rbp,0x8
   14000481e:	4c 89 eb             	mov    rbx,r13
   140004821:	b9 78 00 00 00       	mov    ecx,0x78
   140004826:	e8 75 e5 ff ff       	call   140002da0 <__pformat_xint.isra.0>
   14000482b:	e9 54 fd ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004830:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004834:	83 4c 24 78 04       	or     DWORD PTR [rsp+0x78],0x4
   140004839:	4c 89 ee             	mov    rsi,r13
   14000483c:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004842:	e9 19 fe ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004847:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   14000484b:	83 c8 20             	or     eax,0x20
   14000484e:	89 44 24 78          	mov    DWORD PTR [rsp+0x78],eax
   140004852:	a8 04                	test   al,0x4
   140004854:	0f 84 19 03 00 00    	je     140004b73 <__mingw_pformat+0x6c3>
   14000485a:	48 8b 45 00          	mov    rax,QWORD PTR [rbp+0x0]
   14000485e:	db 28                	fld    TBYTE PTR [rax]
   140004860:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   140004864:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   140004869:	48 8d 4c 24 40       	lea    rcx,[rsp+0x40]
   14000486e:	48 83 c5 08          	add    rbp,0x8
   140004872:	4c 89 eb             	mov    rbx,r13
   140004875:	e8 06 f5 ff ff       	call   140003d80 <__pformat_float>
   14000487a:	e9 05 fd ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   14000487f:	c7 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],0xffffffff
   140004886:	ff ff ff ff 
   14000488a:	41 83 eb 02          	sub    r11d,0x2
   14000488e:	41 83 fb 01          	cmp    r11d,0x1
   140004892:	0f 86 42 04 00 00    	jbe    140004cda <__mingw_pformat+0x82a>
   140004898:	8b 45 00             	mov    eax,DWORD PTR [rbp+0x0]
   14000489b:	48 8d 4c 24 60       	lea    rcx,[rsp+0x60]
   1400048a0:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   1400048a5:	4c 89 eb             	mov    rbx,r13
   1400048a8:	ba 01 00 00 00       	mov    edx,0x1
   1400048ad:	48 83 c5 08          	add    rbp,0x8
   1400048b1:	88 44 24 60          	mov    BYTE PTR [rsp+0x60],al
   1400048b5:	e8 26 de ff ff       	call   1400026e0 <__pformat_putchars>
   1400048ba:	e9 c5 fc ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   1400048bf:	8b 54 24 78          	mov    edx,DWORD PTR [rsp+0x78]
   1400048c3:	48 8d 5d 08          	lea    rbx,[rbp+0x8]
   1400048c7:	83 ca 20             	or     edx,0x20
   1400048ca:	89 54 24 78          	mov    DWORD PTR [rsp+0x78],edx
   1400048ce:	f6 c2 04             	test   dl,0x4
   1400048d1:	0f 84 16 03 00 00    	je     140004bed <__mingw_pformat+0x73d>
   1400048d7:	48 8b 45 00          	mov    rax,QWORD PTR [rbp+0x0]
   1400048db:	44 8b 48 08          	mov    r9d,DWORD PTR [rax+0x8]
   1400048df:	4c 8b 00             	mov    r8,QWORD PTR [rax]
   1400048e2:	45 0f bf d1          	movsx  r10d,r9w
   1400048e6:	4c 89 c9             	mov    rcx,r9
   1400048e9:	4d 89 c1             	mov    r9,r8
   1400048ec:	49 c1 e8 20          	shr    r8,0x20
   1400048f0:	41 81 e0 ff ff ff 7f 	and    r8d,0x7fffffff
   1400048f7:	47 8d 1c 12          	lea    r11d,[r10+r10*1]
   1400048fb:	45 09 c8             	or     r8d,r9d
   1400048fe:	45 0f b7 db          	movzx  r11d,r11w
   140004902:	44 89 c0             	mov    eax,r8d
   140004905:	f7 d8                	neg    eax
   140004907:	44 09 c0             	or     eax,r8d
   14000490a:	c1 e8 1f             	shr    eax,0x1f
   14000490d:	44 09 d8             	or     eax,r11d
   140004910:	41 bb fe ff 00 00    	mov    r11d,0xfffe
   140004916:	41 29 c3             	sub    r11d,eax
   140004919:	41 c1 eb 10          	shr    r11d,0x10
   14000491d:	0f 85 8c 04 00 00    	jne    140004daf <__mingw_pformat+0x8ff>
   140004923:	66 85 c9             	test   cx,cx
   140004926:	0f 88 00 05 00 00    	js     140004e2c <__mingw_pformat+0x97c>
   14000492c:	66 81 e1 ff 7f       	and    cx,0x7fff
   140004931:	0f 84 c1 04 00 00    	je     140004df8 <__mingw_pformat+0x948>
   140004937:	66 81 f9 ff 7f       	cmp    cx,0x7fff
   14000493c:	75 09                	jne    140004947 <__mingw_pformat+0x497>
   14000493e:	45 85 c0             	test   r8d,r8d
   140004941:	0f 84 e3 06 00 00    	je     14000502a <__mingw_pformat+0xb7a>
   140004947:	66 81 e9 ff 3f       	sub    cx,0x3fff
   14000494c:	0f bf d1             	movsx  edx,cx
   14000494f:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   140004954:	4c 89 c9             	mov    rcx,r9
   140004957:	e8 94 f6 ff ff       	call   140003ff0 <__pformat_emit_xfloat.isra.0>
   14000495c:	e9 61 04 00 00       	jmp    140004dc2 <__mingw_pformat+0x912>
   140004961:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004965:	3c 6c                	cmp    al,0x6c
   140004967:	0f 84 89 05 00 00    	je     140004ef6 <__mingw_pformat+0xa46>
   14000496d:	4c 89 ee             	mov    rsi,r13
   140004970:	41 bb 02 00 00 00    	mov    r11d,0x2
   140004976:	41 ba 04 00 00 00    	mov    r10d,0x4
   14000497c:	e9 df fc ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004981:	b8 0d 00 00 00       	mov    eax,0xd
   140004986:	48 8d 5d 08          	lea    rbx,[rbp+0x8]
   14000498a:	4c 0f a3 d8          	bt     rax,r11
   14000498e:	48 8b 45 00          	mov    rax,QWORD PTR [rbp+0x0]
   140004992:	0f 82 d6 03 00 00    	jb     140004d6e <__mingw_pformat+0x8be>
   140004998:	48 85 c0             	test   rax,rax
   14000499b:	0f 84 f9 04 00 00    	je     140004e9a <__mingw_pformat+0x9ea>
   1400049a1:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   1400049a5:	48 85 c9             	test   rcx,rcx
   1400049a8:	0f 84 ec 04 00 00    	je     140004e9a <__mingw_pformat+0x9ea>
   1400049ae:	0f b7 10             	movzx  edx,WORD PTR [rax]
   1400049b1:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   1400049b6:	48 89 dd             	mov    rbp,rbx
   1400049b9:	4c 89 eb             	mov    rbx,r13
   1400049bc:	e8 1f dd ff ff       	call   1400026e0 <__pformat_putchars>
   1400049c1:	e9 be fb ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   1400049c6:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   1400049ca:	3c 68                	cmp    al,0x68
   1400049cc:	0f 84 3d 05 00 00    	je     140004f0f <__mingw_pformat+0xa5f>
   1400049d2:	4c 89 ee             	mov    rsi,r13
   1400049d5:	41 bb 01 00 00 00    	mov    r11d,0x1
   1400049db:	41 ba 04 00 00 00    	mov    r10d,0x4
   1400049e1:	e9 7a fc ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   1400049e6:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   1400049ea:	83 c8 20             	or     eax,0x20
   1400049ed:	89 44 24 78          	mov    DWORD PTR [rsp+0x78],eax
   1400049f1:	a8 04                	test   al,0x4
   1400049f3:	0f 84 92 01 00 00    	je     140004b8b <__mingw_pformat+0x6db>
   1400049f9:	48 8b 45 00          	mov    rax,QWORD PTR [rbp+0x0]
   1400049fd:	db 28                	fld    TBYTE PTR [rax]
   1400049ff:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   140004a03:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   140004a08:	48 8d 4c 24 40       	lea    rcx,[rsp+0x40]
   140004a0d:	48 83 c5 08          	add    rbp,0x8
   140004a11:	4c 89 eb             	mov    rbx,r13
   140004a14:	e8 47 f4 ff ff       	call   140003e60 <__pformat_gfloat>
   140004a19:	e9 66 fb ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004a1e:	44 89 f9             	mov    ecx,r15d
   140004a21:	4c 89 eb             	mov    rbx,r13
   140004a24:	e8 1f 37 00 00       	call   140008148 <strerror>
   140004a29:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   140004a2e:	48 89 c1             	mov    rcx,rax
   140004a31:	e8 ea dd ff ff       	call   140002820 <__pformat_puts>
   140004a36:	e9 49 fb ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004a3b:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004a3f:	4c 89 ee             	mov    rsi,r13
   140004a42:	45 85 d2             	test   r10d,r10d
   140004a45:	0f 85 15 fc ff ff    	jne    140004660 <__mingw_pformat+0x1b0>
   140004a4b:	81 4c 24 78 00 08 00 	or     DWORD PTR [rsp+0x78],0x800
   140004a52:	00 
   140004a53:	e9 08 fc ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004a58:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   140004a5c:	8b 9c 24 94 00 00 00 	mov    ebx,DWORD PTR [rsp+0x94]
   140004a63:	f6 c4 40             	test   ah,0x40
   140004a66:	75 09                	jne    140004a71 <__mingw_pformat+0x5c1>
   140004a68:	39 9c 24 98 00 00 00 	cmp    DWORD PTR [rsp+0x98],ebx
   140004a6f:	7e 15                	jle    140004a86 <__mingw_pformat+0x5d6>
   140004a71:	48 8b 54 24 70       	mov    rdx,QWORD PTR [rsp+0x70]
   140004a76:	f6 c4 20             	test   ah,0x20
   140004a79:	0f 85 1b 05 00 00    	jne    140004f9a <__mingw_pformat+0xaea>
   140004a7f:	48 63 c3             	movsxd rax,ebx
   140004a82:	c6 04 02 25          	mov    BYTE PTR [rdx+rax*1],0x25
   140004a86:	83 c3 01             	add    ebx,0x1
   140004a89:	89 9c 24 94 00 00 00 	mov    DWORD PTR [rsp+0x94],ebx
   140004a90:	4c 89 eb             	mov    rbx,r13
   140004a93:	e9 ec fa ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004a98:	45 85 d2             	test   r10d,r10d
   140004a9b:	0f 84 99 04 00 00    	je     140004f3a <__mingw_pformat+0xa8a>
   140004aa1:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004aa5:	e9 ad fb ff ff       	jmp    140004657 <__mingw_pformat+0x1a7>
   140004aaa:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004aae:	4d 85 f6             	test   r14,r14
   140004ab1:	74 58                	je     140004b0b <__mingw_pformat+0x65b>
   140004ab3:	41 f7 c2 fd ff ff ff 	test   r10d,0xfffffffd
   140004aba:	0f 85 27 03 00 00    	jne    140004de7 <__mingw_pformat+0x937>
   140004ac0:	8b 55 00             	mov    edx,DWORD PTR [rbp+0x0]
   140004ac3:	48 8d 4d 08          	lea    rcx,[rbp+0x8]
   140004ac7:	41 89 16             	mov    DWORD PTR [r14],edx
   140004aca:	85 d2                	test   edx,edx
   140004acc:	0f 88 e8 04 00 00    	js     140004fba <__mingw_pformat+0xb0a>
   140004ad2:	48 89 cd             	mov    rbp,rcx
   140004ad5:	4c 89 ee             	mov    rsi,r13
   140004ad8:	45 31 f6             	xor    r14d,r14d
   140004adb:	e9 80 fb ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004ae0:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004ae4:	4c 89 ee             	mov    rsi,r13
   140004ae7:	45 85 d2             	test   r10d,r10d
   140004aea:	0f 85 70 fb ff ff    	jne    140004660 <__mingw_pformat+0x1b0>
   140004af0:	81 4c 24 78 00 01 00 	or     DWORD PTR [rsp+0x78],0x100
   140004af7:	00 
   140004af8:	e9 63 fb ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004afd:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004b01:	41 83 fa 01          	cmp    r10d,0x1
   140004b05:	0f 86 a5 03 00 00    	jbe    140004eb0 <__mingw_pformat+0xa00>
   140004b0b:	4c 89 ee             	mov    rsi,r13
   140004b0e:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004b14:	e9 47 fb ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004b19:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   140004b1d:	a8 04                	test   al,0x4
   140004b1f:	0f 84 9e 01 00 00    	je     140004cc3 <__mingw_pformat+0x813>
   140004b25:	48 8b 45 00          	mov    rax,QWORD PTR [rbp+0x0]
   140004b29:	db 28                	fld    TBYTE PTR [rax]
   140004b2b:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   140004b2f:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   140004b34:	48 8d 4c 24 40       	lea    rcx,[rsp+0x40]
   140004b39:	48 83 c5 08          	add    rbp,0x8
   140004b3d:	4c 89 eb             	mov    rbx,r13
   140004b40:	e8 9b f1 ff ff       	call   140003ce0 <__pformat_efloat>
   140004b45:	e9 3a fa ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004b4a:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004b4e:	4c 89 ee             	mov    rsi,r13
   140004b51:	45 85 d2             	test   r10d,r10d
   140004b54:	0f 85 06 fb ff ff    	jne    140004660 <__mingw_pformat+0x1b0>
   140004b5a:	81 4c 24 78 00 04 00 	or     DWORD PTR [rsp+0x78],0x400
   140004b61:	00 
   140004b62:	e9 f9 fa ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004b67:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   140004b6b:	a8 04                	test   al,0x4
   140004b6d:	0f 85 e7 fc ff ff    	jne    14000485a <__mingw_pformat+0x3aa>
   140004b73:	dd 45 00             	fld    QWORD PTR [rbp+0x0]
   140004b76:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   140004b7a:	e9 e5 fc ff ff       	jmp    140004864 <__mingw_pformat+0x3b4>
   140004b7f:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   140004b83:	a8 04                	test   al,0x4
   140004b85:	0f 85 6e fe ff ff    	jne    1400049f9 <__mingw_pformat+0x549>
   140004b8b:	dd 45 00             	fld    QWORD PTR [rbp+0x0]
   140004b8e:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   140004b92:	e9 6c fe ff ff       	jmp    140004a03 <__mingw_pformat+0x553>
   140004b97:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004b9b:	3c 36                	cmp    al,0x36
   140004b9d:	0f 84 47 fa ff ff    	je     1400045ea <__mingw_pformat+0x13a>
   140004ba3:	3c 33                	cmp    al,0x33
   140004ba5:	0f 84 5d 02 00 00    	je     140004e08 <__mingw_pformat+0x958>
   140004bab:	4c 89 ee             	mov    rsi,r13
   140004bae:	41 bb 03 00 00 00    	mov    r11d,0x3
   140004bb4:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004bba:	e9 a1 fa ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004bbf:	45 85 d2             	test   r10d,r10d
   140004bc2:	0f 85 85 01 00 00    	jne    140004d4d <__mingw_pformat+0x89d>
   140004bc8:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004bcc:	81 4c 24 78 00 02 00 	or     DWORD PTR [rsp+0x78],0x200
   140004bd3:	00 
   140004bd4:	4c 89 ee             	mov    rsi,r13
   140004bd7:	e9 84 fa ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004bdc:	8b 54 24 78          	mov    edx,DWORD PTR [rsp+0x78]
   140004be0:	48 8d 5d 08          	lea    rbx,[rbp+0x8]
   140004be4:	f6 c2 04             	test   dl,0x4
   140004be7:	0f 85 ea fc ff ff    	jne    1400048d7 <__mingw_pformat+0x427>
   140004bed:	f2 0f 10 45 00       	movsd  xmm0,QWORD PTR [rbp+0x0]
   140004bf2:	66 48 0f 7e c1       	movq   rcx,xmm0
   140004bf7:	49 89 c8             	mov    r8,rcx
   140004bfa:	89 c8                	mov    eax,ecx
   140004bfc:	49 c1 e8 20          	shr    r8,0x20
   140004c00:	f7 d8                	neg    eax
   140004c02:	45 89 c1             	mov    r9d,r8d
   140004c05:	09 c8                	or     eax,ecx
   140004c07:	41 81 e1 ff ff ff 7f 	and    r9d,0x7fffffff
   140004c0e:	c1 e8 1f             	shr    eax,0x1f
   140004c11:	44 09 c8             	or     eax,r9d
   140004c14:	41 b9 00 00 f0 7f    	mov    r9d,0x7ff00000
   140004c1a:	41 39 c1             	cmp    r9d,eax
   140004c1d:	0f 88 8c 01 00 00    	js     140004daf <__mingw_pformat+0x8ff>
   140004c23:	f2 0f 11 44 24 20    	movsd  QWORD PTR [rsp+0x20],xmm0
   140004c29:	dd 44 24 20          	fld    QWORD PTR [rsp+0x20]
   140004c2d:	db 7c 24 20          	fstp   TBYTE PTR [rsp+0x20]
   140004c31:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   140004c36:	66 85 c0             	test   ax,ax
   140004c39:	79 07                	jns    140004c42 <__mingw_pformat+0x792>
   140004c3b:	80 ca 80             	or     dl,0x80
   140004c3e:	89 54 24 78          	mov    DWORD PTR [rsp+0x78],edx
   140004c42:	44 89 c2             	mov    edx,r8d
   140004c45:	41 81 e0 00 00 f0 7f 	and    r8d,0x7ff00000
   140004c4c:	81 e2 ff ff 0f 00    	and    edx,0xfffff
   140004c52:	41 81 f8 00 00 f0 7f 	cmp    r8d,0x7ff00000
   140004c59:	41 0f 95 c1          	setne  r9b
   140004c5d:	09 ca                	or     edx,ecx
   140004c5f:	0f 95 c1             	setne  cl
   140004c62:	41 08 c9             	or     r9b,cl
   140004c65:	0f 85 97 00 00 00    	jne    140004d02 <__mingw_pformat+0x852>
   140004c6b:	44 09 c2             	or     edx,r8d
   140004c6e:	0f 84 8e 00 00 00    	je     140004d02 <__mingw_pformat+0x852>
   140004c74:	89 c1                	mov    ecx,eax
   140004c76:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   140004c7b:	48 8d 15 98 56 00 00 	lea    rdx,[rip+0x5698]        # 14000a31a <.rdata+0x1a>
   140004c82:	81 e1 00 80 00 00    	and    ecx,0x8000
   140004c88:	e8 e3 db ff ff       	call   140002870 <__pformat_emit_inf_or_nan>
   140004c8d:	e9 30 01 00 00       	jmp    140004dc2 <__mingw_pformat+0x912>
   140004c92:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140004c98:	0f b6 46 01          	movzx  eax,BYTE PTR [rsi+0x1]
   140004c9c:	41 bb 02 00 00 00    	mov    r11d,0x2
   140004ca2:	4c 89 ee             	mov    rsi,r13
   140004ca5:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004cab:	e9 b0 f9 ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004cb0:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   140004cb4:	83 c8 20             	or     eax,0x20
   140004cb7:	89 44 24 78          	mov    DWORD PTR [rsp+0x78],eax
   140004cbb:	a8 04                	test   al,0x4
   140004cbd:	0f 85 62 fe ff ff    	jne    140004b25 <__mingw_pformat+0x675>
   140004cc3:	dd 45 00             	fld    QWORD PTR [rbp+0x0]
   140004cc6:	db 7c 24 40          	fstp   TBYTE PTR [rsp+0x40]
   140004cca:	e9 60 fe ff ff       	jmp    140004b2f <__mingw_pformat+0x67f>
   140004ccf:	c7 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],0xffffffff
   140004cd6:	ff ff ff ff 
   140004cda:	8b 45 00             	mov    eax,DWORD PTR [rbp+0x0]
   140004cdd:	48 8d 4c 24 60       	lea    rcx,[rsp+0x60]
   140004ce2:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   140004ce7:	4c 89 eb             	mov    rbx,r13
   140004cea:	ba 01 00 00 00       	mov    edx,0x1
   140004cef:	48 83 c5 08          	add    rbp,0x8
   140004cf3:	66 89 44 24 60       	mov    WORD PTR [rsp+0x60],ax
   140004cf8:	e8 73 d8 ff ff       	call   140002570 <__pformat_wputchars>
   140004cfd:	e9 82 f8 ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004d02:	4c 8b 44 24 20       	mov    r8,QWORD PTR [rsp+0x20]
   140004d07:	66 25 ff 7f          	and    ax,0x7fff
   140004d0b:	0f 84 4f 01 00 00    	je     140004e60 <__mingw_pformat+0x9b0>
   140004d11:	66 3d 00 3c          	cmp    ax,0x3c00
   140004d15:	0f 8f 3c 01 00 00    	jg     140004e57 <__mingw_pformat+0x9a7>
   140004d1b:	0f bf d0             	movsx  edx,ax
   140004d1e:	b9 01 3c 00 00       	mov    ecx,0x3c01
   140004d23:	29 d1                	sub    ecx,edx
   140004d25:	49 d3 e8             	shr    r8,cl
   140004d28:	01 c8                	add    eax,ecx
   140004d2a:	66 2d fc 3f          	sub    ax,0x3ffc
   140004d2e:	4c 89 c1             	mov    rcx,r8
   140004d31:	0f bf d0             	movsx  edx,ax
   140004d34:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   140004d39:	48 89 dd             	mov    rbp,rbx
   140004d3c:	48 c1 e9 03          	shr    rcx,0x3
   140004d40:	4c 89 eb             	mov    rbx,r13
   140004d43:	e8 a8 f2 ff ff       	call   140003ff0 <__pformat_emit_xfloat.isra.0>
   140004d48:	e9 37 f8 ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004d4d:	41 83 fa 04          	cmp    r10d,0x4
   140004d51:	0f 84 f8 02 00 00    	je     14000504f <__mingw_pformat+0xb9f>
   140004d57:	b9 30 00 00 00       	mov    ecx,0x30
   140004d5c:	41 83 fa 02          	cmp    r10d,0x2
   140004d60:	b8 03 00 00 00       	mov    eax,0x3
   140004d65:	44 0f 44 d0          	cmove  r10d,eax
   140004d69:	e9 c6 f8 ff ff       	jmp    140004634 <__mingw_pformat+0x184>
   140004d6e:	48 85 c0             	test   rax,rax
   140004d71:	0f 84 12 01 00 00    	je     140004e89 <__mingw_pformat+0x9d9>
   140004d77:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   140004d7b:	48 85 c9             	test   rcx,rcx
   140004d7e:	0f 84 05 01 00 00    	je     140004e89 <__mingw_pformat+0x9d9>
   140004d84:	0f b7 10             	movzx  edx,WORD PTR [rax]
   140004d87:	66 d1 ea             	shr    dx,1
   140004d8a:	0f b7 d2             	movzx  edx,dx
   140004d8d:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   140004d92:	48 89 dd             	mov    rbp,rbx
   140004d95:	4c 89 eb             	mov    rbx,r13
   140004d98:	e8 d3 d7 ff ff       	call   140002570 <__pformat_wputchars>
   140004d9d:	e9 e2 f7 ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004da2:	48 89 d9             	mov    rcx,rbx
   140004da5:	e8 ae 32 00 00       	call   140008058 <wcslen>
   140004daa:	e9 e3 f9 ff ff       	jmp    140004792 <__mingw_pformat+0x2e2>
   140004daf:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   140004db4:	48 8d 15 5b 55 00 00 	lea    rdx,[rip+0x555b]        # 14000a316 <.rdata+0x16>
   140004dbb:	31 c9                	xor    ecx,ecx
   140004dbd:	e8 ae da ff ff       	call   140002870 <__pformat_emit_inf_or_nan>
   140004dc2:	48 89 dd             	mov    rbp,rbx
   140004dc5:	4c 89 eb             	mov    rbx,r13
   140004dc8:	e9 b7 f7 ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004dcd:	48 8b 4d 00          	mov    rcx,QWORD PTR [rbp+0x0]
   140004dd1:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   140004dd6:	48 83 c5 08          	add    rbp,0x8
   140004dda:	4c 89 eb             	mov    rbx,r13
   140004ddd:	e8 3e da ff ff       	call   140002820 <__pformat_puts>
   140004de2:	e9 9d f7 ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004de7:	4c 89 ee             	mov    rsi,r13
   140004dea:	45 31 f6             	xor    r14d,r14d
   140004ded:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004df3:	e9 68 f8 ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004df8:	4d 85 c9             	test   r9,r9
   140004dfb:	b8 02 c0 ff ff       	mov    eax,0xffffc002
   140004e00:	0f 45 c8             	cmovne ecx,eax
   140004e03:	e9 44 fb ff ff       	jmp    14000494c <__mingw_pformat+0x49c>
   140004e08:	80 7e 02 32          	cmp    BYTE PTR [rsi+0x2],0x32
   140004e0c:	0f 84 e0 01 00 00    	je     140004ff2 <__mingw_pformat+0xb42>
   140004e12:	4c 8d 6e 02          	lea    r13,[rsi+0x2]
   140004e16:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004e1c:	41 bb 03 00 00 00    	mov    r11d,0x3
   140004e22:	b9 33 00 00 00       	mov    ecx,0x33
   140004e27:	e9 e4 f7 ff ff       	jmp    140004610 <__mingw_pformat+0x160>
   140004e2c:	80 ca 80             	or     dl,0x80
   140004e2f:	89 54 24 78          	mov    DWORD PTR [rsp+0x78],edx
   140004e33:	e9 f4 fa ff ff       	jmp    14000492c <__mingw_pformat+0x47c>
   140004e38:	66 89 01             	mov    WORD PTR [rcx],ax
   140004e3b:	48 89 d5             	mov    rbp,rdx
   140004e3e:	4c 89 eb             	mov    rbx,r13
   140004e41:	e9 3e f7 ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004e46:	48 63 4d 00          	movsxd rcx,DWORD PTR [rbp+0x0]
   140004e4a:	e9 f5 f8 ff ff       	jmp    140004744 <__mingw_pformat+0x294>
   140004e4f:	8b 45 00             	mov    eax,DWORD PTR [rbp+0x0]
   140004e52:	e9 73 f8 ff ff       	jmp    1400046ca <__mingw_pformat+0x21a>
   140004e57:	66 85 c0             	test   ax,ax
   140004e5a:	0f 85 ca fe ff ff    	jne    140004d2a <__mingw_pformat+0x87a>
   140004e60:	4d 85 c0             	test   r8,r8
   140004e63:	ba 05 fc ff ff       	mov    edx,0xfffffc05
   140004e68:	0f 45 c2             	cmovne eax,edx
   140004e6b:	e9 be fe ff ff       	jmp    140004d2e <__mingw_pformat+0x87e>
   140004e70:	c7 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],0x10
   140004e77:	10 00 00 00 
   140004e7b:	89 f8                	mov    eax,edi
   140004e7d:	80 cc 02             	or     ah,0x2
   140004e80:	89 44 24 78          	mov    DWORD PTR [rsp+0x78],eax
   140004e84:	e9 88 f9 ff ff       	jmp    140004811 <__mingw_pformat+0x361>
   140004e89:	48 8d 0d 78 54 00 00 	lea    rcx,[rip+0x5478]        # 14000a308 <.rdata+0x8>
   140004e90:	ba 06 00 00 00       	mov    edx,0x6
   140004e95:	e9 f3 fe ff ff       	jmp    140004d8d <__mingw_pformat+0x8dd>
   140004e9a:	48 8d 0d 5f 54 00 00 	lea    rcx,[rip+0x545f]        # 14000a300 <.rdata>
   140004ea1:	ba 06 00 00 00       	mov    edx,0x6
   140004ea6:	e9 06 fb ff ff       	jmp    1400049b1 <__mingw_pformat+0x501>
   140004eab:	48 89 01             	mov    QWORD PTR [rcx],rax
   140004eae:	eb 8b                	jmp    140004e3b <__mingw_pformat+0x98b>
   140004eb0:	c7 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],0x0
   140004eb7:	00 00 00 00 
   140004ebb:	4c 89 ee             	mov    rsi,r13
   140004ebe:	4c 8d b4 24 80 00 00 	lea    r14,[rsp+0x80]
   140004ec5:	00 
   140004ec6:	41 ba 02 00 00 00    	mov    r10d,0x2
   140004ecc:	e9 8f f7 ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004ed1:	48 8d 54 24 70       	lea    rdx,[rsp+0x70]
   140004ed6:	48 89 c1             	mov    rcx,rax
   140004ed9:	48 89 dd             	mov    rbp,rbx
   140004edc:	4c 89 eb             	mov    rbx,r13
   140004edf:	e8 1c da ff ff       	call   140002900 <__pformat_int.isra.0>
   140004ee4:	e9 9b f6 ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004ee9:	88 01                	mov    BYTE PTR [rcx],al
   140004eeb:	48 89 d5             	mov    rbp,rdx
   140004eee:	4c 89 eb             	mov    rbx,r13
   140004ef1:	e9 8e f6 ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   140004ef6:	0f b6 46 02          	movzx  eax,BYTE PTR [rsi+0x2]
   140004efa:	41 bb 03 00 00 00    	mov    r11d,0x3
   140004f00:	48 83 c6 02          	add    rsi,0x2
   140004f04:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004f0a:	e9 51 f7 ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004f0f:	0f b6 46 02          	movzx  eax,BYTE PTR [rsi+0x2]
   140004f13:	41 bb 05 00 00 00    	mov    r11d,0x5
   140004f19:	48 83 c6 02          	add    rsi,0x2
   140004f1d:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004f23:	e9 38 f7 ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004f28:	48 8b 4d 00          	mov    rcx,QWORD PTR [rbp+0x0]
   140004f2c:	e9 13 f8 ff ff       	jmp    140004744 <__mingw_pformat+0x294>
   140004f31:	48 8b 45 00          	mov    rax,QWORD PTR [rbp+0x0]
   140004f35:	e9 90 f7 ff ff       	jmp    1400046ca <__mingw_pformat+0x21a>
   140004f3a:	44 89 54 24 3c       	mov    DWORD PTR [rsp+0x3c],r10d
   140004f3f:	44 89 5c 24 20       	mov    DWORD PTR [rsp+0x20],r11d
   140004f44:	81 4c 24 78 00 10 00 	or     DWORD PTR [rsp+0x78],0x1000
   140004f4b:	00 
   140004f4c:	48 c7 44 24 60 00 00 	mov    QWORD PTR [rsp+0x60],0x0
   140004f53:	00 00 
   140004f55:	e8 1e 32 00 00       	call   140008178 <localeconv>
   140004f5a:	48 8d 4c 24 5e       	lea    rcx,[rsp+0x5e]
   140004f5f:	4c 8d 4c 24 60       	lea    r9,[rsp+0x60]
   140004f64:	41 b8 10 00 00 00    	mov    r8d,0x10
   140004f6a:	48 8b 50 08          	mov    rdx,QWORD PTR [rax+0x8]
   140004f6e:	e8 5d 32 00 00       	call   1400081d0 <mbrtowc>
   140004f73:	44 8b 5c 24 20       	mov    r11d,DWORD PTR [rsp+0x20]
   140004f78:	44 8b 54 24 3c       	mov    r10d,DWORD PTR [rsp+0x3c]
   140004f7d:	85 c0                	test   eax,eax
   140004f7f:	7e 0d                	jle    140004f8e <__mingw_pformat+0xade>
   140004f81:	0f b7 54 24 5e       	movzx  edx,WORD PTR [rsp+0x5e]
   140004f86:	66 89 94 24 90 00 00 	mov    WORD PTR [rsp+0x90],dx
   140004f8d:	00 
   140004f8e:	89 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],eax
   140004f95:	e9 07 fb ff ff       	jmp    140004aa1 <__mingw_pformat+0x5f1>
   140004f9a:	b9 25 00 00 00       	mov    ecx,0x25
   140004f9f:	e8 04 31 00 00       	call   1400080a8 <fputc>
   140004fa4:	e9 dd fa ff ff       	jmp    140004a86 <__mingw_pformat+0x5d6>
   140004fa9:	48 0f bf c9          	movsx  rcx,cx
   140004fad:	e9 92 f7 ff ff       	jmp    140004744 <__mingw_pformat+0x294>
   140004fb2:	0f b7 c0             	movzx  eax,ax
   140004fb5:	e9 10 f7 ff ff       	jmp    1400046ca <__mingw_pformat+0x21a>
   140004fba:	45 85 d2             	test   r10d,r10d
   140004fbd:	75 4c                	jne    14000500b <__mingw_pformat+0xb5b>
   140004fbf:	f7 5c 24 7c          	neg    DWORD PTR [rsp+0x7c]
   140004fc3:	48 89 cd             	mov    rbp,rcx
   140004fc6:	4c 89 ee             	mov    rsi,r13
   140004fc9:	45 31 f6             	xor    r14d,r14d
   140004fcc:	81 4c 24 78 00 04 00 	or     DWORD PTR [rsp+0x78],0x400
   140004fd3:	00 
   140004fd4:	e9 87 f6 ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004fd9:	0f b6 46 03          	movzx  eax,BYTE PTR [rsi+0x3]
   140004fdd:	41 bb 03 00 00 00    	mov    r11d,0x3
   140004fe3:	48 83 c6 03          	add    rsi,0x3
   140004fe7:	41 ba 04 00 00 00    	mov    r10d,0x4
   140004fed:	e9 6e f6 ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   140004ff2:	0f b6 46 03          	movzx  eax,BYTE PTR [rsi+0x3]
   140004ff6:	41 bb 02 00 00 00    	mov    r11d,0x2
   140004ffc:	48 83 c6 03          	add    rsi,0x3
   140005000:	41 ba 04 00 00 00    	mov    r10d,0x4
   140005006:	e9 55 f6 ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   14000500b:	48 89 cd             	mov    rbp,rcx
   14000500e:	4c 89 ee             	mov    rsi,r13
   140005011:	45 31 f6             	xor    r14d,r14d
   140005014:	41 ba 02 00 00 00    	mov    r10d,0x2
   14000501a:	c7 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],0xffffffff
   140005021:	ff ff ff ff 
   140005025:	e9 36 f6 ff ff       	jmp    140004660 <__mingw_pformat+0x1b0>
   14000502a:	44 89 d1             	mov    ecx,r10d
   14000502d:	4c 8d 44 24 70       	lea    r8,[rsp+0x70]
   140005032:	48 8d 15 e1 52 00 00 	lea    rdx,[rip+0x52e1]        # 14000a31a <.rdata+0x1a>
   140005039:	48 89 dd             	mov    rbp,rbx
   14000503c:	81 e1 00 80 00 00    	and    ecx,0x8000
   140005042:	4c 89 eb             	mov    rbx,r13
   140005045:	e8 26 d8 ff ff       	call   140002870 <__pformat_emit_inf_or_nan>
   14000504a:	e9 35 f5 ff ff       	jmp    140004584 <__mingw_pformat+0xd4>
   14000504f:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   140005053:	8b b4 24 94 00 00 00 	mov    esi,DWORD PTR [rsp+0x94]
   14000505a:	f6 c4 40             	test   ah,0x40
   14000505d:	75 0d                	jne    14000506c <__mingw_pformat+0xbbc>
   14000505f:	39 b4 24 98 00 00 00 	cmp    DWORD PTR [rsp+0x98],esi
   140005066:	0f 8e 0e f5 ff ff    	jle    14000457a <__mingw_pformat+0xca>
   14000506c:	48 8b 54 24 70       	mov    rdx,QWORD PTR [rsp+0x70]
   140005071:	f6 c4 20             	test   ah,0x20
   140005074:	75 0c                	jne    140005082 <__mingw_pformat+0xbd2>
   140005076:	48 63 c6             	movsxd rax,esi
   140005079:	c6 04 02 25          	mov    BYTE PTR [rdx+rax*1],0x25
   14000507d:	e9 f8 f4 ff ff       	jmp    14000457a <__mingw_pformat+0xca>
   140005082:	b9 25 00 00 00       	mov    ecx,0x25
   140005087:	e8 1c 30 00 00       	call   1400080a8 <fputc>
   14000508c:	e9 e9 f4 ff ff       	jmp    14000457a <__mingw_pformat+0xca>
   140005091:	90                   	nop
   140005092:	90                   	nop
   140005093:	90                   	nop
   140005094:	90                   	nop
   140005095:	90                   	nop
   140005096:	90                   	nop
   140005097:	90                   	nop
   140005098:	90                   	nop
   140005099:	90                   	nop
   14000509a:	90                   	nop
   14000509b:	90                   	nop
   14000509c:	90                   	nop
   14000509d:	90                   	nop
   14000509e:	90                   	nop
   14000509f:	90                   	nop
   1400050a0:	90                   	nop
   1400050a1:	90                   	nop
   1400050a2:	90                   	nop
   1400050a3:	90                   	nop
   1400050a4:	90                   	nop
   1400050a5:	90                   	nop
   1400050a6:	90                   	nop
   1400050a7:	90                   	nop
   1400050a8:	90                   	nop
   1400050a9:	90                   	nop
   1400050aa:	90                   	nop
   1400050ab:	90                   	nop
   1400050ac:	90                   	nop
   1400050ad:	90                   	nop
   1400050ae:	90                   	nop
   1400050af:	90                   	nop
   1400050b0:	90                   	nop
   1400050b1:	90                   	nop
   1400050b2:	90                   	nop
   1400050b3:	90                   	nop
   1400050b4:	90                   	nop
   1400050b5:	90                   	nop
   1400050b6:	90                   	nop
   1400050b7:	90                   	nop
   1400050b8:	90                   	nop
   1400050b9:	90                   	nop
   1400050ba:	90                   	nop
   1400050bb:	90                   	nop
   1400050bc:	90                   	nop
   1400050bd:	90                   	nop
   1400050be:	90                   	nop
   1400050bf:	90                   	nop

00000001400050c0 <__rv_alloc_D2A>:
   1400050c0:	53                   	push   rbx
   1400050c1:	48 83 ec 20          	sub    rsp,0x20
   1400050c5:	31 db                	xor    ebx,ebx
   1400050c7:	83 f9 1b             	cmp    ecx,0x1b
   1400050ca:	7e 20                	jle    1400050ec <__rv_alloc_D2A+0x2c>
   1400050cc:	b8 04 00 00 00       	mov    eax,0x4
   1400050d1:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400050d5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400050dc:	00 00 00 00 
   1400050e0:	01 c0                	add    eax,eax
   1400050e2:	83 c3 01             	add    ebx,0x1
   1400050e5:	8d 50 17             	lea    edx,[rax+0x17]
   1400050e8:	39 ca                	cmp    edx,ecx
   1400050ea:	7c f4                	jl     1400050e0 <__rv_alloc_D2A+0x20>
   1400050ec:	89 d9                	mov    ecx,ebx
   1400050ee:	e8 cd 20 00 00       	call   1400071c0 <__Balloc_D2A>
   1400050f3:	89 18                	mov    DWORD PTR [rax],ebx
   1400050f5:	48 83 c0 04          	add    rax,0x4
   1400050f9:	48 83 c4 20          	add    rsp,0x20
   1400050fd:	5b                   	pop    rbx
   1400050fe:	c3                   	ret
   1400050ff:	90                   	nop

0000000140005100 <__nrv_alloc_D2A>:
   140005100:	57                   	push   rdi
   140005101:	56                   	push   rsi
   140005102:	53                   	push   rbx
   140005103:	48 83 ec 20          	sub    rsp,0x20
   140005107:	48 89 cb             	mov    rbx,rcx
   14000510a:	48 89 d7             	mov    rdi,rdx
   14000510d:	41 83 f8 1b          	cmp    r8d,0x1b
   140005111:	7e 75                	jle    140005188 <__nrv_alloc_D2A+0x88>
   140005113:	b8 04 00 00 00       	mov    eax,0x4
   140005118:	31 f6                	xor    esi,esi
   14000511a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140005120:	01 c0                	add    eax,eax
   140005122:	83 c6 01             	add    esi,0x1
   140005125:	8d 50 17             	lea    edx,[rax+0x17]
   140005128:	41 39 d0             	cmp    r8d,edx
   14000512b:	7f f3                	jg     140005120 <__nrv_alloc_D2A+0x20>
   14000512d:	89 f1                	mov    ecx,esi
   14000512f:	e8 8c 20 00 00       	call   1400071c0 <__Balloc_D2A>
   140005134:	89 30                	mov    DWORD PTR [rax],esi
   140005136:	0f b6 13             	movzx  edx,BYTE PTR [rbx]
   140005139:	4c 8d 40 04          	lea    r8,[rax+0x4]
   14000513d:	88 50 04             	mov    BYTE PTR [rax+0x4],dl
   140005140:	84 d2                	test   dl,dl
   140005142:	74 4c                	je     140005190 <__nrv_alloc_D2A+0x90>
   140005144:	48 8d 4b 01          	lea    rcx,[rbx+0x1]
   140005148:	4c 89 c0             	mov    rax,r8
   14000514b:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140005152:	00 00 00 
   140005155:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000515c:	00 00 00 00 
   140005160:	0f b6 11             	movzx  edx,BYTE PTR [rcx]
   140005163:	48 83 c0 01          	add    rax,0x1
   140005167:	48 83 c1 01          	add    rcx,0x1
   14000516b:	88 10                	mov    BYTE PTR [rax],dl
   14000516d:	84 d2                	test   dl,dl
   14000516f:	75 ef                	jne    140005160 <__nrv_alloc_D2A+0x60>
   140005171:	48 85 ff             	test   rdi,rdi
   140005174:	74 03                	je     140005179 <__nrv_alloc_D2A+0x79>
   140005176:	48 89 07             	mov    QWORD PTR [rdi],rax
   140005179:	4c 89 c0             	mov    rax,r8
   14000517c:	48 83 c4 20          	add    rsp,0x20
   140005180:	5b                   	pop    rbx
   140005181:	5e                   	pop    rsi
   140005182:	5f                   	pop    rdi
   140005183:	c3                   	ret
   140005184:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005188:	31 f6                	xor    esi,esi
   14000518a:	eb a1                	jmp    14000512d <__nrv_alloc_D2A+0x2d>
   14000518c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005190:	4c 89 c0             	mov    rax,r8
   140005193:	eb dc                	jmp    140005171 <__nrv_alloc_D2A+0x71>
   140005195:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000519c:	00 00 00 00 

00000001400051a0 <__freedtoa>:
   1400051a0:	ba 01 00 00 00       	mov    edx,0x1
   1400051a5:	48 89 c8             	mov    rax,rcx
   1400051a8:	8b 49 fc             	mov    ecx,DWORD PTR [rcx-0x4]
   1400051ab:	d3 e2                	shl    edx,cl
   1400051ad:	89 48 04             	mov    DWORD PTR [rax+0x4],ecx
   1400051b0:	48 8d 48 fc          	lea    rcx,[rax-0x4]
   1400051b4:	89 50 08             	mov    DWORD PTR [rax+0x8],edx
   1400051b7:	e9 04 21 00 00       	jmp    1400072c0 <__Bfree_D2A>
   1400051bc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

00000001400051c0 <__quorem_D2A>:
   1400051c0:	41 57                	push   r15
   1400051c2:	41 56                	push   r14
   1400051c4:	41 55                	push   r13
   1400051c6:	41 54                	push   r12
   1400051c8:	55                   	push   rbp
   1400051c9:	57                   	push   rdi
   1400051ca:	56                   	push   rsi
   1400051cb:	53                   	push   rbx
   1400051cc:	48 83 ec 38          	sub    rsp,0x38
   1400051d0:	31 c0                	xor    eax,eax
   1400051d2:	8b 72 14             	mov    esi,DWORD PTR [rdx+0x14]
   1400051d5:	49 89 cc             	mov    r12,rcx
   1400051d8:	49 89 d3             	mov    r11,rdx
   1400051db:	39 71 14             	cmp    DWORD PTR [rcx+0x14],esi
   1400051de:	0f 8c 37 01 00 00    	jl     14000531b <__quorem_D2A+0x15b>
   1400051e4:	83 ee 01             	sub    esi,0x1
   1400051e7:	48 8d 5a 18          	lea    rbx,[rdx+0x18]
   1400051eb:	48 8d 69 18          	lea    rbp,[rcx+0x18]
   1400051ef:	31 d2                	xor    edx,edx
   1400051f1:	4c 63 d6             	movsxd r10,esi
   1400051f4:	49 c1 e2 02          	shl    r10,0x2
   1400051f8:	4a 8d 3c 13          	lea    rdi,[rbx+r10*1]
   1400051fc:	49 01 ea             	add    r10,rbp
   1400051ff:	8b 07                	mov    eax,DWORD PTR [rdi]
   140005201:	45 8b 02             	mov    r8d,DWORD PTR [r10]
   140005204:	8d 48 01             	lea    ecx,[rax+0x1]
   140005207:	44 89 c0             	mov    eax,r8d
   14000520a:	f7 f1                	div    ecx
   14000520c:	89 44 24 2c          	mov    DWORD PTR [rsp+0x2c],eax
   140005210:	41 89 c5             	mov    r13d,eax
   140005213:	41 39 c8             	cmp    r8d,ecx
   140005216:	72 6e                	jb     140005286 <__quorem_D2A+0xc6>
   140005218:	41 89 c7             	mov    r15d,eax
   14000521b:	49 89 d9             	mov    r9,rbx
   14000521e:	49 89 e8             	mov    r8,rbp
   140005221:	45 31 f6             	xor    r14d,r14d
   140005224:	31 c9                	xor    ecx,ecx
   140005226:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   14000522a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140005231:	00 00 00 00 
   140005235:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000523c:	00 00 00 00 
   140005240:	41 8b 01             	mov    eax,DWORD PTR [r9]
   140005243:	41 8b 10             	mov    edx,DWORD PTR [r8]
   140005246:	49 83 c1 04          	add    r9,0x4
   14000524a:	49 83 c0 04          	add    r8,0x4
   14000524e:	49 0f af c7          	imul   rax,r15
   140005252:	4c 01 f0             	add    rax,r14
   140005255:	49 89 c6             	mov    r14,rax
   140005258:	89 c0                	mov    eax,eax
   14000525a:	48 29 c2             	sub    rdx,rax
   14000525d:	49 c1 ee 20          	shr    r14,0x20
   140005261:	48 89 d0             	mov    rax,rdx
   140005264:	48 29 c8             	sub    rax,rcx
   140005267:	48 89 c1             	mov    rcx,rax
   14000526a:	41 89 40 fc          	mov    DWORD PTR [r8-0x4],eax
   14000526e:	48 c1 e9 20          	shr    rcx,0x20
   140005272:	83 e1 01             	and    ecx,0x1
   140005275:	4c 39 cf             	cmp    rdi,r9
   140005278:	73 c6                	jae    140005240 <__quorem_D2A+0x80>
   14000527a:	45 8b 0a             	mov    r9d,DWORD PTR [r10]
   14000527d:	45 85 c9             	test   r9d,r9d
   140005280:	0f 84 c5 00 00 00    	je     14000534b <__quorem_D2A+0x18b>
   140005286:	4c 89 da             	mov    rdx,r11
   140005289:	4c 89 e1             	mov    rcx,r12
   14000528c:	e8 ef 26 00 00       	call   140007980 <__cmp_D2A>
   140005291:	85 c0                	test   eax,eax
   140005293:	0f 88 7e 00 00 00    	js     140005317 <__quorem_D2A+0x157>
   140005299:	41 8d 45 01          	lea    eax,[r13+0x1]
   14000529d:	48 89 e9             	mov    rcx,rbp
   1400052a0:	31 d2                	xor    edx,edx
   1400052a2:	89 44 24 2c          	mov    DWORD PTR [rsp+0x2c],eax
   1400052a6:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400052aa:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400052b1:	00 00 00 00 
   1400052b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400052bc:	00 00 00 00 
   1400052c0:	8b 01                	mov    eax,DWORD PTR [rcx]
   1400052c2:	44 8b 03             	mov    r8d,DWORD PTR [rbx]
   1400052c5:	48 83 c3 04          	add    rbx,0x4
   1400052c9:	48 83 c1 04          	add    rcx,0x4
   1400052cd:	4c 29 c0             	sub    rax,r8
   1400052d0:	48 29 d0             	sub    rax,rdx
   1400052d3:	48 89 c2             	mov    rdx,rax
   1400052d6:	89 41 fc             	mov    DWORD PTR [rcx-0x4],eax
   1400052d9:	48 c1 ea 20          	shr    rdx,0x20
   1400052dd:	83 e2 01             	and    edx,0x1
   1400052e0:	48 39 df             	cmp    rdi,rbx
   1400052e3:	73 db                	jae    1400052c0 <__quorem_D2A+0x100>
   1400052e5:	48 63 c6             	movsxd rax,esi
   1400052e8:	8b 4c 85 00          	mov    ecx,DWORD PTR [rbp+rax*4+0x0]
   1400052ec:	85 c9                	test   ecx,ecx
   1400052ee:	75 27                	jne    140005317 <__quorem_D2A+0x157>
   1400052f0:	48 8d 44 85 fc       	lea    rax,[rbp+rax*4-0x4]
   1400052f5:	48 39 c5             	cmp    rbp,rax
   1400052f8:	72 12                	jb     14000530c <__quorem_D2A+0x14c>
   1400052fa:	eb 16                	jmp    140005312 <__quorem_D2A+0x152>
   1400052fc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005300:	48 83 e8 04          	sub    rax,0x4
   140005304:	83 ee 01             	sub    esi,0x1
   140005307:	48 39 c5             	cmp    rbp,rax
   14000530a:	73 06                	jae    140005312 <__quorem_D2A+0x152>
   14000530c:	8b 10                	mov    edx,DWORD PTR [rax]
   14000530e:	85 d2                	test   edx,edx
   140005310:	74 ee                	je     140005300 <__quorem_D2A+0x140>
   140005312:	41 89 74 24 14       	mov    DWORD PTR [r12+0x14],esi
   140005317:	8b 44 24 2c          	mov    eax,DWORD PTR [rsp+0x2c]
   14000531b:	48 83 c4 38          	add    rsp,0x38
   14000531f:	5b                   	pop    rbx
   140005320:	5e                   	pop    rsi
   140005321:	5f                   	pop    rdi
   140005322:	5d                   	pop    rbp
   140005323:	41 5c                	pop    r12
   140005325:	41 5d                	pop    r13
   140005327:	41 5e                	pop    r14
   140005329:	41 5f                	pop    r15
   14000532b:	c3                   	ret
   14000532c:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140005333:	00 00 
   140005335:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000533c:	00 00 00 00 
   140005340:	45 8b 02             	mov    r8d,DWORD PTR [r10]
   140005343:	45 85 c0             	test   r8d,r8d
   140005346:	75 0c                	jne    140005354 <__quorem_D2A+0x194>
   140005348:	83 ee 01             	sub    esi,0x1
   14000534b:	49 83 ea 04          	sub    r10,0x4
   14000534f:	4c 39 d5             	cmp    rbp,r10
   140005352:	72 ec                	jb     140005340 <__quorem_D2A+0x180>
   140005354:	41 89 74 24 14       	mov    DWORD PTR [r12+0x14],esi
   140005359:	4c 89 da             	mov    rdx,r11
   14000535c:	4c 89 e1             	mov    rcx,r12
   14000535f:	e8 1c 26 00 00       	call   140007980 <__cmp_D2A>
   140005364:	85 c0                	test   eax,eax
   140005366:	0f 89 2d ff ff ff    	jns    140005299 <__quorem_D2A+0xd9>
   14000536c:	eb a9                	jmp    140005317 <__quorem_D2A+0x157>
   14000536e:	90                   	nop
   14000536f:	90                   	nop
   140005370:	90                   	nop
   140005371:	90                   	nop
   140005372:	90                   	nop
   140005373:	90                   	nop
   140005374:	90                   	nop
   140005375:	90                   	nop
   140005376:	90                   	nop
   140005377:	90                   	nop
   140005378:	90                   	nop
   140005379:	90                   	nop
   14000537a:	90                   	nop
   14000537b:	90                   	nop
   14000537c:	90                   	nop
   14000537d:	90                   	nop
   14000537e:	90                   	nop
   14000537f:	90                   	nop

0000000140005380 <__gdtoa>:
   140005380:	41 57                	push   r15
   140005382:	41 56                	push   r14
   140005384:	41 55                	push   r13
   140005386:	41 54                	push   r12
   140005388:	55                   	push   rbp
   140005389:	57                   	push   rdi
   14000538a:	56                   	push   rsi
   14000538b:	53                   	push   rbx
   14000538c:	48 81 ec b8 00 00 00 	sub    rsp,0xb8
   140005393:	8b 84 24 28 01 00 00 	mov    eax,DWORD PTR [rsp+0x128]
   14000539a:	8b bc 24 20 01 00 00 	mov    edi,DWORD PTR [rsp+0x120]
   1400053a1:	4c 8b ac 24 30 01 00 	mov    r13,QWORD PTR [rsp+0x130]
   1400053a8:	00 
   1400053a9:	4c 8b b4 24 38 01 00 	mov    r14,QWORD PTR [rsp+0x138]
   1400053b0:	00 
   1400053b1:	4d 89 cc             	mov    r12,r9
   1400053b4:	45 8b 09             	mov    r9d,DWORD PTR [r9]
   1400053b7:	89 44 24 30          	mov    DWORD PTR [rsp+0x30],eax
   1400053bb:	4c 89 c5             	mov    rbp,r8
   1400053be:	48 89 4c 24 38       	mov    QWORD PTR [rsp+0x38],rcx
   1400053c3:	44 89 c8             	mov    eax,r9d
   1400053c6:	89 54 24 28          	mov    DWORD PTR [rsp+0x28],edx
   1400053ca:	83 e0 cf             	and    eax,0xffffffcf
   1400053cd:	41 89 04 24          	mov    DWORD PTR [r12],eax
   1400053d1:	44 89 c8             	mov    eax,r9d
   1400053d4:	83 e0 07             	and    eax,0x7
   1400053d7:	83 f8 03             	cmp    eax,0x3
   1400053da:	0f 84 00 03 00 00    	je     1400056e0 <__gdtoa+0x360>
   1400053e0:	44 89 cb             	mov    ebx,r9d
   1400053e3:	83 e3 04             	and    ebx,0x4
   1400053e6:	89 5c 24 40          	mov    DWORD PTR [rsp+0x40],ebx
   1400053ea:	0f 85 70 02 00 00    	jne    140005660 <__gdtoa+0x2e0>
   1400053f0:	85 c0                	test   eax,eax
   1400053f2:	0f 84 b0 02 00 00    	je     1400056a8 <__gdtoa+0x328>
   1400053f8:	44 8b 11             	mov    r10d,DWORD PTR [rcx]
   1400053fb:	b8 20 00 00 00       	mov    eax,0x20
   140005400:	31 c9                	xor    ecx,ecx
   140005402:	41 83 fa 20          	cmp    r10d,0x20
   140005406:	7e 12                	jle    14000541a <__gdtoa+0x9a>
   140005408:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000540f:	00 
   140005410:	01 c0                	add    eax,eax
   140005412:	83 c1 01             	add    ecx,0x1
   140005415:	41 39 c2             	cmp    r10d,eax
   140005418:	7f f6                	jg     140005410 <__gdtoa+0x90>
   14000541a:	44 89 54 24 60       	mov    DWORD PTR [rsp+0x60],r10d
   14000541f:	44 89 4c 24 4c       	mov    DWORD PTR [rsp+0x4c],r9d
   140005424:	e8 97 1d 00 00       	call   1400071c0 <__Balloc_D2A>
   140005429:	44 8b 54 24 60       	mov    r10d,DWORD PTR [rsp+0x60]
   14000542e:	44 8b 4c 24 4c       	mov    r9d,DWORD PTR [rsp+0x4c]
   140005433:	48 89 c3             	mov    rbx,rax
   140005436:	48 8d 50 18          	lea    rdx,[rax+0x18]
   14000543a:	48 89 e8             	mov    rax,rbp
   14000543d:	41 8d 4a ff          	lea    ecx,[r10-0x1]
   140005441:	c1 f9 05             	sar    ecx,0x5
   140005444:	48 63 c9             	movsxd rcx,ecx
   140005447:	48 c1 e1 02          	shl    rcx,0x2
   14000544b:	4c 8d 44 0d 00       	lea    r8,[rbp+rcx*1+0x0]
   140005450:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140005455:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000545c:	00 00 00 00 
   140005460:	44 8b 18             	mov    r11d,DWORD PTR [rax]
   140005463:	48 83 c0 04          	add    rax,0x4
   140005467:	48 83 c2 04          	add    rdx,0x4
   14000546b:	44 89 5a fc          	mov    DWORD PTR [rdx-0x4],r11d
   14000546f:	49 39 c0             	cmp    r8,rax
   140005472:	73 ec                	jae    140005460 <__gdtoa+0xe0>
   140005474:	48 8d 45 01          	lea    rax,[rbp+0x1]
   140005478:	49 83 c0 01          	add    r8,0x1
   14000547c:	49 39 c0             	cmp    r8,rax
   14000547f:	b8 00 00 00 00       	mov    eax,0x0
   140005484:	48 0f 42 c8          	cmovb  rcx,rax
   140005488:	48 83 c1 04          	add    rcx,0x4
   14000548c:	48 c1 f9 02          	sar    rcx,0x2
   140005490:	41 89 cf             	mov    r15d,ecx
   140005493:	48 8d 04 8b          	lea    rax,[rbx+rcx*4]
   140005497:	eb 14                	jmp    1400054ad <__gdtoa+0x12d>
   140005499:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400054a0:	48 83 e8 04          	sub    rax,0x4
   1400054a4:	45 85 ff             	test   r15d,r15d
   1400054a7:	0f 84 53 02 00 00    	je     140005700 <__gdtoa+0x380>
   1400054ad:	8b 70 14             	mov    esi,DWORD PTR [rax+0x14]
   1400054b0:	44 89 fa             	mov    edx,r15d
   1400054b3:	41 83 ef 01          	sub    r15d,0x1
   1400054b7:	85 f6                	test   esi,esi
   1400054b9:	74 e5                	je     1400054a0 <__gdtoa+0x120>
   1400054bb:	4d 63 c7             	movsxd r8,r15d
   1400054be:	89 53 14             	mov    DWORD PTR [rbx+0x14],edx
   1400054c1:	c1 e2 05             	shl    edx,0x5
   1400054c4:	42 0f bd 44 83 18    	bsr    eax,DWORD PTR [rbx+r8*4+0x18]
   1400054ca:	83 f0 1f             	xor    eax,0x1f
   1400054cd:	29 c2                	sub    edx,eax
   1400054cf:	41 89 d7             	mov    r15d,edx
   1400054d2:	48 89 d9             	mov    rcx,rbx
   1400054d5:	44 89 54 24 60       	mov    DWORD PTR [rsp+0x60],r10d
   1400054da:	44 89 4c 24 4c       	mov    DWORD PTR [rsp+0x4c],r9d
   1400054df:	e8 bc 1b 00 00       	call   1400070a0 <__trailz_D2A>
   1400054e4:	8b 74 24 28          	mov    esi,DWORD PTR [rsp+0x28]
   1400054e8:	44 8b 4c 24 4c       	mov    r9d,DWORD PTR [rsp+0x4c]
   1400054ed:	85 c0                	test   eax,eax
   1400054ef:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   1400054f6:	44 8b 54 24 60       	mov    r10d,DWORD PTR [rsp+0x60]
   1400054fb:	89 74 24 50          	mov    DWORD PTR [rsp+0x50],esi
   1400054ff:	0f 85 0b 02 00 00    	jne    140005710 <__gdtoa+0x390>
   140005505:	44 8b 5b 14          	mov    r11d,DWORD PTR [rbx+0x14]
   140005509:	45 85 db             	test   r11d,r11d
   14000550c:	0f 84 8e 01 00 00    	je     1400056a0 <__gdtoa+0x320>
   140005512:	48 8d 94 24 ac 00 00 	lea    rdx,[rsp+0xac]
   140005519:	00 
   14000551a:	48 89 d9             	mov    rcx,rbx
   14000551d:	44 89 54 24 60       	mov    DWORD PTR [rsp+0x60],r10d
   140005522:	44 89 4c 24 4c       	mov    DWORD PTR [rsp+0x4c],r9d
   140005527:	e8 a4 26 00 00       	call   140007bd0 <__b2d_D2A>
   14000552c:	8b 74 24 50          	mov    esi,DWORD PTR [rsp+0x50]
   140005530:	66 0f ef c9          	pxor   xmm1,xmm1
   140005534:	44 8b 4c 24 4c       	mov    r9d,DWORD PTR [rsp+0x4c]
   140005539:	66 48 0f 7e c2       	movq   rdx,xmm0
   14000553e:	66 0f 7e c0          	movd   eax,xmm0
   140005542:	44 8b 54 24 60       	mov    r10d,DWORD PTR [rsp+0x60]
   140005547:	48 c1 ea 20          	shr    rdx,0x20
   14000554b:	46 8d 1c 3e          	lea    r11d,[rsi+r15*1]
   14000554f:	81 e2 ff ff 0f 00    	and    edx,0xfffff
   140005555:	41 8d 4b ff          	lea    ecx,[r11-0x1]
   140005559:	81 ca 00 00 f0 3f    	or     edx,0x3ff00000
   14000555f:	f2 0f 2a c9          	cvtsi2sd xmm1,ecx
   140005563:	f2 0f 59 0d 4d 4f 00 	mulsd  xmm1,QWORD PTR [rip+0x4f4d]        # 14000a4b8 <.rdata+0x28>
   14000556a:	00 
   14000556b:	48 89 d6             	mov    rsi,rdx
   14000556e:	48 c1 e6 20          	shl    rsi,0x20
   140005572:	48 09 f0             	or     rax,rsi
   140005575:	be 01 00 00 00       	mov    esi,0x1
   14000557a:	44 29 de             	sub    esi,r11d
   14000557d:	85 c9                	test   ecx,ecx
   14000557f:	66 48 0f 6e c0       	movq   xmm0,rax
   140005584:	0f 49 f1             	cmovns esi,ecx
   140005587:	f2 0f 5c 05 11 4f 00 	subsd  xmm0,QWORD PTR [rip+0x4f11]        # 14000a4a0 <.rdata+0x10>
   14000558e:	00 
   14000558f:	f2 0f 59 05 11 4f 00 	mulsd  xmm0,QWORD PTR [rip+0x4f11]        # 14000a4a8 <.rdata+0x18>
   140005596:	00 
   140005597:	81 ee 35 04 00 00    	sub    esi,0x435
   14000559d:	f2 0f 58 05 0b 4f 00 	addsd  xmm0,QWORD PTR [rip+0x4f0b]        # 14000a4b0 <.rdata+0x20>
   1400055a4:	00 
   1400055a5:	85 f6                	test   esi,esi
   1400055a7:	f2 0f 58 c1          	addsd  xmm0,xmm1
   1400055ab:	7e 14                	jle    1400055c1 <__gdtoa+0x241>
   1400055ad:	66 0f ef c9          	pxor   xmm1,xmm1
   1400055b1:	f2 0f 2a ce          	cvtsi2sd xmm1,esi
   1400055b5:	f2 0f 59 0d 03 4f 00 	mulsd  xmm1,QWORD PTR [rip+0x4f03]        # 14000a4c0 <.rdata+0x30>
   1400055bc:	00 
   1400055bd:	f2 0f 58 c1          	addsd  xmm0,xmm1
   1400055c1:	f2 0f 2c f0          	cvttsd2si esi,xmm0
   1400055c5:	66 0f ef c9          	pxor   xmm1,xmm1
   1400055c9:	66 0f 2f c8          	comisd xmm1,xmm0
   1400055cd:	89 74 24 4c          	mov    DWORD PTR [rsp+0x4c],esi
   1400055d1:	0f 87 d1 05 00 00    	ja     140005ba8 <__gdtoa+0x828>
   1400055d7:	89 ce                	mov    esi,ecx
   1400055d9:	89 c0                	mov    eax,eax
   1400055db:	c1 e6 14             	shl    esi,0x14
   1400055de:	01 f2                	add    edx,esi
   1400055e0:	89 d2                	mov    edx,edx
   1400055e2:	48 c1 e2 20          	shl    rdx,0x20
   1400055e6:	48 09 d0             	or     rax,rdx
   1400055e9:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
   1400055f0:	00 
   1400055f1:	48 89 c6             	mov    rsi,rax
   1400055f4:	44 89 f8             	mov    eax,r15d
   1400055f7:	29 c8                	sub    eax,ecx
   1400055f9:	8b 4c 24 4c          	mov    ecx,DWORD PTR [rsp+0x4c]
   1400055fd:	44 8d 40 ff          	lea    r8d,[rax-0x1]
   140005601:	83 f9 16             	cmp    ecx,0x16
   140005604:	0f 87 36 01 00 00    	ja     140005740 <__gdtoa+0x3c0>
   14000560a:	48 8b 15 2f 51 00 00 	mov    rdx,QWORD PTR [rip+0x512f]        # 14000a740 <.refptr.__tens_D2A>
   140005611:	66 48 0f 6e ee       	movq   xmm5,rsi
   140005616:	f2 0f 10 04 ca       	movsd  xmm0,QWORD PTR [rdx+rcx*8]
   14000561b:	66 0f 2f c5          	comisd xmm0,xmm5
   14000561f:	0f 87 ab 05 00 00    	ja     140005bd0 <__gdtoa+0x850>
   140005625:	85 c0                	test   eax,eax
   140005627:	0f 8e 9f 10 00 00    	jle    1400066cc <__gdtoa+0x134c>
   14000562d:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140005631:	c7 44 24 78 00 00 00 	mov    DWORD PTR [rsp+0x78],0x0
   140005638:	00 
   140005639:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x0
   140005640:	00 00 00 00 
   140005644:	89 44 24 68          	mov    DWORD PTR [rsp+0x68],eax
   140005648:	41 01 c0             	add    r8d,eax
   14000564b:	c7 44 24 58 00 00 00 	mov    DWORD PTR [rsp+0x58],0x0
   140005652:	00 
   140005653:	e9 31 01 00 00       	jmp    140005789 <__gdtoa+0x409>
   140005658:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000565f:	00 
   140005660:	31 f6                	xor    esi,esi
   140005662:	83 f8 04             	cmp    eax,0x4
   140005665:	75 61                	jne    1400056c8 <__gdtoa+0x348>
   140005667:	41 b8 03 00 00 00    	mov    r8d,0x3
   14000566d:	41 c7 45 00 00 80 ff 	mov    DWORD PTR [r13+0x0],0xffff8000
   140005674:	ff 
   140005675:	4c 89 f2             	mov    rdx,r14
   140005678:	48 8d 0d 1a 4e 00 00 	lea    rcx,[rip+0x4e1a]        # 14000a499 <.rdata+0x9>
   14000567f:	48 81 c4 b8 00 00 00 	add    rsp,0xb8
   140005686:	5b                   	pop    rbx
   140005687:	5e                   	pop    rsi
   140005688:	5f                   	pop    rdi
   140005689:	5d                   	pop    rbp
   14000568a:	41 5c                	pop    r12
   14000568c:	41 5d                	pop    r13
   14000568e:	41 5e                	pop    r14
   140005690:	41 5f                	pop    r15
   140005692:	e9 69 fa ff ff       	jmp    140005100 <__nrv_alloc_D2A>
   140005697:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000569e:	00 00 
   1400056a0:	48 89 d9             	mov    rcx,rbx
   1400056a3:	e8 18 1c 00 00       	call   1400072c0 <__Bfree_D2A>
   1400056a8:	41 b8 01 00 00 00    	mov    r8d,0x1
   1400056ae:	41 c7 45 00 01 00 00 	mov    DWORD PTR [r13+0x0],0x1
   1400056b5:	00 
   1400056b6:	4c 89 f2             	mov    rdx,r14
   1400056b9:	48 8d 0d dd 4d 00 00 	lea    rcx,[rip+0x4ddd]        # 14000a49d <.rdata+0xd>
   1400056c0:	e8 3b fa ff ff       	call   140005100 <__nrv_alloc_D2A>
   1400056c5:	48 89 c6             	mov    rsi,rax
   1400056c8:	48 89 f0             	mov    rax,rsi
   1400056cb:	48 81 c4 b8 00 00 00 	add    rsp,0xb8
   1400056d2:	5b                   	pop    rbx
   1400056d3:	5e                   	pop    rsi
   1400056d4:	5f                   	pop    rdi
   1400056d5:	5d                   	pop    rbp
   1400056d6:	41 5c                	pop    r12
   1400056d8:	41 5d                	pop    r13
   1400056da:	41 5e                	pop    r14
   1400056dc:	41 5f                	pop    r15
   1400056de:	c3                   	ret
   1400056df:	90                   	nop
   1400056e0:	41 b8 08 00 00 00    	mov    r8d,0x8
   1400056e6:	41 c7 45 00 00 80 ff 	mov    DWORD PTR [r13+0x0],0xffff8000
   1400056ed:	ff 
   1400056ee:	4c 89 f2             	mov    rdx,r14
   1400056f1:	48 8d 0d 98 4d 00 00 	lea    rcx,[rip+0x4d98]        # 14000a490 <.rdata>
   1400056f8:	eb 85                	jmp    14000567f <__gdtoa+0x2ff>
   1400056fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140005700:	c7 43 14 00 00 00 00 	mov    DWORD PTR [rbx+0x14],0x0
   140005707:	e9 c6 fd ff ff       	jmp    1400054d2 <__gdtoa+0x152>
   14000570c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005710:	89 c2                	mov    edx,eax
   140005712:	48 89 d9             	mov    rcx,rbx
   140005715:	e8 66 18 00 00       	call   140006f80 <__rshift_D2A>
   14000571a:	8b 84 24 ac 00 00 00 	mov    eax,DWORD PTR [rsp+0xac]
   140005721:	8b 74 24 28          	mov    esi,DWORD PTR [rsp+0x28]
   140005725:	44 8b 54 24 60       	mov    r10d,DWORD PTR [rsp+0x60]
   14000572a:	44 8b 4c 24 4c       	mov    r9d,DWORD PTR [rsp+0x4c]
   14000572f:	01 c6                	add    esi,eax
   140005731:	41 29 c7             	sub    r15d,eax
   140005734:	89 74 24 50          	mov    DWORD PTR [rsp+0x50],esi
   140005738:	e9 c8 fd ff ff       	jmp    140005505 <__gdtoa+0x185>
   14000573d:	0f 1f 00             	nop    DWORD PTR [rax]
   140005740:	c7 44 24 78 01 00 00 	mov    DWORD PTR [rsp+0x78],0x1
   140005747:	00 
   140005748:	ba 01 00 00 00       	mov    edx,0x1
   14000574d:	31 f6                	xor    esi,esi
   14000574f:	29 c2                	sub    edx,eax
   140005751:	45 85 c0             	test   r8d,r8d
   140005754:	b8 00 00 00 00       	mov    eax,0x0
   140005759:	0f 49 d6             	cmovns edx,esi
   14000575c:	44 0f 48 c0          	cmovs  r8d,eax
   140005760:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140005764:	89 54 24 58          	mov    DWORD PTR [rsp+0x58],edx
   140005768:	85 c0                	test   eax,eax
   14000576a:	0f 89 10 09 00 00    	jns    140006080 <__gdtoa+0xd00>
   140005770:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140005774:	29 44 24 58          	sub    DWORD PTR [rsp+0x58],eax
   140005778:	c7 44 24 68 00 00 00 	mov    DWORD PTR [rsp+0x68],0x0
   14000577f:	00 
   140005780:	f7 d8                	neg    eax
   140005782:	89 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],eax
   140005789:	83 ff 09             	cmp    edi,0x9
   14000578c:	0f 87 86 02 00 00    	ja     140005a18 <__gdtoa+0x698>
   140005792:	83 ff 05             	cmp    edi,0x5
   140005795:	0f 8f 4d 04 00 00    	jg     140005be8 <__gdtoa+0x868>
   14000579b:	41 81 c3 fd 03 00 00 	add    r11d,0x3fd
   1400057a2:	31 c0                	xor    eax,eax
   1400057a4:	41 81 fb f7 07 00 00 	cmp    r11d,0x7f7
   1400057ab:	0f 96 c0             	setbe  al
   1400057ae:	89 84 24 90 00 00 00 	mov    DWORD PTR [rsp+0x90],eax
   1400057b5:	83 ff 04             	cmp    edi,0x4
   1400057b8:	0f 84 59 08 00 00    	je     140006017 <__gdtoa+0xc97>
   1400057be:	83 ff 05             	cmp    edi,0x5
   1400057c1:	0f 84 9b 0e 00 00    	je     140006662 <__gdtoa+0x12e2>
   1400057c7:	c7 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],0x0
   1400057ce:	00 00 00 00 
   1400057d2:	83 ff 02             	cmp    edi,0x2
   1400057d5:	0f 84 47 08 00 00    	je     140006022 <__gdtoa+0xca2>
   1400057db:	83 ff 03             	cmp    edi,0x3
   1400057de:	0f 85 36 02 00 00    	jne    140005a1a <__gdtoa+0x69a>
   1400057e4:	8b 44 24 30          	mov    eax,DWORD PTR [rsp+0x30]
   1400057e8:	03 44 24 4c          	add    eax,DWORD PTR [rsp+0x4c]
   1400057ec:	44 89 4c 24 64       	mov    DWORD PTR [rsp+0x64],r9d
   1400057f1:	89 44 24 70          	mov    DWORD PTR [rsp+0x70],eax
   1400057f5:	83 c0 01             	add    eax,0x1
   1400057f8:	89 44 24 60          	mov    DWORD PTR [rsp+0x60],eax
   1400057fc:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140005803:	44 89 84 24 9c 00 00 	mov    DWORD PTR [rsp+0x9c],r8d
   14000580a:	00 
   14000580b:	44 89 94 24 98 00 00 	mov    DWORD PTR [rsp+0x98],r10d
   140005812:	00 
   140005813:	85 c0                	test   eax,eax
   140005815:	0f 8e e5 0c 00 00    	jle    140006500 <__gdtoa+0x1180>
   14000581b:	8b 4c 24 60          	mov    ecx,DWORD PTR [rsp+0x60]
   14000581f:	e8 9c f8 ff ff       	call   1400050c0 <__rv_alloc_D2A>
   140005824:	44 8b 84 24 9c 00 00 	mov    r8d,DWORD PTR [rsp+0x9c]
   14000582b:	00 
   14000582c:	44 8b 4c 24 64       	mov    r9d,DWORD PTR [rsp+0x64]
   140005831:	44 8b 94 24 98 00 00 	mov    r10d,DWORD PTR [rsp+0x98]
   140005838:	00 
   140005839:	48 89 c6             	mov    rsi,rax
   14000583c:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   140005841:	8b 48 0c             	mov    ecx,DWORD PTR [rax+0xc]
   140005844:	83 e9 01             	sub    ecx,0x1
   140005847:	89 4c 24 64          	mov    DWORD PTR [rsp+0x64],ecx
   14000584b:	74 21                	je     14000586e <__gdtoa+0x4ee>
   14000584d:	b8 02 00 00 00       	mov    eax,0x2
   140005852:	0f 48 c8             	cmovs  ecx,eax
   140005855:	41 83 e1 08          	and    r9d,0x8
   140005859:	89 4c 24 64          	mov    DWORD PTR [rsp+0x64],ecx
   14000585d:	0f 84 bd 06 00 00    	je     140005f20 <__gdtoa+0xba0>
   140005863:	b8 03 00 00 00       	mov    eax,0x3
   140005868:	29 c8                	sub    eax,ecx
   14000586a:	89 44 24 64          	mov    DWORD PTR [rsp+0x64],eax
   14000586e:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
   140005872:	83 f8 0e             	cmp    eax,0xe
   140005875:	0f 87 a5 06 00 00    	ja     140005f20 <__gdtoa+0xba0>
   14000587b:	8b 8c 24 90 00 00 00 	mov    ecx,DWORD PTR [rsp+0x90]
   140005882:	85 c9                	test   ecx,ecx
   140005884:	0f 84 96 06 00 00    	je     140005f20 <__gdtoa+0xba0>
   14000588a:	8b 4c 24 64          	mov    ecx,DWORD PTR [rsp+0x64]
   14000588e:	0b 4c 24 4c          	or     ecx,DWORD PTR [rsp+0x4c]
   140005892:	0f 85 88 06 00 00    	jne    140005f20 <__gdtoa+0xba0>
   140005898:	c7 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],0x0
   14000589f:	00 00 00 00 
   1400058a3:	8b 54 24 78          	mov    edx,DWORD PTR [rsp+0x78]
   1400058a7:	f2 0f 10 84 24 80 00 	movsd  xmm0,QWORD PTR [rsp+0x80]
   1400058ae:	00 00 
   1400058b0:	85 d2                	test   edx,edx
   1400058b2:	74 12                	je     1400058c6 <__gdtoa+0x546>
   1400058b4:	f2 0f 10 25 14 4c 00 	movsd  xmm4,QWORD PTR [rip+0x4c14]        # 14000a4d0 <.rdata+0x40>
   1400058bb:	00 
   1400058bc:	66 0f 2f e0          	comisd xmm4,xmm0
   1400058c0:	0f 87 e7 05 00 00    	ja     140005ead <__gdtoa+0xb2d>
   1400058c6:	66 0f 28 c8          	movapd xmm1,xmm0
   1400058ca:	f2 0f 58 c8          	addsd  xmm1,xmm0
   1400058ce:	f2 0f 58 0d 02 4c 00 	addsd  xmm1,QWORD PTR [rip+0x4c02]        # 14000a4d8 <.rdata+0x48>
   1400058d5:	00 
   1400058d6:	66 48 0f 7e c8       	movq   rax,xmm1
   1400058db:	66 0f 7e ca          	movd   edx,xmm1
   1400058df:	48 c1 e8 20          	shr    rax,0x20
   1400058e3:	2d 00 00 40 03       	sub    eax,0x3400000
   1400058e8:	48 c1 e0 20          	shl    rax,0x20
   1400058ec:	48 09 c2             	or     rdx,rax
   1400058ef:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
   1400058f3:	49 89 d1             	mov    r9,rdx
   1400058f6:	85 c0                	test   eax,eax
   1400058f8:	0f 84 e3 05 00 00    	je     140005ee1 <__gdtoa+0xb61>
   1400058fe:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140005905:	00 
   140005906:	8b 4c 24 60          	mov    ecx,DWORD PTR [rsp+0x60]
   14000590a:	48 8b 15 2f 4e 00 00 	mov    rdx,QWORD PTR [rip+0x4e2f]        # 14000a740 <.refptr.__tens_D2A>
   140005911:	44 8b 9c 24 8c 00 00 	mov    r11d,DWORD PTR [rsp+0x8c]
   140005918:	00 
   140005919:	8d 41 ff             	lea    eax,[rcx-0x1]
   14000591c:	f2 0f 10 14 c2       	movsd  xmm2,QWORD PTR [rdx+rax*8]
   140005921:	45 85 db             	test   r11d,r11d
   140005924:	0f 84 36 0f 00 00    	je     140006860 <__gdtoa+0x14e0>
   14000592a:	f2 0f 10 0d de 4b 00 	movsd  xmm1,QWORD PTR [rip+0x4bde]        # 14000a510 <.rdata+0x80>
   140005931:	00 
   140005932:	f2 0f 2c c0          	cvttsd2si eax,xmm0
   140005936:	66 49 0f 6e e9       	movq   xmm5,r9
   14000593b:	4c 8d 5e 01          	lea    r11,[rsi+0x1]
   14000593f:	f2 0f 5e ca          	divsd  xmm1,xmm2
   140005943:	66 0f ef d2          	pxor   xmm2,xmm2
   140005947:	f2 0f 2a d0          	cvtsi2sd xmm2,eax
   14000594b:	f2 0f 5c c2          	subsd  xmm0,xmm2
   14000594f:	83 c0 30             	add    eax,0x30
   140005952:	88 06                	mov    BYTE PTR [rsi],al
   140005954:	f2 0f 5c cd          	subsd  xmm1,xmm5
   140005958:	66 0f 2f c8          	comisd xmm1,xmm0
   14000595c:	0f 87 84 15 00 00    	ja     140006ee6 <__gdtoa+0x1b66>
   140005962:	f2 0f 10 25 66 4b 00 	movsd  xmm4,QWORD PTR [rip+0x4b66]        # 14000a4d0 <.rdata+0x40>
   140005969:	00 
   14000596a:	f2 0f 10 1d 6e 4b 00 	movsd  xmm3,QWORD PTR [rip+0x4b6e]        # 14000a4e0 <.rdata+0x50>
   140005971:	00 
   140005972:	eb 4a                	jmp    1400059be <__gdtoa+0x63e>
   140005974:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005978:	8b 84 24 ac 00 00 00 	mov    eax,DWORD PTR [rsp+0xac]
   14000597f:	83 c0 01             	add    eax,0x1
   140005982:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140005989:	39 c8                	cmp    eax,ecx
   14000598b:	0f 8d d5 13 00 00    	jge    140006d66 <__gdtoa+0x19e6>
   140005991:	f2 0f 59 c3          	mulsd  xmm0,xmm3
   140005995:	66 0f ef d2          	pxor   xmm2,xmm2
   140005999:	49 83 c3 01          	add    r11,0x1
   14000599d:	f2 0f 59 cb          	mulsd  xmm1,xmm3
   1400059a1:	f2 0f 2c c0          	cvttsd2si eax,xmm0
   1400059a5:	f2 0f 2a d0          	cvtsi2sd xmm2,eax
   1400059a9:	f2 0f 5c c2          	subsd  xmm0,xmm2
   1400059ad:	83 c0 30             	add    eax,0x30
   1400059b0:	41 88 43 ff          	mov    BYTE PTR [r11-0x1],al
   1400059b4:	66 0f 2f c8          	comisd xmm1,xmm0
   1400059b8:	0f 87 2c 12 00 00    	ja     140006bea <__gdtoa+0x186a>
   1400059be:	66 0f 28 d4          	movapd xmm2,xmm4
   1400059c2:	f2 0f 5c d0          	subsd  xmm2,xmm0
   1400059c6:	66 0f 2f ca          	comisd xmm1,xmm2
   1400059ca:	76 ac                	jbe    140005978 <__gdtoa+0x5f8>
   1400059cc:	41 0f b6 43 ff       	movzx  eax,BYTE PTR [r11-0x1]
   1400059d1:	eb 1d                	jmp    1400059f0 <__gdtoa+0x670>
   1400059d3:	66 90                	xchg   ax,ax
   1400059d5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400059dc:	00 00 00 00 
   1400059e0:	48 39 f2             	cmp    rdx,rsi
   1400059e3:	0f 84 ef 11 00 00    	je     140006bd8 <__gdtoa+0x1858>
   1400059e9:	0f b6 42 ff          	movzx  eax,BYTE PTR [rdx-0x1]
   1400059ed:	49 89 d3             	mov    r11,rdx
   1400059f0:	49 8d 53 ff          	lea    rdx,[r11-0x1]
   1400059f4:	3c 39                	cmp    al,0x39
   1400059f6:	74 e8                	je     1400059e0 <__gdtoa+0x660>
   1400059f8:	83 c0 01             	add    eax,0x1
   1400059fb:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   140005a02:	00 
   140005a03:	88 02                	mov    BYTE PTR [rdx],al
   140005a05:	8b 44 24 64          	mov    eax,DWORD PTR [rsp+0x64]
   140005a09:	83 c0 01             	add    eax,0x1
   140005a0c:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140005a10:	e9 4b 01 00 00       	jmp    140005b60 <__gdtoa+0x7e0>
   140005a15:	0f 1f 00             	nop    DWORD PTR [rax]
   140005a18:	31 ff                	xor    edi,edi
   140005a1a:	66 0f ef c0          	pxor   xmm0,xmm0
   140005a1e:	44 89 44 24 60       	mov    DWORD PTR [rsp+0x60],r8d
   140005a23:	f2 41 0f 2a c2       	cvtsi2sd xmm0,r10d
   140005a28:	f2 0f 59 05 98 4a 00 	mulsd  xmm0,QWORD PTR [rip+0x4a98]        # 14000a4c8 <.rdata+0x38>
   140005a2f:	00 
   140005a30:	44 89 54 24 30       	mov    DWORD PTR [rsp+0x30],r10d
   140005a35:	f2 0f 2c c8          	cvttsd2si ecx,xmm0
   140005a39:	83 c1 03             	add    ecx,0x3
   140005a3c:	89 8c 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],ecx
   140005a43:	e8 78 f6 ff ff       	call   1400050c0 <__rv_alloc_D2A>
   140005a48:	44 8b 44 24 50       	mov    r8d,DWORD PTR [rsp+0x50]
   140005a4d:	44 8b 54 24 30       	mov    r10d,DWORD PTR [rsp+0x30]
   140005a52:	48 89 c6             	mov    rsi,rax
   140005a55:	45 85 c0             	test   r8d,r8d
   140005a58:	44 8b 44 24 60       	mov    r8d,DWORD PTR [rsp+0x60]
   140005a5d:	0f 88 e6 01 00 00    	js     140005c49 <__gdtoa+0x8c9>
   140005a63:	48 8b 4c 24 38       	mov    rcx,QWORD PTR [rsp+0x38]
   140005a68:	48 63 44 24 4c       	movsxd rax,DWORD PTR [rsp+0x4c]
   140005a6d:	3b 41 14             	cmp    eax,DWORD PTR [rcx+0x14]
   140005a70:	0f 8f d3 01 00 00    	jg     140005c49 <__gdtoa+0x8c9>
   140005a76:	48 8b 15 c3 4c 00 00 	mov    rdx,QWORD PTR [rip+0x4cc3]        # 14000a740 <.refptr.__tens_D2A>
   140005a7d:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140005a84:	00 
   140005a85:	c7 44 24 60 ff ff ff 	mov    DWORD PTR [rsp+0x60],0xffffffff
   140005a8c:	ff 
   140005a8d:	f2 0f 10 14 c2       	movsd  xmm2,QWORD PTR [rdx+rax*8]
   140005a92:	f2 0f 10 84 24 80 00 	movsd  xmm0,QWORD PTR [rsp+0x80]
   140005a99:	00 00 
   140005a9b:	8b 7c 24 4c          	mov    edi,DWORD PTR [rsp+0x4c]
   140005a9f:	4c 8d 5e 01          	lea    r11,[rsi+0x1]
   140005aa3:	c7 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],0x1
   140005aaa:	01 00 00 00 
   140005aae:	66 0f 28 c8          	movapd xmm1,xmm0
   140005ab2:	83 c7 01             	add    edi,0x1
   140005ab5:	f2 0f 5e ca          	divsd  xmm1,xmm2
   140005ab9:	89 7c 24 38          	mov    DWORD PTR [rsp+0x38],edi
   140005abd:	f2 0f 2c c1          	cvttsd2si eax,xmm1
   140005ac1:	66 0f ef c9          	pxor   xmm1,xmm1
   140005ac5:	f2 0f 2a c8          	cvtsi2sd xmm1,eax
   140005ac9:	f2 0f 59 ca          	mulsd  xmm1,xmm2
   140005acd:	8d 50 30             	lea    edx,[rax+0x30]
   140005ad0:	88 16                	mov    BYTE PTR [rsi],dl
   140005ad2:	f2 0f 5c c1          	subsd  xmm0,xmm1
   140005ad6:	66 0f ef c9          	pxor   xmm1,xmm1
   140005ada:	66 0f 2e c1          	ucomisd xmm0,xmm1
   140005ade:	7a 06                	jp     140005ae6 <__gdtoa+0x766>
   140005ae0:	0f 84 57 01 00 00    	je     140005c3d <__gdtoa+0x8bd>
   140005ae6:	f2 0f 10 25 f2 49 00 	movsd  xmm4,QWORD PTR [rip+0x49f2]        # 14000a4e0 <.rdata+0x50>
   140005aed:	00 
   140005aee:	66 0f ef db          	pxor   xmm3,xmm3
   140005af2:	eb 41                	jmp    140005b35 <__gdtoa+0x7b5>
   140005af4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005af8:	f2 0f 59 c4          	mulsd  xmm0,xmm4
   140005afc:	83 c2 01             	add    edx,0x1
   140005aff:	49 83 c3 01          	add    r11,0x1
   140005b03:	89 94 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],edx
   140005b0a:	66 0f 28 c8          	movapd xmm1,xmm0
   140005b0e:	f2 0f 5e ca          	divsd  xmm1,xmm2
   140005b12:	f2 0f 2c c1          	cvttsd2si eax,xmm1
   140005b16:	66 0f ef c9          	pxor   xmm1,xmm1
   140005b1a:	f2 0f 2a c8          	cvtsi2sd xmm1,eax
   140005b1e:	f2 0f 59 ca          	mulsd  xmm1,xmm2
   140005b22:	8d 50 30             	lea    edx,[rax+0x30]
   140005b25:	41 88 53 ff          	mov    BYTE PTR [r11-0x1],dl
   140005b29:	f2 0f 5c c1          	subsd  xmm0,xmm1
   140005b2d:	66 0f 2e c3          	ucomisd xmm0,xmm3
   140005b31:	7a 02                	jp     140005b35 <__gdtoa+0x7b5>
   140005b33:	74 2b                	je     140005b60 <__gdtoa+0x7e0>
   140005b35:	8b 94 24 ac 00 00 00 	mov    edx,DWORD PTR [rsp+0xac]
   140005b3c:	3b 54 24 60          	cmp    edx,DWORD PTR [rsp+0x60]
   140005b40:	75 b6                	jne    140005af8 <__gdtoa+0x778>
   140005b42:	8b 7c 24 64          	mov    edi,DWORD PTR [rsp+0x64]
   140005b46:	85 ff                	test   edi,edi
   140005b48:	0f 84 4b 11 00 00    	je     140006c99 <__gdtoa+0x1919>
   140005b4e:	83 ff 01             	cmp    edi,0x1
   140005b51:	0f 84 64 11 00 00    	je     140006cbb <__gdtoa+0x193b>
   140005b57:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   140005b5e:	00 
   140005b5f:	90                   	nop
   140005b60:	4c 39 de             	cmp    rsi,r11
   140005b63:	0f 82 d4 00 00 00    	jb     140005c3d <__gdtoa+0x8bd>
   140005b69:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140005b70:	48 89 d9             	mov    rcx,rbx
   140005b73:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   140005b78:	e8 43 17 00 00       	call   1400072c0 <__Bfree_D2A>
   140005b7d:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   140005b82:	8b 44 24 38          	mov    eax,DWORD PTR [rsp+0x38]
   140005b86:	41 c6 03 00          	mov    BYTE PTR [r11],0x0
   140005b8a:	41 89 45 00          	mov    DWORD PTR [r13+0x0],eax
   140005b8e:	4d 85 f6             	test   r14,r14
   140005b91:	74 03                	je     140005b96 <__gdtoa+0x816>
   140005b93:	4d 89 1e             	mov    QWORD PTR [r14],r11
   140005b96:	8b 44 24 40          	mov    eax,DWORD PTR [rsp+0x40]
   140005b9a:	41 09 04 24          	or     DWORD PTR [r12],eax
   140005b9e:	e9 25 fb ff ff       	jmp    1400056c8 <__gdtoa+0x348>
   140005ba3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140005ba8:	66 0f ef c9          	pxor   xmm1,xmm1
   140005bac:	f2 0f 2a ce          	cvtsi2sd xmm1,esi
   140005bb0:	66 0f 2e c8          	ucomisd xmm1,xmm0
   140005bb4:	7a 06                	jp     140005bbc <__gdtoa+0x83c>
   140005bb6:	0f 84 1b fa ff ff    	je     1400055d7 <__gdtoa+0x257>
   140005bbc:	83 6c 24 4c 01       	sub    DWORD PTR [rsp+0x4c],0x1
   140005bc1:	e9 11 fa ff ff       	jmp    1400055d7 <__gdtoa+0x257>
   140005bc6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140005bcd:	00 00 00 
   140005bd0:	83 6c 24 4c 01       	sub    DWORD PTR [rsp+0x4c],0x1
   140005bd5:	c7 44 24 78 00 00 00 	mov    DWORD PTR [rsp+0x78],0x0
   140005bdc:	00 
   140005bdd:	e9 66 fb ff ff       	jmp    140005748 <__gdtoa+0x3c8>
   140005be2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140005be8:	c7 84 24 90 00 00 00 	mov    DWORD PTR [rsp+0x90],0x0
   140005bef:	00 00 00 00 
   140005bf3:	83 ef 04             	sub    edi,0x4
   140005bf6:	83 ff 04             	cmp    edi,0x4
   140005bf9:	0f 84 18 04 00 00    	je     140006017 <__gdtoa+0xc97>
   140005bff:	83 ff 05             	cmp    edi,0x5
   140005c02:	0f 84 5a 0a 00 00    	je     140006662 <__gdtoa+0x12e2>
   140005c08:	c7 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],0x0
   140005c0f:	00 00 00 00 
   140005c13:	83 ff 02             	cmp    edi,0x2
   140005c16:	0f 84 06 04 00 00    	je     140006022 <__gdtoa+0xca2>
   140005c1c:	bf 03 00 00 00       	mov    edi,0x3
   140005c21:	e9 be fb ff ff       	jmp    1400057e4 <__gdtoa+0x464>
   140005c26:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140005c2d:	00 00 00 
   140005c30:	49 83 eb 01          	sub    r11,0x1
   140005c34:	49 39 f3             	cmp    r11,rsi
   140005c37:	0f 84 33 ff ff ff    	je     140005b70 <__gdtoa+0x7f0>
   140005c3d:	41 80 7b ff 30       	cmp    BYTE PTR [r11-0x1],0x30
   140005c42:	74 ec                	je     140005c30 <__gdtoa+0x8b0>
   140005c44:	e9 27 ff ff ff       	jmp    140005b70 <__gdtoa+0x7f0>
   140005c49:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   140005c4e:	8b 4c 24 50          	mov    ecx,DWORD PTR [rsp+0x50]
   140005c52:	45 29 fa             	sub    r10d,r15d
   140005c55:	41 8d 52 01          	lea    edx,[r10+0x1]
   140005c59:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   140005c5c:	44 29 d1             	sub    ecx,r10d
   140005c5f:	89 94 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],edx
   140005c66:	39 c1                	cmp    ecx,eax
   140005c68:	0f 8d a2 0c 00 00    	jge    140006910 <__gdtoa+0x1590>
   140005c6e:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140005c75:	00 
   140005c76:	c7 44 24 30 00 00 00 	mov    DWORD PTR [rsp+0x30],0x0
   140005c7d:	00 
   140005c7e:	c7 44 24 70 ff ff ff 	mov    DWORD PTR [rsp+0x70],0xffffffff
   140005c85:	ff 
   140005c86:	c7 44 24 60 ff ff ff 	mov    DWORD PTR [rsp+0x60],0xffffffff
   140005c8d:	ff 
   140005c8e:	8b 54 24 50          	mov    edx,DWORD PTR [rsp+0x50]
   140005c92:	44 8b 54 24 60       	mov    r10d,DWORD PTR [rsp+0x60]
   140005c97:	29 c2                	sub    edx,eax
   140005c99:	83 ff 01             	cmp    edi,0x1
   140005c9c:	0f 9f c1             	setg   cl
   140005c9f:	45 85 d2             	test   r10d,r10d
   140005ca2:	8d 42 01             	lea    eax,[rdx+0x1]
   140005ca5:	0f 9f c2             	setg   dl
   140005ca8:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140005caf:	84 d1                	test   cl,dl
   140005cb1:	74 09                	je     140005cbc <__gdtoa+0x93c>
   140005cb3:	44 39 d0             	cmp    eax,r10d
   140005cb6:	0f 8f 46 11 00 00    	jg     140006e02 <__gdtoa+0x1a82>
   140005cbc:	8b 8c 24 88 00 00 00 	mov    ecx,DWORD PTR [rsp+0x88]
   140005cc3:	41 01 c0             	add    r8d,eax
   140005cc6:	89 8c 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],ecx
   140005ccd:	8b 4c 24 58          	mov    ecx,DWORD PTR [rsp+0x58]
   140005cd1:	01 c8                	add    eax,ecx
   140005cd3:	89 8c 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],ecx
   140005cda:	89 44 24 58          	mov    DWORD PTR [rsp+0x58],eax
   140005cde:	b9 01 00 00 00       	mov    ecx,0x1
   140005ce3:	44 89 84 24 90 00 00 	mov    DWORD PTR [rsp+0x90],r8d
   140005cea:	00 
   140005ceb:	e8 40 17 00 00       	call   140007430 <__i2b_D2A>
   140005cf0:	44 8b 84 24 8c 00 00 	mov    r8d,DWORD PTR [rsp+0x8c]
   140005cf7:	00 
   140005cf8:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140005cfd:	45 85 c0             	test   r8d,r8d
   140005d00:	44 8b 84 24 90 00 00 	mov    r8d,DWORD PTR [rsp+0x90]
   140005d07:	00 
   140005d08:	74 2c                	je     140005d36 <__gdtoa+0x9b6>
   140005d0a:	45 85 c0             	test   r8d,r8d
   140005d0d:	7e 27                	jle    140005d36 <__gdtoa+0x9b6>
   140005d0f:	8b 8c 24 8c 00 00 00 	mov    ecx,DWORD PTR [rsp+0x8c]
   140005d16:	44 39 c1             	cmp    ecx,r8d
   140005d19:	89 c8                	mov    eax,ecx
   140005d1b:	41 0f 4f c0          	cmovg  eax,r8d
   140005d1f:	29 44 24 58          	sub    DWORD PTR [rsp+0x58],eax
   140005d23:	29 c1                	sub    ecx,eax
   140005d25:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140005d2c:	41 29 c0             	sub    r8d,eax
   140005d2f:	89 8c 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],ecx
   140005d36:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
   140005d3d:	85 c0                	test   eax,eax
   140005d3f:	0f 85 83 08 00 00    	jne    1400065c8 <__gdtoa+0x1248>
   140005d45:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x1
   140005d4c:	01 00 00 00 
   140005d50:	b9 01 00 00 00       	mov    ecx,0x1
   140005d55:	44 89 84 24 80 00 00 	mov    DWORD PTR [rsp+0x80],r8d
   140005d5c:	00 
   140005d5d:	e8 ce 16 00 00       	call   140007430 <__i2b_D2A>
   140005d62:	83 ff 01             	cmp    edi,0x1
   140005d65:	44 8b 84 24 80 00 00 	mov    r8d,DWORD PTR [rsp+0x80]
   140005d6c:	00 
   140005d6d:	0f 9e c2             	setle  dl
   140005d70:	41 83 ff 01          	cmp    r15d,0x1
   140005d74:	49 89 c1             	mov    r9,rax
   140005d77:	0f 94 c0             	sete   al
   140005d7a:	21 c2                	and    edx,eax
   140005d7c:	8b 44 24 68          	mov    eax,DWORD PTR [rsp+0x68]
   140005d80:	41 89 d7             	mov    r15d,edx
   140005d83:	85 c0                	test   eax,eax
   140005d85:	0f 85 2d 07 00 00    	jne    1400064b8 <__gdtoa+0x1138>
   140005d8b:	84 d2                	test   dl,dl
   140005d8d:	0f 85 de 0c 00 00    	jne    140006a71 <__gdtoa+0x16f1>
   140005d93:	41 ba 1f 00 00 00    	mov    r10d,0x1f
   140005d99:	45 29 c2             	sub    r10d,r8d
   140005d9c:	8b 44 24 58          	mov    eax,DWORD PTR [rsp+0x58]
   140005da0:	41 83 ea 04          	sub    r10d,0x4
   140005da4:	41 83 e2 1f          	and    r10d,0x1f
   140005da8:	44 01 d0             	add    eax,r10d
   140005dab:	44 89 94 24 ac 00 00 	mov    DWORD PTR [rsp+0xac],r10d
   140005db2:	00 
   140005db3:	45 89 d7             	mov    r15d,r10d
   140005db6:	44 89 d2             	mov    edx,r10d
   140005db9:	85 c0                	test   eax,eax
   140005dbb:	7e 28                	jle    140005de5 <__gdtoa+0xa65>
   140005dbd:	89 c2                	mov    edx,eax
   140005dbf:	48 89 d9             	mov    rcx,rbx
   140005dc2:	44 89 44 24 38       	mov    DWORD PTR [rsp+0x38],r8d
   140005dc7:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   140005dcc:	e8 6f 1a 00 00       	call   140007840 <__lshift_D2A>
   140005dd1:	44 8b 44 24 38       	mov    r8d,DWORD PTR [rsp+0x38]
   140005dd6:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140005ddb:	8b 94 24 ac 00 00 00 	mov    edx,DWORD PTR [rsp+0xac]
   140005de2:	48 89 c3             	mov    rbx,rax
   140005de5:	44 01 c2             	add    edx,r8d
   140005de8:	85 d2                	test   edx,edx
   140005dea:	7e 0b                	jle    140005df7 <__gdtoa+0xa77>
   140005dec:	4c 89 c9             	mov    rcx,r9
   140005def:	e8 4c 1a 00 00       	call   140007840 <__lshift_D2A>
   140005df4:	49 89 c1             	mov    r9,rax
   140005df7:	8b 44 24 78          	mov    eax,DWORD PTR [rsp+0x78]
   140005dfb:	83 ff 02             	cmp    edi,0x2
   140005dfe:	41 0f 9f c3          	setg   r11b
   140005e02:	85 c0                	test   eax,eax
   140005e04:	0f 85 5e 05 00 00    	jne    140006368 <__gdtoa+0xfe8>
   140005e0a:	44 8b 54 24 60       	mov    r10d,DWORD PTR [rsp+0x60]
   140005e0f:	45 85 d2             	test   r10d,r10d
   140005e12:	0f 8f 88 02 00 00    	jg     1400060a0 <__gdtoa+0xd20>
   140005e18:	45 84 db             	test   r11b,r11b
   140005e1b:	0f 84 7f 02 00 00    	je     1400060a0 <__gdtoa+0xd20>
   140005e21:	44 8b 44 24 60       	mov    r8d,DWORD PTR [rsp+0x60]
   140005e26:	45 85 c0             	test   r8d,r8d
   140005e29:	0f 85 01 05 00 00    	jne    140006330 <__gdtoa+0xfb0>
   140005e2f:	4c 89 c9             	mov    rcx,r9
   140005e32:	45 31 c0             	xor    r8d,r8d
   140005e35:	ba 05 00 00 00       	mov    edx,0x5
   140005e3a:	e8 f1 14 00 00       	call   140007330 <__multadd_D2A>
   140005e3f:	48 89 d9             	mov    rcx,rbx
   140005e42:	48 89 c2             	mov    rdx,rax
   140005e45:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   140005e4a:	e8 31 1b 00 00       	call   140007980 <__cmp_D2A>
   140005e4f:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140005e54:	85 c0                	test   eax,eax
   140005e56:	0f 8e d4 04 00 00    	jle    140006330 <__gdtoa+0xfb0>
   140005e5c:	c6 06 31             	mov    BYTE PTR [rsi],0x31
   140005e5f:	4c 8d 5e 01          	lea    r11,[rsi+0x1]
   140005e63:	4c 89 c9             	mov    rcx,r9
   140005e66:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   140005e6b:	e8 50 14 00 00       	call   1400072c0 <__Bfree_D2A>
   140005e70:	48 83 7c 24 50 00    	cmp    QWORD PTR [rsp+0x50],0x0
   140005e76:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   140005e7b:	0f 84 b8 10 00 00    	je     140006f39 <__gdtoa+0x1bb9>
   140005e81:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140005e85:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   140005e8a:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   140005e8f:	83 c0 02             	add    eax,0x2
   140005e92:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140005e96:	e8 25 14 00 00       	call   1400072c0 <__Bfree_D2A>
   140005e9b:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   140005ea2:	00 
   140005ea3:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   140005ea8:	e9 90 fd ff ff       	jmp    140005c3d <__gdtoa+0x8bd>
   140005ead:	85 c0                	test   eax,eax
   140005eaf:	0f 85 60 0e 00 00    	jne    140006d15 <__gdtoa+0x1995>
   140005eb5:	66 0f 28 c8          	movapd xmm1,xmm0
   140005eb9:	f2 0f 58 c8          	addsd  xmm1,xmm0
   140005ebd:	f2 0f 58 0d 13 46 00 	addsd  xmm1,QWORD PTR [rip+0x4613]        # 14000a4d8 <.rdata+0x48>
   140005ec4:	00 
   140005ec5:	66 48 0f 7e c8       	movq   rax,xmm1
   140005eca:	66 0f 7e ca          	movd   edx,xmm1
   140005ece:	48 c1 e8 20          	shr    rax,0x20
   140005ed2:	2d 00 00 40 03       	sub    eax,0x3400000
   140005ed7:	48 c1 e0 20          	shl    rax,0x20
   140005edb:	48 09 c2             	or     rdx,rax
   140005ede:	49 89 d1             	mov    r9,rdx
   140005ee1:	f2 0f 5c 05 07 46 00 	subsd  xmm0,QWORD PTR [rip+0x4607]        # 14000a4f0 <.rdata+0x60>
   140005ee8:	00 
   140005ee9:	66 49 0f 6e c9       	movq   xmm1,r9
   140005eee:	66 0f 2f c1          	comisd xmm0,xmm1
   140005ef2:	0f 87 2b 0c 00 00    	ja     140006b23 <__gdtoa+0x17a3>
   140005ef8:	66 0f 57 0d 00 46 00 	xorpd  xmm1,XMMWORD PTR [rip+0x4600]        # 14000a500 <.rdata+0x70>
   140005eff:	00 
   140005f00:	66 0f 2f c8          	comisd xmm1,xmm0
   140005f04:	0f 87 68 07 00 00    	ja     140006672 <__gdtoa+0x12f2>
   140005f0a:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140005f11:	00 
   140005f12:	0f 1f 00             	nop    DWORD PTR [rax]
   140005f15:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140005f1c:	00 00 00 00 
   140005f20:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   140005f24:	85 c0                	test   eax,eax
   140005f26:	0f 88 84 00 00 00    	js     140005fb0 <__gdtoa+0xc30>
   140005f2c:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   140005f31:	8b 4c 24 4c          	mov    ecx,DWORD PTR [rsp+0x4c]
   140005f35:	39 48 14             	cmp    DWORD PTR [rax+0x14],ecx
   140005f38:	7c 76                	jl     140005fb0 <__gdtoa+0xc30>
   140005f3a:	48 8b 15 ff 47 00 00 	mov    rdx,QWORD PTR [rip+0x47ff]        # 14000a740 <.refptr.__tens_D2A>
   140005f41:	48 63 44 24 4c       	movsxd rax,DWORD PTR [rsp+0x4c]
   140005f46:	8b 7c 24 30          	mov    edi,DWORD PTR [rsp+0x30]
   140005f4a:	f2 0f 10 14 c2       	movsd  xmm2,QWORD PTR [rdx+rax*8]
   140005f4f:	85 ff                	test   edi,edi
   140005f51:	0f 89 3b fb ff ff    	jns    140005a92 <__gdtoa+0x712>
   140005f57:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
   140005f5b:	85 c0                	test   eax,eax
   140005f5d:	0f 8f 2f fb ff ff    	jg     140005a92 <__gdtoa+0x712>
   140005f63:	0f 85 09 07 00 00    	jne    140006672 <__gdtoa+0x12f2>
   140005f69:	f2 0f 59 15 7f 45 00 	mulsd  xmm2,QWORD PTR [rip+0x457f]        # 14000a4f0 <.rdata+0x60>
   140005f70:	00 
   140005f71:	66 0f 2f 94 24 80 00 	comisd xmm2,QWORD PTR [rsp+0x80]
   140005f78:	00 00 
   140005f7a:	0f 83 f2 06 00 00    	jae    140006672 <__gdtoa+0x12f2>
   140005f80:	c6 06 31             	mov    BYTE PTR [rsi],0x31
   140005f83:	4c 8d 5e 01          	lea    r11,[rsi+0x1]
   140005f87:	31 c9                	xor    ecx,ecx
   140005f89:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   140005f8e:	e8 2d 13 00 00       	call   1400072c0 <__Bfree_D2A>
   140005f93:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140005f97:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   140005f9c:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   140005fa3:	00 
   140005fa4:	83 c0 02             	add    eax,0x2
   140005fa7:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140005fab:	e9 8d fc ff ff       	jmp    140005c3d <__gdtoa+0x8bd>
   140005fb0:	44 8b 9c 24 8c 00 00 	mov    r11d,DWORD PTR [rsp+0x8c]
   140005fb7:	00 
   140005fb8:	45 85 db             	test   r11d,r11d
   140005fbb:	0f 85 7f 05 00 00    	jne    140006540 <__gdtoa+0x11c0>
   140005fc1:	8b 4c 24 58          	mov    ecx,DWORD PTR [rsp+0x58]
   140005fc5:	85 c9                	test   ecx,ecx
   140005fc7:	0f 84 d3 05 00 00    	je     1400065a0 <__gdtoa+0x1220>
   140005fcd:	45 85 c0             	test   r8d,r8d
   140005fd0:	0f 84 ca 05 00 00    	je     1400065a0 <__gdtoa+0x1220>
   140005fd6:	8b 4c 24 58          	mov    ecx,DWORD PTR [rsp+0x58]
   140005fda:	44 39 c1             	cmp    ecx,r8d
   140005fdd:	89 c8                	mov    eax,ecx
   140005fdf:	41 0f 4f c0          	cmovg  eax,r8d
   140005fe3:	29 c1                	sub    ecx,eax
   140005fe5:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140005fec:	41 29 c0             	sub    r8d,eax
   140005fef:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
   140005ff6:	89 4c 24 58          	mov    DWORD PTR [rsp+0x58],ecx
   140005ffa:	85 c0                	test   eax,eax
   140005ffc:	0f 85 fe 06 00 00    	jne    140006700 <__gdtoa+0x1380>
   140006002:	89 8c 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],ecx
   140006009:	48 c7 44 24 50 00 00 	mov    QWORD PTR [rsp+0x50],0x0
   140006010:	00 00 
   140006012:	e9 39 fd ff ff       	jmp    140005d50 <__gdtoa+0x9d0>
   140006017:	c7 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],0x1
   14000601e:	01 00 00 00 
   140006022:	8b 74 24 30          	mov    esi,DWORD PTR [rsp+0x30]
   140006026:	b8 01 00 00 00       	mov    eax,0x1
   14000602b:	44 89 84 24 9c 00 00 	mov    DWORD PTR [rsp+0x9c],r8d
   140006032:	00 
   140006033:	44 89 94 24 98 00 00 	mov    DWORD PTR [rsp+0x98],r10d
   14000603a:	00 
   14000603b:	85 f6                	test   esi,esi
   14000603d:	44 89 4c 24 64       	mov    DWORD PTR [rsp+0x64],r9d
   140006042:	0f 4f c6             	cmovg  eax,esi
   140006045:	89 c1                	mov    ecx,eax
   140006047:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   14000604e:	89 44 24 70          	mov    DWORD PTR [rsp+0x70],eax
   140006052:	e8 69 f0 ff ff       	call   1400050c0 <__rv_alloc_D2A>
   140006057:	44 8b 4c 24 64       	mov    r9d,DWORD PTR [rsp+0x64]
   14000605c:	44 8b 94 24 98 00 00 	mov    r10d,DWORD PTR [rsp+0x98]
   140006063:	00 
   140006064:	48 89 c6             	mov    rsi,rax
   140006067:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
   14000606b:	44 8b 84 24 9c 00 00 	mov    r8d,DWORD PTR [rsp+0x9c]
   140006072:	00 
   140006073:	89 44 24 60          	mov    DWORD PTR [rsp+0x60],eax
   140006077:	89 44 24 30          	mov    DWORD PTR [rsp+0x30],eax
   14000607b:	e9 bc f7 ff ff       	jmp    14000583c <__gdtoa+0x4bc>
   140006080:	89 44 24 68          	mov    DWORD PTR [rsp+0x68],eax
   140006084:	41 01 c0             	add    r8d,eax
   140006087:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x0
   14000608e:	00 00 00 00 
   140006092:	e9 f2 f6 ff ff       	jmp    140005789 <__gdtoa+0x409>
   140006097:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000609e:	00 00 
   1400060a0:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   1400060a4:	8b 8c 24 88 00 00 00 	mov    ecx,DWORD PTR [rsp+0x88]
   1400060ab:	83 c0 01             	add    eax,0x1
   1400060ae:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   1400060b2:	85 c9                	test   ecx,ecx
   1400060b4:	0f 84 56 03 00 00    	je     140006410 <__gdtoa+0x1090>
   1400060ba:	8b 94 24 8c 00 00 00 	mov    edx,DWORD PTR [rsp+0x8c]
   1400060c1:	44 01 fa             	add    edx,r15d
   1400060c4:	85 d2                	test   edx,edx
   1400060c6:	7e 19                	jle    1400060e1 <__gdtoa+0xd61>
   1400060c8:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   1400060cd:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   1400060d2:	e8 69 17 00 00       	call   140007840 <__lshift_D2A>
   1400060d7:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   1400060dc:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   1400060e1:	48 8b 44 24 50       	mov    rax,QWORD PTR [rsp+0x50]
   1400060e6:	8b 54 24 68          	mov    edx,DWORD PTR [rsp+0x68]
   1400060ea:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
   1400060ef:	85 d2                	test   edx,edx
   1400060f1:	0f 85 a9 09 00 00    	jne    140006aa0 <__gdtoa+0x1720>
   1400060f7:	49 89 f2             	mov    r10,rsi
   1400060fa:	83 7c 24 64 02       	cmp    DWORD PTR [rsp+0x64],0x2
   1400060ff:	48 89 74 24 68       	mov    QWORD PTR [rsp+0x68],rsi
   140006104:	ba 01 00 00 00       	mov    edx,0x1
   140006109:	89 7c 24 30          	mov    DWORD PTR [rsp+0x30],edi
   14000610d:	48 8b 74 24 50       	mov    rsi,QWORD PTR [rsp+0x50]
   140006112:	4c 89 74 24 78       	mov    QWORD PTR [rsp+0x78],r14
   140006117:	48 8b 7c 24 58       	mov    rdi,QWORD PTR [rsp+0x58]
   14000611c:	4d 89 d6             	mov    r14,r10
   14000611f:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   140006124:	4c 89 6c 24 70       	mov    QWORD PTR [rsp+0x70],r13
   140006129:	4c 89 a4 24 80 00 00 	mov    QWORD PTR [rsp+0x80],r12
   140006130:	00 
   140006131:	0f 95 84 24 88 00 00 	setne  BYTE PTR [rsp+0x88]
   140006138:	00 
   140006139:	e9 a6 00 00 00       	jmp    1400061e4 <__gdtoa+0xe64>
   14000613e:	66 90                	xchg   ax,ax
   140006140:	48 89 d1             	mov    rcx,rdx
   140006143:	e8 78 11 00 00       	call   1400072c0 <__Bfree_D2A>
   140006148:	ba 01 00 00 00       	mov    edx,0x1
   14000614d:	45 85 ff             	test   r15d,r15d
   140006150:	0f 88 01 08 00 00    	js     140006957 <__gdtoa+0x15d7>
   140006156:	44 0b 7c 24 30       	or     r15d,DWORD PTR [rsp+0x30]
   14000615b:	75 0a                	jne    140006167 <__gdtoa+0xde7>
   14000615d:	f6 45 00 01          	test   BYTE PTR [rbp+0x0],0x1
   140006161:	0f 84 f0 07 00 00    	je     140006957 <__gdtoa+0x15d7>
   140006167:	4d 8d 7e 01          	lea    r15,[r14+0x1]
   14000616b:	4d 89 fb             	mov    r11,r15
   14000616e:	85 d2                	test   edx,edx
   140006170:	7e 0e                	jle    140006180 <__gdtoa+0xe00>
   140006172:	80 bc 24 88 00 00 00 	cmp    BYTE PTR [rsp+0x88],0x0
   140006179:	00 
   14000617a:	0f 85 d0 09 00 00    	jne    140006b50 <__gdtoa+0x17d0>
   140006180:	45 88 6f ff          	mov    BYTE PTR [r15-0x1],r13b
   140006184:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
   140006188:	39 84 24 ac 00 00 00 	cmp    DWORD PTR [rsp+0xac],eax
   14000618f:	0f 84 14 0a 00 00    	je     140006ba9 <__gdtoa+0x1829>
   140006195:	48 89 d9             	mov    rcx,rbx
   140006198:	45 31 c0             	xor    r8d,r8d
   14000619b:	ba 0a 00 00 00       	mov    edx,0xa
   1400061a0:	e8 8b 11 00 00       	call   140007330 <__multadd_D2A>
   1400061a5:	45 31 c0             	xor    r8d,r8d
   1400061a8:	ba 0a 00 00 00       	mov    edx,0xa
   1400061ad:	48 89 f1             	mov    rcx,rsi
   1400061b0:	48 89 c3             	mov    rbx,rax
   1400061b3:	48 39 fe             	cmp    rsi,rdi
   1400061b6:	0f 84 64 01 00 00    	je     140006320 <__gdtoa+0xfa0>
   1400061bc:	e8 6f 11 00 00       	call   140007330 <__multadd_D2A>
   1400061c1:	48 89 f9             	mov    rcx,rdi
   1400061c4:	45 31 c0             	xor    r8d,r8d
   1400061c7:	ba 0a 00 00 00       	mov    edx,0xa
   1400061cc:	48 89 c6             	mov    rsi,rax
   1400061cf:	e8 5c 11 00 00       	call   140007330 <__multadd_D2A>
   1400061d4:	48 89 c7             	mov    rdi,rax
   1400061d7:	8b 84 24 ac 00 00 00 	mov    eax,DWORD PTR [rsp+0xac]
   1400061de:	4d 89 fe             	mov    r14,r15
   1400061e1:	8d 50 01             	lea    edx,[rax+0x1]
   1400061e4:	89 94 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],edx
   1400061eb:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
   1400061f0:	48 89 d9             	mov    rcx,rbx
   1400061f3:	e8 c8 ef ff ff       	call   1400051c0 <__quorem_D2A>
   1400061f8:	48 89 f2             	mov    rdx,rsi
   1400061fb:	48 89 d9             	mov    rcx,rbx
   1400061fe:	41 89 c4             	mov    r12d,eax
   140006201:	44 8d 68 30          	lea    r13d,[rax+0x30]
   140006205:	e8 76 17 00 00       	call   140007980 <__cmp_D2A>
   14000620a:	48 8b 4c 24 28       	mov    rcx,QWORD PTR [rsp+0x28]
   14000620f:	48 89 fa             	mov    rdx,rdi
   140006212:	41 89 c7             	mov    r15d,eax
   140006215:	e8 c6 17 00 00       	call   1400079e0 <__diff_D2A>
   14000621a:	48 89 c2             	mov    rdx,rax
   14000621d:	8b 40 10             	mov    eax,DWORD PTR [rax+0x10]
   140006220:	85 c0                	test   eax,eax
   140006222:	0f 85 18 ff ff ff    	jne    140006140 <__gdtoa+0xdc0>
   140006228:	48 89 d9             	mov    rcx,rbx
   14000622b:	48 89 54 24 58       	mov    QWORD PTR [rsp+0x58],rdx
   140006230:	e8 4b 17 00 00       	call   140007980 <__cmp_D2A>
   140006235:	48 8b 4c 24 58       	mov    rcx,QWORD PTR [rsp+0x58]
   14000623a:	89 44 24 50          	mov    DWORD PTR [rsp+0x50],eax
   14000623e:	e8 7d 10 00 00       	call   1400072c0 <__Bfree_D2A>
   140006243:	8b 54 24 30          	mov    edx,DWORD PTR [rsp+0x30]
   140006247:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   14000624b:	09 c2                	or     edx,eax
   14000624d:	0f 85 40 04 00 00    	jne    140006693 <__gdtoa+0x1313>
   140006253:	8b 45 00             	mov    eax,DWORD PTR [rbp+0x0]
   140006256:	83 e0 01             	and    eax,0x1
   140006259:	0b 44 24 64          	or     eax,DWORD PTR [rsp+0x64]
   14000625d:	0f 85 ea fe ff ff    	jne    14000614d <__gdtoa+0xdcd>
   140006263:	45 89 e8             	mov    r8d,r13d
   140006266:	48 89 74 24 50       	mov    QWORD PTR [rsp+0x50],rsi
   14000626b:	4d 89 f2             	mov    r10,r14
   14000626e:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140006273:	48 8b 74 24 68       	mov    rsi,QWORD PTR [rsp+0x68]
   140006278:	4c 8b 6c 24 70       	mov    r13,QWORD PTR [rsp+0x70]
   14000627d:	48 89 7c 24 58       	mov    QWORD PTR [rsp+0x58],rdi
   140006282:	44 89 e7             	mov    edi,r12d
   140006285:	4c 8b 74 24 78       	mov    r14,QWORD PTR [rsp+0x78]
   14000628a:	4c 8b a4 24 80 00 00 	mov    r12,QWORD PTR [rsp+0x80]
   140006291:	00 
   140006292:	41 83 f8 39          	cmp    r8d,0x39
   140006296:	0f 84 47 0b 00 00    	je     140006de3 <__gdtoa+0x1a63>
   14000629c:	45 85 ff             	test   r15d,r15d
   14000629f:	0f 8e 6d 0c 00 00    	jle    140006f12 <__gdtoa+0x1b92>
   1400062a5:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   1400062ac:	00 
   1400062ad:	44 8d 47 31          	lea    r8d,[rdi+0x31]
   1400062b1:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   1400062b6:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   1400062bb:	45 88 02             	mov    BYTE PTR [r10],r8b
   1400062be:	4d 8d 5a 01          	lea    r11,[r10+0x1]
   1400062c2:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   1400062c7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   1400062ce:	00 00 
   1400062d0:	4c 89 c9             	mov    rcx,r9
   1400062d3:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   1400062d8:	e8 e3 0f 00 00       	call   1400072c0 <__Bfree_D2A>
   1400062dd:	48 8b 44 24 50       	mov    rax,QWORD PTR [rsp+0x50]
   1400062e2:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   1400062e7:	48 85 c0             	test   rax,rax
   1400062ea:	0f 84 70 f8 ff ff    	je     140005b60 <__gdtoa+0x7e0>
   1400062f0:	48 85 ff             	test   rdi,rdi
   1400062f3:	74 12                	je     140006307 <__gdtoa+0xf87>
   1400062f5:	48 39 c7             	cmp    rdi,rax
   1400062f8:	74 0d                	je     140006307 <__gdtoa+0xf87>
   1400062fa:	48 89 f9             	mov    rcx,rdi
   1400062fd:	e8 be 0f 00 00       	call   1400072c0 <__Bfree_D2A>
   140006302:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   140006307:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   14000630c:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   140006311:	e8 aa 0f 00 00       	call   1400072c0 <__Bfree_D2A>
   140006316:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   14000631b:	e9 40 f8 ff ff       	jmp    140005b60 <__gdtoa+0x7e0>
   140006320:	e8 0b 10 00 00       	call   140007330 <__multadd_D2A>
   140006325:	48 89 c6             	mov    rsi,rax
   140006328:	48 89 c7             	mov    rdi,rax
   14000632b:	e9 a7 fe ff ff       	jmp    1400061d7 <__gdtoa+0xe57>
   140006330:	4c 89 c9             	mov    rcx,r9
   140006333:	e8 88 0f 00 00       	call   1400072c0 <__Bfree_D2A>
   140006338:	8b 44 24 30          	mov    eax,DWORD PTR [rsp+0x30]
   14000633c:	f7 d8                	neg    eax
   14000633e:	48 83 7c 24 50 00    	cmp    QWORD PTR [rsp+0x50],0x0
   140006344:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140006348:	74 0a                	je     140006354 <__gdtoa+0xfd4>
   14000634a:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   14000634f:	e8 6c 0f 00 00       	call   1400072c0 <__Bfree_D2A>
   140006354:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   14000635b:	00 
   14000635c:	49 89 f3             	mov    r11,rsi
   14000635f:	e9 0c f8 ff ff       	jmp    140005b70 <__gdtoa+0x7f0>
   140006364:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140006368:	4c 89 ca             	mov    rdx,r9
   14000636b:	48 89 d9             	mov    rcx,rbx
   14000636e:	44 88 5c 24 38       	mov    BYTE PTR [rsp+0x38],r11b
   140006373:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   140006378:	e8 03 16 00 00       	call   140007980 <__cmp_D2A>
   14000637d:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140006382:	44 0f b6 5c 24 38    	movzx  r11d,BYTE PTR [rsp+0x38]
   140006388:	85 c0                	test   eax,eax
   14000638a:	0f 89 7a fa ff ff    	jns    140005e0a <__gdtoa+0xa8a>
   140006390:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140006394:	45 31 c0             	xor    r8d,r8d
   140006397:	48 89 d9             	mov    rcx,rbx
   14000639a:	ba 0a 00 00 00       	mov    edx,0xa
   14000639f:	44 88 5c 24 60       	mov    BYTE PTR [rsp+0x60],r11b
   1400063a4:	83 e8 01             	sub    eax,0x1
   1400063a7:	4c 89 4c 24 38       	mov    QWORD PTR [rsp+0x38],r9
   1400063ac:	89 44 24 28          	mov    DWORD PTR [rsp+0x28],eax
   1400063b0:	e8 7b 0f 00 00       	call   140007330 <__multadd_D2A>
   1400063b5:	44 8b 5c 24 70       	mov    r11d,DWORD PTR [rsp+0x70]
   1400063ba:	4c 8b 4c 24 38       	mov    r9,QWORD PTR [rsp+0x38]
   1400063bf:	48 89 c3             	mov    rbx,rax
   1400063c2:	45 85 db             	test   r11d,r11d
   1400063c5:	44 0f b6 5c 24 60    	movzx  r11d,BYTE PTR [rsp+0x60]
   1400063cb:	0f 9e c0             	setle  al
   1400063ce:	41 21 c3             	and    r11d,eax
   1400063d1:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
   1400063d8:	85 c0                	test   eax,eax
   1400063da:	0f 85 ba 09 00 00    	jne    140006d9a <__gdtoa+0x1a1a>
   1400063e0:	45 84 db             	test   r11b,r11b
   1400063e3:	0f 85 17 09 00 00    	jne    140006d00 <__gdtoa+0x1980>
   1400063e9:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   1400063ed:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   1400063f1:	8b 44 24 28          	mov    eax,DWORD PTR [rsp+0x28]
   1400063f5:	89 44 24 4c          	mov    DWORD PTR [rsp+0x4c],eax
   1400063f9:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
   1400063fd:	89 44 24 60          	mov    DWORD PTR [rsp+0x60],eax
   140006401:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140006405:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000640c:	00 00 00 00 
   140006410:	8b 6c 24 60          	mov    ebp,DWORD PTR [rsp+0x60]
   140006414:	b8 01 00 00 00       	mov    eax,0x1
   140006419:	4d 89 cf             	mov    r15,r9
   14000641c:	48 89 f7             	mov    rdi,rsi
   14000641f:	eb 24                	jmp    140006445 <__gdtoa+0x10c5>
   140006421:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140006428:	48 89 d9             	mov    rcx,rbx
   14000642b:	45 31 c0             	xor    r8d,r8d
   14000642e:	ba 0a 00 00 00       	mov    edx,0xa
   140006433:	e8 f8 0e 00 00       	call   140007330 <__multadd_D2A>
   140006438:	48 89 c3             	mov    rbx,rax
   14000643b:	8b 84 24 ac 00 00 00 	mov    eax,DWORD PTR [rsp+0xac]
   140006442:	83 c0 01             	add    eax,0x1
   140006445:	4c 89 fa             	mov    rdx,r15
   140006448:	48 89 d9             	mov    rcx,rbx
   14000644b:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140006452:	48 83 c7 01          	add    rdi,0x1
   140006456:	e8 65 ed ff ff       	call   1400051c0 <__quorem_D2A>
   14000645b:	44 8d 40 30          	lea    r8d,[rax+0x30]
   14000645f:	44 88 47 ff          	mov    BYTE PTR [rdi-0x1],r8b
   140006463:	39 ac 24 ac 00 00 00 	cmp    DWORD PTR [rsp+0xac],ebp
   14000646a:	7c bc                	jl     140006428 <__gdtoa+0x10a8>
   14000646c:	49 89 fb             	mov    r11,rdi
   14000646f:	4d 89 f9             	mov    r9,r15
   140006472:	31 ff                	xor    edi,edi
   140006474:	8b 44 24 64          	mov    eax,DWORD PTR [rsp+0x64]
   140006478:	85 c0                	test   eax,eax
   14000647a:	0f 84 7b 03 00 00    	je     1400067fb <__gdtoa+0x147b>
   140006480:	83 f8 02             	cmp    eax,0x2
   140006483:	0f 84 bd 03 00 00    	je     140006846 <__gdtoa+0x14c6>
   140006489:	83 7b 14 01          	cmp    DWORD PTR [rbx+0x14],0x1
   14000648d:	0f 8f 07 02 00 00    	jg     14000669a <__gdtoa+0x131a>
   140006493:	8b 43 18             	mov    eax,DWORD PTR [rbx+0x18]
   140006496:	85 c0                	test   eax,eax
   140006498:	0f 85 fc 01 00 00    	jne    14000669a <__gdtoa+0x131a>
   14000649e:	85 c0                	test   eax,eax
   1400064a0:	0f 95 c0             	setne  al
   1400064a3:	0f b6 c0             	movzx  eax,al
   1400064a6:	c1 e0 04             	shl    eax,0x4
   1400064a9:	89 44 24 40          	mov    DWORD PTR [rsp+0x40],eax
   1400064ad:	e9 1e fe ff ff       	jmp    1400062d0 <__gdtoa+0xf50>
   1400064b2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400064b8:	8b 54 24 68          	mov    edx,DWORD PTR [rsp+0x68]
   1400064bc:	4c 89 c9             	mov    rcx,r9
   1400064bf:	e8 fc 11 00 00       	call   1400076c0 <__pow5mult_D2A>
   1400064c4:	45 84 ff             	test   r15b,r15b
   1400064c7:	44 8b 84 24 80 00 00 	mov    r8d,DWORD PTR [rsp+0x80]
   1400064ce:	00 
   1400064cf:	49 89 c1             	mov    r9,rax
   1400064d2:	0f 85 f5 07 00 00    	jne    140006ccd <__gdtoa+0x194d>
   1400064d8:	c7 44 24 68 00 00 00 	mov    DWORD PTR [rsp+0x68],0x0
   1400064df:	00 
   1400064e0:	41 8b 41 14          	mov    eax,DWORD PTR [r9+0x14]
   1400064e4:	83 e8 01             	sub    eax,0x1
   1400064e7:	48 98                	cdqe
   1400064e9:	45 0f bd 54 81 18    	bsr    r10d,DWORD PTR [r9+rax*4+0x18]
   1400064ef:	41 83 f2 1f          	xor    r10d,0x1f
   1400064f3:	e9 a1 f8 ff ff       	jmp    140005d99 <__gdtoa+0xa19>
   1400064f8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400064ff:	00 
   140006500:	c7 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],0x1
   140006507:	01 00 00 00 
   14000650b:	b9 01 00 00 00       	mov    ecx,0x1
   140006510:	e8 ab eb ff ff       	call   1400050c0 <__rv_alloc_D2A>
   140006515:	44 8b 4c 24 64       	mov    r9d,DWORD PTR [rsp+0x64]
   14000651a:	44 8b 94 24 98 00 00 	mov    r10d,DWORD PTR [rsp+0x98]
   140006521:	00 
   140006522:	44 8b 84 24 9c 00 00 	mov    r8d,DWORD PTR [rsp+0x9c]
   140006529:	00 
   14000652a:	48 89 c6             	mov    rsi,rax
   14000652d:	e9 0a f3 ff ff       	jmp    14000583c <__gdtoa+0x4bc>
   140006532:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140006539:	00 
   14000653a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140006540:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   140006545:	8b 54 24 50          	mov    edx,DWORD PTR [rsp+0x50]
   140006549:	45 29 fa             	sub    r10d,r15d
   14000654c:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   14000654f:	44 29 d2             	sub    edx,r10d
   140006552:	39 c2                	cmp    edx,eax
   140006554:	0f 8c 72 02 00 00    	jl     1400067cc <__gdtoa+0x144c>
   14000655a:	8b 4c 24 60          	mov    ecx,DWORD PTR [rsp+0x60]
   14000655e:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
   140006565:	8d 51 ff             	lea    edx,[rcx-0x1]
   140006568:	39 d0                	cmp    eax,edx
   14000656a:	0f 8c d6 01 00 00    	jl     140006746 <__gdtoa+0x13c6>
   140006570:	29 d0                	sub    eax,edx
   140006572:	89 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],eax
   140006579:	85 c9                	test   ecx,ecx
   14000657b:	0f 89 ff 08 00 00    	jns    140006e80 <__gdtoa+0x1b00>
   140006581:	c7 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],0x0
   140006588:	00 00 00 00 
   14000658c:	8b 44 24 58          	mov    eax,DWORD PTR [rsp+0x58]
   140006590:	2b 44 24 60          	sub    eax,DWORD PTR [rsp+0x60]
   140006594:	89 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],eax
   14000659b:	e9 3e f7 ff ff       	jmp    140005cde <__gdtoa+0x95e>
   1400065a0:	8b 94 24 88 00 00 00 	mov    edx,DWORD PTR [rsp+0x88]
   1400065a7:	85 d2                	test   edx,edx
   1400065a9:	0f 85 51 01 00 00    	jne    140006700 <__gdtoa+0x1380>
   1400065af:	48 c7 44 24 50 00 00 	mov    QWORD PTR [rsp+0x50],0x0
   1400065b6:	00 00 
   1400065b8:	8b 44 24 58          	mov    eax,DWORD PTR [rsp+0x58]
   1400065bc:	89 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],eax
   1400065c3:	e9 88 f7 ff ff       	jmp    140005d50 <__gdtoa+0x9d0>
   1400065c8:	8b 84 24 80 00 00 00 	mov    eax,DWORD PTR [rsp+0x80]
   1400065cf:	85 c0                	test   eax,eax
   1400065d1:	74 5d                	je     140006630 <__gdtoa+0x12b0>
   1400065d3:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   1400065d8:	89 c2                	mov    edx,eax
   1400065da:	44 89 84 24 98 00 00 	mov    DWORD PTR [rsp+0x98],r8d
   1400065e1:	00 
   1400065e2:	e8 d9 10 00 00       	call   1400076c0 <__pow5mult_D2A>
   1400065e7:	48 89 da             	mov    rdx,rbx
   1400065ea:	48 89 c1             	mov    rcx,rax
   1400065ed:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   1400065f2:	e8 f9 0e 00 00       	call   1400074f0 <__mult_D2A>
   1400065f7:	48 89 d9             	mov    rcx,rbx
   1400065fa:	48 89 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rax
   140006601:	00 
   140006602:	e8 b9 0c 00 00       	call   1400072c0 <__Bfree_D2A>
   140006607:	8b 84 24 80 00 00 00 	mov    eax,DWORD PTR [rsp+0x80]
   14000660e:	29 84 24 88 00 00 00 	sub    DWORD PTR [rsp+0x88],eax
   140006615:	44 8b 84 24 98 00 00 	mov    r8d,DWORD PTR [rsp+0x98]
   14000661c:	00 
   14000661d:	48 8b 9c 24 90 00 00 	mov    rbx,QWORD PTR [rsp+0x90]
   140006624:	00 
   140006625:	0f 84 1a f7 ff ff    	je     140005d45 <__gdtoa+0x9c5>
   14000662b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140006630:	8b 94 24 88 00 00 00 	mov    edx,DWORD PTR [rsp+0x88]
   140006637:	48 89 d9             	mov    rcx,rbx
   14000663a:	44 89 84 24 80 00 00 	mov    DWORD PTR [rsp+0x80],r8d
   140006641:	00 
   140006642:	e8 79 10 00 00       	call   1400076c0 <__pow5mult_D2A>
   140006647:	44 8b 84 24 80 00 00 	mov    r8d,DWORD PTR [rsp+0x80]
   14000664e:	00 
   14000664f:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x1
   140006656:	01 00 00 00 
   14000665a:	48 89 c3             	mov    rbx,rax
   14000665d:	e9 ee f6 ff ff       	jmp    140005d50 <__gdtoa+0x9d0>
   140006662:	c7 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],0x1
   140006669:	01 00 00 00 
   14000666d:	e9 72 f1 ff ff       	jmp    1400057e4 <__gdtoa+0x464>
   140006672:	31 c9                	xor    ecx,ecx
   140006674:	e8 47 0c 00 00       	call   1400072c0 <__Bfree_D2A>
   140006679:	8b 44 24 30          	mov    eax,DWORD PTR [rsp+0x30]
   14000667d:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   140006684:	00 
   140006685:	49 89 f3             	mov    r11,rsi
   140006688:	f7 d8                	neg    eax
   14000668a:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   14000668e:	e9 dd f4 ff ff       	jmp    140005b70 <__gdtoa+0x7f0>
   140006693:	89 c2                	mov    edx,eax
   140006695:	e9 b3 fa ff ff       	jmp    14000614d <__gdtoa+0xdcd>
   14000669a:	4c 89 d8             	mov    rax,r11
   14000669d:	eb 0a                	jmp    1400066a9 <__gdtoa+0x1329>
   14000669f:	90                   	nop
   1400066a0:	48 39 f0             	cmp    rax,rsi
   1400066a3:	0f 84 37 01 00 00    	je     1400067e0 <__gdtoa+0x1460>
   1400066a9:	49 89 c3             	mov    r11,rax
   1400066ac:	48 8d 40 ff          	lea    rax,[rax-0x1]
   1400066b0:	41 0f b6 53 ff       	movzx  edx,BYTE PTR [r11-0x1]
   1400066b5:	80 fa 39             	cmp    dl,0x39
   1400066b8:	74 e6                	je     1400066a0 <__gdtoa+0x1320>
   1400066ba:	83 c2 01             	add    edx,0x1
   1400066bd:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   1400066c4:	00 
   1400066c5:	88 10                	mov    BYTE PTR [rax],dl
   1400066c7:	e9 04 fc ff ff       	jmp    1400062d0 <__gdtoa+0xf50>
   1400066cc:	44 8b 44 24 4c       	mov    r8d,DWORD PTR [rsp+0x4c]
   1400066d1:	ba 01 00 00 00       	mov    edx,0x1
   1400066d6:	c7 44 24 78 00 00 00 	mov    DWORD PTR [rsp+0x78],0x0
   1400066dd:	00 
   1400066de:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x0
   1400066e5:	00 00 00 00 
   1400066e9:	29 c2                	sub    edx,eax
   1400066eb:	89 54 24 58          	mov    DWORD PTR [rsp+0x58],edx
   1400066ef:	44 89 44 24 68       	mov    DWORD PTR [rsp+0x68],r8d
   1400066f4:	e9 90 f0 ff ff       	jmp    140005789 <__gdtoa+0x409>
   1400066f9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140006700:	8b 94 24 88 00 00 00 	mov    edx,DWORD PTR [rsp+0x88]
   140006707:	48 89 d9             	mov    rcx,rbx
   14000670a:	44 89 84 24 80 00 00 	mov    DWORD PTR [rsp+0x80],r8d
   140006711:	00 
   140006712:	e8 a9 0f 00 00       	call   1400076c0 <__pow5mult_D2A>
   140006717:	44 8b 84 24 80 00 00 	mov    r8d,DWORD PTR [rsp+0x80]
   14000671e:	00 
   14000671f:	c7 84 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],0x0
   140006726:	00 00 00 00 
   14000672a:	48 c7 44 24 50 00 00 	mov    QWORD PTR [rsp+0x50],0x0
   140006731:	00 00 
   140006733:	48 89 c3             	mov    rbx,rax
   140006736:	8b 44 24 58          	mov    eax,DWORD PTR [rsp+0x58]
   14000673a:	89 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],eax
   140006741:	e9 0a f6 ff ff       	jmp    140005d50 <__gdtoa+0x9d0>
   140006746:	8b 4c 24 58          	mov    ecx,DWORD PTR [rsp+0x58]
   14000674a:	89 d0                	mov    eax,edx
   14000674c:	2b 84 24 88 00 00 00 	sub    eax,DWORD PTR [rsp+0x88]
   140006753:	89 94 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],edx
   14000675a:	01 44 24 68          	add    DWORD PTR [rsp+0x68],eax
   14000675e:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
   140006762:	8d 14 01             	lea    edx,[rcx+rax*1]
   140006765:	41 01 c0             	add    r8d,eax
   140006768:	b9 01 00 00 00       	mov    ecx,0x1
   14000676d:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140006774:	89 94 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],edx
   14000677b:	44 89 84 24 80 00 00 	mov    DWORD PTR [rsp+0x80],r8d
   140006782:	00 
   140006783:	e8 a8 0c 00 00       	call   140007430 <__i2b_D2A>
   140006788:	44 8b 4c 24 58       	mov    r9d,DWORD PTR [rsp+0x58]
   14000678d:	44 8b 84 24 80 00 00 	mov    r8d,DWORD PTR [rsp+0x80]
   140006794:	00 
   140006795:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   14000679a:	8b 94 24 8c 00 00 00 	mov    edx,DWORD PTR [rsp+0x8c]
   1400067a1:	45 85 c9             	test   r9d,r9d
   1400067a4:	0f 85 40 03 00 00    	jne    140006aea <__gdtoa+0x176a>
   1400067aa:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
   1400067b1:	c7 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],0x0
   1400067b8:	00 00 00 00 
   1400067bc:	89 94 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],edx
   1400067c3:	89 44 24 58          	mov    DWORD PTR [rsp+0x58],eax
   1400067c7:	e9 64 fe ff ff       	jmp    140006630 <__gdtoa+0x12b0>
   1400067cc:	8d 57 fd             	lea    edx,[rdi-0x3]
   1400067cf:	83 e2 fd             	and    edx,0xfffffffd
   1400067d2:	0f 84 82 fd ff ff    	je     14000655a <__gdtoa+0x11da>
   1400067d8:	e9 b1 f4 ff ff       	jmp    140005c8e <__gdtoa+0x90e>
   1400067dd:	0f 1f 00             	nop    DWORD PTR [rax]
   1400067e0:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   1400067e4:	c6 06 31             	mov    BYTE PTR [rsi],0x31
   1400067e7:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   1400067ee:	00 
   1400067ef:	83 c0 02             	add    eax,0x2
   1400067f2:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   1400067f6:	e9 d5 fa ff ff       	jmp    1400062d0 <__gdtoa+0xf50>
   1400067fb:	48 89 d9             	mov    rcx,rbx
   1400067fe:	ba 01 00 00 00       	mov    edx,0x1
   140006803:	4c 89 5c 24 40       	mov    QWORD PTR [rsp+0x40],r11
   140006808:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   14000680d:	44 89 44 24 30       	mov    DWORD PTR [rsp+0x30],r8d
   140006812:	e8 29 10 00 00       	call   140007840 <__lshift_D2A>
   140006817:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
   14000681c:	48 89 c1             	mov    rcx,rax
   14000681f:	48 89 c3             	mov    rbx,rax
   140006822:	e8 59 11 00 00       	call   140007980 <__cmp_D2A>
   140006827:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   14000682c:	4c 8b 5c 24 40       	mov    r11,QWORD PTR [rsp+0x40]
   140006831:	85 c0                	test   eax,eax
   140006833:	0f 8f 61 fe ff ff    	jg     14000669a <__gdtoa+0x131a>
   140006839:	75 0b                	jne    140006846 <__gdtoa+0x14c6>
   14000683b:	f6 44 24 30 01       	test   BYTE PTR [rsp+0x30],0x1
   140006840:	0f 85 54 fe ff ff    	jne    14000669a <__gdtoa+0x131a>
   140006846:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   14000684d:	00 
   14000684e:	83 7b 14 01          	cmp    DWORD PTR [rbx+0x14],0x1
   140006852:	0f 8f 78 fa ff ff    	jg     1400062d0 <__gdtoa+0xf50>
   140006858:	8b 43 18             	mov    eax,DWORD PTR [rbx+0x18]
   14000685b:	e9 3e fc ff ff       	jmp    14000649e <__gdtoa+0x111e>
   140006860:	66 49 0f 6e d9       	movq   xmm3,r9
   140006865:	f2 0f 10 0d 73 3c 00 	movsd  xmm1,QWORD PTR [rip+0x3c73]        # 14000a4e0 <.rdata+0x50>
   14000686c:	00 
   14000686d:	49 89 f3             	mov    r11,rsi
   140006870:	b8 01 00 00 00       	mov    eax,0x1
   140006875:	f2 0f 59 da          	mulsd  xmm3,xmm2
   140006879:	eb 0d                	jmp    140006888 <__gdtoa+0x1508>
   14000687b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140006880:	f2 0f 59 c1          	mulsd  xmm0,xmm1
   140006884:	41 8d 41 01          	lea    eax,[r9+0x1]
   140006888:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   14000688f:	f2 0f 2c c0          	cvttsd2si eax,xmm0
   140006893:	85 c0                	test   eax,eax
   140006895:	74 0c                	je     1400068a3 <__gdtoa+0x1523>
   140006897:	66 0f ef d2          	pxor   xmm2,xmm2
   14000689b:	f2 0f 2a d0          	cvtsi2sd xmm2,eax
   14000689f:	f2 0f 5c c2          	subsd  xmm0,xmm2
   1400068a3:	49 83 c3 01          	add    r11,0x1
   1400068a7:	83 c0 30             	add    eax,0x30
   1400068aa:	41 88 43 ff          	mov    BYTE PTR [r11-0x1],al
   1400068ae:	44 8b 8c 24 ac 00 00 	mov    r9d,DWORD PTR [rsp+0xac]
   1400068b5:	00 
   1400068b6:	41 39 c9             	cmp    r9d,ecx
   1400068b9:	75 c5                	jne    140006880 <__gdtoa+0x1500>
   1400068bb:	f2 0f 10 0d 4d 3c 00 	movsd  xmm1,QWORD PTR [rip+0x3c4d]        # 14000a510 <.rdata+0x80>
   1400068c2:	00 
   1400068c3:	66 0f 28 d3          	movapd xmm2,xmm3
   1400068c7:	f2 0f 58 d1          	addsd  xmm2,xmm1
   1400068cb:	66 0f 2f c2          	comisd xmm0,xmm2
   1400068cf:	0f 87 1b f1 ff ff    	ja     1400059f0 <__gdtoa+0x670>
   1400068d5:	f2 0f 5c cb          	subsd  xmm1,xmm3
   1400068d9:	66 0f 2f c8          	comisd xmm1,xmm0
   1400068dd:	0f 87 07 03 00 00    	ja     140006bea <__gdtoa+0x186a>
   1400068e3:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   1400068e7:	85 c0                	test   eax,eax
   1400068e9:	0f 88 9e 04 00 00    	js     140006d8d <__gdtoa+0x1a0d>
   1400068ef:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   1400068f4:	8b 40 14             	mov    eax,DWORD PTR [rax+0x14]
   1400068f7:	85 c0                	test   eax,eax
   1400068f9:	0f 88 8e 04 00 00    	js     140006d8d <__gdtoa+0x1a0d>
   1400068ff:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140006906:	00 
   140006907:	f2 0f 10 12          	movsd  xmm2,QWORD PTR [rdx]
   14000690b:	e9 82 f1 ff ff       	jmp    140005a92 <__gdtoa+0x712>
   140006910:	8b 84 24 88 00 00 00 	mov    eax,DWORD PTR [rsp+0x88]
   140006917:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   14000691e:	00 
   14000691f:	41 01 d0             	add    r8d,edx
   140006922:	c7 44 24 30 00 00 00 	mov    DWORD PTR [rsp+0x30],0x0
   140006929:	00 
   14000692a:	89 84 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],eax
   140006931:	8b 44 24 58          	mov    eax,DWORD PTR [rsp+0x58]
   140006935:	c7 44 24 70 ff ff ff 	mov    DWORD PTR [rsp+0x70],0xffffffff
   14000693c:	ff 
   14000693d:	89 84 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],eax
   140006944:	01 d0                	add    eax,edx
   140006946:	89 44 24 58          	mov    DWORD PTR [rsp+0x58],eax
   14000694a:	c7 44 24 60 ff ff ff 	mov    DWORD PTR [rsp+0x60],0xffffffff
   140006951:	ff 
   140006952:	e9 87 f3 ff ff       	jmp    140005cde <__gdtoa+0x95e>
   140006957:	44 8b 5c 24 64       	mov    r11d,DWORD PTR [rsp+0x64]
   14000695c:	48 89 74 24 50       	mov    QWORD PTR [rsp+0x50],rsi
   140006961:	45 89 e8             	mov    r8d,r13d
   140006964:	4d 89 f2             	mov    r10,r14
   140006967:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   14000696c:	48 8b 74 24 68       	mov    rsi,QWORD PTR [rsp+0x68]
   140006971:	48 89 7c 24 58       	mov    QWORD PTR [rsp+0x58],rdi
   140006976:	44 89 e7             	mov    edi,r12d
   140006979:	4c 8b 6c 24 70       	mov    r13,QWORD PTR [rsp+0x70]
   14000697e:	4c 8b 74 24 78       	mov    r14,QWORD PTR [rsp+0x78]
   140006983:	4c 8b a4 24 80 00 00 	mov    r12,QWORD PTR [rsp+0x80]
   14000698a:	00 
   14000698b:	45 85 db             	test   r11d,r11d
   14000698e:	0f 84 82 02 00 00    	je     140006c16 <__gdtoa+0x1896>
   140006994:	83 7b 14 01          	cmp    DWORD PTR [rbx+0x14],0x1
   140006998:	0f 8e a3 04 00 00    	jle    140006e41 <__gdtoa+0x1ac1>
   14000699e:	83 7c 24 64 02       	cmp    DWORD PTR [rsp+0x64],0x2
   1400069a3:	0f 84 d4 02 00 00    	je     140006c7d <__gdtoa+0x18fd>
   1400069a9:	48 89 74 24 28       	mov    QWORD PTR [rsp+0x28],rsi
   1400069ae:	48 8b 6c 24 50       	mov    rbp,QWORD PTR [rsp+0x50]
   1400069b3:	44 89 c7             	mov    edi,r8d
   1400069b6:	4d 89 cf             	mov    r15,r9
   1400069b9:	4c 89 6c 24 30       	mov    QWORD PTR [rsp+0x30],r13
   1400069be:	48 8b 74 24 58       	mov    rsi,QWORD PTR [rsp+0x58]
   1400069c3:	4d 89 d5             	mov    r13,r10
   1400069c6:	4c 89 64 24 40       	mov    QWORD PTR [rsp+0x40],r12
   1400069cb:	eb 46                	jmp    140006a13 <__gdtoa+0x1693>
   1400069cd:	0f 1f 00             	nop    DWORD PTR [rax]
   1400069d0:	41 88 7d 00          	mov    BYTE PTR [r13+0x0],dil
   1400069d4:	45 31 c0             	xor    r8d,r8d
   1400069d7:	48 89 f1             	mov    rcx,rsi
   1400069da:	ba 0a 00 00 00       	mov    edx,0xa
   1400069df:	49 83 c5 01          	add    r13,0x1
   1400069e3:	e8 48 09 00 00       	call   140007330 <__multadd_D2A>
   1400069e8:	48 39 f5             	cmp    rbp,rsi
   1400069eb:	48 89 d9             	mov    rcx,rbx
   1400069ee:	ba 0a 00 00 00       	mov    edx,0xa
   1400069f3:	48 0f 44 e8          	cmove  rbp,rax
   1400069f7:	45 31 c0             	xor    r8d,r8d
   1400069fa:	48 89 c6             	mov    rsi,rax
   1400069fd:	e8 2e 09 00 00       	call   140007330 <__multadd_D2A>
   140006a02:	4c 89 fa             	mov    rdx,r15
   140006a05:	48 89 c1             	mov    rcx,rax
   140006a08:	48 89 c3             	mov    rbx,rax
   140006a0b:	e8 b0 e7 ff ff       	call   1400051c0 <__quorem_D2A>
   140006a10:	8d 78 30             	lea    edi,[rax+0x30]
   140006a13:	48 89 f2             	mov    rdx,rsi
   140006a16:	4c 89 f9             	mov    rcx,r15
   140006a19:	e8 62 0f 00 00       	call   140007980 <__cmp_D2A>
   140006a1e:	85 c0                	test   eax,eax
   140006a20:	7f ae                	jg     1400069d0 <__gdtoa+0x1650>
   140006a22:	41 89 f8             	mov    r8d,edi
   140006a25:	48 89 74 24 58       	mov    QWORD PTR [rsp+0x58],rsi
   140006a2a:	48 89 f0             	mov    rax,rsi
   140006a2d:	4d 89 ea             	mov    r10,r13
   140006a30:	48 89 6c 24 50       	mov    QWORD PTR [rsp+0x50],rbp
   140006a35:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
   140006a3a:	48 89 ef             	mov    rdi,rbp
   140006a3d:	4d 89 f9             	mov    r9,r15
   140006a40:	4c 8b 6c 24 30       	mov    r13,QWORD PTR [rsp+0x30]
   140006a45:	4c 8b 64 24 40       	mov    r12,QWORD PTR [rsp+0x40]
   140006a4a:	41 83 f8 39          	cmp    r8d,0x39
   140006a4e:	0f 84 14 04 00 00    	je     140006e68 <__gdtoa+0x1ae8>
   140006a54:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140006a59:	41 83 c0 01          	add    r8d,0x1
   140006a5d:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   140006a64:	00 
   140006a65:	45 88 02             	mov    BYTE PTR [r10],r8b
   140006a68:	4d 8d 5a 01          	lea    r11,[r10+0x1]
   140006a6c:	e9 5f f8 ff ff       	jmp    1400062d0 <__gdtoa+0xf50>
   140006a71:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   140006a76:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   140006a79:	83 c0 01             	add    eax,0x1
   140006a7c:	39 44 24 28          	cmp    DWORD PTR [rsp+0x28],eax
   140006a80:	0f 8e 0d f3 ff ff    	jle    140005d93 <__gdtoa+0xa13>
   140006a86:	83 44 24 58 01       	add    DWORD PTR [rsp+0x58],0x1
   140006a8b:	41 83 c0 01          	add    r8d,0x1
   140006a8f:	c7 44 24 68 01 00 00 	mov    DWORD PTR [rsp+0x68],0x1
   140006a96:	00 
   140006a97:	e9 f7 f2 ff ff       	jmp    140005d93 <__gdtoa+0xa13>
   140006a9c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140006aa0:	8b 48 08             	mov    ecx,DWORD PTR [rax+0x8]
   140006aa3:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   140006aa8:	e8 13 07 00 00       	call   1400071c0 <__Balloc_D2A>
   140006aad:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   140006ab2:	49 89 c7             	mov    r15,rax
   140006ab5:	48 63 41 14          	movsxd rax,DWORD PTR [rcx+0x14]
   140006ab9:	48 8d 51 10          	lea    rdx,[rcx+0x10]
   140006abd:	49 8d 4f 10          	lea    rcx,[r15+0x10]
   140006ac1:	4c 8d 04 85 08 00 00 	lea    r8,[rax*4+0x8]
   140006ac8:	00 
   140006ac9:	e8 82 16 00 00       	call   140008150 <memcpy>
   140006ace:	ba 01 00 00 00       	mov    edx,0x1
   140006ad3:	4c 89 f9             	mov    rcx,r15
   140006ad6:	e8 65 0d 00 00       	call   140007840 <__lshift_D2A>
   140006adb:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140006ae0:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
   140006ae5:	e9 0d f6 ff ff       	jmp    1400060f7 <__gdtoa+0xd77>
   140006aea:	8b 4c 24 58          	mov    ecx,DWORD PTR [rsp+0x58]
   140006aee:	44 39 c1             	cmp    ecx,r8d
   140006af1:	89 c8                	mov    eax,ecx
   140006af3:	41 0f 4f c0          	cmovg  eax,r8d
   140006af7:	29 c1                	sub    ecx,eax
   140006af9:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140006b00:	41 29 c0             	sub    r8d,eax
   140006b03:	89 8c 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],ecx
   140006b0a:	8b 8c 24 88 00 00 00 	mov    ecx,DWORD PTR [rsp+0x88]
   140006b11:	89 94 24 88 00 00 00 	mov    DWORD PTR [rsp+0x88],edx
   140006b18:	29 c1                	sub    ecx,eax
   140006b1a:	89 4c 24 58          	mov    DWORD PTR [rsp+0x58],ecx
   140006b1e:	e9 0d fb ff ff       	jmp    140006630 <__gdtoa+0x12b0>
   140006b23:	c6 06 31             	mov    BYTE PTR [rsi],0x31
   140006b26:	4c 8d 5e 01          	lea    r11,[rsi+0x1]
   140006b2a:	31 c9                	xor    ecx,ecx
   140006b2c:	4c 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],r11
   140006b31:	e8 8a 07 00 00       	call   1400072c0 <__Bfree_D2A>
   140006b36:	c7 44 24 38 02 00 00 	mov    DWORD PTR [rsp+0x38],0x2
   140006b3d:	00 
   140006b3e:	4c 8b 5c 24 28       	mov    r11,QWORD PTR [rsp+0x28]
   140006b43:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   140006b4a:	00 
   140006b4b:	e9 ed f0 ff ff       	jmp    140005c3d <__gdtoa+0x8bd>
   140006b50:	45 89 e8             	mov    r8d,r13d
   140006b53:	48 89 74 24 50       	mov    QWORD PTR [rsp+0x50],rsi
   140006b58:	4d 89 f2             	mov    r10,r14
   140006b5b:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140006b60:	48 8b 74 24 68       	mov    rsi,QWORD PTR [rsp+0x68]
   140006b65:	4c 8b 6c 24 70       	mov    r13,QWORD PTR [rsp+0x70]
   140006b6a:	48 89 7c 24 58       	mov    QWORD PTR [rsp+0x58],rdi
   140006b6f:	4c 8b 74 24 78       	mov    r14,QWORD PTR [rsp+0x78]
   140006b74:	4c 8b a4 24 80 00 00 	mov    r12,QWORD PTR [rsp+0x80]
   140006b7b:	00 
   140006b7c:	41 83 f8 39          	cmp    r8d,0x39
   140006b80:	0f 84 61 02 00 00    	je     140006de7 <__gdtoa+0x1a67>
   140006b86:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   140006b8b:	41 83 c0 01          	add    r8d,0x1
   140006b8f:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   140006b94:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   140006b9b:	00 
   140006b9c:	45 88 02             	mov    BYTE PTR [r10],r8b
   140006b9f:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140006ba4:	e9 27 f7 ff ff       	jmp    1400062d0 <__gdtoa+0xf50>
   140006ba9:	48 89 f8             	mov    rax,rdi
   140006bac:	45 89 e8             	mov    r8d,r13d
   140006baf:	48 89 f7             	mov    rdi,rsi
   140006bb2:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140006bb7:	48 8b 74 24 68       	mov    rsi,QWORD PTR [rsp+0x68]
   140006bbc:	4c 8b 6c 24 70       	mov    r13,QWORD PTR [rsp+0x70]
   140006bc1:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140006bc6:	4c 8b 74 24 78       	mov    r14,QWORD PTR [rsp+0x78]
   140006bcb:	4c 8b a4 24 80 00 00 	mov    r12,QWORD PTR [rsp+0x80]
   140006bd2:	00 
   140006bd3:	e9 9c f8 ff ff       	jmp    140006474 <__gdtoa+0x10f4>
   140006bd8:	83 44 24 64 01       	add    DWORD PTR [rsp+0x64],0x1
   140006bdd:	b8 30 00 00 00       	mov    eax,0x30
   140006be2:	c6 06 30             	mov    BYTE PTR [rsi],0x30
   140006be5:	e9 0e ee ff ff       	jmp    1400059f8 <__gdtoa+0x678>
   140006bea:	66 0f ef c9          	pxor   xmm1,xmm1
   140006bee:	31 c0                	xor    eax,eax
   140006bf0:	ba 01 00 00 00       	mov    edx,0x1
   140006bf5:	66 0f 2e c1          	ucomisd xmm0,xmm1
   140006bf9:	0f 9a c0             	setp   al
   140006bfc:	0f 45 c2             	cmovne eax,edx
   140006bff:	c1 e0 04             	shl    eax,0x4
   140006c02:	89 44 24 40          	mov    DWORD PTR [rsp+0x40],eax
   140006c06:	8b 44 24 64          	mov    eax,DWORD PTR [rsp+0x64]
   140006c0a:	83 c0 01             	add    eax,0x1
   140006c0d:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140006c11:	e9 4a ef ff ff       	jmp    140005b60 <__gdtoa+0x7e0>
   140006c16:	85 d2                	test   edx,edx
   140006c18:	7e 59                	jle    140006c73 <__gdtoa+0x18f3>
   140006c1a:	48 89 d9             	mov    rcx,rbx
   140006c1d:	ba 01 00 00 00       	mov    edx,0x1
   140006c22:	4c 89 54 24 40       	mov    QWORD PTR [rsp+0x40],r10
   140006c27:	4c 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],r9
   140006c2c:	44 89 44 24 30       	mov    DWORD PTR [rsp+0x30],r8d
   140006c31:	e8 0a 0c 00 00       	call   140007840 <__lshift_D2A>
   140006c36:	48 8b 54 24 28       	mov    rdx,QWORD PTR [rsp+0x28]
   140006c3b:	48 89 c1             	mov    rcx,rax
   140006c3e:	48 89 c3             	mov    rbx,rax
   140006c41:	e8 3a 0d 00 00       	call   140007980 <__cmp_D2A>
   140006c46:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140006c4b:	44 8b 44 24 30       	mov    r8d,DWORD PTR [rsp+0x30]
   140006c50:	85 c0                	test   eax,eax
   140006c52:	4c 8b 54 24 40       	mov    r10,QWORD PTR [rsp+0x40]
   140006c57:	0f 8e 67 02 00 00    	jle    140006ec4 <__gdtoa+0x1b44>
   140006c5d:	41 83 f8 39          	cmp    r8d,0x39
   140006c61:	0f 84 01 02 00 00    	je     140006e68 <__gdtoa+0x1ae8>
   140006c67:	44 8d 47 31          	lea    r8d,[rdi+0x31]
   140006c6b:	c7 44 24 64 20 00 00 	mov    DWORD PTR [rsp+0x64],0x20
   140006c72:	00 
   140006c73:	83 7b 14 01          	cmp    DWORD PTR [rbx+0x14],0x1
   140006c77:	0f 8e 24 02 00 00    	jle    140006ea1 <__gdtoa+0x1b21>
   140006c7d:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   140006c82:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   140006c87:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   140006c8e:	00 
   140006c8f:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140006c94:	e9 cc fd ff ff       	jmp    140006a65 <__gdtoa+0x16e5>
   140006c99:	f2 0f 58 c0          	addsd  xmm0,xmm0
   140006c9d:	66 0f 2f c2          	comisd xmm0,xmm2
   140006ca1:	77 18                	ja     140006cbb <__gdtoa+0x193b>
   140006ca3:	66 0f 2e c2          	ucomisd xmm0,xmm2
   140006ca7:	0f 8a aa ee ff ff    	jp     140005b57 <__gdtoa+0x7d7>
   140006cad:	0f 85 a4 ee ff ff    	jne    140005b57 <__gdtoa+0x7d7>
   140006cb3:	a8 01                	test   al,0x1
   140006cb5:	0f 84 9c ee ff ff    	je     140005b57 <__gdtoa+0x7d7>
   140006cbb:	8b 7c 24 4c          	mov    edi,DWORD PTR [rsp+0x4c]
   140006cbf:	41 0f b6 43 ff       	movzx  eax,BYTE PTR [r11-0x1]
   140006cc4:	89 7c 24 64          	mov    DWORD PTR [rsp+0x64],edi
   140006cc8:	e9 23 ed ff ff       	jmp    1400059f0 <__gdtoa+0x670>
   140006ccd:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   140006cd2:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   140006cd5:	83 c0 01             	add    eax,0x1
   140006cd8:	39 44 24 28          	cmp    DWORD PTR [rsp+0x28],eax
   140006cdc:	0f 8e f6 f7 ff ff    	jle    1400064d8 <__gdtoa+0x1158>
   140006ce2:	83 44 24 58 01       	add    DWORD PTR [rsp+0x58],0x1
   140006ce7:	41 83 c0 01          	add    r8d,0x1
   140006ceb:	c7 44 24 68 01 00 00 	mov    DWORD PTR [rsp+0x68],0x1
   140006cf2:	00 
   140006cf3:	e9 e8 f7 ff ff       	jmp    1400064e0 <__gdtoa+0x1160>
   140006cf8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140006cff:	00 
   140006d00:	8b 44 24 28          	mov    eax,DWORD PTR [rsp+0x28]
   140006d04:	89 44 24 4c          	mov    DWORD PTR [rsp+0x4c],eax
   140006d08:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
   140006d0c:	89 44 24 60          	mov    DWORD PTR [rsp+0x60],eax
   140006d10:	e9 0c f1 ff ff       	jmp    140005e21 <__gdtoa+0xaa1>
   140006d15:	8b 4c 24 70          	mov    ecx,DWORD PTR [rsp+0x70]
   140006d19:	85 c9                	test   ecx,ecx
   140006d1b:	0f 8e e9 f1 ff ff    	jle    140005f0a <__gdtoa+0xb8a>
   140006d21:	f2 0f 59 05 b7 37 00 	mulsd  xmm0,QWORD PTR [rip+0x37b7]        # 14000a4e0 <.rdata+0x50>
   140006d28:	00 
   140006d29:	f2 0f 10 0d b7 37 00 	movsd  xmm1,QWORD PTR [rip+0x37b7]        # 14000a4e8 <.rdata+0x58>
   140006d30:	00 
   140006d31:	c7 44 24 64 ff ff ff 	mov    DWORD PTR [rsp+0x64],0xffffffff
   140006d38:	ff 
   140006d39:	f2 0f 59 c8          	mulsd  xmm1,xmm0
   140006d3d:	f2 0f 58 0d 93 37 00 	addsd  xmm1,QWORD PTR [rip+0x3793]        # 14000a4d8 <.rdata+0x48>
   140006d44:	00 
   140006d45:	66 48 0f 7e c8       	movq   rax,xmm1
   140006d4a:	66 0f 7e ca          	movd   edx,xmm1
   140006d4e:	48 c1 e8 20          	shr    rax,0x20
   140006d52:	2d 00 00 40 03       	sub    eax,0x3400000
   140006d57:	48 c1 e0 20          	shl    rax,0x20
   140006d5b:	48 09 c2             	or     rdx,rax
   140006d5e:	49 89 d1             	mov    r9,rdx
   140006d61:	e9 a4 eb ff ff       	jmp    14000590a <__gdtoa+0x58a>
   140006d66:	8b 44 24 50          	mov    eax,DWORD PTR [rsp+0x50]
   140006d6a:	85 c0                	test   eax,eax
   140006d6c:	0f 88 c0 f7 ff ff    	js     140006532 <__gdtoa+0x11b2>
   140006d72:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   140006d77:	8b 40 14             	mov    eax,DWORD PTR [rax+0x14]
   140006d7a:	85 c0                	test   eax,eax
   140006d7c:	0f 88 b0 f7 ff ff    	js     140006532 <__gdtoa+0x11b2>
   140006d82:	31 ed                	xor    ebp,ebp
   140006d84:	89 6c 24 64          	mov    DWORD PTR [rsp+0x64],ebp
   140006d88:	e9 b4 f1 ff ff       	jmp    140005f41 <__gdtoa+0xbc1>
   140006d8d:	c7 44 24 64 00 00 00 	mov    DWORD PTR [rsp+0x64],0x0
   140006d94:	00 
   140006d95:	e9 27 f2 ff ff       	jmp    140005fc1 <__gdtoa+0xc41>
   140006d9a:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   140006d9f:	45 31 c0             	xor    r8d,r8d
   140006da2:	ba 0a 00 00 00       	mov    edx,0xa
   140006da7:	44 88 5c 24 60       	mov    BYTE PTR [rsp+0x60],r11b
   140006dac:	e8 7f 05 00 00       	call   140007330 <__multadd_D2A>
   140006db1:	80 7c 24 60 00       	cmp    BYTE PTR [rsp+0x60],0x0
   140006db6:	4c 8b 4c 24 38       	mov    r9,QWORD PTR [rsp+0x38]
   140006dbb:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140006dc0:	0f 85 3a ff ff ff    	jne    140006d00 <__gdtoa+0x1980>
   140006dc6:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140006dca:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140006dce:	8b 44 24 28          	mov    eax,DWORD PTR [rsp+0x28]
   140006dd2:	89 44 24 4c          	mov    DWORD PTR [rsp+0x4c],eax
   140006dd6:	8b 44 24 70          	mov    eax,DWORD PTR [rsp+0x70]
   140006dda:	89 44 24 60          	mov    DWORD PTR [rsp+0x60],eax
   140006dde:	e9 d7 f2 ff ff       	jmp    1400060ba <__gdtoa+0xd3a>
   140006de3:	4d 8d 7a 01          	lea    r15,[r10+0x1]
   140006de7:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   140006dec:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   140006df1:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140006df6:	41 c6 02 39          	mov    BYTE PTR [r10],0x39
   140006dfa:	4c 89 f8             	mov    rax,r15
   140006dfd:	e9 a7 f8 ff ff       	jmp    1400066a9 <__gdtoa+0x1329>
   140006e02:	8b 44 24 60          	mov    eax,DWORD PTR [rsp+0x60]
   140006e06:	8b 8c 24 88 00 00 00 	mov    ecx,DWORD PTR [rsp+0x88]
   140006e0d:	8d 50 ff             	lea    edx,[rax-0x1]
   140006e10:	39 d1                	cmp    ecx,edx
   140006e12:	0f 8c 2e f9 ff ff    	jl     140006746 <__gdtoa+0x13c6>
   140006e18:	29 d1                	sub    ecx,edx
   140006e1a:	89 84 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],eax
   140006e21:	41 01 c0             	add    r8d,eax
   140006e24:	89 8c 24 80 00 00 00 	mov    DWORD PTR [rsp+0x80],ecx
   140006e2b:	8b 4c 24 58          	mov    ecx,DWORD PTR [rsp+0x58]
   140006e2f:	01 c8                	add    eax,ecx
   140006e31:	89 8c 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],ecx
   140006e38:	89 44 24 58          	mov    DWORD PTR [rsp+0x58],eax
   140006e3c:	e9 9d ee ff ff       	jmp    140005cde <__gdtoa+0x95e>
   140006e41:	8b 4b 18             	mov    ecx,DWORD PTR [rbx+0x18]
   140006e44:	85 c9                	test   ecx,ecx
   140006e46:	0f 85 52 fb ff ff    	jne    14000699e <__gdtoa+0x161e>
   140006e4c:	85 d2                	test   edx,edx
   140006e4e:	0f 8f c6 fd ff ff    	jg     140006c1a <__gdtoa+0x189a>
   140006e54:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   140006e59:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   140006e5e:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140006e63:	e9 fd fb ff ff       	jmp    140006a65 <__gdtoa+0x16e5>
   140006e68:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   140006e6d:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   140006e72:	4d 8d 7a 01          	lea    r15,[r10+0x1]
   140006e76:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140006e7b:	e9 76 ff ff ff       	jmp    140006df6 <__gdtoa+0x1a76>
   140006e80:	8b 54 24 58          	mov    edx,DWORD PTR [rsp+0x58]
   140006e84:	89 8c 24 ac 00 00 00 	mov    DWORD PTR [rsp+0xac],ecx
   140006e8b:	41 01 c8             	add    r8d,ecx
   140006e8e:	8d 04 0a             	lea    eax,[rdx+rcx*1]
   140006e91:	89 94 24 8c 00 00 00 	mov    DWORD PTR [rsp+0x8c],edx
   140006e98:	89 44 24 58          	mov    DWORD PTR [rsp+0x58],eax
   140006e9c:	e9 3d ee ff ff       	jmp    140005cde <__gdtoa+0x95e>
   140006ea1:	8b 53 18             	mov    edx,DWORD PTR [rbx+0x18]
   140006ea4:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   140006ea9:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   140006eae:	85 d2                	test   edx,edx
   140006eb0:	48 89 44 24 50       	mov    QWORD PTR [rsp+0x50],rax
   140006eb5:	74 22                	je     140006ed9 <__gdtoa+0x1b59>
   140006eb7:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   140006ebe:	00 
   140006ebf:	e9 a1 fb ff ff       	jmp    140006a65 <__gdtoa+0x16e5>
   140006ec4:	0f 85 a1 fd ff ff    	jne    140006c6b <__gdtoa+0x18eb>
   140006eca:	41 f6 c0 01          	test   r8b,0x1
   140006ece:	0f 85 89 fd ff ff    	jne    140006c5d <__gdtoa+0x18dd>
   140006ed4:	e9 92 fd ff ff       	jmp    140006c6b <__gdtoa+0x18eb>
   140006ed9:	8b 44 24 64          	mov    eax,DWORD PTR [rsp+0x64]
   140006edd:	89 44 24 40          	mov    DWORD PTR [rsp+0x40],eax
   140006ee1:	e9 7f fb ff ff       	jmp    140006a65 <__gdtoa+0x16e5>
   140006ee6:	66 0f ef c9          	pxor   xmm1,xmm1
   140006eea:	31 c0                	xor    eax,eax
   140006eec:	ba 01 00 00 00       	mov    edx,0x1
   140006ef1:	66 0f 2e c1          	ucomisd xmm0,xmm1
   140006ef5:	0f 9a c0             	setp   al
   140006ef8:	0f 45 c2             	cmovne eax,edx
   140006efb:	c1 e0 04             	shl    eax,0x4
   140006efe:	89 44 24 40          	mov    DWORD PTR [rsp+0x40],eax
   140006f02:	8b 44 24 64          	mov    eax,DWORD PTR [rsp+0x64]
   140006f06:	83 c0 01             	add    eax,0x1
   140006f09:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140006f0d:	e9 2b ed ff ff       	jmp    140005c3d <__gdtoa+0x8bd>
   140006f12:	c7 44 24 40 10 00 00 	mov    DWORD PTR [rsp+0x40],0x10
   140006f19:	00 
   140006f1a:	83 7b 14 01          	cmp    DWORD PTR [rbx+0x14],0x1
   140006f1e:	0f 8f 8d f3 ff ff    	jg     1400062b1 <__gdtoa+0xf31>
   140006f24:	31 c0                	xor    eax,eax
   140006f26:	83 7b 18 00          	cmp    DWORD PTR [rbx+0x18],0x0
   140006f2a:	0f 95 c0             	setne  al
   140006f2d:	c1 e0 04             	shl    eax,0x4
   140006f30:	89 44 24 40          	mov    DWORD PTR [rsp+0x40],eax
   140006f34:	e9 78 f3 ff ff       	jmp    1400062b1 <__gdtoa+0xf31>
   140006f39:	8b 44 24 4c          	mov    eax,DWORD PTR [rsp+0x4c]
   140006f3d:	c7 44 24 40 20 00 00 	mov    DWORD PTR [rsp+0x40],0x20
   140006f44:	00 
   140006f45:	83 c0 02             	add    eax,0x2
   140006f48:	89 44 24 38          	mov    DWORD PTR [rsp+0x38],eax
   140006f4c:	e9 ec ec ff ff       	jmp    140005c3d <__gdtoa+0x8bd>
   140006f51:	90                   	nop
   140006f52:	90                   	nop
   140006f53:	90                   	nop
   140006f54:	90                   	nop
   140006f55:	90                   	nop
   140006f56:	90                   	nop
   140006f57:	90                   	nop
   140006f58:	90                   	nop
   140006f59:	90                   	nop
   140006f5a:	90                   	nop
   140006f5b:	90                   	nop
   140006f5c:	90                   	nop
   140006f5d:	90                   	nop
   140006f5e:	90                   	nop
   140006f5f:	90                   	nop
   140006f60:	90                   	nop
   140006f61:	90                   	nop
   140006f62:	90                   	nop
   140006f63:	90                   	nop
   140006f64:	90                   	nop
   140006f65:	90                   	nop
   140006f66:	90                   	nop
   140006f67:	90                   	nop
   140006f68:	90                   	nop
   140006f69:	90                   	nop
   140006f6a:	90                   	nop
   140006f6b:	90                   	nop
   140006f6c:	90                   	nop
   140006f6d:	90                   	nop
   140006f6e:	90                   	nop
   140006f6f:	90                   	nop
   140006f70:	90                   	nop
   140006f71:	90                   	nop
   140006f72:	90                   	nop
   140006f73:	90                   	nop
   140006f74:	90                   	nop
   140006f75:	90                   	nop
   140006f76:	90                   	nop
   140006f77:	90                   	nop
   140006f78:	90                   	nop
   140006f79:	90                   	nop
   140006f7a:	90                   	nop
   140006f7b:	90                   	nop
   140006f7c:	90                   	nop
   140006f7d:	90                   	nop
   140006f7e:	90                   	nop
   140006f7f:	90                   	nop

0000000140006f80 <__rshift_D2A>:
   140006f80:	41 54                	push   r12
   140006f82:	55                   	push   rbp
   140006f83:	57                   	push   rdi
   140006f84:	56                   	push   rsi
   140006f85:	53                   	push   rbx
   140006f86:	4c 63 59 14          	movsxd r11,DWORD PTR [rcx+0x14]
   140006f8a:	89 d3                	mov    ebx,edx
   140006f8c:	49 89 c9             	mov    r9,rcx
   140006f8f:	c1 fb 05             	sar    ebx,0x5
   140006f92:	41 39 db             	cmp    r11d,ebx
   140006f95:	7f 19                	jg     140006fb0 <__rshift_D2A+0x30>
   140006f97:	41 c7 41 14 00 00 00 	mov    DWORD PTR [r9+0x14],0x0
   140006f9e:	00 
   140006f9f:	41 c7 41 18 00 00 00 	mov    DWORD PTR [r9+0x18],0x0
   140006fa6:	00 
   140006fa7:	5b                   	pop    rbx
   140006fa8:	5e                   	pop    rsi
   140006fa9:	5f                   	pop    rdi
   140006faa:	5d                   	pop    rbp
   140006fab:	41 5c                	pop    r12
   140006fad:	c3                   	ret
   140006fae:	66 90                	xchg   ax,ax
   140006fb0:	48 8d 69 18          	lea    rbp,[rcx+0x18]
   140006fb4:	48 63 db             	movsxd rbx,ebx
   140006fb7:	89 d7                	mov    edi,edx
   140006fb9:	4e 8d 54 9d 00       	lea    r10,[rbp+r11*4+0x0]
   140006fbe:	48 8d 74 9d 00       	lea    rsi,[rbp+rbx*4+0x0]
   140006fc3:	83 e7 1f             	and    edi,0x1f
   140006fc6:	74 78                	je     140007040 <__rshift_D2A+0xc0>
   140006fc8:	44 8b 06             	mov    r8d,DWORD PTR [rsi]
   140006fcb:	89 f9                	mov    ecx,edi
   140006fcd:	48 8d 56 04          	lea    rdx,[rsi+0x4]
   140006fd1:	41 d3 e8             	shr    r8d,cl
   140006fd4:	4c 39 d2             	cmp    rdx,r10
   140006fd7:	0f 83 a3 00 00 00    	jae    140007080 <__rshift_D2A+0x100>
   140006fdd:	41 bc 20 00 00 00    	mov    r12d,0x20
   140006fe3:	48 89 ee             	mov    rsi,rbp
   140006fe6:	41 29 fc             	sub    r12d,edi
   140006fe9:	90                   	nop
   140006fea:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140006ff1:	00 00 00 00 
   140006ff5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140006ffc:	00 00 00 00 
   140007000:	8b 02                	mov    eax,DWORD PTR [rdx]
   140007002:	44 89 e1             	mov    ecx,r12d
   140007005:	48 83 c6 04          	add    rsi,0x4
   140007009:	48 83 c2 04          	add    rdx,0x4
   14000700d:	d3 e0                	shl    eax,cl
   14000700f:	89 f9                	mov    ecx,edi
   140007011:	44 09 c0             	or     eax,r8d
   140007014:	89 46 fc             	mov    DWORD PTR [rsi-0x4],eax
   140007017:	44 8b 42 fc          	mov    r8d,DWORD PTR [rdx-0x4]
   14000701b:	41 d3 e8             	shr    r8d,cl
   14000701e:	4c 39 d2             	cmp    rdx,r10
   140007021:	72 dd                	jb     140007000 <__rshift_D2A+0x80>
   140007023:	49 29 db             	sub    r11,rbx
   140007026:	4a 8d 44 9d fc       	lea    rax,[rbp+r11*4-0x4]
   14000702b:	44 89 00             	mov    DWORD PTR [rax],r8d
   14000702e:	45 85 c0             	test   r8d,r8d
   140007031:	74 2b                	je     14000705e <__rshift_D2A+0xde>
   140007033:	48 83 c0 04          	add    rax,0x4
   140007037:	eb 25                	jmp    14000705e <__rshift_D2A+0xde>
   140007039:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140007040:	48 89 ef             	mov    rdi,rbp
   140007043:	4c 39 d6             	cmp    rsi,r10
   140007046:	0f 83 4b ff ff ff    	jae    140006f97 <__rshift_D2A+0x17>
   14000704c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140007050:	a5                   	movs   DWORD PTR [rdi],DWORD PTR [rsi]
   140007051:	4c 39 d6             	cmp    rsi,r10
   140007054:	72 fa                	jb     140007050 <__rshift_D2A+0xd0>
   140007056:	49 29 db             	sub    r11,rbx
   140007059:	4a 8d 44 9d 00       	lea    rax,[rbp+r11*4+0x0]
   14000705e:	48 29 e8             	sub    rax,rbp
   140007061:	48 c1 f8 02          	sar    rax,0x2
   140007065:	41 89 41 14          	mov    DWORD PTR [r9+0x14],eax
   140007069:	85 c0                	test   eax,eax
   14000706b:	0f 84 2e ff ff ff    	je     140006f9f <__rshift_D2A+0x1f>
   140007071:	5b                   	pop    rbx
   140007072:	5e                   	pop    rsi
   140007073:	5f                   	pop    rdi
   140007074:	5d                   	pop    rbp
   140007075:	41 5c                	pop    r12
   140007077:	c3                   	ret
   140007078:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000707f:	00 
   140007080:	45 89 41 18          	mov    DWORD PTR [r9+0x18],r8d
   140007084:	45 85 c0             	test   r8d,r8d
   140007087:	0f 84 0a ff ff ff    	je     140006f97 <__rshift_D2A+0x17>
   14000708d:	48 89 e8             	mov    rax,rbp
   140007090:	eb a1                	jmp    140007033 <__rshift_D2A+0xb3>
   140007092:	0f 1f 00             	nop    DWORD PTR [rax]
   140007095:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000709c:	00 00 00 00 

00000001400070a0 <__trailz_D2A>:
   1400070a0:	48 63 51 14          	movsxd rdx,DWORD PTR [rcx+0x14]
   1400070a4:	48 8d 41 18          	lea    rax,[rcx+0x18]
   1400070a8:	48 8d 0c 90          	lea    rcx,[rax+rdx*4]
   1400070ac:	31 d2                	xor    edx,edx
   1400070ae:	48 39 c8             	cmp    rax,rcx
   1400070b1:	72 19                	jb     1400070cc <__trailz_D2A+0x2c>
   1400070b3:	eb 2a                	jmp    1400070df <__trailz_D2A+0x3f>
   1400070b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400070bc:	00 00 00 00 
   1400070c0:	48 83 c0 04          	add    rax,0x4
   1400070c4:	83 c2 20             	add    edx,0x20
   1400070c7:	48 39 c8             	cmp    rax,rcx
   1400070ca:	73 13                	jae    1400070df <__trailz_D2A+0x3f>
   1400070cc:	44 8b 00             	mov    r8d,DWORD PTR [rax]
   1400070cf:	45 85 c0             	test   r8d,r8d
   1400070d2:	74 ec                	je     1400070c0 <__trailz_D2A+0x20>
   1400070d4:	48 39 c8             	cmp    rax,rcx
   1400070d7:	73 06                	jae    1400070df <__trailz_D2A+0x3f>
   1400070d9:	f3 0f bc 00          	tzcnt  eax,DWORD PTR [rax]
   1400070dd:	01 c2                	add    edx,eax
   1400070df:	89 d0                	mov    eax,edx
   1400070e1:	c3                   	ret
   1400070e2:	90                   	nop
   1400070e3:	90                   	nop
   1400070e4:	90                   	nop
   1400070e5:	90                   	nop
   1400070e6:	90                   	nop
   1400070e7:	90                   	nop
   1400070e8:	90                   	nop
   1400070e9:	90                   	nop
   1400070ea:	90                   	nop
   1400070eb:	90                   	nop
   1400070ec:	90                   	nop
   1400070ed:	90                   	nop
   1400070ee:	90                   	nop
   1400070ef:	90                   	nop
   1400070f0:	90                   	nop
   1400070f1:	90                   	nop
   1400070f2:	90                   	nop
   1400070f3:	90                   	nop
   1400070f4:	90                   	nop
   1400070f5:	90                   	nop
   1400070f6:	90                   	nop
   1400070f7:	90                   	nop
   1400070f8:	90                   	nop
   1400070f9:	90                   	nop
   1400070fa:	90                   	nop
   1400070fb:	90                   	nop
   1400070fc:	90                   	nop
   1400070fd:	90                   	nop
   1400070fe:	90                   	nop
   1400070ff:	90                   	nop

0000000140007100 <dtoa_lock>:
   140007100:	56                   	push   rsi
   140007101:	53                   	push   rbx
   140007102:	48 83 ec 28          	sub    rsp,0x28
   140007106:	8b 05 44 69 00 00    	mov    eax,DWORD PTR [rip+0x6944]        # 14000da50 <dtoa_CS_init>
   14000710c:	89 ce                	mov    esi,ecx
   14000710e:	83 f8 02             	cmp    eax,0x2
   140007111:	74 3d                	je     140007150 <dtoa_lock+0x50>
   140007113:	85 c0                	test   eax,eax
   140007115:	74 59                	je     140007170 <dtoa_lock+0x70>
   140007117:	83 f8 01             	cmp    eax,0x1
   14000711a:	75 2b                	jne    140007147 <dtoa_lock+0x47>
   14000711c:	48 8b 1d 85 72 00 00 	mov    rbx,QWORD PTR [rip+0x7285]        # 14000e3a8 <__imp_Sleep>
   140007123:	66 90                	xchg   ax,ax
   140007125:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000712c:	00 00 00 00 
   140007130:	b9 01 00 00 00       	mov    ecx,0x1
   140007135:	ff d3                	call   rbx
   140007137:	8b 05 13 69 00 00    	mov    eax,DWORD PTR [rip+0x6913]        # 14000da50 <dtoa_CS_init>
   14000713d:	83 f8 01             	cmp    eax,0x1
   140007140:	74 ee                	je     140007130 <dtoa_lock+0x30>
   140007142:	83 f8 02             	cmp    eax,0x2
   140007145:	74 09                	je     140007150 <dtoa_lock+0x50>
   140007147:	48 83 c4 28          	add    rsp,0x28
   14000714b:	5b                   	pop    rbx
   14000714c:	5e                   	pop    rsi
   14000714d:	c3                   	ret
   14000714e:	66 90                	xchg   ax,ax
   140007150:	48 89 f1             	mov    rcx,rsi
   140007153:	48 8d 05 06 69 00 00 	lea    rax,[rip+0x6906]        # 14000da60 <dtoa_CritSec>
   14000715a:	48 f7 d9             	neg    rcx
   14000715d:	83 e1 28             	and    ecx,0x28
   140007160:	48 01 c1             	add    rcx,rax
   140007163:	48 83 c4 28          	add    rsp,0x28
   140007167:	5b                   	pop    rbx
   140007168:	5e                   	pop    rsi
   140007169:	48 ff 25 10 72 00 00 	rex.W jmp QWORD PTR [rip+0x7210]        # 14000e380 <__imp_EnterCriticalSection>
   140007170:	ba 01 00 00 00       	mov    edx,0x1
   140007175:	f0 0f b1 15 d3 68 00 	lock cmpxchg DWORD PTR [rip+0x68d3],edx        # 14000da50 <dtoa_CS_init>
   14000717c:	00 
   14000717d:	85 c0                	test   eax,eax
   14000717f:	75 24                	jne    1400071a5 <dtoa_lock+0xa5>
   140007181:	48 8b 1d 08 72 00 00 	mov    rbx,QWORD PTR [rip+0x7208]        # 14000e390 <__imp_InitializeCriticalSection>
   140007188:	48 8d 0d d1 68 00 00 	lea    rcx,[rip+0x68d1]        # 14000da60 <dtoa_CritSec>
   14000718f:	ff d3                	call   rbx
   140007191:	48 8d 0d f0 68 00 00 	lea    rcx,[rip+0x68f0]        # 14000da88 <dtoa_CritSec+0x28>
   140007198:	ff d3                	call   rbx
   14000719a:	b8 02 00 00 00       	mov    eax,0x2
   14000719f:	87 05 ab 68 00 00    	xchg   DWORD PTR [rip+0x68ab],eax        # 14000da50 <dtoa_CS_init>
   1400071a5:	8b 05 a5 68 00 00    	mov    eax,DWORD PTR [rip+0x68a5]        # 14000da50 <dtoa_CS_init>
   1400071ab:	83 f8 01             	cmp    eax,0x1
   1400071ae:	0f 84 68 ff ff ff    	je     14000711c <dtoa_lock+0x1c>
   1400071b4:	eb 8c                	jmp    140007142 <dtoa_lock+0x42>
   1400071b6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   1400071bd:	00 00 00 

00000001400071c0 <__Balloc_D2A>:
   1400071c0:	56                   	push   rsi
   1400071c1:	53                   	push   rbx
   1400071c2:	48 83 ec 38          	sub    rsp,0x38
   1400071c6:	89 cb                	mov    ebx,ecx
   1400071c8:	31 c9                	xor    ecx,ecx
   1400071ca:	e8 31 ff ff ff       	call   140007100 <dtoa_lock>
   1400071cf:	83 fb 09             	cmp    ebx,0x9
   1400071d2:	7f 3c                	jg     140007210 <__Balloc_D2A+0x50>
   1400071d4:	48 8d 15 25 68 00 00 	lea    rdx,[rip+0x6825]        # 14000da00 <freelist>
   1400071db:	48 63 cb             	movsxd rcx,ebx
   1400071de:	48 8b 04 ca          	mov    rax,QWORD PTR [rdx+rcx*8]
   1400071e2:	48 85 c0             	test   rax,rax
   1400071e5:	74 79                	je     140007260 <__Balloc_D2A+0xa0>
   1400071e7:	4c 8b 00             	mov    r8,QWORD PTR [rax]
   1400071ea:	83 3d 5f 68 00 00 02 	cmp    DWORD PTR [rip+0x685f],0x2        # 14000da50 <dtoa_CS_init>
   1400071f1:	4c 89 04 ca          	mov    QWORD PTR [rdx+rcx*8],r8
   1400071f5:	75 55                	jne    14000724c <__Balloc_D2A+0x8c>
   1400071f7:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   1400071fc:	48 8d 0d 5d 68 00 00 	lea    rcx,[rip+0x685d]        # 14000da60 <dtoa_CritSec>
   140007203:	ff 15 8f 71 00 00    	call   QWORD PTR [rip+0x718f]        # 14000e398 <__imp_LeaveCriticalSection>
   140007209:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   14000720e:	eb 3c                	jmp    14000724c <__Balloc_D2A+0x8c>
   140007210:	89 d9                	mov    ecx,ebx
   140007212:	be 01 00 00 00       	mov    esi,0x1
   140007217:	d3 e6                	shl    esi,cl
   140007219:	8d 46 ff             	lea    eax,[rsi-0x1]
   14000721c:	48 98                	cdqe
   14000721e:	48 8d 0c 85 27 00 00 	lea    rcx,[rax*4+0x27]
   140007225:	00 
   140007226:	48 b8 f8 ff ff ff 07 	movabs rax,0x7fffffff8
   14000722d:	00 00 00 
   140007230:	48 21 c1             	and    rcx,rax
   140007233:	e8 68 0f 00 00       	call   1400081a0 <malloc>
   140007238:	48 85 c0             	test   rax,rax
   14000723b:	74 17                	je     140007254 <__Balloc_D2A+0x94>
   14000723d:	83 3d 0c 68 00 00 02 	cmp    DWORD PTR [rip+0x680c],0x2        # 14000da50 <dtoa_CS_init>
   140007244:	89 58 08             	mov    DWORD PTR [rax+0x8],ebx
   140007247:	89 70 0c             	mov    DWORD PTR [rax+0xc],esi
   14000724a:	74 ab                	je     1400071f7 <__Balloc_D2A+0x37>
   14000724c:	48 c7 40 10 00 00 00 	mov    QWORD PTR [rax+0x10],0x0
   140007253:	00 
   140007254:	48 83 c4 38          	add    rsp,0x38
   140007258:	5b                   	pop    rbx
   140007259:	5e                   	pop    rsi
   14000725a:	c3                   	ret
   14000725b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140007260:	89 d9                	mov    ecx,ebx
   140007262:	be 01 00 00 00       	mov    esi,0x1
   140007267:	4c 8d 05 92 5e 00 00 	lea    r8,[rip+0x5e92]        # 14000d100 <private_mem>
   14000726e:	d3 e6                	shl    esi,cl
   140007270:	8d 46 ff             	lea    eax,[rsi-0x1]
   140007273:	48 8d 0c 85 27 00 00 	lea    rcx,[rax*4+0x27]
   14000727a:	00 
   14000727b:	48 8b 05 de 1d 00 00 	mov    rax,QWORD PTR [rip+0x1dde]        # 140009060 <pmem_next>
   140007282:	48 89 c2             	mov    rdx,rax
   140007285:	4c 29 c2             	sub    rdx,r8
   140007288:	49 89 c8             	mov    r8,rcx
   14000728b:	48 c1 fa 03          	sar    rdx,0x3
   14000728f:	49 c1 e8 03          	shr    r8,0x3
   140007293:	4c 01 c2             	add    rdx,r8
   140007296:	48 81 fa 20 01 00 00 	cmp    rdx,0x120
   14000729d:	0f 87 6d ff ff ff    	ja     140007210 <__Balloc_D2A+0x50>
   1400072a3:	48 ba f8 ff ff ff 07 	movabs rdx,0x7fffffff8
   1400072aa:	00 00 00 
   1400072ad:	48 21 d1             	and    rcx,rdx
   1400072b0:	48 01 c1             	add    rcx,rax
   1400072b3:	48 89 0d a6 1d 00 00 	mov    QWORD PTR [rip+0x1da6],rcx        # 140009060 <pmem_next>
   1400072ba:	eb 81                	jmp    14000723d <__Balloc_D2A+0x7d>
   1400072bc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

00000001400072c0 <__Bfree_D2A>:
   1400072c0:	48 83 ec 38          	sub    rsp,0x38
   1400072c4:	48 85 c9             	test   rcx,rcx
   1400072c7:	74 47                	je     140007310 <__Bfree_D2A+0x50>
   1400072c9:	83 79 08 09          	cmp    DWORD PTR [rcx+0x8],0x9
   1400072cd:	7e 11                	jle    1400072e0 <__Bfree_D2A+0x20>
   1400072cf:	48 83 c4 38          	add    rsp,0x38
   1400072d3:	e9 c0 0e 00 00       	jmp    140008198 <free>
   1400072d8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400072df:	00 
   1400072e0:	48 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],rcx
   1400072e5:	31 c9                	xor    ecx,ecx
   1400072e7:	e8 14 fe ff ff       	call   140007100 <dtoa_lock>
   1400072ec:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   1400072f1:	48 8d 15 08 67 00 00 	lea    rdx,[rip+0x6708]        # 14000da00 <freelist>
   1400072f8:	83 3d 51 67 00 00 02 	cmp    DWORD PTR [rip+0x6751],0x2        # 14000da50 <dtoa_CS_init>
   1400072ff:	48 63 48 08          	movsxd rcx,DWORD PTR [rax+0x8]
   140007303:	4c 8b 04 ca          	mov    r8,QWORD PTR [rdx+rcx*8]
   140007307:	48 89 04 ca          	mov    QWORD PTR [rdx+rcx*8],rax
   14000730b:	4c 89 00             	mov    QWORD PTR [rax],r8
   14000730e:	74 08                	je     140007318 <__Bfree_D2A+0x58>
   140007310:	48 83 c4 38          	add    rsp,0x38
   140007314:	c3                   	ret
   140007315:	0f 1f 00             	nop    DWORD PTR [rax]
   140007318:	48 8d 0d 41 67 00 00 	lea    rcx,[rip+0x6741]        # 14000da60 <dtoa_CritSec>
   14000731f:	48 83 c4 38          	add    rsp,0x38
   140007323:	48 ff 25 6e 70 00 00 	rex.W jmp QWORD PTR [rip+0x706e]        # 14000e398 <__imp_LeaveCriticalSection>
   14000732a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000140007330 <__multadd_D2A>:
   140007330:	53                   	push   rbx
   140007331:	48 83 ec 30          	sub    rsp,0x30
   140007335:	44 8b 59 14          	mov    r11d,DWORD PTR [rcx+0x14]
   140007339:	49 89 c9             	mov    r9,rcx
   14000733c:	4d 63 d0             	movsxd r10,r8d
   14000733f:	48 63 d2             	movsxd rdx,edx
   140007342:	31 c9                	xor    ecx,ecx
   140007344:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140007349:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007350:	00 00 00 00 
   140007354:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000735b:	00 00 00 00 
   14000735f:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007366:	00 00 00 00 
   14000736a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007371:	00 00 00 00 
   140007375:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000737c:	00 00 00 00 
   140007380:	41 8b 44 89 18       	mov    eax,DWORD PTR [r9+rcx*4+0x18]
   140007385:	48 0f af c2          	imul   rax,rdx
   140007389:	4c 01 d0             	add    rax,r10
   14000738c:	41 89 44 89 18       	mov    DWORD PTR [r9+rcx*4+0x18],eax
   140007391:	49 89 c2             	mov    r10,rax
   140007394:	48 83 c1 01          	add    rcx,0x1
   140007398:	49 c1 ea 20          	shr    r10,0x20
   14000739c:	41 39 cb             	cmp    r11d,ecx
   14000739f:	7f df                	jg     140007380 <__multadd_D2A+0x50>
   1400073a1:	4c 89 cb             	mov    rbx,r9
   1400073a4:	4d 85 d2             	test   r10,r10
   1400073a7:	74 19                	je     1400073c2 <__multadd_D2A+0x92>
   1400073a9:	45 39 59 0c          	cmp    DWORD PTR [r9+0xc],r11d
   1400073ad:	7e 21                	jle    1400073d0 <__multadd_D2A+0xa0>
   1400073af:	49 63 c3             	movsxd rax,r11d
   1400073b2:	41 83 c3 01          	add    r11d,0x1
   1400073b6:	4c 89 cb             	mov    rbx,r9
   1400073b9:	45 89 54 81 18       	mov    DWORD PTR [r9+rax*4+0x18],r10d
   1400073be:	45 89 59 14          	mov    DWORD PTR [r9+0x14],r11d
   1400073c2:	48 89 d8             	mov    rax,rbx
   1400073c5:	48 83 c4 30          	add    rsp,0x30
   1400073c9:	5b                   	pop    rbx
   1400073ca:	c3                   	ret
   1400073cb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400073d0:	41 8b 41 08          	mov    eax,DWORD PTR [r9+0x8]
   1400073d4:	44 89 5c 24 2c       	mov    DWORD PTR [rsp+0x2c],r11d
   1400073d9:	4c 89 54 24 20       	mov    QWORD PTR [rsp+0x20],r10
   1400073de:	8d 48 01             	lea    ecx,[rax+0x1]
   1400073e1:	4c 89 4c 24 40       	mov    QWORD PTR [rsp+0x40],r9
   1400073e6:	e8 d5 fd ff ff       	call   1400071c0 <__Balloc_D2A>
   1400073eb:	48 89 c3             	mov    rbx,rax
   1400073ee:	48 85 c0             	test   rax,rax
   1400073f1:	74 cf                	je     1400073c2 <__multadd_D2A+0x92>
   1400073f3:	4c 8b 4c 24 40       	mov    r9,QWORD PTR [rsp+0x40]
   1400073f8:	48 8d 4b 10          	lea    rcx,[rbx+0x10]
   1400073fc:	49 63 41 14          	movsxd rax,DWORD PTR [r9+0x14]
   140007400:	49 8d 51 10          	lea    rdx,[r9+0x10]
   140007404:	4c 8d 04 85 08 00 00 	lea    r8,[rax*4+0x8]
   14000740b:	00 
   14000740c:	e8 3f 0d 00 00       	call   140008150 <memcpy>
   140007411:	48 8b 4c 24 40       	mov    rcx,QWORD PTR [rsp+0x40]
   140007416:	e8 a5 fe ff ff       	call   1400072c0 <__Bfree_D2A>
   14000741b:	44 8b 5c 24 2c       	mov    r11d,DWORD PTR [rsp+0x2c]
   140007420:	4c 8b 54 24 20       	mov    r10,QWORD PTR [rsp+0x20]
   140007425:	49 89 d9             	mov    r9,rbx
   140007428:	eb 85                	jmp    1400073af <__multadd_D2A+0x7f>
   14000742a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000140007430 <__i2b_D2A>:
   140007430:	53                   	push   rbx
   140007431:	48 83 ec 30          	sub    rsp,0x30
   140007435:	89 cb                	mov    ebx,ecx
   140007437:	31 c9                	xor    ecx,ecx
   140007439:	e8 c2 fc ff ff       	call   140007100 <dtoa_lock>
   14000743e:	48 8b 05 c3 65 00 00 	mov    rax,QWORD PTR [rip+0x65c3]        # 14000da08 <freelist+0x8>
   140007445:	48 85 c0             	test   rax,rax
   140007448:	74 2e                	je     140007478 <__i2b_D2A+0x48>
   14000744a:	48 8b 10             	mov    rdx,QWORD PTR [rax]
   14000744d:	83 3d fc 65 00 00 02 	cmp    DWORD PTR [rip+0x65fc],0x2        # 14000da50 <dtoa_CS_init>
   140007454:	48 89 15 ad 65 00 00 	mov    QWORD PTR [rip+0x65ad],rdx        # 14000da08 <freelist+0x8>
   14000745b:	74 66                	je     1400074c3 <__i2b_D2A+0x93>
   14000745d:	48 ba 00 00 00 00 01 	movabs rdx,0x100000000
   140007464:	00 00 00 
   140007467:	89 58 18             	mov    DWORD PTR [rax+0x18],ebx
   14000746a:	48 89 50 10          	mov    QWORD PTR [rax+0x10],rdx
   14000746e:	48 83 c4 30          	add    rsp,0x30
   140007472:	5b                   	pop    rbx
   140007473:	c3                   	ret
   140007474:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140007478:	48 8b 05 e1 1b 00 00 	mov    rax,QWORD PTR [rip+0x1be1]        # 140009060 <pmem_next>
   14000747f:	48 8d 0d 7a 5c 00 00 	lea    rcx,[rip+0x5c7a]        # 14000d100 <private_mem>
   140007486:	48 89 c2             	mov    rdx,rax
   140007489:	48 29 ca             	sub    rdx,rcx
   14000748c:	48 c1 fa 03          	sar    rdx,0x3
   140007490:	48 83 c2 05          	add    rdx,0x5
   140007494:	48 81 fa 20 01 00 00 	cmp    rdx,0x120
   14000749b:	76 43                	jbe    1400074e0 <__i2b_D2A+0xb0>
   14000749d:	b9 28 00 00 00       	mov    ecx,0x28
   1400074a2:	e8 f9 0c 00 00       	call   1400081a0 <malloc>
   1400074a7:	48 85 c0             	test   rax,rax
   1400074aa:	74 c2                	je     14000746e <__i2b_D2A+0x3e>
   1400074ac:	48 ba 01 00 00 00 02 	movabs rdx,0x200000001
   1400074b3:	00 00 00 
   1400074b6:	83 3d 93 65 00 00 02 	cmp    DWORD PTR [rip+0x6593],0x2        # 14000da50 <dtoa_CS_init>
   1400074bd:	48 89 50 08          	mov    QWORD PTR [rax+0x8],rdx
   1400074c1:	75 9a                	jne    14000745d <__i2b_D2A+0x2d>
   1400074c3:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   1400074c8:	48 8d 0d 91 65 00 00 	lea    rcx,[rip+0x6591]        # 14000da60 <dtoa_CritSec>
   1400074cf:	ff 15 c3 6e 00 00    	call   QWORD PTR [rip+0x6ec3]        # 14000e398 <__imp_LeaveCriticalSection>
   1400074d5:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   1400074da:	eb 81                	jmp    14000745d <__i2b_D2A+0x2d>
   1400074dc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400074e0:	48 8d 50 28          	lea    rdx,[rax+0x28]
   1400074e4:	48 89 15 75 1b 00 00 	mov    QWORD PTR [rip+0x1b75],rdx        # 140009060 <pmem_next>
   1400074eb:	eb bf                	jmp    1400074ac <__i2b_D2A+0x7c>
   1400074ed:	0f 1f 00             	nop    DWORD PTR [rax]

00000001400074f0 <__mult_D2A>:
   1400074f0:	41 57                	push   r15
   1400074f2:	41 56                	push   r14
   1400074f4:	41 55                	push   r13
   1400074f6:	41 54                	push   r12
   1400074f8:	55                   	push   rbp
   1400074f9:	57                   	push   rdi
   1400074fa:	56                   	push   rsi
   1400074fb:	53                   	push   rbx
   1400074fc:	48 83 ec 38          	sub    rsp,0x38
   140007500:	48 63 79 14          	movsxd rdi,DWORD PTR [rcx+0x14]
   140007504:	48 63 42 14          	movsxd rax,DWORD PTR [rdx+0x14]
   140007508:	4c 63 ef             	movsxd r13,edi
   14000750b:	39 c7                	cmp    edi,eax
   14000750d:	4c 0f 4c e8          	cmovl  r13,rax
   140007511:	48 0f 4d f8          	cmovge rdi,rax
   140007515:	49 89 ce             	mov    r14,rcx
   140007518:	4c 0f 4c f2          	cmovl  r14,rdx
   14000751c:	41 8d 5c 3d 00       	lea    ebx,[r13+rdi*1+0x0]
   140007521:	48 0f 4c d1          	cmovl  rdx,rcx
   140007525:	31 c9                	xor    ecx,ecx
   140007527:	41 39 5e 0c          	cmp    DWORD PTR [r14+0xc],ebx
   14000752b:	48 89 d5             	mov    rbp,rdx
   14000752e:	0f 9c c1             	setl   cl
   140007531:	41 03 4e 08          	add    ecx,DWORD PTR [r14+0x8]
   140007535:	e8 86 fc ff ff       	call   1400071c0 <__Balloc_D2A>
   14000753a:	48 89 c1             	mov    rcx,rax
   14000753d:	48 85 c0             	test   rax,rax
   140007540:	0f 84 5d 01 00 00    	je     1400076a3 <__mult_D2A+0x1b3>
   140007546:	48 8d 70 18          	lea    rsi,[rax+0x18]
   14000754a:	48 63 c3             	movsxd rax,ebx
   14000754d:	48 8d 14 86          	lea    rdx,[rsi+rax*4]
   140007551:	48 39 d6             	cmp    rsi,rdx
   140007554:	73 60                	jae    1400075b6 <__mult_D2A+0xc6>
   140007556:	48 89 f0             	mov    rax,rsi
   140007559:	c7 06 00 00 00 00    	mov    DWORD PTR [rsi],0x0
   14000755f:	48 f7 d0             	not    rax
   140007562:	48 01 d0             	add    rax,rdx
   140007565:	48 c1 e8 02          	shr    rax,0x2
   140007569:	49 89 c0             	mov    r8,rax
   14000756c:	48 8d 41 1c          	lea    rax,[rcx+0x1c]
   140007570:	48 39 d0             	cmp    rax,rdx
   140007573:	73 41                	jae    1400075b6 <__mult_D2A+0xc6>
   140007575:	41 83 e0 01          	and    r8d,0x1
   140007579:	74 25                	je     1400075a0 <__mult_D2A+0xb0>
   14000757b:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140007581:	48 8d 41 20          	lea    rax,[rcx+0x20]
   140007585:	48 39 d0             	cmp    rax,rdx
   140007588:	73 2c                	jae    1400075b6 <__mult_D2A+0xc6>
   14000758a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007591:	00 00 00 00 
   140007595:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000759c:	00 00 00 00 
   1400075a0:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   1400075a6:	48 83 c0 08          	add    rax,0x8
   1400075aa:	c7 40 fc 00 00 00 00 	mov    DWORD PTR [rax-0x4],0x0
   1400075b1:	48 39 d0             	cmp    rax,rdx
   1400075b4:	72 ea                	jb     1400075a0 <__mult_D2A+0xb0>
   1400075b6:	4c 8d 4d 18          	lea    r9,[rbp+0x18]
   1400075ba:	49 8d 2c b9          	lea    rbp,[r9+rdi*4]
   1400075be:	49 39 e9             	cmp    r9,rbp
   1400075c1:	0f 83 c3 00 00 00    	jae    14000768a <__mult_D2A+0x19a>
   1400075c7:	4d 8d 66 18          	lea    r12,[r14+0x18]
   1400075cb:	49 8d 46 19          	lea    rax,[r14+0x19]
   1400075cf:	89 5c 24 2c          	mov    DWORD PTR [rsp+0x2c],ebx
   1400075d3:	48 89 d3             	mov    rbx,rdx
   1400075d6:	4b 8d 3c ac          	lea    rdi,[r12+r13*4]
   1400075da:	4c 89 64 24 20       	mov    QWORD PTR [rsp+0x20],r12
   1400075df:	48 39 c7             	cmp    rdi,rax
   1400075e2:	48 89 f8             	mov    rax,rdi
   1400075e5:	41 0f 93 c5          	setae  r13b
   1400075e9:	4c 29 f0             	sub    rax,r14
   1400075ec:	45 31 ff             	xor    r15d,r15d
   1400075ef:	48 83 e8 19          	sub    rax,0x19
   1400075f3:	48 c1 e8 02          	shr    rax,0x2
   1400075f7:	49 89 c6             	mov    r14,rax
   1400075fa:	eb 0d                	jmp    140007609 <__mult_D2A+0x119>
   1400075fc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140007600:	48 83 c6 04          	add    rsi,0x4
   140007604:	49 39 e9             	cmp    r9,rbp
   140007607:	73 7a                	jae    140007683 <__mult_D2A+0x193>
   140007609:	45 8b 19             	mov    r11d,DWORD PTR [r9]
   14000760c:	49 83 c1 04          	add    r9,0x4
   140007610:	45 85 db             	test   r11d,r11d
   140007613:	74 eb                	je     140007600 <__mult_D2A+0x110>
   140007615:	48 8b 54 24 20       	mov    rdx,QWORD PTR [rsp+0x20]
   14000761a:	49 89 f0             	mov    r8,rsi
   14000761d:	45 31 d2             	xor    r10d,r10d
   140007620:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   140007627:	00 00 00 
   14000762a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007631:	00 00 00 00 
   140007635:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   14000763c:	00 00 00 00 
   140007640:	8b 02                	mov    eax,DWORD PTR [rdx]
   140007642:	45 8b 20             	mov    r12d,DWORD PTR [r8]
   140007645:	48 83 c2 04          	add    rdx,0x4
   140007649:	49 83 c0 04          	add    r8,0x4
   14000764d:	49 0f af c3          	imul   rax,r11
   140007651:	4c 01 e0             	add    rax,r12
   140007654:	4c 01 d0             	add    rax,r10
   140007657:	49 89 c2             	mov    r10,rax
   14000765a:	41 89 40 fc          	mov    DWORD PTR [r8-0x4],eax
   14000765e:	49 c1 ea 20          	shr    r10,0x20
   140007662:	48 39 fa             	cmp    rdx,rdi
   140007665:	72 d9                	jb     140007640 <__mult_D2A+0x150>
   140007667:	45 84 ed             	test   r13b,r13b
   14000766a:	4a 8d 04 b5 00 00 00 	lea    rax,[r14*4+0x0]
   140007671:	00 
   140007672:	49 0f 44 c7          	cmove  rax,r15
   140007676:	48 83 c6 04          	add    rsi,0x4
   14000767a:	44 89 14 06          	mov    DWORD PTR [rsi+rax*1],r10d
   14000767e:	49 39 e9             	cmp    r9,rbp
   140007681:	72 86                	jb     140007609 <__mult_D2A+0x119>
   140007683:	48 89 da             	mov    rdx,rbx
   140007686:	8b 5c 24 2c          	mov    ebx,DWORD PTR [rsp+0x2c]
   14000768a:	85 db                	test   ebx,ebx
   14000768c:	7f 07                	jg     140007695 <__mult_D2A+0x1a5>
   14000768e:	eb 10                	jmp    1400076a0 <__mult_D2A+0x1b0>
   140007690:	83 eb 01             	sub    ebx,0x1
   140007693:	74 0b                	je     1400076a0 <__mult_D2A+0x1b0>
   140007695:	8b 42 fc             	mov    eax,DWORD PTR [rdx-0x4]
   140007698:	48 83 ea 04          	sub    rdx,0x4
   14000769c:	85 c0                	test   eax,eax
   14000769e:	74 f0                	je     140007690 <__mult_D2A+0x1a0>
   1400076a0:	89 59 14             	mov    DWORD PTR [rcx+0x14],ebx
   1400076a3:	48 89 c8             	mov    rax,rcx
   1400076a6:	48 83 c4 38          	add    rsp,0x38
   1400076aa:	5b                   	pop    rbx
   1400076ab:	5e                   	pop    rsi
   1400076ac:	5f                   	pop    rdi
   1400076ad:	5d                   	pop    rbp
   1400076ae:	41 5c                	pop    r12
   1400076b0:	41 5d                	pop    r13
   1400076b2:	41 5e                	pop    r14
   1400076b4:	41 5f                	pop    r15
   1400076b6:	c3                   	ret
   1400076b7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   1400076be:	00 00 

00000001400076c0 <__pow5mult_D2A>:
   1400076c0:	55                   	push   rbp
   1400076c1:	57                   	push   rdi
   1400076c2:	56                   	push   rsi
   1400076c3:	53                   	push   rbx
   1400076c4:	48 83 ec 28          	sub    rsp,0x28
   1400076c8:	89 d0                	mov    eax,edx
   1400076ca:	48 89 cd             	mov    rbp,rcx
   1400076cd:	89 d6                	mov    esi,edx
   1400076cf:	83 e0 03             	and    eax,0x3
   1400076d2:	0f 85 98 00 00 00    	jne    140007770 <__pow5mult_D2A+0xb0>
   1400076d8:	c1 fe 02             	sar    esi,0x2
   1400076db:	48 89 eb             	mov    rbx,rbp
   1400076de:	0f 84 af 00 00 00    	je     140007793 <__pow5mult_D2A+0xd3>
   1400076e4:	48 8b 3d f5 59 00 00 	mov    rdi,QWORD PTR [rip+0x59f5]        # 14000d0e0 <p5s>
   1400076eb:	48 85 ff             	test   rdi,rdi
   1400076ee:	75 1d                	jne    14000770d <__pow5mult_D2A+0x4d>
   1400076f0:	e9 ca 00 00 00       	jmp    1400077bf <__pow5mult_D2A+0xff>
   1400076f5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400076fc:	00 00 00 00 
   140007700:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
   140007703:	d1 fe                	sar    esi,1
   140007705:	48 85 db             	test   rbx,rbx
   140007708:	74 33                	je     14000773d <__pow5mult_D2A+0x7d>
   14000770a:	48 89 df             	mov    rdi,rbx
   14000770d:	40 f6 c6 01          	test   sil,0x1
   140007711:	74 ed                	je     140007700 <__pow5mult_D2A+0x40>
   140007713:	48 89 fa             	mov    rdx,rdi
   140007716:	48 89 e9             	mov    rcx,rbp
   140007719:	e8 d2 fd ff ff       	call   1400074f0 <__mult_D2A>
   14000771e:	48 89 c3             	mov    rbx,rax
   140007721:	48 85 c0             	test   rax,rax
   140007724:	74 6d                	je     140007793 <__pow5mult_D2A+0xd3>
   140007726:	48 89 e9             	mov    rcx,rbp
   140007729:	e8 92 fb ff ff       	call   1400072c0 <__Bfree_D2A>
   14000772e:	d1 fe                	sar    esi,1
   140007730:	74 61                	je     140007793 <__pow5mult_D2A+0xd3>
   140007732:	48 89 dd             	mov    rbp,rbx
   140007735:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
   140007738:	48 85 db             	test   rbx,rbx
   14000773b:	75 cd                	jne    14000770a <__pow5mult_D2A+0x4a>
   14000773d:	b9 01 00 00 00       	mov    ecx,0x1
   140007742:	e8 b9 f9 ff ff       	call   140007100 <dtoa_lock>
   140007747:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
   14000774a:	48 85 db             	test   rbx,rbx
   14000774d:	74 51                	je     1400077a0 <__pow5mult_D2A+0xe0>
   14000774f:	83 3d fa 62 00 00 02 	cmp    DWORD PTR [rip+0x62fa],0x2        # 14000da50 <dtoa_CS_init>
   140007756:	75 b2                	jne    14000770a <__pow5mult_D2A+0x4a>
   140007758:	48 8d 0d 29 63 00 00 	lea    rcx,[rip+0x6329]        # 14000da88 <dtoa_CritSec+0x28>
   14000775f:	ff 15 33 6c 00 00    	call   QWORD PTR [rip+0x6c33]        # 14000e398 <__imp_LeaveCriticalSection>
   140007765:	eb a3                	jmp    14000770a <__pow5mult_D2A+0x4a>
   140007767:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000776e:	00 00 
   140007770:	8d 50 ff             	lea    edx,[rax-0x1]
   140007773:	48 8d 05 a6 2d 00 00 	lea    rax,[rip+0x2da6]        # 14000a520 <p05.0>
   14000777a:	45 31 c0             	xor    r8d,r8d
   14000777d:	8b 14 90             	mov    edx,DWORD PTR [rax+rdx*4]
   140007780:	e8 ab fb ff ff       	call   140007330 <__multadd_D2A>
   140007785:	48 89 c5             	mov    rbp,rax
   140007788:	48 85 c0             	test   rax,rax
   14000778b:	0f 85 47 ff ff ff    	jne    1400076d8 <__pow5mult_D2A+0x18>
   140007791:	31 db                	xor    ebx,ebx
   140007793:	48 89 d8             	mov    rax,rbx
   140007796:	48 83 c4 28          	add    rsp,0x28
   14000779a:	5b                   	pop    rbx
   14000779b:	5e                   	pop    rsi
   14000779c:	5f                   	pop    rdi
   14000779d:	5d                   	pop    rbp
   14000779e:	c3                   	ret
   14000779f:	90                   	nop
   1400077a0:	48 89 fa             	mov    rdx,rdi
   1400077a3:	48 89 f9             	mov    rcx,rdi
   1400077a6:	e8 45 fd ff ff       	call   1400074f0 <__mult_D2A>
   1400077ab:	48 89 07             	mov    QWORD PTR [rdi],rax
   1400077ae:	48 89 c3             	mov    rbx,rax
   1400077b1:	48 85 c0             	test   rax,rax
   1400077b4:	74 dd                	je     140007793 <__pow5mult_D2A+0xd3>
   1400077b6:	48 c7 00 00 00 00 00 	mov    QWORD PTR [rax],0x0
   1400077bd:	eb 90                	jmp    14000774f <__pow5mult_D2A+0x8f>
   1400077bf:	b9 01 00 00 00       	mov    ecx,0x1
   1400077c4:	e8 37 f9 ff ff       	call   140007100 <dtoa_lock>
   1400077c9:	48 8b 3d 10 59 00 00 	mov    rdi,QWORD PTR [rip+0x5910]        # 14000d0e0 <p5s>
   1400077d0:	48 85 ff             	test   rdi,rdi
   1400077d3:	74 1f                	je     1400077f4 <__pow5mult_D2A+0x134>
   1400077d5:	83 3d 74 62 00 00 02 	cmp    DWORD PTR [rip+0x6274],0x2        # 14000da50 <dtoa_CS_init>
   1400077dc:	0f 85 2b ff ff ff    	jne    14000770d <__pow5mult_D2A+0x4d>
   1400077e2:	48 8d 0d 9f 62 00 00 	lea    rcx,[rip+0x629f]        # 14000da88 <dtoa_CritSec+0x28>
   1400077e9:	ff 15 a9 6b 00 00    	call   QWORD PTR [rip+0x6ba9]        # 14000e398 <__imp_LeaveCriticalSection>
   1400077ef:	e9 19 ff ff ff       	jmp    14000770d <__pow5mult_D2A+0x4d>
   1400077f4:	b9 01 00 00 00       	mov    ecx,0x1
   1400077f9:	e8 c2 f9 ff ff       	call   1400071c0 <__Balloc_D2A>
   1400077fe:	48 89 c7             	mov    rdi,rax
   140007801:	48 85 c0             	test   rax,rax
   140007804:	74 1e                	je     140007824 <__pow5mult_D2A+0x164>
   140007806:	48 b8 01 00 00 00 71 	movabs rax,0x27100000001
   14000780d:	02 00 00 
   140007810:	48 89 3d c9 58 00 00 	mov    QWORD PTR [rip+0x58c9],rdi        # 14000d0e0 <p5s>
   140007817:	48 89 47 14          	mov    QWORD PTR [rdi+0x14],rax
   14000781b:	48 c7 07 00 00 00 00 	mov    QWORD PTR [rdi],0x0
   140007822:	eb b1                	jmp    1400077d5 <__pow5mult_D2A+0x115>
   140007824:	48 c7 05 b1 58 00 00 	mov    QWORD PTR [rip+0x58b1],0x0        # 14000d0e0 <p5s>
   14000782b:	00 00 00 00 
   14000782f:	31 db                	xor    ebx,ebx
   140007831:	e9 5d ff ff ff       	jmp    140007793 <__pow5mult_D2A+0xd3>
   140007836:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000783d:	00 00 00 

0000000140007840 <__lshift_D2A>:
   140007840:	41 56                	push   r14
   140007842:	41 55                	push   r13
   140007844:	41 54                	push   r12
   140007846:	55                   	push   rbp
   140007847:	57                   	push   rdi
   140007848:	56                   	push   rsi
   140007849:	53                   	push   rbx
   14000784a:	48 83 ec 20          	sub    rsp,0x20
   14000784e:	48 89 cb             	mov    rbx,rcx
   140007851:	89 d6                	mov    esi,edx
   140007853:	8b 49 08             	mov    ecx,DWORD PTR [rcx+0x8]
   140007856:	41 89 d6             	mov    r14d,edx
   140007859:	8b 6b 14             	mov    ebp,DWORD PTR [rbx+0x14]
   14000785c:	c1 fe 05             	sar    esi,0x5
   14000785f:	8b 43 0c             	mov    eax,DWORD PTR [rbx+0xc]
   140007862:	01 f5                	add    ebp,esi
   140007864:	44 8d 65 01          	lea    r12d,[rbp+0x1]
   140007868:	41 39 c4             	cmp    r12d,eax
   14000786b:	7e 0d                	jle    14000787a <__lshift_D2A+0x3a>
   14000786d:	0f 1f 00             	nop    DWORD PTR [rax]
   140007870:	01 c0                	add    eax,eax
   140007872:	83 c1 01             	add    ecx,0x1
   140007875:	41 39 c4             	cmp    r12d,eax
   140007878:	7f f6                	jg     140007870 <__lshift_D2A+0x30>
   14000787a:	e8 41 f9 ff ff       	call   1400071c0 <__Balloc_D2A>
   14000787f:	49 89 c5             	mov    r13,rax
   140007882:	48 85 c0             	test   rax,rax
   140007885:	0f 84 cb 00 00 00    	je     140007956 <__lshift_D2A+0x116>
   14000788b:	48 8d 78 18          	lea    rdi,[rax+0x18]
   14000788f:	85 f6                	test   esi,esi
   140007891:	7e 49                	jle    1400078dc <__lshift_D2A+0x9c>
   140007893:	8d 46 06             	lea    eax,[rsi+0x6]
   140007896:	49 8d 54 85 00       	lea    rdx,[r13+rax*4+0x0]
   14000789b:	48 89 f8             	mov    rax,rdi
   14000789e:	48 89 d1             	mov    rcx,rdx
   1400078a1:	48 29 f9             	sub    rcx,rdi
   1400078a4:	83 e1 04             	and    ecx,0x4
   1400078a7:	74 17                	je     1400078c0 <__lshift_D2A+0x80>
   1400078a9:	49 8d 45 1c          	lea    rax,[r13+0x1c]
   1400078ad:	c7 40 fc 00 00 00 00 	mov    DWORD PTR [rax-0x4],0x0
   1400078b4:	48 39 d0             	cmp    rax,rdx
   1400078b7:	74 1d                	je     1400078d6 <__lshift_D2A+0x96>
   1400078b9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400078c0:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   1400078c6:	48 83 c0 08          	add    rax,0x8
   1400078ca:	c7 40 fc 00 00 00 00 	mov    DWORD PTR [rax-0x4],0x0
   1400078d1:	48 39 d0             	cmp    rax,rdx
   1400078d4:	75 ea                	jne    1400078c0 <__lshift_D2A+0x80>
   1400078d6:	89 f6                	mov    esi,esi
   1400078d8:	48 8d 3c b7          	lea    rdi,[rdi+rsi*4]
   1400078dc:	48 63 43 14          	movsxd rax,DWORD PTR [rbx+0x14]
   1400078e0:	48 8d 73 18          	lea    rsi,[rbx+0x18]
   1400078e4:	4c 8d 0c 86          	lea    r9,[rsi+rax*4]
   1400078e8:	41 83 e6 1f          	and    r14d,0x1f
   1400078ec:	0f 84 7e 00 00 00    	je     140007970 <__lshift_D2A+0x130>
   1400078f2:	41 ba 20 00 00 00    	mov    r10d,0x20
   1400078f8:	49 89 f8             	mov    r8,rdi
   1400078fb:	31 d2                	xor    edx,edx
   1400078fd:	45 29 f2             	sub    r10d,r14d
   140007900:	8b 06                	mov    eax,DWORD PTR [rsi]
   140007902:	44 89 f1             	mov    ecx,r14d
   140007905:	49 83 c0 04          	add    r8,0x4
   140007909:	48 83 c6 04          	add    rsi,0x4
   14000790d:	d3 e0                	shl    eax,cl
   14000790f:	44 89 d1             	mov    ecx,r10d
   140007912:	09 d0                	or     eax,edx
   140007914:	41 89 40 fc          	mov    DWORD PTR [r8-0x4],eax
   140007918:	8b 56 fc             	mov    edx,DWORD PTR [rsi-0x4]
   14000791b:	d3 ea                	shr    edx,cl
   14000791d:	4c 39 ce             	cmp    rsi,r9
   140007920:	72 de                	jb     140007900 <__lshift_D2A+0xc0>
   140007922:	4c 89 c8             	mov    rax,r9
   140007925:	48 8d 4b 19          	lea    rcx,[rbx+0x19]
   140007929:	48 29 d8             	sub    rax,rbx
   14000792c:	48 83 e8 19          	sub    rax,0x19
   140007930:	48 83 e0 fc          	and    rax,0xfffffffffffffffc
   140007934:	49 39 c9             	cmp    r9,rcx
   140007937:	b9 00 00 00 00       	mov    ecx,0x0
   14000793c:	48 0f 42 c1          	cmovb  rax,rcx
   140007940:	85 d2                	test   edx,edx
   140007942:	41 0f 45 ec          	cmovne ebp,r12d
   140007946:	89 54 07 04          	mov    DWORD PTR [rdi+rax*1+0x4],edx
   14000794a:	41 89 6d 14          	mov    DWORD PTR [r13+0x14],ebp
   14000794e:	48 89 d9             	mov    rcx,rbx
   140007951:	e8 6a f9 ff ff       	call   1400072c0 <__Bfree_D2A>
   140007956:	4c 89 e8             	mov    rax,r13
   140007959:	48 83 c4 20          	add    rsp,0x20
   14000795d:	5b                   	pop    rbx
   14000795e:	5e                   	pop    rsi
   14000795f:	5f                   	pop    rdi
   140007960:	5d                   	pop    rbp
   140007961:	41 5c                	pop    r12
   140007963:	41 5d                	pop    r13
   140007965:	41 5e                	pop    r14
   140007967:	c3                   	ret
   140007968:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000796f:	00 
   140007970:	a5                   	movs   DWORD PTR [rdi],DWORD PTR [rsi]
   140007971:	4c 39 ce             	cmp    rsi,r9
   140007974:	73 d4                	jae    14000794a <__lshift_D2A+0x10a>
   140007976:	a5                   	movs   DWORD PTR [rdi],DWORD PTR [rsi]
   140007977:	4c 39 ce             	cmp    rsi,r9
   14000797a:	72 f4                	jb     140007970 <__lshift_D2A+0x130>
   14000797c:	eb cc                	jmp    14000794a <__lshift_D2A+0x10a>
   14000797e:	66 90                	xchg   ax,ax

0000000140007980 <__cmp_D2A>:
   140007980:	48 63 42 14          	movsxd rax,DWORD PTR [rdx+0x14]
   140007984:	44 8b 41 14          	mov    r8d,DWORD PTR [rcx+0x14]
   140007988:	49 89 d1             	mov    r9,rdx
   14000798b:	41 29 c0             	sub    r8d,eax
   14000798e:	75 4c                	jne    1400079dc <__cmp_D2A+0x5c>
   140007990:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
   140007997:	00 
   140007998:	48 83 c1 18          	add    rcx,0x18
   14000799c:	48 8d 04 11          	lea    rax,[rcx+rdx*1]
   1400079a0:	49 8d 54 11 18       	lea    rdx,[r9+rdx*1+0x18]
   1400079a5:	eb 1e                	jmp    1400079c5 <__cmp_D2A+0x45>
   1400079a7:	0f 1f 00             	nop    DWORD PTR [rax]
   1400079aa:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400079b1:	00 00 00 00 
   1400079b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400079bc:	00 00 00 00 
   1400079c0:	48 39 c1             	cmp    rcx,rax
   1400079c3:	73 17                	jae    1400079dc <__cmp_D2A+0x5c>
   1400079c5:	48 83 e8 04          	sub    rax,0x4
   1400079c9:	48 83 ea 04          	sub    rdx,0x4
   1400079cd:	44 8b 12             	mov    r10d,DWORD PTR [rdx]
   1400079d0:	44 39 10             	cmp    DWORD PTR [rax],r10d
   1400079d3:	74 eb                	je     1400079c0 <__cmp_D2A+0x40>
   1400079d5:	45 19 c0             	sbb    r8d,r8d
   1400079d8:	41 83 c8 01          	or     r8d,0x1
   1400079dc:	44 89 c0             	mov    eax,r8d
   1400079df:	c3                   	ret

00000001400079e0 <__diff_D2A>:
   1400079e0:	41 55                	push   r13
   1400079e2:	41 54                	push   r12
   1400079e4:	55                   	push   rbp
   1400079e5:	57                   	push   rdi
   1400079e6:	56                   	push   rsi
   1400079e7:	53                   	push   rbx
   1400079e8:	48 83 ec 28          	sub    rsp,0x28
   1400079ec:	48 63 42 14          	movsxd rax,DWORD PTR [rdx+0x14]
   1400079f0:	48 89 ce             	mov    rsi,rcx
   1400079f3:	48 89 d3             	mov    rbx,rdx
   1400079f6:	39 41 14             	cmp    DWORD PTR [rcx+0x14],eax
   1400079f9:	75 55                	jne    140007a50 <__diff_D2A+0x70>
   1400079fb:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
   140007a02:	00 
   140007a03:	48 8d 49 18          	lea    rcx,[rcx+0x18]
   140007a07:	48 8d 04 11          	lea    rax,[rcx+rdx*1]
   140007a0b:	48 8d 54 13 18       	lea    rdx,[rbx+rdx*1+0x18]
   140007a10:	eb 17                	jmp    140007a29 <__diff_D2A+0x49>
   140007a12:	0f 1f 00             	nop    DWORD PTR [rax]
   140007a15:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007a1c:	00 00 00 00 
   140007a20:	48 39 c1             	cmp    rcx,rax
   140007a23:	0f 83 7f 01 00 00    	jae    140007ba8 <__diff_D2A+0x1c8>
   140007a29:	48 83 e8 04          	sub    rax,0x4
   140007a2d:	48 83 ea 04          	sub    rdx,0x4
   140007a31:	8b 3a                	mov    edi,DWORD PTR [rdx]
   140007a33:	39 38                	cmp    DWORD PTR [rax],edi
   140007a35:	74 e9                	je     140007a20 <__diff_D2A+0x40>
   140007a37:	48 89 d8             	mov    rax,rbx
   140007a3a:	40 0f 92 c7          	setb   dil
   140007a3e:	48 0f 43 de          	cmovae rbx,rsi
   140007a42:	40 0f b6 ff          	movzx  edi,dil
   140007a46:	48 0f 43 f0          	cmovae rsi,rax
   140007a4a:	eb 14                	jmp    140007a60 <__diff_D2A+0x80>
   140007a4c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140007a50:	40 0f 98 c7          	sets   dil
   140007a54:	48 0f 49 d9          	cmovns rbx,rcx
   140007a58:	48 0f 49 f2          	cmovns rsi,rdx
   140007a5c:	40 0f b6 ff          	movzx  edi,dil
   140007a60:	8b 4b 08             	mov    ecx,DWORD PTR [rbx+0x8]
   140007a63:	e8 58 f7 ff ff       	call   1400071c0 <__Balloc_D2A>
   140007a68:	49 89 c1             	mov    r9,rax
   140007a6b:	48 85 c0             	test   rax,rax
   140007a6e:	0f 84 1f 01 00 00    	je     140007b93 <__diff_D2A+0x1b3>
   140007a74:	89 78 10             	mov    DWORD PTR [rax+0x10],edi
   140007a77:	48 63 43 14          	movsxd rax,DWORD PTR [rbx+0x14]
   140007a7b:	4c 8d 63 18          	lea    r12,[rbx+0x18]
   140007a7f:	48 8d 4e 18          	lea    rcx,[rsi+0x18]
   140007a83:	49 8d 69 18          	lea    rbp,[r9+0x18]
   140007a87:	45 31 c0             	xor    r8d,r8d
   140007a8a:	31 d2                	xor    edx,edx
   140007a8c:	49 89 c2             	mov    r10,rax
   140007a8f:	49 8d 3c 84          	lea    rdi,[r12+rax*4]
   140007a93:	48 63 46 14          	movsxd rax,DWORD PTR [rsi+0x14]
   140007a97:	4c 8d 2c 81          	lea    r13,[rcx+rax*4]
   140007a9b:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140007a9f:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007aa6:	00 00 00 00 
   140007aaa:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007ab1:	00 00 00 00 
   140007ab5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007abc:	00 00 00 00 
   140007ac0:	42 8b 44 03 18       	mov    eax,DWORD PTR [rbx+r8*1+0x18]
   140007ac5:	44 8b 19             	mov    r11d,DWORD PTR [rcx]
   140007ac8:	48 83 c1 04          	add    rcx,0x4
   140007acc:	4c 29 d8             	sub    rax,r11
   140007acf:	48 29 d0             	sub    rax,rdx
   140007ad2:	48 89 c2             	mov    rdx,rax
   140007ad5:	43 89 44 01 18       	mov    DWORD PTR [r9+r8*1+0x18],eax
   140007ada:	41 89 c3             	mov    r11d,eax
   140007add:	49 83 c0 04          	add    r8,0x4
   140007ae1:	48 c1 ea 20          	shr    rdx,0x20
   140007ae5:	83 e2 01             	and    edx,0x1
   140007ae8:	4c 39 e9             	cmp    rcx,r13
   140007aeb:	72 d3                	jb     140007ac0 <__diff_D2A+0xe0>
   140007aed:	4c 89 e8             	mov    rax,r13
   140007af0:	31 c9                	xor    ecx,ecx
   140007af2:	48 29 f0             	sub    rax,rsi
   140007af5:	48 83 c6 19          	add    rsi,0x19
   140007af9:	48 83 e8 19          	sub    rax,0x19
   140007afd:	48 83 e0 fc          	and    rax,0xfffffffffffffffc
   140007b01:	49 39 f5             	cmp    r13,rsi
   140007b04:	48 0f 42 c1          	cmovb  rax,rcx
   140007b08:	4c 8d 04 28          	lea    r8,[rax+rbp*1]
   140007b0c:	49 8d 74 04 04       	lea    rsi,[r12+rax*1+0x4]
   140007b11:	4c 29 e5             	sub    rbp,r12
   140007b14:	48 89 f1             	mov    rcx,rsi
   140007b17:	4c 89 c0             	mov    rax,r8
   140007b1a:	48 39 fe             	cmp    rsi,rdi
   140007b1d:	73 55                	jae    140007b74 <__diff_D2A+0x194>
   140007b1f:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007b26:	00 00 00 00 
   140007b2a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007b31:	00 00 00 00 
   140007b35:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   140007b3c:	00 00 00 00 
   140007b40:	48 89 c8             	mov    rax,rcx
   140007b43:	48 8d 1c 29          	lea    rbx,[rcx+rbp*1]
   140007b47:	48 83 c1 04          	add    rcx,0x4
   140007b4b:	8b 00                	mov    eax,DWORD PTR [rax]
   140007b4d:	48 29 d0             	sub    rax,rdx
   140007b50:	48 89 c2             	mov    rdx,rax
   140007b53:	89 03                	mov    DWORD PTR [rbx],eax
   140007b55:	41 89 c3             	mov    r11d,eax
   140007b58:	48 c1 ea 20          	shr    rdx,0x20
   140007b5c:	83 e2 01             	and    edx,0x1
   140007b5f:	48 39 f9             	cmp    rcx,rdi
   140007b62:	72 dc                	jb     140007b40 <__diff_D2A+0x160>
   140007b64:	48 83 ef 01          	sub    rdi,0x1
   140007b68:	48 29 f7             	sub    rdi,rsi
   140007b6b:	48 83 e7 fc          	and    rdi,0xfffffffffffffffc
   140007b6f:	49 8d 44 38 04       	lea    rax,[r8+rdi*1+0x4]
   140007b74:	45 85 db             	test   r11d,r11d
   140007b77:	75 16                	jne    140007b8f <__diff_D2A+0x1af>
   140007b79:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140007b80:	8b 50 fc             	mov    edx,DWORD PTR [rax-0x4]
   140007b83:	48 83 e8 04          	sub    rax,0x4
   140007b87:	41 83 ea 01          	sub    r10d,0x1
   140007b8b:	85 d2                	test   edx,edx
   140007b8d:	74 f1                	je     140007b80 <__diff_D2A+0x1a0>
   140007b8f:	45 89 51 14          	mov    DWORD PTR [r9+0x14],r10d
   140007b93:	4c 89 c8             	mov    rax,r9
   140007b96:	48 83 c4 28          	add    rsp,0x28
   140007b9a:	5b                   	pop    rbx
   140007b9b:	5e                   	pop    rsi
   140007b9c:	5f                   	pop    rdi
   140007b9d:	5d                   	pop    rbp
   140007b9e:	41 5c                	pop    r12
   140007ba0:	41 5d                	pop    r13
   140007ba2:	c3                   	ret
   140007ba3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140007ba8:	31 c9                	xor    ecx,ecx
   140007baa:	e8 11 f6 ff ff       	call   1400071c0 <__Balloc_D2A>
   140007baf:	49 89 c1             	mov    r9,rax
   140007bb2:	48 85 c0             	test   rax,rax
   140007bb5:	74 dc                	je     140007b93 <__diff_D2A+0x1b3>
   140007bb7:	48 c7 40 14 01 00 00 	mov    QWORD PTR [rax+0x14],0x1
   140007bbe:	00 
   140007bbf:	4c 89 c8             	mov    rax,r9
   140007bc2:	48 83 c4 28          	add    rsp,0x28
   140007bc6:	5b                   	pop    rbx
   140007bc7:	5e                   	pop    rsi
   140007bc8:	5f                   	pop    rdi
   140007bc9:	5d                   	pop    rbp
   140007bca:	41 5c                	pop    r12
   140007bcc:	41 5d                	pop    r13
   140007bce:	c3                   	ret
   140007bcf:	90                   	nop

0000000140007bd0 <__b2d_D2A>:
   140007bd0:	57                   	push   rdi
   140007bd1:	56                   	push   rsi
   140007bd2:	53                   	push   rbx
   140007bd3:	48 63 41 14          	movsxd rax,DWORD PTR [rcx+0x14]
   140007bd7:	4c 8d 51 18          	lea    r10,[rcx+0x18]
   140007bdb:	49 8d 1c 82          	lea    rbx,[r10+rax*4]
   140007bdf:	44 8b 5b fc          	mov    r11d,DWORD PTR [rbx-0x4]
   140007be3:	48 8d 73 fc          	lea    rsi,[rbx-0x4]
   140007be7:	41 0f bd cb          	bsr    ecx,r11d
   140007beb:	89 cf                	mov    edi,ecx
   140007bed:	b9 20 00 00 00       	mov    ecx,0x20
   140007bf2:	83 f7 1f             	xor    edi,0x1f
   140007bf5:	41 89 c8             	mov    r8d,ecx
   140007bf8:	41 29 f8             	sub    r8d,edi
   140007bfb:	44 89 02             	mov    DWORD PTR [rdx],r8d
   140007bfe:	83 ff 0a             	cmp    edi,0xa
   140007c01:	7e 7d                	jle    140007c80 <__b2d_D2A+0xb0>
   140007c03:	44 8d 4f f5          	lea    r9d,[rdi-0xb]
   140007c07:	49 39 f2             	cmp    r10,rsi
   140007c0a:	73 54                	jae    140007c60 <__b2d_D2A+0x90>
   140007c0c:	8b 53 f8             	mov    edx,DWORD PTR [rbx-0x8]
   140007c0f:	45 85 c9             	test   r9d,r9d
   140007c12:	74 53                	je     140007c67 <__b2d_D2A+0x97>
   140007c14:	44 29 c9             	sub    ecx,r9d
   140007c17:	44 89 d8             	mov    eax,r11d
   140007c1a:	89 d6                	mov    esi,edx
   140007c1c:	41 89 c8             	mov    r8d,ecx
   140007c1f:	44 89 c9             	mov    ecx,r9d
   140007c22:	d3 e0                	shl    eax,cl
   140007c24:	44 89 c1             	mov    ecx,r8d
   140007c27:	d3 ee                	shr    esi,cl
   140007c29:	44 89 c9             	mov    ecx,r9d
   140007c2c:	09 f0                	or     eax,esi
   140007c2e:	d3 e2                	shl    edx,cl
   140007c30:	48 8d 4b f8          	lea    rcx,[rbx-0x8]
   140007c34:	0d 00 00 f0 3f       	or     eax,0x3ff00000
   140007c39:	48 c1 e0 20          	shl    rax,0x20
   140007c3d:	49 39 ca             	cmp    r10,rcx
   140007c40:	73 31                	jae    140007c73 <__b2d_D2A+0xa3>
   140007c42:	44 8b 4b f4          	mov    r9d,DWORD PTR [rbx-0xc]
   140007c46:	44 89 c1             	mov    ecx,r8d
   140007c49:	41 d3 e9             	shr    r9d,cl
   140007c4c:	44 09 ca             	or     edx,r9d
   140007c4f:	48 09 d0             	or     rax,rdx
   140007c52:	66 48 0f 6e c0       	movq   xmm0,rax
   140007c57:	5b                   	pop    rbx
   140007c58:	5e                   	pop    rsi
   140007c59:	5f                   	pop    rdi
   140007c5a:	c3                   	ret
   140007c5b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140007c60:	31 d2                	xor    edx,edx
   140007c62:	83 ff 0b             	cmp    edi,0xb
   140007c65:	75 59                	jne    140007cc0 <__b2d_D2A+0xf0>
   140007c67:	44 89 d8             	mov    eax,r11d
   140007c6a:	0d 00 00 f0 3f       	or     eax,0x3ff00000
   140007c6f:	48 c1 e0 20          	shl    rax,0x20
   140007c73:	48 09 d0             	or     rax,rdx
   140007c76:	66 48 0f 6e c0       	movq   xmm0,rax
   140007c7b:	5b                   	pop    rbx
   140007c7c:	5e                   	pop    rsi
   140007c7d:	5f                   	pop    rdi
   140007c7e:	c3                   	ret
   140007c7f:	90                   	nop
   140007c80:	b9 0b 00 00 00       	mov    ecx,0xb
   140007c85:	44 89 d8             	mov    eax,r11d
   140007c88:	45 31 c0             	xor    r8d,r8d
   140007c8b:	29 f9                	sub    ecx,edi
   140007c8d:	d3 e8                	shr    eax,cl
   140007c8f:	0d 00 00 f0 3f       	or     eax,0x3ff00000
   140007c94:	48 c1 e0 20          	shl    rax,0x20
   140007c98:	49 39 f2             	cmp    r10,rsi
   140007c9b:	73 07                	jae    140007ca4 <__b2d_D2A+0xd4>
   140007c9d:	44 8b 43 f8          	mov    r8d,DWORD PTR [rbx-0x8]
   140007ca1:	41 d3 e8             	shr    r8d,cl
   140007ca4:	8d 4f 15             	lea    ecx,[rdi+0x15]
   140007ca7:	44 89 da             	mov    edx,r11d
   140007caa:	d3 e2                	shl    edx,cl
   140007cac:	44 09 c2             	or     edx,r8d
   140007caf:	48 09 d0             	or     rax,rdx
   140007cb2:	66 48 0f 6e c0       	movq   xmm0,rax
   140007cb7:	5b                   	pop    rbx
   140007cb8:	5e                   	pop    rsi
   140007cb9:	5f                   	pop    rdi
   140007cba:	c3                   	ret
   140007cbb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140007cc0:	44 89 d8             	mov    eax,r11d
   140007cc3:	44 89 c9             	mov    ecx,r9d
   140007cc6:	31 d2                	xor    edx,edx
   140007cc8:	d3 e0                	shl    eax,cl
   140007cca:	0d 00 00 f0 3f       	or     eax,0x3ff00000
   140007ccf:	48 c1 e0 20          	shl    rax,0x20
   140007cd3:	48 09 d0             	or     rax,rdx
   140007cd6:	66 48 0f 6e c0       	movq   xmm0,rax
   140007cdb:	5b                   	pop    rbx
   140007cdc:	5e                   	pop    rsi
   140007cdd:	5f                   	pop    rdi
   140007cde:	c3                   	ret
   140007cdf:	90                   	nop

0000000140007ce0 <__d2b_D2A>:
   140007ce0:	56                   	push   rsi
   140007ce1:	53                   	push   rbx
   140007ce2:	48 83 ec 28          	sub    rsp,0x28
   140007ce6:	b9 01 00 00 00       	mov    ecx,0x1
   140007ceb:	4c 89 c3             	mov    rbx,r8
   140007cee:	f2 0f 11 44 24 40    	movsd  QWORD PTR [rsp+0x40],xmm0
   140007cf4:	48 89 d6             	mov    rsi,rdx
   140007cf7:	e8 c4 f4 ff ff       	call   1400071c0 <__Balloc_D2A>
   140007cfc:	49 89 c0             	mov    r8,rax
   140007cff:	48 85 c0             	test   rax,rax
   140007d02:	74 5c                	je     140007d60 <__d2b_D2A+0x80>
   140007d04:	48 8b 44 24 40       	mov    rax,QWORD PTR [rsp+0x40]
   140007d09:	48 89 c1             	mov    rcx,rax
   140007d0c:	48 c1 e9 20          	shr    rcx,0x20
   140007d10:	89 ca                	mov    edx,ecx
   140007d12:	c1 e9 14             	shr    ecx,0x14
   140007d15:	81 e2 ff ff 0f 00    	and    edx,0xfffff
   140007d1b:	81 e1 ff 07 00 00    	and    ecx,0x7ff
   140007d21:	41 89 c9             	mov    r9d,ecx
   140007d24:	74 4a                	je     140007d70 <__d2b_D2A+0x90>
   140007d26:	81 ca 00 00 10 00    	or     edx,0x100000
   140007d2c:	85 c0                	test   eax,eax
   140007d2e:	0f 85 c4 00 00 00    	jne    140007df8 <__d2b_D2A+0x118>
   140007d34:	31 c9                	xor    ecx,ecx
   140007d36:	41 c7 40 14 01 00 00 	mov    DWORD PTR [r8+0x14],0x1
   140007d3d:	00 
   140007d3e:	b8 35 00 00 00       	mov    eax,0x35
   140007d43:	f3 0f bc ca          	tzcnt  ecx,edx
   140007d47:	d3 ea                	shr    edx,cl
   140007d49:	44 8d 51 20          	lea    r10d,[rcx+0x20]
   140007d4d:	41 89 50 18          	mov    DWORD PTR [r8+0x18],edx
   140007d51:	44 29 d0             	sub    eax,r10d
   140007d54:	43 8d 94 11 cd fb ff 	lea    edx,[r9+r10*1-0x433]
   140007d5b:	ff 
   140007d5c:	89 16                	mov    DWORD PTR [rsi],edx
   140007d5e:	89 03                	mov    DWORD PTR [rbx],eax
   140007d60:	4c 89 c0             	mov    rax,r8
   140007d63:	48 83 c4 28          	add    rsp,0x28
   140007d67:	5b                   	pop    rbx
   140007d68:	5e                   	pop    rsi
   140007d69:	c3                   	ret
   140007d6a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140007d70:	85 c0                	test   eax,eax
   140007d72:	75 3c                	jne    140007db0 <__d2b_D2A+0xd0>
   140007d74:	31 c9                	xor    ecx,ecx
   140007d76:	41 c7 40 14 01 00 00 	mov    DWORD PTR [r8+0x14],0x1
   140007d7d:	00 
   140007d7e:	b8 20 00 00 00       	mov    eax,0x20
   140007d83:	f3 0f bc ca          	tzcnt  ecx,edx
   140007d87:	d3 ea                	shr    edx,cl
   140007d89:	44 8d 89 ee fb ff ff 	lea    r9d,[rcx-0x412]
   140007d90:	41 89 50 18          	mov    DWORD PTR [r8+0x18],edx
   140007d94:	0f bd d2             	bsr    edx,edx
   140007d97:	44 89 0e             	mov    DWORD PTR [rsi],r9d
   140007d9a:	83 f2 1f             	xor    edx,0x1f
   140007d9d:	29 d0                	sub    eax,edx
   140007d9f:	89 03                	mov    DWORD PTR [rbx],eax
   140007da1:	4c 89 c0             	mov    rax,r8
   140007da4:	48 83 c4 28          	add    rsp,0x28
   140007da8:	5b                   	pop    rbx
   140007da9:	5e                   	pop    rsi
   140007daa:	c3                   	ret
   140007dab:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140007db0:	45 31 c9             	xor    r9d,r9d
   140007db3:	f3 44 0f bc c8       	tzcnt  r9d,eax
   140007db8:	45 85 c9             	test   r9d,r9d
   140007dbb:	0f 85 9f 00 00 00    	jne    140007e60 <__d2b_D2A+0x180>
   140007dc1:	41 89 40 18          	mov    DWORD PTR [r8+0x18],eax
   140007dc5:	41 89 50 1c          	mov    DWORD PTR [r8+0x1c],edx
   140007dc9:	85 d2                	test   edx,edx
   140007dcb:	0f 85 bf 00 00 00    	jne    140007e90 <__d2b_D2A+0x1b0>
   140007dd1:	b8 01 00 00 00       	mov    eax,0x1
   140007dd6:	ba 01 00 00 00       	mov    edx,0x1
   140007ddb:	41 89 40 14          	mov    DWORD PTR [r8+0x14],eax
   140007ddf:	89 d0                	mov    eax,edx
   140007de1:	41 81 e9 32 04 00 00 	sub    r9d,0x432
   140007de8:	41 8b 54 90 14       	mov    edx,DWORD PTR [r8+rdx*4+0x14]
   140007ded:	c1 e0 05             	shl    eax,0x5
   140007df0:	eb a2                	jmp    140007d94 <__d2b_D2A+0xb4>
   140007df2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140007df8:	45 31 d2             	xor    r10d,r10d
   140007dfb:	f3 44 0f bc d0       	tzcnt  r10d,eax
   140007e00:	45 85 d2             	test   r10d,r10d
   140007e03:	74 3b                	je     140007e40 <__d2b_D2A+0x160>
   140007e05:	44 89 d1             	mov    ecx,r10d
   140007e08:	41 89 d3             	mov    r11d,edx
   140007e0b:	f7 d9                	neg    ecx
   140007e0d:	41 d3 e3             	shl    r11d,cl
   140007e10:	44 89 d1             	mov    ecx,r10d
   140007e13:	d3 e8                	shr    eax,cl
   140007e15:	d3 ea                	shr    edx,cl
   140007e17:	b9 01 00 00 00       	mov    ecx,0x1
   140007e1c:	44 09 d8             	or     eax,r11d
   140007e1f:	83 fa 01             	cmp    edx,0x1
   140007e22:	41 89 50 1c          	mov    DWORD PTR [r8+0x1c],edx
   140007e26:	83 d9 ff             	sbb    ecx,0xffffffff
   140007e29:	41 89 40 18          	mov    DWORD PTR [r8+0x18],eax
   140007e2d:	b8 35 00 00 00       	mov    eax,0x35
   140007e32:	41 89 48 14          	mov    DWORD PTR [r8+0x14],ecx
   140007e36:	44 29 d0             	sub    eax,r10d
   140007e39:	e9 16 ff ff ff       	jmp    140007d54 <__d2b_D2A+0x74>
   140007e3e:	66 90                	xchg   ax,ax
   140007e40:	41 89 40 18          	mov    DWORD PTR [r8+0x18],eax
   140007e44:	b8 35 00 00 00       	mov    eax,0x35
   140007e49:	41 89 50 1c          	mov    DWORD PTR [r8+0x1c],edx
   140007e4d:	41 c7 40 14 02 00 00 	mov    DWORD PTR [r8+0x14],0x2
   140007e54:	00 
   140007e55:	e9 fa fe ff ff       	jmp    140007d54 <__d2b_D2A+0x74>
   140007e5a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140007e60:	41 89 d2             	mov    r10d,edx
   140007e63:	44 89 c9             	mov    ecx,r9d
   140007e66:	41 d3 ea             	shr    r10d,cl
   140007e69:	f7 d9                	neg    ecx
   140007e6b:	d3 e2                	shl    edx,cl
   140007e6d:	44 89 c9             	mov    ecx,r9d
   140007e70:	45 89 50 1c          	mov    DWORD PTR [r8+0x1c],r10d
   140007e74:	d3 e8                	shr    eax,cl
   140007e76:	09 c2                	or     edx,eax
   140007e78:	41 83 fa 01          	cmp    r10d,0x1
   140007e7c:	19 c0                	sbb    eax,eax
   140007e7e:	41 89 50 18          	mov    DWORD PTR [r8+0x18],edx
   140007e82:	83 c0 02             	add    eax,0x2
   140007e85:	89 c2                	mov    edx,eax
   140007e87:	e9 4f ff ff ff       	jmp    140007ddb <__d2b_D2A+0xfb>
   140007e8c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140007e90:	41 c7 40 14 02 00 00 	mov    DWORD PTR [r8+0x14],0x2
   140007e97:	00 
   140007e98:	b8 40 00 00 00       	mov    eax,0x40
   140007e9d:	41 b9 ce fb ff ff    	mov    r9d,0xfffffbce
   140007ea3:	e9 ec fe ff ff       	jmp    140007d94 <__d2b_D2A+0xb4>
   140007ea8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140007eaf:	00 

0000000140007eb0 <__strcp_D2A>:
   140007eb0:	48 89 c8             	mov    rax,rcx
   140007eb3:	0f b6 0a             	movzx  ecx,BYTE PTR [rdx]
   140007eb6:	88 08                	mov    BYTE PTR [rax],cl
   140007eb8:	84 c9                	test   cl,cl
   140007eba:	74 15                	je     140007ed1 <__strcp_D2A+0x21>
   140007ebc:	48 83 c2 01          	add    rdx,0x1
   140007ec0:	0f b6 0a             	movzx  ecx,BYTE PTR [rdx]
   140007ec3:	48 83 c0 01          	add    rax,0x1
   140007ec7:	48 83 c2 01          	add    rdx,0x1
   140007ecb:	88 08                	mov    BYTE PTR [rax],cl
   140007ecd:	84 c9                	test   cl,cl
   140007ecf:	75 ef                	jne    140007ec0 <__strcp_D2A+0x10>
   140007ed1:	c3                   	ret
   140007ed2:	90                   	nop
   140007ed3:	90                   	nop
   140007ed4:	90                   	nop
   140007ed5:	90                   	nop
   140007ed6:	90                   	nop
   140007ed7:	90                   	nop
   140007ed8:	90                   	nop
   140007ed9:	90                   	nop
   140007eda:	90                   	nop
   140007edb:	90                   	nop
   140007edc:	90                   	nop
   140007edd:	90                   	nop
   140007ede:	90                   	nop
   140007edf:	90                   	nop
   140007ee0:	90                   	nop
   140007ee1:	90                   	nop
   140007ee2:	90                   	nop
   140007ee3:	90                   	nop
   140007ee4:	90                   	nop
   140007ee5:	90                   	nop
   140007ee6:	90                   	nop
   140007ee7:	90                   	nop
   140007ee8:	90                   	nop
   140007ee9:	90                   	nop
   140007eea:	90                   	nop
   140007eeb:	90                   	nop
   140007eec:	90                   	nop
   140007eed:	90                   	nop
   140007eee:	90                   	nop
   140007eef:	90                   	nop
   140007ef0:	90                   	nop
   140007ef1:	90                   	nop
   140007ef2:	90                   	nop
   140007ef3:	90                   	nop
   140007ef4:	90                   	nop
   140007ef5:	90                   	nop
   140007ef6:	90                   	nop
   140007ef7:	90                   	nop
   140007ef8:	90                   	nop
   140007ef9:	90                   	nop
   140007efa:	90                   	nop
   140007efb:	90                   	nop
   140007efc:	90                   	nop
   140007efd:	90                   	nop
   140007efe:	90                   	nop
   140007eff:	90                   	nop

0000000140007f00 <vfprintf>:
   140007f00:	57                   	push   rdi
   140007f01:	56                   	push   rsi
   140007f02:	53                   	push   rbx
   140007f03:	48 83 ec 30          	sub    rsp,0x30
   140007f07:	48 89 cb             	mov    rbx,rcx
   140007f0a:	48 89 d6             	mov    rsi,rdx
   140007f0d:	4c 89 c7             	mov    rdi,r8
   140007f10:	e8 7b 00 00 00       	call   140007f90 <__local_stdio_printf_options>
   140007f15:	45 31 c9             	xor    r9d,r9d
   140007f18:	49 89 f0             	mov    r8,rsi
   140007f1b:	48 89 da             	mov    rdx,rbx
   140007f1e:	48 8b 08             	mov    rcx,QWORD PTR [rax]
   140007f21:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   140007f26:	e8 5d 01 00 00       	call   140008088 <__stdio_common_vfprintf>
   140007f2b:	48 83 c4 30          	add    rsp,0x30
   140007f2f:	5b                   	pop    rbx
   140007f30:	5e                   	pop    rsi
   140007f31:	5f                   	pop    rdi
   140007f32:	c3                   	ret
   140007f33:	90                   	nop
   140007f34:	90                   	nop
   140007f35:	90                   	nop
   140007f36:	90                   	nop
   140007f37:	90                   	nop
   140007f38:	90                   	nop
   140007f39:	90                   	nop
   140007f3a:	90                   	nop
   140007f3b:	90                   	nop
   140007f3c:	90                   	nop
   140007f3d:	90                   	nop
   140007f3e:	90                   	nop
   140007f3f:	90                   	nop

0000000140007f40 <fprintf>:
   140007f40:	57                   	push   rdi
   140007f41:	56                   	push   rsi
   140007f42:	53                   	push   rbx
   140007f43:	48 83 ec 40          	sub    rsp,0x40
   140007f47:	48 8d 7c 24 70       	lea    rdi,[rsp+0x70]
   140007f4c:	48 89 cb             	mov    rbx,rcx
   140007f4f:	48 89 d6             	mov    rsi,rdx
   140007f52:	4c 89 44 24 70       	mov    QWORD PTR [rsp+0x70],r8
   140007f57:	4c 89 4c 24 78       	mov    QWORD PTR [rsp+0x78],r9
   140007f5c:	48 89 7c 24 38       	mov    QWORD PTR [rsp+0x38],rdi
   140007f61:	e8 2a 00 00 00       	call   140007f90 <__local_stdio_printf_options>
   140007f66:	45 31 c9             	xor    r9d,r9d
   140007f69:	49 89 f0             	mov    r8,rsi
   140007f6c:	48 89 da             	mov    rdx,rbx
   140007f6f:	48 8b 08             	mov    rcx,QWORD PTR [rax]
   140007f72:	48 89 7c 24 20       	mov    QWORD PTR [rsp+0x20],rdi
   140007f77:	e8 0c 01 00 00       	call   140008088 <__stdio_common_vfprintf>
   140007f7c:	48 83 c4 40          	add    rsp,0x40
   140007f80:	5b                   	pop    rbx
   140007f81:	5e                   	pop    rsi
   140007f82:	5f                   	pop    rdi
   140007f83:	c3                   	ret
   140007f84:	90                   	nop
   140007f85:	90                   	nop
   140007f86:	90                   	nop
   140007f87:	90                   	nop
   140007f88:	90                   	nop
   140007f89:	90                   	nop
   140007f8a:	90                   	nop
   140007f8b:	90                   	nop
   140007f8c:	90                   	nop
   140007f8d:	90                   	nop
   140007f8e:	90                   	nop
   140007f8f:	90                   	nop

0000000140007f90 <__local_stdio_printf_options>:
   140007f90:	48 8d 05 d9 10 00 00 	lea    rax,[rip+0x10d9]        # 140009070 <options>
   140007f97:	c3                   	ret
   140007f98:	90                   	nop
   140007f99:	90                   	nop
   140007f9a:	90                   	nop
   140007f9b:	90                   	nop
   140007f9c:	90                   	nop
   140007f9d:	90                   	nop
   140007f9e:	90                   	nop
   140007f9f:	90                   	nop

0000000140007fa0 <__p___initenv>:
   140007fa0:	48 8b 05 59 27 00 00 	mov    rax,QWORD PTR [rip+0x2759]        # 14000a700 <.refptr.__imp___initenv>
   140007fa7:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140007faa:	c3                   	ret
   140007fab:	90                   	nop
   140007fac:	90                   	nop
   140007fad:	90                   	nop
   140007fae:	90                   	nop
   140007faf:	90                   	nop

0000000140007fb0 <_amsg_exit>:
   140007fb0:	53                   	push   rbx
   140007fb1:	48 83 ec 20          	sub    rsp,0x20
   140007fb5:	89 cb                	mov    ebx,ecx
   140007fb7:	b9 02 00 00 00       	mov    ecx,0x2
   140007fbc:	e8 af 00 00 00       	call   140008070 <__acrt_iob_func>
   140007fc1:	41 89 d8             	mov    r8d,ebx
   140007fc4:	48 8d 15 b5 26 00 00 	lea    rdx,[rip+0x26b5]        # 14000a680 <.rdata>
   140007fcb:	48 89 c1             	mov    rcx,rax
   140007fce:	e8 6d ff ff ff       	call   140007f40 <fprintf>
   140007fd3:	b9 ff 00 00 00       	mov    ecx,0xff
   140007fd8:	e8 23 01 00 00       	call   140008100 <_exit>
   140007fdd:	90                   	nop
   140007fde:	90                   	nop
   140007fdf:	90                   	nop

0000000140007fe0 <__getmainargs>:
   140007fe0:	55                   	push   rbp
   140007fe1:	57                   	push   rdi
   140007fe2:	56                   	push   rsi
   140007fe3:	53                   	push   rbx
   140007fe4:	48 83 ec 28          	sub    rsp,0x28
   140007fe8:	44 89 cd             	mov    ebp,r9d
   140007feb:	48 89 d6             	mov    rsi,rdx
   140007fee:	4c 89 c3             	mov    rbx,r8
   140007ff1:	48 89 cf             	mov    rdi,rcx
   140007ff4:	e8 0f 01 00 00       	call   140008108 <_initialize_narrow_environment>
   140007ff9:	83 fd 01             	cmp    ebp,0x1
   140007ffc:	b9 01 00 00 00       	mov    ecx,0x1
   140008001:	83 d9 ff             	sbb    ecx,0xffffffff
   140008004:	e8 df 00 00 00       	call   1400080e8 <_configure_narrow_argv>
   140008009:	e8 c2 00 00 00       	call   1400080d0 <__p___argc>
   14000800e:	8b 00                	mov    eax,DWORD PTR [rax]
   140008010:	89 07                	mov    DWORD PTR [rdi],eax
   140008012:	e8 c1 00 00 00       	call   1400080d8 <__p___argv>
   140008017:	48 8b 00             	mov    rax,QWORD PTR [rax]
   14000801a:	48 89 06             	mov    QWORD PTR [rsi],rax
   14000801d:	e8 9e 01 00 00       	call   1400081c0 <__p__environ>
   140008022:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140008025:	48 89 03             	mov    QWORD PTR [rbx],rax
   140008028:	48 8b 44 24 70       	mov    rax,QWORD PTR [rsp+0x70]
   14000802d:	8b 08                	mov    ecx,DWORD PTR [rax]
   14000802f:	e8 5c 01 00 00       	call   140008190 <_set_new_mode>
   140008034:	31 c0                	xor    eax,eax
   140008036:	48 83 c4 28          	add    rsp,0x28
   14000803a:	5b                   	pop    rbx
   14000803b:	5e                   	pop    rsi
   14000803c:	5f                   	pop    rdi
   14000803d:	5d                   	pop    rbp
   14000803e:	c3                   	ret
   14000803f:	90                   	nop

0000000140008040 <memset>:
   140008040:	ff 25 12 65 00 00    	jmp    QWORD PTR [rip+0x6512]        # 14000e558 <__imp_memset>
   140008046:	90                   	nop
   140008047:	90                   	nop

0000000140008048 <strlen>:
   140008048:	ff 25 12 65 00 00    	jmp    QWORD PTR [rip+0x6512]        # 14000e560 <__imp_strlen>
   14000804e:	90                   	nop
   14000804f:	90                   	nop

0000000140008050 <strnlen>:
   140008050:	ff 25 12 65 00 00    	jmp    QWORD PTR [rip+0x6512]        # 14000e568 <__imp_strnlen>
   140008056:	90                   	nop
   140008057:	90                   	nop

0000000140008058 <wcslen>:
   140008058:	ff 25 12 65 00 00    	jmp    QWORD PTR [rip+0x6512]        # 14000e570 <__imp_wcslen>
   14000805e:	90                   	nop
   14000805f:	90                   	nop

0000000140008060 <wcsnlen>:
   140008060:	ff 25 12 65 00 00    	jmp    QWORD PTR [rip+0x6512]        # 14000e578 <__imp_wcsnlen>
   140008066:	90                   	nop
   140008067:	90                   	nop
   140008068:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000806f:	00 

0000000140008070 <__acrt_iob_func>:
   140008070:	ff 25 82 64 00 00    	jmp    QWORD PTR [rip+0x6482]        # 14000e4f8 <__imp___acrt_iob_func>
   140008076:	90                   	nop
   140008077:	90                   	nop

0000000140008078 <__p__commode>:
   140008078:	ff 25 82 64 00 00    	jmp    QWORD PTR [rip+0x6482]        # 14000e500 <__imp___p__commode>
   14000807e:	90                   	nop
   14000807f:	90                   	nop

0000000140008080 <__p__fmode>:
   140008080:	ff 25 82 64 00 00    	jmp    QWORD PTR [rip+0x6482]        # 14000e508 <__imp___p__fmode>
   140008086:	90                   	nop
   140008087:	90                   	nop

0000000140008088 <__stdio_common_vfprintf>:
   140008088:	ff 25 82 64 00 00    	jmp    QWORD PTR [rip+0x6482]        # 14000e510 <__imp___stdio_common_vfprintf>
   14000808e:	90                   	nop
   14000808f:	90                   	nop

0000000140008090 <fclose>:
   140008090:	ff 25 82 64 00 00    	jmp    QWORD PTR [rip+0x6482]        # 14000e518 <__imp_fclose>
   140008096:	90                   	nop
   140008097:	90                   	nop

0000000140008098 <fflush>:
   140008098:	ff 25 82 64 00 00    	jmp    QWORD PTR [rip+0x6482]        # 14000e520 <__imp_fflush>
   14000809e:	90                   	nop
   14000809f:	90                   	nop

00000001400080a0 <fopen>:
   1400080a0:	ff 25 82 64 00 00    	jmp    QWORD PTR [rip+0x6482]        # 14000e528 <__imp_fopen>
   1400080a6:	90                   	nop
   1400080a7:	90                   	nop

00000001400080a8 <fputc>:
   1400080a8:	ff 25 82 64 00 00    	jmp    QWORD PTR [rip+0x6482]        # 14000e530 <__imp_fputc>
   1400080ae:	90                   	nop
   1400080af:	90                   	nop

00000001400080b0 <fread>:
   1400080b0:	ff 25 82 64 00 00    	jmp    QWORD PTR [rip+0x6482]        # 14000e538 <__imp_fread>
   1400080b6:	90                   	nop
   1400080b7:	90                   	nop

00000001400080b8 <fwrite>:
   1400080b8:	ff 25 82 64 00 00    	jmp    QWORD PTR [rip+0x6482]        # 14000e540 <__imp_fwrite>
   1400080be:	90                   	nop
   1400080bf:	90                   	nop

00000001400080c0 <setvbuf>:
   1400080c0:	ff 25 82 64 00 00    	jmp    QWORD PTR [rip+0x6482]        # 14000e548 <__imp_setvbuf>
   1400080c6:	90                   	nop
   1400080c7:	90                   	nop
   1400080c8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400080cf:	00 

00000001400080d0 <__p___argc>:
   1400080d0:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e470 <__imp___p___argc>
   1400080d6:	90                   	nop
   1400080d7:	90                   	nop

00000001400080d8 <__p___argv>:
   1400080d8:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e478 <__imp___p___argv>
   1400080de:	90                   	nop
   1400080df:	90                   	nop

00000001400080e0 <_cexit>:
   1400080e0:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e480 <__imp__cexit>
   1400080e6:	90                   	nop
   1400080e7:	90                   	nop

00000001400080e8 <_configure_narrow_argv>:
   1400080e8:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e488 <__imp__configure_narrow_argv>
   1400080ee:	90                   	nop
   1400080ef:	90                   	nop

00000001400080f0 <_crt_atexit>:
   1400080f0:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e490 <__imp__crt_atexit>
   1400080f6:	90                   	nop
   1400080f7:	90                   	nop

00000001400080f8 <_errno>:
   1400080f8:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e498 <__imp__errno>
   1400080fe:	90                   	nop
   1400080ff:	90                   	nop

0000000140008100 <_exit>:
   140008100:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e4a0 <__imp__exit>
   140008106:	90                   	nop
   140008107:	90                   	nop

0000000140008108 <_initialize_narrow_environment>:
   140008108:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e4a8 <__imp__initialize_narrow_environment>
   14000810e:	90                   	nop
   14000810f:	90                   	nop

0000000140008110 <_XcptFilter>:
   140008110:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e4b0 <__imp__XcptFilter>
   140008116:	90                   	nop
   140008117:	90                   	nop

0000000140008118 <_initterm>:
   140008118:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e4b8 <__imp__initterm>
   14000811e:	90                   	nop
   14000811f:	90                   	nop

0000000140008120 <_initterm_e>:
   140008120:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e4c0 <__imp__initterm_e>
   140008126:	90                   	nop
   140008127:	90                   	nop

0000000140008128 <__set_app_type>:
   140008128:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e4c8 <__imp___set_app_type>
   14000812e:	90                   	nop
   14000812f:	90                   	nop

0000000140008130 <_set_invalid_parameter_handler>:
   140008130:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e4d0 <__imp__set_invalid_parameter_handler>
   140008136:	90                   	nop
   140008137:	90                   	nop

0000000140008138 <abort>:
   140008138:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e4d8 <__imp_abort>
   14000813e:	90                   	nop
   14000813f:	90                   	nop

0000000140008140 <exit>:
   140008140:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e4e0 <__imp_exit>
   140008146:	90                   	nop
   140008147:	90                   	nop

0000000140008148 <strerror>:
   140008148:	ff 25 9a 63 00 00    	jmp    QWORD PTR [rip+0x639a]        # 14000e4e8 <__imp_strerror>
   14000814e:	90                   	nop
   14000814f:	90                   	nop

0000000140008150 <memcpy>:
   140008150:	ff 25 0a 63 00 00    	jmp    QWORD PTR [rip+0x630a]        # 14000e460 <__imp_memcpy>
   140008156:	90                   	nop
   140008157:	90                   	nop
   140008158:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000815f:	00 

0000000140008160 <__setusermatherr>:
   140008160:	ff 25 ea 62 00 00    	jmp    QWORD PTR [rip+0x62ea]        # 14000e450 <__imp___setusermatherr>
   140008166:	90                   	nop
   140008167:	90                   	nop
   140008168:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000816f:	00 

0000000140008170 <_configthreadlocale>:
   140008170:	ff 25 c2 62 00 00    	jmp    QWORD PTR [rip+0x62c2]        # 14000e438 <__imp__configthreadlocale>
   140008176:	90                   	nop
   140008177:	90                   	nop

0000000140008178 <localeconv>:
   140008178:	ff 25 c2 62 00 00    	jmp    QWORD PTR [rip+0x62c2]        # 14000e440 <__imp_localeconv>
   14000817e:	90                   	nop
   14000817f:	90                   	nop

0000000140008180 <_aligned_free>:
   140008180:	ff 25 82 62 00 00    	jmp    QWORD PTR [rip+0x6282]        # 14000e408 <__imp__aligned_free>
   140008186:	90                   	nop
   140008187:	90                   	nop

0000000140008188 <_aligned_malloc>:
   140008188:	ff 25 82 62 00 00    	jmp    QWORD PTR [rip+0x6282]        # 14000e410 <__imp__aligned_malloc>
   14000818e:	90                   	nop
   14000818f:	90                   	nop

0000000140008190 <_set_new_mode>:
   140008190:	ff 25 82 62 00 00    	jmp    QWORD PTR [rip+0x6282]        # 14000e418 <__imp__set_new_mode>
   140008196:	90                   	nop
   140008197:	90                   	nop

0000000140008198 <free>:
   140008198:	ff 25 82 62 00 00    	jmp    QWORD PTR [rip+0x6282]        # 14000e420 <__imp_free>
   14000819e:	90                   	nop
   14000819f:	90                   	nop

00000001400081a0 <malloc>:
   1400081a0:	ff 25 82 62 00 00    	jmp    QWORD PTR [rip+0x6282]        # 14000e428 <__imp_malloc>
   1400081a6:	90                   	nop
   1400081a7:	90                   	nop
   1400081a8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400081af:	00 

00000001400081b0 <_lock_file>:
   1400081b0:	ff 25 3a 62 00 00    	jmp    QWORD PTR [rip+0x623a]        # 14000e3f0 <__imp__lock_file>
   1400081b6:	90                   	nop
   1400081b7:	90                   	nop

00000001400081b8 <_unlock_file>:
   1400081b8:	ff 25 3a 62 00 00    	jmp    QWORD PTR [rip+0x623a]        # 14000e3f8 <__imp__unlock_file>
   1400081be:	90                   	nop
   1400081bf:	90                   	nop

00000001400081c0 <__p__environ>:
   1400081c0:	ff 25 1a 62 00 00    	jmp    QWORD PTR [rip+0x621a]        # 14000e3e0 <__imp___p__environ>
   1400081c6:	90                   	nop
   1400081c7:	90                   	nop
   1400081c8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400081cf:	00 

00000001400081d0 <mbrtowc>:
   1400081d0:	ff 25 f2 61 00 00    	jmp    QWORD PTR [rip+0x61f2]        # 14000e3c8 <__imp_mbrtowc>
   1400081d6:	90                   	nop
   1400081d7:	90                   	nop

00000001400081d8 <wcrtomb>:
   1400081d8:	ff 25 f2 61 00 00    	jmp    QWORD PTR [rip+0x61f2]        # 14000e3d0 <__imp_wcrtomb>
   1400081de:	90                   	nop
   1400081df:	90                   	nop

00000001400081e0 <VirtualQuery>:
   1400081e0:	ff 25 d2 61 00 00    	jmp    QWORD PTR [rip+0x61d2]        # 14000e3b8 <__imp_VirtualQuery>
   1400081e6:	90                   	nop
   1400081e7:	90                   	nop

00000001400081e8 <VirtualProtect>:
   1400081e8:	ff 25 c2 61 00 00    	jmp    QWORD PTR [rip+0x61c2]        # 14000e3b0 <__imp_VirtualProtect>
   1400081ee:	90                   	nop
   1400081ef:	90                   	nop

00000001400081f0 <Sleep>:
   1400081f0:	ff 25 b2 61 00 00    	jmp    QWORD PTR [rip+0x61b2]        # 14000e3a8 <__imp_Sleep>
   1400081f6:	90                   	nop
   1400081f7:	90                   	nop

00000001400081f8 <SetUnhandledExceptionFilter>:
   1400081f8:	ff 25 a2 61 00 00    	jmp    QWORD PTR [rip+0x61a2]        # 14000e3a0 <__imp_SetUnhandledExceptionFilter>
   1400081fe:	90                   	nop
   1400081ff:	90                   	nop

0000000140008200 <LeaveCriticalSection>:
   140008200:	ff 25 92 61 00 00    	jmp    QWORD PTR [rip+0x6192]        # 14000e398 <__imp_LeaveCriticalSection>
   140008206:	90                   	nop
   140008207:	90                   	nop

0000000140008208 <InitializeCriticalSection>:
   140008208:	ff 25 82 61 00 00    	jmp    QWORD PTR [rip+0x6182]        # 14000e390 <__imp_InitializeCriticalSection>
   14000820e:	90                   	nop
   14000820f:	90                   	nop

0000000140008210 <GetLastError>:
   140008210:	ff 25 72 61 00 00    	jmp    QWORD PTR [rip+0x6172]        # 14000e388 <__imp_GetLastError>
   140008216:	90                   	nop
   140008217:	90                   	nop

0000000140008218 <EnterCriticalSection>:
   140008218:	ff 25 62 61 00 00    	jmp    QWORD PTR [rip+0x6162]        # 14000e380 <__imp_EnterCriticalSection>
   14000821e:	90                   	nop
   14000821f:	90                   	nop

0000000140008220 <DeleteCriticalSection>:
   140008220:	ff 25 52 61 00 00    	jmp    QWORD PTR [rip+0x6152]        # 14000e378 <__imp_DeleteCriticalSection>
   140008226:	90                   	nop
   140008227:	90                   	nop
   140008228:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000822f:	00 

0000000140008230 <clock_gettime64>:
   140008230:	ff 25 52 63 00 00    	jmp    QWORD PTR [rip+0x6352]        # 14000e588 <__imp_clock_gettime64>
   140008236:	90                   	nop
   140008237:	90                   	nop
   140008238:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000823f:	00 

0000000140008240 <main>:
   140008240:	41 57                	push   r15
   140008242:	41 56                	push   r14
   140008244:	55                   	push   rbp
   140008245:	57                   	push   rdi
   140008246:	56                   	push   rsi
   140008247:	53                   	push   rbx
   140008248:	48 81 ec 28 01 00 00 	sub    rsp,0x128
   14000824f:	c5 f8 11 b4 24 80 00 	vmovups XMMWORD PTR [rsp+0x80],xmm6
   140008256:	00 00 
   140008258:	c5 f8 11 bc 24 90 00 	vmovups XMMWORD PTR [rsp+0x90],xmm7
   14000825f:	00 00 
   140008261:	c5 78 11 84 24 a0 00 	vmovups XMMWORD PTR [rsp+0xa0],xmm8
   140008268:	00 00 
   14000826a:	c5 78 11 8c 24 b0 00 	vmovups XMMWORD PTR [rsp+0xb0],xmm9
   140008271:	00 00 
   140008273:	c5 78 11 94 24 c0 00 	vmovups XMMWORD PTR [rsp+0xc0],xmm10
   14000827a:	00 00 
   14000827c:	c5 78 11 9c 24 d0 00 	vmovups XMMWORD PTR [rsp+0xd0],xmm11
   140008283:	00 00 
   140008285:	c5 78 11 a4 24 e0 00 	vmovups XMMWORD PTR [rsp+0xe0],xmm12
   14000828c:	00 00 
   14000828e:	c5 78 11 ac 24 f0 00 	vmovups XMMWORD PTR [rsp+0xf0],xmm13
   140008295:	00 00 
   140008297:	c5 78 11 b4 24 00 01 	vmovups XMMWORD PTR [rsp+0x100],xmm14
   14000829e:	00 00 
   1400082a0:	c5 78 11 bc 24 10 01 	vmovups XMMWORD PTR [rsp+0x110],xmm15
   1400082a7:	00 00 
   1400082a9:	89 cb                	mov    ebx,ecx
   1400082ab:	48 89 d6             	mov    rsi,rdx
   1400082ae:	e8 ad 98 ff ff       	call   140001b60 <__main>
   1400082b3:	83 fb 04             	cmp    ebx,0x4
   1400082b6:	74 6f                	je     140008327 <main+0xe7>
   1400082b8:	b8 01 00 00 00       	mov    eax,0x1
   1400082bd:	c5 f8 10 b4 24 80 00 	vmovups xmm6,XMMWORD PTR [rsp+0x80]
   1400082c4:	00 00 
   1400082c6:	c5 f8 10 bc 24 90 00 	vmovups xmm7,XMMWORD PTR [rsp+0x90]
   1400082cd:	00 00 
   1400082cf:	c5 78 10 84 24 a0 00 	vmovups xmm8,XMMWORD PTR [rsp+0xa0]
   1400082d6:	00 00 
   1400082d8:	c5 78 10 8c 24 b0 00 	vmovups xmm9,XMMWORD PTR [rsp+0xb0]
   1400082df:	00 00 
   1400082e1:	c5 78 10 94 24 c0 00 	vmovups xmm10,XMMWORD PTR [rsp+0xc0]
   1400082e8:	00 00 
   1400082ea:	c5 78 10 9c 24 d0 00 	vmovups xmm11,XMMWORD PTR [rsp+0xd0]
   1400082f1:	00 00 
   1400082f3:	c5 78 10 a4 24 e0 00 	vmovups xmm12,XMMWORD PTR [rsp+0xe0]
   1400082fa:	00 00 
   1400082fc:	c5 78 10 ac 24 f0 00 	vmovups xmm13,XMMWORD PTR [rsp+0xf0]
   140008303:	00 00 
   140008305:	c5 78 10 b4 24 00 01 	vmovups xmm14,XMMWORD PTR [rsp+0x100]
   14000830c:	00 00 
   14000830e:	c5 78 10 bc 24 10 01 	vmovups xmm15,XMMWORD PTR [rsp+0x110]
   140008315:	00 00 
   140008317:	48 81 c4 28 01 00 00 	add    rsp,0x128
   14000831e:	5b                   	pop    rbx
   14000831f:	5e                   	pop    rsi
   140008320:	5f                   	pop    rdi
   140008321:	5d                   	pop    rbp
   140008322:	41 5e                	pop    r14
   140008324:	41 5f                	pop    r15
   140008326:	c3                   	ret
   140008327:	48 8d 54 24 50       	lea    rdx,[rsp+0x50]
   14000832c:	b9 01 00 00 00       	mov    ecx,0x1
   140008331:	e8 fa fe ff ff       	call   140008230 <clock_gettime64>
   140008336:	48 8b 4e 08          	mov    rcx,QWORD PTR [rsi+0x8]
   14000833a:	4c 8d 44 24 38       	lea    r8,[rsp+0x38]
   14000833f:	48 8d 54 24 30       	lea    rdx,[rsp+0x30]
   140008344:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   140008349:	8b 6c 24 58          	mov    ebp,DWORD PTR [rsp+0x58]
   14000834d:	e8 5e 96 ff ff       	call   1400019b0 <carregar_matriz>
   140008352:	48 8b 4e 10          	mov    rcx,QWORD PTR [rsi+0x10]
   140008356:	48 8d 54 24 40       	lea    rdx,[rsp+0x40]
   14000835b:	4c 8d 44 24 48       	lea    r8,[rsp+0x48]
   140008360:	48 89 c3             	mov    rbx,rax
   140008363:	e8 48 96 ff ff       	call   1400019b0 <carregar_matriz>
   140008368:	49 89 c6             	mov    r14,rax
   14000836b:	48 85 db             	test   rbx,rbx
   14000836e:	74 14                	je     140008384 <main+0x144>
   140008370:	48 85 c0             	test   rax,rax
   140008373:	74 0f                	je     140008384 <main+0x144>
   140008375:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   14000837a:	49 89 c7             	mov    r15,rax
   14000837d:	48 3b 44 24 40       	cmp    rax,QWORD PTR [rsp+0x40]
   140008382:	74 16                	je     14000839a <main+0x15a>
   140008384:	48 8b 3d 7d 60 00 00 	mov    rdi,QWORD PTR [rip+0x607d]        # 14000e408 <__imp__aligned_free>
   14000838b:	48 89 d9             	mov    rcx,rbx
   14000838e:	ff d7                	call   rdi
   140008390:	4c 89 f1             	mov    rcx,r14
   140008393:	ff d7                	call   rdi
   140008395:	e9 1e ff ff ff       	jmp    1400082b8 <main+0x78>
   14000839a:	48 8b 4c 24 30       	mov    rcx,QWORD PTR [rsp+0x30]
   14000839f:	ba 40 00 00 00       	mov    edx,0x40
   1400083a4:	48 0f af 4c 24 48    	imul   rcx,QWORD PTR [rsp+0x48]
   1400083aa:	48 c1 e1 02          	shl    rcx,0x2
   1400083ae:	ff 15 5c 60 00 00    	call   QWORD PTR [rip+0x605c]        # 14000e410 <__imp__aligned_malloc>
   1400083b4:	c4 61 f9 6e c0       	vmovq  xmm8,rax
   1400083b9:	48 85 c0             	test   rax,rax
   1400083bc:	74 c6                	je     140008384 <main+0x144>
   1400083be:	4c 8b 44 24 30       	mov    r8,QWORD PTR [rsp+0x30]
   1400083c3:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
   1400083c7:	4c 0f af 44 24 48    	imul   r8,QWORD PTR [rsp+0x48]
   1400083cd:	c4 61 fb 2a d7       	vcvtsi2sd xmm10,xmm0,rdi
   1400083d2:	c5 7b 2a dd          	vcvtsi2sd xmm11,xmm0,ebp
   1400083d6:	4d 85 c0             	test   r8,r8
   1400083d9:	74 0e                	je     1400083e9 <main+0x1a9>
   1400083db:	49 c1 e0 02          	shl    r8,0x2
   1400083df:	31 d2                	xor    edx,edx
   1400083e1:	48 89 c1             	mov    rcx,rax
   1400083e4:	e8 57 fc ff ff       	call   140008040 <memset>
   1400083e9:	48 8d 54 24 50       	lea    rdx,[rsp+0x50]
   1400083ee:	b9 01 00 00 00       	mov    ecx,0x1
   1400083f3:	e8 38 fe ff ff       	call   140008230 <clock_gettime64>
   1400083f8:	48 8d 54 24 50       	lea    rdx,[rsp+0x50]
   1400083fd:	b9 01 00 00 00       	mov    ecx,0x1
   140008402:	c5 f0 57 c9          	vxorps xmm1,xmm1,xmm1
   140008406:	c5 79 6e 7c 24 58    	vmovd  xmm15,DWORD PTR [rsp+0x58]
   14000840c:	c4 61 f3 2a 74 24 50 	vcvtsi2sd xmm14,xmm1,QWORD PTR [rsp+0x50]
   140008413:	e8 18 fe ff ff       	call   140008230 <clock_gettime64>
   140008418:	48 8d 4c 24 48       	lea    rcx,[rsp+0x48]
   14000841d:	4c 8d 44 24 30       	lea    r8,[rsp+0x30]
   140008422:	c5 e8 57 d2          	vxorps xmm2,xmm2,xmm2
   140008426:	45 31 c9             	xor    r9d,r9d
   140008429:	c4 e1 eb 2a 7c 24 50 	vcvtsi2sd xmm7,xmm2,QWORD PTR [rsp+0x50]
   140008430:	4c 89 44 24 60       	mov    QWORD PTR [rsp+0x60],r8
   140008435:	48 89 4c 24 50       	mov    QWORD PTR [rsp+0x50],rcx
   14000843a:	45 31 c0             	xor    r8d,r8d
   14000843d:	48 8d 54 24 50       	lea    rdx,[rsp+0x50]
   140008442:	48 8d 0d 87 90 ff ff 	lea    rcx,[rip+0xffffffffffff9087]        # 1400014d0 <main._omp_fn.0>
   140008449:	c5 eb 2a 74 24 58    	vcvtsi2sd xmm6,xmm2,DWORD PTR [rsp+0x58]
   14000844f:	c5 79 d6 44 24 68    	vmovq  QWORD PTR [rsp+0x68],xmm8
   140008455:	48 89 5c 24 78       	mov    QWORD PTR [rsp+0x78],rbx
   14000845a:	4c 89 74 24 70       	mov    QWORD PTR [rsp+0x70],r14
   14000845f:	4c 89 7c 24 58       	mov    QWORD PTR [rsp+0x58],r15
   140008464:	e8 37 96 ff ff       	call   140001aa0 <GOMP_parallel>
   140008469:	48 8d 54 24 50       	lea    rdx,[rsp+0x50]
   14000846e:	b9 01 00 00 00       	mov    ecx,0x1
   140008473:	e8 b8 fd ff ff       	call   140008230 <clock_gettime64>
   140008478:	c5 e0 57 db          	vxorps xmm3,xmm3,xmm3
   14000847c:	c4 e2 c1 99 35 cb 1b 	vfmadd132sd xmm6,xmm7,QWORD PTR [rip+0x1bcb]        # 14000a050 <.rdata+0x40>
   140008483:	00 00 
   140008485:	c5 e3 2a 64 24 58    	vcvtsi2sd xmm4,xmm3,DWORD PTR [rsp+0x58]
   14000848b:	c4 e1 e3 2a 6c 24 50 	vcvtsi2sd xmm5,xmm3,QWORD PTR [rsp+0x50]
   140008492:	c4 e2 d1 99 25 b5 1b 	vfmadd132sd xmm4,xmm5,QWORD PTR [rip+0x1bb5]        # 14000a050 <.rdata+0x40>
   140008499:	00 00 
   14000849b:	48 8d 54 24 50       	lea    rdx,[rsp+0x50]
   1400084a0:	b9 01 00 00 00       	mov    ecx,0x1
   1400084a5:	c5 5b 5c ce          	vsubsd xmm9,xmm4,xmm6
   1400084a9:	e8 82 fd ff ff       	call   140008230 <clock_gettime64>
   1400084ae:	48 8b 4e 18          	mov    rcx,QWORD PTR [rsi+0x18]
   1400084b2:	48 8d 15 5a 1b 00 00 	lea    rdx,[rip+0x1b5a]        # 14000a013 <.rdata+0x3>
   1400084b9:	c4 41 10 57 ed       	vxorps xmm13,xmm13,xmm13
   1400084be:	c4 61 93 2a 64 24 50 	vcvtsi2sd xmm12,xmm13,QWORD PTR [rsp+0x50]
   1400084c5:	c5 13 2a 6c 24 58    	vcvtsi2sd xmm13,xmm13,DWORD PTR [rsp+0x58]
   1400084cb:	e8 d0 fb ff ff       	call   1400080a0 <fopen>
   1400084d0:	49 89 c1             	mov    r9,rax
   1400084d3:	48 85 c0             	test   rax,rax
   1400084d6:	74 5d                	je     140008535 <main+0x2f5>
   1400084d8:	41 b8 01 00 00 00    	mov    r8d,0x1
   1400084de:	ba 08 00 00 00       	mov    edx,0x8
   1400084e3:	48 8d 4c 24 30       	lea    rcx,[rsp+0x30]
   1400084e8:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   1400084ed:	e8 c6 fb ff ff       	call   1400080b8 <fwrite>
   1400084f2:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   1400084f7:	41 b8 01 00 00 00    	mov    r8d,0x1
   1400084fd:	ba 08 00 00 00       	mov    edx,0x8
   140008502:	48 8d 4c 24 48       	lea    rcx,[rsp+0x48]
   140008507:	e8 ac fb ff ff       	call   1400080b8 <fwrite>
   14000850c:	4c 8b 44 24 30       	mov    r8,QWORD PTR [rsp+0x30]
   140008511:	4c 8b 4c 24 28       	mov    r9,QWORD PTR [rsp+0x28]
   140008516:	ba 04 00 00 00       	mov    edx,0x4
   14000851b:	4c 0f af 44 24 48    	imul   r8,QWORD PTR [rsp+0x48]
   140008521:	c4 61 f9 7e c1       	vmovq  rcx,xmm8
   140008526:	e8 8d fb ff ff       	call   1400080b8 <fwrite>
   14000852b:	48 8b 4c 24 28       	mov    rcx,QWORD PTR [rsp+0x28]
   140008530:	e8 5b fb ff ff       	call   140008090 <fclose>
   140008535:	48 8d 54 24 50       	lea    rdx,[rsp+0x50]
   14000853a:	b9 01 00 00 00       	mov    ecx,0x1
   14000853f:	e8 ec fc ff ff       	call   140008230 <clock_gettime64>
   140008544:	c4 63 01 22 7c 24 58 	vpinsrd xmm15,xmm15,DWORD PTR [rsp+0x58],0x1
   14000854b:	01 
   14000854c:	c5 f8 57 c0          	vxorps xmm0,xmm0,xmm0
   140008550:	c4 e1 fb 2a 4c 24 50 	vcvtsi2sd xmm1,xmm0,QWORD PTR [rsp+0x50]
   140008557:	62 f1 ff 08 7b 74 24 	vcvtusi2sd xmm6,xmm0,QWORD PTR [rsp+0x30]
   14000855e:	06 
   14000855f:	c4 41 73 58 f6       	vaddsd xmm14,xmm1,xmm14
   140008564:	62 d1 ff 08 7b df    	vcvtusi2sd xmm3,xmm0,r15
   14000856a:	62 f1 ff 08 7b 44 24 	vcvtusi2sd xmm0,xmm0,QWORD PTR [rsp+0x48]
   140008571:	09 
   140008572:	c5 fb 59 0d de 1a 00 	vmulsd xmm1,xmm0,QWORD PTR [rip+0x1ade]        # 14000a058 <.rdata+0x48>
   140008579:	00 
   14000857a:	c5 cb 59 eb          	vmulsd xmm5,xmm6,xmm3
   14000857e:	c4 41 23 58 dd       	vaddsd xmm11,xmm11,xmm13
   140008583:	c4 41 2b 58 d4       	vaddsd xmm10,xmm10,xmm12
   140008588:	c4 62 a9 99 1d bf 1a 	vfmadd132sd xmm11,xmm10,QWORD PTR [rip+0x1abf]        # 14000a050 <.rdata+0x40>
   14000858f:	00 00 
   140008591:	c4 41 f9 7e c8       	vmovq  r8,xmm9
   140008596:	48 8d 0d 7b 1a 00 00 	lea    rcx,[rip+0x1a7b]        # 14000a018 <.rdata+0x8>
   14000859d:	c4 c1 7a e6 d7       	vcvtdq2pd xmm2,xmm15
   1400085a2:	c5 e9 15 fa          	vunpckhpd xmm7,xmm2,xmm2
   1400085a6:	c5 c1 58 e2          	vaddpd xmm4,xmm7,xmm2
   1400085aa:	c4 e2 89 99 25 9d 1a 	vfmadd132sd xmm4,xmm14,QWORD PTR [rip+0x1a9d]        # 14000a050 <.rdata+0x40>
   1400085b1:	00 00 
   1400085b3:	c5 53 59 f1          	vmulsd xmm14,xmm5,xmm1
   1400085b7:	c5 79 29 ca          	vmovapd xmm2,xmm9
   1400085bb:	c4 41 0b 5e f9       	vdivsd xmm15,xmm14,xmm9
   1400085c0:	c4 c1 5b 5c cb       	vsubsd xmm1,xmm4,xmm11
   1400085c5:	c4 e1 f9 7e ca       	vmovq  rdx,xmm1
   1400085ca:	c4 41 f9 7e f9       	vmovq  r9,xmm15
   1400085cf:	c5 79 29 fb          	vmovapd xmm3,xmm15
   1400085d3:	e8 a8 9d ff ff       	call   140002380 <__mingw_printf>
   1400085d8:	48 8b 35 29 5e 00 00 	mov    rsi,QWORD PTR [rip+0x5e29]        # 14000e408 <__imp__aligned_free>
   1400085df:	48 89 d9             	mov    rcx,rbx
   1400085e2:	ff d6                	call   rsi
   1400085e4:	4c 89 f1             	mov    rcx,r14
   1400085e7:	ff d6                	call   rsi
   1400085e9:	c4 61 f9 7e c1       	vmovq  rcx,xmm8
   1400085ee:	ff d6                	call   rsi
   1400085f0:	31 c0                	xor    eax,eax
   1400085f2:	e9 c6 fc ff ff       	jmp    1400082bd <main+0x7d>
   1400085f7:	90                   	nop
   1400085f8:	90                   	nop
   1400085f9:	90                   	nop
   1400085fa:	90                   	nop
   1400085fb:	90                   	nop
   1400085fc:	90                   	nop
   1400085fd:	90                   	nop
   1400085fe:	90                   	nop
   1400085ff:	90                   	nop

0000000140008600 <dtoa_lock_cleanup>:
   140008600:	48 83 ec 38          	sub    rsp,0x38
   140008604:	b8 03 00 00 00       	mov    eax,0x3
   140008609:	87 05 41 54 00 00    	xchg   DWORD PTR [rip+0x5441],eax        # 14000da50 <dtoa_CS_init>
   14000860f:	83 f8 02             	cmp    eax,0x2
   140008612:	74 05                	je     140008619 <dtoa_lock_cleanup+0x19>
   140008614:	48 83 c4 38          	add    rsp,0x38
   140008618:	c3                   	ret
   140008619:	48 8b 05 58 5d 00 00 	mov    rax,QWORD PTR [rip+0x5d58]        # 14000e378 <__imp_DeleteCriticalSection>
   140008620:	48 8d 0d 39 54 00 00 	lea    rcx,[rip+0x5439]        # 14000da60 <dtoa_CritSec>
   140008627:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   14000862c:	ff d0                	call   rax
   14000862e:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   140008633:	48 8d 0d 4e 54 00 00 	lea    rcx,[rip+0x544e]        # 14000da88 <dtoa_CritSec+0x28>
   14000863a:	48 83 c4 38          	add    rsp,0x38
   14000863e:	48 ff e0             	rex.W jmp rax
   140008641:	90                   	nop
   140008642:	90                   	nop
   140008643:	90                   	nop
   140008644:	90                   	nop
   140008645:	90                   	nop
   140008646:	90                   	nop
   140008647:	90                   	nop
   140008648:	90                   	nop
   140008649:	90                   	nop
   14000864a:	90                   	nop
   14000864b:	90                   	nop
   14000864c:	90                   	nop
   14000864d:	90                   	nop
   14000864e:	90                   	nop
   14000864f:	90                   	nop

0000000140008650 <set_fast_math>:
   140008650:	48 83 ec 18          	sub    rsp,0x18
   140008654:	0f ae 5c 24 0c       	stmxcsr DWORD PTR [rsp+0xc]
   140008659:	8b 44 24 0c          	mov    eax,DWORD PTR [rsp+0xc]
   14000865d:	0d 40 80 00 00       	or     eax,0x8040
   140008662:	89 44 24 08          	mov    DWORD PTR [rsp+0x8],eax
   140008666:	0f ae 54 24 08       	ldmxcsr DWORD PTR [rsp+0x8]
   14000866b:	48 83 c4 18          	add    rsp,0x18
   14000866f:	c3                   	ret

0000000140008670 <register_frame_ctor>:
   140008670:	e9 3b 8e ff ff       	jmp    1400014b0 <__gcc_register_frame>
   140008675:	90                   	nop
   140008676:	90                   	nop
   140008677:	90                   	nop
   140008678:	90                   	nop
   140008679:	90                   	nop
   14000867a:	90                   	nop
   14000867b:	90                   	nop
   14000867c:	90                   	nop
   14000867d:	90                   	nop
   14000867e:	90                   	nop
   14000867f:	90                   	nop
