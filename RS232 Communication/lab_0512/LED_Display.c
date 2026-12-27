#include "LED_Display.h"

void LED_Display(char num){
    const char seg[] = {0x3f, 0x06, 0x5b, 0x4f, 0x66,             // 0~4
                        0x6d, 0x7d, 0x07, 0x7f, 0x6f,             // 5~9
                        0x00};                                    // nan
    const char c[] = {0x77, 0x7c};                                // A, b
    
    if(num == 'A') P2 = c[0];
    else if(num == 'b') P2 = c[1];
    else P2 = seg[num];                                           //顯示數字
}