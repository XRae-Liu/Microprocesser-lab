song.hex : song.ihx
	packihx song.ihx > song.hex

song.ihx : song.c
	sdcc song.c

clean:
	del *.hex *.ihx *.map *.asm *.lk *lst *.mem *.rel *.rst *sym