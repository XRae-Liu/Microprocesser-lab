                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ISO C Compiler
                                      3 ; Version 4.5.0 #15242 (MINGW64)
                                      4 ;--------------------------------------------------------
                                      5 	.module Lab3_main
                                      6 	
                                      7 	.optsdcc -mmcs51 --model-small
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _main
                                     12 	.globl _timer2_isr
                                     13 	.globl _LED_Display
                                     14 	.globl _TF2
                                     15 	.globl _EXF2
                                     16 	.globl _RCLK
                                     17 	.globl _TCLK
                                     18 	.globl _EXEN2
                                     19 	.globl _TR2
                                     20 	.globl _C_T2
                                     21 	.globl _CP_RL2
                                     22 	.globl _T2CON_7
                                     23 	.globl _T2CON_6
                                     24 	.globl _T2CON_5
                                     25 	.globl _T2CON_4
                                     26 	.globl _T2CON_3
                                     27 	.globl _T2CON_2
                                     28 	.globl _T2CON_1
                                     29 	.globl _T2CON_0
                                     30 	.globl _PT2
                                     31 	.globl _ET2
                                     32 	.globl _CY
                                     33 	.globl _AC
                                     34 	.globl _F0
                                     35 	.globl _RS1
                                     36 	.globl _RS0
                                     37 	.globl _OV
                                     38 	.globl _F1
                                     39 	.globl _P
                                     40 	.globl _PS
                                     41 	.globl _PT1
                                     42 	.globl _PX1
                                     43 	.globl _PT0
                                     44 	.globl _PX0
                                     45 	.globl _RD
                                     46 	.globl _WR
                                     47 	.globl _T1
                                     48 	.globl _T0
                                     49 	.globl _INT1
                                     50 	.globl _INT0
                                     51 	.globl _TXD
                                     52 	.globl _RXD
                                     53 	.globl _P3_7
                                     54 	.globl _P3_6
                                     55 	.globl _P3_5
                                     56 	.globl _P3_4
                                     57 	.globl _P3_3
                                     58 	.globl _P3_2
                                     59 	.globl _P3_1
                                     60 	.globl _P3_0
                                     61 	.globl _EA
                                     62 	.globl _ES
                                     63 	.globl _ET1
                                     64 	.globl _EX1
                                     65 	.globl _ET0
                                     66 	.globl _EX0
                                     67 	.globl _P2_7
                                     68 	.globl _P2_6
                                     69 	.globl _P2_5
                                     70 	.globl _P2_4
                                     71 	.globl _P2_3
                                     72 	.globl _P2_2
                                     73 	.globl _P2_1
                                     74 	.globl _P2_0
                                     75 	.globl _SM0
                                     76 	.globl _SM1
                                     77 	.globl _SM2
                                     78 	.globl _REN
                                     79 	.globl _TB8
                                     80 	.globl _RB8
                                     81 	.globl _TI
                                     82 	.globl _RI
                                     83 	.globl _P1_7
                                     84 	.globl _P1_6
                                     85 	.globl _P1_5
                                     86 	.globl _P1_4
                                     87 	.globl _P1_3
                                     88 	.globl _P1_2
                                     89 	.globl _P1_1
                                     90 	.globl _P1_0
                                     91 	.globl _TF1
                                     92 	.globl _TR1
                                     93 	.globl _TF0
                                     94 	.globl _TR0
                                     95 	.globl _IE1
                                     96 	.globl _IT1
                                     97 	.globl _IE0
                                     98 	.globl _IT0
                                     99 	.globl _P0_7
                                    100 	.globl _P0_6
                                    101 	.globl _P0_5
                                    102 	.globl _P0_4
                                    103 	.globl _P0_3
                                    104 	.globl _P0_2
                                    105 	.globl _P0_1
                                    106 	.globl _P0_0
                                    107 	.globl _TH2
                                    108 	.globl _TL2
                                    109 	.globl _RCAP2H
                                    110 	.globl _RCAP2L
                                    111 	.globl _T2CON
                                    112 	.globl _B
                                    113 	.globl _ACC
                                    114 	.globl _PSW
                                    115 	.globl _IP
                                    116 	.globl _P3
                                    117 	.globl _IE
                                    118 	.globl _P2
                                    119 	.globl _SBUF
                                    120 	.globl _SCON
                                    121 	.globl _P1
                                    122 	.globl _TH1
                                    123 	.globl _TH0
                                    124 	.globl _TL1
                                    125 	.globl _TL0
                                    126 	.globl _TMOD
                                    127 	.globl _TCON
                                    128 	.globl _PCON
                                    129 	.globl _DPH
                                    130 	.globl _DPL
                                    131 	.globl _SP
                                    132 	.globl _P0
                                    133 	.globl _display
                                    134 	.globl _j
                                    135 ;--------------------------------------------------------
                                    136 ; special function registers
                                    137 ;--------------------------------------------------------
                                    138 	.area RSEG    (ABS,DATA)
      000000                        139 	.org 0x0000
                           000080   140 _P0	=	0x0080
                           000081   141 _SP	=	0x0081
                           000082   142 _DPL	=	0x0082
                           000083   143 _DPH	=	0x0083
                           000087   144 _PCON	=	0x0087
                           000088   145 _TCON	=	0x0088
                           000089   146 _TMOD	=	0x0089
                           00008A   147 _TL0	=	0x008a
                           00008B   148 _TL1	=	0x008b
                           00008C   149 _TH0	=	0x008c
                           00008D   150 _TH1	=	0x008d
                           000090   151 _P1	=	0x0090
                           000098   152 _SCON	=	0x0098
                           000099   153 _SBUF	=	0x0099
                           0000A0   154 _P2	=	0x00a0
                           0000A8   155 _IE	=	0x00a8
                           0000B0   156 _P3	=	0x00b0
                           0000B8   157 _IP	=	0x00b8
                           0000D0   158 _PSW	=	0x00d0
                           0000E0   159 _ACC	=	0x00e0
                           0000F0   160 _B	=	0x00f0
                           0000C8   161 _T2CON	=	0x00c8
                           0000CA   162 _RCAP2L	=	0x00ca
                           0000CB   163 _RCAP2H	=	0x00cb
                           0000CC   164 _TL2	=	0x00cc
                           0000CD   165 _TH2	=	0x00cd
                                    166 ;--------------------------------------------------------
                                    167 ; special function bits
                                    168 ;--------------------------------------------------------
                                    169 	.area RSEG    (ABS,DATA)
      000000                        170 	.org 0x0000
                           000080   171 _P0_0	=	0x0080
                           000081   172 _P0_1	=	0x0081
                           000082   173 _P0_2	=	0x0082
                           000083   174 _P0_3	=	0x0083
                           000084   175 _P0_4	=	0x0084
                           000085   176 _P0_5	=	0x0085
                           000086   177 _P0_6	=	0x0086
                           000087   178 _P0_7	=	0x0087
                           000088   179 _IT0	=	0x0088
                           000089   180 _IE0	=	0x0089
                           00008A   181 _IT1	=	0x008a
                           00008B   182 _IE1	=	0x008b
                           00008C   183 _TR0	=	0x008c
                           00008D   184 _TF0	=	0x008d
                           00008E   185 _TR1	=	0x008e
                           00008F   186 _TF1	=	0x008f
                           000090   187 _P1_0	=	0x0090
                           000091   188 _P1_1	=	0x0091
                           000092   189 _P1_2	=	0x0092
                           000093   190 _P1_3	=	0x0093
                           000094   191 _P1_4	=	0x0094
                           000095   192 _P1_5	=	0x0095
                           000096   193 _P1_6	=	0x0096
                           000097   194 _P1_7	=	0x0097
                           000098   195 _RI	=	0x0098
                           000099   196 _TI	=	0x0099
                           00009A   197 _RB8	=	0x009a
                           00009B   198 _TB8	=	0x009b
                           00009C   199 _REN	=	0x009c
                           00009D   200 _SM2	=	0x009d
                           00009E   201 _SM1	=	0x009e
                           00009F   202 _SM0	=	0x009f
                           0000A0   203 _P2_0	=	0x00a0
                           0000A1   204 _P2_1	=	0x00a1
                           0000A2   205 _P2_2	=	0x00a2
                           0000A3   206 _P2_3	=	0x00a3
                           0000A4   207 _P2_4	=	0x00a4
                           0000A5   208 _P2_5	=	0x00a5
                           0000A6   209 _P2_6	=	0x00a6
                           0000A7   210 _P2_7	=	0x00a7
                           0000A8   211 _EX0	=	0x00a8
                           0000A9   212 _ET0	=	0x00a9
                           0000AA   213 _EX1	=	0x00aa
                           0000AB   214 _ET1	=	0x00ab
                           0000AC   215 _ES	=	0x00ac
                           0000AF   216 _EA	=	0x00af
                           0000B0   217 _P3_0	=	0x00b0
                           0000B1   218 _P3_1	=	0x00b1
                           0000B2   219 _P3_2	=	0x00b2
                           0000B3   220 _P3_3	=	0x00b3
                           0000B4   221 _P3_4	=	0x00b4
                           0000B5   222 _P3_5	=	0x00b5
                           0000B6   223 _P3_6	=	0x00b6
                           0000B7   224 _P3_7	=	0x00b7
                           0000B0   225 _RXD	=	0x00b0
                           0000B1   226 _TXD	=	0x00b1
                           0000B2   227 _INT0	=	0x00b2
                           0000B3   228 _INT1	=	0x00b3
                           0000B4   229 _T0	=	0x00b4
                           0000B5   230 _T1	=	0x00b5
                           0000B6   231 _WR	=	0x00b6
                           0000B7   232 _RD	=	0x00b7
                           0000B8   233 _PX0	=	0x00b8
                           0000B9   234 _PT0	=	0x00b9
                           0000BA   235 _PX1	=	0x00ba
                           0000BB   236 _PT1	=	0x00bb
                           0000BC   237 _PS	=	0x00bc
                           0000D0   238 _P	=	0x00d0
                           0000D1   239 _F1	=	0x00d1
                           0000D2   240 _OV	=	0x00d2
                           0000D3   241 _RS0	=	0x00d3
                           0000D4   242 _RS1	=	0x00d4
                           0000D5   243 _F0	=	0x00d5
                           0000D6   244 _AC	=	0x00d6
                           0000D7   245 _CY	=	0x00d7
                           0000AD   246 _ET2	=	0x00ad
                           0000BD   247 _PT2	=	0x00bd
                           0000C8   248 _T2CON_0	=	0x00c8
                           0000C9   249 _T2CON_1	=	0x00c9
                           0000CA   250 _T2CON_2	=	0x00ca
                           0000CB   251 _T2CON_3	=	0x00cb
                           0000CC   252 _T2CON_4	=	0x00cc
                           0000CD   253 _T2CON_5	=	0x00cd
                           0000CE   254 _T2CON_6	=	0x00ce
                           0000CF   255 _T2CON_7	=	0x00cf
                           0000C8   256 _CP_RL2	=	0x00c8
                           0000C9   257 _C_T2	=	0x00c9
                           0000CA   258 _TR2	=	0x00ca
                           0000CB   259 _EXEN2	=	0x00cb
                           0000CC   260 _TCLK	=	0x00cc
                           0000CD   261 _RCLK	=	0x00cd
                           0000CE   262 _EXF2	=	0x00ce
                           0000CF   263 _TF2	=	0x00cf
                                    264 ;--------------------------------------------------------
                                    265 ; overlayable register banks
                                    266 ;--------------------------------------------------------
                                    267 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                        268 	.ds 8
                                    269 	.area REG_BANK_1	(REL,OVR,DATA)
      000008                        270 	.ds 8
                                    271 ;--------------------------------------------------------
                                    272 ; overlayable bit register bank
                                    273 ;--------------------------------------------------------
                                    274 	.area BIT_BANK	(REL,OVR,DATA)
      000020                        275 bits:
      000020                        276 	.ds 1
                           008000   277 	b0 = bits[0]
                           008100   278 	b1 = bits[1]
                           008200   279 	b2 = bits[2]
                           008300   280 	b3 = bits[3]
                           008400   281 	b4 = bits[4]
                           008500   282 	b5 = bits[5]
                           008600   283 	b6 = bits[6]
                           008700   284 	b7 = bits[7]
                                    285 ;--------------------------------------------------------
                                    286 ; internal ram data
                                    287 ;--------------------------------------------------------
                                    288 	.area DSEG    (DATA)
      000010                        289 _j::
      000010                        290 	.ds 1
      000011                        291 _display::
      000011                        292 	.ds 8
                                    293 ;--------------------------------------------------------
                                    294 ; overlayable items in internal ram
                                    295 ;--------------------------------------------------------
                                    296 ;--------------------------------------------------------
                                    297 ; Stack segment in internal ram
                                    298 ;--------------------------------------------------------
                                    299 	.area SSEG
      000032                        300 __start__stack:
      000032                        301 	.ds	1
                                    302 
                                    303 ;--------------------------------------------------------
                                    304 ; indirectly addressable internal ram data
                                    305 ;--------------------------------------------------------
                                    306 	.area ISEG    (DATA)
                                    307 ;--------------------------------------------------------
                                    308 ; absolute internal ram data
                                    309 ;--------------------------------------------------------
                                    310 	.area IABS    (ABS,DATA)
                                    311 	.area IABS    (ABS,DATA)
                                    312 ;--------------------------------------------------------
                                    313 ; bit data
                                    314 ;--------------------------------------------------------
                                    315 	.area BSEG    (BIT)
                                    316 ;--------------------------------------------------------
                                    317 ; paged external ram data
                                    318 ;--------------------------------------------------------
                                    319 	.area PSEG    (PAG,XDATA)
                                    320 ;--------------------------------------------------------
                                    321 ; uninitialized external ram data
                                    322 ;--------------------------------------------------------
                                    323 	.area XSEG    (XDATA)
                                    324 ;--------------------------------------------------------
                                    325 ; absolute external ram data
                                    326 ;--------------------------------------------------------
                                    327 	.area XABS    (ABS,XDATA)
                                    328 ;--------------------------------------------------------
                                    329 ; initialized external ram data
                                    330 ;--------------------------------------------------------
                                    331 	.area XISEG   (XDATA)
                                    332 	.area HOME    (CODE)
                                    333 	.area GSINIT0 (CODE)
                                    334 	.area GSINIT1 (CODE)
                                    335 	.area GSINIT2 (CODE)
                                    336 	.area GSINIT3 (CODE)
                                    337 	.area GSINIT4 (CODE)
                                    338 	.area GSINIT5 (CODE)
                                    339 	.area GSINIT  (CODE)
                                    340 	.area GSFINAL (CODE)
                                    341 	.area CSEG    (CODE)
                                    342 ;--------------------------------------------------------
                                    343 ; interrupt vector
                                    344 ;--------------------------------------------------------
                                    345 	.area HOME    (CODE)
      000000                        346 __interrupt_vect:
      000000 02 00 9E         [24]  347 	ljmp	__sdcc_gsinit_startup
      000003 32               [24]  348 	reti
      000004                        349 	.ds	7
      00000B 32               [24]  350 	reti
      00000C                        351 	.ds	7
      000013 32               [24]  352 	reti
      000014                        353 	.ds	7
      00001B 32               [24]  354 	reti
      00001C                        355 	.ds	7
      000023 32               [24]  356 	reti
      000024                        357 	.ds	7
      00002B 02 01 15         [24]  358 	ljmp	_timer2_isr
                                    359 ; restartable atomic support routines
      00002E                        360 	.ds	2
      000030                        361 sdcc_atomic_exchange_rollback_start::
      000030 00               [12]  362 	nop
      000031 00               [12]  363 	nop
      000032                        364 sdcc_atomic_exchange_pdata_impl:
      000032 E2               [24]  365 	movx	a, @r0
      000033 FB               [12]  366 	mov	r3, a
      000034 EA               [12]  367 	mov	a, r2
      000035 F2               [24]  368 	movx	@r0, a
      000036 80 2C            [24]  369 	sjmp	sdcc_atomic_exchange_exit
      000038 00               [12]  370 	nop
      000039 00               [12]  371 	nop
      00003A                        372 sdcc_atomic_exchange_xdata_impl:
      00003A E0               [24]  373 	movx	a, @dptr
      00003B FB               [12]  374 	mov	r3, a
      00003C EA               [12]  375 	mov	a, r2
      00003D F0               [24]  376 	movx	@dptr, a
      00003E 80 24            [24]  377 	sjmp	sdcc_atomic_exchange_exit
      000040                        378 sdcc_atomic_compare_exchange_idata_impl:
      000040 E6               [12]  379 	mov	a, @r0
      000041 B5 02 02         [24]  380 	cjne	a, ar2, .+#5
      000044 EB               [12]  381 	mov	a, r3
      000045 F6               [12]  382 	mov	@r0, a
      000046 22               [24]  383 	ret
      000047 00               [12]  384 	nop
      000048                        385 sdcc_atomic_compare_exchange_pdata_impl:
      000048 E2               [24]  386 	movx	a, @r0
      000049 B5 02 02         [24]  387 	cjne	a, ar2, .+#5
      00004C EB               [12]  388 	mov	a, r3
      00004D F2               [24]  389 	movx	@r0, a
      00004E 22               [24]  390 	ret
      00004F 00               [12]  391 	nop
      000050                        392 sdcc_atomic_compare_exchange_xdata_impl:
      000050 E0               [24]  393 	movx	a, @dptr
      000051 B5 02 02         [24]  394 	cjne	a, ar2, .+#5
      000054 EB               [12]  395 	mov	a, r3
      000055 F0               [24]  396 	movx	@dptr, a
      000056 22               [24]  397 	ret
      000057                        398 sdcc_atomic_exchange_rollback_end::
                                    399 
      000057                        400 sdcc_atomic_exchange_gptr_impl::
      000057 30 F6 E0         [24]  401 	jnb	b.6, sdcc_atomic_exchange_xdata_impl
      00005A A8 82            [24]  402 	mov	r0, dpl
      00005C 20 F5 D3         [24]  403 	jb	b.5, sdcc_atomic_exchange_pdata_impl
      00005F                        404 sdcc_atomic_exchange_idata_impl:
      00005F EA               [12]  405 	mov	a, r2
      000060 C6               [12]  406 	xch	a, @r0
      000061 F5 82            [12]  407 	mov	dpl, a
      000063 22               [24]  408 	ret
      000064                        409 sdcc_atomic_exchange_exit:
      000064 8B 82            [24]  410 	mov	dpl, r3
      000066 22               [24]  411 	ret
      000067                        412 sdcc_atomic_compare_exchange_gptr_impl::
      000067 30 F6 E6         [24]  413 	jnb	b.6, sdcc_atomic_compare_exchange_xdata_impl
      00006A A8 82            [24]  414 	mov	r0, dpl
      00006C 20 F5 D9         [24]  415 	jb	b.5, sdcc_atomic_compare_exchange_pdata_impl
      00006F 80 CF            [24]  416 	sjmp	sdcc_atomic_compare_exchange_idata_impl
                                    417 ;--------------------------------------------------------
                                    418 ; global & static initialisations
                                    419 ;--------------------------------------------------------
                                    420 	.area HOME    (CODE)
                                    421 	.area GSINIT  (CODE)
                                    422 	.area GSFINAL (CODE)
                                    423 	.area GSINIT  (CODE)
                                    424 	.globl __sdcc_gsinit_startup
                                    425 	.globl __sdcc_program_startup
                                    426 	.globl __start__stack
                                    427 	.globl __mcs51_genXINIT
                                    428 	.globl __mcs51_genXRAMCLEAR
                                    429 	.globl __mcs51_genRAMCLEAR
                                    430 ;	Lab3-main.c:11: unsigned char j = 0;
      0000F7 75 10 00         [24]  431 	mov	_j,#0x00
                                    432 ;	Lab3-main.c:12: unsigned char display[8] = { 0, 1, 2, 3, 4, 5, 6, 7 };    // 固定顯示這些數字
      0000FA 75 11 00         [24]  433 	mov	_display,#0x00
      0000FD 75 12 01         [24]  434 	mov	(_display + 0x0001),#0x01
      000100 75 13 02         [24]  435 	mov	(_display + 0x0002),#0x02
      000103 75 14 03         [24]  436 	mov	(_display + 0x0003),#0x03
      000106 75 15 04         [24]  437 	mov	(_display + 0x0004),#0x04
      000109 75 16 05         [24]  438 	mov	(_display + 0x0005),#0x05
      00010C 75 17 06         [24]  439 	mov	(_display + 0x0006),#0x06
      00010F 75 18 07         [24]  440 	mov	(_display + 0x0007),#0x07
                                    441 	.area GSFINAL (CODE)
      000112 02 00 71         [24]  442 	ljmp	__sdcc_program_startup
                                    443 ;--------------------------------------------------------
                                    444 ; Home
                                    445 ;--------------------------------------------------------
                                    446 	.area HOME    (CODE)
                                    447 	.area HOME    (CODE)
      000071                        448 __sdcc_program_startup:
      000071 02 01 77         [24]  449 	ljmp	_main
                                    450 ;	return from main will return to caller
                                    451 ;--------------------------------------------------------
                                    452 ; code
                                    453 ;--------------------------------------------------------
                                    454 	.area CSEG    (CODE)
                                    455 ;------------------------------------------------------------
                                    456 ;Allocation info for local variables in function 'timer2_isr'
                                    457 ;------------------------------------------------------------
                                    458 ;	Lab3-main.c:14: void timer2_isr(void) __interrupt(5) __using(1)
                                    459 ;	-----------------------------------------
                                    460 ;	 function timer2_isr
                                    461 ;	-----------------------------------------
      000115                        462 _timer2_isr:
                           00000F   463 	ar7 = 0x0f
                           00000E   464 	ar6 = 0x0e
                           00000D   465 	ar5 = 0x0d
                           00000C   466 	ar4 = 0x0c
                           00000B   467 	ar3 = 0x0b
                           00000A   468 	ar2 = 0x0a
                           000009   469 	ar1 = 0x09
                           000008   470 	ar0 = 0x08
      000115 C0 20            [24]  471 	push	bits
      000117 C0 E0            [24]  472 	push	acc
      000119 C0 F0            [24]  473 	push	b
      00011B C0 82            [24]  474 	push	dpl
      00011D C0 83            [24]  475 	push	dph
      00011F C0 07            [24]  476 	push	(0+7)
      000121 C0 06            [24]  477 	push	(0+6)
      000123 C0 05            [24]  478 	push	(0+5)
      000125 C0 04            [24]  479 	push	(0+4)
      000127 C0 03            [24]  480 	push	(0+3)
      000129 C0 02            [24]  481 	push	(0+2)
      00012B C0 01            [24]  482 	push	(0+1)
      00012D C0 00            [24]  483 	push	(0+0)
      00012F C0 D0            [24]  484 	push	psw
      000131 75 D0 08         [24]  485 	mov	psw,#0x08
                                    486 ;	Lab3-main.c:16: TH2 = TH2_R;    // 重新加載 TH2 的值 (存計數器高 8 位)
      000134 75 CD E7         [24]  487 	mov	_TH2,#0xe7
                                    488 ;	Lab3-main.c:17: TL2 = TL2_R;    // 重新加載 TL2 的值 (存計數器低 8 位)
      000137 75 CC 96         [24]  489 	mov	_TL2,#0x96
                                    490 ;	Lab3-main.c:19: TF2 = 0;        // 清除 Timer2 溢位標誌
                                    491 ;	assignBit
      00013A C2 CF            [12]  492 	clr	_TF2
                                    493 ;	Lab3-main.c:21: P1 = 0x00 + j;    // 顯示數字的位置
                                    494 ;	Lab3-main.c:22: LED_Display(display[j]);
      00013C E5 10            [12]  495 	mov	a,_j
      00013E F5 90            [12]  496 	mov	_P1,a
      000140 24 11            [12]  497 	add	a, #_display
      000142 F9               [12]  498 	mov	r1,a
      000143 87 82            [24]  499 	mov	dpl,@r1
      000145 75 D0 00         [24]  500 	mov	psw,#0x00
      000148 12 01 8E         [24]  501 	lcall	_LED_Display
      00014B 75 D0 08         [24]  502 	mov	psw,#0x08
                                    503 ;	Lab3-main.c:23: j++;
      00014E 05 10            [12]  504 	inc	_j
                                    505 ;	Lab3-main.c:24: if (j == 8) j = 0;
      000150 74 08            [12]  506 	mov	a,#0x08
      000152 B5 10 03         [24]  507 	cjne	a,_j,00103$
      000155 75 10 00         [24]  508 	mov	_j,#0x00
      000158                        509 00103$:
                                    510 ;	Lab3-main.c:25: }
      000158 D0 D0            [24]  511 	pop	psw
      00015A D0 00            [24]  512 	pop	(0+0)
      00015C D0 01            [24]  513 	pop	(0+1)
      00015E D0 02            [24]  514 	pop	(0+2)
      000160 D0 03            [24]  515 	pop	(0+3)
      000162 D0 04            [24]  516 	pop	(0+4)
      000164 D0 05            [24]  517 	pop	(0+5)
      000166 D0 06            [24]  518 	pop	(0+6)
      000168 D0 07            [24]  519 	pop	(0+7)
      00016A D0 83            [24]  520 	pop	dph
      00016C D0 82            [24]  521 	pop	dpl
      00016E D0 F0            [24]  522 	pop	b
      000170 D0 E0            [24]  523 	pop	acc
      000172 D0 20            [24]  524 	pop	bits
      000174 02 00 74         [24]  525 	ljmp	sdcc_atomic_maybe_rollback
                                    526 ;------------------------------------------------------------
                                    527 ;Allocation info for local variables in function 'main'
                                    528 ;------------------------------------------------------------
                                    529 ;	Lab3-main.c:27: void main() {
                                    530 ;	-----------------------------------------
                                    531 ;	 function main
                                    532 ;	-----------------------------------------
      000177                        533 _main:
                           000007   534 	ar7 = 0x07
                           000006   535 	ar6 = 0x06
                           000005   536 	ar5 = 0x05
                           000004   537 	ar4 = 0x04
                           000003   538 	ar3 = 0x03
                           000002   539 	ar2 = 0x02
                           000001   540 	ar1 = 0x01
                           000000   541 	ar0 = 0x00
                                    542 ;	Lab3-main.c:29: T2CON = 0x04;   // 設置 Timer2 為自動重載模式，TR2=1啟動定時器
      000177 75 C8 04         [24]  543 	mov	_T2CON,#0x04
                                    544 ;	Lab3-main.c:30: TH2 = TH2_R;    // 加載 TH2 的初始值
      00017A 75 CD E7         [24]  545 	mov	_TH2,#0xe7
                                    546 ;	Lab3-main.c:31: TL2 = TL2_R;    // 加載 TL2 的初始值
      00017D 75 CC 96         [24]  547 	mov	_TL2,#0x96
                                    548 ;	Lab3-main.c:32: RCAP2H = TH2_R; // 設置重載值高位元組
      000180 75 CB E7         [24]  549 	mov	_RCAP2H,#0xe7
                                    550 ;	Lab3-main.c:33: RCAP2L = TL2_R; // 設置重載值低位元組
      000183 75 CA 96         [24]  551 	mov	_RCAP2L,#0x96
                                    552 ;	Lab3-main.c:35: ET2 = 1;        // 啟用 Timer2 中斷
                                    553 ;	assignBit
      000186 D2 AD            [12]  554 	setb	_ET2
                                    555 ;	Lab3-main.c:36: EA = 1;         // 啟用全局中斷
                                    556 ;	assignBit
      000188 D2 AF            [12]  557 	setb	_EA
                                    558 ;	Lab3-main.c:37: TR2 = 1;        // 啟動 Timer2
                                    559 ;	assignBit
      00018A D2 CA            [12]  560 	setb	_TR2
                                    561 ;	Lab3-main.c:39: while (1) {
      00018C                        562 00102$:
                                    563 ;	Lab3-main.c:43: }
      00018C 80 FE            [24]  564 	sjmp	00102$
                                    565 	.area CSEG    (CODE)
                                    566 	.area CONST   (CODE)
                                    567 	.area XINIT   (CODE)
                                    568 	.area CABS    (ABS,CODE)
