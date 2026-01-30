################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../vMCU/src/vmcu_fc.c \
../vMCU/src/vmcu_pool.c 

OBJS += \
./vMCU/src/vmcu_fc.o \
./vMCU/src/vmcu_pool.o 

C_DEPS += \
./vMCU/src/vmcu_fc.d \
./vMCU/src/vmcu_pool.d 


# Each subdirectory must supply rules for building sources it contributes
vMCU/src/%.o vMCU/src/%.su vMCU/src/%.cyclo: ../vMCU/src/%.c vMCU/src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DSTM32 -DSTM32F7 -DSTM32F767ZITx -c -I../Inc -I../vMCU/model -I../vMCU/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-vMCU-2f-src

clean-vMCU-2f-src:
	-$(RM) ./vMCU/src/vmcu_fc.cyclo ./vMCU/src/vmcu_fc.d ./vMCU/src/vmcu_fc.o ./vMCU/src/vmcu_fc.su ./vMCU/src/vmcu_pool.cyclo ./vMCU/src/vmcu_pool.d ./vMCU/src/vmcu_pool.o ./vMCU/src/vmcu_pool.su

.PHONY: clean-vMCU-2f-src

