#ifndef STATE_MACHINE_H
#define STATE_MACHINE_H

#include <stdint.h>

#define STATE_RUN 0

void update_state(uint32_t *state, uint32_t input_flags);

#endif