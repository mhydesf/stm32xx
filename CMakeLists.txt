cmake_minimum_required(VERSION 3.22)

project(stm32xx LANGUAGES C CXX ASM)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

if(NOT DEFINED PLATFORM)
    message(FATAL_ERROR "PLATFORM must be set by toolchain or preset")
endif()

include(cmake/cpm.cmake)

add_subdirectory(platform)
add_subdirectory(common)

add_executable(${PROJECT_NAME}
    src/main.cpp
)

target_link_libraries(${PROJECT_NAME}
    PRIVATE
        platform
        engine
)
