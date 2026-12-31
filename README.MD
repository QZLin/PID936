# Firmware of PID936

https://oshwhub.com/fc22b3a259/pid936

| MCU  | CH32x033F8p6 |
| ---- | ------------ |
| Arch | RiscV        |
| RTOS | FreeRTOS     |

## Build

- Install CMake and the WCH-modified RISC-V GCC toolchain (MounRiver Studio includes it):

  https://www.mounriver.com/download

  The compiler must support the WCH `xw` extension used by this project.

- Configure and build:

  ```sh
  cmake -S . -B build
  cmake --build build --parallel 2
  ```

GitHub Actions runs this build for pushes and pull requests and uploads the firmware artifacts.

## Flash

- USB ISP Flash
- Mounriver IDE
- wlink