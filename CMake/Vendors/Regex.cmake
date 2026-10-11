if(DEFINED ENV{REN_REGEX_ROOT})
    set(default_regex_root "$ENV{REN_REGEX_ROOT}")
else()
    set(default_regex_root "${PROJECT_SOURCE_DIR}/Vendors/Regex-0.12")
endif()
set(REN_REGEX_ROOT "${default_regex_root}" CACHE PATH "Root of the GNU regex source")

find_file(REN_REGEX_SOURCE
    NAMES gnu_regex.c regex.c
    PATHS "${REN_REGEX_ROOT}"
    NO_DEFAULT_PATH)
find_path(REN_REGEX_INCLUDE_DIR
    NAMES gnu_regex.h regex.h
    PATHS "${REN_REGEX_ROOT}"
    NO_DEFAULT_PATH)

set(missing_regex_files)
if(NOT REN_REGEX_SOURCE)
    list(APPEND missing_regex_files "C source (gnu_regex.c or regex.c)")
endif()
if(NOT REN_REGEX_INCLUDE_DIR)
    list(APPEND missing_regex_files "include directory (gnu_regex.h or regex.h)")
endif()
if(missing_regex_files)
    list(JOIN missing_regex_files ", " missing_regex_files_list)
    message(FATAL_ERROR
        "GNU regex dependency not found under '${REN_REGEX_ROOT}': ${missing_regex_files_list}.\n"
        "Set REN_REGEX_ROOT to the GNU regex source directory.")
endif()
