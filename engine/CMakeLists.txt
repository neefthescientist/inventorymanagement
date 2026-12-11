add_library(inventra_engine STATIC
    src/Engine.cpp
)

target_include_directories(inventra_engine
    PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/include
)

target_compile_features(inventra_engine PUBLIC cxx_std_17)

if(BUILD_TESTING)
    find_package(GTest CONFIG REQUIRED)

    add_executable(inventra_engine_tests
        tests/EngineTests.cpp
    )

    target_link_libraries(inventra_engine_tests
        PRIVATE
            inventra_engine
            GTest::gtest_main
    )

    include(GoogleTest)

    gtest_discover_tests(inventra_engine_tests)
endif()
