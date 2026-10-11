add_library(libbinkdec STATIC
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/avfft.c"
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/BinkAudio.cpp"
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/BinkDecoder.cpp"
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/BinkVideo.cpp"
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/BitReader.cpp"
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/dct.c"
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/dct32.c"
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/fft.c"
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/FileStream.cpp"
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/HuffmanVLC.cpp"
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/LogError.cpp"
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/mdct.c"
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/rdft.c"
    "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Src/Util.cpp")
add_library(Vendor::BinkDecoder ALIAS libbinkdec)
target_include_directories(libbinkdec PUBLIC "${PROJECT_SOURCE_DIR}/Vendors/LibBinkDec/Include")
target_compile_features(libbinkdec PRIVATE cxx_std_17)
target_compile_definitions(libbinkdec PRIVATE _CRT_SECURE_NO_WARNINGS)
