OBJ= main

all : intel-HEX.hex

intel-HEX.hex : $(OBJ).ihx
	packihx $(OBJ).ihx > intel-HEX.hex
$(OBJ).ihx : $(OBJ).c myIO.lib
	 sdcc $(OBJ).c myIO.lib

myIO.lib :lab.rel
	sdar -rs myIO.lib lab.rel
	sdranlib myIO.lib
lab.rel : lab.asm
	sdas8051 -losg lab.asm
	
clean : 
	del *.rel *.sym *.lib *.lk *.rst *.lst *.mem *.ihx *.map *.hex