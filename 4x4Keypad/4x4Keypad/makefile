all: Lab3-main.hex

Lab3-main.hex: Lab3-main.ihx
	packihx Lab3-main.ihx > Lab3-main.hex

Lab3-main.ihx: Lab3-main.c mylib.lib
	sdcc Lab3-main.c mylib.lib
 
mylib.lib: Keypad4x4.rel LED_Display.rel
	sdar -rs mylib.lib Keypad4x4.rel LED_Display.rel
	sdranlib mylib.lib

LED_Display.rel: LED_Display.c
	sdcc -c LED_Display.c

Keypad4x4.rel: Keypad4x4.c
	sdcc -c Keypad4x4.c

# 清理目標，刪除生成的檔案
clean:
	del *.hex *.ihx *.map *.asm *.lk *.lst *.mem *.rel *.rst *.sym