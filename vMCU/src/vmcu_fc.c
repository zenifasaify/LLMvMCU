#include "../inc/vmcu.h"
#include "../model/weights.h"


void vmcu_fc(vmcu_ctx_t *ctx)
{
    int32_t acc[32] = {0};

    for (uint32_t s = 0; s < 8; s++) {
        int8_t *in = (int8_t *)SEG_ADDR(ctx->in_seg + s);

        for (uint32_t o = 0; o < 32; o++) {
            for (uint32_t i = 0; i < 32; i++) {
                acc[o] += in[i] * fc_weights[o][s * 32 + i];
            }
        }
    }

    int8_t *out = (int8_t *)SEG_ADDR(ctx->out_seg);
    for (uint32_t o = 0; o < 32; o++) {
        out[o] = (int8_t)(acc[o] >> 8);
    }

    ctx->in_seg  += 8;
    ctx->out_seg += 1;
}
