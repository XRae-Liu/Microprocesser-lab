#include <8051.h> // 引入 8051 微控制器的標頭檔 (SDCC 特有)

///////////////////////////
// 硬體連接設定 (使用 sbit 定義 IO 腳位)
///////////////////////////
__sbit __at(0xB6) SDA;   // P3.6 → EEPROM 的 I2C 資料線
__sbit __at(0xB7) SCL;   // P3.7 → EEPROM 的 I2C 時鐘線
__sbit __at(0x95) RST;   // P1.5 → DS1302 的 RST 腳
__sbit __at(0x93) SCLK;  // P1.3 → DS1302 的時鐘線
__sbit __at(0x94) IO;    // P1.4 → DS1302 的資料線

///////////////////////////
// 定義 DS1302 寄存器地址與 EEPROM I2C 地址
///////////////////////////
#define DS1302_SEC  0x80  // 秒寄存器地址
#define DS1302_MIN  0x82  // 分寄存器地址
#define DS1302_HOUR 0x84  // 時寄存器地址
#define DS1302_CTRL 0x8E  // 控制寄存器地址

#define EEPROM_ADDR_WRITE 0xA0 // EEPROM 寫入地址
#define EEPROM_ADDR_READ  0xA1 // EEPROM 讀取地址

///////////////////////////
// 七段顯示器的段碼定義
///////////////////////////
const unsigned char seg[10] = {
  0x3f, 0x06, 0x5b, 0x4f, 0x66,
  0x6d, 0x7d, 0x07, 0x7f, 0x6f
}; // 顯示數字 0~9 的七段碼

const unsigned char seg_dash = 0x40; // 顯示 "-" 的七段碼
const unsigned char digitSelect[8] = { 0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07 }; // 控制哪一位數碼管亮起

///////////////////////////
// 延遲函數
///////////////////////////
void delay_us(unsigned int i) { while (i--); } // 微秒級延遲
void delay_ms(unsigned int ms) {
  unsigned int i, j;
  for (i = 0; i < ms; i++)
    for (j = 0; j < 123; j++); // 粗略的毫秒級延遲
}

///////////////////////////
// I2C 協定實作（與 EEPROM 通訊）
///////////////////////////
void i2c_start() {
  SDA = 1; SCL = 1; delay_us(10);
  SDA = 0; delay_us(10); SCL = 0;
}
void i2c_stop() {
  SCL = 0; SDA = 0; delay_us(10);
  SCL = 1; SDA = 1; delay_us(10);
}
unsigned char i2c_write(unsigned char dat) {
  unsigned char i;
  for (i = 0; i < 8; i++) {
    SDA = dat & 0x80; // 傳送最高位
    SCL = 1; delay_us(5); SCL = 0;
    dat <<= 1; // 移至下一位
  }
  SDA = 1; SCL = 1; delay_us(5); // 等待 ACK
  return !SDA; // 傳回是否接收到 ACK（0 表示成功）
}
unsigned char i2c_read(unsigned char ack) {
  unsigned char i, dat = 0;
  SDA = 1; // 設為輸入
  for (i = 0; i < 8; i++) {
    dat <<= 1;
    SCL = 1; delay_us(5);
    if (SDA) dat |= 1;
    SCL = 0; delay_us(5);
  }
  SDA = !ack; // 傳送 ACK 或 NACK
  SCL = 1; delay_us(5); SCL = 0;
  SDA = 1; // 釋放 SDA
  return dat;
}

///////////////////////////
// EEPROM 操作函數
///////////////////////////
void eeprom_write(unsigned char addr, unsigned char dat) {
  i2c_start();
  i2c_write(EEPROM_ADDR_WRITE); // 發送寫地址
  i2c_write(addr);              // 發送內部地址
  i2c_write(dat);               // 發送資料
  i2c_stop();
  delay_ms(10); // EEPROM 寫入需要時間
}
unsigned char eeprom_read(unsigned char addr) {
  unsigned char dat;
  i2c_start();
  i2c_write(EEPROM_ADDR_WRITE); // 發送寫地址（設定地址）
  i2c_write(addr);              // 發送欲讀取的內部地址
  i2c_start();
  i2c_write(EEPROM_ADDR_READ);  // 發送讀地址
  dat = i2c_read(0);            // 讀取資料
  i2c_stop();
  return dat;
}

///////////////////////////
// DS1302 操作函數
///////////////////////////
void ds1302_write_byte(unsigned char cmd, unsigned char dat) {
  unsigned char i;
  RST = 1; // 啟用通訊
  for (i = 0; i < 8; i++) { // 傳送命令
    IO = cmd & 0x01;
    SCLK = 1; delay_us(5); SCLK = 0;
    cmd >>= 1;
  }
  for (i = 0; i < 8; i++) { // 傳送資料
    IO = dat & 0x01;
    SCLK = 1; delay_us(5); SCLK = 0;
    dat >>= 1;
  }
  RST = 0; // 結束通訊
}
unsigned char ds1302_read_byte(unsigned char cmd) {
  unsigned char i, dat = 0;
  cmd |= 0x01; // 讀取命令需設 LSB = 1
  RST = 1;
  for (i = 0; i < 8; i++) { // 傳送命令
    IO = cmd & 0x01;
    SCLK = 1; delay_us(5); SCLK = 0;
    cmd >>= 1;
  }
  for (i = 0; i < 8; i++) { // 讀取資料
    dat >>= 1;
    if (IO) dat |= 0x80;
    SCLK = 1; delay_us(5); SCLK = 0;
  }
  RST = 0;
  return dat;
}

///////////////////////////
// 驗證 BCD 資料是否合法（個位數?9，十位數?max10）
///////////////////////////
unsigned char validate_bcd(unsigned char bcd, unsigned char max10) {
  if ((bcd & 0x0F) > 9 || (bcd >> 4) > max10) return 0x00;
  return bcd;
}

///////////////////////////
// 寫入時間至 DS1302（並解除保護）
///////////////////////////
void write_time_to_ds1302(unsigned char h, unsigned char m, unsigned char s) {
  ds1302_write_byte(DS1302_CTRL, 0x00); // 關閉寫保護
  ds1302_write_byte(DS1302_SEC, s);
  ds1302_write_byte(DS1302_MIN, m);
  ds1302_write_byte(DS1302_HOUR, h);
  ds1302_write_byte(DS1302_CTRL, 0x80); // 開啟寫保護
}

///////////////////////////
// 顯示時間於數碼管（格式：HH-MM-SS）
///////////////////////////
void display_time(unsigned char h, unsigned char m, unsigned char s) {
  unsigned char i;
  unsigned char digits[8];
  digits[0] = h >> 4;
  digits[1] = h & 0x0F;
  digits[2] = 0xFF; // 分隔符號（-）
  digits[3] = m >> 4;
  digits[4] = m & 0x0F;
  digits[5] = 0xFF; // 分隔符號（-）
  digits[6] = s >> 4;
  digits[7] = s & 0x0F;

  // 掃描顯示多次以穩定畫面
  for (unsigned char k = 0; k < 10; k++) {
    for (i = 0; i < 8; i++) {
      P1 = digitSelect[i]; // 選擇哪一位數碼管
      P2 = (digits[i] == 0xFF) ? seg_dash : seg[digits[i]]; // 顯示數字或 dash
      delay_ms(2);
      P2 = 0x00; // 熄滅段碼
    }
  }
}

///////////////////////////
// 檢查按鍵 0（P0.0）是否被按下
///////////////////////////
unsigned char keypad_button0_pressed() {
  return !(P0 & 0x01); // 若 P0.0 為 0 表示按下
}

///////////////////////////
// 主程式進入點
///////////////////////////
void main() {
  unsigned char h, m, s;

  P2 = 0x00; // 清空顯示

  // 開機時：讀取 EEPROM 儲存的時間（起始時間）
  h = validate_bcd(eeprom_read(0x00), 2);
  m = validate_bcd(eeprom_read(0x01), 5);
  s = validate_bcd(eeprom_read(0x02), 5);

  // 將起始時間寫入 DS1302，重新開始從這個時間計時
  write_time_to_ds1302(h, m, s);

  while (1) {
    // 持續讀取 DS1302 時間並顯示
    s = ds1302_read_byte(DS1302_SEC);
    m = ds1302_read_byte(DS1302_MIN);
    h = ds1302_read_byte(DS1302_HOUR);
    display_time(h, m, s);

    // 按鍵 0 被按下時，把當下時間儲存到 EEPROM
    if (keypad_button0_pressed()) {
      // 儲存當下時間為新起始時間
      eeprom_write(0x00, h);
      eeprom_write(0x01, m);
      eeprom_write(0x02, s);
      while (keypad_button0_pressed()); // 等待按鍵放開
    }
  }
}


