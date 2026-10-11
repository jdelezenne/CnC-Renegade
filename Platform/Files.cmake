add_library(ren_files STATIC "${REN_PLATFORM_FILES_SOURCE}"
    "${CMAKE_CURRENT_LIST_DIR}/SDL/Paths.cpp"
    "${CMAKE_CURRENT_LIST_DIR}/SDL/Directory.cpp")
target_include_directories(ren_files PUBLIC "${CMAKE_CURRENT_LIST_DIR}/..")
target_compile_features(ren_files PUBLIC cxx_std_23)
target_link_libraries(ren_files PUBLIC SDL3::SDL3-static)
