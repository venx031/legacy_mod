// state_machine.c
// 
/*; R0 - текущее состояние, R1 - входные флаги
UPDATE_STATE:
    CMP     R0, #0          ; Состояние IDLE
    BNE     CHECK_NEXT
    TST     R1, #0x01       ; Нажата кнопка А?
    IT      NE
    MOVNE   R0, #1          ; Переход в RUN
    BX      LR
*/

#include <stdint.h>
#include <stdbool.h>

enum {
    STATE_IDLE = 0,
    STATE_RUN = 0
};

void update_state(uint32_t *state, uint32_t input_flags) {
    if(!(*state)) {
        if(input_flags & (1UL << STATE_RUN)) {
            *state |= (1UL << STATE_RUN);
        }
    } else if(*state & (1UL << STATE_RUN)) {
        *state &= ~(1UL << STATE_RUN);
    }

}