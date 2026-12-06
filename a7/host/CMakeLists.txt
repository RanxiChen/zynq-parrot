cmake_minimum_required(VERSION 3.16)
project(zfase LANGUAGES CXX)

add_executable(zfase
    src/main.cpp
    src/fase/controller.cpp
    src/link/pcie.cpp
    src/link/uart.cpp
    src/service/address_space.cpp
    src/service/runtime.cpp
    src/trace/csv.cpp
    src/trace/commands.cpp
)
target_include_directories(zfase PRIVATE src)
target_compile_features(zfase PRIVATE cxx_std_17)
target_compile_options(zfase PRIVATE -Wall -Wextra -Wpedantic -Werror)

add_executable(a15-curve
    tools/a15-curve.cpp
    src/fase/controller.cpp
    src/link/pcie.cpp
    src/trace/csv.cpp
    src/trace/commands.cpp
)
target_include_directories(a15-curve PRIVATE src)
target_compile_features(a15-curve PRIVATE cxx_std_17)
target_compile_options(a15-curve PRIVATE -Wall -Wextra -Wpedantic -Werror)
