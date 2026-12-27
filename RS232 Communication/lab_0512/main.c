#include <stdlib.h>
#include "Keypad4x4.h"
#include "LED_Display.h"

char ibuf[5], obuf[5];
char tx_digits[4]; // 自己產生的數字（右側顯示）
char rx_digits[4]; // 接收到的數字（左側顯示）
char i_idx = 0;
char j = 0;

char calculate_checksum(char* data) {
    char cksum = 0;
    for (char i = 0; i < 4; i++) {
        cksum ^= data[i];
    }
    return cksum;
}

void Send(void) {
    for (char i = 0; i < 5; i++) {
        SBUF = obuf[i];
        while (!TI);
        TI = 0;
    }
}

void generate_and_send_random(void) {
    for (char i = 0; i < 4; i++) {
        char digit = rand() % 10;
        tx_digits[i] = digit;
        obuf[i] = '0' + digit;
    }
    obuf[4] = calculate_checksum(obuf);
    Send();
}

void main(void) {
    char key = 16, new_key;

    // UART 初始化 (8-bit, 1 stop bit, no parity)
    SCON = 0x50;
    SM2 = 0;
    EA = 1;
    ES = 1;

    // Timer2 設定為 9600 baud rate
    //兩組的設定要一樣
    RCAP2H = 0xFB;
    RCAP2L = 0x1E;
    TH2 = RCAP2H;
    TL2 = RCAP2L;
    T2CON = 0x34; 
    TR2 = 1;

    // Timer0 for LED refresh
    TMOD = 0x01;
    TH0 = 0xF8;
    TL0 = 0x30;
    ET0 = 1;
    TR0 = 1;

    generate_and_send_random(); // 一開始產生亂數並傳送

    while (1) {
        new_key = KeyPad4x4();
        if (new_key != 16 && new_key != key) {
            generate_and_send_random(); // 任一鍵按下就更新亂數
            key = new_key;
        }

        if (i_idx == 5) {
            if (calculate_checksum(ibuf) == ibuf[4]) {
                for (char i = 0; i < 4; i++) {
                    rx_digits[i] = ibuf[i] - '0'; // 將 ASCII 轉回數字顯示
                }
            }
            i_idx = 0; // 準備接收下一筆
        }
    }
}

void timer0_isr(void) __interrupt(1) __using(1) {
    TH0 = 0xF8;
    TL0 = 0x30;
    P1 = 0x00 + j;

    if (j < 4)
        LED_Display(rx_digits[j]);      // 左側顯示：接收到的數字
    else
        LED_Display(tx_digits[j - 4]);  // 右側顯示：自己產生的亂數

    j = (j + 1) % 8;
}

void serial_isr(void) __interrupt(4) __using(3) {
    if (RI) {
        ibuf[i_idx++] = SBUF;
        if (i_idx > 4) i_idx = 5; // 準備主程式處理封包
        RI = 0;
    }
}
