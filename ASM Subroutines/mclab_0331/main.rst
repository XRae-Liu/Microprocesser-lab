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
                                     11 	.globl _main
                                     12 	.globl _delay
                                     13 	.globl _LED_seg7
                                     14 	.globl _CY
                                     15 	.globl _AC
                                     16 	.globl _F0
                                     17 	.globl _RS1
                                     18 	.globl _RS0
                                     19 	.globl _OV
                                     20 	.globl _F1
                                     21 	.globl _P
                                     22 	.globl _PS
                                     23 	.globl _PT1
                                     24 	.globl _PX1
                                     25 	.globl _PT0
                                     26 	.globl _PX0
                                     27 	.globl _RD
                                     28 	.globl _WR
                                     29 	.globl _T1
                                     30 	.globl _T0
                                     31 	.globl _INT1
                                     32 	.globl _INT0
                                     33 	.globl _TXD
                                     34 	.globl _RXD
                                     35 	.globl _P3_7
                                     36 	.globl _P3_6
                                     37 	.globl _P3_5
                                     38 	.globl _P3_4
                                     39 	.globl _P3_3
                                     40 	.globl _P3_2
                                     41 	.globl _P3_1
                                     42 	.globl _P3_0
                                     43 	.globl _EA
                                     44 	.globl _ES
                                     45 	.globl _ET1
                                     46 	.globl _EX1
                                     47 	.globl _ET0
                                     48 	.globl _EX0
                                     49 	.globl _P2_7
                                     50 	.globl _P2_6
                                     51 	.globl _P2_5
                                     52 	.globl _P2_4
                                     53 	.globl _P2_3
                                     54 	.globl _P2_2
                                     55 	.globl _P2_1
                                     56 	.globl _P2_0
                                     57 	.globl _SM0
                                     58 	.globl _SM1
                                     59 	.globl _SM2
                                     60 	.globl _REN
                                     61 	.globl _TB8
                                     62 	.globl _RB8
                                     63 	.globl _TI
                                     64 	.globl _RI
                                     65 	.globl _P1_7
                                     66 	.globl _P1_6
                                     67 	.globl _P1_5
                                     68 	.globl _P1_4
                                     69 	.globl _P1_3
                                     70 	.globl _P1_2
                                     71 	.globl _P1_1
                                     72 	.globl _P1_0
                                     73 	.globl _TF1
                                     74 	.globl _TR1
                                     75 	.globl _TF0
                                     76 	.globl _TR0
                                     77 	.globl _IE1
                                     78 	.globl _IT1
                                     79 	.globl _IE0
                                     80 	.globl _IT0
                                     81 	.globl _P0_7
                                     82 	.globl _P0_6
                                     83 	.globl _P0_5
                                     84 	.globl _P0_4
                                     85 	.globl _P0_3
                                     86 	.globl _P0_2
                                     87 	.globl _P0_1
                                     88 	.globl _P0_0
                                     89 	.globl _B
                                     90 	.globl _ACC
                                     91 	.globl _PSW
                                     92 	.globl _IP
                                     93 	.globl _P3
                                     94 	.globl _IE
                                     95 	.globl _P2
                                     96 	.globl _SBUF
                                     97 	.globl _SCON
                                     98 	.globl _P1
                                     99 	.globl _TH1
                                    100 	.globl _TH0
                                    101 	.globl _TL1
                                    102 	.globl _TL0
                                    103 	.globl _TMOD
                                    104 	.globl _TCON
                                    105 	.globl _PCON
                                    106 	.globl _DPH
                                    107 	.globl _DPL
                                    108 	.globl _SP
                                    109 	.globl _P0
                                    110 ;--------------------------------------------------------
                                    111 ; special function registers
                                    112 ;--------------------------------------------------------
                                    113 	.area RSEG    (ABS,DATA)
      000000                        114 	.org 0x0000
                           000080   115 _P0	=	0x0080
                           000081   116 _SP	=	0x0081
                           000082   117 _DPL	=	0x0082
                           000083   118 _DPH	=	0x0083
                           000087   119 _PCON	=	0x0087
                           000088   120 _TCON	=	0x0088
                           000089   121 _TMOD	=	0x0089
                           00008A   122 _TL0	=	0x008a
                           00008B   123 _TL1	=	0x008b
                           00008C   124 _TH0	=	0x008c
                           00008D   125 _TH1	=	0x008d
                           000090   126 _P1	=	0x0090
                           000098   127 _SCON	=	0x0098
                           000099   128 _SBUF	=	0x0099
                           0000A0   129 _P2	=	0x00a0
                           0000A8   130 _IE	=	0x00a8
                           0000B0   131 _P3	=	0x00b0
                           0000B8   132 _IP	=	0x00b8
                           0000D0   133 _PSW	=	0x00d0
                           0000E0   134 _ACC	=	0x00e0
                           0000F0   135 _B	=	0x00f0
                                    136 ;--------------------------------------------------------
                                    137 ; special function bits
                                    138 ;--------------------------------------------------------
                                    139 	.area RSEG    (ABS,DATA)
      000000                        140 	.org 0x0000
                           000080   141 _P0_0	=	0x0080
                           000081   142 _P0_1	=	0x0081
                           000082   143 _P0_2	=	0x0082
                           000083   144 _P0_3	=	0x0083
                           000084   145 _P0_4	=	0x0084
                           000085   146 _P0_5	=	0x0085
                           000086   147 _P0_6	=	0x0086
                           000087   148 _P0_7	=	0x0087
                           000088   149 _IT0	=	0x0088
                           000089   150 _IE0	=	0x0089
                           00008A   151 _IT1	=	0x008a
                           00008B   152 _IE1	=	0x008b
                           00008C   153 _TR0	=	0x008c
                           00008D   154 _TF0	=	0x008d
                           00008E   155 _TR1	=	0x008e
                           00008F   156 _TF1	=	0x008f
                           000090   157 _P1_0	=	0x0090
                           000091   158 _P1_1	=	0x0091
                           000092   159 _P1_2	=	0x0092
                           000093   160 _P1_3	=	0x0093
                           000094   161 _P1_4	=	0x0094
                           000095   162 _P1_5	=	0x0095
                           000096   163 _P1_6	=	0x0096
                           000097   164 _P1_7	=	0x0097
                           000098   165 _RI	=	0x0098
                           000099   166 _TI	=	0x0099
                           00009A   167 _RB8	=	0x009a
                           00009B   168 _TB8	=	0x009b
                           00009C   169 _REN	=	0x009c
                           00009D   170 _SM2	=	0x009d
                           00009E   171 _SM1	=	0x009e
                           00009F   172 _SM0	=	0x009f
                           0000A0   173 _P2_0	=	0x00a0
                           0000A1   174 _P2_1	=	0x00a1
                           0000A2   175 _P2_2	=	0x00a2
                           0000A3   176 _P2_3	=	0x00a3
                           0000A4   177 _P2_4	=	0x00a4
                           0000A5   178 _P2_5	=	0x00a5
                           0000A6   179 _P2_6	=	0x00a6
                           0000A7   180 _P2_7	=	0x00a7
                           0000A8   181 _EX0	=	0x00a8
                           0000A9   182 _ET0	=	0x00a9
                           0000AA   183 _EX1	=	0x00aa
                           0000AB   184 _ET1	=	0x00ab
                           0000AC   185 _ES	=	0x00ac
                           0000AF   186 _EA	=	0x00af
                           0000B0   187 _P3_0	=	0x00b0
                           0000B1   188 _P3_1	=	0x00b1
                           0000B2   189 _P3_2	=	0x00b2
                           0000B3   190 _P3_3	=	0x00b3
                           0000B4   191 _P3_4	=	0x00b4
                           0000B5   192 _P3_5	=	0x00b5
                           0000B6   193 _P3_6	=	0x00b6
                           0000B7   194 _P3_7	=	0x00b7
                           0000B0   195 _RXD	=	0x00b0
                           0000B1   196 _TXD	=	0x00b1
                           0000B2   197 _INT0	=	0x00b2
                           0000B3   198 _INT1	=	0x00b3
                           0000B4   199 _T0	=	0x00b4
                           0000B5   200 _T1	=	0x00b5
                           0000B6   201 _WR	=	0x00b6
                           0000B7   202 _RD	=	0x00b7
                           0000B8   203 _PX0	=	0x00b8
                           0000B9   204 _PT0	=	0x00b9
                           0000BA   205 _PX1	=	0x00ba
                           0000BB   206 _PT1	=	0x00bb
                           0000BC   207 _PS	=	0x00bc
                           0000D0   208 _P	=	0x00d0
                           0000D1   209 _F1	=	0x00d1
                           0000D2   210 _OV	=	0x00d2
                           0000D3   211 _RS0	=	0x00d3
                           0000D4   212 _RS1	=	0x00d4
                           0000D5   213 _F0	=	0x00d5
                           0000D6   214 _AC	=	0x00d6
                           0000D7   215 _CY	=	0x00d7
                                    216 ;--------------------------------------------------------
                                    217 ; overlayable register banks
                                    218 ;--------------------------------------------------------
                                    219 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                        220 	.ds 8
                                    221 ;--------------------------------------------------------
                                    222 ; internal ram data
                                    223 ;--------------------------------------------------------
                                    224 	.area DSEG    (DATA)
      000008                        225 _main_ledPositions_10000_7:
      000008                        226 	.ds 8
      000010                        227 _main_displayTable_10000_7:
      000010                        228 	.ds 16
                                    229 ;--------------------------------------------------------
                                    230 ; overlayable items in internal ram
                                    231 ;--------------------------------------------------------
                                    232 	.area	OSEG    (OVR,DATA)
                                    233 ;--------------------------------------------------------
                                    234 ; Stack segment in internal ram
                                    235 ;--------------------------------------------------------
                                    236 	.area SSEG
      000020                        237 __start__stack:
      000020                        238 	.ds	1
                                    239 
                                    240 ;--------------------------------------------------------
                                    241 ; indirectly addressable internal ram data
                                    242 ;--------------------------------------------------------
                                    243 	.area ISEG    (DATA)
                                    244 ;--------------------------------------------------------
                                    245 ; absolute internal ram data
                                    246 ;--------------------------------------------------------
                                    247 	.area IABS    (ABS,DATA)
                                    248 	.area IABS    (ABS,DATA)
                                    249 ;--------------------------------------------------------
                                    250 ; bit data
                                    251 ;--------------------------------------------------------
                                    252 	.area BSEG    (BIT)
                                    253 ;--------------------------------------------------------
                                    254 ; paged external ram data
                                    255 ;--------------------------------------------------------
                                    256 	.area PSEG    (PAG,XDATA)
                                    257 ;--------------------------------------------------------
                                    258 ; uninitialized external ram data
                                    259 ;--------------------------------------------------------
                                    260 	.area XSEG    (XDATA)
                                    261 ;--------------------------------------------------------
                                    262 ; absolute external ram data
                                    263 ;--------------------------------------------------------
                                    264 	.area XABS    (ABS,XDATA)
                                    265 ;--------------------------------------------------------
                                    266 ; initialized external ram data
                                    267 ;--------------------------------------------------------
                                    268 	.area XISEG   (XDATA)
                                    269 	.area HOME    (CODE)
                                    270 	.area GSINIT0 (CODE)
                                    271 	.area GSINIT1 (CODE)
                                    272 	.area GSINIT2 (CODE)
                                    273 	.area GSINIT3 (CODE)
                                    274 	.area GSINIT4 (CODE)
                                    275 	.area GSINIT5 (CODE)
                                    276 	.area GSINIT  (CODE)
                                    277 	.area GSFINAL (CODE)
                                    278 	.area CSEG    (CODE)
                                    279 ;--------------------------------------------------------
                                    280 ; interrupt vector
                                    281 ;--------------------------------------------------------
                                    282 	.area HOME    (CODE)
      000000                        283 __interrupt_vect:
      000000 02 00 4C         [24]  284 	ljmp	__sdcc_gsinit_startup
                                    285 ; restartable atomic support routines
      000003                        286 	.ds	5
      000008                        287 sdcc_atomic_exchange_rollback_start::
      000008 00               [12]  288 	nop
      000009 00               [12]  289 	nop
      00000A                        290 sdcc_atomic_exchange_pdata_impl:
      00000A E2               [24]  291 	movx	a, @r0
      00000B FB               [12]  292 	mov	r3, a
      00000C EA               [12]  293 	mov	a, r2
      00000D F2               [24]  294 	movx	@r0, a
      00000E 80 2C            [24]  295 	sjmp	sdcc_atomic_exchange_exit
      000010 00               [12]  296 	nop
      000011 00               [12]  297 	nop
      000012                        298 sdcc_atomic_exchange_xdata_impl:
      000012 E0               [24]  299 	movx	a, @dptr
      000013 FB               [12]  300 	mov	r3, a
      000014 EA               [12]  301 	mov	a, r2
      000015 F0               [24]  302 	movx	@dptr, a
      000016 80 24            [24]  303 	sjmp	sdcc_atomic_exchange_exit
      000018                        304 sdcc_atomic_compare_exchange_idata_impl:
      000018 E6               [12]  305 	mov	a, @r0
      000019 B5 02 02         [24]  306 	cjne	a, ar2, .+#5
      00001C EB               [12]  307 	mov	a, r3
      00001D F6               [12]  308 	mov	@r0, a
      00001E 22               [24]  309 	ret
      00001F 00               [12]  310 	nop
      000020                        311 sdcc_atomic_compare_exchange_pdata_impl:
      000020 E2               [24]  312 	movx	a, @r0
      000021 B5 02 02         [24]  313 	cjne	a, ar2, .+#5
      000024 EB               [12]  314 	mov	a, r3
      000025 F2               [24]  315 	movx	@r0, a
      000026 22               [24]  316 	ret
      000027 00               [12]  317 	nop
      000028                        318 sdcc_atomic_compare_exchange_xdata_impl:
      000028 E0               [24]  319 	movx	a, @dptr
      000029 B5 02 02         [24]  320 	cjne	a, ar2, .+#5
      00002C EB               [12]  321 	mov	a, r3
      00002D F0               [24]  322 	movx	@dptr, a
      00002E 22               [24]  323 	ret
      00002F                        324 sdcc_atomic_exchange_rollback_end::
                                    325 
      00002F                        326 sdcc_atomic_exchange_gptr_impl::
      00002F 30 F6 E0         [24]  327 	jnb	b.6, sdcc_atomic_exchange_xdata_impl
      000032 A8 82            [24]  328 	mov	r0, dpl
      000034 20 F5 D3         [24]  329 	jb	b.5, sdcc_atomic_exchange_pdata_impl
      000037                        330 sdcc_atomic_exchange_idata_impl:
      000037 EA               [12]  331 	mov	a, r2
      000038 C6               [12]  332 	xch	a, @r0
      000039 F5 82            [12]  333 	mov	dpl, a
      00003B 22               [24]  334 	ret
      00003C                        335 sdcc_atomic_exchange_exit:
      00003C 8B 82            [24]  336 	mov	dpl, r3
      00003E 22               [24]  337 	ret
      00003F                        338 sdcc_atomic_compare_exchange_gptr_impl::
      00003F 30 F6 E6         [24]  339 	jnb	b.6, sdcc_atomic_compare_exchange_xdata_impl
      000042 A8 82            [24]  340 	mov	r0, dpl
      000044 20 F5 D9         [24]  341 	jb	b.5, sdcc_atomic_compare_exchange_pdata_impl
      000047 80 CF            [24]  342 	sjmp	sdcc_atomic_compare_exchange_idata_impl
                                    343 ;--------------------------------------------------------
                                    344 ; global & static initialisations
                                    345 ;--------------------------------------------------------
                                    346 	.area HOME    (CODE)
                                    347 	.area GSINIT  (CODE)
                                    348 	.area GSFINAL (CODE)
                                    349 	.area GSINIT  (CODE)
                                    350 	.globl __sdcc_gsinit_startup
                                    351 	.globl __sdcc_program_startup
                                    352 	.globl __start__stack
                                    353 	.globl __mcs51_genXINIT
                                    354 	.globl __mcs51_genXRAMCLEAR
                                    355 	.globl __mcs51_genRAMCLEAR
                                    356 	.area GSFINAL (CODE)
      0000A5 02 00 49         [24]  357 	ljmp	__sdcc_program_startup
                                    358 ;--------------------------------------------------------
                                    359 ; Home
                                    360 ;--------------------------------------------------------
                                    361 	.area HOME    (CODE)
                                    362 	.area HOME    (CODE)
      000049                        363 __sdcc_program_startup:
      000049 02 00 B5         [24]  364 	ljmp	_main
                                    365 ;	return from main will return to caller
                                    366 ;--------------------------------------------------------
                                    367 ; code
                                    368 ;--------------------------------------------------------
                                    369 	.area CSEG    (CODE)
                                    370 ;------------------------------------------------------------
                                    371 ;Allocation info for local variables in function 'delay'
                                    372 ;------------------------------------------------------------
                                    373 ;i             Allocated to registers r7 
                                    374 ;j             Allocated to registers r6 
                                    375 ;------------------------------------------------------------
                                    376 ;	main.c:6: void delay() {
                                    377 ;	-----------------------------------------
                                    378 ;	 function delay
                                    379 ;	-----------------------------------------
      0000A8                        380 _delay:
                           000007   381 	ar7 = 0x07
                           000006   382 	ar6 = 0x06
                           000005   383 	ar5 = 0x05
                           000004   384 	ar4 = 0x04
                           000003   385 	ar3 = 0x03
                           000002   386 	ar2 = 0x02
                           000001   387 	ar1 = 0x01
                           000000   388 	ar0 = 0x00
                                    389 ;	main.c:8: for (i = 0; i < 5; i++) {
      0000A8 7F 00            [12]  390 	mov	r7,#0x00
                                    391 ;	main.c:9: for (j = 0; j < 25; j++) {
      0000AA                        392 00110$:
      0000AA 7E 19            [12]  393 	mov	r6,#0x19
      0000AC                        394 00105$:
      0000AC DE FE            [24]  395 	djnz	r6,00105$
                                    396 ;	main.c:8: for (i = 0; i < 5; i++) {
      0000AE 0F               [12]  397 	inc	r7
      0000AF BF 05 00         [24]  398 	cjne	r7,#0x05,00131$
      0000B2                        399 00131$:
      0000B2 40 F6            [24]  400 	jc	00110$
                                    401 ;	main.c:12: }
      0000B4 22               [24]  402 	ret
                                    403 ;------------------------------------------------------------
                                    404 ;Allocation info for local variables in function 'main'
                                    405 ;------------------------------------------------------------
                                    406 ;ledPositions  Allocated with name '_main_ledPositions_10000_7'
                                    407 ;displayTable  Allocated with name '_main_displayTable_10000_7'
                                    408 ;i             Allocated to registers r7 
                                    409 ;ledPosition   Allocated to registers r6 
                                    410 ;ledData       Allocated to registers 
                                    411 ;------------------------------------------------------------
                                    412 ;	main.c:14: void main() {
                                    413 ;	-----------------------------------------
                                    414 ;	 function main
                                    415 ;	-----------------------------------------
      0000B5                        416 _main:
                                    417 ;	main.c:16: unsigned char ledPositions[8] = { 0, 1, 2, 3, 4, 5, 6, 7 };
      0000B5 75 08 00         [24]  418 	mov	_main_ledPositions_10000_7,#0x00
      0000B8 75 09 01         [24]  419 	mov	(_main_ledPositions_10000_7 + 0x0001),#0x01
      0000BB 75 0A 02         [24]  420 	mov	(_main_ledPositions_10000_7 + 0x0002),#0x02
      0000BE 75 0B 03         [24]  421 	mov	(_main_ledPositions_10000_7 + 0x0003),#0x03
      0000C1 75 0C 04         [24]  422 	mov	(_main_ledPositions_10000_7 + 0x0004),#0x04
      0000C4 75 0D 05         [24]  423 	mov	(_main_ledPositions_10000_7 + 0x0005),#0x05
      0000C7 75 0E 06         [24]  424 	mov	(_main_ledPositions_10000_7 + 0x0006),#0x06
      0000CA 75 0F 07         [24]  425 	mov	(_main_ledPositions_10000_7 + 0x0007),#0x07
                                    426 ;	main.c:19: unsigned char displayTable[16] = { 0x3F, 0x06, 0x5B, 0x4F, 0x66, 0x6D, 0x7D, 0x07,
      0000CD 75 10 3F         [24]  427 	mov	_main_displayTable_10000_7,#0x3f
      0000D0 75 11 06         [24]  428 	mov	(_main_displayTable_10000_7 + 0x0001),#0x06
      0000D3 75 12 5B         [24]  429 	mov	(_main_displayTable_10000_7 + 0x0002),#0x5b
      0000D6 75 13 4F         [24]  430 	mov	(_main_displayTable_10000_7 + 0x0003),#0x4f
      0000D9 75 14 66         [24]  431 	mov	(_main_displayTable_10000_7 + 0x0004),#0x66
      0000DC 75 15 6D         [24]  432 	mov	(_main_displayTable_10000_7 + 0x0005),#0x6d
      0000DF 75 16 7D         [24]  433 	mov	(_main_displayTable_10000_7 + 0x0006),#0x7d
      0000E2 75 17 07         [24]  434 	mov	(_main_displayTable_10000_7 + 0x0007),#0x07
      0000E5 75 18 7F         [24]  435 	mov	(_main_displayTable_10000_7 + 0x0008),#0x7f
      0000E8 75 19 6F         [24]  436 	mov	(_main_displayTable_10000_7 + 0x0009),#0x6f
      0000EB 75 1A 77         [24]  437 	mov	(_main_displayTable_10000_7 + 0x000a),#0x77
      0000EE 75 1B 7C         [24]  438 	mov	(_main_displayTable_10000_7 + 0x000b),#0x7c
      0000F1 75 1C 39         [24]  439 	mov	(_main_displayTable_10000_7 + 0x000c),#0x39
      0000F4 75 1D 5E         [24]  440 	mov	(_main_displayTable_10000_7 + 0x000d),#0x5e
      0000F7 75 1E 79         [24]  441 	mov	(_main_displayTable_10000_7 + 0x000e),#0x79
      0000FA 75 1F 71         [24]  442 	mov	(_main_displayTable_10000_7 + 0x000f),#0x71
                                    443 ;	main.c:24: for (unsigned char i = 0; i < 8; i++) {
      0000FD                        444 00112$:
      0000FD 7F 00            [12]  445 	mov	r7,#0x00
      0000FF                        446 00106$:
      0000FF BF 08 00         [24]  447 	cjne	r7,#0x08,00128$
      000102                        448 00128$:
      000102 50 F9            [24]  449 	jnc	00112$
                                    450 ;	main.c:26: unsigned char ledPosition = ledPositions[i];
      000104 EF               [12]  451 	mov	a,r7
      000105 24 08            [12]  452 	add	a, #_main_ledPositions_10000_7
      000107 F9               [12]  453 	mov	r1,a
                                    454 ;	main.c:28: unsigned char ledData = displayTable[ledPosition];
      000108 E7               [12]  455 	mov	a,@r1
      000109 FE               [12]  456 	mov	r6,a
      00010A 24 10            [12]  457 	add	a, #_main_displayTable_10000_7
      00010C F9               [12]  458 	mov	r1,a
      00010D 87 00            [24]  459 	mov	_LED_seg7_PARM_2,@r1
                                    460 ;	main.c:30: LED_seg7(ledPosition, ledData);
      00010F 8E 82            [24]  461 	mov	dpl, r6
      000111 C0 07            [24]  462 	push	ar7
      000113 12 00 00         [24]  463 	lcall	_LED_seg7
                                    464 ;	main.c:32: delay();
      000116 12 00 A8         [24]  465 	lcall	_delay
      000119 D0 07            [24]  466 	pop	ar7
                                    467 ;	main.c:24: for (unsigned char i = 0; i < 8; i++) {
      00011B 0F               [12]  468 	inc	r7
                                    469 ;	main.c:35: }
      00011C 80 E1            [24]  470 	sjmp	00106$
                                    471 	.area CSEG    (CODE)
                                    472 	.area CONST   (CODE)
                                    473 	.area XINIT   (CODE)
                                    474 	.area CABS    (ABS,CODE)
