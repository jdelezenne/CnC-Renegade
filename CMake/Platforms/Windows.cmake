if(CMAKE_SIZEOF_VOID_P EQUAL 8)
    if(CMAKE_GENERATOR_PLATFORM AND NOT CMAKE_GENERATOR_PLATFORM STREQUAL "x64")
        message(FATAL_ERROR "The selected Windows generator platform does not match the x64 compiler.")
    endif()
    set(REN_TARGET_ARCH x64)
elseif(CMAKE_SIZEOF_VOID_P EQUAL 4)
    if(CMAKE_GENERATOR_PLATFORM
        AND NOT CMAKE_GENERATOR_PLATFORM STREQUAL "Win32"
        AND NOT CMAKE_GENERATOR_PLATFORM STREQUAL "x86")
        message(FATAL_ERROR "The selected Windows generator platform does not match the x86 compiler.")
    endif()
    set(REN_TARGET_ARCH x86)
else()
    message(FATAL_ERROR "Renegade supports 32-bit x86 and 64-bit x64 Windows builds.")
endif()
if(NOT MSVC OR (CMAKE_CXX_COMPILER_ID STREQUAL "MSVC" AND MSVC_VERSION LESS 1950))
    message(FATAL_ERROR "Renegade requires Visual Studio 2026 or newer.")
endif()
if(CMAKE_CXX_COMPILER_ID STREQUAL "Clang" AND CMAKE_CXX_COMPILER_VERSION VERSION_LESS 23)
    message(FATAL_ERROR "clang-cl requires LLVM 23 or newer. LLVM 22 miscompiles polymorphic array deletion.")
endif()

enable_language(RC)
set(CMAKE_CONFIGURATION_TYPES "Debug;Release" CACHE STRING "Build configurations" FORCE)
set(REN_PLATFORM_WINDOWS TRUE)

set(REN_PLATFORM_SOURCES
    "${PROJECT_SOURCE_DIR}/Platform/Windows/Media.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/NativeWindow.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/Debug.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/Assertion.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/Text.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/SystemInfo.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/Calendar.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/Network.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/UISettings.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/Terminal.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/Process.cpp")
set(REN_WWLIB_PLATFORM_SOURCES
    "${PROJECT_SOURCE_DIR}/Platform/Windows/Thread.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/CPUClock.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/ResourceFile.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/Globals.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/WindowsMessages.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/Random.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/Executable.cpp")
set(REN_RENEGADE_PLATFORM_SOURCES
    "${PROJECT_SOURCE_DIR}/Platform/Windows/Application.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Windows/SingleInstance.cpp"
    "${PROJECT_SOURCE_DIR}/Code/Commando/chat.rc")
set(REN_WWUTIL_PLATFORM_SOURCES "${PROJECT_SOURCE_DIR}/Platform/Windows/StackDump.cpp")
set(REN_BANDTEST_SOURCES "${PROJECT_SOURCE_DIR}/Code/BandTest/BandTest.cpp")
set(REN_PLATFORM_FILES_SOURCE "${PROJECT_SOURCE_DIR}/Platform/Windows/Files.cpp")
set(REN_PLATFORM_SYNCHRONIZATION_SOURCE "${PROJECT_SOURCE_DIR}/Platform/Windows/Synchronization.cpp")
set(REN_PLATFORM_THREAD_ID_SOURCE "${PROJECT_SOURCE_DIR}/Platform/Windows/ThreadId.cpp")
set(REN_PLATFORM_LIBRARIES iphlpapi)
set(REN_SYNC_LIBRARIES)
set(REN_SCRIPT_PLATFORM_LIBRARIES
    kernel32 user32 gdi32 winspool comdlg32 advapi32 shell32 ole32 oleaut32 uuid odbc32 odbccp32)
set(REN_BANDTEST_PLATFORM_LIBRARIES kernel32 ws2_32 winmm)
set(REN_GAME_PLATFORM_LIBRARIES
    dbghelp kernel32 user32 gdi32 winspool comdlg32 advapi32 shell32 ole32 oleaut32 uuid winmm wsock32 version)
set(REN_DXGUID_LIBRARIES dxguid)
set(REN_DSOUND_LIBRARIES dsound)
set(REN_GAME_GUI_EXECUTABLE ON)
set(REN_PLATFORM_COMPILE_DEFINITIONS
    _CRT_SECURE_NO_WARNINGS _CRT_NONSTDC_NO_WARNINGS
    WINVER=0x0A00 _WIN32_WINNT=0x0A00)
set(REN_D3D8_PLATFORM_SOURCES)
set(REN_D3DX_PLATFORM_SOURCES "${PROJECT_SOURCE_DIR}/Platform/Windows/GraphicsErrors.cpp")
