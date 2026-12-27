;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.0 #15242 (MINGW64)
;--------------------------------------------------------
	.module main
	
	.optsdcc -mmcs51 --model-small
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _validate_bcd_PARM_2
	.globl _digitSelect
	.globl _seg_dash
	.globl _seg
	.globl _main
	.globl _keypad_button0_pressed
	.globl _display_time
	.globl _write_time_to_ds1302
	.globl _validate_bcd
	.globl _ds1302_read_byte
	.globl _ds1302_write_byte
	.globl _eeprom_read
	.globl _eeprom_write
	.globl _i2c_read
	.globl _i2c_write
	.globl _i2c_stop
	.globl _i2c_start
	.globl _delay_ms
	.globl _delay_us
	.globl _IO
	.globl _SCLK
	.globl _RST
	.globl _SCL
	.globl _SDA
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
	.globl _display_time_PARM_3
	.globl _display_time_PARM_2
	.globl _write_time_to_ds1302_PARM_3
	.globl _write_time_to_ds1302_PARM_2
	.globl _ds1302_write_byte_PARM_2
	.globl _eeprom_write_PARM_2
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
_SDA	=	0x00b6
_SCL	=	0x00b7
_RST	=	0x0095
_SCLK	=	0x0093
_IO	=	0x0094
;--------------------------------------------------------
; overlayable register banks
;--------------------------------------------------------
	.area REG_BANK_0	(REL,OVR,DATA)
	.ds 8
;--------------------------------------------------------
; internal ram data
;--------------------------------------------------------
	.area DSEG    (DATA)
_eeprom_write_PARM_2:
	.ds 1
_ds1302_write_byte_PARM_2:
	.ds 1
_write_time_to_ds1302_PARM_2:
	.ds 1
_write_time_to_ds1302_PARM_3:
	.ds 1
_display_time_PARM_2:
	.ds 1
_display_time_PARM_3:
	.ds 1
_display_time_digits_10000_38:
	.ds 8
;--------------------------------------------------------
; overlayable items in internal ram
;--------------------------------------------------------
	.area	OSEG    (OVR,DATA)
	.area	OSEG    (OVR,DATA)
	.area	OSEG    (OVR,DATA)
_validate_bcd_PARM_2:
	.ds 1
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
_i2c_write_sloc0_1_0:
	.ds 1
_i2c_read_sloc0_1_0:
	.ds 1
_keypad_button0_pressed_sloc0_1_0:
	.ds 1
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
; restartable atomic support routines
	.ds	5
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
;Allocation info for local variables in function 'delay_us'
;------------------------------------------------------------
;i             Allocated to registers 
;------------------------------------------------------------
;	main.c:37: void delay_us(unsigned int i) { while (i--); } // 微秒級延遲
;	-----------------------------------------
;	 function delay_us
;	-----------------------------------------
_delay_us:
	ar7 = 0x07
	ar6 = 0x06
	ar5 = 0x05
	ar4 = 0x04
	ar3 = 0x03
	ar2 = 0x02
	ar1 = 0x01
	ar0 = 0x00
	mov	r6, dpl
	mov	r7, dph
00101$:
	mov	ar4,r6
	mov	ar5,r7
	dec	r6
	cjne	r6,#0xff,00113$
	dec	r7
00113$:
	mov	a,r4
	orl	a,r5
	jnz	00101$
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'delay_ms'
;------------------------------------------------------------
;ms            Allocated to registers r6 r7 
;i             Allocated to registers r4 r5 
;j             Allocated to registers r2 r3 
;------------------------------------------------------------
;	main.c:38: void delay_ms(unsigned int ms) {
;	-----------------------------------------
;	 function delay_ms
;	-----------------------------------------
_delay_ms:
	mov	r6, dpl
	mov	r7, dph
;	main.c:40: for (i = 0; i < ms; i++)
	mov	r4,#0x00
	mov	r5,#0x00
00107$:
	clr	c
	mov	a,r4
	subb	a,r6
	mov	a,r5
	subb	a,r7
	jnc	00109$
;	main.c:41: for (j = 0; j < 123; j++); // 粗略的毫秒級延遲
	mov	r2,#0x7b
	mov	r3,#0x00
00105$:
	dec	r2
	cjne	r2,#0xff,00138$
	dec	r3
00138$:
	mov	a,r2
	orl	a,r3
	jnz	00105$
;	main.c:40: for (i = 0; i < ms; i++)
	inc	r4
	cjne	r4,#0x00,00107$
	inc	r5
	sjmp	00107$
00109$:
;	main.c:42: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'i2c_start'
;------------------------------------------------------------
;	main.c:47: void i2c_start() {
;	-----------------------------------------
;	 function i2c_start
;	-----------------------------------------
_i2c_start:
;	main.c:48: SDA = 1; SCL = 1; delay_us(10);
;	assignBit
	setb	_SDA
;	assignBit
	setb	_SCL
	mov	dptr,#0x000a
	lcall	_delay_us
;	main.c:49: SDA = 0; delay_us(10); SCL = 0;
;	assignBit
	clr	_SDA
	mov	dptr,#0x000a
	lcall	_delay_us
;	assignBit
	clr	_SCL
;	main.c:50: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'i2c_stop'
;------------------------------------------------------------
;	main.c:51: void i2c_stop() {
;	-----------------------------------------
;	 function i2c_stop
;	-----------------------------------------
_i2c_stop:
;	main.c:52: SCL = 0; SDA = 0; delay_us(10);
;	assignBit
	clr	_SCL
;	assignBit
	clr	_SDA
	mov	dptr,#0x000a
	lcall	_delay_us
;	main.c:53: SCL = 1; SDA = 1; delay_us(10);
;	assignBit
	setb	_SCL
;	assignBit
	setb	_SDA
	mov	dptr,#0x000a
;	main.c:54: }
	ljmp	_delay_us
;------------------------------------------------------------
;Allocation info for local variables in function 'i2c_write'
;------------------------------------------------------------
;dat           Allocated to registers r7 
;i             Allocated to registers r6 
;------------------------------------------------------------
;	main.c:55: unsigned char i2c_write(unsigned char dat) {
;	-----------------------------------------
;	 function i2c_write
;	-----------------------------------------
_i2c_write:
	mov	r7, dpl
;	main.c:57: for (i = 0; i < 8; i++) {
	mov	r6,#0x00
00102$:
;	main.c:58: SDA = dat & 0x80; // 傳送最高位
	mov	a,r7
	rl	a
	anl	a,#0x01
;	assignBit
	add	a,#0xff
	mov	_SDA,c
;	main.c:59: SCL = 1; delay_us(5); SCL = 0;
;	assignBit
	setb	_SCL
	mov	dptr,#0x0005
	push	ar7
	push	ar6
	lcall	_delay_us
	pop	ar6
	pop	ar7
;	assignBit
	clr	_SCL
;	main.c:60: dat <<= 1; // 移至下一位
	mov	a,r7
	add	a,r7
	mov	r7,a
;	main.c:57: for (i = 0; i < 8; i++) {
	inc	r6
	cjne	r6,#0x08,00119$
00119$:
	jc	00102$
;	main.c:62: SDA = 1; SCL = 1; delay_us(5); // 等待 ACK
;	assignBit
	setb	_SDA
;	assignBit
	setb	_SCL
	mov	dptr,#0x0005
	lcall	_delay_us
;	main.c:63: return !SDA; // 傳回是否接收到 ACK（0 表示成功）
	mov	c,_SDA
	cpl	c
	mov  _i2c_write_sloc0_1_0,c
	clr	a
	rlc	a
	mov	dpl,a
;	main.c:64: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'i2c_read'
;------------------------------------------------------------
;ack           Allocated to registers r7 
;i             Allocated to registers r5 
;dat           Allocated to registers r6 
;------------------------------------------------------------
;	main.c:65: unsigned char i2c_read(unsigned char ack) {
;	-----------------------------------------
;	 function i2c_read
;	-----------------------------------------
_i2c_read:
	mov	r7, dpl
;	main.c:66: unsigned char i, dat = 0;
	mov	r6,#0x00
;	main.c:67: SDA = 1; // 設為輸入
;	assignBit
	setb	_SDA
;	main.c:68: for (i = 0; i < 8; i++) {
	mov	r5,#0x00
00104$:
;	main.c:69: dat <<= 1;
	mov	a,r6
	add	a,r6
	mov	r6,a
;	main.c:70: SCL = 1; delay_us(5);
;	assignBit
	setb	_SCL
	mov	dptr,#0x0005
	push	ar7
	push	ar6
	push	ar5
	lcall	_delay_us
	pop	ar5
	pop	ar6
	pop	ar7
;	main.c:71: if (SDA) dat |= 1;
	jnb	_SDA,00102$
	orl	ar6,#0x01
00102$:
;	main.c:72: SCL = 0; delay_us(5);
;	assignBit
	clr	_SCL
	mov	dptr,#0x0005
	push	ar7
	push	ar6
	push	ar5
	lcall	_delay_us
	pop	ar5
	pop	ar6
	pop	ar7
;	main.c:68: for (i = 0; i < 8; i++) {
	inc	r5
	cjne	r5,#0x08,00128$
00128$:
	jc	00104$
;	main.c:74: SDA = !ack; // 傳送 ACK 或 NACK
	mov	a,r7
	cjne	a,#0x01,00130$
00130$:
	mov  _i2c_read_sloc0_1_0,c
	clr	a
	rlc	a
	add	a,#0xff
	mov	_SDA,c
;	main.c:75: SCL = 1; delay_us(5); SCL = 0;
;	assignBit
	setb	_SCL
	mov	dptr,#0x0005
	push	ar6
	lcall	_delay_us
	pop	ar6
;	assignBit
	clr	_SCL
;	main.c:76: SDA = 1; // 釋放 SDA
;	assignBit
	setb	_SDA
;	main.c:77: return dat;
	mov	dpl, r6
;	main.c:78: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'eeprom_write'
;------------------------------------------------------------
;dat           Allocated with name '_eeprom_write_PARM_2'
;addr          Allocated to registers r7 
;------------------------------------------------------------
;	main.c:83: void eeprom_write(unsigned char addr, unsigned char dat) {
;	-----------------------------------------
;	 function eeprom_write
;	-----------------------------------------
_eeprom_write:
	mov	r7, dpl
;	main.c:84: i2c_start();
	push	ar7
	lcall	_i2c_start
;	main.c:85: i2c_write(EEPROM_ADDR_WRITE); // 發送寫地址
	mov	dpl, #0xa0
	lcall	_i2c_write
	pop	ar7
;	main.c:86: i2c_write(addr);              // 發送內部地址
	mov	dpl, r7
	lcall	_i2c_write
;	main.c:87: i2c_write(dat);               // 發送資料
	mov	dpl, _eeprom_write_PARM_2
	lcall	_i2c_write
;	main.c:88: i2c_stop();
	lcall	_i2c_stop
;	main.c:89: delay_ms(10); // EEPROM 寫入需要時間
	mov	dptr,#0x000a
;	main.c:90: }
	ljmp	_delay_ms
;------------------------------------------------------------
;Allocation info for local variables in function 'eeprom_read'
;------------------------------------------------------------
;addr          Allocated to registers r7 
;dat           Allocated to registers r7 
;------------------------------------------------------------
;	main.c:91: unsigned char eeprom_read(unsigned char addr) {
;	-----------------------------------------
;	 function eeprom_read
;	-----------------------------------------
_eeprom_read:
	mov	r7, dpl
;	main.c:93: i2c_start();
	push	ar7
	lcall	_i2c_start
;	main.c:94: i2c_write(EEPROM_ADDR_WRITE); // 發送寫地址（設定地址）
	mov	dpl, #0xa0
	lcall	_i2c_write
	pop	ar7
;	main.c:95: i2c_write(addr);              // 發送欲讀取的內部地址
	mov	dpl, r7
	lcall	_i2c_write
;	main.c:96: i2c_start();
	lcall	_i2c_start
;	main.c:97: i2c_write(EEPROM_ADDR_READ);  // 發送讀地址
	mov	dpl, #0xa1
	lcall	_i2c_write
;	main.c:98: dat = i2c_read(0);            // 讀取資料
	mov	dpl, #0x00
	lcall	_i2c_read
	mov	r7, dpl
;	main.c:99: i2c_stop();
	push	ar7
	lcall	_i2c_stop
	pop	ar7
;	main.c:100: return dat;
	mov	dpl, r7
;	main.c:101: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'ds1302_write_byte'
;------------------------------------------------------------
;dat           Allocated with name '_ds1302_write_byte_PARM_2'
;cmd           Allocated to registers r7 
;i             Allocated to registers r6 
;------------------------------------------------------------
;	main.c:106: void ds1302_write_byte(unsigned char cmd, unsigned char dat) {
;	-----------------------------------------
;	 function ds1302_write_byte
;	-----------------------------------------
_ds1302_write_byte:
	mov	r7, dpl
;	main.c:108: RST = 1; // 啟用通訊
;	assignBit
	setb	_RST
;	main.c:109: for (i = 0; i < 8; i++) { // 傳送命令
	mov	r6,#0x00
00103$:
;	main.c:110: IO = cmd & 0x01;
	mov	a,r7
	anl	a,#0x01
;	assignBit
	add	a,#0xff
	mov	_IO,c
;	main.c:111: SCLK = 1; delay_us(5); SCLK = 0;
;	assignBit
	setb	_SCLK
	mov	dptr,#0x0005
	push	ar7
	push	ar6
	lcall	_delay_us
	pop	ar6
	pop	ar7
;	assignBit
	clr	_SCLK
;	main.c:112: cmd >>= 1;
	mov	a,r7
	clr	c
	rrc	a
	mov	r7,a
;	main.c:109: for (i = 0; i < 8; i++) { // 傳送命令
	inc	r6
	cjne	r6,#0x08,00135$
00135$:
	jc	00103$
;	main.c:114: for (i = 0; i < 8; i++) { // 傳送資料
	mov	r7,#0x00
00105$:
;	main.c:115: IO = dat & 0x01;
	mov	a,_ds1302_write_byte_PARM_2
	anl	a,#0x01
;	assignBit
	add	a,#0xff
	mov	_IO,c
;	main.c:116: SCLK = 1; delay_us(5); SCLK = 0;
;	assignBit
	setb	_SCLK
	mov	dptr,#0x0005
	push	ar7
	lcall	_delay_us
	pop	ar7
;	assignBit
	clr	_SCLK
;	main.c:117: dat >>= 1;
	mov	a,_ds1302_write_byte_PARM_2
	clr	c
	rrc	a
	mov	_ds1302_write_byte_PARM_2,a
;	main.c:114: for (i = 0; i < 8; i++) { // 傳送資料
	inc	r7
	cjne	r7,#0x08,00137$
00137$:
	jc	00105$
;	main.c:119: RST = 0; // 結束通訊
;	assignBit
	clr	_RST
;	main.c:120: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'ds1302_read_byte'
;------------------------------------------------------------
;cmd           Allocated to registers r7 
;i             Allocated to registers r5 
;dat           Allocated to registers r6 
;------------------------------------------------------------
;	main.c:121: unsigned char ds1302_read_byte(unsigned char cmd) {
;	-----------------------------------------
;	 function ds1302_read_byte
;	-----------------------------------------
_ds1302_read_byte:
	mov	r7, dpl
;	main.c:122: unsigned char i, dat = 0;
	mov	r6,#0x00
;	main.c:123: cmd |= 0x01; // 讀取命令需設 LSB = 1
	orl	ar7,#0x01
;	main.c:124: RST = 1;
;	assignBit
	setb	_RST
;	main.c:125: for (i = 0; i < 8; i++) { // 傳送命令
	mov	r5,#0x00
00105$:
;	main.c:126: IO = cmd & 0x01;
	mov	a,r7
	anl	a,#0x01
;	assignBit
	add	a,#0xff
	mov	_IO,c
;	main.c:127: SCLK = 1; delay_us(5); SCLK = 0;
;	assignBit
	setb	_SCLK
	mov	dptr,#0x0005
	push	ar7
	push	ar6
	push	ar5
	lcall	_delay_us
	pop	ar5
	pop	ar6
	pop	ar7
;	assignBit
	clr	_SCLK
;	main.c:128: cmd >>= 1;
	mov	a,r7
	clr	c
	rrc	a
	mov	r7,a
;	main.c:125: for (i = 0; i < 8; i++) { // 傳送命令
	inc	r5
	cjne	r5,#0x08,00148$
00148$:
	jc	00105$
;	main.c:130: for (i = 0; i < 8; i++) { // 讀取資料
	mov	r7,#0x00
00107$:
;	main.c:131: dat >>= 1;
;	main.c:132: if (IO) dat |= 0x80;
	mov	a,r6
	mov	c,_IO
	rrc	a
	mov	r6,a
;	main.c:133: SCLK = 1; delay_us(5); SCLK = 0;
;	assignBit
	setb	_SCLK
	mov	dptr,#0x0005
	push	ar7
	push	ar6
	lcall	_delay_us
	pop	ar6
	pop	ar7
;	assignBit
	clr	_SCLK
;	main.c:130: for (i = 0; i < 8; i++) { // 讀取資料
	inc	r7
	cjne	r7,#0x08,00151$
00151$:
	jc	00107$
;	main.c:135: RST = 0;
;	assignBit
	clr	_RST
;	main.c:136: return dat;
	mov	dpl, r6
;	main.c:137: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'validate_bcd'
;------------------------------------------------------------
;max10         Allocated with name '_validate_bcd_PARM_2'
;bcd           Allocated to registers r7 
;------------------------------------------------------------
;	main.c:142: unsigned char validate_bcd(unsigned char bcd, unsigned char max10) {
;	-----------------------------------------
;	 function validate_bcd
;	-----------------------------------------
_validate_bcd:
	mov	r7, dpl
;	main.c:143: if ((bcd & 0x0F) > 9 || (bcd >> 4) > max10) return 0x00;
	mov	ar6,r7
	anl	ar6,#0x0f
	mov	a,r6
	add	a,#0xff - 0x09
	jc	00101$
	mov	a,r7
	swap	a
	anl	a,#0x0f
	mov	r6,a
	clr	c
	mov	a,_validate_bcd_PARM_2
	subb	a,r6
	jnc	00102$
00101$:
	mov	dpl, #0x00
	ret
00102$:
;	main.c:144: return bcd;
	mov	dpl, r7
;	main.c:145: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'write_time_to_ds1302'
;------------------------------------------------------------
;m             Allocated with name '_write_time_to_ds1302_PARM_2'
;s             Allocated with name '_write_time_to_ds1302_PARM_3'
;h             Allocated to registers r7 
;------------------------------------------------------------
;	main.c:150: void write_time_to_ds1302(unsigned char h, unsigned char m, unsigned char s) {
;	-----------------------------------------
;	 function write_time_to_ds1302
;	-----------------------------------------
_write_time_to_ds1302:
	mov	r7, dpl
;	main.c:151: ds1302_write_byte(DS1302_CTRL, 0x00);        // 開啟寫入
	mov	_ds1302_write_byte_PARM_2,#0x00
	mov	dpl, #0x8e
	push	ar7
	lcall	_ds1302_write_byte
;	main.c:152: ds1302_write_byte(DS1302_SEC, s & 0x7F);     // 清除 CH bit，確保時鐘啟動
	mov	a,_write_time_to_ds1302_PARM_3
	anl	a,#0x7f
	mov	_ds1302_write_byte_PARM_2,a
	mov	dpl, #0x80
	lcall	_ds1302_write_byte
;	main.c:153: ds1302_write_byte(DS1302_MIN, m);
	mov	_ds1302_write_byte_PARM_2,_write_time_to_ds1302_PARM_2
	mov	dpl, #0x82
	lcall	_ds1302_write_byte
	pop	ar7
;	main.c:154: ds1302_write_byte(DS1302_HOUR, h);
	mov	_ds1302_write_byte_PARM_2,r7
	mov	dpl, #0x84
	lcall	_ds1302_write_byte
;	main.c:155: ds1302_write_byte(DS1302_CTRL, 0x80);        // 關閉寫入
	mov	_ds1302_write_byte_PARM_2,#0x80
	mov	dpl, #0x8e
;	main.c:156: }
	ljmp	_ds1302_write_byte
;------------------------------------------------------------
;Allocation info for local variables in function 'display_time'
;------------------------------------------------------------
;m             Allocated with name '_display_time_PARM_2'
;s             Allocated with name '_display_time_PARM_3'
;h             Allocated to registers r7 
;i             Allocated to registers r6 
;digits        Allocated with name '_display_time_digits_10000_38'
;k             Allocated to registers r7 
;------------------------------------------------------------
;	main.c:162: void display_time(unsigned char h, unsigned char m, unsigned char s) {
;	-----------------------------------------
;	 function display_time
;	-----------------------------------------
_display_time:
;	main.c:165: digits[0] = h >> 4;
	mov	a,dpl
	mov	r7,a
	swap	a
	anl	a,#0x0f
	mov	_display_time_digits_10000_38, a
;	main.c:166: digits[1] = h & 0x0F;
	mov	a,#0x0f
	anl	a,r7
	mov	(_display_time_digits_10000_38 + 0x0001),a
;	main.c:167: digits[2] = 0xFF; // 分隔符號（-）
	mov	(_display_time_digits_10000_38 + 0x0002),#0xff
;	main.c:168: digits[3] = m >> 4;
	mov	a,_display_time_PARM_2
	swap	a
	anl	a,#0x0f
	mov	(_display_time_digits_10000_38 + 0x0003), a
;	main.c:169: digits[4] = m & 0x0F;
	mov	a,_display_time_PARM_2
	anl	a,#0x0f
	mov	(_display_time_digits_10000_38 + 0x0004),a
;	main.c:170: digits[5] = 0xFF; // 分隔符號（-）
	mov	(_display_time_digits_10000_38 + 0x0005),#0xff
;	main.c:171: digits[6] = s >> 4;
	mov	a,_display_time_PARM_3
	swap	a
	anl	a,#0x0f
	mov	(_display_time_digits_10000_38 + 0x0006), a
;	main.c:172: digits[7] = s & 0x0F;
	mov	a,_display_time_PARM_3
	anl	a,#0x0f
	mov	(_display_time_digits_10000_38 + 0x0007),a
;	main.c:175: for (unsigned char k = 0; k < 10; k++) {
	mov	r7,#0x00
00106$:
	cjne	r7,#0x0a,00144$
00144$:
	jnc	00108$
;	main.c:176: for (i = 0; i < 8; i++) {
	mov	r6,#0x00
00103$:
;	main.c:177: P1 = digitSelect[i]; // 選擇哪一位數碼管
	mov	a,r6
	mov	dptr,#_digitSelect
	movc	a,@a+dptr
	mov	_P1,a
;	main.c:178: P2 = (digits[i] == 0xFF) ? seg_dash : seg[digits[i]]; // 顯示數字或 dash
	mov	a,r6
	add	a, #_display_time_digits_10000_38
	mov	r1,a
	mov	ar5,@r1
	cjne	r5,#0xff,00110$
	mov	r4,#0x40
	sjmp	00111$
00110$:
	mov	a,r5
	mov	dptr,#_seg
	movc	a,@a+dptr
	mov	r4,a
00111$:
	mov	_P2,r4
;	main.c:179: delay_ms(2);
	mov	dptr,#0x0002
	push	ar7
	push	ar6
	lcall	_delay_ms
	pop	ar6
	pop	ar7
;	main.c:180: P2 = 0x00; // 熄滅段碼
	mov	_P2,#0x00
;	main.c:176: for (i = 0; i < 8; i++) {
	inc	r6
	cjne	r6,#0x08,00148$
00148$:
	jc	00103$
;	main.c:175: for (unsigned char k = 0; k < 10; k++) {
	inc	r7
	sjmp	00106$
00108$:
;	main.c:183: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'keypad_button0_pressed'
;------------------------------------------------------------
;	main.c:188: unsigned char keypad_button0_pressed() {
;	-----------------------------------------
;	 function keypad_button0_pressed
;	-----------------------------------------
_keypad_button0_pressed:
;	main.c:189: return !(P0 & 0x01); // 若 P0.0 為 0 表示按下
	mov	a,_P0
	anl	a,#0x01
	cjne	a,#0x01,00103$
00103$:
	mov  _keypad_button0_pressed_sloc0_1_0,c
	clr	a
	rlc	a
	mov	dpl,a
;	main.c:190: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'main'
;------------------------------------------------------------
;h             Allocated to registers r5 
;m             Allocated to registers r6 
;s             Allocated to registers r7 
;------------------------------------------------------------
;	main.c:195: void main() {
;	-----------------------------------------
;	 function main
;	-----------------------------------------
_main:
;	main.c:198: P2 = 0x00; // 清空顯示
	mov	_P2,#0x00
;	main.c:201: h = validate_bcd(eeprom_read(0x00), 2);
	mov	dpl, #0x00
	lcall	_eeprom_read
	mov	_validate_bcd_PARM_2,#0x02
	lcall	_validate_bcd
	mov	r7, dpl
;	main.c:202: m = validate_bcd(eeprom_read(0x01), 5);
	mov	dpl, #0x01
	push	ar7
	lcall	_eeprom_read
	mov	_validate_bcd_PARM_2,#0x05
	lcall	_validate_bcd
	mov	r6, dpl
;	main.c:203: s = validate_bcd(eeprom_read(0x02), 5);
	mov	dpl, #0x02
	push	ar6
	lcall	_eeprom_read
	mov	_validate_bcd_PARM_2,#0x05
	lcall	_validate_bcd
	mov	_write_time_to_ds1302_PARM_3,dpl
	pop	ar6
	pop	ar7
;	main.c:206: write_time_to_ds1302(h, m, s);
	mov	_write_time_to_ds1302_PARM_2,r6
	mov	dpl, r7
	lcall	_write_time_to_ds1302
;	main.c:208: while (1) {
00107$:
;	main.c:210: s = ds1302_read_byte(DS1302_SEC);
	mov	dpl, #0x80
	lcall	_ds1302_read_byte
	mov	r7, dpl
;	main.c:211: m = ds1302_read_byte(DS1302_MIN);
	mov	dpl, #0x82
	push	ar7
	lcall	_ds1302_read_byte
	mov	r6, dpl
;	main.c:212: h = ds1302_read_byte(DS1302_HOUR);
	mov	dpl, #0x84
	push	ar6
	lcall	_ds1302_read_byte
	mov	r5, dpl
	pop	ar6
	pop	ar7
;	main.c:213: display_time(h, m, s);
	mov	_display_time_PARM_2,r6
	mov	_display_time_PARM_3,r7
	mov	dpl, r5
	push	ar7
	push	ar6
	push	ar5
	lcall	_display_time
;	main.c:216: if (keypad_button0_pressed()) {
	lcall	_keypad_button0_pressed
	mov	a, dpl
	pop	ar5
	pop	ar6
	pop	ar7
	jz	00107$
;	main.c:218: eeprom_write(0x00, h);
	mov	_eeprom_write_PARM_2,r5
	mov	dpl, #0x00
	push	ar7
	push	ar6
	lcall	_eeprom_write
	pop	ar6
;	main.c:219: eeprom_write(0x01, m);
	mov	_eeprom_write_PARM_2,r6
	mov	dpl, #0x01
	lcall	_eeprom_write
	pop	ar7
;	main.c:220: eeprom_write(0x02, s);
	mov	_eeprom_write_PARM_2,r7
	mov	dpl, #0x02
	lcall	_eeprom_write
;	main.c:221: while (keypad_button0_pressed()); // 等待按鍵放開
00101$:
	lcall	_keypad_button0_pressed
	mov	a, dpl
	jnz	00101$
;	main.c:224: }
	sjmp	00107$
	.area CSEG    (CODE)
	.area CONST   (CODE)
	.area CONST   (CODE)
_seg:
	.db #0x3f	; 63
	.db #0x06	; 6
	.db #0x5b	; 91
	.db #0x4f	; 79	'O'
	.db #0x66	; 102	'f'
	.db #0x6d	; 109	'm'
	.db #0x7d	; 125
	.db #0x07	; 7
	.db #0x7f	; 127
	.db #0x6f	; 111	'o'
	.area CSEG    (CODE)
	.area CONST   (CODE)
_seg_dash:
	.db #0x40	; 64
	.area CSEG    (CODE)
	.area CONST   (CODE)
_digitSelect:
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x03	; 3
	.db #0x04	; 4
	.db #0x05	; 5
	.db #0x06	; 6
	.db #0x07	; 7
	.area CSEG    (CODE)
	.area XINIT   (CODE)
	.area CABS    (ABS,CODE)
