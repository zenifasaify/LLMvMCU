################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../vMCU/model/weights.c 

OBJS += \
./vMCU/model/weights.o 

C_DEPS += \
./vMCU/model/weights.d 


# Each subdirectory must supply rules for building sources it contributes
vMCU/model/%.o vMCU/model/%.su vMCU/model/%.cyclo: ../vMCU/model/%.c vMCU/model/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DSTM32 -DSTM32F7 -DSTM32F767ZITx -c -I../Inc -I../vMCU/model -I../vMCU/inc -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-vMCU-2f-model

clean-vMCU-2f-model:
	-$(RM) ./vMCU/model/weights.cyclo ./vMCU/model/weights.d ./vMCU/model/weights.o ./vMCU/model/weights.su

.PHONY: clean-vMCU-2f-model

