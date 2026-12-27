#include "Keypad4x4.h"
#include <8051.h>

char KeyPad4x4(){
    char r, c;
    for (r = 0; r < 4; r++) {             	// Scan each row of the keypad
        P0 = ~(0x01 << r);                	// Activate one row at a time
        if ((P0 & 0xf0) != 0xf0) {        	// Check if any key in the activated row is pressed
            for (c = 0; c < 4; c++) {     	// Scan each column of the activated row
                if (!(P0 & (0x10 << c))) { 	// Check if a key in the column is pressed
                    return c * 4 + r;     	// Calculate and return the key's value
                }
            }
        }
    }
    return 17;                            	// Return 17 if no key is pressed
}