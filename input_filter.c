// input_filter.c
//
/*; R0 - адрес порта, R1 - маска пина, R2 - счетчик
CHECK_INPUT:
    LDR     R3, [R0]        ; Читаем порт
    TST     R3, R1          ; Проверяем пин
    BEQ     RESET_COUNTER   ; Если 0 — сброс
    ADD     R2, R2, #1      ; Иначе инкремент
    CMP     R2, #50         ; Порог фильтрации
    BGE     SET_ACTIVE
    BX      LR
*/

#include <stdint.h>
#include <stdbool.h>

volatile uint32_t count = 0;
bool shield_closed = false;

enum {
    THRESHOLD = 50,
    SHIELD_MASK = (1 << 5),
};

#define SHIELD_PIN_ACTIVE  (GPIO->IDR & SHIELD_MASK)
#define GPIOA_IDR (*(volatile uint32_t *)0x40020010)

void check_filter(bool pin_state_high) {
    if(pin_state_high) {
        if(count < THRESHOLD) {
        count++;
    } else {
        shield_closed = true;
    } 
    } 
    
    else {
        count = 0;
        shield_closed = false;
    }
}