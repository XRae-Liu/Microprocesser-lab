#include <8052.h>
#include "LED_Display.h"

#define Fosc 12000000
#define Fclk (Fosc/12)
#define Fint 160
#define Treload (65536-Fclk/Fint)
#define TH2_R (Treload >> 8)
#define TL2_R (Treload & 0xff)

unsigned char j = 0;
unsigned char display[8] = { 0, 1, 2, 3, 4, 5, 6, 7 };    // 固定顯示這些數字

void timer2_isr(void) __interrupt(5) __using(1)
{
    TH2 = TH2_R;    // 重新加載 TH2 的值 (存計數器高 8 位)
    TL2 = TL2_R;    // 重新加載 TL2 的值 (存計數器低 8 位)

    TF2 = 0;        // 清除 Timer2 溢位標誌

    P1 = 0x00 + j;    // 顯示數字的位置
    LED_Display(display[j]);
    j++;
    if (j == 8) j = 0;
}

void main() {
    // Timer2 設置 (16位自動重載定時器)
    T2CON = 0x04;   // 設置 Timer2 為自動重載模式，TR2=1啟動定時器
    TH2 = TH2_R;    // 加載 TH2 的初始值
    TL2 = TL2_R;    // 加載 TL2 的初始值
    RCAP2H = TH2_R; // 設置重載值高位元組
    RCAP2L = TL2_R; // 設置重載值低位元組

    ET2 = 1;        // 啟用 Timer2 中斷
    EA = 1;         // 啟用全局中斷
    TR2 = 1;        // 啟動 Timer2

    while (1) {
        // 主循環為空，因為所有顯示都在中斷中處理
        // 無需鍵盤輸入或更新顯示值
    }
}