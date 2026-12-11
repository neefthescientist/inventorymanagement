cmake_minimum_required(VERSION 3.20)

project(
    Inventra
    VERSION 0.1.0
    DESCRIPTION "Inventra Inventory Management Platform"
    LANGUAGES CXX
)

# C++ configuration
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Generate compilation database for development tools
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Build options
option(INVENTRA_BUILD_BACKEND "Build Inventra backend" ON)
option(INVENTRA_BUILD_ENGINE "Build Inventra engine" ON)

# Testing configuration
include(CTest)

# Engine
if(INVENTRA_BUILD_ENGINE)
    add_subdirectory(engine)
endif()

# Backend
if(INVENTRA_BUILD_BACKEND)
    add_subdirectory(backend)
endif()

# Configuration summary
message(STATUS "Inventra version: ${PROJECT_VERSION}")
message(STATUS "C++ standard: ${CMAKE_CXX_STANDARD}")
message(STATUS "Build backend: ${INVENTRA_BUILD_BACKEND}")
message(STATUS "Build engine: ${INVENTRA_BUILD_ENGINE}")
message(STATUS "Build testing: ${BUILD_TESTING}")
