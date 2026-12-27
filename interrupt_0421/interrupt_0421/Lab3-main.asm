;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.0 #15242 (MINGW64)
;--------------------------------------------------------
	.module Lab3_main
	
	.optsdcc -mmcs51 --model-small
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _main
	.globl _check_keypad
	.globl _ext0_isr
	.globl _timer0_isr
	.globl _KeyPad4x4
	.globl _LED_Display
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
	.globl _keypad_check
	.globl _ov
	.globl _value
	.globl _display
	.globl _j
	.globl _i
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
;--------------------------------------------------------
; overlayable register banks
;--------------------------------------------------------
	.area REG_BANK_0	(REL,OVR,DATA)
	.ds 8
	.area REG_BANK_1	(REL,OVR,DATA)
	.ds 8
	.area REG_BANK_2	(REL,OVR,DATA)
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
_i::
	.ds 1
_j::
	.ds 1
_display::
	.ds 8
_value::
	.ds 1
_ov::
	.ds 1
_keypad_check::
	.ds 1
;--------------------------------------------------------
; overlayable items in internal ram
;--------------------------------------------------------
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
	ljmp	_ext0_isr
	.ds	5
	ljmp	_timer0_isr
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
;	Lab3-main.c:14: unsigned char i, j = 0;
	mov	_j,#0x00
;	Lab3-main.c:15: unsigned char display[8] = { 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10 };  //存七段顯示器顯示的數字，初始化為空
	mov	_display,#0x10
	mov	(_display + 0x0001),#0x10
	mov	(_display + 0x0002),#0x10
	mov	(_display + 0x0003),#0x10
	mov	(_display + 0x0004),#0x10
	mov	(_display + 0x0005),#0x10
	mov	(_display + 0x0006),#0x10
	mov	(_display + 0x0007),#0x10
;	Lab3-main.c:16: char value = 17;
	mov	_value,#0x11
;	Lab3-main.c:17: char ov = 18;
	mov	_ov,#0x12
;	Lab3-main.c:18: unsigned char keypad_check = 0;  // 改用 unsigned char 替代 bit 類型
	mov	_keypad_check,#0x00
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
;Allocation info for local variables in function 'timer0_isr'
;------------------------------------------------------------
;	Lab3-main.c:21: void timer0_isr(void) __interrupt(1) __using(1)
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
;	Lab3-main.c:23: TH0 = TH0_R;    // 重新加載 TH0 的值 (存計數器高 8 位)
	mov	_TH0,#0xec
;	Lab3-main.c:24: TL0 = TL0_R;    // 重新加載 TL0 的值 (存計數器低 8 位)
	mov	_TL0,#0x78
;	Lab3-main.c:27: P1 = 0x00 + j;    // 顯示數字的位置
;	Lab3-main.c:28: LED_Display(display[j]);
	mov	a,_j
	mov	_P1,a
	add	a, #_display
	mov	r1,a
	mov	dpl,@r1
	mov	psw,#0x00
	lcall	_LED_Display
	mov	psw,#0x08
;	Lab3-main.c:31: j++;
	inc	_j
;	Lab3-main.c:32: if (j == 8) {
	mov	a,#0x08
	cjne	a,_j,00103$
;	Lab3-main.c:33: j = 0;
	mov	_j,#0x00
;	Lab3-main.c:34: keypad_check = 1;  // 設置旗標，準備檢查 keypad
	mov	_keypad_check,#0x01
00103$:
;	Lab3-main.c:36: }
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
;Allocation info for local variables in function 'ext0_isr'
;------------------------------------------------------------
;	Lab3-main.c:39: void ext0_isr(void) __interrupt(0) __using(2)
;	-----------------------------------------
;	 function ext0_isr
;	-----------------------------------------
_ext0_isr:
	ar7 = 0x17
	ar6 = 0x16
	ar5 = 0x15
	ar4 = 0x14
	ar3 = 0x13
	ar2 = 0x12
	ar1 = 0x11
	ar0 = 0x10
;	Lab3-main.c:42: keypad_check = 1;
	mov	_keypad_check,#0x01
;	Lab3-main.c:43: }
	reti
;	eliminated unneeded mov psw,# (no regs used in bank)
;	eliminated unneeded push/pop not_psw
;	eliminated unneeded push/pop dpl
;	eliminated unneeded push/pop dph
;	eliminated unneeded push/pop b
;	eliminated unneeded push/pop acc
;------------------------------------------------------------
;Allocation info for local variables in function 'check_keypad'
;------------------------------------------------------------
;	Lab3-main.c:45: void check_keypad(void)
;	-----------------------------------------
;	 function check_keypad
;	-----------------------------------------
_check_keypad:
	ar7 = 0x07
	ar6 = 0x06
	ar5 = 0x05
	ar4 = 0x04
	ar3 = 0x03
	ar2 = 0x02
	ar1 = 0x01
	ar0 = 0x00
;	Lab3-main.c:47: value = KeyPad4x4();  // 檢測按鍵
	lcall	_KeyPad4x4
	mov	_value,dpl
;	Lab3-main.c:49: if (value != ov && value != 17) {  // 如果按下按鍵且不是前一個按鍵
	mov	a,_ov
	cjne	a,_value,00133$
	sjmp	00103$
00133$:
	mov	a,#0x11
	cjne	a,_value,00134$
	sjmp	00103$
00134$:
;	Lab3-main.c:50: for (i = 0; i < 7; i++) {
	mov	_i,#0x00
00105$:
;	Lab3-main.c:51: display[i] = display[i + 1];  // 更新 seg7，數值會往前移一位 (左移)
	mov	a,_i
	add	a, #_display
	mov	r1,a
	mov	a,_i
	inc	a
	add	a, #_display
	mov	r0,a
	mov	ar7,@r0
	mov	@r1,ar7
;	Lab3-main.c:50: for (i = 0; i < 7; i++) {
	inc	_i
	mov	a,#0x100 - 0x07
	add	a,_i
	jnc	00105$
;	Lab3-main.c:53: display[7] = value;  // 最後一位會是最後按下的數值
	mov	(_display + 0x0007),_value
00103$:
;	Lab3-main.c:56: ov = value;
	mov	_ov,_value
;	Lab3-main.c:57: keypad_check = 0;  // 重置旗標
	mov	_keypad_check,#0x00
;	Lab3-main.c:58: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'main'
;------------------------------------------------------------
;	Lab3-main.c:60: void main(void)
;	-----------------------------------------
;	 function main
;	-----------------------------------------
_main:
;	Lab3-main.c:63: P3_2 = 1;  // 將 INT0 引腳設置為上拉輸入
;	assignBit
	setb	_P3_2
;	Lab3-main.c:66: TMOD = 0x01;
	mov	_TMOD,#0x01
;	Lab3-main.c:67: TH0 = TH0_R;    // 加載 TH0 的初始值
	mov	_TH0,#0xec
;	Lab3-main.c:68: TL0 = TL0_R;    // 加載 TL0 的初始值
	mov	_TL0,#0x78
;	Lab3-main.c:71: IT0 = 1;        // 設置 INT0 為下降沿觸發
;	assignBit
	setb	_IT0
;	Lab3-main.c:72: EX0 = 1;        // 啟用外部中斷0
;	assignBit
	setb	_EX0
;	Lab3-main.c:75: ET0 = 1;        // 啟用 Timer0 中斷
;	assignBit
	setb	_ET0
;	Lab3-main.c:76: EA = 1;         // 啟用全局中斷
;	assignBit
	setb	_EA
;	Lab3-main.c:79: TR0 = 1;
;	assignBit
	setb	_TR0
;	Lab3-main.c:82: while (1) {
00104$:
;	Lab3-main.c:83: if (keypad_check) {
	mov	a,_keypad_check
	jz	00104$
;	Lab3-main.c:84: check_keypad();  // 檢查 keypad
	lcall	_check_keypad
;	Lab3-main.c:87: }
	sjmp	00104$
	.area CSEG    (CODE)
	.area CONST   (CODE)
	.area XINIT   (CODE)
	.area CABS    (ABS,CODE)
