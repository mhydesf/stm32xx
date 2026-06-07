include(cmake/deps/cmsis.cmake)
include(cmake/deps/stm32h7-hal.cmake)

add_library(stm32h7-platform INTERFACE)

target_compile_definitions(stm32h7-platform
    INTERFACE
        PLATFORM_STM32H7
)

target_compile_options(stm32h7-platform
    INTERFACE
        -mcpu=cortex-m7
        -mthumb
        -mfpu=fpv5-d16
        -mfloat-abi=hard
        -ffunction-sections
        -fdata-sections
)

target_link_options(stm32h7-platform
    INTERFACE
        -mcpu=cortex-m7
        -mthumb
        -mfpu=fpv5-d16
        -mfloat-abi=hard
        --specs=nosys.specs
        --specs=nano.specs
        -Wl,--gc-sections
)

target_link_libraries(stm32h7-hal
    PUBLIC
        stm32h7-platform
)

add_library(platform INTERFACE)

target_link_libraries(platform
    INTERFACE
        stm32h7-platform
        stm32h7-core
        stm32h7-hal
)
