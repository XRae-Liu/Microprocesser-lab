#include "LED_Display.h"
#include <8051.h>

void LED_Display(unsigned char move, unsigned char num){
    const char seg[17] = {0x3f, 0x06, 0x5b, 0x4f, 0x66,             // 0~4
                            0x6d, 0x7d, 0x07, 0x7f, 0x6f,           // 5~9
                            0x77, 0x7c, 0x58, 0x5e, 0x79, 0x71,     // A~F
                            0x00};

    P2 = seg[num];                                                  //顯示數字
    P1 = 0x00 + move;                                               //顯示數字的位置
}