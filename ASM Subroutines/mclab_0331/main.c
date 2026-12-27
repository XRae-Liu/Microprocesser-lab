#include <8051.h>

extern int LED_seg7(unsigned char, unsigned char);

// 延遲函式，讓程式停頓一段時間
void delay() {
    unsigned char i, j;
    for (i = 0; i < 5; i++) {
        for (j = 0; j < 25; j++) {
        }
    }
}

void main() {
    // LED 顯示的每個位置對應的編號，從 0 到 7
    unsigned char ledPositions[8] = { 0, 1, 2, 3, 4, 5, 6, 7 };

    // LED 顯示數字的對應編碼表，每個對應數字顯示的狀態 (7段顯示器對應編碼)
    unsigned char displayTable[16] = { 0x3F, 0x06, 0x5B, 0x4F, 0x66, 0x6D, 0x7D, 0x07,
                                       0x7F, 0x6F, 0x77, 0x7C, 0x39, 0x5E, 0x79, 0x71 };

    while (1) { // 主程序持續執行
        // 依序顯示 LED 顯示器上的每一個位置
        for (unsigned char i = 0; i < 8; i++) {
            // 取得當前 LED 位置
            unsigned char ledPosition = ledPositions[i];
            // 取得對應位置要顯示的數字
            unsigned char ledData = displayTable[ledPosition];
            // 呼叫 LED 顯示函式，顯示對應數字
            LED_seg7(ledPosition, ledData);
            // 延遲，控制顯示的速度
            delay();
        }
    }
}
