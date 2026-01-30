#include "vmcu.h"

/* Put pool in DTCM RAM */
__attribute__((section(".dtcmram")))
uint8_t vmcu_pool[POOL_SIZE];
