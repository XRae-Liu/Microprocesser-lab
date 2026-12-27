#include <8051.h>
#include "LED_Display.h"
#include "Keypad4x4.h"

unsigned char i;
unsigned char display[8] = { 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10 };  // 初始化七段顯示器

void delay(unsigned char cnt) {
    for (i = 0; i < cnt; i++);
}

void Show() { // 顯示在七段顯示器  
    for (i = 0; i < 8; i++) {
        LED_Display(i, display[i]);
    }
}

void main() {
    char key = 17, old_key = 17;  // `old_key` 記錄上一個按鍵

    while (1) {
        Show();                      // 持續更新顯示  
        key = KeyPad4x4();           // 讀取按鍵  

        if (key != 17 && key != old_key ) {  // 確保有新按鍵
            delay(200);              // 防止抖動
            if (key == KeyPad4x4()) { // 確認按鍵穩定
                for (i = 0; i < 7; i++) {
                    display[i] = display[i + 1]; // 數值左移
                }
                display[7] = key;   // 記錄最新按鍵
                Show();
                old_key = key;      // 更新 `old_key`
            }
        }
    }
}
