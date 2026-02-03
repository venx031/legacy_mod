#ifndef COMMON_TYPES_H
#define COMMON_TYPES_H

#include <stdint.h>
#include <stdbool.h>

typedef struct {
    uint32_t count;
    uint32_t state;
    uint32_t shield_closed;
} Device;

#endif