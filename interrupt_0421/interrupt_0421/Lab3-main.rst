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
                                     12 	.globl _check_keypad
                                     13 	.globl _ext0_isr
                                     14 	.globl _timer0_isr
                                     15 	.globl _KeyPad4x4
                                     16 	.globl _LED_Display
                                     17 	.globl _CY
                                     18 	.globl _AC
                                     19 	.globl _F0
                                     20 	.globl _RS1
                                     21 	.globl _RS0
                                     22 	.globl _OV
                                     23 	.globl _F1
                                     24 	.globl _P
                                     25 	.globl _PS
                                     26 	.globl _PT1
                                     27 	.globl _PX1
                                     28 	.globl _PT0
                                     29 	.globl _PX0
                                     30 	.globl _RD
                                     31 	.globl _WR
                                     32 	.globl _T1
                                     33 	.globl _T0
                                     34 	.globl _INT1
                                     35 	.globl _INT0
                                     36 	.globl _TXD
                                     37 	.globl _RXD
                                     38 	.globl _P3_7
                                     39 	.globl _P3_6
                                     40 	.globl _P3_5
                                     41 	.globl _P3_4
                                     42 	.globl _P3_3
                                     43 	.globl _P3_2
                                     44 	.globl _P3_1
                                     45 	.globl _P3_0
                                     46 	.globl _EA
                                     47 	.globl _ES
                                     48 	.globl _ET1
                                     49 	.globl _EX1
                                     50 	.globl _ET0
                                     51 	.globl _EX0
                                     52 	.globl _P2_7
                                     53 	.globl _P2_6
                                     54 	.globl _P2_5
                                     55 	.globl _P2_4
                                     56 	.globl _P2_3
                                     57 	.globl _P2_2
                                     58 	.globl _P2_1
                                     59 	.globl _P2_0
                                     60 	.globl _SM0
                                     61 	.globl _SM1
                                     62 	.globl _SM2
                                     63 	.globl _REN
                                     64 	.globl _TB8
                                     65 	.globl _RB8
                                     66 	.globl _TI
                                     67 	.globl _RI
                                     68 	.globl _P1_7
                                     69 	.globl _P1_6
                                     70 	.globl _P1_5
                                     71 	.globl _P1_4
                                     72 	.globl _P1_3
                                     73 	.globl _P1_2
                                     74 	.globl _P1_1
                                     75 	.globl _P1_0
                                     76 	.globl _TF1
                                     77 	.globl _TR1
                                     78 	.globl _TF0
                                     79 	.globl _TR0
                                     80 	.globl _IE1
                                     81 	.globl _IT1
                                     82 	.globl _IE0
                                     83 	.globl _IT0
                                     84 	.globl _P0_7
                                     85 	.globl _P0_6
                                     86 	.globl _P0_5
                                     87 	.globl _P0_4
                                     88 	.globl _P0_3
                                     89 	.globl _P0_2
                                     90 	.globl _P0_1
                                     91 	.globl _P0_0
                                     92 	.globl _B
                                     93 	.globl _ACC
                                     94 	.globl _PSW
                                     95 	.globl _IP
                                     96 	.globl _P3
                                     97 	.globl _IE
                                     98 	.globl _P2
                                     99 	.globl _SBUF
                                    100 	.globl _SCON
                                    101 	.globl _P1
                                    102 	.globl _TH1
                                    103 	.globl _TH0
                                    104 	.globl _TL1
                                    105 	.globl _TL0
                                    106 	.globl _TMOD
                                    107 	.globl _TCON
                                    108 	.globl _PCON
                                    109 	.globl _DPH
                                    110 	.globl _DPL
                                    111 	.globl _SP
                                    112 	.globl _P0
                                    113 	.globl _keypad_check
                                    114 	.globl _ov
                                    115 	.globl _value
                                    116 	.globl _display
                                    117 	.globl _j
                                    118 	.globl _i
                                    119 ;--------------------------------------------------------
                                    120 ; special function registers
                                    121 ;--------------------------------------------------------
                                    122 	.area RSEG    (ABS,DATA)
      000000                        123 	.org 0x0000
                           000080   124 _P0	=	0x0080
                           000081   125 _SP	=	0x0081
                           000082   126 _DPL	=	0x0082
                           000083   127 _DPH	=	0x0083
                           000087   128 _PCON	=	0x0087
                           000088   129 _TCON	=	0x0088
                           000089   130 _TMOD	=	0x0089
                           00008A   131 _TL0	=	0x008a
                           00008B   132 _TL1	=	0x008b
                           00008C   133 _TH0	=	0x008c
                           00008D   134 _TH1	=	0x008d
                           000090   135 _P1	=	0x0090
                           000098   136 _SCON	=	0x0098
                           000099   137 _SBUF	=	0x0099
                           0000A0   138 _P2	=	0x00a0
                           0000A8   139 _IE	=	0x00a8
                           0000B0   140 _P3	=	0x00b0
                           0000B8   141 _IP	=	0x00b8
                           0000D0   142 _PSW	=	0x00d0
                           0000E0   143 _ACC	=	0x00e0
                           0000F0   144 _B	=	0x00f0
                                    145 ;--------------------------------------------------------
                                    146 ; special function bits
                                    147 ;--------------------------------------------------------
                                    148 	.area RSEG    (ABS,DATA)
      000000                        149 	.org 0x0000
                           000080   150 _P0_0	=	0x0080
                           000081   151 _P0_1	=	0x0081
                           000082   152 _P0_2	=	0x0082
                           000083   153 _P0_3	=	0x0083
                           000084   154 _P0_4	=	0x0084
                           000085   155 _P0_5	=	0x0085
                           000086   156 _P0_6	=	0x0086
                           000087   157 _P0_7	=	0x0087
                           000088   158 _IT0	=	0x0088
                           000089   159 _IE0	=	0x0089
                           00008A   160 _IT1	=	0x008a
                           00008B   161 _IE1	=	0x008b
                           00008C   162 _TR0	=	0x008c
                           00008D   163 _TF0	=	0x008d
                           00008E   164 _TR1	=	0x008e
                           00008F   165 _TF1	=	0x008f
                           000090   166 _P1_0	=	0x0090
                           000091   167 _P1_1	=	0x0091
                           000092   168 _P1_2	=	0x0092
                           000093   169 _P1_3	=	0x0093
                           000094   170 _P1_4	=	0x0094
                           000095   171 _P1_5	=	0x0095
                           000096   172 _P1_6	=	0x0096
                           000097   173 _P1_7	=	0x0097
                           000098   174 _RI	=	0x0098
                           000099   175 _TI	=	0x0099
                           00009A   176 _RB8	=	0x009a
                           00009B   177 _TB8	=	0x009b
                           00009C   178 _REN	=	0x009c
                           00009D   179 _SM2	=	0x009d
                           00009E   180 _SM1	=	0x009e
                           00009F   181 _SM0	=	0x009f
                           0000A0   182 _P2_0	=	0x00a0
                           0000A1   183 _P2_1	=	0x00a1
                           0000A2   184 _P2_2	=	0x00a2
                           0000A3   185 _P2_3	=	0x00a3
                           0000A4   186 _P2_4	=	0x00a4
                           0000A5   187 _P2_5	=	0x00a5
                           0000A6   188 _P2_6	=	0x00a6
                           0000A7   189 _P2_7	=	0x00a7
                           0000A8   190 _EX0	=	0x00a8
                           0000A9   191 _ET0	=	0x00a9
                           0000AA   192 _EX1	=	0x00aa
                           0000AB   193 _ET1	=	0x00ab
                           0000AC   194 _ES	=	0x00ac
                           0000AF   195 _EA	=	0x00af
                           0000B0   196 _P3_0	=	0x00b0
                           0000B1   197 _P3_1	=	0x00b1
                           0000B2   198 _P3_2	=	0x00b2
                           0000B3   199 _P3_3	=	0x00b3
                           0000B4   200 _P3_4	=	0x00b4
                           0000B5   201 _P3_5	=	0x00b5
                           0000B6   202 _P3_6	=	0x00b6
                           0000B7   203 _P3_7	=	0x00b7
                           0000B0   204 _RXD	=	0x00b0
                           0000B1   205 _TXD	=	0x00b1
                           0000B2   206 _INT0	=	0x00b2
                           0000B3   207 _INT1	=	0x00b3
                           0000B4   208 _T0	=	0x00b4
                           0000B5   209 _T1	=	0x00b5
                           0000B6   210 _WR	=	0x00b6
                           0000B7   211 _RD	=	0x00b7
                           0000B8   212 _PX0	=	0x00b8
                           0000B9   213 _PT0	=	0x00b9
                           0000BA   214 _PX1	=	0x00ba
                           0000BB   215 _PT1	=	0x00bb
                           0000BC   216 _PS	=	0x00bc
                           0000D0   217 _P	=	0x00d0
                           0000D1   218 _F1	=	0x00d1
                           0000D2   219 _OV	=	0x00d2
                           0000D3   220 _RS0	=	0x00d3
                           0000D4   221 _RS1	=	0x00d4
                           0000D5   222 _F0	=	0x00d5
                           0000D6   223 _AC	=	0x00d6
                           0000D7   224 _CY	=	0x00d7
                                    225 ;--------------------------------------------------------
                                    226 ; overlayable register banks
                                    227 ;--------------------------------------------------------
                                    228 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                        229 	.ds 8
                                    230 	.area REG_BANK_1	(REL,OVR,DATA)
      000008                        231 	.ds 8
                                    232 	.area REG_BANK_2	(REL,OVR,DATA)
      000010                        233 	.ds 8
                                    234 ;--------------------------------------------------------
                                    235 ; overlayable bit register bank
                                    236 ;--------------------------------------------------------
                                    237 	.area BIT_BANK	(REL,OVR,DATA)
      000020                        238 bits:
      000020                        239 	.ds 1
                           008000   240 	b0 = bits[0]
                           008100   241 	b1 = bits[1]
                           008200   242 	b2 = bits[2]
                           008300   243 	b3 = bits[3]
                           008400   244 	b4 = bits[4]
                           008500   245 	b5 = bits[5]
                           008600   246 	b6 = bits[6]
                           008700   247 	b7 = bits[7]
                                    248 ;--------------------------------------------------------
                                    249 ; internal ram data
                                    250 ;--------------------------------------------------------
                                    251 	.area DSEG    (DATA)
      000021                        252 _i::
      000021                        253 	.ds 1
      000022                        254 _j::
      000022                        255 	.ds 1
      000023                        256 _display::
      000023                        257 	.ds 8
      00002B                        258 _value::
      00002B                        259 	.ds 1
      00002C                        260 _ov::
      00002C                        261 	.ds 1
      00002D                        262 _keypad_check::
      00002D                        263 	.ds 1
                                    264 ;--------------------------------------------------------
                                    265 ; overlayable items in internal ram
                                    266 ;--------------------------------------------------------
                                    267 ;--------------------------------------------------------
                                    268 ; Stack segment in internal ram
                                    269 ;--------------------------------------------------------
                                    270 	.area SSEG
      00003F                        271 __start__stack:
      00003F                        272 	.ds	1
                                    273 
                                    274 ;--------------------------------------------------------
                                    275 ; indirectly addressable internal ram data
                                    276 ;--------------------------------------------------------
                                    277 	.area ISEG    (DATA)
                                    278 ;--------------------------------------------------------
                                    279 ; absolute internal ram data
                                    280 ;--------------------------------------------------------
                                    281 	.area IABS    (ABS,DATA)
                                    282 	.area IABS    (ABS,DATA)
                                    283 ;--------------------------------------------------------
                                    284 ; bit data
                                    285 ;--------------------------------------------------------
                                    286 	.area BSEG    (BIT)
                                    287 ;--------------------------------------------------------
                                    288 ; paged external ram data
                                    289 ;--------------------------------------------------------
                                    290 	.area PSEG    (PAG,XDATA)
                                    291 ;--------------------------------------------------------
                                    292 ; uninitialized external ram data
                                    293 ;--------------------------------------------------------
                                    294 	.area XSEG    (XDATA)
                                    295 ;--------------------------------------------------------
                                    296 ; absolute external ram data
                                    297 ;--------------------------------------------------------
                                    298 	.area XABS    (ABS,XDATA)
                                    299 ;--------------------------------------------------------
                                    300 ; initialized external ram data
                                    301 ;--------------------------------------------------------
                                    302 	.area XISEG   (XDATA)
                                    303 	.area HOME    (CODE)
                                    304 	.area GSINIT0 (CODE)
                                    305 	.area GSINIT1 (CODE)
                                    306 	.area GSINIT2 (CODE)
                                    307 	.area GSINIT3 (CODE)
                                    308 	.area GSINIT4 (CODE)
                                    309 	.area GSINIT5 (CODE)
                                    310 	.area GSINIT  (CODE)
                                    311 	.area GSFINAL (CODE)
                                    312 	.area CSEG    (CODE)
                                    313 ;--------------------------------------------------------
                                    314 ; interrupt vector
                                    315 ;--------------------------------------------------------
                                    316 	.area HOME    (CODE)
      000000                        317 __interrupt_vect:
      000000 02 00 7E         [24]  318 	ljmp	__sdcc_gsinit_startup
      000003 02 01 61         [24]  319 	ljmp	_ext0_isr
      000006                        320 	.ds	5
      00000B 02 00 FE         [24]  321 	ljmp	_timer0_isr
                                    322 ; restartable atomic support routines
      00000E                        323 	.ds	2
      000010                        324 sdcc_atomic_exchange_rollback_start::
      000010 00               [12]  325 	nop
      000011 00               [12]  326 	nop
      000012                        327 sdcc_atomic_exchange_pdata_impl:
      000012 E2               [24]  328 	movx	a, @r0
      000013 FB               [12]  329 	mov	r3, a
      000014 EA               [12]  330 	mov	a, r2
      000015 F2               [24]  331 	movx	@r0, a
      000016 80 2C            [24]  332 	sjmp	sdcc_atomic_exchange_exit
      000018 00               [12]  333 	nop
      000019 00               [12]  334 	nop
      00001A                        335 sdcc_atomic_exchange_xdata_impl:
      00001A E0               [24]  336 	movx	a, @dptr
      00001B FB               [12]  337 	mov	r3, a
      00001C EA               [12]  338 	mov	a, r2
      00001D F0               [24]  339 	movx	@dptr, a
      00001E 80 24            [24]  340 	sjmp	sdcc_atomic_exchange_exit
      000020                        341 sdcc_atomic_compare_exchange_idata_impl:
      000020 E6               [12]  342 	mov	a, @r0
      000021 B5 02 02         [24]  343 	cjne	a, ar2, .+#5
      000024 EB               [12]  344 	mov	a, r3
      000025 F6               [12]  345 	mov	@r0, a
      000026 22               [24]  346 	ret
      000027 00               [12]  347 	nop
      000028                        348 sdcc_atomic_compare_exchange_pdata_impl:
      000028 E2               [24]  349 	movx	a, @r0
      000029 B5 02 02         [24]  350 	cjne	a, ar2, .+#5
      00002C EB               [12]  351 	mov	a, r3
      00002D F2               [24]  352 	movx	@r0, a
      00002E 22               [24]  353 	ret
      00002F 00               [12]  354 	nop
      000030                        355 sdcc_atomic_compare_exchange_xdata_impl:
      000030 E0               [24]  356 	movx	a, @dptr
      000031 B5 02 02         [24]  357 	cjne	a, ar2, .+#5
      000034 EB               [12]  358 	mov	a, r3
      000035 F0               [24]  359 	movx	@dptr, a
      000036 22               [24]  360 	ret
      000037                        361 sdcc_atomic_exchange_rollback_end::
                                    362 
      000037                        363 sdcc_atomic_exchange_gptr_impl::
      000037 30 F6 E0         [24]  364 	jnb	b.6, sdcc_atomic_exchange_xdata_impl
      00003A A8 82            [24]  365 	mov	r0, dpl
      00003C 20 F5 D3         [24]  366 	jb	b.5, sdcc_atomic_exchange_pdata_impl
      00003F                        367 sdcc_atomic_exchange_idata_impl:
      00003F EA               [12]  368 	mov	a, r2
      000040 C6               [12]  369 	xch	a, @r0
      000041 F5 82            [12]  370 	mov	dpl, a
      000043 22               [24]  371 	ret
      000044                        372 sdcc_atomic_exchange_exit:
      000044 8B 82            [24]  373 	mov	dpl, r3
      000046 22               [24]  374 	ret
      000047                        375 sdcc_atomic_compare_exchange_gptr_impl::
      000047 30 F6 E6         [24]  376 	jnb	b.6, sdcc_atomic_compare_exchange_xdata_impl
      00004A A8 82            [24]  377 	mov	r0, dpl
      00004C 20 F5 D9         [24]  378 	jb	b.5, sdcc_atomic_compare_exchange_pdata_impl
      00004F 80 CF            [24]  379 	sjmp	sdcc_atomic_compare_exchange_idata_impl
                                    380 ;--------------------------------------------------------
                                    381 ; global & static initialisations
                                    382 ;--------------------------------------------------------
                                    383 	.area HOME    (CODE)
                                    384 	.area GSINIT  (CODE)
                                    385 	.area GSFINAL (CODE)
                                    386 	.area GSINIT  (CODE)
                                    387 	.globl __sdcc_gsinit_startup
                                    388 	.globl __sdcc_program_startup
                                    389 	.globl __start__stack
                                    390 	.globl __mcs51_genXINIT
                                    391 	.globl __mcs51_genXRAMCLEAR
                                    392 	.globl __mcs51_genRAMCLEAR
                                    393 ;	Lab3-main.c:14: unsigned char i, j = 0;
      0000D7 75 22 00         [24]  394 	mov	_j,#0x00
                                    395 ;	Lab3-main.c:15: unsigned char display[8] = { 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10 };  //存七段顯示器顯示的數字，初始化為空
      0000DA 75 23 10         [24]  396 	mov	_display,#0x10
      0000DD 75 24 10         [24]  397 	mov	(_display + 0x0001),#0x10
      0000E0 75 25 10         [24]  398 	mov	(_display + 0x0002),#0x10
      0000E3 75 26 10         [24]  399 	mov	(_display + 0x0003),#0x10
      0000E6 75 27 10         [24]  400 	mov	(_display + 0x0004),#0x10
      0000E9 75 28 10         [24]  401 	mov	(_display + 0x0005),#0x10
      0000EC 75 29 10         [24]  402 	mov	(_display + 0x0006),#0x10
      0000EF 75 2A 10         [24]  403 	mov	(_display + 0x0007),#0x10
                                    404 ;	Lab3-main.c:16: char value = 17;
      0000F2 75 2B 11         [24]  405 	mov	_value,#0x11
                                    406 ;	Lab3-main.c:17: char ov = 18;
      0000F5 75 2C 12         [24]  407 	mov	_ov,#0x12
                                    408 ;	Lab3-main.c:18: unsigned char keypad_check = 0;  // 改用 unsigned char 替代 bit 類型
      0000F8 75 2D 00         [24]  409 	mov	_keypad_check,#0x00
                                    410 	.area GSFINAL (CODE)
      0000FB 02 00 51         [24]  411 	ljmp	__sdcc_program_startup
                                    412 ;--------------------------------------------------------
                                    413 ; Home
                                    414 ;--------------------------------------------------------
                                    415 	.area HOME    (CODE)
                                    416 	.area HOME    (CODE)
      000051                        417 __sdcc_program_startup:
      000051 02 01 9D         [24]  418 	ljmp	_main
                                    419 ;	return from main will return to caller
                                    420 ;--------------------------------------------------------
                                    421 ; code
                                    422 ;--------------------------------------------------------
                                    423 	.area CSEG    (CODE)
                                    424 ;------------------------------------------------------------
                                    425 ;Allocation info for local variables in function 'timer0_isr'
                                    426 ;------------------------------------------------------------
                                    427 ;	Lab3-main.c:21: void timer0_isr(void) __interrupt(1) __using(1)
                                    428 ;	-----------------------------------------
                                    429 ;	 function timer0_isr
                                    430 ;	-----------------------------------------
      0000FE                        431 _timer0_isr:
                           00000F   432 	ar7 = 0x0f
                           00000E   433 	ar6 = 0x0e
                           00000D   434 	ar5 = 0x0d
                           00000C   435 	ar4 = 0x0c
                           00000B   436 	ar3 = 0x0b
                           00000A   437 	ar2 = 0x0a
                           000009   438 	ar1 = 0x09
                           000008   439 	ar0 = 0x08
      0000FE C0 20            [24]  440 	push	bits
      000100 C0 E0            [24]  441 	push	acc
      000102 C0 F0            [24]  442 	push	b
      000104 C0 82            [24]  443 	push	dpl
      000106 C0 83            [24]  444 	push	dph
      000108 C0 07            [24]  445 	push	(0+7)
      00010A C0 06            [24]  446 	push	(0+6)
      00010C C0 05            [24]  447 	push	(0+5)
      00010E C0 04            [24]  448 	push	(0+4)
      000110 C0 03            [24]  449 	push	(0+3)
      000112 C0 02            [24]  450 	push	(0+2)
      000114 C0 01            [24]  451 	push	(0+1)
      000116 C0 00            [24]  452 	push	(0+0)
      000118 C0 D0            [24]  453 	push	psw
      00011A 75 D0 08         [24]  454 	mov	psw,#0x08
                                    455 ;	Lab3-main.c:23: TH0 = TH0_R;    // 重新加載 TH0 的值 (存計數器高 8 位)
      00011D 75 8C EC         [24]  456 	mov	_TH0,#0xec
                                    457 ;	Lab3-main.c:24: TL0 = TL0_R;    // 重新加載 TL0 的值 (存計數器低 8 位)
      000120 75 8A 78         [24]  458 	mov	_TL0,#0x78
                                    459 ;	Lab3-main.c:27: P1 = 0x00 + j;    // 顯示數字的位置
                                    460 ;	Lab3-main.c:28: LED_Display(display[j]);
      000123 E5 22            [12]  461 	mov	a,_j
      000125 F5 90            [12]  462 	mov	_P1,a
      000127 24 23            [12]  463 	add	a, #_display
      000129 F9               [12]  464 	mov	r1,a
      00012A 87 82            [24]  465 	mov	dpl,@r1
      00012C 75 D0 00         [24]  466 	mov	psw,#0x00
      00012F 12 01 BB         [24]  467 	lcall	_LED_Display
      000132 75 D0 08         [24]  468 	mov	psw,#0x08
                                    469 ;	Lab3-main.c:31: j++;
      000135 05 22            [12]  470 	inc	_j
                                    471 ;	Lab3-main.c:32: if (j == 8) {
      000137 74 08            [12]  472 	mov	a,#0x08
      000139 B5 22 06         [24]  473 	cjne	a,_j,00103$
                                    474 ;	Lab3-main.c:33: j = 0;
      00013C 75 22 00         [24]  475 	mov	_j,#0x00
                                    476 ;	Lab3-main.c:34: keypad_check = 1;  // 設置旗標，準備檢查 keypad
      00013F 75 2D 01         [24]  477 	mov	_keypad_check,#0x01
      000142                        478 00103$:
                                    479 ;	Lab3-main.c:36: }
      000142 D0 D0            [24]  480 	pop	psw
      000144 D0 00            [24]  481 	pop	(0+0)
      000146 D0 01            [24]  482 	pop	(0+1)
      000148 D0 02            [24]  483 	pop	(0+2)
      00014A D0 03            [24]  484 	pop	(0+3)
      00014C D0 04            [24]  485 	pop	(0+4)
      00014E D0 05            [24]  486 	pop	(0+5)
      000150 D0 06            [24]  487 	pop	(0+6)
      000152 D0 07            [24]  488 	pop	(0+7)
      000154 D0 83            [24]  489 	pop	dph
      000156 D0 82            [24]  490 	pop	dpl
      000158 D0 F0            [24]  491 	pop	b
      00015A D0 E0            [24]  492 	pop	acc
      00015C D0 20            [24]  493 	pop	bits
      00015E 02 00 54         [24]  494 	ljmp	sdcc_atomic_maybe_rollback
                                    495 ;------------------------------------------------------------
                                    496 ;Allocation info for local variables in function 'ext0_isr'
                                    497 ;------------------------------------------------------------
                                    498 ;	Lab3-main.c:39: void ext0_isr(void) __interrupt(0) __using(2)
                                    499 ;	-----------------------------------------
                                    500 ;	 function ext0_isr
                                    501 ;	-----------------------------------------
      000161                        502 _ext0_isr:
                           000017   503 	ar7 = 0x17
                           000016   504 	ar6 = 0x16
                           000015   505 	ar5 = 0x15
                           000014   506 	ar4 = 0x14
                           000013   507 	ar3 = 0x13
                           000012   508 	ar2 = 0x12
                           000011   509 	ar1 = 0x11
                           000010   510 	ar0 = 0x10
                                    511 ;	Lab3-main.c:42: keypad_check = 1;
      000161 75 2D 01         [24]  512 	mov	_keypad_check,#0x01
                                    513 ;	Lab3-main.c:43: }
      000164 32               [24]  514 	reti
                                    515 ;	eliminated unneeded mov psw,# (no regs used in bank)
                                    516 ;	eliminated unneeded push/pop not_psw
                                    517 ;	eliminated unneeded push/pop dpl
                                    518 ;	eliminated unneeded push/pop dph
                                    519 ;	eliminated unneeded push/pop b
                                    520 ;	eliminated unneeded push/pop acc
                                    521 ;------------------------------------------------------------
                                    522 ;Allocation info for local variables in function 'check_keypad'
                                    523 ;------------------------------------------------------------
                                    524 ;	Lab3-main.c:45: void check_keypad(void)
                                    525 ;	-----------------------------------------
                                    526 ;	 function check_keypad
                                    527 ;	-----------------------------------------
      000165                        528 _check_keypad:
                           000007   529 	ar7 = 0x07
                           000006   530 	ar6 = 0x06
                           000005   531 	ar5 = 0x05
                           000004   532 	ar4 = 0x04
                           000003   533 	ar3 = 0x03
                           000002   534 	ar2 = 0x02
                           000001   535 	ar1 = 0x01
                           000000   536 	ar0 = 0x00
                                    537 ;	Lab3-main.c:47: value = KeyPad4x4();  // 檢測按鍵
      000165 12 01 F7         [24]  538 	lcall	_KeyPad4x4
      000168 85 82 2B         [24]  539 	mov	_value,dpl
                                    540 ;	Lab3-main.c:49: if (value != ov && value != 17) {  // 如果按下按鍵且不是前一個按鍵
      00016B E5 2C            [12]  541 	mov	a,_ov
      00016D B5 2B 02         [24]  542 	cjne	a,_value,00133$
      000170 80 24            [24]  543 	sjmp	00103$
      000172                        544 00133$:
      000172 74 11            [12]  545 	mov	a,#0x11
      000174 B5 2B 02         [24]  546 	cjne	a,_value,00134$
      000177 80 1D            [24]  547 	sjmp	00103$
      000179                        548 00134$:
                                    549 ;	Lab3-main.c:50: for (i = 0; i < 7; i++) {
      000179 75 21 00         [24]  550 	mov	_i,#0x00
      00017C                        551 00105$:
                                    552 ;	Lab3-main.c:51: display[i] = display[i + 1];  // 更新 seg7，數值會往前移一位 (左移)
      00017C E5 21            [12]  553 	mov	a,_i
      00017E 24 23            [12]  554 	add	a, #_display
      000180 F9               [12]  555 	mov	r1,a
      000181 E5 21            [12]  556 	mov	a,_i
      000183 04               [12]  557 	inc	a
      000184 24 23            [12]  558 	add	a, #_display
      000186 F8               [12]  559 	mov	r0,a
      000187 86 07            [24]  560 	mov	ar7,@r0
      000189 A7 07            [24]  561 	mov	@r1,ar7
                                    562 ;	Lab3-main.c:50: for (i = 0; i < 7; i++) {
      00018B 05 21            [12]  563 	inc	_i
      00018D 74 F9            [12]  564 	mov	a,#0x100 - 0x07
      00018F 25 21            [12]  565 	add	a,_i
      000191 50 E9            [24]  566 	jnc	00105$
                                    567 ;	Lab3-main.c:53: display[7] = value;  // 最後一位會是最後按下的數值
      000193 85 2B 2A         [24]  568 	mov	(_display + 0x0007),_value
      000196                        569 00103$:
                                    570 ;	Lab3-main.c:56: ov = value;
      000196 85 2B 2C         [24]  571 	mov	_ov,_value
                                    572 ;	Lab3-main.c:57: keypad_check = 0;  // 重置旗標
      000199 75 2D 00         [24]  573 	mov	_keypad_check,#0x00
                                    574 ;	Lab3-main.c:58: }
      00019C 22               [24]  575 	ret
                                    576 ;------------------------------------------------------------
                                    577 ;Allocation info for local variables in function 'main'
                                    578 ;------------------------------------------------------------
                                    579 ;	Lab3-main.c:60: void main(void)
                                    580 ;	-----------------------------------------
                                    581 ;	 function main
                                    582 ;	-----------------------------------------
      00019D                        583 _main:
                                    584 ;	Lab3-main.c:63: P3_2 = 1;  // 將 INT0 引腳設置為上拉輸入
                                    585 ;	assignBit
      00019D D2 B2            [12]  586 	setb	_P3_2
                                    587 ;	Lab3-main.c:66: TMOD = 0x01;
      00019F 75 89 01         [24]  588 	mov	_TMOD,#0x01
                                    589 ;	Lab3-main.c:67: TH0 = TH0_R;    // 加載 TH0 的初始值
      0001A2 75 8C EC         [24]  590 	mov	_TH0,#0xec
                                    591 ;	Lab3-main.c:68: TL0 = TL0_R;    // 加載 TL0 的初始值
      0001A5 75 8A 78         [24]  592 	mov	_TL0,#0x78
                                    593 ;	Lab3-main.c:71: IT0 = 1;        // 設置 INT0 為下降沿觸發
                                    594 ;	assignBit
      0001A8 D2 88            [12]  595 	setb	_IT0
                                    596 ;	Lab3-main.c:72: EX0 = 1;        // 啟用外部中斷0
                                    597 ;	assignBit
      0001AA D2 A8            [12]  598 	setb	_EX0
                                    599 ;	Lab3-main.c:75: ET0 = 1;        // 啟用 Timer0 中斷
                                    600 ;	assignBit
      0001AC D2 A9            [12]  601 	setb	_ET0
                                    602 ;	Lab3-main.c:76: EA = 1;         // 啟用全局中斷
                                    603 ;	assignBit
      0001AE D2 AF            [12]  604 	setb	_EA
                                    605 ;	Lab3-main.c:79: TR0 = 1;
                                    606 ;	assignBit
      0001B0 D2 8C            [12]  607 	setb	_TR0
                                    608 ;	Lab3-main.c:82: while (1) {
      0001B2                        609 00104$:
                                    610 ;	Lab3-main.c:83: if (keypad_check) {
      0001B2 E5 2D            [12]  611 	mov	a,_keypad_check
      0001B4 60 FC            [24]  612 	jz	00104$
                                    613 ;	Lab3-main.c:84: check_keypad();  // 檢查 keypad
      0001B6 12 01 65         [24]  614 	lcall	_check_keypad
                                    615 ;	Lab3-main.c:87: }
      0001B9 80 F7            [24]  616 	sjmp	00104$
                                    617 	.area CSEG    (CODE)
                                    618 	.area CONST   (CODE)
                                    619 	.area XINIT   (CODE)
                                    620 	.area CABS    (ABS,CODE)
