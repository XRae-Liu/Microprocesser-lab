                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ISO C Compiler
                                      3 ; Version 4.5.0 #15242 (MINGW64)
                                      4 ;--------------------------------------------------------
                                      5 	.module song
                                      6 	
                                      7 	.optsdcc -mmcs51 --model-small
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _pitch
                                     12 	.globl _tone
                                     13 	.globl _main
                                     14 	.globl _frequency
                                     15 	.globl _timer0_isr
                                     16 	.globl _CY
                                     17 	.globl _AC
                                     18 	.globl _F0
                                     19 	.globl _RS1
                                     20 	.globl _RS0
                                     21 	.globl _OV
                                     22 	.globl _F1
                                     23 	.globl _P
                                     24 	.globl _PS
                                     25 	.globl _PT1
                                     26 	.globl _PX1
                                     27 	.globl _PT0
                                     28 	.globl _PX0
                                     29 	.globl _RD
                                     30 	.globl _WR
                                     31 	.globl _T1
                                     32 	.globl _T0
                                     33 	.globl _INT1
                                     34 	.globl _INT0
                                     35 	.globl _TXD
                                     36 	.globl _RXD
                                     37 	.globl _P3_7
                                     38 	.globl _P3_6
                                     39 	.globl _P3_5
                                     40 	.globl _P3_4
                                     41 	.globl _P3_3
                                     42 	.globl _P3_2
                                     43 	.globl _P3_1
                                     44 	.globl _P3_0
                                     45 	.globl _EA
                                     46 	.globl _ES
                                     47 	.globl _ET1
                                     48 	.globl _EX1
                                     49 	.globl _ET0
                                     50 	.globl _EX0
                                     51 	.globl _P2_7
                                     52 	.globl _P2_6
                                     53 	.globl _P2_5
                                     54 	.globl _P2_4
                                     55 	.globl _P2_3
                                     56 	.globl _P2_2
                                     57 	.globl _P2_1
                                     58 	.globl _P2_0
                                     59 	.globl _SM0
                                     60 	.globl _SM1
                                     61 	.globl _SM2
                                     62 	.globl _REN
                                     63 	.globl _TB8
                                     64 	.globl _RB8
                                     65 	.globl _TI
                                     66 	.globl _RI
                                     67 	.globl _P1_7
                                     68 	.globl _P1_6
                                     69 	.globl _P1_5
                                     70 	.globl _P1_4
                                     71 	.globl _P1_3
                                     72 	.globl _P1_2
                                     73 	.globl _P1_1
                                     74 	.globl _P1_0
                                     75 	.globl _TF1
                                     76 	.globl _TR1
                                     77 	.globl _TF0
                                     78 	.globl _TR0
                                     79 	.globl _IE1
                                     80 	.globl _IT1
                                     81 	.globl _IE0
                                     82 	.globl _IT0
                                     83 	.globl _P0_7
                                     84 	.globl _P0_6
                                     85 	.globl _P0_5
                                     86 	.globl _P0_4
                                     87 	.globl _P0_3
                                     88 	.globl _P0_2
                                     89 	.globl _P0_1
                                     90 	.globl _P0_0
                                     91 	.globl _B
                                     92 	.globl _ACC
                                     93 	.globl _PSW
                                     94 	.globl _IP
                                     95 	.globl _P3
                                     96 	.globl _IE
                                     97 	.globl _P2
                                     98 	.globl _SBUF
                                     99 	.globl _SCON
                                    100 	.globl _P1
                                    101 	.globl _TH1
                                    102 	.globl _TH0
                                    103 	.globl _TL1
                                    104 	.globl _TL0
                                    105 	.globl _TMOD
                                    106 	.globl _TCON
                                    107 	.globl _PCON
                                    108 	.globl _DPH
                                    109 	.globl _DPL
                                    110 	.globl _SP
                                    111 	.globl _P0
                                    112 	.globl _i
                                    113 	.globl _interrupt
                                    114 ;--------------------------------------------------------
                                    115 ; special function registers
                                    116 ;--------------------------------------------------------
                                    117 	.area RSEG    (ABS,DATA)
      000000                        118 	.org 0x0000
                           000080   119 _P0	=	0x0080
                           000081   120 _SP	=	0x0081
                           000082   121 _DPL	=	0x0082
                           000083   122 _DPH	=	0x0083
                           000087   123 _PCON	=	0x0087
                           000088   124 _TCON	=	0x0088
                           000089   125 _TMOD	=	0x0089
                           00008A   126 _TL0	=	0x008a
                           00008B   127 _TL1	=	0x008b
                           00008C   128 _TH0	=	0x008c
                           00008D   129 _TH1	=	0x008d
                           000090   130 _P1	=	0x0090
                           000098   131 _SCON	=	0x0098
                           000099   132 _SBUF	=	0x0099
                           0000A0   133 _P2	=	0x00a0
                           0000A8   134 _IE	=	0x00a8
                           0000B0   135 _P3	=	0x00b0
                           0000B8   136 _IP	=	0x00b8
                           0000D0   137 _PSW	=	0x00d0
                           0000E0   138 _ACC	=	0x00e0
                           0000F0   139 _B	=	0x00f0
                                    140 ;--------------------------------------------------------
                                    141 ; special function bits
                                    142 ;--------------------------------------------------------
                                    143 	.area RSEG    (ABS,DATA)
      000000                        144 	.org 0x0000
                           000080   145 _P0_0	=	0x0080
                           000081   146 _P0_1	=	0x0081
                           000082   147 _P0_2	=	0x0082
                           000083   148 _P0_3	=	0x0083
                           000084   149 _P0_4	=	0x0084
                           000085   150 _P0_5	=	0x0085
                           000086   151 _P0_6	=	0x0086
                           000087   152 _P0_7	=	0x0087
                           000088   153 _IT0	=	0x0088
                           000089   154 _IE0	=	0x0089
                           00008A   155 _IT1	=	0x008a
                           00008B   156 _IE1	=	0x008b
                           00008C   157 _TR0	=	0x008c
                           00008D   158 _TF0	=	0x008d
                           00008E   159 _TR1	=	0x008e
                           00008F   160 _TF1	=	0x008f
                           000090   161 _P1_0	=	0x0090
                           000091   162 _P1_1	=	0x0091
                           000092   163 _P1_2	=	0x0092
                           000093   164 _P1_3	=	0x0093
                           000094   165 _P1_4	=	0x0094
                           000095   166 _P1_5	=	0x0095
                           000096   167 _P1_6	=	0x0096
                           000097   168 _P1_7	=	0x0097
                           000098   169 _RI	=	0x0098
                           000099   170 _TI	=	0x0099
                           00009A   171 _RB8	=	0x009a
                           00009B   172 _TB8	=	0x009b
                           00009C   173 _REN	=	0x009c
                           00009D   174 _SM2	=	0x009d
                           00009E   175 _SM1	=	0x009e
                           00009F   176 _SM0	=	0x009f
                           0000A0   177 _P2_0	=	0x00a0
                           0000A1   178 _P2_1	=	0x00a1
                           0000A2   179 _P2_2	=	0x00a2
                           0000A3   180 _P2_3	=	0x00a3
                           0000A4   181 _P2_4	=	0x00a4
                           0000A5   182 _P2_5	=	0x00a5
                           0000A6   183 _P2_6	=	0x00a6
                           0000A7   184 _P2_7	=	0x00a7
                           0000A8   185 _EX0	=	0x00a8
                           0000A9   186 _ET0	=	0x00a9
                           0000AA   187 _EX1	=	0x00aa
                           0000AB   188 _ET1	=	0x00ab
                           0000AC   189 _ES	=	0x00ac
                           0000AF   190 _EA	=	0x00af
                           0000B0   191 _P3_0	=	0x00b0
                           0000B1   192 _P3_1	=	0x00b1
                           0000B2   193 _P3_2	=	0x00b2
                           0000B3   194 _P3_3	=	0x00b3
                           0000B4   195 _P3_4	=	0x00b4
                           0000B5   196 _P3_5	=	0x00b5
                           0000B6   197 _P3_6	=	0x00b6
                           0000B7   198 _P3_7	=	0x00b7
                           0000B0   199 _RXD	=	0x00b0
                           0000B1   200 _TXD	=	0x00b1
                           0000B2   201 _INT0	=	0x00b2
                           0000B3   202 _INT1	=	0x00b3
                           0000B4   203 _T0	=	0x00b4
                           0000B5   204 _T1	=	0x00b5
                           0000B6   205 _WR	=	0x00b6
                           0000B7   206 _RD	=	0x00b7
                           0000B8   207 _PX0	=	0x00b8
                           0000B9   208 _PT0	=	0x00b9
                           0000BA   209 _PX1	=	0x00ba
                           0000BB   210 _PT1	=	0x00bb
                           0000BC   211 _PS	=	0x00bc
                           0000D0   212 _P	=	0x00d0
                           0000D1   213 _F1	=	0x00d1
                           0000D2   214 _OV	=	0x00d2
                           0000D3   215 _RS0	=	0x00d3
                           0000D4   216 _RS1	=	0x00d4
                           0000D5   217 _F0	=	0x00d5
                           0000D6   218 _AC	=	0x00d6
                           0000D7   219 _CY	=	0x00d7
                                    220 ;--------------------------------------------------------
                                    221 ; overlayable register banks
                                    222 ;--------------------------------------------------------
                                    223 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                        224 	.ds 8
                                    225 	.area REG_BANK_1	(REL,OVR,DATA)
      000008                        226 	.ds 8
                                    227 	.area REG_BANK_2	(REL,OVR,DATA)
      000010                        228 	.ds 8
                                    229 ;--------------------------------------------------------
                                    230 ; overlayable bit register bank
                                    231 ;--------------------------------------------------------
                                    232 	.area BIT_BANK	(REL,OVR,DATA)
      000020                        233 bits:
      000020                        234 	.ds 1
                           008000   235 	b0 = bits[0]
                           008100   236 	b1 = bits[1]
                           008200   237 	b2 = bits[2]
                           008300   238 	b3 = bits[3]
                           008400   239 	b4 = bits[4]
                           008500   240 	b5 = bits[5]
                           008600   241 	b6 = bits[6]
                           008700   242 	b7 = bits[7]
                                    243 ;--------------------------------------------------------
                                    244 ; internal ram data
                                    245 ;--------------------------------------------------------
                                    246 	.area DSEG    (DATA)
      000018                        247 _interrupt::
      000018                        248 	.ds 1
      000019                        249 _i::
      000019                        250 	.ds 2
                                    251 ;--------------------------------------------------------
                                    252 ; overlayable items in internal ram
                                    253 ;--------------------------------------------------------
                                    254 ;--------------------------------------------------------
                                    255 ; Stack segment in internal ram
                                    256 ;--------------------------------------------------------
                                    257 	.area SSEG
      000021                        258 __start__stack:
      000021                        259 	.ds	1
                                    260 
                                    261 ;--------------------------------------------------------
                                    262 ; indirectly addressable internal ram data
                                    263 ;--------------------------------------------------------
                                    264 	.area ISEG    (DATA)
                                    265 ;--------------------------------------------------------
                                    266 ; absolute internal ram data
                                    267 ;--------------------------------------------------------
                                    268 	.area IABS    (ABS,DATA)
                                    269 	.area IABS    (ABS,DATA)
                                    270 ;--------------------------------------------------------
                                    271 ; bit data
                                    272 ;--------------------------------------------------------
                                    273 	.area BSEG    (BIT)
                                    274 ;--------------------------------------------------------
                                    275 ; paged external ram data
                                    276 ;--------------------------------------------------------
                                    277 	.area PSEG    (PAG,XDATA)
                                    278 ;--------------------------------------------------------
                                    279 ; uninitialized external ram data
                                    280 ;--------------------------------------------------------
                                    281 	.area XSEG    (XDATA)
                                    282 ;--------------------------------------------------------
                                    283 ; absolute external ram data
                                    284 ;--------------------------------------------------------
                                    285 	.area XABS    (ABS,XDATA)
                                    286 ;--------------------------------------------------------
                                    287 ; initialized external ram data
                                    288 ;--------------------------------------------------------
                                    289 	.area XISEG   (XDATA)
                                    290 	.area HOME    (CODE)
                                    291 	.area GSINIT0 (CODE)
                                    292 	.area GSINIT1 (CODE)
                                    293 	.area GSINIT2 (CODE)
                                    294 	.area GSINIT3 (CODE)
                                    295 	.area GSINIT4 (CODE)
                                    296 	.area GSINIT5 (CODE)
                                    297 	.area GSINIT  (CODE)
                                    298 	.area GSFINAL (CODE)
                                    299 	.area CSEG    (CODE)
                                    300 ;--------------------------------------------------------
                                    301 ; interrupt vector
                                    302 ;--------------------------------------------------------
                                    303 	.area HOME    (CODE)
      000000                        304 __interrupt_vect:
      000000 02 00 8E         [24]  305 	ljmp	__sdcc_gsinit_startup
      000003 32               [24]  306 	reti
      000004                        307 	.ds	7
      00000B 02 00 F2         [24]  308 	ljmp	_timer0_isr
      00000E                        309 	.ds	5
      000013 32               [24]  310 	reti
      000014                        311 	.ds	7
      00001B 02 01 36         [24]  312 	ljmp	_frequency
                                    313 ; restartable atomic support routines
      00001E                        314 	.ds	2
      000020                        315 sdcc_atomic_exchange_rollback_start::
      000020 00               [12]  316 	nop
      000021 00               [12]  317 	nop
      000022                        318 sdcc_atomic_exchange_pdata_impl:
      000022 E2               [24]  319 	movx	a, @r0
      000023 FB               [12]  320 	mov	r3, a
      000024 EA               [12]  321 	mov	a, r2
      000025 F2               [24]  322 	movx	@r0, a
      000026 80 2C            [24]  323 	sjmp	sdcc_atomic_exchange_exit
      000028 00               [12]  324 	nop
      000029 00               [12]  325 	nop
      00002A                        326 sdcc_atomic_exchange_xdata_impl:
      00002A E0               [24]  327 	movx	a, @dptr
      00002B FB               [12]  328 	mov	r3, a
      00002C EA               [12]  329 	mov	a, r2
      00002D F0               [24]  330 	movx	@dptr, a
      00002E 80 24            [24]  331 	sjmp	sdcc_atomic_exchange_exit
      000030                        332 sdcc_atomic_compare_exchange_idata_impl:
      000030 E6               [12]  333 	mov	a, @r0
      000031 B5 02 02         [24]  334 	cjne	a, ar2, .+#5
      000034 EB               [12]  335 	mov	a, r3
      000035 F6               [12]  336 	mov	@r0, a
      000036 22               [24]  337 	ret
      000037 00               [12]  338 	nop
      000038                        339 sdcc_atomic_compare_exchange_pdata_impl:
      000038 E2               [24]  340 	movx	a, @r0
      000039 B5 02 02         [24]  341 	cjne	a, ar2, .+#5
      00003C EB               [12]  342 	mov	a, r3
      00003D F2               [24]  343 	movx	@r0, a
      00003E 22               [24]  344 	ret
      00003F 00               [12]  345 	nop
      000040                        346 sdcc_atomic_compare_exchange_xdata_impl:
      000040 E0               [24]  347 	movx	a, @dptr
      000041 B5 02 02         [24]  348 	cjne	a, ar2, .+#5
      000044 EB               [12]  349 	mov	a, r3
      000045 F0               [24]  350 	movx	@dptr, a
      000046 22               [24]  351 	ret
      000047                        352 sdcc_atomic_exchange_rollback_end::
                                    353 
      000047                        354 sdcc_atomic_exchange_gptr_impl::
      000047 30 F6 E0         [24]  355 	jnb	b.6, sdcc_atomic_exchange_xdata_impl
      00004A A8 82            [24]  356 	mov	r0, dpl
      00004C 20 F5 D3         [24]  357 	jb	b.5, sdcc_atomic_exchange_pdata_impl
      00004F                        358 sdcc_atomic_exchange_idata_impl:
      00004F EA               [12]  359 	mov	a, r2
      000050 C6               [12]  360 	xch	a, @r0
      000051 F5 82            [12]  361 	mov	dpl, a
      000053 22               [24]  362 	ret
      000054                        363 sdcc_atomic_exchange_exit:
      000054 8B 82            [24]  364 	mov	dpl, r3
      000056 22               [24]  365 	ret
      000057                        366 sdcc_atomic_compare_exchange_gptr_impl::
      000057 30 F6 E6         [24]  367 	jnb	b.6, sdcc_atomic_compare_exchange_xdata_impl
      00005A A8 82            [24]  368 	mov	r0, dpl
      00005C 20 F5 D9         [24]  369 	jb	b.5, sdcc_atomic_compare_exchange_pdata_impl
      00005F 80 CF            [24]  370 	sjmp	sdcc_atomic_compare_exchange_idata_impl
                                    371 ;--------------------------------------------------------
                                    372 ; global & static initialisations
                                    373 ;--------------------------------------------------------
                                    374 	.area HOME    (CODE)
                                    375 	.area GSINIT  (CODE)
                                    376 	.area GSFINAL (CODE)
                                    377 	.area GSINIT  (CODE)
                                    378 	.globl __sdcc_gsinit_startup
                                    379 	.globl __sdcc_program_startup
                                    380 	.globl __start__stack
                                    381 	.globl __mcs51_genXINIT
                                    382 	.globl __mcs51_genXRAMCLEAR
                                    383 	.globl __mcs51_genRAMCLEAR
                                    384 ;	song.c:11: unsigned char interrupt = 0;
      0000E7 75 18 00         [24]  385 	mov	_interrupt,#0x00
                                    386 ;	song.c:12: unsigned int i = 0;
      0000EA E4               [12]  387 	clr	a
      0000EB F5 19            [12]  388 	mov	_i,a
      0000ED F5 1A            [12]  389 	mov	(_i + 1),a
                                    390 	.area GSFINAL (CODE)
      0000EF 02 00 61         [24]  391 	ljmp	__sdcc_program_startup
                                    392 ;--------------------------------------------------------
                                    393 ; Home
                                    394 ;--------------------------------------------------------
                                    395 	.area HOME    (CODE)
                                    396 	.area HOME    (CODE)
      000061                        397 __sdcc_program_startup:
      000061 02 01 A1         [24]  398 	ljmp	_main
                                    399 ;	return from main will return to caller
                                    400 ;--------------------------------------------------------
                                    401 ; code
                                    402 ;--------------------------------------------------------
                                    403 	.area CSEG    (CODE)
                                    404 ;------------------------------------------------------------
                                    405 ;Allocation info for local variables in function 'timer0_isr'
                                    406 ;------------------------------------------------------------
                                    407 ;	song.c:73: void timer0_isr(void)__interrupt(1) __using(1) {
                                    408 ;	-----------------------------------------
                                    409 ;	 function timer0_isr
                                    410 ;	-----------------------------------------
      0000F2                        411 _timer0_isr:
                           00000F   412 	ar7 = 0x0f
                           00000E   413 	ar6 = 0x0e
                           00000D   414 	ar5 = 0x0d
                           00000C   415 	ar4 = 0x0c
                           00000B   416 	ar3 = 0x0b
                           00000A   417 	ar2 = 0x0a
                           000009   418 	ar1 = 0x09
                           000008   419 	ar0 = 0x08
      0000F2 C0 E0            [24]  420 	push	acc
      0000F4 C0 F0            [24]  421 	push	b
      0000F6 C0 82            [24]  422 	push	dpl
      0000F8 C0 83            [24]  423 	push	dph
      0000FA C0 D0            [24]  424 	push	psw
      0000FC 75 D0 08         [24]  425 	mov	psw,#0x08
                                    426 ;	song.c:74: TH0 = tone[pitch[i]] >> 8;
      0000FF E5 19            [12]  427 	mov	a,_i
      000101 24 38            [12]  428 	add	a, #_pitch
      000103 F5 82            [12]  429 	mov	dpl,a
      000105 E5 1A            [12]  430 	mov	a,(_i + 1)
      000107 34 02            [12]  431 	addc	a, #(_pitch >> 8)
      000109 F5 83            [12]  432 	mov	dph,a
      00010B E4               [12]  433 	clr	a
      00010C 93               [24]  434 	movc	a,@a+dptr
      00010D FF               [12]  435 	mov	r7,a
      00010E 75 F0 02         [24]  436 	mov	b,#0x02
      000111 A4               [48]  437 	mul	ab
      000112 24 0C            [12]  438 	add	a, #_tone
      000114 F5 82            [12]  439 	mov	dpl,a
      000116 74 02            [12]  440 	mov	a,#(_tone >> 8)
      000118 35 F0            [12]  441 	addc	a, b
      00011A F5 83            [12]  442 	mov	dph,a
      00011C E4               [12]  443 	clr	a
      00011D 93               [24]  444 	movc	a,@a+dptr
      00011E FD               [12]  445 	mov	r5,a
      00011F A3               [24]  446 	inc	dptr
      000120 E4               [12]  447 	clr	a
      000121 93               [24]  448 	movc	a,@a+dptr
      000122 F5 8C            [12]  449 	mov	_TH0, a
                                    450 ;	song.c:75: TL0 = tone[pitch[i]] & 0xff;
      000124 8D 8A            [24]  451 	mov	_TL0,r5
                                    452 ;	song.c:76: if (pitch[i] != 0) P3_4 = !P3_4;  // Sound for all notes except rest
      000126 EF               [12]  453 	mov	a,r7
      000127 60 02            [24]  454 	jz	00103$
      000129 B2 B4            [12]  455 	cpl	_P3_4
      00012B                        456 00103$:
                                    457 ;	song.c:77: }
      00012B D0 D0            [24]  458 	pop	psw
      00012D D0 83            [24]  459 	pop	dph
      00012F D0 82            [24]  460 	pop	dpl
      000131 D0 F0            [24]  461 	pop	b
      000133 D0 E0            [24]  462 	pop	acc
      000135 32               [24]  463 	reti
                                    464 ;------------------------------------------------------------
                                    465 ;Allocation info for local variables in function 'frequency'
                                    466 ;------------------------------------------------------------
                                    467 ;	song.c:80: void frequency(void) __interrupt(3) __using(2) {
                                    468 ;	-----------------------------------------
                                    469 ;	 function frequency
                                    470 ;	-----------------------------------------
      000136                        471 _frequency:
                           000017   472 	ar7 = 0x17
                           000016   473 	ar6 = 0x16
                           000015   474 	ar5 = 0x15
                           000014   475 	ar4 = 0x14
                           000013   476 	ar3 = 0x13
                           000012   477 	ar2 = 0x12
                           000011   478 	ar1 = 0x11
                           000010   479 	ar0 = 0x10
      000136 C0 20            [24]  480 	push	bits
      000138 C0 E0            [24]  481 	push	acc
      00013A C0 F0            [24]  482 	push	b
      00013C C0 82            [24]  483 	push	dpl
      00013E C0 83            [24]  484 	push	dph
      000140 C0 07            [24]  485 	push	(0+7)
      000142 C0 06            [24]  486 	push	(0+6)
      000144 C0 05            [24]  487 	push	(0+5)
      000146 C0 04            [24]  488 	push	(0+4)
      000148 C0 03            [24]  489 	push	(0+3)
      00014A C0 02            [24]  490 	push	(0+2)
      00014C C0 01            [24]  491 	push	(0+1)
      00014E C0 00            [24]  492 	push	(0+0)
      000150 C0 D0            [24]  493 	push	psw
      000152 75 D0 10         [24]  494 	mov	psw,#0x10
                                    495 ;	song.c:81: TH1 = TH0_R;
      000155 75 8D 67         [24]  496 	mov	_TH1,#0x67
                                    497 ;	song.c:82: TL1 = TL0_R;
      000158 75 8B A8         [24]  498 	mov	_TL1,#0xa8
                                    499 ;	song.c:84: if (++interrupt >= 4) {
      00015B 05 18            [12]  500 	inc	_interrupt
      00015D 74 FC            [12]  501 	mov	a,#0x100 - 0x04
      00015F 25 18            [12]  502 	add	a,_interrupt
      000161 50 1F            [24]  503 	jnc	00103$
                                    504 ;	song.c:85: i = (i + 1) % SONG_LENGTH;  // Loop through the song using modulo
      000163 85 19 82         [24]  505 	mov	dpl,_i
      000166 85 1A 83         [24]  506 	mov	dph,(_i + 1)
      000169 A3               [24]  507 	inc	dptr
      00016A 75 1B BC         [24]  508 	mov	__moduint_PARM_2,#0xbc
      00016D 75 1C 03         [24]  509 	mov	(__moduint_PARM_2 + 1),#0x03
      000170 75 D0 00         [24]  510 	mov	psw,#0x00
      000173 12 01 BB         [24]  511 	lcall	__moduint
      000176 75 D0 10         [24]  512 	mov	psw,#0x10
      000179 85 82 19         [24]  513 	mov	_i,dpl
      00017C 85 83 1A         [24]  514 	mov	(_i + 1),dph
                                    515 ;	song.c:86: interrupt = 0;
      00017F 75 18 00         [24]  516 	mov	_interrupt,#0x00
      000182                        517 00103$:
                                    518 ;	song.c:88: }
      000182 D0 D0            [24]  519 	pop	psw
      000184 D0 00            [24]  520 	pop	(0+0)
      000186 D0 01            [24]  521 	pop	(0+1)
      000188 D0 02            [24]  522 	pop	(0+2)
      00018A D0 03            [24]  523 	pop	(0+3)
      00018C D0 04            [24]  524 	pop	(0+4)
      00018E D0 05            [24]  525 	pop	(0+5)
      000190 D0 06            [24]  526 	pop	(0+6)
      000192 D0 07            [24]  527 	pop	(0+7)
      000194 D0 83            [24]  528 	pop	dph
      000196 D0 82            [24]  529 	pop	dpl
      000198 D0 F0            [24]  530 	pop	b
      00019A D0 E0            [24]  531 	pop	acc
      00019C D0 20            [24]  532 	pop	bits
      00019E 02 00 64         [24]  533 	ljmp	sdcc_atomic_maybe_rollback
                                    534 ;------------------------------------------------------------
                                    535 ;Allocation info for local variables in function 'main'
                                    536 ;------------------------------------------------------------
                                    537 ;	song.c:90: void main(void) {
                                    538 ;	-----------------------------------------
                                    539 ;	 function main
                                    540 ;	-----------------------------------------
      0001A1                        541 _main:
                           000007   542 	ar7 = 0x07
                           000006   543 	ar6 = 0x06
                           000005   544 	ar5 = 0x05
                           000004   545 	ar4 = 0x04
                           000003   546 	ar3 = 0x03
                           000002   547 	ar2 = 0x02
                           000001   548 	ar1 = 0x01
                           000000   549 	ar0 = 0x00
                                    550 ;	song.c:91: TMOD = 0x11;  // Set Timer0 & Timer1 in mode 1 (16-bit)
      0001A1 75 89 11         [24]  551 	mov	_TMOD,#0x11
                                    552 ;	song.c:92: IE = 0x8A;    // Enable Timer0 & Timer1 interrupts
      0001A4 75 A8 8A         [24]  553 	mov	_IE,#0x8a
                                    554 ;	song.c:95: TH0 = TH0_R;
      0001A7 75 8C 67         [24]  555 	mov	_TH0,#0x67
                                    556 ;	song.c:96: TL0 = TL0_R;
      0001AA 75 8A A8         [24]  557 	mov	_TL0,#0xa8
                                    558 ;	song.c:97: TH1 = TH0_R;
      0001AD 75 8D 67         [24]  559 	mov	_TH1,#0x67
                                    560 ;	song.c:98: TL1 = TL0_R;
      0001B0 75 8B A8         [24]  561 	mov	_TL1,#0xa8
                                    562 ;	song.c:100: P3_4 = 0;     // Initialize speaker pin
                                    563 ;	assignBit
      0001B3 C2 B4            [12]  564 	clr	_P3_4
                                    565 ;	song.c:102: TR0 = 1;      // Start Timer0
                                    566 ;	assignBit
      0001B5 D2 8C            [12]  567 	setb	_TR0
                                    568 ;	song.c:103: TR1 = 1;      // Start Timer1
                                    569 ;	assignBit
      0001B7 D2 8E            [12]  570 	setb	_TR1
                                    571 ;	song.c:105: while (1); // Empty loop - all processing done in interrupts
      0001B9                        572 00102$:
                                    573 ;	song.c:106: }
      0001B9 80 FE            [24]  574 	sjmp	00102$
                                    575 	.area CSEG    (CODE)
                                    576 	.area CONST   (CODE)
                                    577 	.area CONST   (CODE)
      00020C                        578 _tone:
      00020C 00 00                  579 	.byte #0x00, #0x00	; 0
      00020E 8C F8                  580 	.byte #0x8c, #0xf8	; 63628
      000210 5C F9                  581 	.byte #0x5c, #0xf9	; 63836
      000212 15 FA                  582 	.byte #0x15, #0xfa	; 64021
      000214 68 FA                  583 	.byte #0x68, #0xfa	; 64104
      000216 05 FB                  584 	.byte #0x05, #0xfb	; 64261
      000218 90 FB                  585 	.byte #0x90, #0xfb	; 64400
      00021A 0C FC                  586 	.byte #0x0c, #0xfc	; 64524
      00021C 46 FC                  587 	.byte #0x46, #0xfc	; 64582
      00021E AE FC                  588 	.byte #0xae, #0xfc	; 64686
      000220 0B FD                  589 	.byte #0x0b, #0xfd	; 64779
      000222 34 FD                  590 	.byte #0x34, #0xfd	; 64820
      000224 83 FD                  591 	.byte #0x83, #0xfd	; 64899
      000226 C8 FD                  592 	.byte #0xc8, #0xfd	; 64968
      000228 06 FE                  593 	.byte #0x06, #0xfe	; 65030
      00022A 18 F1                  594 	.byte #0x18, #0xf1	; 61720
      00022C B7 F2                  595 	.byte #0xb7, #0xf2	; 62135
      00022E 2A F4                  596 	.byte #0x2a, #0xf4	; 62506
      000230 CF F4                  597 	.byte #0xcf, #0xf4	; 62671
      000232 09 F6                  598 	.byte #0x09, #0xf6	; 62985
      000234 20 F7                  599 	.byte #0x20, #0xf7	; 63264
      000236 18 F8                  600 	.byte #0x18, #0xf8	; 63512
                                    601 	.area CSEG    (CODE)
                                    602 	.area CONST   (CODE)
      000238                        603 _pitch:
      000238 01                     604 	.db #0x01	; 1
      000239 01                     605 	.db #0x01	; 1
      00023A 05                     606 	.db #0x05	; 5
      00023B 05                     607 	.db #0x05	; 5
      00023C 03                     608 	.db #0x03	; 3
      00023D 03                     609 	.db #0x03	; 3
      00023E 03                     610 	.db #0x03	; 3
      00023F 03                     611 	.db #0x03	; 3
      000240 01                     612 	.db #0x01	; 1
      000241 01                     613 	.db #0x01	; 1
      000242 05                     614 	.db #0x05	; 5
      000243 05                     615 	.db #0x05	; 5
      000244 03                     616 	.db #0x03	; 3
      000245 03                     617 	.db #0x03	; 3
      000246 03                     618 	.db #0x03	; 3
      000247 03                     619 	.db #0x03	; 3
      000248 01                     620 	.db #0x01	; 1
      000249 01                     621 	.db #0x01	; 1
      00024A 05                     622 	.db #0x05	; 5
      00024B 05                     623 	.db #0x05	; 5
      00024C 04                     624 	.db #0x04	; 4
      00024D 04                     625 	.db #0x04	; 4
      00024E 04                     626 	.db #0x04	; 4
      00024F 04                     627 	.db #0x04	; 4
      000250 01                     628 	.db #0x01	; 1
      000251 01                     629 	.db #0x01	; 1
      000252 05                     630 	.db #0x05	; 5
      000253 05                     631 	.db #0x05	; 5
      000254 04                     632 	.db #0x04	; 4
      000255 04                     633 	.db #0x04	; 4
      000256 04                     634 	.db #0x04	; 4
      000257 04                     635 	.db #0x04	; 4
      000258 01                     636 	.db #0x01	; 1
      000259 01                     637 	.db #0x01	; 1
      00025A 05                     638 	.db #0x05	; 5
      00025B 05                     639 	.db #0x05	; 5
      00025C 03                     640 	.db #0x03	; 3
      00025D 03                     641 	.db #0x03	; 3
      00025E 03                     642 	.db #0x03	; 3
      00025F 03                     643 	.db #0x03	; 3
      000260 01                     644 	.db #0x01	; 1
      000261 01                     645 	.db #0x01	; 1
      000262 05                     646 	.db #0x05	; 5
      000263 05                     647 	.db #0x05	; 5
      000264 03                     648 	.db #0x03	; 3
      000265 03                     649 	.db #0x03	; 3
      000266 03                     650 	.db #0x03	; 3
      000267 03                     651 	.db #0x03	; 3
      000268 01                     652 	.db #0x01	; 1
      000269 01                     653 	.db #0x01	; 1
      00026A 05                     654 	.db #0x05	; 5
      00026B 05                     655 	.db #0x05	; 5
      00026C 04                     656 	.db #0x04	; 4
      00026D 04                     657 	.db #0x04	; 4
      00026E 04                     658 	.db #0x04	; 4
      00026F 04                     659 	.db #0x04	; 4
      000270 01                     660 	.db #0x01	; 1
      000271 01                     661 	.db #0x01	; 1
      000272 05                     662 	.db #0x05	; 5
      000273 05                     663 	.db #0x05	; 5
      000274 00                     664 	.db #0x00	; 0
      000275 00                     665 	.db #0x00	; 0
      000276 01                     666 	.db #0x01	; 1
      000277 01                     667 	.db #0x01	; 1
      000278 02                     668 	.db #0x02	; 2
      000279 02                     669 	.db #0x02	; 2
      00027A 02                     670 	.db #0x02	; 2
      00027B 02                     671 	.db #0x02	; 2
      00027C 02                     672 	.db #0x02	; 2
      00027D 02                     673 	.db #0x02	; 2
      00027E 01                     674 	.db #0x01	; 1
      00027F 01                     675 	.db #0x01	; 1
      000280 02                     676 	.db #0x02	; 2
      000281 02                     677 	.db #0x02	; 2
      000282 05                     678 	.db #0x05	; 5
      000283 05                     679 	.db #0x05	; 5
      000284 05                     680 	.db #0x05	; 5
      000285 05                     681 	.db #0x05	; 5
      000286 03                     682 	.db #0x03	; 3
      000287 03                     683 	.db #0x03	; 3
      000288 03                     684 	.db #0x03	; 3
      000289 03                     685 	.db #0x03	; 3
      00028A 03                     686 	.db #0x03	; 3
      00028B 03                     687 	.db #0x03	; 3
      00028C 03                     688 	.db #0x03	; 3
      00028D 03                     689 	.db #0x03	; 3
      00028E 03                     690 	.db #0x03	; 3
      00028F 03                     691 	.db #0x03	; 3
      000290 00                     692 	.db #0x00	; 0
      000291 00                     693 	.db #0x00	; 0
      000292 00                     694 	.db #0x00	; 0
      000293 00                     695 	.db #0x00	; 0
      000294 00                     696 	.db #0x00	; 0
      000295 00                     697 	.db #0x00	; 0
      000296 01                     698 	.db #0x01	; 1
      000297 01                     699 	.db #0x01	; 1
      000298 02                     700 	.db #0x02	; 2
      000299 02                     701 	.db #0x02	; 2
      00029A 02                     702 	.db #0x02	; 2
      00029B 02                     703 	.db #0x02	; 2
      00029C 02                     704 	.db #0x02	; 2
      00029D 02                     705 	.db #0x02	; 2
      00029E 01                     706 	.db #0x01	; 1
      00029F 01                     707 	.db #0x01	; 1
      0002A0 02                     708 	.db #0x02	; 2
      0002A1 02                     709 	.db #0x02	; 2
      0002A2 05                     710 	.db #0x05	; 5
      0002A3 05                     711 	.db #0x05	; 5
      0002A4 05                     712 	.db #0x05	; 5
      0002A5 05                     713 	.db #0x05	; 5
      0002A6 01                     714 	.db #0x01	; 1
      0002A7 01                     715 	.db #0x01	; 1
      0002A8 01                     716 	.db #0x01	; 1
      0002A9 01                     717 	.db #0x01	; 1
      0002AA 01                     718 	.db #0x01	; 1
      0002AB 01                     719 	.db #0x01	; 1
      0002AC 01                     720 	.db #0x01	; 1
      0002AD 01                     721 	.db #0x01	; 1
      0002AE 01                     722 	.db #0x01	; 1
      0002AF 01                     723 	.db #0x01	; 1
      0002B0 00                     724 	.db #0x00	; 0
      0002B1 00                     725 	.db #0x00	; 0
      0002B2 05                     726 	.db #0x05	; 5
      0002B3 05                     727 	.db #0x05	; 5
      0002B4 05                     728 	.db #0x05	; 5
      0002B5 05                     729 	.db #0x05	; 5
      0002B6 03                     730 	.db #0x03	; 3
      0002B7 03                     731 	.db #0x03	; 3
      0002B8 03                     732 	.db #0x03	; 3
      0002B9 03                     733 	.db #0x03	; 3
      0002BA 03                     734 	.db #0x03	; 3
      0002BB 03                     735 	.db #0x03	; 3
      0002BC 03                     736 	.db #0x03	; 3
      0002BD 03                     737 	.db #0x03	; 3
      0002BE 03                     738 	.db #0x03	; 3
      0002BF 03                     739 	.db #0x03	; 3
      0002C0 00                     740 	.db #0x00	; 0
      0002C1 00                     741 	.db #0x00	; 0
      0002C2 06                     742 	.db #0x06	; 6
      0002C3 06                     743 	.db #0x06	; 6
      0002C4 06                     744 	.db #0x06	; 6
      0002C5 06                     745 	.db #0x06	; 6
      0002C6 02                     746 	.db #0x02	; 2
      0002C7 02                     747 	.db #0x02	; 2
      0002C8 02                     748 	.db #0x02	; 2
      0002C9 02                     749 	.db #0x02	; 2
      0002CA 03                     750 	.db #0x03	; 3
      0002CB 03                     751 	.db #0x03	; 3
      0002CC 03                     752 	.db #0x03	; 3
      0002CD 03                     753 	.db #0x03	; 3
      0002CE 01                     754 	.db #0x01	; 1
      0002CF 01                     755 	.db #0x01	; 1
      0002D0 01                     756 	.db #0x01	; 1
      0002D1 01                     757 	.db #0x01	; 1
      0002D2 03                     758 	.db #0x03	; 3
      0002D3 03                     759 	.db #0x03	; 3
      0002D4 03                     760 	.db #0x03	; 3
      0002D5 03                     761 	.db #0x03	; 3
      0002D6 14                     762 	.db #0x14	; 20
      0002D7 14                     763 	.db #0x14	; 20
      0002D8 14                     764 	.db #0x14	; 20
      0002D9 14                     765 	.db #0x14	; 20
      0002DA 14                     766 	.db #0x14	; 20
      0002DB 14                     767 	.db #0x14	; 20
      0002DC 14                     768 	.db #0x14	; 20
      0002DD 14                     769 	.db #0x14	; 20
      0002DE 14                     770 	.db #0x14	; 20
      0002DF 14                     771 	.db #0x14	; 20
      0002E0 00                     772 	.db #0x00	; 0
      0002E1 00                     773 	.db #0x00	; 0
      0002E2 03                     774 	.db #0x03	; 3
      0002E3 03                     775 	.db #0x03	; 3
      0002E4 03                     776 	.db #0x03	; 3
      0002E5 03                     777 	.db #0x03	; 3
      0002E6 02                     778 	.db #0x02	; 2
      0002E7 02                     779 	.db #0x02	; 2
      0002E8 02                     780 	.db #0x02	; 2
      0002E9 02                     781 	.db #0x02	; 2
      0002EA 02                     782 	.db #0x02	; 2
      0002EB 02                     783 	.db #0x02	; 2
      0002EC 02                     784 	.db #0x02	; 2
      0002ED 02                     785 	.db #0x02	; 2
      0002EE 02                     786 	.db #0x02	; 2
      0002EF 02                     787 	.db #0x02	; 2
      0002F0 00                     788 	.db #0x00	; 0
      0002F1 00                     789 	.db #0x00	; 0
      0002F2 00                     790 	.db #0x00	; 0
      0002F3 00                     791 	.db #0x00	; 0
      0002F4 00                     792 	.db #0x00	; 0
      0002F5 00                     793 	.db #0x00	; 0
      0002F6 01                     794 	.db #0x01	; 1
      0002F7 01                     795 	.db #0x01	; 1
      0002F8 02                     796 	.db #0x02	; 2
      0002F9 02                     797 	.db #0x02	; 2
      0002FA 02                     798 	.db #0x02	; 2
      0002FB 02                     799 	.db #0x02	; 2
      0002FC 02                     800 	.db #0x02	; 2
      0002FD 02                     801 	.db #0x02	; 2
      0002FE 01                     802 	.db #0x01	; 1
      0002FF 01                     803 	.db #0x01	; 1
      000300 02                     804 	.db #0x02	; 2
      000301 02                     805 	.db #0x02	; 2
      000302 05                     806 	.db #0x05	; 5
      000303 05                     807 	.db #0x05	; 5
      000304 05                     808 	.db #0x05	; 5
      000305 05                     809 	.db #0x05	; 5
      000306 03                     810 	.db #0x03	; 3
      000307 03                     811 	.db #0x03	; 3
      000308 03                     812 	.db #0x03	; 3
      000309 03                     813 	.db #0x03	; 3
      00030A 03                     814 	.db #0x03	; 3
      00030B 03                     815 	.db #0x03	; 3
      00030C 03                     816 	.db #0x03	; 3
      00030D 03                     817 	.db #0x03	; 3
      00030E 03                     818 	.db #0x03	; 3
      00030F 03                     819 	.db #0x03	; 3
      000310 00                     820 	.db #0x00	; 0
      000311 00                     821 	.db #0x00	; 0
      000312 00                     822 	.db #0x00	; 0
      000313 00                     823 	.db #0x00	; 0
      000314 00                     824 	.db #0x00	; 0
      000315 00                     825 	.db #0x00	; 0
      000316 01                     826 	.db #0x01	; 1
      000317 01                     827 	.db #0x01	; 1
      000318 02                     828 	.db #0x02	; 2
      000319 02                     829 	.db #0x02	; 2
      00031A 02                     830 	.db #0x02	; 2
      00031B 02                     831 	.db #0x02	; 2
      00031C 02                     832 	.db #0x02	; 2
      00031D 02                     833 	.db #0x02	; 2
      00031E 01                     834 	.db #0x01	; 1
      00031F 01                     835 	.db #0x01	; 1
      000320 02                     836 	.db #0x02	; 2
      000321 02                     837 	.db #0x02	; 2
      000322 05                     838 	.db #0x05	; 5
      000323 05                     839 	.db #0x05	; 5
      000324 05                     840 	.db #0x05	; 5
      000325 05                     841 	.db #0x05	; 5
      000326 01                     842 	.db #0x01	; 1
      000327 01                     843 	.db #0x01	; 1
      000328 01                     844 	.db #0x01	; 1
      000329 01                     845 	.db #0x01	; 1
      00032A 01                     846 	.db #0x01	; 1
      00032B 01                     847 	.db #0x01	; 1
      00032C 01                     848 	.db #0x01	; 1
      00032D 01                     849 	.db #0x01	; 1
      00032E 01                     850 	.db #0x01	; 1
      00032F 01                     851 	.db #0x01	; 1
      000330 00                     852 	.db #0x00	; 0
      000331 00                     853 	.db #0x00	; 0
      000332 05                     854 	.db #0x05	; 5
      000333 05                     855 	.db #0x05	; 5
      000334 05                     856 	.db #0x05	; 5
      000335 05                     857 	.db #0x05	; 5
      000336 03                     858 	.db #0x03	; 3
      000337 03                     859 	.db #0x03	; 3
      000338 03                     860 	.db #0x03	; 3
      000339 03                     861 	.db #0x03	; 3
      00033A 03                     862 	.db #0x03	; 3
      00033B 03                     863 	.db #0x03	; 3
      00033C 03                     864 	.db #0x03	; 3
      00033D 03                     865 	.db #0x03	; 3
      00033E 03                     866 	.db #0x03	; 3
      00033F 03                     867 	.db #0x03	; 3
      000340 00                     868 	.db #0x00	; 0
      000341 00                     869 	.db #0x00	; 0
      000342 06                     870 	.db #0x06	; 6
      000343 06                     871 	.db #0x06	; 6
      000344 06                     872 	.db #0x06	; 6
      000345 06                     873 	.db #0x06	; 6
      000346 02                     874 	.db #0x02	; 2
      000347 02                     875 	.db #0x02	; 2
      000348 02                     876 	.db #0x02	; 2
      000349 02                     877 	.db #0x02	; 2
      00034A 03                     878 	.db #0x03	; 3
      00034B 03                     879 	.db #0x03	; 3
      00034C 03                     880 	.db #0x03	; 3
      00034D 03                     881 	.db #0x03	; 3
      00034E 01                     882 	.db #0x01	; 1
      00034F 01                     883 	.db #0x01	; 1
      000350 01                     884 	.db #0x01	; 1
      000351 01                     885 	.db #0x01	; 1
      000352 03                     886 	.db #0x03	; 3
      000353 03                     887 	.db #0x03	; 3
      000354 03                     888 	.db #0x03	; 3
      000355 03                     889 	.db #0x03	; 3
      000356 14                     890 	.db #0x14	; 20
      000357 14                     891 	.db #0x14	; 20
      000358 14                     892 	.db #0x14	; 20
      000359 14                     893 	.db #0x14	; 20
      00035A 14                     894 	.db #0x14	; 20
      00035B 14                     895 	.db #0x14	; 20
      00035C 14                     896 	.db #0x14	; 20
      00035D 14                     897 	.db #0x14	; 20
      00035E 14                     898 	.db #0x14	; 20
      00035F 14                     899 	.db #0x14	; 20
      000360 00                     900 	.db #0x00	; 0
      000361 00                     901 	.db #0x00	; 0
      000362 00                     902 	.db #0x00	; 0
      000363 00                     903 	.db #0x00	; 0
      000364 01                     904 	.db #0x01	; 1
      000365 01                     905 	.db #0x01	; 1
      000366 01                     906 	.db #0x01	; 1
      000367 01                     907 	.db #0x01	; 1
      000368 05                     908 	.db #0x05	; 5
      000369 05                     909 	.db #0x05	; 5
      00036A 03                     910 	.db #0x03	; 3
      00036B 03                     911 	.db #0x03	; 3
      00036C 02                     912 	.db #0x02	; 2
      00036D 02                     913 	.db #0x02	; 2
      00036E 01                     914 	.db #0x01	; 1
      00036F 01                     915 	.db #0x01	; 1
      000370 05                     916 	.db #0x05	; 5
      000371 05                     917 	.db #0x05	; 5
      000372 15                     918 	.db #0x15	; 21
      000373 15                     919 	.db #0x15	; 21
      000374 15                     920 	.db #0x15	; 21
      000375 15                     921 	.db #0x15	; 21
      000376 01                     922 	.db #0x01	; 1
      000377 01                     923 	.db #0x01	; 1
      000378 01                     924 	.db #0x01	; 1
      000379 01                     925 	.db #0x01	; 1
      00037A 01                     926 	.db #0x01	; 1
      00037B 01                     927 	.db #0x01	; 1
      00037C 00                     928 	.db #0x00	; 0
      00037D 00                     929 	.db #0x00	; 0
      00037E 03                     930 	.db #0x03	; 3
      00037F 03                     931 	.db #0x03	; 3
      000380 04                     932 	.db #0x04	; 4
      000381 04                     933 	.db #0x04	; 4
      000382 04                     934 	.db #0x04	; 4
      000383 03                     935 	.db #0x03	; 3
      000384 03                     936 	.db #0x03	; 3
      000385 03                     937 	.db #0x03	; 3
      000386 15                     938 	.db #0x15	; 21
      000387 15                     939 	.db #0x15	; 21
      000388 15                     940 	.db #0x15	; 21
      000389 15                     941 	.db #0x15	; 21
      00038A 15                     942 	.db #0x15	; 21
      00038B 15                     943 	.db #0x15	; 21
      00038C 00                     944 	.db #0x00	; 0
      00038D 00                     945 	.db #0x00	; 0
      00038E 03                     946 	.db #0x03	; 3
      00038F 03                     947 	.db #0x03	; 3
      000390 04                     948 	.db #0x04	; 4
      000391 04                     949 	.db #0x04	; 4
      000392 04                     950 	.db #0x04	; 4
      000393 03                     951 	.db #0x03	; 3
      000394 03                     952 	.db #0x03	; 3
      000395 03                     953 	.db #0x03	; 3
      000396 07                     954 	.db #0x07	; 7
      000397 07                     955 	.db #0x07	; 7
      000398 07                     956 	.db #0x07	; 7
      000399 07                     957 	.db #0x07	; 7
      00039A 07                     958 	.db #0x07	; 7
      00039B 07                     959 	.db #0x07	; 7
      00039C 00                     960 	.db #0x00	; 0
      00039D 00                     961 	.db #0x00	; 0
      00039E 06                     962 	.db #0x06	; 6
      00039F 06                     963 	.db #0x06	; 6
      0003A0 07                     964 	.db #0x07	; 7
      0003A1 07                     965 	.db #0x07	; 7
      0003A2 08                     966 	.db #0x08	; 8
      0003A3 08                     967 	.db #0x08	; 8
      0003A4 08                     968 	.db #0x08	; 8
      0003A5 08                     969 	.db #0x08	; 8
      0003A6 02                     970 	.db #0x02	; 2
      0003A7 02                     971 	.db #0x02	; 2
      0003A8 03                     972 	.db #0x03	; 3
      0003A9 03                     973 	.db #0x03	; 3
      0003AA 02                     974 	.db #0x02	; 2
      0003AB 02                     975 	.db #0x02	; 2
      0003AC 02                     976 	.db #0x02	; 2
      0003AD 02                     977 	.db #0x02	; 2
      0003AE 02                     978 	.db #0x02	; 2
      0003AF 02                     979 	.db #0x02	; 2
      0003B0 00                     980 	.db #0x00	; 0
      0003B1 00                     981 	.db #0x00	; 0
      0003B2 00                     982 	.db #0x00	; 0
      0003B3 00                     983 	.db #0x00	; 0
      0003B4 06                     984 	.db #0x06	; 6
      0003B5 06                     985 	.db #0x06	; 6
      0003B6 07                     986 	.db #0x07	; 7
      0003B7 07                     987 	.db #0x07	; 7
      0003B8 08                     988 	.db #0x08	; 8
      0003B9 08                     989 	.db #0x08	; 8
      0003BA 06                     990 	.db #0x06	; 6
      0003BB 06                     991 	.db #0x06	; 6
      0003BC 03                     992 	.db #0x03	; 3
      0003BD 03                     993 	.db #0x03	; 3
      0003BE 03                     994 	.db #0x03	; 3
      0003BF 03                     995 	.db #0x03	; 3
      0003C0 04                     996 	.db #0x04	; 4
      0003C1 04                     997 	.db #0x04	; 4
      0003C2 08                     998 	.db #0x08	; 8
      0003C3 08                     999 	.db #0x08	; 8
      0003C4 08                    1000 	.db #0x08	; 8
      0003C5 08                    1001 	.db #0x08	; 8
      0003C6 08                    1002 	.db #0x08	; 8
      0003C7 08                    1003 	.db #0x08	; 8
      0003C8 08                    1004 	.db #0x08	; 8
      0003C9 08                    1005 	.db #0x08	; 8
      0003CA 08                    1006 	.db #0x08	; 8
      0003CB 08                    1007 	.db #0x08	; 8
      0003CC 05                    1008 	.db #0x05	; 5
      0003CD 05                    1009 	.db #0x05	; 5
      0003CE 03                    1010 	.db #0x03	; 3
      0003CF 03                    1011 	.db #0x03	; 3
      0003D0 05                    1012 	.db #0x05	; 5
      0003D1 05                    1013 	.db #0x05	; 5
      0003D2 08                    1014 	.db #0x08	; 8
      0003D3 08                    1015 	.db #0x08	; 8
      0003D4 08                    1016 	.db #0x08	; 8
      0003D5 08                    1017 	.db #0x08	; 8
      0003D6 08                    1018 	.db #0x08	; 8
      0003D7 08                    1019 	.db #0x08	; 8
      0003D8 08                    1020 	.db #0x08	; 8
      0003D9 08                    1021 	.db #0x08	; 8
      0003DA 08                    1022 	.db #0x08	; 8
      0003DB 08                    1023 	.db #0x08	; 8
      0003DC 08                    1024 	.db #0x08	; 8
      0003DD 08                    1025 	.db #0x08	; 8
      0003DE 06                    1026 	.db #0x06	; 6
      0003DF 06                    1027 	.db #0x06	; 6
      0003E0 08                    1028 	.db #0x08	; 8
      0003E1 08                    1029 	.db #0x08	; 8
      0003E2 0A                    1030 	.db #0x0a	; 10
      0003E3 0A                    1031 	.db #0x0a	; 10
      0003E4 0A                    1032 	.db #0x0a	; 10
      0003E5 0A                    1033 	.db #0x0a	; 10
      0003E6 0A                    1034 	.db #0x0a	; 10
      0003E7 0A                    1035 	.db #0x0a	; 10
      0003E8 0A                    1036 	.db #0x0a	; 10
      0003E9 0A                    1037 	.db #0x0a	; 10
      0003EA 09                    1038 	.db #0x09	; 9
      0003EB 09                    1039 	.db #0x09	; 9
      0003EC 09                    1040 	.db #0x09	; 9
      0003ED 09                    1041 	.db #0x09	; 9
      0003EE 09                    1042 	.db #0x09	; 9
      0003EF 09                    1043 	.db #0x09	; 9
      0003F0 09                    1044 	.db #0x09	; 9
      0003F1 09                    1045 	.db #0x09	; 9
      0003F2 09                    1046 	.db #0x09	; 9
      0003F3 09                    1047 	.db #0x09	; 9
      0003F4 09                    1048 	.db #0x09	; 9
      0003F5 09                    1049 	.db #0x09	; 9
      0003F6 09                    1050 	.db #0x09	; 9
      0003F7 09                    1051 	.db #0x09	; 9
      0003F8 00                    1052 	.db #0x00	; 0
      0003F9 00                    1053 	.db #0x00	; 0
      0003FA 00                    1054 	.db #0x00	; 0
      0003FB 00                    1055 	.db #0x00	; 0
      0003FC 00                    1056 	.db #0x00	; 0
      0003FD 00                    1057 	.db #0x00	; 0
      0003FE 09                    1058 	.db #0x09	; 9
      0003FF 09                    1059 	.db #0x09	; 9
      000400 09                    1060 	.db #0x09	; 9
      000401 09                    1061 	.db #0x09	; 9
      000402 08                    1062 	.db #0x08	; 8
      000403 08                    1063 	.db #0x08	; 8
      000404 07                    1064 	.db #0x07	; 7
      000405 07                    1065 	.db #0x07	; 7
      000406 08                    1066 	.db #0x08	; 8
      000407 08                    1067 	.db #0x08	; 8
      000408 08                    1068 	.db #0x08	; 8
      000409 08                    1069 	.db #0x08	; 8
      00040A 03                    1070 	.db #0x03	; 3
      00040B 03                    1071 	.db #0x03	; 3
      00040C 03                    1072 	.db #0x03	; 3
      00040D 03                    1073 	.db #0x03	; 3
      00040E 05                    1074 	.db #0x05	; 5
      00040F 05                    1075 	.db #0x05	; 5
      000410 05                    1076 	.db #0x05	; 5
      000411 05                    1077 	.db #0x05	; 5
      000412 09                    1078 	.db #0x09	; 9
      000413 09                    1079 	.db #0x09	; 9
      000414 09                    1080 	.db #0x09	; 9
      000415 09                    1081 	.db #0x09	; 9
      000416 09                    1082 	.db #0x09	; 9
      000417 09                    1083 	.db #0x09	; 9
      000418 09                    1084 	.db #0x09	; 9
      000419 09                    1085 	.db #0x09	; 9
      00041A 09                    1086 	.db #0x09	; 9
      00041B 09                    1087 	.db #0x09	; 9
      00041C 00                    1088 	.db #0x00	; 0
      00041D 00                    1089 	.db #0x00	; 0
      00041E 09                    1090 	.db #0x09	; 9
      00041F 09                    1091 	.db #0x09	; 9
      000420 09                    1092 	.db #0x09	; 9
      000421 09                    1093 	.db #0x09	; 9
      000422 08                    1094 	.db #0x08	; 8
      000423 08                    1095 	.db #0x08	; 8
      000424 07                    1096 	.db #0x07	; 7
      000425 07                    1097 	.db #0x07	; 7
      000426 08                    1098 	.db #0x08	; 8
      000427 08                    1099 	.db #0x08	; 8
      000428 08                    1100 	.db #0x08	; 8
      000429 08                    1101 	.db #0x08	; 8
      00042A 03                    1102 	.db #0x03	; 3
      00042B 03                    1103 	.db #0x03	; 3
      00042C 03                    1104 	.db #0x03	; 3
      00042D 03                    1105 	.db #0x03	; 3
      00042E 05                    1106 	.db #0x05	; 5
      00042F 05                    1107 	.db #0x05	; 5
      000430 05                    1108 	.db #0x05	; 5
      000431 05                    1109 	.db #0x05	; 5
      000432 09                    1110 	.db #0x09	; 9
      000433 09                    1111 	.db #0x09	; 9
      000434 09                    1112 	.db #0x09	; 9
      000435 09                    1113 	.db #0x09	; 9
      000436 09                    1114 	.db #0x09	; 9
      000437 09                    1115 	.db #0x09	; 9
      000438 09                    1116 	.db #0x09	; 9
      000439 09                    1117 	.db #0x09	; 9
      00043A 09                    1118 	.db #0x09	; 9
      00043B 09                    1119 	.db #0x09	; 9
      00043C 00                    1120 	.db #0x00	; 0
      00043D 00                    1121 	.db #0x00	; 0
      00043E 08                    1122 	.db #0x08	; 8
      00043F 08                    1123 	.db #0x08	; 8
      000440 08                    1124 	.db #0x08	; 8
      000441 08                    1125 	.db #0x08	; 8
      000442 09                    1126 	.db #0x09	; 9
      000443 09                    1127 	.db #0x09	; 9
      000444 08                    1128 	.db #0x08	; 8
      000445 08                    1129 	.db #0x08	; 8
      000446 0A                    1130 	.db #0x0a	; 10
      000447 0A                    1131 	.db #0x0a	; 10
      000448 0A                    1132 	.db #0x0a	; 10
      000449 0A                    1133 	.db #0x0a	; 10
      00044A 0A                    1134 	.db #0x0a	; 10
      00044B 0A                    1135 	.db #0x0a	; 10
      00044C 0A                    1136 	.db #0x0a	; 10
      00044D 0A                    1137 	.db #0x0a	; 10
      00044E 0A                    1138 	.db #0x0a	; 10
      00044F 0A                    1139 	.db #0x0a	; 10
      000450 00                    1140 	.db #0x00	; 0
      000451 00                    1141 	.db #0x00	; 0
      000452 0B                    1142 	.db #0x0b	; 11
      000453 0B                    1143 	.db #0x0b	; 11
      000454 0A                    1144 	.db #0x0a	; 10
      000455 0A                    1145 	.db #0x0a	; 10
      000456 07                    1146 	.db #0x07	; 7
      000457 07                    1147 	.db #0x07	; 7
      000458 07                    1148 	.db #0x07	; 7
      000459 07                    1149 	.db #0x07	; 7
      00045A 07                    1150 	.db #0x07	; 7
      00045B 07                    1151 	.db #0x07	; 7
      00045C 00                    1152 	.db #0x00	; 0
      00045D 00                    1153 	.db #0x00	; 0
      00045E 08                    1154 	.db #0x08	; 8
      00045F 08                    1155 	.db #0x08	; 8
      000460 08                    1156 	.db #0x08	; 8
      000461 08                    1157 	.db #0x08	; 8
      000462 09                    1158 	.db #0x09	; 9
      000463 09                    1159 	.db #0x09	; 9
      000464 08                    1160 	.db #0x08	; 8
      000465 08                    1161 	.db #0x08	; 8
      000466 0A                    1162 	.db #0x0a	; 10
      000467 0A                    1163 	.db #0x0a	; 10
      000468 09                    1164 	.db #0x09	; 9
      000469 0A                    1165 	.db #0x0a	; 10
      00046A 0A                    1166 	.db #0x0a	; 10
      00046B 0A                    1167 	.db #0x0a	; 10
      00046C 0A                    1168 	.db #0x0a	; 10
      00046D 0A                    1169 	.db #0x0a	; 10
      00046E 0A                    1170 	.db #0x0a	; 10
      00046F 0A                    1171 	.db #0x0a	; 10
      000470 00                    1172 	.db #0x00	; 0
      000471 00                    1173 	.db #0x00	; 0
      000472 06                    1174 	.db #0x06	; 6
      000473 06                    1175 	.db #0x06	; 6
      000474 0A                    1176 	.db #0x0a	; 10
      000475 0A                    1177 	.db #0x0a	; 10
      000476 0A                    1178 	.db #0x0a	; 10
      000477 0A                    1179 	.db #0x0a	; 10
      000478 09                    1180 	.db #0x09	; 9
      000479 09                    1181 	.db #0x09	; 9
      00047A 09                    1182 	.db #0x09	; 9
      00047B 09                    1183 	.db #0x09	; 9
      00047C 00                    1184 	.db #0x00	; 0
      00047D 00                    1185 	.db #0x00	; 0
      00047E 09                    1186 	.db #0x09	; 9
      00047F 09                    1187 	.db #0x09	; 9
      000480 09                    1188 	.db #0x09	; 9
      000481 09                    1189 	.db #0x09	; 9
      000482 08                    1190 	.db #0x08	; 8
      000483 08                    1191 	.db #0x08	; 8
      000484 07                    1192 	.db #0x07	; 7
      000485 07                    1193 	.db #0x07	; 7
      000486 08                    1194 	.db #0x08	; 8
      000487 08                    1195 	.db #0x08	; 8
      000488 08                    1196 	.db #0x08	; 8
      000489 08                    1197 	.db #0x08	; 8
      00048A 03                    1198 	.db #0x03	; 3
      00048B 03                    1199 	.db #0x03	; 3
      00048C 03                    1200 	.db #0x03	; 3
      00048D 03                    1201 	.db #0x03	; 3
      00048E 05                    1202 	.db #0x05	; 5
      00048F 05                    1203 	.db #0x05	; 5
      000490 05                    1204 	.db #0x05	; 5
      000491 05                    1205 	.db #0x05	; 5
      000492 09                    1206 	.db #0x09	; 9
      000493 09                    1207 	.db #0x09	; 9
      000494 09                    1208 	.db #0x09	; 9
      000495 09                    1209 	.db #0x09	; 9
      000496 09                    1210 	.db #0x09	; 9
      000497 09                    1211 	.db #0x09	; 9
      000498 09                    1212 	.db #0x09	; 9
      000499 09                    1213 	.db #0x09	; 9
      00049A 08                    1214 	.db #0x08	; 8
      00049B 08                    1215 	.db #0x08	; 8
      00049C 00                    1216 	.db #0x00	; 0
      00049D 00                    1217 	.db #0x00	; 0
      00049E 09                    1218 	.db #0x09	; 9
      00049F 09                    1219 	.db #0x09	; 9
      0004A0 09                    1220 	.db #0x09	; 9
      0004A1 09                    1221 	.db #0x09	; 9
      0004A2 08                    1222 	.db #0x08	; 8
      0004A3 08                    1223 	.db #0x08	; 8
      0004A4 07                    1224 	.db #0x07	; 7
      0004A5 07                    1225 	.db #0x07	; 7
      0004A6 08                    1226 	.db #0x08	; 8
      0004A7 08                    1227 	.db #0x08	; 8
      0004A8 08                    1228 	.db #0x08	; 8
      0004A9 08                    1229 	.db #0x08	; 8
      0004AA 03                    1230 	.db #0x03	; 3
      0004AB 03                    1231 	.db #0x03	; 3
      0004AC 03                    1232 	.db #0x03	; 3
      0004AD 03                    1233 	.db #0x03	; 3
      0004AE 05                    1234 	.db #0x05	; 5
      0004AF 05                    1235 	.db #0x05	; 5
      0004B0 05                    1236 	.db #0x05	; 5
      0004B1 05                    1237 	.db #0x05	; 5
      0004B2 09                    1238 	.db #0x09	; 9
      0004B3 09                    1239 	.db #0x09	; 9
      0004B4 09                    1240 	.db #0x09	; 9
      0004B5 09                    1241 	.db #0x09	; 9
      0004B6 09                    1242 	.db #0x09	; 9
      0004B7 09                    1243 	.db #0x09	; 9
      0004B8 09                    1244 	.db #0x09	; 9
      0004B9 09                    1245 	.db #0x09	; 9
      0004BA 09                    1246 	.db #0x09	; 9
      0004BB 09                    1247 	.db #0x09	; 9
      0004BC 00                    1248 	.db #0x00	; 0
      0004BD 00                    1249 	.db #0x00	; 0
      0004BE 08                    1250 	.db #0x08	; 8
      0004BF 08                    1251 	.db #0x08	; 8
      0004C0 08                    1252 	.db #0x08	; 8
      0004C1 08                    1253 	.db #0x08	; 8
      0004C2 09                    1254 	.db #0x09	; 9
      0004C3 09                    1255 	.db #0x09	; 9
      0004C4 08                    1256 	.db #0x08	; 8
      0004C5 08                    1257 	.db #0x08	; 8
      0004C6 0A                    1258 	.db #0x0a	; 10
      0004C7 0A                    1259 	.db #0x0a	; 10
      0004C8 0A                    1260 	.db #0x0a	; 10
      0004C9 0A                    1261 	.db #0x0a	; 10
      0004CA 0A                    1262 	.db #0x0a	; 10
      0004CB 0A                    1263 	.db #0x0a	; 10
      0004CC 0A                    1264 	.db #0x0a	; 10
      0004CD 0A                    1265 	.db #0x0a	; 10
      0004CE 0A                    1266 	.db #0x0a	; 10
      0004CF 0A                    1267 	.db #0x0a	; 10
      0004D0 00                    1268 	.db #0x00	; 0
      0004D1 00                    1269 	.db #0x00	; 0
      0004D2 0B                    1270 	.db #0x0b	; 11
      0004D3 0B                    1271 	.db #0x0b	; 11
      0004D4 0A                    1272 	.db #0x0a	; 10
      0004D5 0A                    1273 	.db #0x0a	; 10
      0004D6 08                    1274 	.db #0x08	; 8
      0004D7 08                    1275 	.db #0x08	; 8
      0004D8 08                    1276 	.db #0x08	; 8
      0004D9 08                    1277 	.db #0x08	; 8
      0004DA 08                    1278 	.db #0x08	; 8
      0004DB 08                    1279 	.db #0x08	; 8
      0004DC 00                    1280 	.db #0x00	; 0
      0004DD 00                    1281 	.db #0x00	; 0
      0004DE 08                    1282 	.db #0x08	; 8
      0004DF 08                    1283 	.db #0x08	; 8
      0004E0 08                    1284 	.db #0x08	; 8
      0004E1 08                    1285 	.db #0x08	; 8
      0004E2 09                    1286 	.db #0x09	; 9
      0004E3 09                    1287 	.db #0x09	; 9
      0004E4 08                    1288 	.db #0x08	; 8
      0004E5 08                    1289 	.db #0x08	; 8
      0004E6 0A                    1290 	.db #0x0a	; 10
      0004E7 0A                    1291 	.db #0x0a	; 10
      0004E8 0A                    1292 	.db #0x0a	; 10
      0004E9 0A                    1293 	.db #0x0a	; 10
      0004EA 0A                    1294 	.db #0x0a	; 10
      0004EB 0A                    1295 	.db #0x0a	; 10
      0004EC 0A                    1296 	.db #0x0a	; 10
      0004ED 0A                    1297 	.db #0x0a	; 10
      0004EE 0A                    1298 	.db #0x0a	; 10
      0004EF 0A                    1299 	.db #0x0a	; 10
      0004F0 00                    1300 	.db #0x00	; 0
      0004F1 00                    1301 	.db #0x00	; 0
      0004F2 06                    1302 	.db #0x06	; 6
      0004F3 06                    1303 	.db #0x06	; 6
      0004F4 0A                    1304 	.db #0x0a	; 10
      0004F5 0A                    1305 	.db #0x0a	; 10
      0004F6 0A                    1306 	.db #0x0a	; 10
      0004F7 0A                    1307 	.db #0x0a	; 10
      0004F8 09                    1308 	.db #0x09	; 9
      0004F9 09                    1309 	.db #0x09	; 9
      0004FA 09                    1310 	.db #0x09	; 9
      0004FB 09                    1311 	.db #0x09	; 9
      0004FC 07                    1312 	.db #0x07	; 7
      0004FD 07                    1313 	.db #0x07	; 7
      0004FE 07                    1314 	.db #0x07	; 7
      0004FF 07                    1315 	.db #0x07	; 7
      000500 07                    1316 	.db #0x07	; 7
      000501 07                    1317 	.db #0x07	; 7
      000502 08                    1318 	.db #0x08	; 8
      000503 08                    1319 	.db #0x08	; 8
      000504 08                    1320 	.db #0x08	; 8
      000505 08                    1321 	.db #0x08	; 8
      000506 08                    1322 	.db #0x08	; 8
      000507 08                    1323 	.db #0x08	; 8
      000508 08                    1324 	.db #0x08	; 8
      000509 08                    1325 	.db #0x08	; 8
      00050A 08                    1326 	.db #0x08	; 8
      00050B 08                    1327 	.db #0x08	; 8
      00050C 08                    1328 	.db #0x08	; 8
                                   1329 	.area CSEG    (CODE)
                                   1330 	.area XINIT   (CODE)
                                   1331 	.area CABS    (ABS,CODE)
