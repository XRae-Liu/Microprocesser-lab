;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.0 #15242 (MINGW64)
;--------------------------------------------------------
	.module main
	
	.optsdcc -mmcs51 --model-small
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _serial_isr
	.globl _timer0_isr
	.globl _main
	.globl _generate_and_send_random
	.globl _Send
	.globl _calculate_checksum
	.globl _LED_Display
	.globl _KeyPad4x4
	.globl _rand
	.globl _TF2
	.globl _EXF2
	.globl _RCLK
	.globl _TCLK
	.globl _EXEN2
	.globl _TR2
	.globl _C_T2
	.globl _CP_RL2
	.globl _T2CON_7
	.globl _T2CON_6
	.globl _T2CON_5
	.globl _T2CON_4
	.globl _T2CON_3
	.globl _T2CON_2
	.globl _T2CON_1
	.globl _T2CON_0
	.globl _PT2
	.globl _ET2
	.globl _CY
	.globl _AC
	.globl _F0
	.globl _RS1
	.globl _RS0
	.globl _OV
	.globl _F1
	.globl _P
	.globl _PS
	.globl _PT1
	.globl _PX1
	.globl _PT0
	.globl _PX0
	.globl _RD
	.globl _WR
	.globl _T1
	.globl _T0
	.globl _INT1
	.globl _INT0
	.globl _TXD
	.globl _RXD
	.globl _P3_7
	.globl _P3_6
	.globl _P3_5
	.globl _P3_4
	.globl _P3_3
	.globl _P3_2
	.globl _P3_1
	.globl _P3_0
	.globl _EA
	.globl _ES
	.globl _ET1
	.globl _EX1
	.globl _ET0
	.globl _EX0
	.globl _P2_7
	.globl _P2_6
	.globl _P2_5
	.globl _P2_4
	.globl _P2_3
	.globl _P2_2
	.globl _P2_1
	.globl _P2_0
	.globl _SM0
	.globl _SM1
	.globl _SM2
	.globl _REN
	.globl _TB8
	.globl _RB8
	.globl _TI
	.globl _RI
	.globl _P1_7
	.globl _P1_6
	.globl _P1_5
	.globl _P1_4
	.globl _P1_3
	.globl _P1_2
	.globl _P1_1
	.globl _P1_0
	.globl _TF1
	.globl _TR1
	.globl _TF0
	.globl _TR0
	.globl _IE1
	.globl _IT1
	.globl _IE0
	.globl _IT0
	.globl _P0_7
	.globl _P0_6
	.globl _P0_5
	.globl _P0_4
	.globl _P0_3
	.globl _P0_2
	.globl _P0_1
	.globl _P0_0
	.globl _TH2
	.globl _TL2
	.globl _RCAP2H
	.globl _RCAP2L
	.globl _T2CON
	.globl _B
	.globl _ACC
	.globl _PSW
	.globl _IP
	.globl _P3
	.globl _IE
	.globl _P2
	.globl _SBUF
	.globl _SCON
	.globl _P1
	.globl _TH1
	.globl _TH0
	.globl _TL1
	.globl _TL0
	.globl _TMOD
	.globl _TCON
	.globl _PCON
	.globl _DPH
	.globl _DPL
	.globl _SP
	.globl _P0
	.globl _j
	.globl _i_idx
	.globl _rx_digits
	.globl _tx_digits
	.globl _obuf
	.globl _ibuf
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area RSEG    (ABS,DATA)
	.org 0x0000
_P0	=	0x0080
_SP	=	0x0081
_DPL	=	0x0082
_DPH	=	0x0083
_PCON	=	0x0087
_TCON	=	0x0088
_TMOD	=	0x0089
_TL0	=	0x008a
_TL1	=	0x008b
_TH0	=	0x008c
_TH1	=	0x008d
_P1	=	0x0090
_SCON	=	0x0098
_SBUF	=	0x0099
_P2	=	0x00a0
_IE	=	0x00a8
_P3	=	0x00b0
_IP	=	0x00b8
_PSW	=	0x00d0
_ACC	=	0x00e0
_B	=	0x00f0
_T2CON	=	0x00c8
_RCAP2L	=	0x00ca
_RCAP2H	=	0x00cb
_TL2	=	0x00cc
_TH2	=	0x00cd
;--------------------------------------------------------
; special function bits
;--------------------------------------------------------
	.area RSEG    (ABS,DATA)
	.org 0x0000
_P0_0	=	0x0080
_P0_1	=	0x0081
_P0_2	=	0x0082
_P0_3	=	0x0083
_P0_4	=	0x0084
_P0_5	=	0x0085
_P0_6	=	0x0086
_P0_7	=	0x0087
_IT0	=	0x0088
_IE0	=	0x0089
_IT1	=	0x008a
_IE1	=	0x008b
_TR0	=	0x008c
_TF0	=	0x008d
_TR1	=	0x008e
_TF1	=	0x008f
_P1_0	=	0x0090
_P1_1	=	0x0091
_P1_2	=	0x0092
_P1_3	=	0x0093
_P1_4	=	0x0094
_P1_5	=	0x0095
_P1_6	=	0x0096
_P1_7	=	0x0097
_RI	=	0x0098
_TI	=	0x0099
_RB8	=	0x009a
_TB8	=	0x009b
_REN	=	0x009c
_SM2	=	0x009d
_SM1	=	0x009e
_SM0	=	0x009f
_P2_0	=	0x00a0
_P2_1	=	0x00a1
_P2_2	=	0x00a2
_P2_3	=	0x00a3
_P2_4	=	0x00a4
_P2_5	=	0x00a5
_P2_6	=	0x00a6
_P2_7	=	0x00a7
_EX0	=	0x00a8
_ET0	=	0x00a9
_EX1	=	0x00aa
_ET1	=	0x00ab
_ES	=	0x00ac
_EA	=	0x00af
_P3_0	=	0x00b0
_P3_1	=	0x00b1
_P3_2	=	0x00b2
_P3_3	=	0x00b3
_P3_4	=	0x00b4
_P3_5	=	0x00b5
_P3_6	=	0x00b6
_P3_7	=	0x00b7
_RXD	=	0x00b0
_TXD	=	0x00b1
_INT0	=	0x00b2
_INT1	=	0x00b3
_T0	=	0x00b4
_T1	=	0x00b5
_WR	=	0x00b6
_RD	=	0x00b7
_PX0	=	0x00b8
_PT0	=	0x00b9
_PX1	=	0x00ba
_PT1	=	0x00bb
_PS	=	0x00bc
_P	=	0x00d0
_F1	=	0x00d1
_OV	=	0x00d2
_RS0	=	0x00d3
_RS1	=	0x00d4
_F0	=	0x00d5
_AC	=	0x00d6
_CY	=	0x00d7
_ET2	=	0x00ad
_PT2	=	0x00bd
_T2CON_0	=	0x00c8
_T2CON_1	=	0x00c9
_T2CON_2	=	0x00ca
_T2CON_3	=	0x00cb
_T2CON_4	=	0x00cc
_T2CON_5	=	0x00cd
_T2CON_6	=	0x00ce
_T2CON_7	=	0x00cf
_CP_RL2	=	0x00c8
_C_T2	=	0x00c9
_TR2	=	0x00ca
_EXEN2	=	0x00cb
_TCLK	=	0x00cc
_RCLK	=	0x00cd
_EXF2	=	0x00ce
_TF2	=	0x00cf
;--------------------------------------------------------
; overlayable register banks
;--------------------------------------------------------
	.area REG_BANK_0	(REL,OVR,DATA)
	.ds 8
	.area REG_BANK_1	(REL,OVR,DATA)
	.ds 8
	.area REG_BANK_3	(REL,OVR,DATA)
	.ds 8
;--------------------------------------------------------
; overlayable bit register bank
;--------------------------------------------------------
	.area BIT_BANK	(REL,OVR,DATA)
bits:
	.ds 1
	b0 = bits[0]
	b1 = bits[1]
	b2 = bits[2]
	b3 = bits[3]
	b4 = bits[4]
	b5 = bits[5]
	b6 = bits[6]
	b7 = bits[7]
;--------------------------------------------------------
; internal ram data
;--------------------------------------------------------
	.area DSEG    (DATA)
_ibuf::
	.ds 5
_obuf::
	.ds 5
_tx_digits::
	.ds 4
_rx_digits::
	.ds 4
_i_idx::
	.ds 1
_j::
	.ds 1
;--------------------------------------------------------
; overlayable items in internal ram
;--------------------------------------------------------
	.area	OSEG    (OVR,DATA)
	.area	OSEG    (OVR,DATA)
;--------------------------------------------------------
; Stack segment in internal ram
;--------------------------------------------------------
	.area SSEG
__start__stack:
	.ds	1

;--------------------------------------------------------
; indirectly addressable internal ram data
;--------------------------------------------------------
	.area ISEG    (DATA)
;--------------------------------------------------------
; absolute internal ram data
;--------------------------------------------------------
	.area IABS    (ABS,DATA)
	.area IABS    (ABS,DATA)
;--------------------------------------------------------
; bit data
;--------------------------------------------------------
	.area BSEG    (BIT)
;--------------------------------------------------------
; paged external ram data
;--------------------------------------------------------
	.area PSEG    (PAG,XDATA)
;--------------------------------------------------------
; uninitialized external ram data
;--------------------------------------------------------
	.area XSEG    (XDATA)
;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area XABS    (ABS,XDATA)
;--------------------------------------------------------
; initialized external ram data
;--------------------------------------------------------
	.area XISEG   (XDATA)
	.area HOME    (CODE)
	.area GSINIT0 (CODE)
	.area GSINIT1 (CODE)
	.area GSINIT2 (CODE)
	.area GSINIT3 (CODE)
	.area GSINIT4 (CODE)
	.area GSINIT5 (CODE)
	.area GSINIT  (CODE)
	.area GSFINAL (CODE)
	.area CSEG    (CODE)
;--------------------------------------------------------
; interrupt vector
;--------------------------------------------------------
	.area HOME    (CODE)
__interrupt_vect:
	ljmp	__sdcc_gsinit_startup
	reti
	.ds	7
	ljmp	_timer0_isr
	.ds	5
	reti
	.ds	7
	reti
	.ds	7
	ljmp	_serial_isr
; restartable atomic support routines
	.ds	2
sdcc_atomic_exchange_rollback_start::
	nop
	nop
sdcc_atomic_exchange_pdata_impl:
	movx	a, @r0
	mov	r3, a
	mov	a, r2
	movx	@r0, a
	sjmp	sdcc_atomic_exchange_exit
	nop
	nop
sdcc_atomic_exchange_xdata_impl:
	movx	a, @dptr
	mov	r3, a
	mov	a, r2
	movx	@dptr, a
	sjmp	sdcc_atomic_exchange_exit
sdcc_atomic_compare_exchange_idata_impl:
	mov	a, @r0
	cjne	a, ar2, .+#5
	mov	a, r3
	mov	@r0, a
	ret
	nop
sdcc_atomic_compare_exchange_pdata_impl:
	movx	a, @r0
	cjne	a, ar2, .+#5
	mov	a, r3
	movx	@r0, a
	ret
	nop
sdcc_atomic_compare_exchange_xdata_impl:
	movx	a, @dptr
	cjne	a, ar2, .+#5
	mov	a, r3
	movx	@dptr, a
	ret
sdcc_atomic_exchange_rollback_end::

sdcc_atomic_exchange_gptr_impl::
	jnb	b.6, sdcc_atomic_exchange_xdata_impl
	mov	r0, dpl
	jb	b.5, sdcc_atomic_exchange_pdata_impl
sdcc_atomic_exchange_idata_impl:
	mov	a, r2
	xch	a, @r0
	mov	dpl, a
	ret
sdcc_atomic_exchange_exit:
	mov	dpl, r3
	ret
sdcc_atomic_compare_exchange_gptr_impl::
	jnb	b.6, sdcc_atomic_compare_exchange_xdata_impl
	mov	r0, dpl
	jb	b.5, sdcc_atomic_compare_exchange_pdata_impl
	sjmp	sdcc_atomic_compare_exchange_idata_impl
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area HOME    (CODE)
	.area GSINIT  (CODE)
	.area GSFINAL (CODE)
	.area GSINIT  (CODE)
	.globl __sdcc_gsinit_startup
	.globl __sdcc_program_startup
	.globl __start__stack
	.globl __mcs51_genXINIT
	.globl __mcs51_genXRAMCLEAR
	.globl __mcs51_genRAMCLEAR
;	main.c:8: char i_idx = 0;
	mov	_i_idx,#0x00
;	main.c:9: char j = 0;
	mov	_j,#0x00
	.area GSFINAL (CODE)
	ljmp	__sdcc_program_startup
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area HOME    (CODE)
	.area HOME    (CODE)
__sdcc_program_startup:
	ljmp	_main
;	return from main will return to caller
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area CSEG    (CODE)
;------------------------------------------------------------
;Allocation info for local variables in function 'calculate_checksum'
;------------------------------------------------------------
;data          Allocated to registers r5 r6 r7 
;cksum         Allocated to registers r4 
;i             Allocated to registers r3 
;------------------------------------------------------------
;	main.c:11: char calculate_checksum(char* data) {
;	-----------------------------------------
;	 function calculate_checksum
;	-----------------------------------------
_calculate_checksum:
	ar7 = 0x07
	ar6 = 0x06
	ar5 = 0x05
	ar4 = 0x04
	ar3 = 0x03
	ar2 = 0x02
	ar1 = 0x01
	ar0 = 0x00
	mov	r5, dpl
	mov	r6, dph
	mov	r7, b
;	main.c:12: char cksum = 0;
	mov	r4,#0x00
;	main.c:13: for (char i = 0; i < 4; i++) {
	mov	r3,#0x00
00103$:
	cjne	r3,#0x04,00120$
00120$:
	jnc	00101$
;	main.c:14: cksum ^= data[i];
	mov	a,r3
	add	a, r5
	mov	r0,a
	clr	a
	addc	a, r6
	mov	r1,a
	mov	ar2,r7
	mov	dpl,r0
	mov	dph,r1
	mov	b,r2
	lcall	__gptrget
	xrl	ar4,a
;	main.c:13: for (char i = 0; i < 4; i++) {
	inc	r3
	sjmp	00103$
00101$:
;	main.c:16: return cksum;
	mov	dpl, r4
;	main.c:17: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'Send'
;------------------------------------------------------------
;i             Allocated to registers r7 
;------------------------------------------------------------
;	main.c:19: void Send(void) {
;	-----------------------------------------
;	 function Send
;	-----------------------------------------
_Send:
;	main.c:20: for (char i = 0; i < 5; i++) {
	mov	r7,#0x00
00106$:
	cjne	r7,#0x05,00135$
00135$:
	jnc	00108$
;	main.c:21: SBUF = obuf[i];
	mov	a,r7
	add	a, #_obuf
	mov	r1,a
	mov	_SBUF,@r1
;	main.c:22: while (!TI);
00101$:
;	main.c:23: TI = 0;
;	assignBit
	jbc	_TI,00137$
	sjmp	00101$
00137$:
;	main.c:20: for (char i = 0; i < 5; i++) {
	inc	r7
	sjmp	00106$
00108$:
;	main.c:25: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'generate_and_send_random'
;------------------------------------------------------------
;i             Allocated to registers r7 
;digit         Allocated to registers r5 
;------------------------------------------------------------
;	main.c:27: void generate_and_send_random(void) {
;	-----------------------------------------
;	 function generate_and_send_random
;	-----------------------------------------
_generate_and_send_random:
;	main.c:28: for (char i = 0; i < 4; i++) {
	mov	r7,#0x00
00103$:
	cjne	r7,#0x04,00120$
00120$:
	jnc	00101$
;	main.c:29: char digit = rand() % 10;
	push	ar7
	lcall	_rand
	mov	__modsint_PARM_2,#0x0a
	mov	(__modsint_PARM_2 + 1),#0x00
	lcall	__modsint
	mov	r5, dpl
	pop	ar7
;	main.c:30: tx_digits[i] = digit;
	mov	a,r7
	add	a, #_tx_digits
	mov	r0,a
	mov	@r0,ar5
;	main.c:31: obuf[i] = '0' + digit;
	mov	a,r7
	add	a, #_obuf
	mov	r1,a
	mov	a,#0x30
	add	a, r5
	mov	@r1,a
;	main.c:28: for (char i = 0; i < 4; i++) {
	inc	r7
	sjmp	00103$
00101$:
;	main.c:33: obuf[4] = calculate_checksum(obuf);
	mov	dptr,#_obuf
	mov	b, #0x40
	lcall	_calculate_checksum
	mov	a, dpl
	mov	(_obuf + 0x0004),a
;	main.c:34: Send();
;	main.c:35: }
	ljmp	_Send
;------------------------------------------------------------
;Allocation info for local variables in function 'main'
;------------------------------------------------------------
;key           Allocated to registers r7 
;new_key       Allocated to registers r6 
;i             Allocated to registers r6 
;------------------------------------------------------------
;	main.c:37: void main(void) {
;	-----------------------------------------
;	 function main
;	-----------------------------------------
_main:
;	main.c:38: char key = 16, new_key;
	mov	r7,#0x10
;	main.c:41: SCON = 0x50;
	mov	_SCON,#0x50
;	main.c:42: SM2 = 0;
;	assignBit
	clr	_SM2
;	main.c:43: EA = 1;
;	assignBit
	setb	_EA
;	main.c:44: ES = 1;
;	assignBit
	setb	_ES
;	main.c:48: RCAP2H = 0xFB;
	mov	_RCAP2H,#0xfb
;	main.c:49: RCAP2L = 0x1E;
	mov	_RCAP2L,#0x1e
;	main.c:50: TH2 = RCAP2H;
	mov	_TH2,_RCAP2H
;	main.c:51: TL2 = RCAP2L;
	mov	_TL2,_RCAP2L
;	main.c:52: T2CON = 0x34; 
	mov	_T2CON,#0x34
;	main.c:53: TR2 = 1;
;	assignBit
	setb	_TR2
;	main.c:56: TMOD = 0x01;
	mov	_TMOD,#0x01
;	main.c:57: TH0 = 0xF8;
	mov	_TH0,#0xf8
;	main.c:58: TL0 = 0x30;
	mov	_TL0,#0x30
;	main.c:59: ET0 = 1;
;	assignBit
	setb	_ET0
;	main.c:60: TR0 = 1;
;	assignBit
	setb	_TR0
;	main.c:62: generate_and_send_random(); // 一開始產生亂數並傳送
	push	ar7
	lcall	_generate_and_send_random
	pop	ar7
;	main.c:64: while (1) {
00110$:
;	main.c:65: new_key = KeyPad4x4();
	push	ar7
	lcall	_KeyPad4x4
	mov	r6, dpl
	pop	ar7
;	main.c:66: if (new_key != 16 && new_key != key) {
	cjne	r6,#0x10,00160$
	sjmp	00102$
00160$:
	mov	a,r6
	cjne	a,ar7,00161$
	sjmp	00102$
00161$:
;	main.c:67: generate_and_send_random(); // 任一鍵按下就更新亂數
	push	ar6
	lcall	_generate_and_send_random
	pop	ar6
;	main.c:68: key = new_key;
	mov	ar7,r6
00102$:
;	main.c:71: if (i_idx == 5) {
	mov	a,#0x05
	cjne	a,_i_idx,00110$
;	main.c:72: if (calculate_checksum(ibuf) == ibuf[4]) {
	mov	dptr,#_ibuf
	mov	b, #0x40
	push	ar7
	lcall	_calculate_checksum
	mov	r6, dpl
	pop	ar7
	mov	a,r6
	cjne	a,(_ibuf + 0x0004),00106$
;	main.c:73: for (char i = 0; i < 4; i++) {
	mov	r6,#0x00
00113$:
	cjne	r6,#0x04,00166$
00166$:
	jnc	00106$
;	main.c:74: rx_digits[i] = ibuf[i] - '0'; // 將 ASCII 轉回數字顯示
	mov	a,r6
	add	a, #_rx_digits
	mov	r1,a
	mov	a,r6
	add	a, #_ibuf
	mov	r0,a
	mov	a,@r0
	add	a,#0xd0
	mov	@r1,a
;	main.c:73: for (char i = 0; i < 4; i++) {
	inc	r6
	sjmp	00113$
00106$:
;	main.c:77: i_idx = 0; // 準備接收下一筆
	mov	_i_idx,#0x00
;	main.c:80: }
	sjmp	00110$
;------------------------------------------------------------
;Allocation info for local variables in function 'timer0_isr'
;------------------------------------------------------------
;	main.c:82: void timer0_isr(void) __interrupt(1) __using(1) {
;	-----------------------------------------
;	 function timer0_isr
;	-----------------------------------------
_timer0_isr:
	ar7 = 0x0f
	ar6 = 0x0e
	ar5 = 0x0d
	ar4 = 0x0c
	ar3 = 0x0b
	ar2 = 0x0a
	ar1 = 0x09
	ar0 = 0x08
	push	bits
	push	acc
	push	b
	push	dpl
	push	dph
	push	(0+7)
	push	(0+6)
	push	(0+5)
	push	(0+4)
	push	(0+3)
	push	(0+2)
	push	(0+1)
	push	(0+0)
	push	psw
	mov	psw,#0x08
;	main.c:83: TH0 = 0xF8;
	mov	_TH0,#0xf8
;	main.c:84: TL0 = 0x30;
	mov	_TL0,#0x30
;	main.c:85: P1 = 0x00 + j;
	mov	_P1,_j
;	main.c:87: if (j < 4)
	mov	a,#0x100 - 0x04
	add	a,_j
	jc	00102$
;	main.c:88: LED_Display(rx_digits[j]);      // 左側顯示：接收到的數字
	mov	a,_j
	add	a, #_rx_digits
	mov	r1,a
	mov	dpl,@r1
	mov	psw,#0x00
	lcall	_LED_Display
	mov	psw,#0x08
	sjmp	00103$
00102$:
;	main.c:90: LED_Display(tx_digits[j - 4]);  // 右側顯示：自己產生的亂數
	mov	a,_j
	add	a,#0xfc
	add	a, #_tx_digits
	mov	r1,a
	mov	dpl,@r1
	mov	psw,#0x00
	lcall	_LED_Display
	mov	psw,#0x08
00103$:
;	main.c:92: j = (j + 1) % 8;
	mov	r6,_j
	mov	r7,#0x00
	mov	dpl,r6
	mov	dph,r7
	inc	dptr
	mov	__modsint_PARM_2,#0x08
	mov	(__modsint_PARM_2 + 1),r7
	mov	psw,#0x00
	lcall	__modsint
	mov	psw,#0x08
	mov	r6, dpl
	mov	r7, dph
	mov	_j,r6
;	main.c:93: }
	pop	psw
	pop	(0+0)
	pop	(0+1)
	pop	(0+2)
	pop	(0+3)
	pop	(0+4)
	pop	(0+5)
	pop	(0+6)
	pop	(0+7)
	pop	dph
	pop	dpl
	pop	b
	pop	acc
	pop	bits
	ljmp	sdcc_atomic_maybe_rollback
;------------------------------------------------------------
;Allocation info for local variables in function 'serial_isr'
;------------------------------------------------------------
;	main.c:95: void serial_isr(void) __interrupt(4) __using(3) {
;	-----------------------------------------
;	 function serial_isr
;	-----------------------------------------
_serial_isr:
	ar7 = 0x1f
	ar6 = 0x1e
	ar5 = 0x1d
	ar4 = 0x1c
	ar3 = 0x1b
	ar2 = 0x1a
	ar1 = 0x19
	ar0 = 0x18
	push	acc
	push	psw
	mov	psw,#0x18
;	main.c:96: if (RI) {
	jnb	_RI,00105$
;	main.c:97: ibuf[i_idx++] = SBUF;
	mov	r7,_i_idx
	inc	_i_idx
	mov	a,r7
	add	a, #_ibuf
	mov	r0,a
	mov	@r0,_SBUF
;	main.c:98: if (i_idx > 4) i_idx = 5; // 準備主程式處理封包
	mov	a,_i_idx
	add	a,#0xff - 0x04
	jnc	00102$
	mov	_i_idx,#0x05
00102$:
;	main.c:99: RI = 0;
;	assignBit
	clr	_RI
00105$:
;	main.c:101: }
	pop	psw
	pop	acc
	reti
;	eliminated unneeded push/pop dpl
;	eliminated unneeded push/pop dph
;	eliminated unneeded push/pop b
	.area CSEG    (CODE)
	.area CONST   (CODE)
	.area XINIT   (CODE)
	.area CABS    (ABS,CODE)
