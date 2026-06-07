CPMAddPackage(
    NAME stm32h7_hal_driver
    GITHUB_REPOSITORY STMicroelectronics/stm32h7xx-hal-driver
    GIT_TAG v1.11.6
    DOWNLOAD_ONLY YES
)

add_library(stm32h7-hal STATIC
    "${stm32h7_hal_driver_SOURCE_DIR}/Src/stm32h7xx_hal.c"
    "${stm32h7_hal_driver_SOURCE_DIR}/Src/stm32h7xx_hal_gpio.c"
    "${stm32h7_hal_driver_SOURCE_DIR}/Src/stm32h7xx_hal_rcc.c"
    "${stm32h7_hal_driver_SOURCE_DIR}/Src/stm32h7xx_hal_cortex.c"
)

target_include_directories(stm32h7-hal
    PUBLIC
        "${CMAKE_SOURCE_DIR}/platform/stm32h7xx/include"
)

target_include_directories(stm32h7-hal
    SYSTEM PUBLIC
        "${stm32h7_hal_driver_SOURCE_DIR}/Inc"
)

target_compile_definitions(stm32h7-hal
    PUBLIC
        USE_HAL_DRIVER
)

target_link_libraries(stm32h7-hal
    PUBLIC
        stm32h7-core
)
