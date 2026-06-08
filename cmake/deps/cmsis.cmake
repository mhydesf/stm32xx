CPMAddPackage(
    NAME cmsis_core
    GITHUB_REPOSITORY ARM-software/CMSIS_5
    GIT_TAG 5.9.0
    DOWNLOAD_ONLY YES
)

CPMAddPackage(
    NAME cmsis_device_h7
    GITHUB_REPOSITORY STMicroelectronics/cmsis_device_h7
    GIT_TAG v1.10.4
    DOWNLOAD_ONLY YES
)

add_library(stm32h7-core
    INTERFACE
)

target_include_directories(stm32h7-core
    SYSTEM INTERFACE
        ${cmsis_core_SOURCE_DIR}/CMSIS/Core/Include
        ${cmsis_device_h7_SOURCE_DIR}/Include
)

target_compile_definitions(stm32h7-core
    INTERFACE
        STM32H743xx
)
