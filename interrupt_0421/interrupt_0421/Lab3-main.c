#include <8051.h>
#include "LED_Display.h"
#include "Keypad4x4.h"

// 設定中斷頻率為 200 Hz
#define Fosc 12000000
#define Fclk (Fosc/12)
#define Fint 200
#define Treload (65536-Fclk/Fint)
#define TH0_R (Treload >> 8)
#define TL0_R (Treload & 0xff)

unsigned char i, j = 0;
unsigned char display[8] = { 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10 };  //存七段顯示器顯示的數字，初始化為空
char value = 17;
char ov = 18;
unsigned char keypad_check = 0;  // 改用 unsigned char 替代 bit 類型

// Timer0 中斷服務程序 - 用於顯示掃描
void timer0_isr(void) __interrupt(1) __using(1)
{
    TH0 = TH0_R;    // 重新加載 TH0 的值 (存計數器高 8 位)
    TL0 = TL0_R;    // 重新加載 TL0 的值 (存計數器低 8 位)

    // 顯示一個位數
    P1 = 0x00 + j;    // 顯示數字的位置
    LED_Display(display[j]);

    // 更新索引
    j++;
    if (j == 8) {
        j = 0;
        keypad_check = 1;  // 設置旗標，準備檢查 keypad
    }
}

// 外部中斷0服務程序 - 觸發 keypad 掃描
void ext0_isr(void) __interrupt(0) __using(2)
{
    // 當觸發外部中斷時，設置旗標以在主循環中檢查按鍵
    keypad_check = 1;
}

void check_keypad(void)
{
    value = KeyPad4x4();  // 檢測按鍵

    if (value != ov && value != 17) {  // 如果按下按鍵且不是前一個按鍵
        for (i = 0; i < 7; i++) {
            display[i] = display[i + 1];  // 更新 seg7，數值會往前移一位 (左移)
        }
        display[7] = value;  // 最後一位會是最後按下的數值
    }

    ov = value;
    keypad_check = 0;  // 重置旗標
}

void main(void)
{
    // 初始化 P3.2 (INT0) 為輸入
    P3_2 = 1;  // 將 INT0 引腳設置為上拉輸入

    // 設置 Timer0, Mode 1 (16 位計時器)
    TMOD = 0x01;
    TH0 = TH0_R;    // 加載 TH0 的初始值
    TL0 = TL0_R;    // 加載 TL0 的初始值

    // 設置外部中斷0
    IT0 = 1;        // 設置 INT0 為下降沿觸發
    EX0 = 1;        // 啟用外部中斷0

    // 啟用中斷
    ET0 = 1;        // 啟用 Timer0 中斷
    EA = 1;         // 啟用全局中斷

    // 啟動 Timer0
    TR0 = 1;

    // 主循環
    while (1) {
        if (keypad_check) {
            check_keypad();  // 檢查 keypad
        }
    }
}