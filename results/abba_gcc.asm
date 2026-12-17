
abba_bench: formato do arquivo elf64-x86-64


Desmontagem da seção .init:

0000000000001000 <_init>:
    1000:	f3 0f 1e fa          	endbr64
    1004:	48 83 ec 08          	sub    rsp,0x8
    1008:	48 8b 05 d9 3f 00 00 	mov    rax,QWORD PTR [rip+0x3fd9]        # 4fe8 <__gmon_start__>
    100f:	48 85 c0             	test   rax,rax
    1012:	74 02                	je     1016 <_init+0x16>
    1014:	ff d0                	call   rax
    1016:	48 83 c4 08          	add    rsp,0x8
    101a:	c3                   	ret

Desmontagem da seção .plt:

0000000000001020 <.plt>:
    1020:	ff 35 62 3f 00 00    	push   QWORD PTR [rip+0x3f62]        # 4f88 <_GLOBAL_OFFSET_TABLE_+0x8>
    1026:	ff 25 64 3f 00 00    	jmp    QWORD PTR [rip+0x3f64]        # 4f90 <_GLOBAL_OFFSET_TABLE_+0x10>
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

Desmontagem da seção .plt.got:

00000000000010b0 <__cxa_finalize@plt>:
    10b0:	f3 0f 1e fa          	endbr64
    10b4:	ff 25 3e 3f 00 00    	jmp    QWORD PTR [rip+0x3f3e]        # 4ff8 <__cxa_finalize@GLIBC_2.2.5>
    10ba:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Desmontagem da seção .plt.sec:

00000000000010c0 <pthread_setaffinity_np@plt>:
    10c0:	f3 0f 1e fa          	endbr64
    10c4:	ff 25 ce 3e 00 00    	jmp    QWORD PTR [rip+0x3ece]        # 4f98 <pthread_setaffinity_np@GLIBC_2.34>
    10ca:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000010d0 <qsort@plt>:
    10d0:	f3 0f 1e fa          	endbr64
    10d4:	ff 25 c6 3e 00 00    	jmp    QWORD PTR [rip+0x3ec6]        # 4fa0 <qsort@GLIBC_2.2.5>
    10da:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000010e0 <clock_gettime@plt>:
    10e0:	f3 0f 1e fa          	endbr64
    10e4:	ff 25 be 3e 00 00    	jmp    QWORD PTR [rip+0x3ebe]        # 4fa8 <clock_gettime@GLIBC_2.17>
    10ea:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000010f0 <__stack_chk_fail@plt>:
    10f0:	f3 0f 1e fa          	endbr64
    10f4:	ff 25 b6 3e 00 00    	jmp    QWORD PTR [rip+0x3eb6]        # 4fb0 <__stack_chk_fail@GLIBC_2.4>
    10fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001100 <log@plt>:
    1100:	f3 0f 1e fa          	endbr64
    1104:	ff 25 ae 3e 00 00    	jmp    QWORD PTR [rip+0x3eae]        # 4fb8 <log@GLIBC_2.29>
    110a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001110 <__printf_chk@plt>:
    1110:	f3 0f 1e fa          	endbr64
    1114:	ff 25 a6 3e 00 00    	jmp    QWORD PTR [rip+0x3ea6]        # 4fc0 <__printf_chk@GLIBC_2.3.4>
    111a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001120 <pthread_self@plt>:
    1120:	f3 0f 1e fa          	endbr64
    1124:	ff 25 9e 3e 00 00    	jmp    QWORD PTR [rip+0x3e9e]        # 4fc8 <pthread_self@GLIBC_2.2.5>
    112a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

0000000000001130 <__fprintf_chk@plt>:
    1130:	f3 0f 1e fa          	endbr64
    1134:	ff 25 96 3e 00 00    	jmp    QWORD PTR [rip+0x3e96]        # 4fd0 <__fprintf_chk@GLIBC_2.3.4>
    113a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

Desmontagem da seção .text:

0000000000001140 <main>:
    1140:	f3 0f 1e fa          	endbr64
    1144:	41 57                	push   r15
    1146:	b9 0f 00 00 00       	mov    ecx,0xf
    114b:	41 56                	push   r14
    114d:	41 55                	push   r13
    114f:	41 54                	push   r12
    1151:	55                   	push   rbp
    1152:	53                   	push   rbx
    1153:	48 81 ec b8 09 00 00 	sub    rsp,0x9b8
    115a:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1161:	00 00 
    1163:	48 89 84 24 a8 09 00 	mov    QWORD PTR [rsp+0x9a8],rax
    116a:	00 
    116b:	31 c0                	xor    eax,eax
    116d:	48 8d bc 24 a8 07 00 	lea    rdi,[rsp+0x7a8]
    1174:	00 
    1175:	4c 8d a4 24 a0 07 00 	lea    r12,[rsp+0x7a0]
    117c:	00 
    117d:	f3 48 ab             	rep stos QWORD PTR [rdi],rax
    1180:	48 c7 84 24 a0 07 00 	mov    QWORD PTR [rsp+0x7a0],0x4
    1187:	00 04 00 00 00 
    118c:	e8 8f ff ff ff       	call   1120 <pthread_self@plt>
    1191:	4c 89 e2             	mov    rdx,r12
    1194:	be 80 00 00 00       	mov    esi,0x80
    1199:	48 89 c7             	mov    rdi,rax
    119c:	48 89 c5             	mov    rbp,rax
    119f:	e8 1c ff ff ff       	call   10c0 <pthread_setaffinity_np@plt>
    11a4:	41 ba 02 00 00 00    	mov    r10d,0x2
    11aa:	85 c0                	test   eax,eax
    11ac:	74 32                	je     11e0 <main+0xa0>
    11ae:	31 c0                	xor    eax,eax
    11b0:	b9 1e 00 00 00       	mov    ecx,0x1e
    11b5:	4c 89 e2             	mov    rdx,r12
    11b8:	be 80 00 00 00       	mov    esi,0x80
    11bd:	48 8d bc 24 a8 07 00 	lea    rdi,[rsp+0x7a8]
    11c4:	00 
    11c5:	f3 ab                	rep stos DWORD PTR [rdi],eax
    11c7:	48 89 ef             	mov    rdi,rbp
    11ca:	48 c7 84 24 a0 07 00 	mov    QWORD PTR [rsp+0x7a0],0x1
    11d1:	00 01 00 00 00 
    11d6:	e8 e5 fe ff ff       	call   10c0 <pthread_setaffinity_np@plt>
    11db:	f7 d8                	neg    eax
    11dd:	45 19 d2             	sbb    r10d,r10d
    11e0:	bb 02 00 00 00       	mov    ebx,0x2
    11e5:	48 8d 05 74 bb 00 00 	lea    rax,[rip+0xbb74]        # cd60 <g_data>
    11ec:	66 0f 6f 0d bc 20 00 	movdqa xmm1,XMMWORD PTR [rip+0x20bc]        # 32b0 <_IO_stdin_used+0x2b0>
    11f3:	00 
    11f4:	66 48 0f 6e e3       	movq   xmm4,rbx
    11f9:	bb 04 00 00 00       	mov    ebx,0x4
    11fe:	48 8d 90 00 00 10 00 	lea    rdx,[rax+0x100000]
    1205:	66 48 0f 6e db       	movq   xmm3,rbx
    120a:	66 0f 6c e4          	punpcklqdq xmm4,xmm4
    120e:	66 0f 6c db          	punpcklqdq xmm3,xmm3
    1212:	0f 1f 00             	nop    DWORD PTR [rax]
    1215:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    121c:	00 00 00 00 
    1220:	66 0f 6f c1          	movdqa xmm0,xmm1
    1224:	66 0f 6f e9          	movdqa xmm5,xmm1
    1228:	66 0f d4 cb          	paddq  xmm1,xmm3
    122c:	48 83 c0 10          	add    rax,0x10
    1230:	66 0f d4 c4          	paddq  xmm0,xmm4
    1234:	0f c6 e8 88          	shufps xmm5,xmm0,0x88
    1238:	66 0f 6f c5          	movdqa xmm0,xmm5
    123c:	66 0f 6f d5          	movdqa xmm2,xmm5
    1240:	66 0f 72 f0 02       	pslld  xmm0,0x2
    1245:	66 0f 72 d2 03       	psrld  xmm2,0x3
    124a:	66 0f fe c5          	paddd  xmm0,xmm5
    124e:	66 0f 72 f0 03       	pslld  xmm0,0x3
    1253:	66 0f fe c5          	paddd  xmm0,xmm5
    1257:	66 0f 72 f0 07       	pslld  xmm0,0x7
    125c:	66 0f fa c5          	psubd  xmm0,xmm5
    1260:	66 0f 72 f0 02       	pslld  xmm0,0x2
    1265:	66 0f fa c5          	psubd  xmm0,xmm5
    1269:	66 0f 6f f0          	movdqa xmm6,xmm0
    126d:	66 0f 72 f6 05       	pslld  xmm6,0x5
    1272:	66 0f fa f0          	psubd  xmm6,xmm0
    1276:	66 0f 6f c6          	movdqa xmm0,xmm6
    127a:	66 0f 72 f0 08       	pslld  xmm0,0x8
    127f:	66 0f fa c6          	psubd  xmm0,xmm6
    1283:	66 0f 72 f0 04       	pslld  xmm0,0x4
    1288:	66 0f fe c5          	paddd  xmm0,xmm5
    128c:	66 0f ef d0          	pxor   xmm2,xmm0
    1290:	0f 29 50 f0          	movaps XMMWORD PTR [rax-0x10],xmm2
    1294:	48 39 d0             	cmp    rax,rdx
    1297:	75 87                	jne    1220 <main+0xe0>
    1299:	be 00 00 04 00       	mov    esi,0x40000
    129e:	48 8d 3d bb ba 00 00 	lea    rdi,[rip+0xbabb]        # cd60 <g_data>
    12a5:	bb a0 86 01 00       	mov    ebx,0x186a0
    12aa:	45 31 c9             	xor    r9d,r9d
    12ad:	e8 8e 07 00 00       	call   1a40 <popcnt_kernighan>
    12b2:	be 00 00 04 00       	mov    esi,0x40000
    12b7:	48 8d 3d a2 ba 00 00 	lea    rdi,[rip+0xbaa2]        # cd60 <g_data>
    12be:	49 89 c3             	mov    r11,rax
    12c1:	e8 ba 07 00 00       	call   1a80 <popcnt_swar>
    12c6:	49 89 c0             	mov    r8,rax
    12c9:	e8 02 09 00 00       	call   1bd0 <popcnt_swar_u4>
    12ce:	b9 78 56 34 12       	mov    ecx,0x12345678
    12d3:	31 f6                	xor    esi,esi
    12d5:	48 89 c5             	mov    rbp,rax
    12d8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
    12df:	00 
    12e0:	69 c9 0d 66 19 00    	imul   ecx,ecx,0x19660d
    12e6:	81 c1 5f f3 6e 3c    	add    ecx,0x3c6ef35f
    12ec:	89 cf                	mov    edi,ecx
    12ee:	e8 ed 09 00 00       	call   1ce0 <popcnt32_kern_one>
    12f3:	89 cf                	mov    edi,ecx
    12f5:	89 c0                	mov    eax,eax
    12f7:	49 01 c1             	add    r9,rax
    12fa:	e8 01 0a 00 00       	call   1d00 <popcnt32_swar_one>
    12ff:	89 c0                	mov    eax,eax
    1301:	48 01 c6             	add    rsi,rax
    1304:	48 83 eb 01          	sub    rbx,0x1
    1308:	75 d6                	jne    12e0 <main+0x1a0>
    130a:	4d 39 c3             	cmp    r11,r8
    130d:	0f 95 c0             	setne  al
    1310:	49 39 eb             	cmp    r11,rbp
    1313:	0f 95 c2             	setne  dl
    1316:	08 d0                	or     al,dl
    1318:	75 05                	jne    131f <main+0x1df>
    131a:	49 39 f1             	cmp    r9,rsi
    131d:	74 48                	je     1367 <main+0x227>
    131f:	48 8b 3d fa 3c 00 00 	mov    rdi,QWORD PTR [rip+0x3cfa]        # 5020 <stderr@GLIBC_2.2.5>
    1326:	48 8d 15 e2 1c 00 00 	lea    rdx,[rip+0x1ce2]        # 300f <_IO_stdin_used+0xf>
    132d:	be 02 00 00 00       	mov    esi,0x2
    1332:	31 c0                	xor    eax,eax
    1334:	e8 f7 fd ff ff       	call   1130 <__fprintf_chk@plt>
    1339:	b8 01 00 00 00       	mov    eax,0x1
    133e:	48 8b 94 24 a8 09 00 	mov    rdx,QWORD PTR [rsp+0x9a8]
    1345:	00 
    1346:	64 48 2b 14 25 28 00 	sub    rdx,QWORD PTR fs:0x28
    134d:	00 00 
    134f:	0f 85 d2 05 00 00    	jne    1927 <main+0x7e7>
    1355:	48 81 c4 b8 09 00 00 	add    rsp,0x9b8
    135c:	5b                   	pop    rbx
    135d:	5d                   	pop    rbp
    135e:	41 5c                	pop    r12
    1360:	41 5d                	pop    r13
    1362:	41 5e                	pop    r14
    1364:	41 5f                	pop    r15
    1366:	c3                   	ret
    1367:	50                   	push   rax
    1368:	4c 89 d9             	mov    rcx,r11
    136b:	44 89 d2             	mov    edx,r10d
    136e:	41 b8 00 00 04 00    	mov    r8d,0x40000
    1374:	68 a0 86 01 00       	push   0x186a0
    1379:	48 8d 35 18 1e 00 00 	lea    rsi,[rip+0x1e18]        # 3198 <_IO_stdin_used+0x198>
    1380:	bf 02 00 00 00       	mov    edi,0x2
    1385:	31 c0                	xor    eax,eax
    1387:	bd 08 00 00 00       	mov    ebp,0x8
    138c:	e8 7f fd ff ff       	call   1110 <__printf_chk@plt>
    1391:	5a                   	pop    rdx
    1392:	59                   	pop    rcx
    1393:	66 90                	xchg   ax,ax
    1395:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    139c:	00 00 00 00 
    13a0:	48 8d 3d 99 06 00 00 	lea    rdi,[rip+0x699]        # 1a40 <popcnt_kernighan>
    13a7:	e8 14 15 00 00       	call   28c0 <run_buf_us>
    13ac:	48 8d 3d cd 06 00 00 	lea    rdi,[rip+0x6cd]        # 1a80 <popcnt_swar>
    13b3:	e8 08 15 00 00       	call   28c0 <run_buf_us>
    13b8:	48 8d 3d 11 08 00 00 	lea    rdi,[rip+0x811]        # 1bd0 <popcnt_swar_u4>
    13bf:	e8 fc 14 00 00       	call   28c0 <run_buf_us>
    13c4:	83 ed 01             	sub    ebp,0x1
    13c7:	75 d7                	jne    13a0 <main+0x260>
    13c9:	48 8d 84 24 d0 04 00 	lea    rax,[rsp+0x4d0]
    13d0:	00 
    13d1:	48 8d ac 24 c0 05 00 	lea    rbp,[rsp+0x5c0]
    13d8:	00 
    13d9:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
    13de:	49 89 c7             	mov    r15,rax
    13e1:	48 8d 84 24 d0 00 00 	lea    rax,[rsp+0xd0]
    13e8:	00 
    13e9:	48 8d 4c 24 50       	lea    rcx,[rsp+0x50]
    13ee:	48 89 44 24 30       	mov    QWORD PTR [rsp+0x30],rax
    13f3:	49 89 c6             	mov    r14,rax
    13f6:	48 8d 84 24 50 01 00 	lea    rax,[rsp+0x150]
    13fd:	00 
    13fe:	48 89 4c 24 40       	mov    QWORD PTR [rsp+0x40],rcx
    1403:	49 89 c5             	mov    r13,rax
    1406:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
    140b:	48 89 6c 24 48       	mov    QWORD PTR [rsp+0x48],rbp
    1410:	48 89 6c 24 20       	mov    QWORD PTR [rsp+0x20],rbp
    1415:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    141c:	00 00 00 00 
    1420:	49 83 c7 10          	add    r15,0x10
    1424:	48 83 c5 10          	add    rbp,0x10
    1428:	49 83 c6 08          	add    r14,0x8
    142c:	49 83 c5 08          	add    r13,0x8
    1430:	48 8d 3d 09 06 00 00 	lea    rdi,[rip+0x609]        # 1a40 <popcnt_kernighan>
    1437:	48 89 4c 24 18       	mov    QWORD PTR [rsp+0x18],rcx
    143c:	e8 7f 14 00 00       	call   28c0 <run_buf_us>
    1441:	48 8d 3d 38 06 00 00 	lea    rdi,[rip+0x638]        # 1a80 <popcnt_swar>
    1448:	f2 41 0f 11 47 f0    	movsd  QWORD PTR [r15-0x10],xmm0
    144e:	f2 0f 11 44 24 10    	movsd  QWORD PTR [rsp+0x10],xmm0
    1454:	e8 67 14 00 00       	call   28c0 <run_buf_us>
    1459:	48 8d 3d 20 06 00 00 	lea    rdi,[rip+0x620]        # 1a80 <popcnt_swar>
    1460:	f2 0f 11 45 f0       	movsd  QWORD PTR [rbp-0x10],xmm0
    1465:	f2 0f 11 44 24 08    	movsd  QWORD PTR [rsp+0x8],xmm0
    146b:	e8 50 14 00 00       	call   28c0 <run_buf_us>
    1470:	48 8d 3d c9 05 00 00 	lea    rdi,[rip+0x5c9]        # 1a40 <popcnt_kernighan>
    1477:	f2 0f 11 45 f8       	movsd  QWORD PTR [rbp-0x8],xmm0
    147c:	f2 0f 11 04 24       	movsd  QWORD PTR [rsp],xmm0
    1481:	e8 3a 14 00 00       	call   28c0 <run_buf_us>
    1486:	f2 0f 10 4c 24 10    	movsd  xmm1,QWORD PTR [rsp+0x10]
    148c:	f2 0f 10 54 24 08    	movsd  xmm2,QWORD PTR [rsp+0x8]
    1492:	f2 0f 58 14 24       	addsd  xmm2,QWORD PTR [rsp]
    1497:	48 8b 4c 24 18       	mov    rcx,QWORD PTR [rsp+0x18]
    149c:	f2 41 0f 11 47 f8    	movsd  QWORD PTR [r15-0x8],xmm0
    14a2:	f2 0f 59 15 6e 1d 00 	mulsd  xmm2,QWORD PTR [rip+0x1d6e]        # 3218 <_IO_stdin_used+0x218>
    14a9:	00 
    14aa:	f2 0f 58 c8          	addsd  xmm1,xmm0
    14ae:	f2 0f 59 0d 62 1d 00 	mulsd  xmm1,QWORD PTR [rip+0x1d62]        # 3218 <_IO_stdin_used+0x218>
    14b5:	00 
    14b6:	48 83 c1 08          	add    rcx,0x8
    14ba:	f2 41 0f 11 56 f8    	movsd  QWORD PTR [r14-0x8],xmm2
    14c0:	f2 0f 11 49 f8       	movsd  QWORD PTR [rcx-0x8],xmm1
    14c5:	f2 0f 5e ca          	divsd  xmm1,xmm2
    14c9:	f2 41 0f 11 4d f8    	movsd  QWORD PTR [r13-0x8],xmm1
    14cf:	4c 3b 7c 24 20       	cmp    r15,QWORD PTR [rsp+0x20]
    14d4:	0f 85 46 ff ff ff    	jne    1420 <main+0x2e0>
    14da:	48 8b 74 24 38       	mov    rsi,QWORD PTR [rsp+0x38]
    14df:	48 8d 0d 36 1b 00 00 	lea    rcx,[rip+0x1b36]        # 301c <_IO_stdin_used+0x1c>
    14e6:	ba 1e 00 00 00       	mov    edx,0x1e
    14eb:	48 8d 3d 2d 1b 00 00 	lea    rdi,[rip+0x1b2d]        # 301f <_IO_stdin_used+0x1f>
    14f2:	bd 01 00 00 00       	mov    ebp,0x1
    14f7:	41 be 03 00 00 00    	mov    r14d,0x3
    14fd:	e8 8e 0b 00 00       	call   2090 <summarize_series>
    1502:	48 8b 74 24 48       	mov    rsi,QWORD PTR [rsp+0x48]
    1507:	48 c1 e5 3f          	shl    rbp,0x3f
    150b:	48 8d 0d 0a 1b 00 00 	lea    rcx,[rip+0x1b0a]        # 301c <_IO_stdin_used+0x1c>
    1512:	ba 1e 00 00 00       	mov    edx,0x1e
    1517:	48 8d 3d 16 1b 00 00 	lea    rdi,[rip+0x1b16]        # 3034 <_IO_stdin_used+0x34>
    151e:	e8 6d 0b 00 00       	call   2090 <summarize_series>
    1523:	48 8b 4c 24 28       	mov    rcx,QWORD PTR [rsp+0x28]
    1528:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
    152d:	48 8d 3d 13 1b 00 00 	lea    rdi,[rip+0x1b13]        # 3047 <_IO_stdin_used+0x47>
    1534:	48 8b 74 24 40       	mov    rsi,QWORD PTR [rsp+0x40]
    1539:	e8 e2 0c 00 00       	call   2220 <summarize_pair.constprop.0>
    153e:	48 8d 35 16 1b 00 00 	lea    rsi,[rip+0x1b16]        # 305b <_IO_stdin_used+0x5b>
    1545:	bf 02 00 00 00       	mov    edi,0x2
    154a:	31 c0                	xor    eax,eax
    154c:	e8 bf fb ff ff       	call   1110 <__printf_chk@plt>
    1551:	e9 b8 00 00 00       	jmp    160e <main+0x4ce>
    1556:	f2 48 0f 2c c0       	cvttsd2si rax,xmm0
    155b:	48 8d 50 01          	lea    rdx,[rax+0x1]
    155f:	4c 39 f2             	cmp    rdx,r14
    1562:	48 0f 43 d0          	cmovae rdx,rax
    1566:	48 85 c0             	test   rax,rax
    1569:	0f 88 15 01 00 00    	js     1684 <main+0x544>
    156f:	66 0f ef c9          	pxor   xmm1,xmm1
    1573:	f2 48 0f 2a c8       	cvtsi2sd xmm1,rax
    1578:	f2 0f 5c c1          	subsd  xmm0,xmm1
    157c:	f2 0f 10 1d 8c 1c 00 	movsd  xmm3,QWORD PTR [rip+0x1c8c]        # 3210 <_IO_stdin_used+0x210>
    1583:	00 
    1584:	f2 0f 5c d8          	subsd  xmm3,xmm0
    1588:	f2 0f 59 84 d4 a0 07 	mulsd  xmm0,QWORD PTR [rsp+rdx*8+0x7a0]
    158f:	00 00 
    1591:	f2 0f 59 9c c4 a0 07 	mulsd  xmm3,QWORD PTR [rsp+rax*8+0x7a0]
    1598:	00 00 
    159a:	f2 0f 58 d8          	addsd  xmm3,xmm0
    159e:	66 0f ef c0          	pxor   xmm0,xmm0
    15a2:	66 0f 2f d8          	comisd xmm3,xmm0
    15a6:	0f 86 f9 00 00 00    	jbe    16a5 <main+0x565>
    15ac:	f2 0f 10 05 94 1c 00 	movsd  xmm0,QWORD PTR [rip+0x1c94]        # 3248 <_IO_stdin_used+0x248>
    15b3:	00 
    15b4:	4c 89 f6             	mov    rsi,r14
    15b7:	4c 89 e7             	mov    rdi,r12
    15ba:	e8 b1 07 00 00       	call   1d70 <pct_sorted>
    15bf:	4c 89 f6             	mov    rsi,r14
    15c2:	66 0f 28 e0          	movapd xmm4,xmm0
    15c6:	f2 0f 10 05 72 1c 00 	movsd  xmm0,QWORD PTR [rip+0x1c72]        # 3240 <_IO_stdin_used+0x240>
    15cd:	00 
    15ce:	e8 9d 07 00 00       	call   1d70 <pct_sorted>
    15d3:	f2 0f 5c e0          	subsd  xmm4,xmm0
    15d7:	f2 0f 10 05 71 1c 00 	movsd  xmm0,QWORD PTR [rip+0x1c71]        # 3250 <_IO_stdin_used+0x250>
    15de:	00 
    15df:	f2 0f 5e e3          	divsd  xmm4,xmm3
    15e3:	f2 0f 59 c4          	mulsd  xmm0,xmm4
    15e7:	44 89 f2             	mov    edx,r14d
    15ea:	48 8d 35 7e 1a 00 00 	lea    rsi,[rip+0x1a7e]        # 306f <_IO_stdin_used+0x6f>
    15f1:	bf 02 00 00 00       	mov    edi,0x2
    15f6:	b8 01 00 00 00       	mov    eax,0x1
    15fb:	e8 10 fb ff ff       	call   1110 <__printf_chk@plt>
    1600:	49 83 c6 02          	add    r14,0x2
    1604:	49 83 fe 11          	cmp    r14,0x11
    1608:	0f 84 a0 00 00 00    	je     16ae <main+0x56e>
    160e:	4c 89 f1             	mov    rcx,r14
    1611:	48 8b 74 24 28       	mov    rsi,QWORD PTR [rsp+0x28]
    1616:	4c 89 e7             	mov    rdi,r12
    1619:	ba 08 00 00 00       	mov    edx,0x8
    161e:	81 e1 ff ff ff 1f    	and    ecx,0x1fffffff
    1624:	f3 48 a5             	rep movs QWORD PTR [rdi],QWORD PTR [rsi]
    1627:	48 8d 0d 12 07 00 00 	lea    rcx,[rip+0x712]        # 1d40 <cmp_d>
    162e:	4c 89 f6             	mov    rsi,r14
    1631:	4c 89 e7             	mov    rdi,r12
    1634:	e8 97 fa ff ff       	call   10d0 <qsort@plt>
    1639:	49 8d 46 ff          	lea    rax,[r14-0x1]
    163d:	66 0f ef c0          	pxor   xmm0,xmm0
    1641:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    1646:	f2 0f 59 05 ca 1b 00 	mulsd  xmm0,QWORD PTR [rip+0x1bca]        # 3218 <_IO_stdin_used+0x218>
    164d:	00 
    164e:	66 0f 2f 05 b2 1b 00 	comisd xmm0,QWORD PTR [rip+0x1bb2]        # 3208 <_IO_stdin_used+0x208>
    1655:	00 
    1656:	0f 82 fa fe ff ff    	jb     1556 <main+0x416>
    165c:	66 0f 28 c8          	movapd xmm1,xmm0
    1660:	f2 0f 5c 0d a0 1b 00 	subsd  xmm1,QWORD PTR [rip+0x1ba0]        # 3208 <_IO_stdin_used+0x208>
    1667:	00 
    1668:	f2 48 0f 2c c1       	cvttsd2si rax,xmm1
    166d:	48 31 e8             	xor    rax,rbp
    1670:	48 8d 50 01          	lea    rdx,[rax+0x1]
    1674:	4c 39 f2             	cmp    rdx,r14
    1677:	48 0f 43 d0          	cmovae rdx,rax
    167b:	48 85 c0             	test   rax,rax
    167e:	0f 89 eb fe ff ff    	jns    156f <main+0x42f>
    1684:	48 89 c1             	mov    rcx,rax
    1687:	66 0f ef c9          	pxor   xmm1,xmm1
    168b:	48 89 c6             	mov    rsi,rax
    168e:	48 d1 e9             	shr    rcx,1
    1691:	83 e6 01             	and    esi,0x1
    1694:	48 09 f1             	or     rcx,rsi
    1697:	f2 48 0f 2a c9       	cvtsi2sd xmm1,rcx
    169c:	f2 0f 58 c9          	addsd  xmm1,xmm1
    16a0:	e9 d3 fe ff ff       	jmp    1578 <main+0x438>
    16a5:	66 0f ef c0          	pxor   xmm0,xmm0
    16a9:	e9 39 ff ff ff       	jmp    15e7 <main+0x4a7>
    16ae:	48 8d 35 65 19 00 00 	lea    rsi,[rip+0x1965]        # 301a <_IO_stdin_used+0x1a>
    16b5:	bf 02 00 00 00       	mov    edi,0x2
    16ba:	31 c0                	xor    eax,eax
    16bc:	4c 89 e5             	mov    rbp,r12
    16bf:	e8 4c fa ff ff       	call   1110 <__printf_chk@plt>
    16c4:	48 8d 84 24 b0 06 00 	lea    rax,[rsp+0x6b0]
    16cb:	00 
    16cc:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
    16d1:	49 89 c7             	mov    r15,rax
    16d4:	48 8d 84 24 d0 01 00 	lea    rax,[rsp+0x1d0]
    16db:	00 
    16dc:	48 89 44 24 38       	mov    QWORD PTR [rsp+0x38],rax
    16e1:	48 89 c1             	mov    rcx,rax
    16e4:	48 8d 84 24 50 02 00 	lea    rax,[rsp+0x250]
    16eb:	00 
    16ec:	48 89 44 24 30       	mov    QWORD PTR [rsp+0x30],rax
    16f1:	49 89 c6             	mov    r14,rax
    16f4:	48 8d 84 24 d0 02 00 	lea    rax,[rsp+0x2d0]
    16fb:	00 
    16fc:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
    1701:	49 89 c5             	mov    r13,rax
    1704:	90                   	nop
    1705:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    170c:	00 00 00 00 
    1710:	49 83 c7 10          	add    r15,0x10
    1714:	48 83 c5 10          	add    rbp,0x10
    1718:	49 83 c6 08          	add    r14,0x8
    171c:	49 83 c5 08          	add    r13,0x8
    1720:	48 8d 3d 59 03 00 00 	lea    rdi,[rip+0x359]        # 1a80 <popcnt_swar>
    1727:	48 89 4c 24 18       	mov    QWORD PTR [rsp+0x18],rcx
    172c:	e8 8f 11 00 00       	call   28c0 <run_buf_us>
    1731:	48 8d 3d 98 04 00 00 	lea    rdi,[rip+0x498]        # 1bd0 <popcnt_swar_u4>
    1738:	f2 41 0f 11 47 f0    	movsd  QWORD PTR [r15-0x10],xmm0
    173e:	f2 0f 11 44 24 10    	movsd  QWORD PTR [rsp+0x10],xmm0
    1744:	e8 77 11 00 00       	call   28c0 <run_buf_us>
    1749:	48 8d 3d 80 04 00 00 	lea    rdi,[rip+0x480]        # 1bd0 <popcnt_swar_u4>
    1750:	f2 0f 11 45 f0       	movsd  QWORD PTR [rbp-0x10],xmm0
    1755:	f2 0f 11 44 24 08    	movsd  QWORD PTR [rsp+0x8],xmm0
    175b:	e8 60 11 00 00       	call   28c0 <run_buf_us>
    1760:	48 8d 3d 19 03 00 00 	lea    rdi,[rip+0x319]        # 1a80 <popcnt_swar>
    1767:	f2 0f 11 45 f8       	movsd  QWORD PTR [rbp-0x8],xmm0
    176c:	f2 0f 11 04 24       	movsd  QWORD PTR [rsp],xmm0
    1771:	e8 4a 11 00 00       	call   28c0 <run_buf_us>
    1776:	f2 0f 10 4c 24 10    	movsd  xmm1,QWORD PTR [rsp+0x10]
    177c:	f2 0f 10 54 24 08    	movsd  xmm2,QWORD PTR [rsp+0x8]
    1782:	f2 0f 58 14 24       	addsd  xmm2,QWORD PTR [rsp]
    1787:	48 8b 4c 24 18       	mov    rcx,QWORD PTR [rsp+0x18]
    178c:	f2 41 0f 11 47 f8    	movsd  QWORD PTR [r15-0x8],xmm0
    1792:	f2 0f 59 15 7e 1a 00 	mulsd  xmm2,QWORD PTR [rip+0x1a7e]        # 3218 <_IO_stdin_used+0x218>
    1799:	00 
    179a:	f2 0f 58 c8          	addsd  xmm1,xmm0
    179e:	f2 0f 59 0d 72 1a 00 	mulsd  xmm1,QWORD PTR [rip+0x1a72]        # 3218 <_IO_stdin_used+0x218>
    17a5:	00 
    17a6:	48 83 c1 08          	add    rcx,0x8
    17aa:	f2 41 0f 11 56 f8    	movsd  QWORD PTR [r14-0x8],xmm2
    17b0:	f2 0f 11 49 f8       	movsd  QWORD PTR [rcx-0x8],xmm1
    17b5:	f2 0f 5e ca          	divsd  xmm1,xmm2
    17b9:	f2 41 0f 11 4d f8    	movsd  QWORD PTR [r13-0x8],xmm1
    17bf:	4d 39 fc             	cmp    r12,r15
    17c2:	0f 85 48 ff ff ff    	jne    1710 <main+0x5d0>
    17c8:	48 8b 74 24 20       	mov    rsi,QWORD PTR [rsp+0x20]
    17cd:	48 8d 0d 48 18 00 00 	lea    rcx,[rip+0x1848]        # 301c <_IO_stdin_used+0x1c>
    17d4:	ba 1e 00 00 00       	mov    edx,0x1e
    17d9:	48 8d 3d 9c 18 00 00 	lea    rdi,[rip+0x189c]        # 307c <_IO_stdin_used+0x7c>
    17e0:	bd 78 56 34 12       	mov    ebp,0x12345678
    17e5:	4c 8d ac 24 d0 03 00 	lea    r13,[rsp+0x3d0]
    17ec:	00 
    17ed:	4c 8d b4 24 50 04 00 	lea    r14,[rsp+0x450]
    17f4:	00 
    17f5:	e8 96 08 00 00       	call   2090 <summarize_series>
    17fa:	4c 89 e6             	mov    rsi,r12
    17fd:	48 8d 0d 18 18 00 00 	lea    rcx,[rip+0x1818]        # 301c <_IO_stdin_used+0x1c>
    1804:	ba 1e 00 00 00       	mov    edx,0x1e
    1809:	48 8d 3d 7d 18 00 00 	lea    rdi,[rip+0x187d]        # 308d <_IO_stdin_used+0x8d>
    1810:	4c 8d a4 24 50 03 00 	lea    r12,[rsp+0x350]
    1817:	00 
    1818:	e8 73 08 00 00       	call   2090 <summarize_series>
    181d:	48 8b 4c 24 28       	mov    rcx,QWORD PTR [rsp+0x28]
    1822:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
    1827:	48 8d 3d 70 18 00 00 	lea    rdi,[rip+0x1870]        # 309e <_IO_stdin_used+0x9e>
    182e:	48 8b 74 24 38       	mov    rsi,QWORD PTR [rsp+0x38]
    1833:	e8 e8 09 00 00       	call   2220 <summarize_pair.constprop.0>
    1838:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
    183f:	00 
    1840:	89 ee                	mov    esi,ebp
    1842:	48 8d 3d 97 04 00 00 	lea    rdi,[rip+0x497]        # 1ce0 <popcnt32_kern_one>
    1849:	e8 62 0f 00 00       	call   27b0 <run_batched_ns.constprop.0>
    184e:	89 ee                	mov    esi,ebp
    1850:	48 8d 3d a9 04 00 00 	lea    rdi,[rip+0x4a9]        # 1d00 <popcnt32_swar_one>
    1857:	f2 0f 11 04 24       	movsd  QWORD PTR [rsp],xmm0
    185c:	e8 4f 0f 00 00       	call   27b0 <run_batched_ns.constprop.0>
    1861:	89 ee                	mov    esi,ebp
    1863:	48 8d 3d 96 04 00 00 	lea    rdi,[rip+0x496]        # 1d00 <popcnt32_swar_one>
    186a:	f2 0f 11 44 24 08    	movsd  QWORD PTR [rsp+0x8],xmm0
    1870:	e8 3b 0f 00 00       	call   27b0 <run_batched_ns.constprop.0>
    1875:	89 ee                	mov    esi,ebp
    1877:	48 8d 3d 62 04 00 00 	lea    rdi,[rip+0x462]        # 1ce0 <popcnt32_kern_one>
    187e:	81 ed 4f 86 c8 61    	sub    ebp,0x61c8864f
    1884:	f2 0f 11 44 24 10    	movsd  QWORD PTR [rsp+0x10],xmm0
    188a:	e8 21 0f 00 00       	call   27b0 <run_batched_ns.constprop.0>
    188f:	f2 0f 10 4c 24 08    	movsd  xmm1,QWORD PTR [rsp+0x8]
    1895:	f2 0f 58 04 24       	addsd  xmm0,QWORD PTR [rsp]
    189a:	f2 0f 58 4c 24 10    	addsd  xmm1,QWORD PTR [rsp+0x10]
    18a0:	f2 0f 59 05 70 19 00 	mulsd  xmm0,QWORD PTR [rip+0x1970]        # 3218 <_IO_stdin_used+0x218>
    18a7:	00 
    18a8:	f2 0f 59 0d 68 19 00 	mulsd  xmm1,QWORD PTR [rip+0x1968]        # 3218 <_IO_stdin_used+0x218>
    18af:	00 
    18b0:	f2 41 0f 11 04 dc    	movsd  QWORD PTR [r12+rbx*8],xmm0
    18b6:	f2 0f 5e c1          	divsd  xmm0,xmm1
    18ba:	f2 41 0f 11 4c dd 00 	movsd  QWORD PTR [r13+rbx*8+0x0],xmm1
    18c1:	f2 41 0f 11 04 de    	movsd  QWORD PTR [r14+rbx*8],xmm0
    18c7:	48 83 c3 01          	add    rbx,0x1
    18cb:	48 83 fb 0f          	cmp    rbx,0xf
    18cf:	0f 85 6b ff ff ff    	jne    1840 <main+0x700>
    18d5:	48 8d 0d d4 17 00 00 	lea    rcx,[rip+0x17d4]        # 30b0 <_IO_stdin_used+0xb0>
    18dc:	ba 0f 00 00 00       	mov    edx,0xf
    18e1:	4c 89 e6             	mov    rsi,r12
    18e4:	48 8d 3d c8 17 00 00 	lea    rdi,[rip+0x17c8]        # 30b3 <_IO_stdin_used+0xb3>
    18eb:	e8 a0 07 00 00       	call   2090 <summarize_series>
    18f0:	48 8d 0d b9 17 00 00 	lea    rcx,[rip+0x17b9]        # 30b0 <_IO_stdin_used+0xb0>
    18f7:	4c 89 ee             	mov    rsi,r13
    18fa:	ba 0f 00 00 00       	mov    edx,0xf
    18ff:	48 8d 3d c2 17 00 00 	lea    rdi,[rip+0x17c2]        # 30c8 <_IO_stdin_used+0xc8>
    1906:	e8 85 07 00 00       	call   2090 <summarize_series>
    190b:	4c 89 f1             	mov    rcx,r14
    190e:	4c 89 ea             	mov    rdx,r13
    1911:	4c 89 e6             	mov    rsi,r12
    1914:	48 8d 3d c2 17 00 00 	lea    rdi,[rip+0x17c2]        # 30dd <_IO_stdin_used+0xdd>
    191b:	e8 00 09 00 00       	call   2220 <summarize_pair.constprop.0>
    1920:	31 c0                	xor    eax,eax
    1922:	e9 17 fa ff ff       	jmp    133e <main+0x1fe>
    1927:	e8 c4 f7 ff ff       	call   10f0 <__stack_chk_fail@plt>
    192c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000001930 <_start>:
    1930:	f3 0f 1e fa          	endbr64
    1934:	31 ed                	xor    ebp,ebp
    1936:	49 89 d1             	mov    r9,rdx
    1939:	5e                   	pop    rsi
    193a:	48 89 e2             	mov    rdx,rsp
    193d:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
    1941:	50                   	push   rax
    1942:	54                   	push   rsp
    1943:	45 31 c0             	xor    r8d,r8d
    1946:	31 c9                	xor    ecx,ecx
    1948:	48 8d 3d f1 f7 ff ff 	lea    rdi,[rip+0xfffffffffffff7f1]        # 1140 <main>
    194f:	ff 15 83 36 00 00    	call   QWORD PTR [rip+0x3683]        # 4fd8 <__libc_start_main@GLIBC_2.34>
    1955:	f4                   	hlt
    1956:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    195d:	00 00 00 

0000000000001960 <deregister_tm_clones>:
    1960:	48 8d 3d a9 36 00 00 	lea    rdi,[rip+0x36a9]        # 5010 <__TMC_END__>
    1967:	48 8d 05 a2 36 00 00 	lea    rax,[rip+0x36a2]        # 5010 <__TMC_END__>
    196e:	48 39 f8             	cmp    rax,rdi
    1971:	74 15                	je     1988 <deregister_tm_clones+0x28>
    1973:	48 8b 05 66 36 00 00 	mov    rax,QWORD PTR [rip+0x3666]        # 4fe0 <_ITM_deregisterTMCloneTable>
    197a:	48 85 c0             	test   rax,rax
    197d:	74 09                	je     1988 <deregister_tm_clones+0x28>
    197f:	ff e0                	jmp    rax
    1981:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    1988:	c3                   	ret
    1989:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001990 <register_tm_clones>:
    1990:	48 8d 3d 79 36 00 00 	lea    rdi,[rip+0x3679]        # 5010 <__TMC_END__>
    1997:	48 8d 35 72 36 00 00 	lea    rsi,[rip+0x3672]        # 5010 <__TMC_END__>
    199e:	48 29 fe             	sub    rsi,rdi
    19a1:	48 89 f0             	mov    rax,rsi
    19a4:	48 c1 ee 3f          	shr    rsi,0x3f
    19a8:	48 c1 f8 03          	sar    rax,0x3
    19ac:	48 01 c6             	add    rsi,rax
    19af:	48 d1 fe             	sar    rsi,1
    19b2:	74 14                	je     19c8 <register_tm_clones+0x38>
    19b4:	48 8b 05 35 36 00 00 	mov    rax,QWORD PTR [rip+0x3635]        # 4ff0 <_ITM_registerTMCloneTable>
    19bb:	48 85 c0             	test   rax,rax
    19be:	74 08                	je     19c8 <register_tm_clones+0x38>
    19c0:	ff e0                	jmp    rax
    19c2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    19c8:	c3                   	ret
    19c9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

00000000000019d0 <__do_global_dtors_aux>:
    19d0:	f3 0f 1e fa          	endbr64
    19d4:	80 3d 4d 36 00 00 00 	cmp    BYTE PTR [rip+0x364d],0x0        # 5028 <completed.0>
    19db:	75 2b                	jne    1a08 <__do_global_dtors_aux+0x38>
    19dd:	55                   	push   rbp
    19de:	48 83 3d 12 36 00 00 	cmp    QWORD PTR [rip+0x3612],0x0        # 4ff8 <__cxa_finalize@GLIBC_2.2.5>
    19e5:	00 
    19e6:	48 89 e5             	mov    rbp,rsp
    19e9:	74 0c                	je     19f7 <__do_global_dtors_aux+0x27>
    19eb:	48 8b 3d 16 36 00 00 	mov    rdi,QWORD PTR [rip+0x3616]        # 5008 <__dso_handle>
    19f2:	e8 b9 f6 ff ff       	call   10b0 <__cxa_finalize@plt>
    19f7:	e8 64 ff ff ff       	call   1960 <deregister_tm_clones>
    19fc:	c6 05 25 36 00 00 01 	mov    BYTE PTR [rip+0x3625],0x1        # 5028 <completed.0>
    1a03:	5d                   	pop    rbp
    1a04:	c3                   	ret
    1a05:	0f 1f 00             	nop    DWORD PTR [rax]
    1a08:	c3                   	ret
    1a09:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001a10 <frame_dummy>:
    1a10:	f3 0f 1e fa          	endbr64
    1a14:	e9 77 ff ff ff       	jmp    1990 <register_tm_clones>
    1a19:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1a20:	00 00 00 
    1a23:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1a2a:	00 00 00 
    1a2d:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1a34:	00 00 00 
    1a37:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
    1a3e:	00 00 

0000000000001a40 <popcnt_kernighan>:
    1a40:	f3 0f 1e fa          	endbr64
    1a44:	48 85 f6             	test   rsi,rsi
    1a47:	74 31                	je     1a7a <popcnt_kernighan+0x3a>
    1a49:	4c 8d 04 b7          	lea    r8,[rdi+rsi*4]
    1a4d:	31 f6                	xor    esi,esi
    1a4f:	90                   	nop
    1a50:	8b 07                	mov    eax,DWORD PTR [rdi]
    1a52:	85 c0                	test   eax,eax
    1a54:	74 17                	je     1a6d <popcnt_kernighan+0x2d>
    1a56:	31 c9                	xor    ecx,ecx
    1a58:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
    1a5f:	00 
    1a60:	8d 50 ff             	lea    edx,[rax-0x1]
    1a63:	83 c1 01             	add    ecx,0x1
    1a66:	21 d0                	and    eax,edx
    1a68:	75 f6                	jne    1a60 <popcnt_kernighan+0x20>
    1a6a:	48 01 ce             	add    rsi,rcx
    1a6d:	48 83 c7 04          	add    rdi,0x4
    1a71:	4c 39 c7             	cmp    rdi,r8
    1a74:	75 da                	jne    1a50 <popcnt_kernighan+0x10>
    1a76:	48 89 f0             	mov    rax,rsi
    1a79:	c3                   	ret
    1a7a:	31 f6                	xor    esi,esi
    1a7c:	48 89 f0             	mov    rax,rsi
    1a7f:	c3                   	ret

0000000000001a80 <popcnt_swar>:
    1a80:	f3 0f 1e fa          	endbr64
    1a84:	48 85 f6             	test   rsi,rsi
    1a87:	0f 84 33 01 00 00    	je     1bc0 <popcnt_swar+0x140>
    1a8d:	48 8d 46 ff          	lea    rax,[rsi-0x1]
    1a91:	48 83 f8 02          	cmp    rax,0x2
    1a95:	0f 86 2b 01 00 00    	jbe    1bc6 <popcnt_swar+0x146>
    1a9b:	b9 55 55 55 55       	mov    ecx,0x55555555
    1aa0:	48 89 f2             	mov    rdx,rsi
    1aa3:	66 0f ef d2          	pxor   xmm2,xmm2
    1aa7:	48 89 f8             	mov    rax,rdi
    1aaa:	66 0f 6e f1          	movd   xmm6,ecx
    1aae:	48 c1 ea 02          	shr    rdx,0x2
    1ab2:	b9 33 33 33 33       	mov    ecx,0x33333333
    1ab7:	66 0f ef e4          	pxor   xmm4,xmm4
    1abb:	66 0f 6e d9          	movd   xmm3,ecx
    1abf:	48 c1 e2 04          	shl    rdx,0x4
    1ac3:	b9 0f 0f 0f 0f       	mov    ecx,0xf0f0f0f
    1ac8:	66 0f 70 f6 00       	pshufd xmm6,xmm6,0x0
    1acd:	66 0f 6e e9          	movd   xmm5,ecx
    1ad1:	48 01 fa             	add    rdx,rdi
    1ad4:	66 0f 70 db 00       	pshufd xmm3,xmm3,0x0
    1ad9:	66 0f 70 ed 00       	pshufd xmm5,xmm5,0x0
    1ade:	66 90                	xchg   ax,ax
    1ae0:	f3 0f 6f 00          	movdqu xmm0,XMMWORD PTR [rax]
    1ae4:	48 83 c0 10          	add    rax,0x10
    1ae8:	66 0f 6f c8          	movdqa xmm1,xmm0
    1aec:	66 0f 72 d1 01       	psrld  xmm1,0x1
    1af1:	66 0f db ce          	pand   xmm1,xmm6
    1af5:	66 0f fa c1          	psubd  xmm0,xmm1
    1af9:	66 0f 6f c8          	movdqa xmm1,xmm0
    1afd:	66 0f db c3          	pand   xmm0,xmm3
    1b01:	66 0f 72 d1 02       	psrld  xmm1,0x2
    1b06:	66 0f db cb          	pand   xmm1,xmm3
    1b0a:	66 0f fe c1          	paddd  xmm0,xmm1
    1b0e:	66 0f 6f c8          	movdqa xmm1,xmm0
    1b12:	66 0f 72 d1 04       	psrld  xmm1,0x4
    1b17:	66 0f fe c8          	paddd  xmm1,xmm0
    1b1b:	66 0f db cd          	pand   xmm1,xmm5
    1b1f:	66 0f 6f c1          	movdqa xmm0,xmm1
    1b23:	66 0f 72 f0 08       	pslld  xmm0,0x8
    1b28:	66 0f fe c1          	paddd  xmm0,xmm1
    1b2c:	66 0f 6f c8          	movdqa xmm1,xmm0
    1b30:	66 0f 72 f1 10       	pslld  xmm1,0x10
    1b35:	66 0f fe c1          	paddd  xmm0,xmm1
    1b39:	66 0f 72 d0 18       	psrld  xmm0,0x18
    1b3e:	66 0f 6f c8          	movdqa xmm1,xmm0
    1b42:	66 0f 6a c4          	punpckhdq xmm0,xmm4
    1b46:	66 0f 62 cc          	punpckldq xmm1,xmm4
    1b4a:	66 0f d4 c1          	paddq  xmm0,xmm1
    1b4e:	66 0f d4 d0          	paddq  xmm2,xmm0
    1b52:	48 39 d0             	cmp    rax,rdx
    1b55:	75 89                	jne    1ae0 <popcnt_swar+0x60>
    1b57:	66 0f 6f c2          	movdqa xmm0,xmm2
    1b5b:	66 0f 73 d8 08       	psrldq xmm0,0x8
    1b60:	66 0f d4 d0          	paddq  xmm2,xmm0
    1b64:	66 48 0f 7e d2       	movq   rdx,xmm2
    1b69:	40 f6 c6 03          	test   sil,0x3
    1b6d:	74 4a                	je     1bb9 <popcnt_swar+0x139>
    1b6f:	49 89 f0             	mov    r8,rsi
    1b72:	49 83 e0 fc          	and    r8,0xfffffffffffffffc
    1b76:	42 8b 04 87          	mov    eax,DWORD PTR [rdi+r8*4]
    1b7a:	49 83 c0 01          	add    r8,0x1
    1b7e:	89 c1                	mov    ecx,eax
    1b80:	d1 e9                	shr    ecx,1
    1b82:	81 e1 55 55 55 55    	and    ecx,0x55555555
    1b88:	29 c8                	sub    eax,ecx
    1b8a:	89 c1                	mov    ecx,eax
    1b8c:	c1 e8 02             	shr    eax,0x2
    1b8f:	81 e1 33 33 33 33    	and    ecx,0x33333333
    1b95:	25 33 33 33 33       	and    eax,0x33333333
    1b9a:	01 c8                	add    eax,ecx
    1b9c:	89 c1                	mov    ecx,eax
    1b9e:	c1 e9 04             	shr    ecx,0x4
    1ba1:	01 c8                	add    eax,ecx
    1ba3:	25 0f 0f 0f 0f       	and    eax,0xf0f0f0f
    1ba8:	69 c0 01 01 01 01    	imul   eax,eax,0x1010101
    1bae:	c1 e8 18             	shr    eax,0x18
    1bb1:	48 01 c2             	add    rdx,rax
    1bb4:	49 39 f0             	cmp    r8,rsi
    1bb7:	72 bd                	jb     1b76 <popcnt_swar+0xf6>
    1bb9:	48 89 d0             	mov    rax,rdx
    1bbc:	c3                   	ret
    1bbd:	0f 1f 00             	nop    DWORD PTR [rax]
    1bc0:	31 d2                	xor    edx,edx
    1bc2:	48 89 d0             	mov    rax,rdx
    1bc5:	c3                   	ret
    1bc6:	45 31 c0             	xor    r8d,r8d
    1bc9:	31 d2                	xor    edx,edx
    1bcb:	eb a9                	jmp    1b76 <popcnt_swar+0xf6>
    1bcd:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000001bd0 <popcnt_swar_u4>:
    1bd0:	f3 0f 1e fa          	endbr64
    1bd4:	48 85 f6             	test   rsi,rsi
    1bd7:	0f 84 f3 00 00 00    	je     1cd0 <popcnt_swar_u4+0x100>
    1bdd:	48 83 ee 01          	sub    rsi,0x1
    1be1:	66 0f ef d2          	pxor   xmm2,xmm2
    1be5:	66 0f ef ed          	pxor   xmm5,xmm5
    1be9:	31 c0                	xor    eax,eax
    1beb:	48 c1 ee 02          	shr    rsi,0x2
    1bef:	66 0f 6f e2          	movdqa xmm4,xmm2
    1bf3:	48 8d 4e 01          	lea    rcx,[rsi+0x1]
    1bf7:	be 55 55 55 55       	mov    esi,0x55555555
    1bfc:	66 0f 6e fe          	movd   xmm7,esi
    1c00:	be 33 33 33 33       	mov    esi,0x33333333
    1c05:	66 0f 6e de          	movd   xmm3,esi
    1c09:	be 0f 0f 0f 0f       	mov    esi,0xf0f0f0f
    1c0e:	66 0f 70 ff 00       	pshufd xmm7,xmm7,0x0
    1c13:	66 0f 6e f6          	movd   xmm6,esi
    1c17:	66 0f 70 db 00       	pshufd xmm3,xmm3,0x0
    1c1c:	66 0f 70 f6 00       	pshufd xmm6,xmm6,0x0
    1c21:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    1c25:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1c2c:	00 00 00 00 
    1c30:	48 89 c2             	mov    rdx,rax
    1c33:	48 83 c0 01          	add    rax,0x1
    1c37:	48 c1 e2 04          	shl    rdx,0x4
    1c3b:	f3 0f 6f 04 17       	movdqu xmm0,XMMWORD PTR [rdi+rdx*1]
    1c40:	66 0f 6f c8          	movdqa xmm1,xmm0
    1c44:	66 0f 72 d1 01       	psrld  xmm1,0x1
    1c49:	66 0f db cf          	pand   xmm1,xmm7
    1c4d:	66 0f fa c1          	psubd  xmm0,xmm1
    1c51:	66 0f 6f c8          	movdqa xmm1,xmm0
    1c55:	66 0f db c3          	pand   xmm0,xmm3
    1c59:	66 0f 72 d1 02       	psrld  xmm1,0x2
    1c5e:	66 0f db cb          	pand   xmm1,xmm3
    1c62:	66 0f fe c1          	paddd  xmm0,xmm1
    1c66:	66 0f 6f c8          	movdqa xmm1,xmm0
    1c6a:	66 0f 72 d1 04       	psrld  xmm1,0x4
    1c6f:	66 0f fe c8          	paddd  xmm1,xmm0
    1c73:	66 0f db ce          	pand   xmm1,xmm6
    1c77:	66 0f 6f c1          	movdqa xmm0,xmm1
    1c7b:	66 0f 72 f0 08       	pslld  xmm0,0x8
    1c80:	66 0f fe c1          	paddd  xmm0,xmm1
    1c84:	66 0f 6f c8          	movdqa xmm1,xmm0
    1c88:	66 0f 72 f1 10       	pslld  xmm1,0x10
    1c8d:	66 0f fe c1          	paddd  xmm0,xmm1
    1c91:	66 0f 72 d0 18       	psrld  xmm0,0x18
    1c96:	66 0f 6f c8          	movdqa xmm1,xmm0
    1c9a:	66 0f 6a c5          	punpckhdq xmm0,xmm5
    1c9e:	66 0f 62 cd          	punpckldq xmm1,xmm5
    1ca2:	66 0f d4 d0          	paddq  xmm2,xmm0
    1ca6:	66 0f d4 e1          	paddq  xmm4,xmm1
    1caa:	48 39 c8             	cmp    rax,rcx
    1cad:	72 81                	jb     1c30 <popcnt_swar_u4+0x60>
    1caf:	66 0f d4 d4          	paddq  xmm2,xmm4
    1cb3:	66 0f 6f e2          	movdqa xmm4,xmm2
    1cb7:	66 0f 73 dc 08       	psrldq xmm4,0x8
    1cbc:	66 0f 6f c4          	movdqa xmm0,xmm4
    1cc0:	66 0f d4 c2          	paddq  xmm0,xmm2
    1cc4:	66 48 0f 7e c0       	movq   rax,xmm0
    1cc9:	c3                   	ret
    1cca:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1cd0:	31 c0                	xor    eax,eax
    1cd2:	c3                   	ret
    1cd3:	66 90                	xchg   ax,ax
    1cd5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1cdc:	00 00 00 00 

0000000000001ce0 <popcnt32_kern_one>:
    1ce0:	f3 0f 1e fa          	endbr64
    1ce4:	31 d2                	xor    edx,edx
    1ce6:	85 ff                	test   edi,edi
    1ce8:	74 10                	je     1cfa <popcnt32_kern_one+0x1a>
    1cea:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1cf0:	8d 47 ff             	lea    eax,[rdi-0x1]
    1cf3:	83 c2 01             	add    edx,0x1
    1cf6:	21 c7                	and    edi,eax
    1cf8:	75 f6                	jne    1cf0 <popcnt32_kern_one+0x10>
    1cfa:	89 d0                	mov    eax,edx
    1cfc:	c3                   	ret
    1cfd:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000001d00 <popcnt32_swar_one>:
    1d00:	f3 0f 1e fa          	endbr64
    1d04:	89 f8                	mov    eax,edi
    1d06:	d1 e8                	shr    eax,1
    1d08:	25 55 55 55 55       	and    eax,0x55555555
    1d0d:	29 c7                	sub    edi,eax
    1d0f:	89 fa                	mov    edx,edi
    1d11:	c1 ef 02             	shr    edi,0x2
    1d14:	81 e2 33 33 33 33    	and    edx,0x33333333
    1d1a:	81 e7 33 33 33 33    	and    edi,0x33333333
    1d20:	01 fa                	add    edx,edi
    1d22:	89 d0                	mov    eax,edx
    1d24:	c1 e8 04             	shr    eax,0x4
    1d27:	01 d0                	add    eax,edx
    1d29:	25 0f 0f 0f 0f       	and    eax,0xf0f0f0f
    1d2e:	69 c0 01 01 01 01    	imul   eax,eax,0x1010101
    1d34:	c1 e8 18             	shr    eax,0x18
    1d37:	c3                   	ret
    1d38:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
    1d3f:	00 

0000000000001d40 <cmp_d>:
    1d40:	f3 0f 1e fa          	endbr64
    1d44:	f2 0f 10 07          	movsd  xmm0,QWORD PTR [rdi]
    1d48:	f2 0f 10 0e          	movsd  xmm1,QWORD PTR [rsi]
    1d4c:	31 c0                	xor    eax,eax
    1d4e:	66 0f 2f c1          	comisd xmm0,xmm1
    1d52:	0f 97 c0             	seta   al
    1d55:	31 d2                	xor    edx,edx
    1d57:	66 0f 2f c8          	comisd xmm1,xmm0
    1d5b:	0f 97 c2             	seta   dl
    1d5e:	29 d0                	sub    eax,edx
    1d60:	c3                   	ret
    1d61:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    1d65:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1d6c:	00 00 00 00 

0000000000001d70 <pct_sorted>:
    1d70:	66 0f 28 c8          	movapd xmm1,xmm0
    1d74:	48 8d 46 ff          	lea    rax,[rsi-0x1]
    1d78:	66 0f ef c0          	pxor   xmm0,xmm0
    1d7c:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
    1d81:	f2 0f 59 c1          	mulsd  xmm0,xmm1
    1d85:	f2 0f 10 0d 7b 14 00 	movsd  xmm1,QWORD PTR [rip+0x147b]        # 3208 <_IO_stdin_used+0x208>
    1d8c:	00 
    1d8d:	66 0f 2f c1          	comisd xmm0,xmm1
    1d91:	73 3d                	jae    1dd0 <pct_sorted+0x60>
    1d93:	f2 48 0f 2c c0       	cvttsd2si rax,xmm0
    1d98:	48 8d 50 01          	lea    rdx,[rax+0x1]
    1d9c:	48 39 f2             	cmp    rdx,rsi
    1d9f:	48 0f 43 d0          	cmovae rdx,rax
    1da3:	48 85 c0             	test   rax,rax
    1da6:	78 4a                	js     1df2 <pct_sorted+0x82>
    1da8:	66 0f ef c9          	pxor   xmm1,xmm1
    1dac:	f2 48 0f 2a c8       	cvtsi2sd xmm1,rax
    1db1:	f2 0f 5c c1          	subsd  xmm0,xmm1
    1db5:	f2 0f 10 0d 53 14 00 	movsd  xmm1,QWORD PTR [rip+0x1453]        # 3210 <_IO_stdin_used+0x210>
    1dbc:	00 
    1dbd:	f2 0f 5c c8          	subsd  xmm1,xmm0
    1dc1:	f2 0f 59 04 d7       	mulsd  xmm0,QWORD PTR [rdi+rdx*8]
    1dc6:	f2 0f 59 0c c7       	mulsd  xmm1,QWORD PTR [rdi+rax*8]
    1dcb:	f2 0f 58 c1          	addsd  xmm0,xmm1
    1dcf:	c3                   	ret
    1dd0:	66 0f 28 d0          	movapd xmm2,xmm0
    1dd4:	f2 0f 5c d1          	subsd  xmm2,xmm1
    1dd8:	f2 48 0f 2c c2       	cvttsd2si rax,xmm2
    1ddd:	48 0f ba f8 3f       	btc    rax,0x3f
    1de2:	48 8d 50 01          	lea    rdx,[rax+0x1]
    1de6:	48 39 f2             	cmp    rdx,rsi
    1de9:	48 0f 43 d0          	cmovae rdx,rax
    1ded:	48 85 c0             	test   rax,rax
    1df0:	79 b6                	jns    1da8 <pct_sorted+0x38>
    1df2:	48 89 c1             	mov    rcx,rax
    1df5:	66 0f ef c9          	pxor   xmm1,xmm1
    1df9:	48 89 c6             	mov    rsi,rax
    1dfc:	48 d1 e9             	shr    rcx,1
    1dff:	83 e6 01             	and    esi,0x1
    1e02:	48 09 f1             	or     rcx,rsi
    1e05:	f2 48 0f 2a c9       	cvtsi2sd xmm1,rcx
    1e0a:	f2 0f 58 c9          	addsd  xmm1,xmm1
    1e0e:	eb a1                	jmp    1db1 <pct_sorted+0x41>

0000000000001e10 <cmp_w>:
    1e10:	f3 0f 1e fa          	endbr64
    1e14:	f2 0f 10 07          	movsd  xmm0,QWORD PTR [rdi]
    1e18:	f2 0f 10 0e          	movsd  xmm1,QWORD PTR [rsi]
    1e1c:	31 c0                	xor    eax,eax
    1e1e:	66 0f 2f c1          	comisd xmm0,xmm1
    1e22:	0f 97 c0             	seta   al
    1e25:	31 d2                	xor    edx,edx
    1e27:	66 0f 2f c8          	comisd xmm1,xmm0
    1e2b:	0f 97 c2             	seta   dl
    1e2e:	29 d0                	sub    eax,edx
    1e30:	c3                   	ret
    1e31:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    1e35:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1e3c:	00 00 00 00 

0000000000001e40 <boot_ci95>:
    1e40:	41 57                	push   r15
    1e42:	66 0f ef db          	pxor   xmm3,xmm3
    1e46:	41 56                	push   r14
    1e48:	49 be 1d dd 6c 4f 91 	movabs r14,0x2545f4914f6cdd1d
    1e4f:	f4 45 25 
    1e52:	41 55                	push   r13
    1e54:	49 89 fd             	mov    r13,rdi
    1e57:	41 54                	push   r12
    1e59:	4c 8d 25 e0 31 00 00 	lea    r12,[rip+0x31e0]        # 5040 <meds.0>
    1e60:	55                   	push   rbp
    1e61:	48 89 f5             	mov    rbp,rsi
    1e64:	53                   	push   rbx
    1e65:	48 89 d3             	mov    rbx,rdx
    1e68:	48 81 ec 38 02 00 00 	sub    rsp,0x238
    1e6f:	48 89 4c 24 10       	mov    QWORD PTR [rsp+0x10],rcx
    1e74:	4c 89 44 24 18       	mov    QWORD PTR [rsp+0x18],r8
    1e79:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
    1e80:	00 00 
    1e82:	48 89 84 24 28 02 00 	mov    QWORD PTR [rsp+0x228],rax
    1e89:	00 
    1e8a:	48 8d 46 ff          	lea    rax,[rsi-0x1]
    1e8e:	48 8d 74 24 20       	lea    rsi,[rsp+0x20]
    1e93:	48 89 34 24          	mov    QWORD PTR [rsp],rsi
    1e97:	4c 8d 3c ee          	lea    r15,[rsi+rbp*8]
    1e9b:	f2 48 0f 2a d8       	cvtsi2sd xmm3,rax
    1ea0:	f2 0f 11 5c 24 08    	movsd  QWORD PTR [rsp+0x8],xmm3
    1ea6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    1ead:	00 00 00 
    1eb0:	48 8b 0c 24          	mov    rcx,QWORD PTR [rsp]
    1eb4:	48 89 de             	mov    rsi,rbx
    1eb7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
    1ebe:	00 00 
    1ec0:	48 89 f3             	mov    rbx,rsi
    1ec3:	31 d2                	xor    edx,edx
    1ec5:	48 83 c1 08          	add    rcx,0x8
    1ec9:	48 c1 eb 0c          	shr    rbx,0xc
    1ecd:	48 31 f3             	xor    rbx,rsi
    1ed0:	48 89 d8             	mov    rax,rbx
    1ed3:	48 c1 e0 19          	shl    rax,0x19
    1ed7:	48 31 c3             	xor    rbx,rax
    1eda:	48 89 de             	mov    rsi,rbx
    1edd:	48 c1 ee 1b          	shr    rsi,0x1b
    1ee1:	48 31 de             	xor    rsi,rbx
    1ee4:	48 89 f0             	mov    rax,rsi
    1ee7:	49 0f af c6          	imul   rax,r14
    1eeb:	48 f7 f5             	div    rbp
    1eee:	f2 41 0f 10 44 d5 00 	movsd  xmm0,QWORD PTR [r13+rdx*8+0x0]
    1ef5:	f2 0f 11 41 f8       	movsd  QWORD PTR [rcx-0x8],xmm0
    1efa:	49 39 cf             	cmp    r15,rcx
    1efd:	75 c1                	jne    1ec0 <boot_ci95+0x80>
    1eff:	48 8b 3c 24          	mov    rdi,QWORD PTR [rsp]
    1f03:	48 89 f3             	mov    rbx,rsi
    1f06:	ba 08 00 00 00       	mov    edx,0x8
    1f0b:	48 89 ee             	mov    rsi,rbp
    1f0e:	48 8d 0d 2b fe ff ff 	lea    rcx,[rip+0xfffffffffffffe2b]        # 1d40 <cmp_d>
    1f15:	e8 b6 f1 ff ff       	call   10d0 <qsort@plt>
    1f1a:	f2 0f 10 05 f6 12 00 	movsd  xmm0,QWORD PTR [rip+0x12f6]        # 3218 <_IO_stdin_used+0x218>
    1f21:	00 
    1f22:	f2 0f 59 44 24 08    	mulsd  xmm0,QWORD PTR [rsp+0x8]
    1f28:	66 0f 2f 05 d8 12 00 	comisd xmm0,QWORD PTR [rip+0x12d8]        # 3208 <_IO_stdin_used+0x208>
    1f2f:	00 
    1f30:	0f 83 fa 00 00 00    	jae    2030 <boot_ci95+0x1f0>
    1f36:	f2 48 0f 2c c0       	cvttsd2si rax,xmm0
    1f3b:	48 8d 50 01          	lea    rdx,[rax+0x1]
    1f3f:	48 39 ea             	cmp    rdx,rbp
    1f42:	48 0f 43 d0          	cmovae rdx,rax
    1f46:	48 85 c0             	test   rax,rax
    1f49:	0f 88 13 01 00 00    	js     2062 <boot_ci95+0x222>
    1f4f:	66 0f ef c9          	pxor   xmm1,xmm1
    1f53:	f2 48 0f 2a c8       	cvtsi2sd xmm1,rax
    1f58:	f2 0f 5c c1          	subsd  xmm0,xmm1
    1f5c:	f2 0f 10 0d ac 12 00 	movsd  xmm1,QWORD PTR [rip+0x12ac]        # 3210 <_IO_stdin_used+0x210>
    1f63:	00 
    1f64:	49 83 c4 08          	add    r12,0x8
    1f68:	f2 0f 5c c8          	subsd  xmm1,xmm0
    1f6c:	f2 0f 59 44 d4 20    	mulsd  xmm0,QWORD PTR [rsp+rdx*8+0x20]
    1f72:	f2 0f 59 4c c4 20    	mulsd  xmm1,QWORD PTR [rsp+rax*8+0x20]
    1f78:	48 8d 05 c1 ad 00 00 	lea    rax,[rip+0xadc1]        # cd40 <g_sink>
    1f7f:	f2 0f 58 c1          	addsd  xmm0,xmm1
    1f83:	f2 41 0f 11 44 24 f8 	movsd  QWORD PTR [r12-0x8],xmm0
    1f8a:	4c 39 e0             	cmp    rax,r12
    1f8d:	0f 85 1d ff ff ff    	jne    1eb0 <boot_ci95+0x70>
    1f93:	48 8d 0d a6 fd ff ff 	lea    rcx,[rip+0xfffffffffffffda6]        # 1d40 <cmp_d>
    1f9a:	ba 08 00 00 00       	mov    edx,0x8
    1f9f:	be a0 0f 00 00       	mov    esi,0xfa0
    1fa4:	48 8d 3d 95 30 00 00 	lea    rdi,[rip+0x3095]        # 5040 <meds.0>
    1fab:	e8 20 f1 ff ff       	call   10d0 <qsort@plt>
    1fb0:	f2 0f 10 05 68 12 00 	movsd  xmm0,QWORD PTR [rip+0x1268]        # 3220 <_IO_stdin_used+0x220>
    1fb7:	00 
    1fb8:	48 8b 44 24 10       	mov    rax,QWORD PTR [rsp+0x10]
    1fbd:	f2 0f 59 05 93 33 00 	mulsd  xmm0,QWORD PTR [rip+0x3393]        # 5358 <meds.0+0x318>
    1fc4:	00 
    1fc5:	f2 0f 10 0d 5b 12 00 	movsd  xmm1,QWORD PTR [rip+0x125b]        # 3228 <_IO_stdin_used+0x228>
    1fcc:	00 
    1fcd:	f2 0f 59 0d 8b 33 00 	mulsd  xmm1,QWORD PTR [rip+0x338b]        # 5360 <meds.0+0x320>
    1fd4:	00 
    1fd5:	f2 0f 58 c1          	addsd  xmm0,xmm1
    1fd9:	f2 0f 10 0d 57 12 00 	movsd  xmm1,QWORD PTR [rip+0x1257]        # 3238 <_IO_stdin_used+0x238>
    1fe0:	00 
    1fe1:	f2 0f 11 00          	movsd  QWORD PTR [rax],xmm0
    1fe5:	f2 0f 10 05 43 12 00 	movsd  xmm0,QWORD PTR [rip+0x1243]        # 3230 <_IO_stdin_used+0x230>
    1fec:	00 
    1fed:	48 8b 44 24 18       	mov    rax,QWORD PTR [rsp+0x18]
    1ff2:	f2 0f 59 05 1e aa 00 	mulsd  xmm0,QWORD PTR [rip+0xaa1e]        # ca18 <meds.0+0x79d8>
    1ff9:	00 
    1ffa:	f2 0f 59 0d 1e aa 00 	mulsd  xmm1,QWORD PTR [rip+0xaa1e]        # ca20 <meds.0+0x79e0>
    2001:	00 
    2002:	f2 0f 58 c1          	addsd  xmm0,xmm1
    2006:	f2 0f 11 00          	movsd  QWORD PTR [rax],xmm0
    200a:	48 8b 84 24 28 02 00 	mov    rax,QWORD PTR [rsp+0x228]
    2011:	00 
    2012:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    2019:	00 00 
    201b:	75 66                	jne    2083 <boot_ci95+0x243>
    201d:	48 81 c4 38 02 00 00 	add    rsp,0x238
    2024:	5b                   	pop    rbx
    2025:	5d                   	pop    rbp
    2026:	41 5c                	pop    r12
    2028:	41 5d                	pop    r13
    202a:	41 5e                	pop    r14
    202c:	41 5f                	pop    r15
    202e:	c3                   	ret
    202f:	90                   	nop
    2030:	48 bf 00 00 00 00 00 	movabs rdi,0x8000000000000000
    2037:	00 00 80 
    203a:	66 0f 28 c8          	movapd xmm1,xmm0
    203e:	f2 0f 5c 0d c2 11 00 	subsd  xmm1,QWORD PTR [rip+0x11c2]        # 3208 <_IO_stdin_used+0x208>
    2045:	00 
    2046:	f2 48 0f 2c c1       	cvttsd2si rax,xmm1
    204b:	48 31 f8             	xor    rax,rdi
    204e:	48 8d 50 01          	lea    rdx,[rax+0x1]
    2052:	48 39 ea             	cmp    rdx,rbp
    2055:	48 0f 43 d0          	cmovae rdx,rax
    2059:	48 85 c0             	test   rax,rax
    205c:	0f 89 ed fe ff ff    	jns    1f4f <boot_ci95+0x10f>
    2062:	48 89 c1             	mov    rcx,rax
    2065:	66 0f ef c9          	pxor   xmm1,xmm1
    2069:	48 89 c7             	mov    rdi,rax
    206c:	48 d1 e9             	shr    rcx,1
    206f:	83 e7 01             	and    edi,0x1
    2072:	48 09 f9             	or     rcx,rdi
    2075:	f2 48 0f 2a c9       	cvtsi2sd xmm1,rcx
    207a:	f2 0f 58 c9          	addsd  xmm1,xmm1
    207e:	e9 d5 fe ff ff       	jmp    1f58 <boot_ci95+0x118>
    2083:	e8 68 f0 ff ff       	call   10f0 <__stack_chk_fail@plt>
    2088:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
    208f:	00 

0000000000002090 <summarize_series>:
    2090:	41 56                	push   r14
    2092:	41 55                	push   r13
    2094:	49 89 fd             	mov    r13,rdi
    2097:	41 54                	push   r12
    2099:	49 89 f4             	mov    r12,rsi
    209c:	55                   	push   rbp
    209d:	53                   	push   rbx
    209e:	48 89 d3             	mov    rbx,rdx
    20a1:	48 81 ec 30 02 00 00 	sub    rsp,0x230
    20a8:	64 4c 8b 34 25 28 00 	mov    r14,QWORD PTR fs:0x28
    20af:	00 00 
    20b1:	4c 89 b4 24 28 02 00 	mov    QWORD PTR [rsp+0x228],r14
    20b8:	00 
    20b9:	49 89 ce             	mov    r14,rcx
    20bc:	48 8d 6c 24 20       	lea    rbp,[rsp+0x20]
    20c1:	48 89 d1             	mov    rcx,rdx
    20c4:	ba 08 00 00 00       	mov    edx,0x8
    20c9:	81 e1 ff ff ff 1f    	and    ecx,0x1fffffff
    20cf:	48 89 ef             	mov    rdi,rbp
    20d2:	f3 48 a5             	rep movs QWORD PTR [rdi],QWORD PTR [rsi]
    20d5:	48 8d 0d 64 fc ff ff 	lea    rcx,[rip+0xfffffffffffffc64]        # 1d40 <cmp_d>
    20dc:	48 89 de             	mov    rsi,rbx
    20df:	48 89 ef             	mov    rdi,rbp
    20e2:	e8 e9 ef ff ff       	call   10d0 <qsort@plt>
    20e7:	f2 0f 10 05 29 11 00 	movsd  xmm0,QWORD PTR [rip+0x1129]        # 3218 <_IO_stdin_used+0x218>
    20ee:	00 
    20ef:	48 89 de             	mov    rsi,rbx
    20f2:	48 89 ef             	mov    rdi,rbp
    20f5:	e8 76 fc ff ff       	call   1d70 <pct_sorted>
    20fa:	48 ba 15 7c 4a 7f b9 	movabs rdx,0x9e3779b97f4a7c15
    2101:	79 37 9e 
    2104:	66 0f 28 e8          	movapd xmm5,xmm0
    2108:	f2 0f 11 04 24       	movsd  QWORD PTR [rsp],xmm0
    210d:	66 0f ef c0          	pxor   xmm0,xmm0
    2111:	48 31 da             	xor    rdx,rbx
    2114:	66 0f 2f e8          	comisd xmm5,xmm0
    2118:	0f 86 cc 00 00 00    	jbe    21ea <summarize_series+0x15a>
    211e:	f2 0f 10 05 1a 11 00 	movsd  xmm0,QWORD PTR [rip+0x111a]        # 3240 <_IO_stdin_used+0x240>
    2125:	00 
    2126:	48 89 de             	mov    rsi,rbx
    2129:	49 89 d1             	mov    r9,rdx
    212c:	4c 8d 44 24 18       	lea    r8,[rsp+0x18]
    2131:	e8 3a fc ff ff       	call   1d70 <pct_sorted>
    2136:	48 89 de             	mov    rsi,rbx
    2139:	66 0f 28 e0          	movapd xmm4,xmm0
    213d:	f2 0f 10 05 03 11 00 	movsd  xmm0,QWORD PTR [rip+0x1103]        # 3248 <_IO_stdin_used+0x248>
    2144:	00 
    2145:	e8 26 fc ff ff       	call   1d70 <pct_sorted>
    214a:	48 8d 4c 24 10       	lea    rcx,[rsp+0x10]
    214f:	4c 89 ca             	mov    rdx,r9
    2152:	48 89 de             	mov    rsi,rbx
    2155:	66 0f 28 d8          	movapd xmm3,xmm0
    2159:	4c 89 e7             	mov    rdi,r12
    215c:	f2 0f 5c dc          	subsd  xmm3,xmm4
    2160:	f2 0f 5e 1c 24       	divsd  xmm3,QWORD PTR [rsp]
    2165:	f2 0f 59 1d e3 10 00 	mulsd  xmm3,QWORD PTR [rip+0x10e3]        # 3250 <_IO_stdin_used+0x250>
    216c:	00 
    216d:	f2 0f 11 5c 24 08    	movsd  QWORD PTR [rsp+0x8],xmm3
    2173:	e8 c8 fc ff ff       	call   1e40 <boot_ci95>
    2178:	f2 0f 10 05 d8 10 00 	movsd  xmm0,QWORD PTR [rip+0x10d8]        # 3258 <_IO_stdin_used+0x258>
    217f:	00 
    2180:	f2 0f 10 5c 24 08    	movsd  xmm3,QWORD PTR [rsp+0x8]
    2186:	4c 8d 05 77 0e 00 00 	lea    r8,[rip+0xe77]        # 3004 <_IO_stdin_used+0x4>
    218d:	66 0f 2f c3          	comisd xmm0,xmm3
    2191:	73 07                	jae    219a <summarize_series+0x10a>
    2193:	4c 8d 05 6f 0e 00 00 	lea    r8,[rip+0xe6f]        # 3009 <_IO_stdin_used+0x9>
    219a:	f2 0f 10 04 24       	movsd  xmm0,QWORD PTR [rsp]
    219f:	4c 89 f1             	mov    rcx,r14
    21a2:	4c 89 ea             	mov    rdx,r13
    21a5:	bf 02 00 00 00       	mov    edi,0x2
    21aa:	f2 0f 10 54 24 18    	movsd  xmm2,QWORD PTR [rsp+0x18]
    21b0:	f2 0f 10 4c 24 10    	movsd  xmm1,QWORD PTR [rsp+0x10]
    21b6:	b8 04 00 00 00       	mov    eax,0x4
    21bb:	48 8d 35 2e 0f 00 00 	lea    rsi,[rip+0xf2e]        # 30f0 <_IO_stdin_used+0xf0>
    21c2:	e8 49 ef ff ff       	call   1110 <__printf_chk@plt>
    21c7:	48 8b 84 24 28 02 00 	mov    rax,QWORD PTR [rsp+0x228]
    21ce:	00 
    21cf:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    21d6:	00 00 
    21d8:	75 32                	jne    220c <summarize_series+0x17c>
    21da:	48 81 c4 30 02 00 00 	add    rsp,0x230
    21e1:	5b                   	pop    rbx
    21e2:	5d                   	pop    rbp
    21e3:	41 5c                	pop    r12
    21e5:	41 5d                	pop    r13
    21e7:	41 5e                	pop    r14
    21e9:	c3                   	ret
    21ea:	4c 8d 44 24 18       	lea    r8,[rsp+0x18]
    21ef:	48 8d 4c 24 10       	lea    rcx,[rsp+0x10]
    21f4:	48 89 de             	mov    rsi,rbx
    21f7:	4c 89 e7             	mov    rdi,r12
    21fa:	e8 41 fc ff ff       	call   1e40 <boot_ci95>
    21ff:	66 0f ef db          	pxor   xmm3,xmm3
    2203:	4c 8d 05 fa 0d 00 00 	lea    r8,[rip+0xdfa]        # 3004 <_IO_stdin_used+0x4>
    220a:	eb 8e                	jmp    219a <summarize_series+0x10a>
    220c:	e8 df ee ff ff       	call   10f0 <__stack_chk_fail@plt>
    2211:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    2215:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    221c:	00 00 00 00 

0000000000002220 <summarize_pair.constprop.0>:
    2220:	41 56                	push   r14
    2222:	41 55                	push   r13
    2224:	41 54                	push   r12
    2226:	49 89 d4             	mov    r12,rdx
    2229:	ba 08 00 00 00       	mov    edx,0x8
    222e:	55                   	push   rbp
    222f:	48 89 f5             	mov    rbp,rsi
    2232:	be 0f 00 00 00       	mov    esi,0xf
    2237:	53                   	push   rbx
    2238:	48 89 fb             	mov    rbx,rdi
    223b:	48 81 ec 30 05 00 00 	sub    rsp,0x530
    2242:	f3 0f 6f 01          	movdqu xmm0,XMMWORD PTR [rcx]
    2246:	48 8b 41 70          	mov    rax,QWORD PTR [rcx+0x70]
    224a:	64 4c 8b 2c 25 28 00 	mov    r13,QWORD PTR fs:0x28
    2251:	00 00 
    2253:	4c 89 ac 24 28 05 00 	mov    QWORD PTR [rsp+0x528],r13
    225a:	00 
    225b:	49 89 cd             	mov    r13,rcx
    225e:	48 8d bc 24 20 01 00 	lea    rdi,[rsp+0x120]
    2265:	00 
    2266:	0f 29 84 24 20 01 00 	movaps XMMWORD PTR [rsp+0x120],xmm0
    226d:	00 
    226e:	f3 0f 6f 41 10       	movdqu xmm0,XMMWORD PTR [rcx+0x10]
    2273:	48 89 84 24 90 01 00 	mov    QWORD PTR [rsp+0x190],rax
    227a:	00 
    227b:	0f 29 84 24 30 01 00 	movaps XMMWORD PTR [rsp+0x130],xmm0
    2282:	00 
    2283:	f3 0f 6f 41 20       	movdqu xmm0,XMMWORD PTR [rcx+0x20]
    2288:	0f 29 84 24 40 01 00 	movaps XMMWORD PTR [rsp+0x140],xmm0
    228f:	00 
    2290:	f3 0f 6f 41 30       	movdqu xmm0,XMMWORD PTR [rcx+0x30]
    2295:	0f 29 84 24 50 01 00 	movaps XMMWORD PTR [rsp+0x150],xmm0
    229c:	00 
    229d:	f3 0f 6f 41 40       	movdqu xmm0,XMMWORD PTR [rcx+0x40]
    22a2:	0f 29 84 24 60 01 00 	movaps XMMWORD PTR [rsp+0x160],xmm0
    22a9:	00 
    22aa:	f3 0f 6f 41 50       	movdqu xmm0,XMMWORD PTR [rcx+0x50]
    22af:	0f 29 84 24 70 01 00 	movaps XMMWORD PTR [rsp+0x170],xmm0
    22b6:	00 
    22b7:	f3 0f 6f 41 60       	movdqu xmm0,XMMWORD PTR [rcx+0x60]
    22bc:	48 8d 0d 7d fa ff ff 	lea    rcx,[rip+0xfffffffffffffa7d]        # 1d40 <cmp_d>
    22c3:	0f 29 84 24 80 01 00 	movaps XMMWORD PTR [rsp+0x180],xmm0
    22ca:	00 
    22cb:	e8 00 ee ff ff       	call   10d0 <qsort@plt>
    22d0:	f2 0f 10 05 40 0f 00 	movsd  xmm0,QWORD PTR [rip+0xf40]        # 3218 <_IO_stdin_used+0x218>
    22d7:	00 
    22d8:	be 0f 00 00 00       	mov    esi,0xf
    22dd:	48 8d bc 24 20 01 00 	lea    rdi,[rsp+0x120]
    22e4:	00 
    22e5:	e8 86 fa ff ff       	call   1d70 <pct_sorted>
    22ea:	66 0f 28 f8          	movapd xmm7,xmm0
    22ee:	f2 0f 11 44 24 08    	movsd  QWORD PTR [rsp+0x8],xmm0
    22f4:	66 0f ef c0          	pxor   xmm0,xmm0
    22f8:	66 0f 2f f8          	comisd xmm7,xmm0
    22fc:	0f 86 96 04 00 00    	jbe    2798 <summarize_pair.constprop.0+0x578>
    2302:	f2 0f 10 05 36 0f 00 	movsd  xmm0,QWORD PTR [rip+0xf36]        # 3240 <_IO_stdin_used+0x240>
    2309:	00 
    230a:	be 0f 00 00 00       	mov    esi,0xf
    230f:	e8 5c fa ff ff       	call   1d70 <pct_sorted>
    2314:	be 0f 00 00 00       	mov    esi,0xf
    2319:	66 0f 28 d8          	movapd xmm3,xmm0
    231d:	f2 0f 10 05 23 0f 00 	movsd  xmm0,QWORD PTR [rip+0xf23]        # 3248 <_IO_stdin_used+0x248>
    2324:	00 
    2325:	e8 46 fa ff ff       	call   1d70 <pct_sorted>
    232a:	f2 0f 5c c3          	subsd  xmm0,xmm3
    232e:	f2 0f 5e c7          	divsd  xmm0,xmm7
    2332:	f2 0f 59 05 16 0f 00 	mulsd  xmm0,QWORD PTR [rip+0xf16]        # 3250 <_IO_stdin_used+0x250>
    2339:	00 
    233a:	f2 0f 11 04 24       	movsd  QWORD PTR [rsp],xmm0
    233f:	4c 89 ef             	mov    rdi,r13
    2342:	48 8d 4c 24 10       	lea    rcx,[rsp+0x10]
    2347:	4c 8d 44 24 18       	lea    r8,[rsp+0x18]
    234c:	45 31 ed             	xor    r13d,r13d
    234f:	48 ba dc 08 a3 85 88 	movabs rdx,0x243f6a8885a308dc
    2356:	6a 3f 24 
    2359:	be 0f 00 00 00       	mov    esi,0xf
    235e:	45 31 f6             	xor    r14d,r14d
    2361:	e8 da fa ff ff       	call   1e40 <boot_ci95>
    2366:	f2 0f 10 0d f2 0e 00 	movsd  xmm1,QWORD PTR [rip+0xef2]        # 3260 <_IO_stdin_used+0x260>
    236d:	00 
    236e:	66 0f ef db          	pxor   xmm3,xmm3
    2372:	eb 4c                	jmp    23c0 <summarize_pair.constprop.0+0x1a0>
    2374:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
    2378:	f2 0f 5c c2          	subsd  xmm0,xmm2
    237c:	66 0f 28 d0          	movapd xmm2,xmm0
    2380:	66 0f 54 15 18 0f 00 	andpd  xmm2,XMMWORD PTR [rip+0xf18]        # 32a0 <_IO_stdin_used+0x2a0>
    2387:	00 
    2388:	66 0f 2f d1          	comisd xmm2,xmm1
    238c:	76 28                	jbe    23b6 <summarize_pair.constprop.0+0x196>
    238e:	4c 89 ea             	mov    rdx,r13
    2391:	31 c0                	xor    eax,eax
    2393:	48 c1 e2 04          	shl    rdx,0x4
    2397:	66 0f 2f c3          	comisd xmm0,xmm3
    239b:	f2 0f 11 94 14 20 03 	movsd  QWORD PTR [rsp+rdx*1+0x320],xmm2
    23a2:	00 00 
    23a4:	0f 97 c0             	seta   al
    23a7:	49 83 c5 01          	add    r13,0x1
    23ab:	8d 44 00 ff          	lea    eax,[rax+rax*1-0x1]
    23af:	89 84 14 28 03 00 00 	mov    DWORD PTR [rsp+rdx*1+0x328],eax
    23b6:	49 83 c6 01          	add    r14,0x1
    23ba:	49 83 fe 0f          	cmp    r14,0xf
    23be:	74 30                	je     23f0 <summarize_pair.constprop.0+0x1d0>
    23c0:	f2 42 0f 10 44 f5 00 	movsd  xmm0,QWORD PTR [rbp+r14*8+0x0]
    23c7:	f2 43 0f 10 14 f4    	movsd  xmm2,QWORD PTR [r12+r14*8]
    23cd:	66 0f 2f c3          	comisd xmm0,xmm3
    23d1:	76 a5                	jbe    2378 <summarize_pair.constprop.0+0x158>
    23d3:	66 0f 2f d3          	comisd xmm2,xmm3
    23d7:	76 9f                	jbe    2378 <summarize_pair.constprop.0+0x158>
    23d9:	f2 0f 5e c2          	divsd  xmm0,xmm2
    23dd:	e8 1e ed ff ff       	call   1100 <log@plt>
    23e2:	f2 0f 10 0d 76 0e 00 	movsd  xmm1,QWORD PTR [rip+0xe76]        # 3260 <_IO_stdin_used+0x260>
    23e9:	00 
    23ea:	66 0f ef db          	pxor   xmm3,xmm3
    23ee:	eb 8c                	jmp    237c <summarize_pair.constprop.0+0x15c>
    23f0:	4d 85 ed             	test   r13,r13
    23f3:	0f 85 7d 01 00 00    	jne    2576 <summarize_pair.constprop.0+0x356>
    23f9:	f2 0f 10 25 0f 0e 00 	movsd  xmm4,QWORD PTR [rip+0xe0f]        # 3210 <_IO_stdin_used+0x210>
    2400:	00 
    2401:	66 0f ef d2          	pxor   xmm2,xmm2
    2405:	48 8d 7d 70          	lea    rdi,[rbp+0x70]
    2409:	49 8d 4c 24 78       	lea    rcx,[r12+0x78]
    240e:	48 89 ea             	mov    rdx,rbp
    2411:	66 0f 6f da          	movdqa xmm3,xmm2
    2415:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    241c:	00 00 00 00 
    2420:	66 0f 10 2a          	movupd xmm5,XMMWORD PTR [rdx]
    2424:	4c 89 e6             	mov    rsi,r12
    2427:	4c 89 e0             	mov    rax,r12
    242a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    2431:	00 00 00 00 
    2435:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    243c:	00 00 00 00 
    2440:	f2 0f 10 08          	movsd  xmm1,QWORD PTR [rax]
    2444:	66 0f 28 f5          	movapd xmm6,xmm5
    2448:	48 83 c0 08          	add    rax,0x8
    244c:	66 0f 14 c9          	unpcklpd xmm1,xmm1
    2450:	66 0f 28 c1          	movapd xmm0,xmm1
    2454:	66 0f c2 f1 01       	cmpltpd xmm6,xmm1
    2459:	66 0f c2 c5 01       	cmpltpd xmm0,xmm5
    245e:	66 0f fb d0          	psubq  xmm2,xmm0
    2462:	66 0f df c6          	pandn  xmm0,xmm6
    2466:	66 0f fb d8          	psubq  xmm3,xmm0
    246a:	48 39 c1             	cmp    rcx,rax
    246d:	75 d1                	jne    2440 <summarize_pair.constprop.0+0x220>
    246f:	48 83 c2 10          	add    rdx,0x10
    2473:	48 39 fa             	cmp    rdx,rdi
    2476:	75 a8                	jne    2420 <summarize_pair.constprop.0+0x200>
    2478:	66 0f 6f c2          	movdqa xmm0,xmm2
    247c:	f2 0f 10 4d 70       	movsd  xmm1,QWORD PTR [rbp+0x70]
    2481:	66 0f 73 d8 08       	psrldq xmm0,0x8
    2486:	66 0f d4 d0          	paddq  xmm2,xmm0
    248a:	66 0f 6f c3          	movdqa xmm0,xmm3
    248e:	66 0f 73 d8 08       	psrldq xmm0,0x8
    2493:	66 48 0f 7e d0       	movq   rax,xmm2
    2498:	66 0f d4 d8          	paddq  xmm3,xmm0
    249c:	66 48 0f 7e da       	movq   rdx,xmm3
    24a1:	eb 2a                	jmp    24cd <summarize_pair.constprop.0+0x2ad>
    24a3:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    24aa:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    24b1:	00 00 00 00 
    24b5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    24bc:	00 00 00 00 
    24c0:	48 83 c6 08          	add    rsi,0x8
    24c4:	48 83 c0 01          	add    rax,0x1
    24c8:	48 39 ce             	cmp    rsi,rcx
    24cb:	74 20                	je     24ed <summarize_pair.constprop.0+0x2cd>
    24cd:	f2 0f 10 06          	movsd  xmm0,QWORD PTR [rsi]
    24d1:	66 0f 2f c8          	comisd xmm1,xmm0
    24d5:	77 e9                	ja     24c0 <summarize_pair.constprop.0+0x2a0>
    24d7:	31 ff                	xor    edi,edi
    24d9:	66 0f 2f c1          	comisd xmm0,xmm1
    24dd:	40 0f 97 c7          	seta   dil
    24e1:	48 83 c6 08          	add    rsi,0x8
    24e5:	48 01 fa             	add    rdx,rdi
    24e8:	48 39 ce             	cmp    rsi,rcx
    24eb:	75 e0                	jne    24cd <summarize_pair.constprop.0+0x2ad>
    24ed:	f2 0f 10 05 63 0d 00 	movsd  xmm0,QWORD PTR [rip+0xd63]        # 3258 <_IO_stdin_used+0x258>
    24f4:	00 
    24f5:	f2 0f 10 1c 24       	movsd  xmm3,QWORD PTR [rsp]
    24fa:	48 29 d0             	sub    rax,rdx
    24fd:	66 0f ef ed          	pxor   xmm5,xmm5
    2501:	f2 48 0f 2a e8       	cvtsi2sd xmm5,rax
    2506:	48 8d 0d f7 0a 00 00 	lea    rcx,[rip+0xaf7]        # 3004 <_IO_stdin_used+0x4>
    250d:	48 89 da             	mov    rdx,rbx
    2510:	48 8d 05 f2 0a 00 00 	lea    rax,[rip+0xaf2]        # 3009 <_IO_stdin_used+0x9>
    2517:	66 0f 2f c3          	comisd xmm0,xmm3
    251b:	f2 0f 10 54 24 18    	movsd  xmm2,QWORD PTR [rsp+0x18]
    2521:	f2 0f 10 4c 24 10    	movsd  xmm1,QWORD PTR [rsp+0x10]
    2527:	48 8d 35 0a 0c 00 00 	lea    rsi,[rip+0xc0a]        # 3138 <_IO_stdin_used+0x138>
    252e:	f2 0f 10 44 24 08    	movsd  xmm0,QWORD PTR [rsp+0x8]
    2534:	bf 02 00 00 00       	mov    edi,0x2
    2539:	f2 0f 5e 2d 2f 0d 00 	divsd  xmm5,QWORD PTR [rip+0xd2f]        # 3270 <_IO_stdin_used+0x270>
    2540:	00 
    2541:	48 0f 42 c8          	cmovb  rcx,rax
    2545:	b8 06 00 00 00       	mov    eax,0x6
    254a:	e8 c1 eb ff ff       	call   1110 <__printf_chk@plt>
    254f:	48 8b 84 24 28 05 00 	mov    rax,QWORD PTR [rsp+0x528]
    2556:	00 
    2557:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    255e:	00 00 
    2560:	0f 85 3f 02 00 00    	jne    27a5 <summarize_pair.constprop.0+0x585>
    2566:	48 81 c4 30 05 00 00 	add    rsp,0x530
    256d:	5b                   	pop    rbx
    256e:	5d                   	pop    rbp
    256f:	41 5c                	pop    r12
    2571:	41 5d                	pop    r13
    2573:	41 5e                	pop    r14
    2575:	c3                   	ret
    2576:	ba 10 00 00 00       	mov    edx,0x10
    257b:	4c 89 ee             	mov    rsi,r13
    257e:	48 8d bc 24 20 03 00 	lea    rdi,[rsp+0x320]
    2585:	00 
    2586:	48 8d 0d 83 f8 ff ff 	lea    rcx,[rip+0xfffffffffffff883]        # 1e10 <cmp_w>
    258d:	e8 3e eb ff ff       	call   10d0 <qsort@plt>
    2592:	31 f6                	xor    esi,esi
    2594:	f2 0f 10 0d c4 0c 00 	movsd  xmm1,QWORD PTR [rip+0xcc4]        # 3260 <_IO_stdin_used+0x260>
    259b:	00 
    259c:	48 8d 7c 24 20       	lea    rdi,[rsp+0x20]
    25a1:	48 8d 56 01          	lea    rdx,[rsi+0x1]
    25a5:	4c 8d 8c 24 30 03 00 	lea    r9,[rsp+0x330]
    25ac:	00 
    25ad:	4c 39 ea             	cmp    rdx,r13
    25b0:	0f 83 d0 00 00 00    	jae    2686 <summarize_pair.constprop.0+0x466>
    25b6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    25bd:	00 00 00 
    25c0:	48 89 f1             	mov    rcx,rsi
    25c3:	48 89 d0             	mov    rax,rdx
    25c6:	48 c1 e1 04          	shl    rcx,0x4
    25ca:	f2 0f 10 94 0c 20 03 	movsd  xmm2,QWORD PTR [rsp+rcx*1+0x320]
    25d1:	00 00 
    25d3:	4c 01 c9             	add    rcx,r9
    25d6:	eb 35                	jmp    260d <summarize_pair.constprop.0+0x3ed>
    25d8:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    25df:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    25e6:	00 00 00 00 
    25ea:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    25f1:	00 00 00 00 
    25f5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    25fc:	00 00 00 00 
    2600:	48 83 c0 01          	add    rax,0x1
    2604:	48 83 c1 10          	add    rcx,0x10
    2608:	4c 39 e8             	cmp    rax,r13
    260b:	73 1b                	jae    2628 <summarize_pair.constprop.0+0x408>
    260d:	f2 0f 10 01          	movsd  xmm0,QWORD PTR [rcx]
    2611:	f2 0f 5c c2          	subsd  xmm0,xmm2
    2615:	66 0f 54 05 83 0c 00 	andpd  xmm0,XMMWORD PTR [rip+0xc83]        # 32a0 <_IO_stdin_used+0x2a0>
    261c:	00 
    261d:	66 0f 2f c8          	comisd xmm1,xmm0
    2621:	73 dd                	jae    2600 <summarize_pair.constprop.0+0x3e0>
    2623:	48 39 c6             	cmp    rsi,rax
    2626:	73 49                	jae    2671 <summarize_pair.constprop.0+0x451>
    2628:	48 89 d1             	mov    rcx,rdx
    262b:	48 01 c1             	add    rcx,rax
    262e:	78 60                	js     2690 <summarize_pair.constprop.0+0x470>
    2630:	66 0f ef c0          	pxor   xmm0,xmm0
    2634:	f2 48 0f 2a c1       	cvtsi2sd xmm0,rcx
    2639:	f2 0f 59 05 d7 0b 00 	mulsd  xmm0,QWORD PTR [rip+0xbd7]        # 3218 <_IO_stdin_used+0x218>
    2640:	00 
    2641:	eb 21                	jmp    2664 <summarize_pair.constprop.0+0x444>
    2643:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    264a:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    2651:	00 00 00 00 
    2655:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    265c:	00 00 00 00 
    2660:	48 83 c2 01          	add    rdx,0x1
    2664:	f2 0f 11 04 f7       	movsd  QWORD PTR [rdi+rsi*8],xmm0
    2669:	48 89 d6             	mov    rsi,rdx
    266c:	48 39 c2             	cmp    rdx,rax
    266f:	72 ef                	jb     2660 <summarize_pair.constprop.0+0x440>
    2671:	4c 39 e8             	cmp    rax,r13
    2674:	73 35                	jae    26ab <summarize_pair.constprop.0+0x48b>
    2676:	48 89 c6             	mov    rsi,rax
    2679:	48 8d 56 01          	lea    rdx,[rsi+0x1]
    267d:	4c 39 ea             	cmp    rdx,r13
    2680:	0f 82 3a ff ff ff    	jb     25c0 <summarize_pair.constprop.0+0x3a0>
    2686:	48 89 d0             	mov    rax,rdx
    2689:	eb 9d                	jmp    2628 <summarize_pair.constprop.0+0x408>
    268b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
    2690:	49 89 ca             	mov    r10,rcx
    2693:	83 e1 01             	and    ecx,0x1
    2696:	66 0f ef c0          	pxor   xmm0,xmm0
    269a:	49 d1 ea             	shr    r10,1
    269d:	49 09 ca             	or     r10,rcx
    26a0:	f2 49 0f 2a c2       	cvtsi2sd xmm0,r10
    26a5:	f2 0f 58 c0          	addsd  xmm0,xmm0
    26a9:	eb 8e                	jmp    2639 <summarize_pair.constprop.0+0x419>
    26ab:	4c 89 ea             	mov    rdx,r13
    26ae:	4c 8d 84 24 20 03 00 	lea    r8,[rsp+0x320]
    26b5:	00 
    26b6:	66 0f ef db          	pxor   xmm3,xmm3
    26ba:	48 89 f8             	mov    rax,rdi
    26bd:	48 c1 e2 04          	shl    rdx,0x4
    26c1:	66 0f 28 cb          	movapd xmm1,xmm3
    26c5:	4c 01 c2             	add    rdx,r8
    26c8:	eb 27                	jmp    26f1 <summarize_pair.constprop.0+0x4d1>
    26ca:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    26d1:	00 00 00 00 
    26d5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    26dc:	00 00 00 00 
    26e0:	49 83 c0 10          	add    r8,0x10
    26e4:	f2 0f 58 c8          	addsd  xmm1,xmm0
    26e8:	48 83 c0 08          	add    rax,0x8
    26ec:	49 39 d0             	cmp    r8,rdx
    26ef:	74 1d                	je     270e <summarize_pair.constprop.0+0x4ee>
    26f1:	41 8b 48 08          	mov    ecx,DWORD PTR [r8+0x8]
    26f5:	f2 0f 10 00          	movsd  xmm0,QWORD PTR [rax]
    26f9:	85 c9                	test   ecx,ecx
    26fb:	7f e3                	jg     26e0 <summarize_pair.constprop.0+0x4c0>
    26fd:	49 83 c0 10          	add    r8,0x10
    2701:	f2 0f 58 d8          	addsd  xmm3,xmm0
    2705:	48 83 c0 08          	add    rax,0x8
    2709:	49 39 d0             	cmp    r8,rdx
    270c:	75 e3                	jne    26f1 <summarize_pair.constprop.0+0x4d1>
    270e:	66 0f 28 d1          	movapd xmm2,xmm1
    2712:	44 89 e9             	mov    ecx,r13d
    2715:	41 b8 01 00 00 00    	mov    r8d,0x1
    271b:	31 f6                	xor    esi,esi
    271d:	f2 0f 5d d3          	minsd  xmm2,xmm3
    2721:	f2 0f 10 1d 3f 0b 00 	movsd  xmm3,QWORD PTR [rip+0xb3f]        # 3268 <_IO_stdin_used+0x268>
    2728:	00 
    2729:	41 d3 e0             	shl    r8d,cl
    272c:	31 c9                	xor    ecx,ecx
    272e:	66 90                	xchg   ax,ax
    2730:	48 89 fa             	mov    rdx,rdi
    2733:	66 0f ef c0          	pxor   xmm0,xmm0
    2737:	31 c0                	xor    eax,eax
    2739:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    2740:	0f a3 c1             	bt     ecx,eax
    2743:	73 04                	jae    2749 <summarize_pair.constprop.0+0x529>
    2745:	f2 0f 58 02          	addsd  xmm0,QWORD PTR [rdx]
    2749:	48 83 c0 01          	add    rax,0x1
    274d:	48 83 c2 08          	add    rdx,0x8
    2751:	4c 39 e8             	cmp    rax,r13
    2754:	75 ea                	jne    2740 <summarize_pair.constprop.0+0x520>
    2756:	66 0f 28 ca          	movapd xmm1,xmm2
    275a:	f2 0f 58 cb          	addsd  xmm1,xmm3
    275e:	66 0f 2f c8          	comisd xmm1,xmm0
    2762:	83 de ff             	sbb    esi,0xffffffff
    2765:	83 c1 01             	add    ecx,0x1
    2768:	41 39 c8             	cmp    r8d,ecx
    276b:	75 c3                	jne    2730 <summarize_pair.constprop.0+0x510>
    276d:	66 0f ef c0          	pxor   xmm0,xmm0
    2771:	66 0f ef c9          	pxor   xmm1,xmm1
    2775:	f2 0f 10 25 93 0a 00 	movsd  xmm4,QWORD PTR [rip+0xa93]        # 3210 <_IO_stdin_used+0x210>
    277c:	00 
    277d:	f2 48 0f 2a c6       	cvtsi2sd xmm0,rsi
    2782:	f2 0f 58 c0          	addsd  xmm0,xmm0
    2786:	f2 49 0f 2a c8       	cvtsi2sd xmm1,r8
    278b:	f2 0f 5e c1          	divsd  xmm0,xmm1
    278f:	f2 0f 5d e0          	minsd  xmm4,xmm0
    2793:	e9 69 fc ff ff       	jmp    2401 <summarize_pair.constprop.0+0x1e1>
    2798:	48 c7 04 24 00 00 00 	mov    QWORD PTR [rsp],0x0
    279f:	00 
    27a0:	e9 9a fb ff ff       	jmp    233f <summarize_pair.constprop.0+0x11f>
    27a5:	e8 46 e9 ff ff       	call   10f0 <__stack_chk_fail@plt>
    27aa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]

00000000000027b0 <run_batched_ns.constprop.0>:
    27b0:	41 56                	push   r14
    27b2:	41 55                	push   r13
    27b4:	49 89 fd             	mov    r13,rdi
    27b7:	bf 01 00 00 00       	mov    edi,0x1
    27bc:	41 54                	push   r12
    27be:	45 31 e4             	xor    r12d,r12d
    27c1:	55                   	push   rbp
    27c2:	bd a0 86 01 00       	mov    ebp,0x186a0
    27c7:	53                   	push   rbx
    27c8:	48 83 ec 30          	sub    rsp,0x30
    27cc:	64 48 8b 1c 25 28 00 	mov    rbx,QWORD PTR fs:0x28
    27d3:	00 00 
    27d5:	48 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],rbx
    27da:	89 f3                	mov    ebx,esi
    27dc:	48 8d 74 24 10       	lea    rsi,[rsp+0x10]
    27e1:	e8 fa e8 ff ff       	call   10e0 <clock_gettime@plt>
    27e6:	66 0f ef c9          	pxor   xmm1,xmm1
    27ea:	66 0f ef c0          	pxor   xmm0,xmm0
    27ee:	f2 48 0f 2a 4c 24 10 	cvtsi2sd xmm1,QWORD PTR [rsp+0x10]
    27f5:	f2 48 0f 2a 44 24 18 	cvtsi2sd xmm0,QWORD PTR [rsp+0x18]
    27fc:	f2 0f 59 0d 74 0a 00 	mulsd  xmm1,QWORD PTR [rip+0xa74]        # 3278 <_IO_stdin_used+0x278>
    2803:	00 
    2804:	f2 0f 59 05 74 0a 00 	mulsd  xmm0,QWORD PTR [rip+0xa74]        # 3280 <_IO_stdin_used+0x280>
    280b:	00 
    280c:	f2 0f 58 c8          	addsd  xmm1,xmm0
    2810:	f2 0f 11 4c 24 08    	movsd  QWORD PTR [rsp+0x8],xmm1
    2816:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    281d:	00 00 00 
    2820:	69 db 0d 66 19 00    	imul   ebx,ebx,0x19660d
    2826:	81 c3 5f f3 6e 3c    	add    ebx,0x3c6ef35f
    282c:	89 df                	mov    edi,ebx
    282e:	41 ff d5             	call   r13
    2831:	89 c0                	mov    eax,eax
    2833:	49 01 c4             	add    r12,rax
    2836:	48 83 ed 01          	sub    rbp,0x1
    283a:	75 e4                	jne    2820 <run_batched_ns.constprop.0+0x70>
    283c:	48 8d 74 24 10       	lea    rsi,[rsp+0x10]
    2841:	bf 01 00 00 00       	mov    edi,0x1
    2846:	e8 95 e8 ff ff       	call   10e0 <clock_gettime@plt>
    284b:	48 8b 05 ee a4 00 00 	mov    rax,QWORD PTR [rip+0xa4ee]        # cd40 <g_sink>
    2852:	66 0f ef c0          	pxor   xmm0,xmm0
    2856:	66 0f ef c9          	pxor   xmm1,xmm1
    285a:	f2 48 0f 2a 44 24 10 	cvtsi2sd xmm0,QWORD PTR [rsp+0x10]
    2861:	f2 48 0f 2a 4c 24 18 	cvtsi2sd xmm1,QWORD PTR [rsp+0x18]
    2868:	f2 0f 59 05 08 0a 00 	mulsd  xmm0,QWORD PTR [rip+0xa08]        # 3278 <_IO_stdin_used+0x278>
    286f:	00 
    2870:	f2 0f 59 0d 08 0a 00 	mulsd  xmm1,QWORD PTR [rip+0xa08]        # 3280 <_IO_stdin_used+0x280>
    2877:	00 
    2878:	49 31 c4             	xor    r12,rax
    287b:	4c 89 25 be a4 00 00 	mov    QWORD PTR [rip+0xa4be],r12        # cd40 <g_sink>
    2882:	f2 0f 58 c1          	addsd  xmm0,xmm1
    2886:	f2 0f 5c 44 24 08    	subsd  xmm0,QWORD PTR [rsp+0x8]
    288c:	f2 0f 59 05 f4 09 00 	mulsd  xmm0,QWORD PTR [rip+0x9f4]        # 3288 <_IO_stdin_used+0x288>
    2893:	00 
    2894:	f2 0f 5e 05 f4 09 00 	divsd  xmm0,QWORD PTR [rip+0x9f4]        # 3290 <_IO_stdin_used+0x290>
    289b:	00 
    289c:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
    28a1:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    28a8:	00 00 
    28aa:	75 0d                	jne    28b9 <run_batched_ns.constprop.0+0x109>
    28ac:	48 83 c4 30          	add    rsp,0x30
    28b0:	5b                   	pop    rbx
    28b1:	5d                   	pop    rbp
    28b2:	41 5c                	pop    r12
    28b4:	41 5d                	pop    r13
    28b6:	41 5e                	pop    r14
    28b8:	c3                   	ret
    28b9:	e8 32 e8 ff ff       	call   10f0 <__stack_chk_fail@plt>
    28be:	66 90                	xchg   ax,ax

00000000000028c0 <run_buf_us>:
    28c0:	55                   	push   rbp
    28c1:	53                   	push   rbx
    28c2:	48 83 ec 38          	sub    rsp,0x38
    28c6:	64 48 8b 2c 25 28 00 	mov    rbp,QWORD PTR fs:0x28
    28cd:	00 00 
    28cf:	48 89 6c 24 28       	mov    QWORD PTR [rsp+0x28],rbp
    28d4:	48 89 fd             	mov    rbp,rdi
    28d7:	48 8d 74 24 10       	lea    rsi,[rsp+0x10]
    28dc:	bf 01 00 00 00       	mov    edi,0x1
    28e1:	e8 fa e7 ff ff       	call   10e0 <clock_gettime@plt>
    28e6:	66 0f ef c9          	pxor   xmm1,xmm1
    28ea:	66 0f ef c0          	pxor   xmm0,xmm0
    28ee:	f2 48 0f 2a 4c 24 10 	cvtsi2sd xmm1,QWORD PTR [rsp+0x10]
    28f5:	f2 48 0f 2a 44 24 18 	cvtsi2sd xmm0,QWORD PTR [rsp+0x18]
    28fc:	f2 0f 59 0d 74 09 00 	mulsd  xmm1,QWORD PTR [rip+0x974]        # 3278 <_IO_stdin_used+0x278>
    2903:	00 
    2904:	be 00 00 04 00       	mov    esi,0x40000
    2909:	48 8d 3d 50 a4 00 00 	lea    rdi,[rip+0xa450]        # cd60 <g_data>
    2910:	f2 0f 59 05 68 09 00 	mulsd  xmm0,QWORD PTR [rip+0x968]        # 3280 <_IO_stdin_used+0x280>
    2917:	00 
    2918:	f2 0f 58 c8          	addsd  xmm1,xmm0
    291c:	f2 0f 11 4c 24 08    	movsd  QWORD PTR [rsp+0x8],xmm1
    2922:	ff d5                	call   rbp
    2924:	48 8d 74 24 10       	lea    rsi,[rsp+0x10]
    2929:	bf 01 00 00 00       	mov    edi,0x1
    292e:	48 89 c5             	mov    rbp,rax
    2931:	e8 aa e7 ff ff       	call   10e0 <clock_gettime@plt>
    2936:	48 8b 05 03 a4 00 00 	mov    rax,QWORD PTR [rip+0xa403]        # cd40 <g_sink>
    293d:	66 0f ef c0          	pxor   xmm0,xmm0
    2941:	66 0f ef c9          	pxor   xmm1,xmm1
    2945:	f2 48 0f 2a 44 24 10 	cvtsi2sd xmm0,QWORD PTR [rsp+0x10]
    294c:	f2 48 0f 2a 4c 24 18 	cvtsi2sd xmm1,QWORD PTR [rsp+0x18]
    2953:	f2 0f 59 05 1d 09 00 	mulsd  xmm0,QWORD PTR [rip+0x91d]        # 3278 <_IO_stdin_used+0x278>
    295a:	00 
    295b:	f2 0f 59 0d 1d 09 00 	mulsd  xmm1,QWORD PTR [rip+0x91d]        # 3280 <_IO_stdin_used+0x280>
    2962:	00 
    2963:	48 31 e8             	xor    rax,rbp
    2966:	48 89 05 d3 a3 00 00 	mov    QWORD PTR [rip+0xa3d3],rax        # cd40 <g_sink>
    296d:	f2 0f 58 c1          	addsd  xmm0,xmm1
    2971:	f2 0f 5c 44 24 08    	subsd  xmm0,QWORD PTR [rsp+0x8]
    2977:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
    297c:	64 48 2b 04 25 28 00 	sub    rax,QWORD PTR fs:0x28
    2983:	00 00 
    2985:	75 07                	jne    298e <run_buf_us+0xce>
    2987:	48 83 c4 38          	add    rsp,0x38
    298b:	5b                   	pop    rbx
    298c:	5d                   	pop    rbp
    298d:	c3                   	ret
    298e:	e8 5d e7 ff ff       	call   10f0 <__stack_chk_fail@plt>

Desmontagem da seção .fini:

0000000000002994 <_fini>:
    2994:	f3 0f 1e fa          	endbr64
    2998:	48 83 ec 08          	sub    rsp,0x8
    299c:	48 83 c4 08          	add    rsp,0x8
    29a0:	c3                   	ret
