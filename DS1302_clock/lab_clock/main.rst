                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ISO C Compiler
                                      3 ; Version 4.5.0 #15242 (MINGW64)
                                      4 ;--------------------------------------------------------
                                      5 	.module main
                                      6 	
                                      7 	.optsdcc -mmcs51 --model-small
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _validate_bcd_PARM_2
                                     12 	.globl _digitSelect
                                     13 	.globl _seg_dash
                                     14 	.globl _seg
                                     15 	.globl _main
                                     16 	.globl _keypad_button0_pressed
                                     17 	.globl _display_time
                                     18 	.globl _write_time_to_ds1302
                                     19 	.globl _validate_bcd
                                     20 	.globl _ds1302_read_byte
                                     21 	.globl _ds1302_write_byte
                                     22 	.globl _eeprom_read
                                     23 	.globl _eeprom_write
                                     24 	.globl _i2c_read
                                     25 	.globl _i2c_write
                                     26 	.globl _i2c_stop
                                     27 	.globl _i2c_start
                                     28 	.globl _delay_ms
                                     29 	.globl _delay_us
                                     30 	.globl _IO
                                     31 	.globl _SCLK
                                     32 	.globl _RST
                                     33 	.globl _SCL
                                     34 	.globl _SDA
                                     35 	.globl _CY
                                     36 	.globl _AC
                                     37 	.globl _F0
                                     38 	.globl _RS1
                                     39 	.globl _RS0
                                     40 	.globl _OV
                                     41 	.globl _F1
                                     42 	.globl _P
                                     43 	.globl _PS
                                     44 	.globl _PT1
                                     45 	.globl _PX1
                                     46 	.globl _PT0
                                     47 	.globl _PX0
                                     48 	.globl _RD
                                     49 	.globl _WR
                                     50 	.globl _T1
                                     51 	.globl _T0
                                     52 	.globl _INT1
                                     53 	.globl _INT0
                                     54 	.globl _TXD
                                     55 	.globl _RXD
                                     56 	.globl _P3_7
                                     57 	.globl _P3_6
                                     58 	.globl _P3_5
                                     59 	.globl _P3_4
                                     60 	.globl _P3_3
                                     61 	.globl _P3_2
                                     62 	.globl _P3_1
                                     63 	.globl _P3_0
                                     64 	.globl _EA
                                     65 	.globl _ES
                                     66 	.globl _ET1
                                     67 	.globl _EX1
                                     68 	.globl _ET0
                                     69 	.globl _EX0
                                     70 	.globl _P2_7
                                     71 	.globl _P2_6
                                     72 	.globl _P2_5
                                     73 	.globl _P2_4
                                     74 	.globl _P2_3
                                     75 	.globl _P2_2
                                     76 	.globl _P2_1
                                     77 	.globl _P2_0
                                     78 	.globl _SM0
                                     79 	.globl _SM1
                                     80 	.globl _SM2
                                     81 	.globl _REN
                                     82 	.globl _TB8
                                     83 	.globl _RB8
                                     84 	.globl _TI
                                     85 	.globl _RI
                                     86 	.globl _P1_7
                                     87 	.globl _P1_6
                                     88 	.globl _P1_5
                                     89 	.globl _P1_4
                                     90 	.globl _P1_3
                                     91 	.globl _P1_2
                                     92 	.globl _P1_1
                                     93 	.globl _P1_0
                                     94 	.globl _TF1
                                     95 	.globl _TR1
                                     96 	.globl _TF0
                                     97 	.globl _TR0
                                     98 	.globl _IE1
                                     99 	.globl _IT1
                                    100 	.globl _IE0
                                    101 	.globl _IT0
                                    102 	.globl _P0_7
                                    103 	.globl _P0_6
                                    104 	.globl _P0_5
                                    105 	.globl _P0_4
                                    106 	.globl _P0_3
                                    107 	.globl _P0_2
                                    108 	.globl _P0_1
                                    109 	.globl _P0_0
                                    110 	.globl _B
                                    111 	.globl _ACC
                                    112 	.globl _PSW
                                    113 	.globl _IP
                                    114 	.globl _P3
                                    115 	.globl _IE
                                    116 	.globl _P2
                                    117 	.globl _SBUF
                                    118 	.globl _SCON
                                    119 	.globl _P1
                                    120 	.globl _TH1
                                    121 	.globl _TH0
                                    122 	.globl _TL1
                                    123 	.globl _TL0
                                    124 	.globl _TMOD
                                    125 	.globl _TCON
                                    126 	.globl _PCON
                                    127 	.globl _DPH
                                    128 	.globl _DPL
                                    129 	.globl _SP
                                    130 	.globl _P0
                                    131 	.globl _display_time_PARM_3
                                    132 	.globl _display_time_PARM_2
                                    133 	.globl _write_time_to_ds1302_PARM_3
                                    134 	.globl _write_time_to_ds1302_PARM_2
                                    135 	.globl _ds1302_write_byte_PARM_2
                                    136 	.globl _eeprom_write_PARM_2
                                    137 ;--------------------------------------------------------
                                    138 ; special function registers
                                    139 ;--------------------------------------------------------
                                    140 	.area RSEG    (ABS,DATA)
      000000                        141 	.org 0x0000
                           000080   142 _P0	=	0x0080
                           000081   143 _SP	=	0x0081
                           000082   144 _DPL	=	0x0082
                           000083   145 _DPH	=	0x0083
                           000087   146 _PCON	=	0x0087
                           000088   147 _TCON	=	0x0088
                           000089   148 _TMOD	=	0x0089
                           00008A   149 _TL0	=	0x008a
                           00008B   150 _TL1	=	0x008b
                           00008C   151 _TH0	=	0x008c
                           00008D   152 _TH1	=	0x008d
                           000090   153 _P1	=	0x0090
                           000098   154 _SCON	=	0x0098
                           000099   155 _SBUF	=	0x0099
                           0000A0   156 _P2	=	0x00a0
                           0000A8   157 _IE	=	0x00a8
                           0000B0   158 _P3	=	0x00b0
                           0000B8   159 _IP	=	0x00b8
                           0000D0   160 _PSW	=	0x00d0
                           0000E0   161 _ACC	=	0x00e0
                           0000F0   162 _B	=	0x00f0
                                    163 ;--------------------------------------------------------
                                    164 ; special function bits
                                    165 ;--------------------------------------------------------
                                    166 	.area RSEG    (ABS,DATA)
      000000                        167 	.org 0x0000
                           000080   168 _P0_0	=	0x0080
                           000081   169 _P0_1	=	0x0081
                           000082   170 _P0_2	=	0x0082
                           000083   171 _P0_3	=	0x0083
                           000084   172 _P0_4	=	0x0084
                           000085   173 _P0_5	=	0x0085
                           000086   174 _P0_6	=	0x0086
                           000087   175 _P0_7	=	0x0087
                           000088   176 _IT0	=	0x0088
                           000089   177 _IE0	=	0x0089
                           00008A   178 _IT1	=	0x008a
                           00008B   179 _IE1	=	0x008b
                           00008C   180 _TR0	=	0x008c
                           00008D   181 _TF0	=	0x008d
                           00008E   182 _TR1	=	0x008e
                           00008F   183 _TF1	=	0x008f
                           000090   184 _P1_0	=	0x0090
                           000091   185 _P1_1	=	0x0091
                           000092   186 _P1_2	=	0x0092
                           000093   187 _P1_3	=	0x0093
                           000094   188 _P1_4	=	0x0094
                           000095   189 _P1_5	=	0x0095
                           000096   190 _P1_6	=	0x0096
                           000097   191 _P1_7	=	0x0097
                           000098   192 _RI	=	0x0098
                           000099   193 _TI	=	0x0099
                           00009A   194 _RB8	=	0x009a
                           00009B   195 _TB8	=	0x009b
                           00009C   196 _REN	=	0x009c
                           00009D   197 _SM2	=	0x009d
                           00009E   198 _SM1	=	0x009e
                           00009F   199 _SM0	=	0x009f
                           0000A0   200 _P2_0	=	0x00a0
                           0000A1   201 _P2_1	=	0x00a1
                           0000A2   202 _P2_2	=	0x00a2
                           0000A3   203 _P2_3	=	0x00a3
                           0000A4   204 _P2_4	=	0x00a4
                           0000A5   205 _P2_5	=	0x00a5
                           0000A6   206 _P2_6	=	0x00a6
                           0000A7   207 _P2_7	=	0x00a7
                           0000A8   208 _EX0	=	0x00a8
                           0000A9   209 _ET0	=	0x00a9
                           0000AA   210 _EX1	=	0x00aa
                           0000AB   211 _ET1	=	0x00ab
                           0000AC   212 _ES	=	0x00ac
                           0000AF   213 _EA	=	0x00af
                           0000B0   214 _P3_0	=	0x00b0
                           0000B1   215 _P3_1	=	0x00b1
                           0000B2   216 _P3_2	=	0x00b2
                           0000B3   217 _P3_3	=	0x00b3
                           0000B4   218 _P3_4	=	0x00b4
                           0000B5   219 _P3_5	=	0x00b5
                           0000B6   220 _P3_6	=	0x00b6
                           0000B7   221 _P3_7	=	0x00b7
                           0000B0   222 _RXD	=	0x00b0
                           0000B1   223 _TXD	=	0x00b1
                           0000B2   224 _INT0	=	0x00b2
                           0000B3   225 _INT1	=	0x00b3
                           0000B4   226 _T0	=	0x00b4
                           0000B5   227 _T1	=	0x00b5
                           0000B6   228 _WR	=	0x00b6
                           0000B7   229 _RD	=	0x00b7
                           0000B8   230 _PX0	=	0x00b8
                           0000B9   231 _PT0	=	0x00b9
                           0000BA   232 _PX1	=	0x00ba
                           0000BB   233 _PT1	=	0x00bb
                           0000BC   234 _PS	=	0x00bc
                           0000D0   235 _P	=	0x00d0
                           0000D1   236 _F1	=	0x00d1
                           0000D2   237 _OV	=	0x00d2
                           0000D3   238 _RS0	=	0x00d3
                           0000D4   239 _RS1	=	0x00d4
                           0000D5   240 _F0	=	0x00d5
                           0000D6   241 _AC	=	0x00d6
                           0000D7   242 _CY	=	0x00d7
                           0000B6   243 _SDA	=	0x00b6
                           0000B7   244 _SCL	=	0x00b7
                           000095   245 _RST	=	0x0095
                           000093   246 _SCLK	=	0x0093
                           000094   247 _IO	=	0x0094
                                    248 ;--------------------------------------------------------
                                    249 ; overlayable register banks
                                    250 ;--------------------------------------------------------
                                    251 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                        252 	.ds 8
                                    253 ;--------------------------------------------------------
                                    254 ; internal ram data
                                    255 ;--------------------------------------------------------
                                    256 	.area DSEG    (DATA)
      000008                        257 _eeprom_write_PARM_2:
      000008                        258 	.ds 1
      000009                        259 _ds1302_write_byte_PARM_2:
      000009                        260 	.ds 1
      00000A                        261 _write_time_to_ds1302_PARM_2:
      00000A                        262 	.ds 1
      00000B                        263 _write_time_to_ds1302_PARM_3:
      00000B                        264 	.ds 1
      00000C                        265 _display_time_PARM_2:
      00000C                        266 	.ds 1
      00000D                        267 _display_time_PARM_3:
      00000D                        268 	.ds 1
      00000E                        269 _display_time_digits_10000_38:
      00000E                        270 	.ds 8
                                    271 ;--------------------------------------------------------
                                    272 ; overlayable items in internal ram
                                    273 ;--------------------------------------------------------
                                    274 	.area	OSEG    (OVR,DATA)
                                    275 	.area	OSEG    (OVR,DATA)
                                    276 	.area	OSEG    (OVR,DATA)
      000016                        277 _validate_bcd_PARM_2:
      000016                        278 	.ds 1
                                    279 ;--------------------------------------------------------
                                    280 ; Stack segment in internal ram
                                    281 ;--------------------------------------------------------
                                    282 	.area SSEG
      000021                        283 __start__stack:
      000021                        284 	.ds	1
                                    285 
                                    286 ;--------------------------------------------------------
                                    287 ; indirectly addressable internal ram data
                                    288 ;--------------------------------------------------------
                                    289 	.area ISEG    (DATA)
                                    290 ;--------------------------------------------------------
                                    291 ; absolute internal ram data
                                    292 ;--------------------------------------------------------
                                    293 	.area IABS    (ABS,DATA)
                                    294 	.area IABS    (ABS,DATA)
                                    295 ;--------------------------------------------------------
                                    296 ; bit data
                                    297 ;--------------------------------------------------------
                                    298 	.area BSEG    (BIT)
      000000                        299 _i2c_write_sloc0_1_0:
      000000                        300 	.ds 1
      000001                        301 _i2c_read_sloc0_1_0:
      000001                        302 	.ds 1
      000002                        303 _keypad_button0_pressed_sloc0_1_0:
      000002                        304 	.ds 1
                                    305 ;--------------------------------------------------------
                                    306 ; paged external ram data
                                    307 ;--------------------------------------------------------
                                    308 	.area PSEG    (PAG,XDATA)
                                    309 ;--------------------------------------------------------
                                    310 ; uninitialized external ram data
                                    311 ;--------------------------------------------------------
                                    312 	.area XSEG    (XDATA)
                                    313 ;--------------------------------------------------------
                                    314 ; absolute external ram data
                                    315 ;--------------------------------------------------------
                                    316 	.area XABS    (ABS,XDATA)
                                    317 ;--------------------------------------------------------
                                    318 ; initialized external ram data
                                    319 ;--------------------------------------------------------
                                    320 	.area XISEG   (XDATA)
                                    321 	.area HOME    (CODE)
                                    322 	.area GSINIT0 (CODE)
                                    323 	.area GSINIT1 (CODE)
                                    324 	.area GSINIT2 (CODE)
                                    325 	.area GSINIT3 (CODE)
                                    326 	.area GSINIT4 (CODE)
                                    327 	.area GSINIT5 (CODE)
                                    328 	.area GSINIT  (CODE)
                                    329 	.area GSFINAL (CODE)
                                    330 	.area CSEG    (CODE)
                                    331 ;--------------------------------------------------------
                                    332 ; interrupt vector
                                    333 ;--------------------------------------------------------
                                    334 	.area HOME    (CODE)
      000000                        335 __interrupt_vect:
      000000 02 00 4C         [24]  336 	ljmp	__sdcc_gsinit_startup
                                    337 ; restartable atomic support routines
      000003                        338 	.ds	5
      000008                        339 sdcc_atomic_exchange_rollback_start::
      000008 00               [12]  340 	nop
      000009 00               [12]  341 	nop
      00000A                        342 sdcc_atomic_exchange_pdata_impl:
      00000A E2               [24]  343 	movx	a, @r0
      00000B FB               [12]  344 	mov	r3, a
      00000C EA               [12]  345 	mov	a, r2
      00000D F2               [24]  346 	movx	@r0, a
      00000E 80 2C            [24]  347 	sjmp	sdcc_atomic_exchange_exit
      000010 00               [12]  348 	nop
      000011 00               [12]  349 	nop
      000012                        350 sdcc_atomic_exchange_xdata_impl:
      000012 E0               [24]  351 	movx	a, @dptr
      000013 FB               [12]  352 	mov	r3, a
      000014 EA               [12]  353 	mov	a, r2
      000015 F0               [24]  354 	movx	@dptr, a
      000016 80 24            [24]  355 	sjmp	sdcc_atomic_exchange_exit
      000018                        356 sdcc_atomic_compare_exchange_idata_impl:
      000018 E6               [12]  357 	mov	a, @r0
      000019 B5 02 02         [24]  358 	cjne	a, ar2, .+#5
      00001C EB               [12]  359 	mov	a, r3
      00001D F6               [12]  360 	mov	@r0, a
      00001E 22               [24]  361 	ret
      00001F 00               [12]  362 	nop
      000020                        363 sdcc_atomic_compare_exchange_pdata_impl:
      000020 E2               [24]  364 	movx	a, @r0
      000021 B5 02 02         [24]  365 	cjne	a, ar2, .+#5
      000024 EB               [12]  366 	mov	a, r3
      000025 F2               [24]  367 	movx	@r0, a
      000026 22               [24]  368 	ret
      000027 00               [12]  369 	nop
      000028                        370 sdcc_atomic_compare_exchange_xdata_impl:
      000028 E0               [24]  371 	movx	a, @dptr
      000029 B5 02 02         [24]  372 	cjne	a, ar2, .+#5
      00002C EB               [12]  373 	mov	a, r3
      00002D F0               [24]  374 	movx	@dptr, a
      00002E 22               [24]  375 	ret
      00002F                        376 sdcc_atomic_exchange_rollback_end::
                                    377 
      00002F                        378 sdcc_atomic_exchange_gptr_impl::
      00002F 30 F6 E0         [24]  379 	jnb	b.6, sdcc_atomic_exchange_xdata_impl
      000032 A8 82            [24]  380 	mov	r0, dpl
      000034 20 F5 D3         [24]  381 	jb	b.5, sdcc_atomic_exchange_pdata_impl
      000037                        382 sdcc_atomic_exchange_idata_impl:
      000037 EA               [12]  383 	mov	a, r2
      000038 C6               [12]  384 	xch	a, @r0
      000039 F5 82            [12]  385 	mov	dpl, a
      00003B 22               [24]  386 	ret
      00003C                        387 sdcc_atomic_exchange_exit:
      00003C 8B 82            [24]  388 	mov	dpl, r3
      00003E 22               [24]  389 	ret
      00003F                        390 sdcc_atomic_compare_exchange_gptr_impl::
      00003F 30 F6 E6         [24]  391 	jnb	b.6, sdcc_atomic_compare_exchange_xdata_impl
      000042 A8 82            [24]  392 	mov	r0, dpl
      000044 20 F5 D9         [24]  393 	jb	b.5, sdcc_atomic_compare_exchange_pdata_impl
      000047 80 CF            [24]  394 	sjmp	sdcc_atomic_compare_exchange_idata_impl
                                    395 ;--------------------------------------------------------
                                    396 ; global & static initialisations
                                    397 ;--------------------------------------------------------
                                    398 	.area HOME    (CODE)
                                    399 	.area GSINIT  (CODE)
                                    400 	.area GSFINAL (CODE)
                                    401 	.area GSINIT  (CODE)
                                    402 	.globl __sdcc_gsinit_startup
                                    403 	.globl __sdcc_program_startup
                                    404 	.globl __start__stack
                                    405 	.globl __mcs51_genXINIT
                                    406 	.globl __mcs51_genXRAMCLEAR
                                    407 	.globl __mcs51_genRAMCLEAR
                                    408 	.area GSFINAL (CODE)
      0000A5 02 00 49         [24]  409 	ljmp	__sdcc_program_startup
                                    410 ;--------------------------------------------------------
                                    411 ; Home
                                    412 ;--------------------------------------------------------
                                    413 	.area HOME    (CODE)
                                    414 	.area HOME    (CODE)
      000049                        415 __sdcc_program_startup:
      000049 02 03 66         [24]  416 	ljmp	_main
                                    417 ;	return from main will return to caller
                                    418 ;--------------------------------------------------------
                                    419 ; code
                                    420 ;--------------------------------------------------------
                                    421 	.area CSEG    (CODE)
                                    422 ;------------------------------------------------------------
                                    423 ;Allocation info for local variables in function 'delay_us'
                                    424 ;------------------------------------------------------------
                                    425 ;i             Allocated to registers 
                                    426 ;------------------------------------------------------------
                                    427 ;	main.c:37: void delay_us(unsigned int i) { while (i--); } // 微秒級延遲
                                    428 ;	-----------------------------------------
                                    429 ;	 function delay_us
                                    430 ;	-----------------------------------------
      0000A8                        431 _delay_us:
                           000007   432 	ar7 = 0x07
                           000006   433 	ar6 = 0x06
                           000005   434 	ar5 = 0x05
                           000004   435 	ar4 = 0x04
                           000003   436 	ar3 = 0x03
                           000002   437 	ar2 = 0x02
                           000001   438 	ar1 = 0x01
                           000000   439 	ar0 = 0x00
      0000A8 AE 82            [24]  440 	mov	r6, dpl
      0000AA AF 83            [24]  441 	mov	r7, dph
      0000AC                        442 00101$:
      0000AC 8E 04            [24]  443 	mov	ar4,r6
      0000AE 8F 05            [24]  444 	mov	ar5,r7
      0000B0 1E               [12]  445 	dec	r6
      0000B1 BE FF 01         [24]  446 	cjne	r6,#0xff,00113$
      0000B4 1F               [12]  447 	dec	r7
      0000B5                        448 00113$:
      0000B5 EC               [12]  449 	mov	a,r4
      0000B6 4D               [12]  450 	orl	a,r5
      0000B7 70 F3            [24]  451 	jnz	00101$
      0000B9 22               [24]  452 	ret
                                    453 ;------------------------------------------------------------
                                    454 ;Allocation info for local variables in function 'delay_ms'
                                    455 ;------------------------------------------------------------
                                    456 ;ms            Allocated to registers r6 r7 
                                    457 ;i             Allocated to registers r4 r5 
                                    458 ;j             Allocated to registers r2 r3 
                                    459 ;------------------------------------------------------------
                                    460 ;	main.c:38: void delay_ms(unsigned int ms) {
                                    461 ;	-----------------------------------------
                                    462 ;	 function delay_ms
                                    463 ;	-----------------------------------------
      0000BA                        464 _delay_ms:
      0000BA AE 82            [24]  465 	mov	r6, dpl
      0000BC AF 83            [24]  466 	mov	r7, dph
                                    467 ;	main.c:40: for (i = 0; i < ms; i++)
      0000BE 7C 00            [12]  468 	mov	r4,#0x00
      0000C0 7D 00            [12]  469 	mov	r5,#0x00
      0000C2                        470 00107$:
      0000C2 C3               [12]  471 	clr	c
      0000C3 EC               [12]  472 	mov	a,r4
      0000C4 9E               [12]  473 	subb	a,r6
      0000C5 ED               [12]  474 	mov	a,r5
      0000C6 9F               [12]  475 	subb	a,r7
      0000C7 50 14            [24]  476 	jnc	00109$
                                    477 ;	main.c:41: for (j = 0; j < 123; j++); // 粗略的毫秒級延遲
      0000C9 7A 7B            [12]  478 	mov	r2,#0x7b
      0000CB 7B 00            [12]  479 	mov	r3,#0x00
      0000CD                        480 00105$:
      0000CD 1A               [12]  481 	dec	r2
      0000CE BA FF 01         [24]  482 	cjne	r2,#0xff,00138$
      0000D1 1B               [12]  483 	dec	r3
      0000D2                        484 00138$:
      0000D2 EA               [12]  485 	mov	a,r2
      0000D3 4B               [12]  486 	orl	a,r3
      0000D4 70 F7            [24]  487 	jnz	00105$
                                    488 ;	main.c:40: for (i = 0; i < ms; i++)
      0000D6 0C               [12]  489 	inc	r4
      0000D7 BC 00 E8         [24]  490 	cjne	r4,#0x00,00107$
      0000DA 0D               [12]  491 	inc	r5
      0000DB 80 E5            [24]  492 	sjmp	00107$
      0000DD                        493 00109$:
                                    494 ;	main.c:42: }
      0000DD 22               [24]  495 	ret
                                    496 ;------------------------------------------------------------
                                    497 ;Allocation info for local variables in function 'i2c_start'
                                    498 ;------------------------------------------------------------
                                    499 ;	main.c:47: void i2c_start() {
                                    500 ;	-----------------------------------------
                                    501 ;	 function i2c_start
                                    502 ;	-----------------------------------------
      0000DE                        503 _i2c_start:
                                    504 ;	main.c:48: SDA = 1; SCL = 1; delay_us(10);
                                    505 ;	assignBit
      0000DE D2 B6            [12]  506 	setb	_SDA
                                    507 ;	assignBit
      0000E0 D2 B7            [12]  508 	setb	_SCL
      0000E2 90 00 0A         [24]  509 	mov	dptr,#0x000a
      0000E5 12 00 A8         [24]  510 	lcall	_delay_us
                                    511 ;	main.c:49: SDA = 0; delay_us(10); SCL = 0;
                                    512 ;	assignBit
      0000E8 C2 B6            [12]  513 	clr	_SDA
      0000EA 90 00 0A         [24]  514 	mov	dptr,#0x000a
      0000ED 12 00 A8         [24]  515 	lcall	_delay_us
                                    516 ;	assignBit
      0000F0 C2 B7            [12]  517 	clr	_SCL
                                    518 ;	main.c:50: }
      0000F2 22               [24]  519 	ret
                                    520 ;------------------------------------------------------------
                                    521 ;Allocation info for local variables in function 'i2c_stop'
                                    522 ;------------------------------------------------------------
                                    523 ;	main.c:51: void i2c_stop() {
                                    524 ;	-----------------------------------------
                                    525 ;	 function i2c_stop
                                    526 ;	-----------------------------------------
      0000F3                        527 _i2c_stop:
                                    528 ;	main.c:52: SCL = 0; SDA = 0; delay_us(10);
                                    529 ;	assignBit
      0000F3 C2 B7            [12]  530 	clr	_SCL
                                    531 ;	assignBit
      0000F5 C2 B6            [12]  532 	clr	_SDA
      0000F7 90 00 0A         [24]  533 	mov	dptr,#0x000a
      0000FA 12 00 A8         [24]  534 	lcall	_delay_us
                                    535 ;	main.c:53: SCL = 1; SDA = 1; delay_us(10);
                                    536 ;	assignBit
      0000FD D2 B7            [12]  537 	setb	_SCL
                                    538 ;	assignBit
      0000FF D2 B6            [12]  539 	setb	_SDA
      000101 90 00 0A         [24]  540 	mov	dptr,#0x000a
                                    541 ;	main.c:54: }
      000104 02 00 A8         [24]  542 	ljmp	_delay_us
                                    543 ;------------------------------------------------------------
                                    544 ;Allocation info for local variables in function 'i2c_write'
                                    545 ;------------------------------------------------------------
                                    546 ;dat           Allocated to registers r7 
                                    547 ;i             Allocated to registers r6 
                                    548 ;------------------------------------------------------------
                                    549 ;	main.c:55: unsigned char i2c_write(unsigned char dat) {
                                    550 ;	-----------------------------------------
                                    551 ;	 function i2c_write
                                    552 ;	-----------------------------------------
      000107                        553 _i2c_write:
      000107 AF 82            [24]  554 	mov	r7, dpl
                                    555 ;	main.c:57: for (i = 0; i < 8; i++) {
      000109 7E 00            [12]  556 	mov	r6,#0x00
      00010B                        557 00102$:
                                    558 ;	main.c:58: SDA = dat & 0x80; // 傳送最高位
      00010B EF               [12]  559 	mov	a,r7
      00010C 23               [12]  560 	rl	a
      00010D 54 01            [12]  561 	anl	a,#0x01
                                    562 ;	assignBit
      00010F 24 FF            [12]  563 	add	a,#0xff
      000111 92 B6            [24]  564 	mov	_SDA,c
                                    565 ;	main.c:59: SCL = 1; delay_us(5); SCL = 0;
                                    566 ;	assignBit
      000113 D2 B7            [12]  567 	setb	_SCL
      000115 90 00 05         [24]  568 	mov	dptr,#0x0005
      000118 C0 07            [24]  569 	push	ar7
      00011A C0 06            [24]  570 	push	ar6
      00011C 12 00 A8         [24]  571 	lcall	_delay_us
      00011F D0 06            [24]  572 	pop	ar6
      000121 D0 07            [24]  573 	pop	ar7
                                    574 ;	assignBit
      000123 C2 B7            [12]  575 	clr	_SCL
                                    576 ;	main.c:60: dat <<= 1; // 移至下一位
      000125 EF               [12]  577 	mov	a,r7
      000126 2F               [12]  578 	add	a,r7
      000127 FF               [12]  579 	mov	r7,a
                                    580 ;	main.c:57: for (i = 0; i < 8; i++) {
      000128 0E               [12]  581 	inc	r6
      000129 BE 08 00         [24]  582 	cjne	r6,#0x08,00119$
      00012C                        583 00119$:
      00012C 40 DD            [24]  584 	jc	00102$
                                    585 ;	main.c:62: SDA = 1; SCL = 1; delay_us(5); // 等待 ACK
                                    586 ;	assignBit
      00012E D2 B6            [12]  587 	setb	_SDA
                                    588 ;	assignBit
      000130 D2 B7            [12]  589 	setb	_SCL
      000132 90 00 05         [24]  590 	mov	dptr,#0x0005
      000135 12 00 A8         [24]  591 	lcall	_delay_us
                                    592 ;	main.c:63: return !SDA; // 傳回是否接收到 ACK（0 表示成功）
      000138 A2 B6            [12]  593 	mov	c,_SDA
      00013A B3               [12]  594 	cpl	c
      00013B 92 00            [24]  595 	mov  _i2c_write_sloc0_1_0,c
      00013D E4               [12]  596 	clr	a
      00013E 33               [12]  597 	rlc	a
      00013F F5 82            [12]  598 	mov	dpl,a
                                    599 ;	main.c:64: }
      000141 22               [24]  600 	ret
                                    601 ;------------------------------------------------------------
                                    602 ;Allocation info for local variables in function 'i2c_read'
                                    603 ;------------------------------------------------------------
                                    604 ;ack           Allocated to registers r7 
                                    605 ;i             Allocated to registers r5 
                                    606 ;dat           Allocated to registers r6 
                                    607 ;------------------------------------------------------------
                                    608 ;	main.c:65: unsigned char i2c_read(unsigned char ack) {
                                    609 ;	-----------------------------------------
                                    610 ;	 function i2c_read
                                    611 ;	-----------------------------------------
      000142                        612 _i2c_read:
      000142 AF 82            [24]  613 	mov	r7, dpl
                                    614 ;	main.c:66: unsigned char i, dat = 0;
      000144 7E 00            [12]  615 	mov	r6,#0x00
                                    616 ;	main.c:67: SDA = 1; // 設為輸入
                                    617 ;	assignBit
      000146 D2 B6            [12]  618 	setb	_SDA
                                    619 ;	main.c:68: for (i = 0; i < 8; i++) {
      000148 7D 00            [12]  620 	mov	r5,#0x00
      00014A                        621 00104$:
                                    622 ;	main.c:69: dat <<= 1;
      00014A EE               [12]  623 	mov	a,r6
      00014B 2E               [12]  624 	add	a,r6
      00014C FE               [12]  625 	mov	r6,a
                                    626 ;	main.c:70: SCL = 1; delay_us(5);
                                    627 ;	assignBit
      00014D D2 B7            [12]  628 	setb	_SCL
      00014F 90 00 05         [24]  629 	mov	dptr,#0x0005
      000152 C0 07            [24]  630 	push	ar7
      000154 C0 06            [24]  631 	push	ar6
      000156 C0 05            [24]  632 	push	ar5
      000158 12 00 A8         [24]  633 	lcall	_delay_us
      00015B D0 05            [24]  634 	pop	ar5
      00015D D0 06            [24]  635 	pop	ar6
      00015F D0 07            [24]  636 	pop	ar7
                                    637 ;	main.c:71: if (SDA) dat |= 1;
      000161 30 B6 03         [24]  638 	jnb	_SDA,00102$
      000164 43 06 01         [24]  639 	orl	ar6,#0x01
      000167                        640 00102$:
                                    641 ;	main.c:72: SCL = 0; delay_us(5);
                                    642 ;	assignBit
      000167 C2 B7            [12]  643 	clr	_SCL
      000169 90 00 05         [24]  644 	mov	dptr,#0x0005
      00016C C0 07            [24]  645 	push	ar7
      00016E C0 06            [24]  646 	push	ar6
      000170 C0 05            [24]  647 	push	ar5
      000172 12 00 A8         [24]  648 	lcall	_delay_us
      000175 D0 05            [24]  649 	pop	ar5
      000177 D0 06            [24]  650 	pop	ar6
      000179 D0 07            [24]  651 	pop	ar7
                                    652 ;	main.c:68: for (i = 0; i < 8; i++) {
      00017B 0D               [12]  653 	inc	r5
      00017C BD 08 00         [24]  654 	cjne	r5,#0x08,00128$
      00017F                        655 00128$:
      00017F 40 C9            [24]  656 	jc	00104$
                                    657 ;	main.c:74: SDA = !ack; // 傳送 ACK 或 NACK
      000181 EF               [12]  658 	mov	a,r7
      000182 B4 01 00         [24]  659 	cjne	a,#0x01,00130$
      000185                        660 00130$:
      000185 92 01            [24]  661 	mov  _i2c_read_sloc0_1_0,c
      000187 E4               [12]  662 	clr	a
      000188 33               [12]  663 	rlc	a
      000189 24 FF            [12]  664 	add	a,#0xff
      00018B 92 B6            [24]  665 	mov	_SDA,c
                                    666 ;	main.c:75: SCL = 1; delay_us(5); SCL = 0;
                                    667 ;	assignBit
      00018D D2 B7            [12]  668 	setb	_SCL
      00018F 90 00 05         [24]  669 	mov	dptr,#0x0005
      000192 C0 06            [24]  670 	push	ar6
      000194 12 00 A8         [24]  671 	lcall	_delay_us
      000197 D0 06            [24]  672 	pop	ar6
                                    673 ;	assignBit
      000199 C2 B7            [12]  674 	clr	_SCL
                                    675 ;	main.c:76: SDA = 1; // 釋放 SDA
                                    676 ;	assignBit
      00019B D2 B6            [12]  677 	setb	_SDA
                                    678 ;	main.c:77: return dat;
      00019D 8E 82            [24]  679 	mov	dpl, r6
                                    680 ;	main.c:78: }
      00019F 22               [24]  681 	ret
                                    682 ;------------------------------------------------------------
                                    683 ;Allocation info for local variables in function 'eeprom_write'
                                    684 ;------------------------------------------------------------
                                    685 ;dat           Allocated with name '_eeprom_write_PARM_2'
                                    686 ;addr          Allocated to registers r7 
                                    687 ;------------------------------------------------------------
                                    688 ;	main.c:83: void eeprom_write(unsigned char addr, unsigned char dat) {
                                    689 ;	-----------------------------------------
                                    690 ;	 function eeprom_write
                                    691 ;	-----------------------------------------
      0001A0                        692 _eeprom_write:
      0001A0 AF 82            [24]  693 	mov	r7, dpl
                                    694 ;	main.c:84: i2c_start();
      0001A2 C0 07            [24]  695 	push	ar7
      0001A4 12 00 DE         [24]  696 	lcall	_i2c_start
                                    697 ;	main.c:85: i2c_write(EEPROM_ADDR_WRITE); // 發送寫地址
      0001A7 75 82 A0         [24]  698 	mov	dpl, #0xa0
      0001AA 12 01 07         [24]  699 	lcall	_i2c_write
      0001AD D0 07            [24]  700 	pop	ar7
                                    701 ;	main.c:86: i2c_write(addr);              // 發送內部地址
      0001AF 8F 82            [24]  702 	mov	dpl, r7
      0001B1 12 01 07         [24]  703 	lcall	_i2c_write
                                    704 ;	main.c:87: i2c_write(dat);               // 發送資料
      0001B4 85 08 82         [24]  705 	mov	dpl, _eeprom_write_PARM_2
      0001B7 12 01 07         [24]  706 	lcall	_i2c_write
                                    707 ;	main.c:88: i2c_stop();
      0001BA 12 00 F3         [24]  708 	lcall	_i2c_stop
                                    709 ;	main.c:89: delay_ms(10); // EEPROM 寫入需要時間
      0001BD 90 00 0A         [24]  710 	mov	dptr,#0x000a
                                    711 ;	main.c:90: }
      0001C0 02 00 BA         [24]  712 	ljmp	_delay_ms
                                    713 ;------------------------------------------------------------
                                    714 ;Allocation info for local variables in function 'eeprom_read'
                                    715 ;------------------------------------------------------------
                                    716 ;addr          Allocated to registers r7 
                                    717 ;dat           Allocated to registers r7 
                                    718 ;------------------------------------------------------------
                                    719 ;	main.c:91: unsigned char eeprom_read(unsigned char addr) {
                                    720 ;	-----------------------------------------
                                    721 ;	 function eeprom_read
                                    722 ;	-----------------------------------------
      0001C3                        723 _eeprom_read:
      0001C3 AF 82            [24]  724 	mov	r7, dpl
                                    725 ;	main.c:93: i2c_start();
      0001C5 C0 07            [24]  726 	push	ar7
      0001C7 12 00 DE         [24]  727 	lcall	_i2c_start
                                    728 ;	main.c:94: i2c_write(EEPROM_ADDR_WRITE); // 發送寫地址（設定地址）
      0001CA 75 82 A0         [24]  729 	mov	dpl, #0xa0
      0001CD 12 01 07         [24]  730 	lcall	_i2c_write
      0001D0 D0 07            [24]  731 	pop	ar7
                                    732 ;	main.c:95: i2c_write(addr);              // 發送欲讀取的內部地址
      0001D2 8F 82            [24]  733 	mov	dpl, r7
      0001D4 12 01 07         [24]  734 	lcall	_i2c_write
                                    735 ;	main.c:96: i2c_start();
      0001D7 12 00 DE         [24]  736 	lcall	_i2c_start
                                    737 ;	main.c:97: i2c_write(EEPROM_ADDR_READ);  // 發送讀地址
      0001DA 75 82 A1         [24]  738 	mov	dpl, #0xa1
      0001DD 12 01 07         [24]  739 	lcall	_i2c_write
                                    740 ;	main.c:98: dat = i2c_read(0);            // 讀取資料
      0001E0 75 82 00         [24]  741 	mov	dpl, #0x00
      0001E3 12 01 42         [24]  742 	lcall	_i2c_read
      0001E6 AF 82            [24]  743 	mov	r7, dpl
                                    744 ;	main.c:99: i2c_stop();
      0001E8 C0 07            [24]  745 	push	ar7
      0001EA 12 00 F3         [24]  746 	lcall	_i2c_stop
      0001ED D0 07            [24]  747 	pop	ar7
                                    748 ;	main.c:100: return dat;
      0001EF 8F 82            [24]  749 	mov	dpl, r7
                                    750 ;	main.c:101: }
      0001F1 22               [24]  751 	ret
                                    752 ;------------------------------------------------------------
                                    753 ;Allocation info for local variables in function 'ds1302_write_byte'
                                    754 ;------------------------------------------------------------
                                    755 ;dat           Allocated with name '_ds1302_write_byte_PARM_2'
                                    756 ;cmd           Allocated to registers r7 
                                    757 ;i             Allocated to registers r6 
                                    758 ;------------------------------------------------------------
                                    759 ;	main.c:106: void ds1302_write_byte(unsigned char cmd, unsigned char dat) {
                                    760 ;	-----------------------------------------
                                    761 ;	 function ds1302_write_byte
                                    762 ;	-----------------------------------------
      0001F2                        763 _ds1302_write_byte:
      0001F2 AF 82            [24]  764 	mov	r7, dpl
                                    765 ;	main.c:108: RST = 1; // 啟用通訊
                                    766 ;	assignBit
      0001F4 D2 95            [12]  767 	setb	_RST
                                    768 ;	main.c:109: for (i = 0; i < 8; i++) { // 傳送命令
      0001F6 7E 00            [12]  769 	mov	r6,#0x00
      0001F8                        770 00103$:
                                    771 ;	main.c:110: IO = cmd & 0x01;
      0001F8 EF               [12]  772 	mov	a,r7
      0001F9 54 01            [12]  773 	anl	a,#0x01
                                    774 ;	assignBit
      0001FB 24 FF            [12]  775 	add	a,#0xff
      0001FD 92 94            [24]  776 	mov	_IO,c
                                    777 ;	main.c:111: SCLK = 1; delay_us(5); SCLK = 0;
                                    778 ;	assignBit
      0001FF D2 93            [12]  779 	setb	_SCLK
      000201 90 00 05         [24]  780 	mov	dptr,#0x0005
      000204 C0 07            [24]  781 	push	ar7
      000206 C0 06            [24]  782 	push	ar6
      000208 12 00 A8         [24]  783 	lcall	_delay_us
      00020B D0 06            [24]  784 	pop	ar6
      00020D D0 07            [24]  785 	pop	ar7
                                    786 ;	assignBit
      00020F C2 93            [12]  787 	clr	_SCLK
                                    788 ;	main.c:112: cmd >>= 1;
      000211 EF               [12]  789 	mov	a,r7
      000212 C3               [12]  790 	clr	c
      000213 13               [12]  791 	rrc	a
      000214 FF               [12]  792 	mov	r7,a
                                    793 ;	main.c:109: for (i = 0; i < 8; i++) { // 傳送命令
      000215 0E               [12]  794 	inc	r6
      000216 BE 08 00         [24]  795 	cjne	r6,#0x08,00135$
      000219                        796 00135$:
      000219 40 DD            [24]  797 	jc	00103$
                                    798 ;	main.c:114: for (i = 0; i < 8; i++) { // 傳送資料
      00021B 7F 00            [12]  799 	mov	r7,#0x00
      00021D                        800 00105$:
                                    801 ;	main.c:115: IO = dat & 0x01;
      00021D E5 09            [12]  802 	mov	a,_ds1302_write_byte_PARM_2
      00021F 54 01            [12]  803 	anl	a,#0x01
                                    804 ;	assignBit
      000221 24 FF            [12]  805 	add	a,#0xff
      000223 92 94            [24]  806 	mov	_IO,c
                                    807 ;	main.c:116: SCLK = 1; delay_us(5); SCLK = 0;
                                    808 ;	assignBit
      000225 D2 93            [12]  809 	setb	_SCLK
      000227 90 00 05         [24]  810 	mov	dptr,#0x0005
      00022A C0 07            [24]  811 	push	ar7
      00022C 12 00 A8         [24]  812 	lcall	_delay_us
      00022F D0 07            [24]  813 	pop	ar7
                                    814 ;	assignBit
      000231 C2 93            [12]  815 	clr	_SCLK
                                    816 ;	main.c:117: dat >>= 1;
      000233 E5 09            [12]  817 	mov	a,_ds1302_write_byte_PARM_2
      000235 C3               [12]  818 	clr	c
      000236 13               [12]  819 	rrc	a
      000237 F5 09            [12]  820 	mov	_ds1302_write_byte_PARM_2,a
                                    821 ;	main.c:114: for (i = 0; i < 8; i++) { // 傳送資料
      000239 0F               [12]  822 	inc	r7
      00023A BF 08 00         [24]  823 	cjne	r7,#0x08,00137$
      00023D                        824 00137$:
      00023D 40 DE            [24]  825 	jc	00105$
                                    826 ;	main.c:119: RST = 0; // 結束通訊
                                    827 ;	assignBit
      00023F C2 95            [12]  828 	clr	_RST
                                    829 ;	main.c:120: }
      000241 22               [24]  830 	ret
                                    831 ;------------------------------------------------------------
                                    832 ;Allocation info for local variables in function 'ds1302_read_byte'
                                    833 ;------------------------------------------------------------
                                    834 ;cmd           Allocated to registers r7 
                                    835 ;i             Allocated to registers r5 
                                    836 ;dat           Allocated to registers r6 
                                    837 ;------------------------------------------------------------
                                    838 ;	main.c:121: unsigned char ds1302_read_byte(unsigned char cmd) {
                                    839 ;	-----------------------------------------
                                    840 ;	 function ds1302_read_byte
                                    841 ;	-----------------------------------------
      000242                        842 _ds1302_read_byte:
      000242 AF 82            [24]  843 	mov	r7, dpl
                                    844 ;	main.c:122: unsigned char i, dat = 0;
      000244 7E 00            [12]  845 	mov	r6,#0x00
                                    846 ;	main.c:123: cmd |= 0x01; // 讀取命令需設 LSB = 1
      000246 43 07 01         [24]  847 	orl	ar7,#0x01
                                    848 ;	main.c:124: RST = 1;
                                    849 ;	assignBit
      000249 D2 95            [12]  850 	setb	_RST
                                    851 ;	main.c:125: for (i = 0; i < 8; i++) { // 傳送命令
      00024B 7D 00            [12]  852 	mov	r5,#0x00
      00024D                        853 00105$:
                                    854 ;	main.c:126: IO = cmd & 0x01;
      00024D EF               [12]  855 	mov	a,r7
      00024E 54 01            [12]  856 	anl	a,#0x01
                                    857 ;	assignBit
      000250 24 FF            [12]  858 	add	a,#0xff
      000252 92 94            [24]  859 	mov	_IO,c
                                    860 ;	main.c:127: SCLK = 1; delay_us(5); SCLK = 0;
                                    861 ;	assignBit
      000254 D2 93            [12]  862 	setb	_SCLK
      000256 90 00 05         [24]  863 	mov	dptr,#0x0005
      000259 C0 07            [24]  864 	push	ar7
      00025B C0 06            [24]  865 	push	ar6
      00025D C0 05            [24]  866 	push	ar5
      00025F 12 00 A8         [24]  867 	lcall	_delay_us
      000262 D0 05            [24]  868 	pop	ar5
      000264 D0 06            [24]  869 	pop	ar6
      000266 D0 07            [24]  870 	pop	ar7
                                    871 ;	assignBit
      000268 C2 93            [12]  872 	clr	_SCLK
                                    873 ;	main.c:128: cmd >>= 1;
      00026A EF               [12]  874 	mov	a,r7
      00026B C3               [12]  875 	clr	c
      00026C 13               [12]  876 	rrc	a
      00026D FF               [12]  877 	mov	r7,a
                                    878 ;	main.c:125: for (i = 0; i < 8; i++) { // 傳送命令
      00026E 0D               [12]  879 	inc	r5
      00026F BD 08 00         [24]  880 	cjne	r5,#0x08,00148$
      000272                        881 00148$:
      000272 40 D9            [24]  882 	jc	00105$
                                    883 ;	main.c:130: for (i = 0; i < 8; i++) { // 讀取資料
      000274 7F 00            [12]  884 	mov	r7,#0x00
      000276                        885 00107$:
                                    886 ;	main.c:131: dat >>= 1;
                                    887 ;	main.c:132: if (IO) dat |= 0x80;
      000276 EE               [12]  888 	mov	a,r6
      000277 A2 94            [12]  889 	mov	c,_IO
      000279 13               [12]  890 	rrc	a
      00027A FE               [12]  891 	mov	r6,a
                                    892 ;	main.c:133: SCLK = 1; delay_us(5); SCLK = 0;
                                    893 ;	assignBit
      00027B D2 93            [12]  894 	setb	_SCLK
      00027D 90 00 05         [24]  895 	mov	dptr,#0x0005
      000280 C0 07            [24]  896 	push	ar7
      000282 C0 06            [24]  897 	push	ar6
      000284 12 00 A8         [24]  898 	lcall	_delay_us
      000287 D0 06            [24]  899 	pop	ar6
      000289 D0 07            [24]  900 	pop	ar7
                                    901 ;	assignBit
      00028B C2 93            [12]  902 	clr	_SCLK
                                    903 ;	main.c:130: for (i = 0; i < 8; i++) { // 讀取資料
      00028D 0F               [12]  904 	inc	r7
      00028E BF 08 00         [24]  905 	cjne	r7,#0x08,00151$
      000291                        906 00151$:
      000291 40 E3            [24]  907 	jc	00107$
                                    908 ;	main.c:135: RST = 0;
                                    909 ;	assignBit
      000293 C2 95            [12]  910 	clr	_RST
                                    911 ;	main.c:136: return dat;
      000295 8E 82            [24]  912 	mov	dpl, r6
                                    913 ;	main.c:137: }
      000297 22               [24]  914 	ret
                                    915 ;------------------------------------------------------------
                                    916 ;Allocation info for local variables in function 'validate_bcd'
                                    917 ;------------------------------------------------------------
                                    918 ;max10         Allocated with name '_validate_bcd_PARM_2'
                                    919 ;bcd           Allocated to registers r7 
                                    920 ;------------------------------------------------------------
                                    921 ;	main.c:142: unsigned char validate_bcd(unsigned char bcd, unsigned char max10) {
                                    922 ;	-----------------------------------------
                                    923 ;	 function validate_bcd
                                    924 ;	-----------------------------------------
      000298                        925 _validate_bcd:
      000298 AF 82            [24]  926 	mov	r7, dpl
                                    927 ;	main.c:143: if ((bcd & 0x0F) > 9 || (bcd >> 4) > max10) return 0x00;
      00029A 8F 06            [24]  928 	mov	ar6,r7
      00029C 53 06 0F         [24]  929 	anl	ar6,#0x0f
      00029F EE               [12]  930 	mov	a,r6
      0002A0 24 F6            [12]  931 	add	a,#0xff - 0x09
      0002A2 40 0B            [24]  932 	jc	00101$
      0002A4 EF               [12]  933 	mov	a,r7
      0002A5 C4               [12]  934 	swap	a
      0002A6 54 0F            [12]  935 	anl	a,#0x0f
      0002A8 FE               [12]  936 	mov	r6,a
      0002A9 C3               [12]  937 	clr	c
      0002AA E5 16            [12]  938 	mov	a,_validate_bcd_PARM_2
      0002AC 9E               [12]  939 	subb	a,r6
      0002AD 50 04            [24]  940 	jnc	00102$
      0002AF                        941 00101$:
      0002AF 75 82 00         [24]  942 	mov	dpl, #0x00
      0002B2 22               [24]  943 	ret
      0002B3                        944 00102$:
                                    945 ;	main.c:144: return bcd;
      0002B3 8F 82            [24]  946 	mov	dpl, r7
                                    947 ;	main.c:145: }
      0002B5 22               [24]  948 	ret
                                    949 ;------------------------------------------------------------
                                    950 ;Allocation info for local variables in function 'write_time_to_ds1302'
                                    951 ;------------------------------------------------------------
                                    952 ;m             Allocated with name '_write_time_to_ds1302_PARM_2'
                                    953 ;s             Allocated with name '_write_time_to_ds1302_PARM_3'
                                    954 ;h             Allocated to registers r7 
                                    955 ;------------------------------------------------------------
                                    956 ;	main.c:150: void write_time_to_ds1302(unsigned char h, unsigned char m, unsigned char s) {
                                    957 ;	-----------------------------------------
                                    958 ;	 function write_time_to_ds1302
                                    959 ;	-----------------------------------------
      0002B6                        960 _write_time_to_ds1302:
      0002B6 AF 82            [24]  961 	mov	r7, dpl
                                    962 ;	main.c:151: ds1302_write_byte(DS1302_CTRL, 0x00);        // 開啟寫入
      0002B8 75 09 00         [24]  963 	mov	_ds1302_write_byte_PARM_2,#0x00
      0002BB 75 82 8E         [24]  964 	mov	dpl, #0x8e
      0002BE C0 07            [24]  965 	push	ar7
      0002C0 12 01 F2         [24]  966 	lcall	_ds1302_write_byte
                                    967 ;	main.c:152: ds1302_write_byte(DS1302_SEC, s & 0x7F);     // 清除 CH bit，確保時鐘啟動
      0002C3 E5 0B            [12]  968 	mov	a,_write_time_to_ds1302_PARM_3
      0002C5 54 7F            [12]  969 	anl	a,#0x7f
      0002C7 F5 09            [12]  970 	mov	_ds1302_write_byte_PARM_2,a
      0002C9 75 82 80         [24]  971 	mov	dpl, #0x80
      0002CC 12 01 F2         [24]  972 	lcall	_ds1302_write_byte
                                    973 ;	main.c:153: ds1302_write_byte(DS1302_MIN, m);
      0002CF 85 0A 09         [24]  974 	mov	_ds1302_write_byte_PARM_2,_write_time_to_ds1302_PARM_2
      0002D2 75 82 82         [24]  975 	mov	dpl, #0x82
      0002D5 12 01 F2         [24]  976 	lcall	_ds1302_write_byte
      0002D8 D0 07            [24]  977 	pop	ar7
                                    978 ;	main.c:154: ds1302_write_byte(DS1302_HOUR, h);
      0002DA 8F 09            [24]  979 	mov	_ds1302_write_byte_PARM_2,r7
      0002DC 75 82 84         [24]  980 	mov	dpl, #0x84
      0002DF 12 01 F2         [24]  981 	lcall	_ds1302_write_byte
                                    982 ;	main.c:155: ds1302_write_byte(DS1302_CTRL, 0x80);        // 關閉寫入
      0002E2 75 09 80         [24]  983 	mov	_ds1302_write_byte_PARM_2,#0x80
      0002E5 75 82 8E         [24]  984 	mov	dpl, #0x8e
                                    985 ;	main.c:156: }
      0002E8 02 01 F2         [24]  986 	ljmp	_ds1302_write_byte
                                    987 ;------------------------------------------------------------
                                    988 ;Allocation info for local variables in function 'display_time'
                                    989 ;------------------------------------------------------------
                                    990 ;m             Allocated with name '_display_time_PARM_2'
                                    991 ;s             Allocated with name '_display_time_PARM_3'
                                    992 ;h             Allocated to registers r7 
                                    993 ;i             Allocated to registers r6 
                                    994 ;digits        Allocated with name '_display_time_digits_10000_38'
                                    995 ;k             Allocated to registers r7 
                                    996 ;------------------------------------------------------------
                                    997 ;	main.c:162: void display_time(unsigned char h, unsigned char m, unsigned char s) {
                                    998 ;	-----------------------------------------
                                    999 ;	 function display_time
                                   1000 ;	-----------------------------------------
      0002EB                       1001 _display_time:
                                   1002 ;	main.c:165: digits[0] = h >> 4;
      0002EB E5 82            [12] 1003 	mov	a,dpl
      0002ED FF               [12] 1004 	mov	r7,a
      0002EE C4               [12] 1005 	swap	a
      0002EF 54 0F            [12] 1006 	anl	a,#0x0f
      0002F1 F5 0E            [12] 1007 	mov	_display_time_digits_10000_38, a
                                   1008 ;	main.c:166: digits[1] = h & 0x0F;
      0002F3 74 0F            [12] 1009 	mov	a,#0x0f
      0002F5 5F               [12] 1010 	anl	a,r7
      0002F6 F5 0F            [12] 1011 	mov	(_display_time_digits_10000_38 + 0x0001),a
                                   1012 ;	main.c:167: digits[2] = 0xFF; // 分隔符號（-）
      0002F8 75 10 FF         [24] 1013 	mov	(_display_time_digits_10000_38 + 0x0002),#0xff
                                   1014 ;	main.c:168: digits[3] = m >> 4;
      0002FB E5 0C            [12] 1015 	mov	a,_display_time_PARM_2
      0002FD C4               [12] 1016 	swap	a
      0002FE 54 0F            [12] 1017 	anl	a,#0x0f
      000300 F5 11            [12] 1018 	mov	(_display_time_digits_10000_38 + 0x0003), a
                                   1019 ;	main.c:169: digits[4] = m & 0x0F;
      000302 E5 0C            [12] 1020 	mov	a,_display_time_PARM_2
      000304 54 0F            [12] 1021 	anl	a,#0x0f
      000306 F5 12            [12] 1022 	mov	(_display_time_digits_10000_38 + 0x0004),a
                                   1023 ;	main.c:170: digits[5] = 0xFF; // 分隔符號（-）
      000308 75 13 FF         [24] 1024 	mov	(_display_time_digits_10000_38 + 0x0005),#0xff
                                   1025 ;	main.c:171: digits[6] = s >> 4;
      00030B E5 0D            [12] 1026 	mov	a,_display_time_PARM_3
      00030D C4               [12] 1027 	swap	a
      00030E 54 0F            [12] 1028 	anl	a,#0x0f
      000310 F5 14            [12] 1029 	mov	(_display_time_digits_10000_38 + 0x0006), a
                                   1030 ;	main.c:172: digits[7] = s & 0x0F;
      000312 E5 0D            [12] 1031 	mov	a,_display_time_PARM_3
      000314 54 0F            [12] 1032 	anl	a,#0x0f
      000316 F5 15            [12] 1033 	mov	(_display_time_digits_10000_38 + 0x0007),a
                                   1034 ;	main.c:175: for (unsigned char k = 0; k < 10; k++) {
      000318 7F 00            [12] 1035 	mov	r7,#0x00
      00031A                       1036 00106$:
      00031A BF 0A 00         [24] 1037 	cjne	r7,#0x0a,00144$
      00031D                       1038 00144$:
      00031D 50 38            [24] 1039 	jnc	00108$
                                   1040 ;	main.c:176: for (i = 0; i < 8; i++) {
      00031F 7E 00            [12] 1041 	mov	r6,#0x00
      000321                       1042 00103$:
                                   1043 ;	main.c:177: P1 = digitSelect[i]; // 選擇哪一位數碼管
      000321 EE               [12] 1044 	mov	a,r6
      000322 90 04 17         [24] 1045 	mov	dptr,#_digitSelect
      000325 93               [24] 1046 	movc	a,@a+dptr
      000326 F5 90            [12] 1047 	mov	_P1,a
                                   1048 ;	main.c:178: P2 = (digits[i] == 0xFF) ? seg_dash : seg[digits[i]]; // 顯示數字或 dash
      000328 EE               [12] 1049 	mov	a,r6
      000329 24 0E            [12] 1050 	add	a, #_display_time_digits_10000_38
      00032B F9               [12] 1051 	mov	r1,a
      00032C 87 05            [24] 1052 	mov	ar5,@r1
      00032E BD FF 04         [24] 1053 	cjne	r5,#0xff,00110$
      000331 7C 40            [12] 1054 	mov	r4,#0x40
      000333 80 06            [24] 1055 	sjmp	00111$
      000335                       1056 00110$:
      000335 ED               [12] 1057 	mov	a,r5
      000336 90 04 0C         [24] 1058 	mov	dptr,#_seg
      000339 93               [24] 1059 	movc	a,@a+dptr
      00033A FC               [12] 1060 	mov	r4,a
      00033B                       1061 00111$:
      00033B 8C A0            [24] 1062 	mov	_P2,r4
                                   1063 ;	main.c:179: delay_ms(2);
      00033D 90 00 02         [24] 1064 	mov	dptr,#0x0002
      000340 C0 07            [24] 1065 	push	ar7
      000342 C0 06            [24] 1066 	push	ar6
      000344 12 00 BA         [24] 1067 	lcall	_delay_ms
      000347 D0 06            [24] 1068 	pop	ar6
      000349 D0 07            [24] 1069 	pop	ar7
                                   1070 ;	main.c:180: P2 = 0x00; // 熄滅段碼
      00034B 75 A0 00         [24] 1071 	mov	_P2,#0x00
                                   1072 ;	main.c:176: for (i = 0; i < 8; i++) {
      00034E 0E               [12] 1073 	inc	r6
      00034F BE 08 00         [24] 1074 	cjne	r6,#0x08,00148$
      000352                       1075 00148$:
      000352 40 CD            [24] 1076 	jc	00103$
                                   1077 ;	main.c:175: for (unsigned char k = 0; k < 10; k++) {
      000354 0F               [12] 1078 	inc	r7
      000355 80 C3            [24] 1079 	sjmp	00106$
      000357                       1080 00108$:
                                   1081 ;	main.c:183: }
      000357 22               [24] 1082 	ret
                                   1083 ;------------------------------------------------------------
                                   1084 ;Allocation info for local variables in function 'keypad_button0_pressed'
                                   1085 ;------------------------------------------------------------
                                   1086 ;	main.c:188: unsigned char keypad_button0_pressed() {
                                   1087 ;	-----------------------------------------
                                   1088 ;	 function keypad_button0_pressed
                                   1089 ;	-----------------------------------------
      000358                       1090 _keypad_button0_pressed:
                                   1091 ;	main.c:189: return !(P0 & 0x01); // 若 P0.0 為 0 表示按下
      000358 E5 80            [12] 1092 	mov	a,_P0
      00035A 54 01            [12] 1093 	anl	a,#0x01
      00035C B4 01 00         [24] 1094 	cjne	a,#0x01,00103$
      00035F                       1095 00103$:
      00035F 92 02            [24] 1096 	mov  _keypad_button0_pressed_sloc0_1_0,c
      000361 E4               [12] 1097 	clr	a
      000362 33               [12] 1098 	rlc	a
      000363 F5 82            [12] 1099 	mov	dpl,a
                                   1100 ;	main.c:190: }
      000365 22               [24] 1101 	ret
                                   1102 ;------------------------------------------------------------
                                   1103 ;Allocation info for local variables in function 'main'
                                   1104 ;------------------------------------------------------------
                                   1105 ;h             Allocated to registers r5 
                                   1106 ;m             Allocated to registers r6 
                                   1107 ;s             Allocated to registers r7 
                                   1108 ;------------------------------------------------------------
                                   1109 ;	main.c:195: void main() {
                                   1110 ;	-----------------------------------------
                                   1111 ;	 function main
                                   1112 ;	-----------------------------------------
      000366                       1113 _main:
                                   1114 ;	main.c:198: P2 = 0x00; // 清空顯示
      000366 75 A0 00         [24] 1115 	mov	_P2,#0x00
                                   1116 ;	main.c:201: h = validate_bcd(eeprom_read(0x00), 2);
      000369 75 82 00         [24] 1117 	mov	dpl, #0x00
      00036C 12 01 C3         [24] 1118 	lcall	_eeprom_read
      00036F 75 16 02         [24] 1119 	mov	_validate_bcd_PARM_2,#0x02
      000372 12 02 98         [24] 1120 	lcall	_validate_bcd
      000375 AF 82            [24] 1121 	mov	r7, dpl
                                   1122 ;	main.c:202: m = validate_bcd(eeprom_read(0x01), 5);
      000377 75 82 01         [24] 1123 	mov	dpl, #0x01
      00037A C0 07            [24] 1124 	push	ar7
      00037C 12 01 C3         [24] 1125 	lcall	_eeprom_read
      00037F 75 16 05         [24] 1126 	mov	_validate_bcd_PARM_2,#0x05
      000382 12 02 98         [24] 1127 	lcall	_validate_bcd
      000385 AE 82            [24] 1128 	mov	r6, dpl
                                   1129 ;	main.c:203: s = validate_bcd(eeprom_read(0x02), 5);
      000387 75 82 02         [24] 1130 	mov	dpl, #0x02
      00038A C0 06            [24] 1131 	push	ar6
      00038C 12 01 C3         [24] 1132 	lcall	_eeprom_read
      00038F 75 16 05         [24] 1133 	mov	_validate_bcd_PARM_2,#0x05
      000392 12 02 98         [24] 1134 	lcall	_validate_bcd
      000395 85 82 0B         [24] 1135 	mov	_write_time_to_ds1302_PARM_3,dpl
      000398 D0 06            [24] 1136 	pop	ar6
      00039A D0 07            [24] 1137 	pop	ar7
                                   1138 ;	main.c:206: write_time_to_ds1302(h, m, s);
      00039C 8E 0A            [24] 1139 	mov	_write_time_to_ds1302_PARM_2,r6
      00039E 8F 82            [24] 1140 	mov	dpl, r7
      0003A0 12 02 B6         [24] 1141 	lcall	_write_time_to_ds1302
                                   1142 ;	main.c:208: while (1) {
      0003A3                       1143 00107$:
                                   1144 ;	main.c:210: s = ds1302_read_byte(DS1302_SEC);
      0003A3 75 82 80         [24] 1145 	mov	dpl, #0x80
      0003A6 12 02 42         [24] 1146 	lcall	_ds1302_read_byte
      0003A9 AF 82            [24] 1147 	mov	r7, dpl
                                   1148 ;	main.c:211: m = ds1302_read_byte(DS1302_MIN);
      0003AB 75 82 82         [24] 1149 	mov	dpl, #0x82
      0003AE C0 07            [24] 1150 	push	ar7
      0003B0 12 02 42         [24] 1151 	lcall	_ds1302_read_byte
      0003B3 AE 82            [24] 1152 	mov	r6, dpl
                                   1153 ;	main.c:212: h = ds1302_read_byte(DS1302_HOUR);
      0003B5 75 82 84         [24] 1154 	mov	dpl, #0x84
      0003B8 C0 06            [24] 1155 	push	ar6
      0003BA 12 02 42         [24] 1156 	lcall	_ds1302_read_byte
      0003BD AD 82            [24] 1157 	mov	r5, dpl
      0003BF D0 06            [24] 1158 	pop	ar6
      0003C1 D0 07            [24] 1159 	pop	ar7
                                   1160 ;	main.c:213: display_time(h, m, s);
      0003C3 8E 0C            [24] 1161 	mov	_display_time_PARM_2,r6
      0003C5 8F 0D            [24] 1162 	mov	_display_time_PARM_3,r7
      0003C7 8D 82            [24] 1163 	mov	dpl, r5
      0003C9 C0 07            [24] 1164 	push	ar7
      0003CB C0 06            [24] 1165 	push	ar6
      0003CD C0 05            [24] 1166 	push	ar5
      0003CF 12 02 EB         [24] 1167 	lcall	_display_time
                                   1168 ;	main.c:216: if (keypad_button0_pressed()) {
      0003D2 12 03 58         [24] 1169 	lcall	_keypad_button0_pressed
      0003D5 E5 82            [12] 1170 	mov	a, dpl
      0003D7 D0 05            [24] 1171 	pop	ar5
      0003D9 D0 06            [24] 1172 	pop	ar6
      0003DB D0 07            [24] 1173 	pop	ar7
      0003DD 60 C4            [24] 1174 	jz	00107$
                                   1175 ;	main.c:218: eeprom_write(0x00, h);
      0003DF 8D 08            [24] 1176 	mov	_eeprom_write_PARM_2,r5
      0003E1 75 82 00         [24] 1177 	mov	dpl, #0x00
      0003E4 C0 07            [24] 1178 	push	ar7
      0003E6 C0 06            [24] 1179 	push	ar6
      0003E8 12 01 A0         [24] 1180 	lcall	_eeprom_write
      0003EB D0 06            [24] 1181 	pop	ar6
                                   1182 ;	main.c:219: eeprom_write(0x01, m);
      0003ED 8E 08            [24] 1183 	mov	_eeprom_write_PARM_2,r6
      0003EF 75 82 01         [24] 1184 	mov	dpl, #0x01
      0003F2 12 01 A0         [24] 1185 	lcall	_eeprom_write
      0003F5 D0 07            [24] 1186 	pop	ar7
                                   1187 ;	main.c:220: eeprom_write(0x02, s);
      0003F7 8F 08            [24] 1188 	mov	_eeprom_write_PARM_2,r7
      0003F9 75 82 02         [24] 1189 	mov	dpl, #0x02
      0003FC 12 01 A0         [24] 1190 	lcall	_eeprom_write
                                   1191 ;	main.c:221: while (keypad_button0_pressed()); // 等待按鍵放開
      0003FF                       1192 00101$:
      0003FF 12 03 58         [24] 1193 	lcall	_keypad_button0_pressed
      000402 E5 82            [12] 1194 	mov	a, dpl
      000404 70 F9            [24] 1195 	jnz	00101$
                                   1196 ;	main.c:224: }
      000406 80 9B            [24] 1197 	sjmp	00107$
                                   1198 	.area CSEG    (CODE)
                                   1199 	.area CONST   (CODE)
                                   1200 	.area CONST   (CODE)
      00040C                       1201 _seg:
      00040C 3F                    1202 	.db #0x3f	; 63
      00040D 06                    1203 	.db #0x06	; 6
      00040E 5B                    1204 	.db #0x5b	; 91
      00040F 4F                    1205 	.db #0x4f	; 79	'O'
      000410 66                    1206 	.db #0x66	; 102	'f'
      000411 6D                    1207 	.db #0x6d	; 109	'm'
      000412 7D                    1208 	.db #0x7d	; 125
      000413 07                    1209 	.db #0x07	; 7
      000414 7F                    1210 	.db #0x7f	; 127
      000415 6F                    1211 	.db #0x6f	; 111	'o'
                                   1212 	.area CSEG    (CODE)
                                   1213 	.area CONST   (CODE)
      000416                       1214 _seg_dash:
      000416 40                    1215 	.db #0x40	; 64
                                   1216 	.area CSEG    (CODE)
                                   1217 	.area CONST   (CODE)
      000417                       1218 _digitSelect:
      000417 00                    1219 	.db #0x00	; 0
      000418 01                    1220 	.db #0x01	; 1
      000419 02                    1221 	.db #0x02	; 2
      00041A 03                    1222 	.db #0x03	; 3
      00041B 04                    1223 	.db #0x04	; 4
      00041C 05                    1224 	.db #0x05	; 5
      00041D 06                    1225 	.db #0x06	; 6
      00041E 07                    1226 	.db #0x07	; 7
                                   1227 	.area CSEG    (CODE)
                                   1228 	.area XINIT   (CODE)
                                   1229 	.area CABS    (ABS,CODE)
