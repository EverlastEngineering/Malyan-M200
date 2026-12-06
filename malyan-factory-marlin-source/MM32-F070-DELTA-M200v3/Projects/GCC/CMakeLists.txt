cmake_minimum_required(VERSION 3.20)

project(MalyanM200Firmware LANGUAGES C CXX ASM)

set(PROJECTS_DIR "${CMAKE_CURRENT_LIST_DIR}/..")
set(LIBRARIES_DIR "${PROJECTS_DIR}/../Libraries")

set(FIRMWARE_SOURCES
    "${PROJECTS_DIR}/src/fs/cardreader.cpp"
    "${PROJECTS_DIR}/src/fs/ccsbcs.c"
    "${PROJECTS_DIR}/src/fs/diskio.c"
    "${PROJECTS_DIR}/src/fs/ff.c"
    "${PROJECTS_DIR}/src/fs/sd.c"
    "${PROJECTS_DIR}/src/fs/SPI_MSD0_Driver.c"
    "${PROJECTS_DIR}/src/js/TinyJS.cpp"
    "${PROJECTS_DIR}/src/js/TinyJS_Functions.cpp"
    "${PROJECTS_DIR}/src/js/TinyJS_MathFunctions.cpp"
    "${PROJECTS_DIR}/src/marlin/configuration_store.cpp"
    "${PROJECTS_DIR}/src/marlin/Marlin_main.cpp"
    "${PROJECTS_DIR}/src/marlin/MarlinSerial.cpp"
    "${PROJECTS_DIR}/src/marlin/mesh_bed_leveling.cpp"
    "${PROJECTS_DIR}/src/marlin/planner.cpp"
    "${PROJECTS_DIR}/src/marlin/Platform.cpp"
    "${PROJECTS_DIR}/src/marlin/port.c"
    "${PROJECTS_DIR}/src/marlin/Print.cpp"
    "${PROJECTS_DIR}/src/marlin/qr_solve.cpp"
    "${PROJECTS_DIR}/src/marlin/servo.cpp"
    "${PROJECTS_DIR}/src/marlin/stepper.cpp"
    "${PROJECTS_DIR}/src/marlin/stepper_indirection.cpp"
    "${PROJECTS_DIR}/src/marlin/temperature.cpp"
    "${PROJECTS_DIR}/src/marlin/vector_3.cpp"
    "${PROJECTS_DIR}/src/marlin/wifi.cpp"
    "${PROJECTS_DIR}/src/marlin/WString.cpp"
    "${PROJECTS_DIR}/src/rtt/SEGGER_RTT.c"
    "${PROJECTS_DIR}/src/rtt/SEGGER_RTT_printf.c"
    "${PROJECTS_DIR}/src/rtt/RTT_Syscalls_GCC.c"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Class/cdc/src/usbd_cdc_core.c"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Class/msc/src/usbd_msc_bot.c"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Class/msc/src/usbd_msc_core.c"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Class/msc/src/usbd_msc_data.c"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Class/msc/src/usbd_msc_scsi.c"
    "${PROJECTS_DIR}/src/usb/usbd_storage.c"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Class/cdc_msc_wrapper/src/usbd_cdc_msc_wrapper.c"
    "${LIBRARIES_DIR}/STM32_USB_Device_Driver/src/usb_core.c"
    "${LIBRARIES_DIR}/STM32_USB_Device_Driver/src/usb_dcd.c"
    "${LIBRARIES_DIR}/STM32_USB_Device_Driver/src/usb_dcd_int.c"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Core/src/usbd_core.c"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Core/src/usbd_ioreq.c"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Core/src/usbd_req.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_adc.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_can.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_cec.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_comp.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_crc.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_crs.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_dac.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_dbgmcu.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_dma.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_exti.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_flash.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_gpio.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_i2c.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_iwdg.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_misc.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_pwr.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_rcc.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_rtc.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_spi.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_syscfg.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_tim.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_usart.c"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/src/stm32f0xx_wwdg.c"
    "${LIBRARIES_DIR}/CMSIS/Device/ST/STM32F0xx/Source/Templates/gcc_ride7/startup_stm32f072.s"
    "${PROJECTS_DIR}/src/usb/system_stm32f0xx.c"
    "${PROJECTS_DIR}/src/usb/stm32_it.c"
    "${PROJECTS_DIR}/src/usb/usb_bsp.c"
    "${PROJECTS_DIR}/src/usb/usbd_cdc_vcp.c"
    "${PROJECTS_DIR}/src/usb/usbd_desc.c"
    "${PROJECTS_DIR}/src/usb/usbd_pwr.c"
    "${PROJECTS_DIR}/src/usb/usbd_usr.c"
    "${PROJECTS_DIR}/src/marlin/Main.cpp"
    "${CMAKE_CURRENT_LIST_DIR}/entry.cpp"
)

add_executable(firmware ${FIRMWARE_SOURCES})
set_target_properties(firmware PROPERTIES OUTPUT_NAME firmware SUFFIX ".elf")

target_include_directories(firmware PRIVATE
    "${PROJECTS_DIR}"
    "${PROJECTS_DIR}/inc"
    "${PROJECTS_DIR}/src/fs"
    "${PROJECTS_DIR}/src/js"
    "${PROJECTS_DIR}/src/marlin"
    "${PROJECTS_DIR}/src/rtt"
    "${PROJECTS_DIR}/src/usb"
    "${LIBRARIES_DIR}/CMSIS/Include"
    "${LIBRARIES_DIR}/CMSIS/Device/ST/STM32F0xx/Include"
    "${LIBRARIES_DIR}/STM32F0xx_StdPeriph_Driver/inc"
    "${LIBRARIES_DIR}/STM32_USB_Device_Driver/inc"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Core/inc"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Class/cdc/inc"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Class/hid/inc"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Class/cdc_msc_wrapper/inc"
    "${LIBRARIES_DIR}/STM32_USB_Device_Library/Class/msc/inc"
)

target_compile_definitions(firmware PRIVATE
    USE_STDPERIPH_DRIVER
    USE_STM32072B_EVAL
    STM32F072
)

target_compile_options(firmware PRIVATE
    -mcpu=cortex-m0
    -mthumb
    -Os
    $<$<COMPILE_LANGUAGE:C>:-flto>
    $<$<COMPILE_LANGUAGE:CXX>:-flto>
    -ffunction-sections
    -fdata-sections
    $<$<COMPILE_LANGUAGE:C>:-std=gnu11>
    $<$<COMPILE_LANGUAGE:C>:-fno-common>
    $<$<COMPILE_LANGUAGE:CXX>:-std=gnu++98>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-exceptions>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-rtti>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-use-cxa-atexit>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-threadsafe-statics>
)

target_link_options(firmware PRIVATE
    -mcpu=cortex-m0
    -mthumb
    -nostartfiles
    -flto
    --specs=nano.specs
    --specs=nosys.specs
    "-T${CMAKE_CURRENT_LIST_DIR}/stm32f072_app.ld"
    "-Wl,-Map=${CMAKE_CURRENT_BINARY_DIR}/firmware.map"
    -Wl,--gc-sections
    -Wl,--print-memory-usage
)

add_custom_command(TARGET firmware POST_BUILD
    COMMAND "${CMAKE_OBJCOPY}" -O binary
            "$<TARGET_FILE:firmware>"
            "${CMAKE_CURRENT_BINARY_DIR}/firmware.bin"
    COMMAND "${CMAKE_SIZE}" "$<TARGET_FILE:firmware>"
    COMMENT "Creating firmware.bin"
    VERBATIM
)
