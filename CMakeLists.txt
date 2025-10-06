cmake_minimum_required(VERSION 3.15)
project(tiny_project VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# static library
add_library(greet STATIC src/greet.cpp)
target_include_directories(greet PUBLIC ${CMAKE_SOURCE_DIR}/src)

# executable
add_executable(app src/main.cpp)
target_link_libraries(app PRIVATE greet)

# notes:
# To configure for Ninja generator run:
#   cmake -S . -B build -G Ninja
# then build with:
#   cmake --build build