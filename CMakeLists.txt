cmake_minimum_required(VERSION 3.15)
project(workshop LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_executable(workshop main.cpp)

add_executable(level level.cpp)

enable_testing()
add_test(NAME c2
    COMMAND ${CMAKE_COMMAND}
        "-DWORKSHOP=$<TARGET_FILE:workshop>"
        "-DLEVEL=$<TARGET_FILE:level>"
        -P "${CMAKE_CURRENT_SOURCE_DIR}/tests/check.cmake")
