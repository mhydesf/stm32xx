include(${CMAKE_SOURCE_DIR}/cmake/deps/cmsis.cmake)
include(${CMAKE_SOURCE_DIR}/cmake/deps/stm32h7-hal.cmake)

add_library(stm32h7-mcu
    INTERFACE
)

target_compile_options(stm32h7-mcu
    INTERFACE
        -mcpu=cortex-m7
        -mthumb
        -mfpu=fpv5-d16
        -mfloat-abi=hard
        -ffunction-sections
        -fdata-sections
)

target_link_options(stm32h7-mcu
    INTERFACE
        -mcpu=cortex-m7
        -mthumb
        -mfpu=fpv5-d16
        -mfloat-abi=hard
        --specs=nosys.specs
        --specs=nano.specs
        -Wl,--gc-sections
)

add_library(stm32h7-platform
    INTERFACE
)

target_include_directories(stm32h7-platform
    INTERFACE
        ${CMAKE_CURRENT_SOURCE_DIR}/include
)

target_compile_definitions(stm32h7-platform
    INTERFACE
        PLATFORM_STM32H7
        STM32H743xx
)

target_link_libraries(stm32h7-platform
    INTERFACE
        stm32h7-mcu
        stm32h7-core
)

add_library(stm32h7-hal
    STATIC
        ${stm32h7_hal_driver_SOURCE_DIR}/Src/stm32h7xx_hal.c
        ${stm32h7_hal_driver_SOURCE_DIR}/Src/stm32h7xx_hal_gpio.c
        ${stm32h7_hal_driver_SOURCE_DIR}/Src/stm32h7xx_hal_rcc.c
        ${stm32h7_hal_driver_SOURCE_DIR}/Src/stm32h7xx_hal_cortex.c
)

target_include_directories(stm32h7-hal
    SYSTEM PUBLIC
        ${stm32h7_hal_driver_SOURCE_DIR}/Inc
)

target_compile_definitions(stm32h7-hal
    PUBLIC
        USE_HAL_DRIVER
)

target_link_libraries(stm32h7-hal
    PUBLIC
        stm32h7-platform
)

add_library(platform
    INTERFACE
)

target_link_libraries(platform
    INTERFACE
        stm32h7-platform
        stm32h7-hal
)
