include(Files.cmake)
include(Synchronization.cmake)
include(Fonts.cmake)

add_library(ren_platform STATIC
    SDL/Process.cpp
    SDL/Desktop.cpp
    SDL/Runtime.cpp
    SDL/TextInput.cpp
    ${REN_PLATFORM_SOURCES})
target_include_directories(ren_platform PRIVATE "${PROJECT_SOURCE_DIR}/Code/wwlib" "${PROJECT_SOURCE_DIR}/Code/wwdebug")
target_include_directories(ren_platform PUBLIC "${PROJECT_SOURCE_DIR}")
target_compile_features(ren_platform PUBLIC cxx_std_23)
target_link_libraries(ren_platform PUBLIC ren_files ren_sync SDL3::SDL3-static)
target_link_libraries(ren_platform PRIVATE ${REN_PLATFORM_LIBRARIES})
add_subdirectory(SDL/GPU)

add_library(ren_audio STATIC SDL/Miles.cpp)
add_library(Vendor::Miles ALIAS ren_audio)
target_include_directories(ren_audio PUBLIC "${PROJECT_SOURCE_DIR}/Platform/Audio/Include")
target_include_directories(ren_audio PUBLIC "${PROJECT_SOURCE_DIR}")
target_compile_features(ren_audio PRIVATE cxx_std_23)
target_compile_definitions(ren_audio PRIVATE _CRT_SECURE_NO_WARNINGS AL_ALEXT_PROTOTYPES)
target_link_libraries(ren_audio PRIVATE SDL3::SDL3-static OpenAL::OpenAL ren_audio_decoders)
