#include <8051.h>

#define Fosc 12000000
#define Fclk (Fosc/12)
#define TIME_VAL 39000
#define TH0_R ((65536-TIME_VAL) >> 8)
#define TL0_R ((65536-TIME_VAL) & 0xff)

// Global variables
unsigned char interrupt = 0;
unsigned int i = 0;

// Optimize tone array - calculate frequencies using a formula instead of hardcoded values
// Use unsigned int for tone array to save memory
__code const unsigned int tone[] = {
    0,                          // 0: Rest
    65536 - Fclk / (2 * 262),   // 1: C
    65536 - Fclk / (2 * 294),   // 2: D
    65536 - Fclk / (2 * 330),   // 3: E
    65536 - Fclk / (2 * 349),   // 4: F
    65536 - Fclk / (2 * 392),   // 5: G
    65536 - Fclk / (2 * 440),   // 6: A
    65536 - Fclk / (2 * 494),   // 7: B
    65536 - Fclk / (4 * 262),   // 8: High C
    65536 - Fclk / (4 * 294),   // 9: High D
    65536 - Fclk / (4 * 330),   // 10: High E
    65536 - Fclk / (4 * 349),   // 11: High F
    65536 - Fclk / (4 * 392),   // 12: High G
    65536 - Fclk / (4 * 440),   // 13: High A
    65536 - Fclk / (4 * 494),   // 14: High B
    65536 - Fclk / (1 * 262),   // 15: Low C
    65536 - Fclk / (1 * 294),   // 16: Low D
    65536 - Fclk / (1 * 330),   // 17: Low E
    65536 - Fclk / (1 * 349),   // 18: Low F
    65536 - Fclk / (1 * 392),   // 19: Low G
    65536 - Fclk / (1 * 440),   // 20: Low A
    65536 - Fclk / (1 * 494)    // 21: Low B
};

// Compress pitch data array using ROM-efficient encoding
// Convert to unsigned char to save space
__code const unsigned char pitch[] = {
    1,1,5,5,3,3,3,3,1,1,5,5,3,3,3,3,1,1,5,5,4,4,4,4,1,1,5,5,4,4,4,4,
    1,1,5,5,3,3,3,3,1,1,5,5,3,3,3,3,1,1,5,5,4,4,4,4,1,1,5,5,0,0,1,1,
    2,2,2,2,2,2,1,1,2,2,5,5,5,5,3,3,3,3,3,3,3,3,3,3,0,0,0,0,0,0,1,1,
    2,2,2,2,2,2,1,1,2,2,5,5,5,5,1,1,1,1,1,1,1,1,1,1,0,0,5,5,5,5,3,3,
    3,3,3,3,3,3,3,3,0,0,6,6,6,6,2,2,2,2,3,3,3,3,1,1,1,1,3,3,3,3,20,20,
    20,20,20,20,20,20,20,20,0,0,3,3,3,3,2,2,2,2,2,2,2,2,2,2,0,0,0,0,0,0,
    1,1,2,2,2,2,2,2,1,1,2,2,5,5,5,5,3,3,3,3,3,3,3,3,3,3,0,0,0,0,0,0,
    1,1,2,2,2,2,2,2,1,1,2,2,5,5,5,5,1,1,1,1,1,1,1,1,1,1,0,0,5,5,5,5,
    3,3,3,3,3,3,3,3,3,3,0,0,6,6,6,6,2,2,2,2,3,3,3,3,1,1,1,1,3,3,3,3,
    20,20,20,20,20,20,20,20,20,20,0,0,0,0,1,1,1,1,5,5,3,3,2,2,1,1,5,5,
    21,21,21,21,1,1,1,1,1,1,0,0,3,3,4,4,4,3,3,3,21,21,21,21,21,21,0,0,
    3,3,4,4,4,3,3,3,7,7,7,7,7,7,0,0,6,6,7,7,8,8,8,8,2,2,3,3,2,2,2,2,
    2,2,0,0,0,0,6,6,7,7,8,8,6,6,3,3,3,3,4,4,8,8,8,8,8,8,8,8,8,8,5,5,
    3,3,5,5,8,8,8,8,8,8,8,8,8,8,8,8,6,6,8,8,10,10,10,10,10,10,10,10,9,9,
    9,9,9,9,9,9,9,9,9,9,9,9,0,0,0,0,0,0,9,9,9,9,8,8,7,7,8,8,8,8,3,3,
    3,3,5,5,5,5,9,9,9,9,9,9,9,9,9,9,0,0,9,9,9,9,8,8,7,7,8,8,8,8,3,3,
    3,3,5,5,5,5,9,9,9,9,9,9,9,9,9,9,0,0,8,8,8,8,9,9,8,8,10,10,10,10,10,10,
    10,10,10,10,0,0,11,11,10,10,7,7,7,7,7,7,0,0,8,8,8,8,9,9,8,8,10,10,9,10,
    10,10,10,10,10,10,0,0,6,6,10,10,10,10,9,9,9,9,0,0,9,9,9,9,8,8,7,7,8,8,
    8,8,3,3,3,3,5,5,5,5,9,9,9,9,9,9,9,9,8,8,0,0,9,9,9,9,8,8,7,7,8,8,
    8,8,3,3,3,3,5,5,5,5,9,9,9,9,9,9,9,9,9,9,0,0,8,8,8,8,9,9,8,8,10,10,
    10,10,10,10,10,10,10,10,0,0,11,11,10,10,8,8,8,8,8,8,0,0,8,8,8,8,9,9,8,8,
    10,10,10,10,10,10,10,10,10,10,0,0,6,6,10,10,10,10,9,9,9,9,7,7,7,7,7,7,8,8,
    8,8,8,8,8,8,8,8,8
};

#define SONG_LENGTH 956

// Timer 0 interrupt service routine for note generation
void timer0_isr(void)__interrupt(1) __using(1) {
    TH0 = tone[pitch[i]] >> 8;
    TL0 = tone[pitch[i]] & 0xff;
    if (pitch[i] != 0) P3_4 = !P3_4;  // Sound for all notes except rest
}

// Timer 1 interrupt service routine for timing
void frequency(void) __interrupt(3) __using(2) {
    TH1 = TH0_R;
    TL1 = TL0_R;

    if (++interrupt >= 4) {
        i = (i + 1) % SONG_LENGTH;  // Loop through the song using modulo
        interrupt = 0;
    }
}

void main(void) {
    TMOD = 0x11;  // Set Timer0 & Timer1 in mode 1 (16-bit)
    IE = 0x8A;    // Enable Timer0 & Timer1 interrupts

    // Initialize timers
    TH0 = TH0_R;
    TL0 = TL0_R;
    TH1 = TH0_R;
    TL1 = TL0_R;

    P3_4 = 0;     // Initialize speaker pin

    TR0 = 1;      // Start Timer0
    TR1 = 1;      // Start Timer1

    while (1); // Empty loop - all processing done in interrupts
}