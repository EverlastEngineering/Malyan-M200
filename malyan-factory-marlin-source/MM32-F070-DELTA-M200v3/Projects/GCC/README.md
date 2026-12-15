# GNU Arm Embedded build

This project adds a free GNU Arm Embedded GCC build alongside the existing IAR project. It uses the IAR project's source set and compiler defines; it does not change the bootloader or the IAR project.

## Target caveat

The checked-in IAR project selects an STM32F072CB and builds with `STM32F072` and `USE_STM32072B_EVAL`. This GCC target intentionally mirrors those settings and the existing IAR memory map. The printer described by the project may instead contain an STM32F070. This build has not been validated as an F070-specific target; do not treat the matching F072 project settings as confirmation that an F072 image is appropriate for every board.

The linker keeps the application at `0x08002000`, preserves the fixed metadata addresses, and excludes the final 1 KiB flash page at `0x0801FC00` used as EEPROM. `firmware.bin` is a raw application image beginning at the application vector table. Use the existing bootloader/update procedure; do not program this image at `0x08000000` or overwrite the bootloader.

## Requirements

- GNU Arm Embedded Toolchain (`arm-none-eabi-gcc`, `arm-none-eabi-g++`, `arm-none-eabi-objcopy`, and `arm-none-eabi-size`)
- CMake 3.20 or newer
- Ninja

On Windows, the GNU Arm toolchain and Ninja are available through WinGet:

```powershell
winget install --id Arm.GnuArmEmbeddedToolchain --exact
winget install --id Ninja-build.Ninja --exact
```

Install CMake separately if it is not already available, then open a new terminal so the installed tools are on `PATH`.

## Build

From the repository root in PowerShell:

```powershell
$toolchain = (Resolve-Path 'malyan-factory-marlin-source/MM32-F070-DELTA-M200v3/Projects/GCC/arm-none-eabi-toolchain.cmake').Path
cmake -S malyan-factory-marlin-source/MM32-F070-DELTA-M200v3/Projects/GCC -B build/malyan-gcc -G Ninja "-DCMAKE_TOOLCHAIN_FILE=$toolchain"
cmake --build build/malyan-gcc
```

The build produces `firmware.elf`, `firmware.bin`, and `firmware.map` in `build/malyan-gcc`.
