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
                                     11 	.globl _serial_isr
                                     12 	.globl _timer0_isr
                                     13 	.globl _main
                                     14 	.globl _generate_and_send_random
                                     15 	.globl _Send
                                     16 	.globl _calculate_checksum
                                     17 	.globl _LED_Display
                                     18 	.globl _KeyPad4x4
                                     19 	.globl _rand
                                     20 	.globl _TF2
                                     21 	.globl _EXF2
                                     22 	.globl _RCLK
                                     23 	.globl _TCLK
                                     24 	.globl _EXEN2
                                     25 	.globl _TR2
                                     26 	.globl _C_T2
                                     27 	.globl _CP_RL2
                                     28 	.globl _T2CON_7
                                     29 	.globl _T2CON_6
                                     30 	.globl _T2CON_5
                                     31 	.globl _T2CON_4
                                     32 	.globl _T2CON_3
                                     33 	.globl _T2CON_2
                                     34 	.globl _T2CON_1
                                     35 	.globl _T2CON_0
                                     36 	.globl _PT2
                                     37 	.globl _ET2
                                     38 	.globl _CY
                                     39 	.globl _AC
                                     40 	.globl _F0
                                     41 	.globl _RS1
                                     42 	.globl _RS0
                                     43 	.globl _OV
                                     44 	.globl _F1
                                     45 	.globl _P
                                     46 	.globl _PS
                                     47 	.globl _PT1
                                     48 	.globl _PX1
                                     49 	.globl _PT0
                                     50 	.globl _PX0
                                     51 	.globl _RD
                                     52 	.globl _WR
                                     53 	.globl _T1
                                     54 	.globl _T0
                                     55 	.globl _INT1
                                     56 	.globl _INT0
                                     57 	.globl _TXD
                                     58 	.globl _RXD
                                     59 	.globl _P3_7
                                     60 	.globl _P3_6
                                     61 	.globl _P3_5
                                     62 	.globl _P3_4
                                     63 	.globl _P3_3
                                     64 	.globl _P3_2
                                     65 	.globl _P3_1
                                     66 	.globl _P3_0
                                     67 	.globl _EA
                                     68 	.globl _ES
                                     69 	.globl _ET1
                                     70 	.globl _EX1
                                     71 	.globl _ET0
                                     72 	.globl _EX0
                                     73 	.globl _P2_7
                                     74 	.globl _P2_6
                                     75 	.globl _P2_5
                                     76 	.globl _P2_4
                                     77 	.globl _P2_3
                                     78 	.globl _P2_2
                                     79 	.globl _P2_1
                                     80 	.globl _P2_0
                                     81 	.globl _SM0
                                     82 	.globl _SM1
                                     83 	.globl _SM2
                                     84 	.globl _REN
                                     85 	.globl _TB8
                                     86 	.globl _RB8
                                     87 	.globl _TI
                                     88 	.globl _RI
                                     89 	.globl _P1_7
                                     90 	.globl _P1_6
                                     91 	.globl _P1_5
                                     92 	.globl _P1_4
                                     93 	.globl _P1_3
                                     94 	.globl _P1_2
                                     95 	.globl _P1_1
                                     96 	.globl _P1_0
                                     97 	.globl _TF1
                                     98 	.globl _TR1
                                     99 	.globl _TF0
                                    100 	.globl _TR0
                                    101 	.globl _IE1
                                    102 	.globl _IT1
                                    103 	.globl _IE0
                                    104 	.globl _IT0
                                    105 	.globl _P0_7
                                    106 	.globl _P0_6
                                    107 	.globl _P0_5
                                    108 	.globl _P0_4
                                    109 	.globl _P0_3
                                    110 	.globl _P0_2
                                    111 	.globl _P0_1
                                    112 	.globl _P0_0
                                    113 	.globl _TH2
                                    114 	.globl _TL2
                                    115 	.globl _RCAP2H
                                    116 	.globl _RCAP2L
                                    117 	.globl _T2CON
                                    118 	.globl _B
                                    119 	.globl _ACC
                                    120 	.globl _PSW
                                    121 	.globl _IP
                                    122 	.globl _P3
                                    123 	.globl _IE
                                    124 	.globl _P2
                                    125 	.globl _SBUF
                                    126 	.globl _SCON
                                    127 	.globl _P1
                                    128 	.globl _TH1
                                    129 	.globl _TH0
                                    130 	.globl _TL1
                                    131 	.globl _TL0
                                    132 	.globl _TMOD
                                    133 	.globl _TCON
                                    134 	.globl _PCON
                                    135 	.globl _DPH
                                    136 	.globl _DPL
                                    137 	.globl _SP
                                    138 	.globl _P0
                                    139 	.globl _j
                                    140 	.globl _i_idx
                                    141 	.globl _rx_digits
                                    142 	.globl _tx_digits
                                    143 	.globl _obuf
                                    144 	.globl _ibuf
                                    145 ;--------------------------------------------------------
                                    146 ; special function registers
                                    147 ;--------------------------------------------------------
                                    148 	.area RSEG    (ABS,DATA)
      000000                        149 	.org 0x0000
                           000080   150 _P0	=	0x0080
                           000081   151 _SP	=	0x0081
                           000082   152 _DPL	=	0x0082
                           000083   153 _DPH	=	0x0083
                           000087   154 _PCON	=	0x0087
                           000088   155 _TCON	=	0x0088
                           000089   156 _TMOD	=	0x0089
                           00008A   157 _TL0	=	0x008a
                           00008B   158 _TL1	=	0x008b
                           00008C   159 _TH0	=	0x008c
                           00008D   160 _TH1	=	0x008d
                           000090   161 _P1	=	0x0090
                           000098   162 _SCON	=	0x0098
                           000099   163 _SBUF	=	0x0099
                           0000A0   164 _P2	=	0x00a0
                           0000A8   165 _IE	=	0x00a8
                           0000B0   166 _P3	=	0x00b0
                           0000B8   167 _IP	=	0x00b8
                           0000D0   168 _PSW	=	0x00d0
                           0000E0   169 _ACC	=	0x00e0
                           0000F0   170 _B	=	0x00f0
                           0000C8   171 _T2CON	=	0x00c8
                           0000CA   172 _RCAP2L	=	0x00ca
                           0000CB   173 _RCAP2H	=	0x00cb
                           0000CC   174 _TL2	=	0x00cc
                           0000CD   175 _TH2	=	0x00cd
                                    176 ;--------------------------------------------------------
                                    177 ; special function bits
                                    178 ;--------------------------------------------------------
                                    179 	.area RSEG    (ABS,DATA)
      000000                        180 	.org 0x0000
                           000080   181 _P0_0	=	0x0080
                           000081   182 _P0_1	=	0x0081
                           000082   183 _P0_2	=	0x0082
                           000083   184 _P0_3	=	0x0083
                           000084   185 _P0_4	=	0x0084
                           000085   186 _P0_5	=	0x0085
                           000086   187 _P0_6	=	0x0086
                           000087   188 _P0_7	=	0x0087
                           000088   189 _IT0	=	0x0088
                           000089   190 _IE0	=	0x0089
                           00008A   191 _IT1	=	0x008a
                           00008B   192 _IE1	=	0x008b
                           00008C   193 _TR0	=	0x008c
                           00008D   194 _TF0	=	0x008d
                           00008E   195 _TR1	=	0x008e
                           00008F   196 _TF1	=	0x008f
                           000090   197 _P1_0	=	0x0090
                           000091   198 _P1_1	=	0x0091
                           000092   199 _P1_2	=	0x0092
                           000093   200 _P1_3	=	0x0093
                           000094   201 _P1_4	=	0x0094
                           000095   202 _P1_5	=	0x0095
                           000096   203 _P1_6	=	0x0096
                           000097   204 _P1_7	=	0x0097
                           000098   205 _RI	=	0x0098
                           000099   206 _TI	=	0x0099
                           00009A   207 _RB8	=	0x009a
                           00009B   208 _TB8	=	0x009b
                           00009C   209 _REN	=	0x009c
                           00009D   210 _SM2	=	0x009d
                           00009E   211 _SM1	=	0x009e
                           00009F   212 _SM0	=	0x009f
                           0000A0   213 _P2_0	=	0x00a0
                           0000A1   214 _P2_1	=	0x00a1
                           0000A2   215 _P2_2	=	0x00a2
                           0000A3   216 _P2_3	=	0x00a3
                           0000A4   217 _P2_4	=	0x00a4
                           0000A5   218 _P2_5	=	0x00a5
                           0000A6   219 _P2_6	=	0x00a6
                           0000A7   220 _P2_7	=	0x00a7
                           0000A8   221 _EX0	=	0x00a8
                           0000A9   222 _ET0	=	0x00a9
                           0000AA   223 _EX1	=	0x00aa
                           0000AB   224 _ET1	=	0x00ab
                           0000AC   225 _ES	=	0x00ac
                           0000AF   226 _EA	=	0x00af
                           0000B0   227 _P3_0	=	0x00b0
                           0000B1   228 _P3_1	=	0x00b1
                           0000B2   229 _P3_2	=	0x00b2
                           0000B3   230 _P3_3	=	0x00b3
                           0000B4   231 _P3_4	=	0x00b4
                           0000B5   232 _P3_5	=	0x00b5
                           0000B6   233 _P3_6	=	0x00b6
                           0000B7   234 _P3_7	=	0x00b7
                           0000B0   235 _RXD	=	0x00b0
                           0000B1   236 _TXD	=	0x00b1
                           0000B2   237 _INT0	=	0x00b2
                           0000B3   238 _INT1	=	0x00b3
                           0000B4   239 _T0	=	0x00b4
                           0000B5   240 _T1	=	0x00b5
                           0000B6   241 _WR	=	0x00b6
                           0000B7   242 _RD	=	0x00b7
                           0000B8   243 _PX0	=	0x00b8
                           0000B9   244 _PT0	=	0x00b9
                           0000BA   245 _PX1	=	0x00ba
                           0000BB   246 _PT1	=	0x00bb
                           0000BC   247 _PS	=	0x00bc
                           0000D0   248 _P	=	0x00d0
                           0000D1   249 _F1	=	0x00d1
                           0000D2   250 _OV	=	0x00d2
                           0000D3   251 _RS0	=	0x00d3
                           0000D4   252 _RS1	=	0x00d4
                           0000D5   253 _F0	=	0x00d5
                           0000D6   254 _AC	=	0x00d6
                           0000D7   255 _CY	=	0x00d7
                           0000AD   256 _ET2	=	0x00ad
                           0000BD   257 _PT2	=	0x00bd
                           0000C8   258 _T2CON_0	=	0x00c8
                           0000C9   259 _T2CON_1	=	0x00c9
                           0000CA   260 _T2CON_2	=	0x00ca
                           0000CB   261 _T2CON_3	=	0x00cb
                           0000CC   262 _T2CON_4	=	0x00cc
                           0000CD   263 _T2CON_5	=	0x00cd
                           0000CE   264 _T2CON_6	=	0x00ce
                           0000CF   265 _T2CON_7	=	0x00cf
                           0000C8   266 _CP_RL2	=	0x00c8
                           0000C9   267 _C_T2	=	0x00c9
                           0000CA   268 _TR2	=	0x00ca
                           0000CB   269 _EXEN2	=	0x00cb
                           0000CC   270 _TCLK	=	0x00cc
                           0000CD   271 _RCLK	=	0x00cd
                           0000CE   272 _EXF2	=	0x00ce
                           0000CF   273 _TF2	=	0x00cf
                                    274 ;--------------------------------------------------------
                                    275 ; overlayable register banks
                                    276 ;--------------------------------------------------------
                                    277 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                        278 	.ds 8
                                    279 	.area REG_BANK_1	(REL,OVR,DATA)
      000008                        280 	.ds 8
                                    281 	.area REG_BANK_3	(REL,OVR,DATA)
      000018                        282 	.ds 8
                                    283 ;--------------------------------------------------------
                                    284 ; overlayable bit register bank
                                    285 ;--------------------------------------------------------
                                    286 	.area BIT_BANK	(REL,OVR,DATA)
      000020                        287 bits:
      000020                        288 	.ds 1
                           008000   289 	b0 = bits[0]
                           008100   290 	b1 = bits[1]
                           008200   291 	b2 = bits[2]
                           008300   292 	b3 = bits[3]
                           008400   293 	b4 = bits[4]
                           008500   294 	b5 = bits[5]
                           008600   295 	b6 = bits[6]
                           008700   296 	b7 = bits[7]
                                    297 ;--------------------------------------------------------
                                    298 ; internal ram data
                                    299 ;--------------------------------------------------------
                                    300 	.area DSEG    (DATA)
      000021                        301 _ibuf::
      000021                        302 	.ds 5
      000026                        303 _obuf::
      000026                        304 	.ds 5
      00002B                        305 _tx_digits::
      00002B                        306 	.ds 4
      00002F                        307 _rx_digits::
      00002F                        308 	.ds 4
      000033                        309 _i_idx::
      000033                        310 	.ds 1
      000034                        311 _j::
      000034                        312 	.ds 1
                                    313 ;--------------------------------------------------------
                                    314 ; overlayable items in internal ram
                                    315 ;--------------------------------------------------------
                                    316 	.area	OSEG    (OVR,DATA)
                                    317 	.area	OSEG    (OVR,DATA)
                                    318 ;--------------------------------------------------------
                                    319 ; Stack segment in internal ram
                                    320 ;--------------------------------------------------------
                                    321 	.area SSEG
      000042                        322 __start__stack:
      000042                        323 	.ds	1
                                    324 
                                    325 ;--------------------------------------------------------
                                    326 ; indirectly addressable internal ram data
                                    327 ;--------------------------------------------------------
                                    328 	.area ISEG    (DATA)
                                    329 ;--------------------------------------------------------
                                    330 ; absolute internal ram data
                                    331 ;--------------------------------------------------------
                                    332 	.area IABS    (ABS,DATA)
                                    333 	.area IABS    (ABS,DATA)
                                    334 ;--------------------------------------------------------
                                    335 ; bit data
                                    336 ;--------------------------------------------------------
                                    337 	.area BSEG    (BIT)
                                    338 ;--------------------------------------------------------
                                    339 ; paged external ram data
                                    340 ;--------------------------------------------------------
                                    341 	.area PSEG    (PAG,XDATA)
                                    342 ;--------------------------------------------------------
                                    343 ; uninitialized external ram data
                                    344 ;--------------------------------------------------------
                                    345 	.area XSEG    (XDATA)
                                    346 ;--------------------------------------------------------
                                    347 ; absolute external ram data
                                    348 ;--------------------------------------------------------
                                    349 	.area XABS    (ABS,XDATA)
                                    350 ;--------------------------------------------------------
                                    351 ; initialized external ram data
                                    352 ;--------------------------------------------------------
                                    353 	.area XISEG   (XDATA)
                                    354 	.area HOME    (CODE)
                                    355 	.area GSINIT0 (CODE)
                                    356 	.area GSINIT1 (CODE)
                                    357 	.area GSINIT2 (CODE)
                                    358 	.area GSINIT3 (CODE)
                                    359 	.area GSINIT4 (CODE)
                                    360 	.area GSINIT5 (CODE)
                                    361 	.area GSINIT  (CODE)
                                    362 	.area GSFINAL (CODE)
                                    363 	.area CSEG    (CODE)
                                    364 ;--------------------------------------------------------
                                    365 ; interrupt vector
                                    366 ;--------------------------------------------------------
                                    367 	.area HOME    (CODE)
      000000                        368 __interrupt_vect:
      000000 02 00 96         [24]  369 	ljmp	__sdcc_gsinit_startup
      000003 32               [24]  370 	reti
      000004                        371 	.ds	7
      00000B 02 01 FB         [24]  372 	ljmp	_timer0_isr
      00000E                        373 	.ds	5
      000013 32               [24]  374 	reti
      000014                        375 	.ds	7
      00001B 32               [24]  376 	reti
      00001C                        377 	.ds	7
      000023 02 02 89         [24]  378 	ljmp	_serial_isr
                                    379 ; restartable atomic support routines
      000026                        380 	.ds	2
      000028                        381 sdcc_atomic_exchange_rollback_start::
      000028 00               [12]  382 	nop
      000029 00               [12]  383 	nop
      00002A                        384 sdcc_atomic_exchange_pdata_impl:
      00002A E2               [24]  385 	movx	a, @r0
      00002B FB               [12]  386 	mov	r3, a
      00002C EA               [12]  387 	mov	a, r2
      00002D F2               [24]  388 	movx	@r0, a
      00002E 80 2C            [24]  389 	sjmp	sdcc_atomic_exchange_exit
      000030 00               [12]  390 	nop
      000031 00               [12]  391 	nop
      000032                        392 sdcc_atomic_exchange_xdata_impl:
      000032 E0               [24]  393 	movx	a, @dptr
      000033 FB               [12]  394 	mov	r3, a
      000034 EA               [12]  395 	mov	a, r2
      000035 F0               [24]  396 	movx	@dptr, a
      000036 80 24            [24]  397 	sjmp	sdcc_atomic_exchange_exit
      000038                        398 sdcc_atomic_compare_exchange_idata_impl:
      000038 E6               [12]  399 	mov	a, @r0
      000039 B5 1A 02         [24]  400 	cjne	a, ar2, .+#5
      00003C EB               [12]  401 	mov	a, r3
      00003D F6               [12]  402 	mov	@r0, a
      00003E 22               [24]  403 	ret
      00003F 00               [12]  404 	nop
      000040                        405 sdcc_atomic_compare_exchange_pdata_impl:
      000040 E2               [24]  406 	movx	a, @r0
      000041 B5 1A 02         [24]  407 	cjne	a, ar2, .+#5
      000044 EB               [12]  408 	mov	a, r3
      000045 F2               [24]  409 	movx	@r0, a
      000046 22               [24]  410 	ret
      000047 00               [12]  411 	nop
      000048                        412 sdcc_atomic_compare_exchange_xdata_impl:
      000048 E0               [24]  413 	movx	a, @dptr
      000049 B5 1A 02         [24]  414 	cjne	a, ar2, .+#5
      00004C EB               [12]  415 	mov	a, r3
      00004D F0               [24]  416 	movx	@dptr, a
      00004E 22               [24]  417 	ret
      00004F                        418 sdcc_atomic_exchange_rollback_end::
                                    419 
      00004F                        420 sdcc_atomic_exchange_gptr_impl::
      00004F 30 F6 E0         [24]  421 	jnb	b.6, sdcc_atomic_exchange_xdata_impl
      000052 A8 82            [24]  422 	mov	r0, dpl
      000054 20 F5 D3         [24]  423 	jb	b.5, sdcc_atomic_exchange_pdata_impl
      000057                        424 sdcc_atomic_exchange_idata_impl:
      000057 EA               [12]  425 	mov	a, r2
      000058 C6               [12]  426 	xch	a, @r0
      000059 F5 82            [12]  427 	mov	dpl, a
      00005B 22               [24]  428 	ret
      00005C                        429 sdcc_atomic_exchange_exit:
      00005C 8B 82            [24]  430 	mov	dpl, r3
      00005E 22               [24]  431 	ret
      00005F                        432 sdcc_atomic_compare_exchange_gptr_impl::
      00005F 30 F6 E6         [24]  433 	jnb	b.6, sdcc_atomic_compare_exchange_xdata_impl
      000062 A8 82            [24]  434 	mov	r0, dpl
      000064 20 F5 D9         [24]  435 	jb	b.5, sdcc_atomic_compare_exchange_pdata_impl
      000067 80 CF            [24]  436 	sjmp	sdcc_atomic_compare_exchange_idata_impl
                                    437 ;--------------------------------------------------------
                                    438 ; global & static initialisations
                                    439 ;--------------------------------------------------------
                                    440 	.area HOME    (CODE)
                                    441 	.area GSINIT  (CODE)
                                    442 	.area GSFINAL (CODE)
                                    443 	.area GSINIT  (CODE)
                                    444 	.globl __sdcc_gsinit_startup
                                    445 	.globl __sdcc_program_startup
                                    446 	.globl __start__stack
                                    447 	.globl __mcs51_genXINIT
                                    448 	.globl __mcs51_genXRAMCLEAR
                                    449 	.globl __mcs51_genRAMCLEAR
                                    450 ;	main.c:8: char i_idx = 0;
      0000EF 75 33 00         [24]  451 	mov	_i_idx,#0x00
                                    452 ;	main.c:9: char j = 0;
      0000F2 75 34 00         [24]  453 	mov	_j,#0x00
                                    454 	.area GSFINAL (CODE)
      000100 02 00 69         [24]  455 	ljmp	__sdcc_program_startup
                                    456 ;--------------------------------------------------------
                                    457 ; Home
                                    458 ;--------------------------------------------------------
                                    459 	.area HOME    (CODE)
                                    460 	.area HOME    (CODE)
      000069                        461 __sdcc_program_startup:
      000069 02 01 7B         [24]  462 	ljmp	_main
                                    463 ;	return from main will return to caller
                                    464 ;--------------------------------------------------------
                                    465 ; code
                                    466 ;--------------------------------------------------------
                                    467 	.area CSEG    (CODE)
                                    468 ;------------------------------------------------------------
                                    469 ;Allocation info for local variables in function 'calculate_checksum'
                                    470 ;------------------------------------------------------------
                                    471 ;data          Allocated to registers r5 r6 r7 
                                    472 ;cksum         Allocated to registers r4 
                                    473 ;i             Allocated to registers r3 
                                    474 ;------------------------------------------------------------
                                    475 ;	main.c:11: char calculate_checksum(char* data) {
                                    476 ;	-----------------------------------------
                                    477 ;	 function calculate_checksum
                                    478 ;	-----------------------------------------
      000103                        479 _calculate_checksum:
                           000007   480 	ar7 = 0x07
                           000006   481 	ar6 = 0x06
                           000005   482 	ar5 = 0x05
                           000004   483 	ar4 = 0x04
                           000003   484 	ar3 = 0x03
                           000002   485 	ar2 = 0x02
                           000001   486 	ar1 = 0x01
                           000000   487 	ar0 = 0x00
      000103 AD 82            [24]  488 	mov	r5, dpl
      000105 AE 83            [24]  489 	mov	r6, dph
      000107 AF F0            [24]  490 	mov	r7, b
                                    491 ;	main.c:12: char cksum = 0;
      000109 7C 00            [12]  492 	mov	r4,#0x00
                                    493 ;	main.c:13: for (char i = 0; i < 4; i++) {
      00010B 7B 00            [12]  494 	mov	r3,#0x00
      00010D                        495 00103$:
      00010D BB 04 00         [24]  496 	cjne	r3,#0x04,00120$
      000110                        497 00120$:
      000110 50 16            [24]  498 	jnc	00101$
                                    499 ;	main.c:14: cksum ^= data[i];
      000112 EB               [12]  500 	mov	a,r3
      000113 2D               [12]  501 	add	a, r5
      000114 F8               [12]  502 	mov	r0,a
      000115 E4               [12]  503 	clr	a
      000116 3E               [12]  504 	addc	a, r6
      000117 F9               [12]  505 	mov	r1,a
      000118 8F 02            [24]  506 	mov	ar2,r7
      00011A 88 82            [24]  507 	mov	dpl,r0
      00011C 89 83            [24]  508 	mov	dph,r1
      00011E 8A F0            [24]  509 	mov	b,r2
      000120 12 03 B8         [24]  510 	lcall	__gptrget
      000123 62 04            [12]  511 	xrl	ar4,a
                                    512 ;	main.c:13: for (char i = 0; i < 4; i++) {
      000125 0B               [12]  513 	inc	r3
      000126 80 E5            [24]  514 	sjmp	00103$
      000128                        515 00101$:
                                    516 ;	main.c:16: return cksum;
      000128 8C 82            [24]  517 	mov	dpl, r4
                                    518 ;	main.c:17: }
      00012A 22               [24]  519 	ret
                                    520 ;------------------------------------------------------------
                                    521 ;Allocation info for local variables in function 'Send'
                                    522 ;------------------------------------------------------------
                                    523 ;i             Allocated to registers r7 
                                    524 ;------------------------------------------------------------
                                    525 ;	main.c:19: void Send(void) {
                                    526 ;	-----------------------------------------
                                    527 ;	 function Send
                                    528 ;	-----------------------------------------
      00012B                        529 _Send:
                                    530 ;	main.c:20: for (char i = 0; i < 5; i++) {
      00012B 7F 00            [12]  531 	mov	r7,#0x00
      00012D                        532 00106$:
      00012D BF 05 00         [24]  533 	cjne	r7,#0x05,00135$
      000130                        534 00135$:
      000130 50 0E            [24]  535 	jnc	00108$
                                    536 ;	main.c:21: SBUF = obuf[i];
      000132 EF               [12]  537 	mov	a,r7
      000133 24 26            [12]  538 	add	a, #_obuf
      000135 F9               [12]  539 	mov	r1,a
      000136 87 99            [24]  540 	mov	_SBUF,@r1
                                    541 ;	main.c:22: while (!TI);
      000138                        542 00101$:
                                    543 ;	main.c:23: TI = 0;
                                    544 ;	assignBit
      000138 10 99 02         [24]  545 	jbc	_TI,00137$
      00013B 80 FB            [24]  546 	sjmp	00101$
      00013D                        547 00137$:
                                    548 ;	main.c:20: for (char i = 0; i < 5; i++) {
      00013D 0F               [12]  549 	inc	r7
      00013E 80 ED            [24]  550 	sjmp	00106$
      000140                        551 00108$:
                                    552 ;	main.c:25: }
      000140 22               [24]  553 	ret
                                    554 ;------------------------------------------------------------
                                    555 ;Allocation info for local variables in function 'generate_and_send_random'
                                    556 ;------------------------------------------------------------
                                    557 ;i             Allocated to registers r7 
                                    558 ;digit         Allocated to registers r5 
                                    559 ;------------------------------------------------------------
                                    560 ;	main.c:27: void generate_and_send_random(void) {
                                    561 ;	-----------------------------------------
                                    562 ;	 function generate_and_send_random
                                    563 ;	-----------------------------------------
      000141                        564 _generate_and_send_random:
                                    565 ;	main.c:28: for (char i = 0; i < 4; i++) {
      000141 7F 00            [12]  566 	mov	r7,#0x00
      000143                        567 00103$:
      000143 BF 04 00         [24]  568 	cjne	r7,#0x04,00120$
      000146                        569 00120$:
      000146 50 23            [24]  570 	jnc	00101$
                                    571 ;	main.c:29: char digit = rand() % 10;
      000148 C0 07            [24]  572 	push	ar7
      00014A 12 02 AD         [24]  573 	lcall	_rand
      00014D 75 35 0A         [24]  574 	mov	__modsint_PARM_2,#0x0a
      000150 75 36 00         [24]  575 	mov	(__modsint_PARM_2 + 1),#0x00
      000153 12 03 D4         [24]  576 	lcall	__modsint
      000156 AD 82            [24]  577 	mov	r5, dpl
      000158 D0 07            [24]  578 	pop	ar7
                                    579 ;	main.c:30: tx_digits[i] = digit;
      00015A EF               [12]  580 	mov	a,r7
      00015B 24 2B            [12]  581 	add	a, #_tx_digits
      00015D F8               [12]  582 	mov	r0,a
      00015E A6 05            [24]  583 	mov	@r0,ar5
                                    584 ;	main.c:31: obuf[i] = '0' + digit;
      000160 EF               [12]  585 	mov	a,r7
      000161 24 26            [12]  586 	add	a, #_obuf
      000163 F9               [12]  587 	mov	r1,a
      000164 74 30            [12]  588 	mov	a,#0x30
      000166 2D               [12]  589 	add	a, r5
      000167 F7               [12]  590 	mov	@r1,a
                                    591 ;	main.c:28: for (char i = 0; i < 4; i++) {
      000168 0F               [12]  592 	inc	r7
      000169 80 D8            [24]  593 	sjmp	00103$
      00016B                        594 00101$:
                                    595 ;	main.c:33: obuf[4] = calculate_checksum(obuf);
      00016B 90 00 26         [24]  596 	mov	dptr,#_obuf
      00016E 75 F0 40         [24]  597 	mov	b, #0x40
      000171 12 01 03         [24]  598 	lcall	_calculate_checksum
      000174 E5 82            [12]  599 	mov	a, dpl
      000176 F5 2A            [12]  600 	mov	(_obuf + 0x0004),a
                                    601 ;	main.c:34: Send();
                                    602 ;	main.c:35: }
      000178 02 01 2B         [24]  603 	ljmp	_Send
                                    604 ;------------------------------------------------------------
                                    605 ;Allocation info for local variables in function 'main'
                                    606 ;------------------------------------------------------------
                                    607 ;key           Allocated to registers r7 
                                    608 ;new_key       Allocated to registers r6 
                                    609 ;i             Allocated to registers r6 
                                    610 ;------------------------------------------------------------
                                    611 ;	main.c:37: void main(void) {
                                    612 ;	-----------------------------------------
                                    613 ;	 function main
                                    614 ;	-----------------------------------------
      00017B                        615 _main:
                                    616 ;	main.c:38: char key = 16, new_key;
      00017B 7F 10            [12]  617 	mov	r7,#0x10
                                    618 ;	main.c:41: SCON = 0x50;
      00017D 75 98 50         [24]  619 	mov	_SCON,#0x50
                                    620 ;	main.c:42: SM2 = 0;
                                    621 ;	assignBit
      000180 C2 9D            [12]  622 	clr	_SM2
                                    623 ;	main.c:43: EA = 1;
                                    624 ;	assignBit
      000182 D2 AF            [12]  625 	setb	_EA
                                    626 ;	main.c:44: ES = 1;
                                    627 ;	assignBit
      000184 D2 AC            [12]  628 	setb	_ES
                                    629 ;	main.c:48: RCAP2H = 0xFB;
      000186 75 CB FB         [24]  630 	mov	_RCAP2H,#0xfb
                                    631 ;	main.c:49: RCAP2L = 0x1E;
      000189 75 CA 1E         [24]  632 	mov	_RCAP2L,#0x1e
                                    633 ;	main.c:50: TH2 = RCAP2H;
      00018C 85 CB CD         [24]  634 	mov	_TH2,_RCAP2H
                                    635 ;	main.c:51: TL2 = RCAP2L;
      00018F 85 CA CC         [24]  636 	mov	_TL2,_RCAP2L
                                    637 ;	main.c:52: T2CON = 0x34; 
      000192 75 C8 34         [24]  638 	mov	_T2CON,#0x34
                                    639 ;	main.c:53: TR2 = 1;
                                    640 ;	assignBit
      000195 D2 CA            [12]  641 	setb	_TR2
                                    642 ;	main.c:56: TMOD = 0x01;
      000197 75 89 01         [24]  643 	mov	_TMOD,#0x01
                                    644 ;	main.c:57: TH0 = 0xF8;
      00019A 75 8C F8         [24]  645 	mov	_TH0,#0xf8
                                    646 ;	main.c:58: TL0 = 0x30;
      00019D 75 8A 30         [24]  647 	mov	_TL0,#0x30
                                    648 ;	main.c:59: ET0 = 1;
                                    649 ;	assignBit
      0001A0 D2 A9            [12]  650 	setb	_ET0
                                    651 ;	main.c:60: TR0 = 1;
                                    652 ;	assignBit
      0001A2 D2 8C            [12]  653 	setb	_TR0
                                    654 ;	main.c:62: generate_and_send_random(); // 一開始產生亂數並傳送
      0001A4 C0 07            [24]  655 	push	ar7
      0001A6 12 01 41         [24]  656 	lcall	_generate_and_send_random
      0001A9 D0 07            [24]  657 	pop	ar7
                                    658 ;	main.c:64: while (1) {
      0001AB                        659 00110$:
                                    660 ;	main.c:65: new_key = KeyPad4x4();
      0001AB C0 07            [24]  661 	push	ar7
      0001AD 12 04 0A         [24]  662 	lcall	_KeyPad4x4
      0001B0 AE 82            [24]  663 	mov	r6, dpl
      0001B2 D0 07            [24]  664 	pop	ar7
                                    665 ;	main.c:66: if (new_key != 16 && new_key != key) {
      0001B4 BE 10 02         [24]  666 	cjne	r6,#0x10,00160$
      0001B7 80 0F            [24]  667 	sjmp	00102$
      0001B9                        668 00160$:
      0001B9 EE               [12]  669 	mov	a,r6
      0001BA B5 07 02         [24]  670 	cjne	a,ar7,00161$
      0001BD 80 09            [24]  671 	sjmp	00102$
      0001BF                        672 00161$:
                                    673 ;	main.c:67: generate_and_send_random(); // 任一鍵按下就更新亂數
      0001BF C0 06            [24]  674 	push	ar6
      0001C1 12 01 41         [24]  675 	lcall	_generate_and_send_random
      0001C4 D0 06            [24]  676 	pop	ar6
                                    677 ;	main.c:68: key = new_key;
      0001C6 8E 07            [24]  678 	mov	ar7,r6
      0001C8                        679 00102$:
                                    680 ;	main.c:71: if (i_idx == 5) {
      0001C8 74 05            [12]  681 	mov	a,#0x05
      0001CA B5 33 DE         [24]  682 	cjne	a,_i_idx,00110$
                                    683 ;	main.c:72: if (calculate_checksum(ibuf) == ibuf[4]) {
      0001CD 90 00 21         [24]  684 	mov	dptr,#_ibuf
      0001D0 75 F0 40         [24]  685 	mov	b, #0x40
      0001D3 C0 07            [24]  686 	push	ar7
      0001D5 12 01 03         [24]  687 	lcall	_calculate_checksum
      0001D8 AE 82            [24]  688 	mov	r6, dpl
      0001DA D0 07            [24]  689 	pop	ar7
      0001DC EE               [12]  690 	mov	a,r6
      0001DD B5 25 16         [24]  691 	cjne	a,(_ibuf + 0x0004),00106$
                                    692 ;	main.c:73: for (char i = 0; i < 4; i++) {
      0001E0 7E 00            [12]  693 	mov	r6,#0x00
      0001E2                        694 00113$:
      0001E2 BE 04 00         [24]  695 	cjne	r6,#0x04,00166$
      0001E5                        696 00166$:
      0001E5 50 0F            [24]  697 	jnc	00106$
                                    698 ;	main.c:74: rx_digits[i] = ibuf[i] - '0'; // 將 ASCII 轉回數字顯示
      0001E7 EE               [12]  699 	mov	a,r6
      0001E8 24 2F            [12]  700 	add	a, #_rx_digits
      0001EA F9               [12]  701 	mov	r1,a
      0001EB EE               [12]  702 	mov	a,r6
      0001EC 24 21            [12]  703 	add	a, #_ibuf
      0001EE F8               [12]  704 	mov	r0,a
      0001EF E6               [12]  705 	mov	a,@r0
      0001F0 24 D0            [12]  706 	add	a,#0xd0
      0001F2 F7               [12]  707 	mov	@r1,a
                                    708 ;	main.c:73: for (char i = 0; i < 4; i++) {
      0001F3 0E               [12]  709 	inc	r6
      0001F4 80 EC            [24]  710 	sjmp	00113$
      0001F6                        711 00106$:
                                    712 ;	main.c:77: i_idx = 0; // 準備接收下一筆
      0001F6 75 33 00         [24]  713 	mov	_i_idx,#0x00
                                    714 ;	main.c:80: }
      0001F9 80 B0            [24]  715 	sjmp	00110$
                                    716 ;------------------------------------------------------------
                                    717 ;Allocation info for local variables in function 'timer0_isr'
                                    718 ;------------------------------------------------------------
                                    719 ;	main.c:82: void timer0_isr(void) __interrupt(1) __using(1) {
                                    720 ;	-----------------------------------------
                                    721 ;	 function timer0_isr
                                    722 ;	-----------------------------------------
      0001FB                        723 _timer0_isr:
                           00000F   724 	ar7 = 0x0f
                           00000E   725 	ar6 = 0x0e
                           00000D   726 	ar5 = 0x0d
                           00000C   727 	ar4 = 0x0c
                           00000B   728 	ar3 = 0x0b
                           00000A   729 	ar2 = 0x0a
                           000009   730 	ar1 = 0x09
                           000008   731 	ar0 = 0x08
      0001FB C0 20            [24]  732 	push	bits
      0001FD C0 E0            [24]  733 	push	acc
      0001FF C0 F0            [24]  734 	push	b
      000201 C0 82            [24]  735 	push	dpl
      000203 C0 83            [24]  736 	push	dph
      000205 C0 07            [24]  737 	push	(0+7)
      000207 C0 06            [24]  738 	push	(0+6)
      000209 C0 05            [24]  739 	push	(0+5)
      00020B C0 04            [24]  740 	push	(0+4)
      00020D C0 03            [24]  741 	push	(0+3)
      00020F C0 02            [24]  742 	push	(0+2)
      000211 C0 01            [24]  743 	push	(0+1)
      000213 C0 00            [24]  744 	push	(0+0)
      000215 C0 D0            [24]  745 	push	psw
      000217 75 D0 08         [24]  746 	mov	psw,#0x08
                                    747 ;	main.c:83: TH0 = 0xF8;
      00021A 75 8C F8         [24]  748 	mov	_TH0,#0xf8
                                    749 ;	main.c:84: TL0 = 0x30;
      00021D 75 8A 30         [24]  750 	mov	_TL0,#0x30
                                    751 ;	main.c:85: P1 = 0x00 + j;
      000220 85 34 90         [24]  752 	mov	_P1,_j
                                    753 ;	main.c:87: if (j < 4)
      000223 74 FC            [12]  754 	mov	a,#0x100 - 0x04
      000225 25 34            [12]  755 	add	a,_j
      000227 40 12            [24]  756 	jc	00102$
                                    757 ;	main.c:88: LED_Display(rx_digits[j]);      // 左側顯示：接收到的數字
      000229 E5 34            [12]  758 	mov	a,_j
      00022B 24 2F            [12]  759 	add	a, #_rx_digits
      00022D F9               [12]  760 	mov	r1,a
      00022E 87 82            [24]  761 	mov	dpl,@r1
      000230 75 D0 00         [24]  762 	mov	psw,#0x00
      000233 12 03 7A         [24]  763 	lcall	_LED_Display
      000236 75 D0 08         [24]  764 	mov	psw,#0x08
      000239 80 12            [24]  765 	sjmp	00103$
      00023B                        766 00102$:
                                    767 ;	main.c:90: LED_Display(tx_digits[j - 4]);  // 右側顯示：自己產生的亂數
      00023B E5 34            [12]  768 	mov	a,_j
      00023D 24 FC            [12]  769 	add	a,#0xfc
      00023F 24 2B            [12]  770 	add	a, #_tx_digits
      000241 F9               [12]  771 	mov	r1,a
      000242 87 82            [24]  772 	mov	dpl,@r1
      000244 75 D0 00         [24]  773 	mov	psw,#0x00
      000247 12 03 7A         [24]  774 	lcall	_LED_Display
      00024A 75 D0 08         [24]  775 	mov	psw,#0x08
      00024D                        776 00103$:
                                    777 ;	main.c:92: j = (j + 1) % 8;
      00024D AE 34            [24]  778 	mov	r6,_j
      00024F 7F 00            [12]  779 	mov	r7,#0x00
      000251 8E 82            [24]  780 	mov	dpl,r6
      000253 8F 83            [24]  781 	mov	dph,r7
      000255 A3               [24]  782 	inc	dptr
      000256 75 35 08         [24]  783 	mov	__modsint_PARM_2,#0x08
      000259 8F 36            [24]  784 	mov	(__modsint_PARM_2 + 1),r7
      00025B 75 D0 00         [24]  785 	mov	psw,#0x00
      00025E 12 03 D4         [24]  786 	lcall	__modsint
      000261 75 D0 08         [24]  787 	mov	psw,#0x08
      000264 AE 82            [24]  788 	mov	r6, dpl
      000266 AF 83            [24]  789 	mov	r7, dph
      000268 8E 34            [24]  790 	mov	_j,r6
                                    791 ;	main.c:93: }
      00026A D0 D0            [24]  792 	pop	psw
      00026C D0 00            [24]  793 	pop	(0+0)
      00026E D0 01            [24]  794 	pop	(0+1)
      000270 D0 02            [24]  795 	pop	(0+2)
      000272 D0 03            [24]  796 	pop	(0+3)
      000274 D0 04            [24]  797 	pop	(0+4)
      000276 D0 05            [24]  798 	pop	(0+5)
      000278 D0 06            [24]  799 	pop	(0+6)
      00027A D0 07            [24]  800 	pop	(0+7)
      00027C D0 83            [24]  801 	pop	dph
      00027E D0 82            [24]  802 	pop	dpl
      000280 D0 F0            [24]  803 	pop	b
      000282 D0 E0            [24]  804 	pop	acc
      000284 D0 20            [24]  805 	pop	bits
      000286 02 00 6C         [24]  806 	ljmp	sdcc_atomic_maybe_rollback
                                    807 ;------------------------------------------------------------
                                    808 ;Allocation info for local variables in function 'serial_isr'
                                    809 ;------------------------------------------------------------
                                    810 ;	main.c:95: void serial_isr(void) __interrupt(4) __using(3) {
                                    811 ;	-----------------------------------------
                                    812 ;	 function serial_isr
                                    813 ;	-----------------------------------------
      000289                        814 _serial_isr:
                           00001F   815 	ar7 = 0x1f
                           00001E   816 	ar6 = 0x1e
                           00001D   817 	ar5 = 0x1d
                           00001C   818 	ar4 = 0x1c
                           00001B   819 	ar3 = 0x1b
                           00001A   820 	ar2 = 0x1a
                           000019   821 	ar1 = 0x19
                           000018   822 	ar0 = 0x18
      000289 C0 E0            [24]  823 	push	acc
      00028B C0 D0            [24]  824 	push	psw
      00028D 75 D0 18         [24]  825 	mov	psw,#0x18
                                    826 ;	main.c:96: if (RI) {
      000290 30 98 15         [24]  827 	jnb	_RI,00105$
                                    828 ;	main.c:97: ibuf[i_idx++] = SBUF;
      000293 AF 33            [24]  829 	mov	r7,_i_idx
      000295 05 33            [12]  830 	inc	_i_idx
      000297 EF               [12]  831 	mov	a,r7
      000298 24 21            [12]  832 	add	a, #_ibuf
      00029A F8               [12]  833 	mov	r0,a
      00029B A6 99            [24]  834 	mov	@r0,_SBUF
                                    835 ;	main.c:98: if (i_idx > 4) i_idx = 5; // 準備主程式處理封包
      00029D E5 33            [12]  836 	mov	a,_i_idx
      00029F 24 FB            [12]  837 	add	a,#0xff - 0x04
      0002A1 50 03            [24]  838 	jnc	00102$
      0002A3 75 33 05         [24]  839 	mov	_i_idx,#0x05
      0002A6                        840 00102$:
                                    841 ;	main.c:99: RI = 0;
                                    842 ;	assignBit
      0002A6 C2 98            [12]  843 	clr	_RI
      0002A8                        844 00105$:
                                    845 ;	main.c:101: }
      0002A8 D0 D0            [24]  846 	pop	psw
      0002AA D0 E0            [24]  847 	pop	acc
      0002AC 32               [24]  848 	reti
                                    849 ;	eliminated unneeded push/pop dpl
                                    850 ;	eliminated unneeded push/pop dph
                                    851 ;	eliminated unneeded push/pop b
                                    852 	.area CSEG    (CODE)
                                    853 	.area CONST   (CODE)
                                    854 	.area XINIT   (CODE)
                                    855 	.area CABS    (ABS,CODE)
