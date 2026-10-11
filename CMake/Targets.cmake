function(ren_add_target name kind)
    set(sources ${REN_${name}_SOURCES})

    if(kind STREQUAL "WIN32")
        add_executable(${name} WIN32 ${sources})
    else()
        add_library(${name} ${kind} ${sources})
    endif()

    ren_target_settings(${name})
    target_link_libraries(${name} PRIVATE ren_platform)

    if(MSVC)
        target_compile_options(${name} PRIVATE
            "$<$<COMPILE_LANGUAGE:C,CXX>:/W3>")
        if(CMAKE_CXX_COMPILER_ID STREQUAL "MSVC")
            target_compile_options(${name} PRIVATE
                "$<$<COMPILE_LANGUAGE:C,CXX>:/MP4>")
        endif()
    else()
        target_compile_options(${name} PRIVATE
            "$<$<COMPILE_LANGUAGE:C,CXX>:-Wall>")
    endif()

    target_compile_features(${name} PRIVATE cxx_std_23)
    target_compile_definitions(${name} PRIVATE ${REN_PLATFORM_COMPILE_DEFINITIONS})

    if(kind STREQUAL "SHARED" OR kind STREQUAL "WIN32")
        if(MSVC)
            target_link_options(${name} PRIVATE /DEBUG)
        endif()
        set_target_properties(${name} PROPERTIES DEBUG_POSTFIX D)
    endif()
endfunction()

# Core engine libraries.
set(REN_CORE_LIBRARIES
    wwdebug
    wwlib
    wwmath
    wwutil
    wwbitpack
    wwsaveload
    scontrol
)
foreach(name IN LISTS REN_CORE_LIBRARIES)
    ren_add_target(${name} STATIC)
endforeach()

target_link_libraries(wwdebug PRIVATE wwlib)
target_link_libraries(wwlib PRIVATE wwdebug)
target_link_libraries(wwmath PRIVATE
    wwlib
    wwsaveload
    wwdebug
)
target_link_libraries(wwutil PRIVATE
    wwlib
    wwdebug
)
target_link_libraries(wwbitpack PRIVATE
    wwutil
    wwdebug
)
target_link_libraries(wwsaveload PRIVATE
    wwlib
    wwdebug
)
target_link_libraries(scontrol PRIVATE
    wwlib
    wwdebug
)

target_include_directories(wwlib PRIVATE "${REN_REGEX_INCLUDE_DIR}")
if(TARGET Microsoft::DirectX-Headers)
    target_link_libraries(wwlib PUBLIC Microsoft::DirectX-Headers)
endif()

if(NOT EXISTS "${REN_REGEX_INCLUDE_DIR}/gnu_regex.h")
    file(MAKE_DIRECTORY "${CMAKE_BINARY_DIR}/Generated")
    file(WRITE
        "${CMAKE_BINARY_DIR}/Generated/gnu_regex.h"
        "#include \"regex.h\"\n"
    )
    target_include_directories(wwlib PRIVATE "${CMAKE_BINARY_DIR}/Generated")
endif()

# Scripts and test support.
ren_add_target(scripts SHARED)
ren_add_target(bandtest STATIC)

set_target_properties(scripts PROPERTIES OUTPUT_NAME Scripts)
set_target_properties(bandtest PROPERTIES OUTPUT_NAME BandTest)

target_link_libraries(scripts PRIVATE ${REN_SCRIPT_PLATFORM_LIBRARIES})
target_link_libraries(bandtest PRIVATE ${REN_BANDTEST_PLATFORM_LIBRARIES})
target_link_libraries(bandtest PRIVATE wwlib)
target_include_directories(bandtest PRIVATE
    "${PROJECT_SOURCE_DIR}/Code/wwlib"
    "${PROJECT_SOURCE_DIR}/Code/wwdebug"
)

# Game libraries.
set(REN_GAME_LIBRARIES
    wwnet
    ww3d2
    wwphys
    wwaudio
    wwtranslatedb
    wwui
    combat
    binkmovie
)
foreach(name IN LISTS REN_GAME_LIBRARIES)
    ren_add_target(${name} STATIC)
    target_link_libraries(${name} PRIVATE
        Vendor::d3dx8
        Vendor::Miles
    )
endforeach()

target_link_libraries(wwnet PRIVATE
    wwlib
    wwutil
    wwbitpack
    wwdebug
)
target_link_libraries(ww3d2 PRIVATE
    wwaudio
    wwlib
    wwmath
    wwsaveload
    wwdebug
)
target_link_libraries(wwphys PRIVATE
    ww3d2
    wwlib
    wwmath
    wwsaveload
    wwdebug
)
target_link_libraries(wwaudio PRIVATE
    ww3d2
    wwlib
    wwmath
    wwsaveload
    wwdebug
)
target_link_libraries(wwtranslatedb PRIVATE
    wwlib
    wwsaveload
    wwdebug
)
target_link_libraries(wwui PRIVATE
    ww3d2
    wwaudio
    wwtranslatedb
    wwlib
    wwmath
    wwdebug
)
target_link_libraries(combat PRIVATE
    wwnet
    ww3d2
    wwphys
    wwaudio
    wwtranslatedb
    wwui
    wwlib
    wwmath
    wwutil
    wwbitpack
    wwsaveload
    wwdebug
)
target_link_libraries(binkmovie PRIVATE
    ww3d2
    wwaudio
    wwlib
    wwdebug
    Vendor::BinkDecoder
)

target_compile_definitions(combat PRIVATE
    "REN_SCRIPT_LIBRARY_NAME=\"$<TARGET_FILE_NAME:scripts>\""
)

include(Platform/UI/Resources.cmake)
target_link_libraries(ww3d2 PRIVATE
    ren_graphics
    ren_fonts
)
target_link_libraries(wwui PRIVATE ren_fonts)
target_link_libraries(ren_graphics PRIVATE Vendor::dxguid)
if(TARGET Microsoft::DirectX-Headers)
    target_link_libraries(ren_graphics PUBLIC Microsoft::DirectX-Headers)
endif()
target_include_directories(binkmovie PRIVATE "${PROJECT_SOURCE_DIR}/Code/WWAudio")

# Main executable.
ren_add_target(renegade WIN32)
set_target_properties(renegade PROPERTIES OUTPUT_NAME Renegade)

# Scripts is loaded at runtime; BandTest is linked statically.
add_dependencies(renegade scripts)
target_link_libraries(renegade PRIVATE
    ${REN_GAME_LIBRARIES}
    ${REN_CORE_LIBRARIES}
    bandtest
    Vendor::d3dx8
    Vendor::dxguid
    Vendor::dsound
    Vendor::Miles
)
target_link_libraries(renegade PRIVATE ${REN_GAME_PLATFORM_LIBRARIES})
