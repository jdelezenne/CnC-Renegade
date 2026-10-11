set(REN_DIRECTX_INCLUDE_DIR "${PROJECT_SOURCE_DIR}/Vendors/DirectX8/Include")
set(directx8_generated_include_dir "${CMAKE_BINARY_DIR}/Generated/DirectX8")
file(MAKE_DIRECTORY "${directx8_generated_include_dir}")

set(directx8_headers
    d3d8.h
    d3d8caps.h
    d3d8types.h
    d3dx8.h
    d3dx8core.h
    d3dx8effect.h
    d3dx8math.h
    d3dx8math.inl
    d3dx8mesh.h
    d3dx8shape.h
    d3dx8tex.h
    dxfile.h
)
foreach(filename IN LISTS directx8_headers)
    set(header "${REN_DIRECTX_INCLUDE_DIR}/${filename}")
    if(WIN32)
        configure_file(
            "${header}"
            "${directx8_generated_include_dir}/${filename}"
            COPYONLY
        )
    else()
        file(READ "${header}" contents)
        string(ASCII 26 dos_eof)
        string(REPLACE "${dos_eof}" "" contents "${contents}")
        string(REPLACE "#include <objbase.h>" "#include \"Platform/Graphics/Types.h\"" contents "${contents}")
        string(REPLACE "#include <windows.h>" "" contents "${contents}")
        string(REPLACE "defined( _WIN32 ) && !defined( _NO_COM)" "!defined( _NO_COM)" contents "${contents}")
        string(REPLACE "PALETTEENTRY" "Platform::GraphicsPaletteEntry" contents "${contents}")
        string(REPLACE "HWND" "Platform::GraphicsWindowHandle" contents "${contents}")
        file(CONFIGURE
            OUTPUT "${directx8_generated_include_dir}/${filename}"
            CONTENT "${contents}"
            @ONLY
        )
    endif()
endforeach()

add_library(Vendor::DirectX8 INTERFACE IMPORTED GLOBAL)
set_property(
    TARGET Vendor::DirectX8
    PROPERTY INTERFACE_INCLUDE_DIRECTORIES "${directx8_generated_include_dir}"
)

add_library(Vendor::dxguid INTERFACE IMPORTED GLOBAL)
set_property(
    TARGET Vendor::dxguid
    PROPERTY INTERFACE_LINK_LIBRARIES "${REN_DXGUID_LIBRARIES}"
)

add_library(Vendor::dsound INTERFACE IMPORTED GLOBAL)
set_property(
    TARGET Vendor::dsound
    PROPERTY INTERFACE_LINK_LIBRARIES "${REN_DSOUND_LIBRARIES}"
)
