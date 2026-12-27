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
                                     12 	.globl _Show
                                     13 	.globl _delay
                                     14 	.globl _KeyPad4x4
                                     15 	.globl _LED_Display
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
                                    112 	.globl _display
                                    113 	.globl _i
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
                                    225 ;--------------------------------------------------------
                                    226 ; internal ram data
                                    227 ;--------------------------------------------------------
                                    228 	.area DSEG    (DATA)
      000008                        229 _i::
      000008                        230 	.ds 1
      000009                        231 _display::
      000009                        232 	.ds 8
                                    233 ;--------------------------------------------------------
                                    234 ; overlayable items in internal ram
                                    235 ;--------------------------------------------------------
                                    236 	.area	OSEG    (OVR,DATA)
                                    237 ;--------------------------------------------------------
                                    238 ; Stack segment in internal ram
                                    239 ;--------------------------------------------------------
                                    240 	.area SSEG
      000023                        241 __start__stack:
      000023                        242 	.ds	1
                                    243 
                                    244 ;--------------------------------------------------------
                                    245 ; indirectly addressable internal ram data
                                    246 ;--------------------------------------------------------
                                    247 	.area ISEG    (DATA)
                                    248 ;--------------------------------------------------------
                                    249 ; absolute internal ram data
                                    250 ;--------------------------------------------------------
                                    251 	.area IABS    (ABS,DATA)
                                    252 	.area IABS    (ABS,DATA)
                                    253 ;--------------------------------------------------------
                                    254 ; bit data
                                    255 ;--------------------------------------------------------
                                    256 	.area BSEG    (BIT)
                                    257 ;--------------------------------------------------------
                                    258 ; paged external ram data
                                    259 ;--------------------------------------------------------
                                    260 	.area PSEG    (PAG,XDATA)
                                    261 ;--------------------------------------------------------
                                    262 ; uninitialized external ram data
                                    263 ;--------------------------------------------------------
                                    264 	.area XSEG    (XDATA)
                                    265 ;--------------------------------------------------------
                                    266 ; absolute external ram data
                                    267 ;--------------------------------------------------------
                                    268 	.area XABS    (ABS,XDATA)
                                    269 ;--------------------------------------------------------
                                    270 ; initialized external ram data
                                    271 ;--------------------------------------------------------
                                    272 	.area XISEG   (XDATA)
                                    273 	.area HOME    (CODE)
                                    274 	.area GSINIT0 (CODE)
                                    275 	.area GSINIT1 (CODE)
                                    276 	.area GSINIT2 (CODE)
                                    277 	.area GSINIT3 (CODE)
                                    278 	.area GSINIT4 (CODE)
                                    279 	.area GSINIT5 (CODE)
                                    280 	.area GSINIT  (CODE)
                                    281 	.area GSFINAL (CODE)
                                    282 	.area CSEG    (CODE)
                                    283 ;--------------------------------------------------------
                                    284 ; interrupt vector
                                    285 ;--------------------------------------------------------
                                    286 	.area HOME    (CODE)
      000000                        287 __interrupt_vect:
      000000 02 00 4C         [24]  288 	ljmp	__sdcc_gsinit_startup
                                    289 ; restartable atomic support routines
      000003                        290 	.ds	5
      000008                        291 sdcc_atomic_exchange_rollback_start::
      000008 00               [12]  292 	nop
      000009 00               [12]  293 	nop
      00000A                        294 sdcc_atomic_exchange_pdata_impl:
      00000A E2               [24]  295 	movx	a, @r0
      00000B FB               [12]  296 	mov	r3, a
      00000C EA               [12]  297 	mov	a, r2
      00000D F2               [24]  298 	movx	@r0, a
      00000E 80 2C            [24]  299 	sjmp	sdcc_atomic_exchange_exit
      000010 00               [12]  300 	nop
      000011 00               [12]  301 	nop
      000012                        302 sdcc_atomic_exchange_xdata_impl:
      000012 E0               [24]  303 	movx	a, @dptr
      000013 FB               [12]  304 	mov	r3, a
      000014 EA               [12]  305 	mov	a, r2
      000015 F0               [24]  306 	movx	@dptr, a
      000016 80 24            [24]  307 	sjmp	sdcc_atomic_exchange_exit
      000018                        308 sdcc_atomic_compare_exchange_idata_impl:
      000018 E6               [12]  309 	mov	a, @r0
      000019 B5 02 02         [24]  310 	cjne	a, ar2, .+#5
      00001C EB               [12]  311 	mov	a, r3
      00001D F6               [12]  312 	mov	@r0, a
      00001E 22               [24]  313 	ret
      00001F 00               [12]  314 	nop
      000020                        315 sdcc_atomic_compare_exchange_pdata_impl:
      000020 E2               [24]  316 	movx	a, @r0
      000021 B5 02 02         [24]  317 	cjne	a, ar2, .+#5
      000024 EB               [12]  318 	mov	a, r3
      000025 F2               [24]  319 	movx	@r0, a
      000026 22               [24]  320 	ret
      000027 00               [12]  321 	nop
      000028                        322 sdcc_atomic_compare_exchange_xdata_impl:
      000028 E0               [24]  323 	movx	a, @dptr
      000029 B5 02 02         [24]  324 	cjne	a, ar2, .+#5
      00002C EB               [12]  325 	mov	a, r3
      00002D F0               [24]  326 	movx	@dptr, a
      00002E 22               [24]  327 	ret
      00002F                        328 sdcc_atomic_exchange_rollback_end::
                                    329 
      00002F                        330 sdcc_atomic_exchange_gptr_impl::
      00002F 30 F6 E0         [24]  331 	jnb	b.6, sdcc_atomic_exchange_xdata_impl
      000032 A8 82            [24]  332 	mov	r0, dpl
      000034 20 F5 D3         [24]  333 	jb	b.5, sdcc_atomic_exchange_pdata_impl
      000037                        334 sdcc_atomic_exchange_idata_impl:
      000037 EA               [12]  335 	mov	a, r2
      000038 C6               [12]  336 	xch	a, @r0
      000039 F5 82            [12]  337 	mov	dpl, a
      00003B 22               [24]  338 	ret
      00003C                        339 sdcc_atomic_exchange_exit:
      00003C 8B 82            [24]  340 	mov	dpl, r3
      00003E 22               [24]  341 	ret
      00003F                        342 sdcc_atomic_compare_exchange_gptr_impl::
      00003F 30 F6 E6         [24]  343 	jnb	b.6, sdcc_atomic_compare_exchange_xdata_impl
      000042 A8 82            [24]  344 	mov	r0, dpl
      000044 20 F5 D9         [24]  345 	jb	b.5, sdcc_atomic_compare_exchange_pdata_impl
      000047 80 CF            [24]  346 	sjmp	sdcc_atomic_compare_exchange_idata_impl
                                    347 ;--------------------------------------------------------
                                    348 ; global & static initialisations
                                    349 ;--------------------------------------------------------
                                    350 	.area HOME    (CODE)
                                    351 	.area GSINIT  (CODE)
                                    352 	.area GSFINAL (CODE)
                                    353 	.area GSINIT  (CODE)
                                    354 	.globl __sdcc_gsinit_startup
                                    355 	.globl __sdcc_program_startup
                                    356 	.globl __start__stack
                                    357 	.globl __mcs51_genXINIT
                                    358 	.globl __mcs51_genXRAMCLEAR
                                    359 	.globl __mcs51_genRAMCLEAR
                                    360 ;	Lab3-main.c:6: unsigned char display[8] = { 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10 };  // 初始化七段顯示器
      0000A5 75 09 10         [24]  361 	mov	_display,#0x10
      0000A8 75 0A 10         [24]  362 	mov	(_display + 0x0001),#0x10
      0000AB 75 0B 10         [24]  363 	mov	(_display + 0x0002),#0x10
      0000AE 75 0C 10         [24]  364 	mov	(_display + 0x0003),#0x10
      0000B1 75 0D 10         [24]  365 	mov	(_display + 0x0004),#0x10
      0000B4 75 0E 10         [24]  366 	mov	(_display + 0x0005),#0x10
      0000B7 75 0F 10         [24]  367 	mov	(_display + 0x0006),#0x10
      0000BA 75 10 10         [24]  368 	mov	(_display + 0x0007),#0x10
                                    369 	.area GSFINAL (CODE)
      0000BD 02 00 49         [24]  370 	ljmp	__sdcc_program_startup
                                    371 ;--------------------------------------------------------
                                    372 ; Home
                                    373 ;--------------------------------------------------------
                                    374 	.area HOME    (CODE)
                                    375 	.area HOME    (CODE)
      000049                        376 __sdcc_program_startup:
      000049 02 00 E9         [24]  377 	ljmp	_main
                                    378 ;	return from main will return to caller
                                    379 ;--------------------------------------------------------
                                    380 ; code
                                    381 ;--------------------------------------------------------
                                    382 	.area CSEG    (CODE)
                                    383 ;------------------------------------------------------------
                                    384 ;Allocation info for local variables in function 'delay'
                                    385 ;------------------------------------------------------------
                                    386 ;cnt           Allocated to registers r7 
                                    387 ;------------------------------------------------------------
                                    388 ;	Lab3-main.c:8: void delay(unsigned char cnt) {
                                    389 ;	-----------------------------------------
                                    390 ;	 function delay
                                    391 ;	-----------------------------------------
      0000C0                        392 _delay:
                           000007   393 	ar7 = 0x07
                           000006   394 	ar6 = 0x06
                           000005   395 	ar5 = 0x05
                           000004   396 	ar4 = 0x04
                           000003   397 	ar3 = 0x03
                           000002   398 	ar2 = 0x02
                           000001   399 	ar1 = 0x01
                           000000   400 	ar0 = 0x00
      0000C0 AF 82            [24]  401 	mov	r7, dpl
                                    402 ;	Lab3-main.c:9: for (i = 0; i < cnt; i++);
      0000C2 75 08 00         [24]  403 	mov	_i,#0x00
      0000C5                        404 00103$:
      0000C5 C3               [12]  405 	clr	c
      0000C6 E5 08            [12]  406 	mov	a,_i
      0000C8 9F               [12]  407 	subb	a,r7
      0000C9 50 04            [24]  408 	jnc	00105$
      0000CB 05 08            [12]  409 	inc	_i
      0000CD 80 F6            [24]  410 	sjmp	00103$
      0000CF                        411 00105$:
                                    412 ;	Lab3-main.c:10: }
      0000CF 22               [24]  413 	ret
                                    414 ;------------------------------------------------------------
                                    415 ;Allocation info for local variables in function 'Show'
                                    416 ;------------------------------------------------------------
                                    417 ;	Lab3-main.c:12: void Show() { // 顯示在七段顯示器  
                                    418 ;	-----------------------------------------
                                    419 ;	 function Show
                                    420 ;	-----------------------------------------
      0000D0                        421 _Show:
                                    422 ;	Lab3-main.c:13: for (i = 0; i < 8; i++) {
      0000D0 75 08 00         [24]  423 	mov	_i,#0x00
      0000D3                        424 00102$:
                                    425 ;	Lab3-main.c:14: LED_Display(i, display[i]);
      0000D3 E5 08            [12]  426 	mov	a,_i
      0000D5 24 09            [12]  427 	add	a, #_display
      0000D7 F9               [12]  428 	mov	r1,a
      0000D8 87 11            [24]  429 	mov	_LED_Display_PARM_2,@r1
      0000DA 85 08 82         [24]  430 	mov	dpl, _i
      0000DD 12 01 40         [24]  431 	lcall	_LED_Display
                                    432 ;	Lab3-main.c:13: for (i = 0; i < 8; i++) {
      0000E0 05 08            [12]  433 	inc	_i
      0000E2 74 F8            [12]  434 	mov	a,#0x100 - 0x08
      0000E4 25 08            [12]  435 	add	a,_i
      0000E6 50 EB            [24]  436 	jnc	00102$
                                    437 ;	Lab3-main.c:16: }
      0000E8 22               [24]  438 	ret
                                    439 ;------------------------------------------------------------
                                    440 ;Allocation info for local variables in function 'main'
                                    441 ;------------------------------------------------------------
                                    442 ;key           Allocated to registers r6 
                                    443 ;old_key       Allocated to registers r7 
                                    444 ;------------------------------------------------------------
                                    445 ;	Lab3-main.c:18: void main() {
                                    446 ;	-----------------------------------------
                                    447 ;	 function main
                                    448 ;	-----------------------------------------
      0000E9                        449 _main:
                                    450 ;	Lab3-main.c:19: char key = 17, old_key = 17;  // `old_key` 記錄上一個按鍵
      0000E9 7F 11            [12]  451 	mov	r7,#0x11
                                    452 ;	Lab3-main.c:21: while (1) {
      0000EB                        453 00108$:
                                    454 ;	Lab3-main.c:22: Show();                      // 持續更新顯示  
      0000EB C0 07            [24]  455 	push	ar7
      0000ED 12 00 D0         [24]  456 	lcall	_Show
                                    457 ;	Lab3-main.c:23: key = KeyPad4x4();           // 讀取按鍵  
      0000F0 12 01 7F         [24]  458 	lcall	_KeyPad4x4
      0000F3 AE 82            [24]  459 	mov	r6, dpl
      0000F5 D0 07            [24]  460 	pop	ar7
                                    461 ;	Lab3-main.c:25: if (key != 17 && key != old_key ) {  // 確保有新按鍵
      0000F7 BE 11 02         [24]  462 	cjne	r6,#0x11,00150$
      0000FA 80 EF            [24]  463 	sjmp	00108$
      0000FC                        464 00150$:
      0000FC EE               [12]  465 	mov	a,r6
      0000FD B5 07 02         [24]  466 	cjne	a,ar7,00151$
      000100 80 E9            [24]  467 	sjmp	00108$
      000102                        468 00151$:
                                    469 ;	Lab3-main.c:26: delay(200);              // 防止抖動
      000102 75 82 C8         [24]  470 	mov	dpl, #0xc8
      000105 C0 07            [24]  471 	push	ar7
      000107 C0 06            [24]  472 	push	ar6
      000109 12 00 C0         [24]  473 	lcall	_delay
                                    474 ;	Lab3-main.c:27: if (key == KeyPad4x4()) { // 確認按鍵穩定
      00010C 12 01 7F         [24]  475 	lcall	_KeyPad4x4
      00010F AD 82            [24]  476 	mov	r5, dpl
      000111 D0 06            [24]  477 	pop	ar6
      000113 D0 07            [24]  478 	pop	ar7
      000115 EE               [12]  479 	mov	a,r6
      000116 B5 05 D2         [24]  480 	cjne	a,ar5,00108$
                                    481 ;	Lab3-main.c:28: for (i = 0; i < 7; i++) {
      000119 75 08 00         [24]  482 	mov	_i,#0x00
      00011C                        483 00110$:
                                    484 ;	Lab3-main.c:29: display[i] = display[i + 1]; // 數值左移
      00011C E5 08            [12]  485 	mov	a,_i
      00011E 24 09            [12]  486 	add	a, #_display
      000120 F9               [12]  487 	mov	r1,a
      000121 E5 08            [12]  488 	mov	a,_i
      000123 04               [12]  489 	inc	a
      000124 24 09            [12]  490 	add	a, #_display
      000126 F8               [12]  491 	mov	r0,a
      000127 86 05            [24]  492 	mov	ar5,@r0
      000129 A7 05            [24]  493 	mov	@r1,ar5
                                    494 ;	Lab3-main.c:28: for (i = 0; i < 7; i++) {
      00012B 05 08            [12]  495 	inc	_i
      00012D 74 F9            [12]  496 	mov	a,#0x100 - 0x07
      00012F 25 08            [12]  497 	add	a,_i
      000131 50 E9            [24]  498 	jnc	00110$
                                    499 ;	Lab3-main.c:31: display[7] = key;   // 記錄最新按鍵
      000133 8E 10            [24]  500 	mov	(_display + 0x0007),r6
                                    501 ;	Lab3-main.c:32: Show();
      000135 C0 06            [24]  502 	push	ar6
      000137 12 00 D0         [24]  503 	lcall	_Show
      00013A D0 06            [24]  504 	pop	ar6
                                    505 ;	Lab3-main.c:33: old_key = key;      // 更新 `old_key`
      00013C 8E 07            [24]  506 	mov	ar7,r6
                                    507 ;	Lab3-main.c:37: }
      00013E 80 AB            [24]  508 	sjmp	00108$
                                    509 	.area CSEG    (CODE)
                                    510 	.area CONST   (CODE)
                                    511 	.area XINIT   (CODE)
                                    512 	.area CABS    (ABS,CODE)
