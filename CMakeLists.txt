cmake_minimum_required(VERSION 3.24)
project(LC VERSION 1.0 LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 26)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

add_compile_options(-Wall -Wextra)

# ubsan not triggered, maybe it's a bug in nix clang wrapper
add_compile_options(-fsanitize=address,undefined)
add_link_options(-fsanitize=address,undefined)

find_package(GTest REQUIRED)
include(GoogleTest)

add_executable(main
  main.cc
)
target_link_libraries(main PRIVATE GTest::gtest_main)
gtest_discover_tests(main)
