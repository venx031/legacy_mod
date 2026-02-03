#ifndef CHECK_SAFETY_H
#define CHECK_SAFETY_H

#include <stdint.h>
#include <stdbool.h>

#define PRESS_THRESHOLD 100

void check_safety(uint32_t pressure, bool shield_closed);

#endif