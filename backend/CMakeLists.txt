find_package(Drogon CONFIG REQUIRED)

add_executable(inventra_backend
    src/main.cpp
    src/controllers/HealthController.cpp
)

target_include_directories(inventra_backend
    PRIVATE
        ${CMAKE_CURRENT_SOURCE_DIR}/include
)

target_link_libraries(inventra_backend
    PRIVATE
        Drogon::Drogon
)

if(TARGET inventra_engine)
    target_link_libraries(inventra_backend
        PRIVATE
            inventra_engine
    )
endif()

target_compile_features(inventra_backend PRIVATE cxx_std_17)
