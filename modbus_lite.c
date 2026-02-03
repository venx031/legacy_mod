// modbus_lite.c
//
/*; R0 - указатель на буфер, R1 - длина
CALC_LRC:
    MOV     R2, #0          ; Сумматор
LOOP:
    LDRB    R3, [R0], #1    ; Читаем байт
    ADD     R2, R2, R3
    SUBS    R1, R1, #1
    BNE     LOOP
    RSB     R2, R2, #0      ; Дополнение до 2
    BX      LR
*/

#include <stdint.h>

enum {
    BUFFER_SIZE = 256
};

uint32_t modbus(uint32_t *buffer, uint32_t length) {
    uint32_t sum = 0;
    uint8_t *p = (uint8_t *)buffer;

    while(length--) {
        sum += *p++;
    }
    
    return (uint32_t)(-sum);
}