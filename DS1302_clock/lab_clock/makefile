main.hex : main.ihx
	packihx main.ihx > main.hex

main.ihx : main.c
	sdcc main.c

clean:
	del *.hex *.ihx *.map *.asm *.lk *lst *.mem *.rel *.rst *sym