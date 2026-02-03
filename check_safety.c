// check_safety.c
//
/* ; Если датчик давления (R0) > порога и защитная заслонка (R1) закрыта — пуск
Check_Safety:
    LDR R2, =PRESS_THRESHOLD
    CMP R0, R2
    BLT Stop_Press       ; Давление низкое — выход
    CMP R1, #1
    BNE Stop_Press       ; Заслонка открыта — выход
    MOV R0, #1           ; Разрешение пуска
    BX LR
Stop_Press:
    MOV R0, #0
    BX LR 
*/
#include <stdint.h>
#include <stdbool.h>

volatile uint32_t state = 0;

enum {
    PRESS_THRESHOLD = 100
};

void check_safety(uint32_t pressure, bool shield_closed) {
    if(pressure >= PRESS_THRESHOLD && shield_closed) {
        state = 1;
    }
        else {
        state = 0;
}

}