#ifndef MODBUS_LITE_H
#define MODBUS_LITE_H

#include <stdint.h>

#define BUFFER_SIZE 256

uint32_t modbus(uint32_t *buffer, uint32_t length);

#endif