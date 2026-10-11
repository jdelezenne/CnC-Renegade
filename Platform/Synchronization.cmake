add_library(ren_sync STATIC
    "${REN_PLATFORM_SYNCHRONIZATION_SOURCE}"
    "${REN_PLATFORM_THREAD_ID_SOURCE}")
target_include_directories(ren_sync PUBLIC "${CMAKE_CURRENT_LIST_DIR}/..")
target_compile_features(ren_sync PUBLIC cxx_std_23)
target_link_libraries(ren_sync PUBLIC ${REN_SYNC_LIBRARIES})
