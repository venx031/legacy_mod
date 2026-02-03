//
// main.c
#include <stdint.h>
#include <stdbool.h>
#include "input_filter.h"
#include "check_safety.h"
#include "modbus_lite.h"
#include "state_machine.h"
#include "common_types.h"

enum {
    THRESHOLD = 50
};

static Device my_device = {0, 0, false};

int main() {
    // здесь инициализация периферии и переменных
    uint32_t pressure_sensor = 120;
    uint32_t buffer[10] = {0x01, 0x02, 0x03};

    while(1) {
        check_safety(pressure_sensor, my_device.shield_closed);
        check_filter(&my_device, true);
        uint32_t lrc = modbus(buffer, 3);
        update_state(&my_device.state, (1UL << STATE_RUN));
    }

}