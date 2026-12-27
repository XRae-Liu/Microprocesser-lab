; NON-REENTRANT
    .globl _LED_display_PARM_2
    .globl _LED_display
;---------------------------------
    ; 定義參數的存儲空間
    .area OSEG
_LED_display_PARM_2:
    .ds 1                 ; 分配1字節的存儲空間，用於保存參數

;---------------------------------
    ; 定義代碼段
    .area CSEG
;---------------------------------
; 非可重入子程序
_LED_display:
    ; 保存寄存器的值以便返回時恢復
    push 0x01             ; 將寄存器 0x01 推入堆疊（非可重入，這裡推入寄存器）
    push 0x02             ; 將寄存器 0x02 推入堆疊（非可重入，這裡推入寄存器）

    ; 將 DPL（數據指標低字節寄存器）的值放入 R1 寄存器
    mov r1, dpl           ; 將 DPL 的內容存到 r1 寄存器中

    ; 將 _LED_display_PARM_2 的值放入 R2 寄存器
    mov r2, _LED_display_PARM_2  ; 把參數位置的值移動到 r2 寄存器

    ; 將 R1 寄存器的值寫入 P1 端口，進行 LED 顯示
    mov _P1, r1           ; 將 r1 的值放到 P1 端口，控制第一個 LED 顯示

    ; 將 R2 寄存器的值寫入 P2 端口，進行 LED 顯示
    mov _P2, r2           ; 將 r2 的值放到 P2 端口，控制第二個 LED 顯示

    ; 恢復寄存器的值
    pop 0x02              ; 恢復寄存器 0x02 的值
    pop 0x01              ; 恢復寄存器 0x01 的值

    ret                   ; 返回到呼叫處
