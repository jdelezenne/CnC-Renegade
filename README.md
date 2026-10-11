
# Command & Conquer Renegade

This repository includes source code for Command & Conquer Renegade. This release provides support to the [Steam Workshop](https://steamcommunity.com/workshop/browse/?appid=2229890) for the game.


## Dependencies

The game build requires:

- Local DirectX SDK headers for the original D3D8/D3DX8 interfaces (`Vendors/DirectX8/Include`, gitignored)
- SDL3, fetched by CMake from a pinned release (`Vendors/SDL3`)
- Bundled Bink decoder (`Vendors/LibBinkDec`, LGPL-2.1-or-later)
- OpenAL Soft 1.25.2 software mixer, fetched and built statically (`Vendors/OpenALSoft`)
- dr_wav/dr_mp3 decoders, fetched from a pinned revision (`Vendors/DrLibs`)
- Bundled GNU regex (`Vendors/Regex-0.12`)
- DirectXTex CPU texture helpers and DXC shader compiler, fetched from pinned releases

Windows and Linux builds need the original Direct3D 8 SDK headers for the
D3D8/D3DX8 compatibility layer; they do not link the original Direct3D or D3DX
runtime libraries. Each developer must provide a local legacy header set
containing the required D3D8/D3DX8 headers and copy its `Include` directory to
`Vendors/DirectX8/Include`. This local directory is gitignored. CMake reads that
fixed path, so no per-user DirectX CMake argument or environment variable is
needed. The required headers are from the DirectX 8.1 SDK (8.1b is also
suitable); Microsoft's June 2010 SDK does not include D3D8/D3DX8.


## Build system layout

Project-owned CMake configuration lives under `CMake/`: platform definitions
are in `CMake/Platforms/`, and dependency setup is in `CMake/Vendors/`.
`Vendors/` contains bundled sources and fetched-content directories; keep
project-specific vendor configuration out of those source folders.

Platform names should match across `CMake/Platforms/`, `Platform/`, preset
names, and documentation. Shared implementations belong in explicitly shared
folders such as `Platform/SDL/` or `Platform/POSIX/`. Windows and Linux are
currently supported; future targets such as macOS and iOS should have distinct,
matching platform entries even where they share implementation code.

## Compiling on Linux

Linux x64 builds use Clang, CMake presets, and Ninja Multi-Config. Use CMake 4.2
or newer, Clang with a C++23 standard library, Ninja, and pkg-config; both
`clang` and `clang++` must be on `PATH`. The LLVM 23 minimum documented for
Windows clang-cl does not apply to Linux. These instructions apply to an Ubuntu
terminal, including Ubuntu under WSL.

Install the SDL desktop, input, audio, media-discovery, and Vulkan development
packages on Ubuntu:

```sh
sudo apt install ninja-build pkg-config libx11-dev libxext-dev libxrandr-dev libxcursor-dev libxi-dev libxfixes-dev libxss-dev libxtst-dev libwayland-dev libxkbcommon-dev libasound2-dev libpulse-dev libudev-dev libblkid-dev libvulkan-dev
```

CMake fetches pinned SDL3, SDL3_ttf, SDL3_image, OpenAL Soft, audio decoders,
DirectXTex, DirectXMath, DirectX-Headers, and DXC dependencies. GNU regex and
the Bink decoder are bundled. The first configure requires network access.
GameSpy query reporting, CD-key authentication, and HTTP admin integration are
stubbed; the proprietary SDK is not included or required.

From the repository root, configure and build with:

```sh
cmake --preset linux-clang-x64
cmake --build --preset linux-clang-x64-debug
cmake --build --preset linux-clang-x64-release
```

Debug and Release share `Build/Linux-Clang-x64`; executables and
the matching Scripts library are placed under
`Binaries/Linux-Clang-x64/<config>`. Run the game with the owned game
installation as its working directory. Game data stays read-only; settings
and other user files go to SDL's per-user preferences folder.

### Linux port status

The Linux port is in progress. The following status and validation gates are
the project tracking record; update them as work is completed.

1. **Windows cleanup checkpoint — complete.** Preserve existing logging and
   assertion behavior; the checkpoint was closed after the requested MSVC
   Debug validation.
2. **Reproducible Linux builds — complete.** Linux Clang Debug/Release presets,
   dependency setup, and complete game/script targets are configured. The full
   Release executable and Scripts library have built successfully with Clang
   21 on Ubuntu 26.04.
3. **Application and script loading — complete.** Shared SDL startup, event
   handling, shutdown, process-instance handling, command-line parsing, and
   native Scripts loading are implemented. The executable and Scripts library
   linked and initialized; WSLg testing reached the menu and gameplay.
4. **Remaining game and UI blockers — in progress.** Shared platform
   implementations now cover many file, dialog, process, terminal, media,
   metadata, and network operations. Remaining work includes console/debug
   tools, server dialogs, executable metadata, and network-facing calls.
   Runtime coverage of movie-disc discovery/playback and later native changes
   remains incomplete. A previous full Linux build exposed portability errors
   in game sources; subsequent changes and the complete Release link addressed
   the reported issues.
5. **Single-player parity — in progress.** WSLg testing reached the menu,
   settings, loading, cinematic, and gameplay with graphics and audio. Still
   validate input locally, saves/loading, exit, case-sensitive asset paths,
   and a native Ubuntu system with a hardware Vulkan driver. The tested WSL
   Vulkan device exposed llvmpipe only, so it does not establish hardware
   performance parity.
6. **Linux networking — in progress.** Linux socket transport,
   nonblocking I/O, interface discovery, hostname resolution, and TCP endpoint
   lookup are implemented. LAN/NAT/server-control code is shared with Windows,
   with packet layouts and edge cases checked. Actual Windows/Linux LAN
   discovery, hosting/joining, and bandwidth-probe integration remain to be
   validated. Westwood Online remains a placeholder for a future provider.
7. **Repeatable Linux deliverable — not complete.** Finish launch settings,
   dependency deployment, and packaging, then validate a clean checkout/build
   and packaged launch on Ubuntu.

Runtime rendering requires a working Vulkan driver. WSL graphical testing
requires WSLg; native Ubuntu runtime validation and the listed platform parity
gates remain outstanding.

## Compiling on Windows

Use Visual Studio 2026 with Desktop development with C++ and ATL, CMake 4.2
or newer, and LLVM 23 or newer for clang-cl builds. Windows supports x86 and
x64. The configure presets are `windows-msvc-x86`, `windows-msvc-x64`,
`windows-clang-x86`, and `windows-clang-x64`. Each provides Debug and Release
build presets. MSVC uses the Visual Studio generator; clang-cl uses Ninja
Multi-Config and the MSVC runtime and Windows SDK.

```bat
cmake --preset windows-msvc-x64
cmake --build --preset windows-msvc-x64-debug
cmake --build --preset windows-msvc-x64-release
```

For MSVC x86:

```bat
cmake --preset windows-msvc-x86
cmake --build --preset windows-msvc-x86-debug
cmake --build --preset windows-msvc-x86-release
```

For clang-cl from a terminal, use an x64 Visual Studio developer shell with
LLVM 23 and Ninja on PATH. The x86 preset uses the `i686-pc-windows-msvc`
target and requires the matching x86 MSVC and Windows SDK libraries:

```bat
cmake --preset windows-clang-x64
cmake --build --preset windows-clang-x64-debug
cmake --build --preset windows-clang-x64-release
```

The x86 clang-cl presets use the same commands with `windows-clang-x86` in
place of `windows-clang-x64`.

Build trees are isolated under `Build/Windows-<toolchain>-<arch>`. Executables
and the matching Scripts DLL go to `Binaries/Windows-<toolchain>-<arch>/<config>`,
for example `Binaries/Windows-MSVC-x86/Release` or
`Binaries/Windows-MSVC-x64/Release`. Libraries remain in their build tree.
The game uses C++23 and the static MSVC runtime. MSVC 14.51 selects
`/std:c++23preview`; clang-cl uses its C++23 mode.

The local DirectX SDK headers are read from the fixed
`Vendors/DirectX8/Include` directory. GNU regex can be configured with
`-DREN_REGEX_ROOT=<path>` if needed; its default is `Vendors/Regex-0.12`.
GNU regex may use either `gnu_regex.c`/`gnu_regex.h` or `regex.c`/`regex.h`.

Westwood debugging remains enabled in Debug and disabled in Release. Configure
with `-DREN_ENABLE_WWDEBUG=OFF` to disable it in Debug as well. Existing logging
and assertion behavior is preserved. AVI recording is removed.

GameSpy query reporting, CD-key authentication, and HTTP admin integration are
stubbed because the EA source release does not include the proprietary SDK and
the official GameSpy-hosted service is shut down. Westwood Online is a separate
legacy service and likewise has no included provider.
DirectX and GNU regex remain required. Game audio uses a Miles API compatibility
shim in `Platform/SDL/Miles.cpp`, with SDL3 output and OpenAL Soft mixing, spatial
audio, and reverb. WAV, IMA ADPCM, and MP3 decoding use dr_wav and dr_mp3.
No Miles SDK, runtime DLL, or audio drivers are required.

Bink movies use the bundled libbinkdec decoder, the game's Direct3D 8 renderer,
and SDL3 PCM audio playback. No Bink SDK, `binkw32.dll`, or FFmpeg installation
is required. Keep the original `Data/Movies` files alongside the other game data.

SDL3 3.4.18 is fetched from its official release archive with a SHA-256 check
and built statically. The first configure requires network access. SDL owns
the main window, event pump, gameplay keyboard/mouse/joystick input, game timer,
and all audio output. Existing control bindings keep their original key IDs.

Retained native implementations live under `Platform/Windows/`: the Windows
entry point, single-instance handling, browser/IME message bridge, and the
engine's Direct3D 8 wrapper. The Direct3D 8 compatibility renderer lives under
`Platform/SDL/GPU` and uses SDL GPU with D3D12 or Vulkan. D3DX texture and math
helpers are source-built; the original D3DX8 binary library is not required.

To use the compiled binaries, you must own the game. The C&C Ultimate Collection is available for purchase on [EA App](https://www.ea.com/en-gb/games/command-and-conquer/command-and-conquer-the-ultimate-collection/buy/pc) or [Steam](https://store.steampowered.com/bundle/39394/Command__Conquer_The_Ultimate_Collection/).

### Renegade

Use the CMake commands above, or open this repository as a CMake project in
Visual Studio 2026 and select the MSVC architecture and Debug or Release. The game uses CMake directly;
its obsolete DSP/DSW build files have been removed.

The game still requires the original data files and other runtime DLLs from
an owned installation. BandTest is linked into the
executable. Build output includes the matching Scripts DLL. Run the executable
with your installed game folder as its working directory.

For VS Code, set `renegade.gameDirectory` in `.vscode/settings.json` to your
installation folder (currently `D:\EA Games\Renegade`). With the Microsoft
C/C++ and CMake Tools extensions installed, select a configure preset and its
Debug or Release build preset, then select `renegade` as the launch target.
F5 builds and launches the selected target using the installed game folder as
its working directory. No game files are copied.

Settings are stored in `Settings.ini` under SDL's per-user preferences folder,
`%APPDATA%\Electronic Arts\Renegade` on Windows. The game starts with defaults;
there is no import from the registry or an older installation. Saves, input
profiles, logs, caches, and downloads are written beneath this folder. The
installation folder is used only to read assets and runtime DLLs.

The original WOLAPI and WOLBrowser binaries are not loaded. Their client interfaces
are retained for a compatible replacement supplied as `OnlineServices.dll` and
`OnlineBrowser.dll` beside the executable, loaded without COM registration.
Until a replacement is available, Westwood Online is unavailable; single-player
and LAN remain supported.

### Free Dedicated Server
It’s possible to build the Windows version of the FDS (Free Dedicated Server) for Command & Conquer Renegade from the source code in this repository, just uncomment `#define FREEDEDICATEDSERVER` in [Code/Combat/specialbuilds.h](Code/Combat/specialbuilds.h) and perform a “Rebuild All” action on the Release config.


## Contributing

This repository will not be accepting contributions (pull requests, issues, etc). If you wish to create changes to the source code and encourage collaboration, please create a fork of the repository under your GitHub user/organization space.


## Support

This repository is for preservation purposes only and is archived without support. 


## License

This repository and its contents are licensed under the GPL v3 license, with additional terms applied. Please see [LICENSE.md](LICENSE.md) for details.
