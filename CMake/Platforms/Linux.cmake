if(NOT CMAKE_SIZEOF_VOID_P EQUAL 8)
    message(FATAL_ERROR "Renegade supports only 64-bit Linux builds.")
endif()
if(NOT CMAKE_SYSTEM_PROCESSOR MATCHES "^(x86_64|AMD64|amd64)$")
    message(FATAL_ERROR "The current Linux preset supports x64 only (target: ${CMAKE_SYSTEM_PROCESSOR}).")
endif()

set(CMAKE_CONFIGURATION_TYPES "Debug;Release" CACHE STRING "Build configurations" FORCE)
set(CMAKE_POSITION_INDEPENDENT_CODE ON)
set(REN_TARGET_ARCH x64)
set(REN_PLATFORM_WINDOWS FALSE)

find_package(PkgConfig REQUIRED)
pkg_check_modules(BLKID REQUIRED IMPORTED_TARGET blkid)
find_package(Threads REQUIRED)

set(REN_PLATFORM_SOURCES
    "${PROJECT_SOURCE_DIR}/Platform/Linux/Media.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/SDL/Debug.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/SDL/Text.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Linux/SystemInfo.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/POSIX/Calendar.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Linux/Network.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/SDL/UISettings.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/POSIX/Terminal.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Linux/Process.cpp")
set(REN_WWLIB_PLATFORM_SOURCES
    "${PROJECT_SOURCE_DIR}/Platform/POSIX/Thread.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/Linux/Random.cpp")
set(REN_RENEGADE_PLATFORM_SOURCES
    "${PROJECT_SOURCE_DIR}/Platform/POSIX/Application.cpp"
    "${PROJECT_SOURCE_DIR}/Platform/POSIX/SingleInstance.cpp")
set(REN_WWUTIL_PLATFORM_SOURCES "${PROJECT_SOURCE_DIR}/Platform/POSIX/StackDump.cpp")
set(REN_BANDTEST_SOURCES "${PROJECT_SOURCE_DIR}/Platform/Network/Bandwidth.cpp")
set(REN_PLATFORM_FILES_SOURCE "${PROJECT_SOURCE_DIR}/Platform/POSIX/Files.cpp")
set(REN_PLATFORM_SYNCHRONIZATION_SOURCE "${PROJECT_SOURCE_DIR}/Platform/POSIX/Synchronization.cpp")
set(REN_PLATFORM_THREAD_ID_SOURCE "${PROJECT_SOURCE_DIR}/Platform/POSIX/ThreadId.cpp")
set(REN_PLATFORM_LIBRARIES PkgConfig::BLKID)
set(REN_SYNC_LIBRARIES Threads::Threads)
set(REN_SCRIPT_PLATFORM_LIBRARIES)
set(REN_BANDTEST_PLATFORM_LIBRARIES)
set(REN_GAME_PLATFORM_LIBRARIES)
set(REN_DXGUID_LIBRARIES)
set(REN_DSOUND_LIBRARIES)
set(REN_GAME_GUI_EXECUTABLE OFF)
set(REN_PLATFORM_COMPILE_DEFINITIONS)
set(REN_D3D8_PLATFORM_SOURCES "${PROJECT_SOURCE_DIR}/Platform/Graphics/D3D8Guids.cpp")
set(REN_D3DX_PLATFORM_SOURCES)
