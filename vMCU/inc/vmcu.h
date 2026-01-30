#ifndef VMCU_H
#define VMCU_H

#include <stdint.h>

#define SEG_SIZE   64
#define NUM_SEGS   32
#define POOL_SIZE  (SEG_SIZE * NUM_SEGS)

#define IN_BASE    0
#define OUT_BASE   8

extern uint8_t vmcu_pool[POOL_SIZE];

#define SEG_ADDR(i) (vmcu_pool + ((i) % NUM_SEGS) * SEG_SIZE)

typedef struct {
    uint32_t in_seg;
    uint32_t out_seg;
} vmcu_ctx_t;

void vmcu_fc(vmcu_ctx_t *ctx);

#endif
