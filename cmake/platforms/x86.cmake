add_library(platform INTERFACE)

target_compile_definitions(platform
    INTERFACE
        PLATFORM_X86
)
