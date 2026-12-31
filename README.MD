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

## 使用方法

### 上电与按键

- 上电后加热默认关闭，目标值为 `1500`。`th` 是 ADC 原始计数（范围 `0–4095`）；按键以 `100` 为步长调整目标值（最大 `4000`），设置不会保存到掉电存储。
- HC165 按键为低电平有效：

  | 按键 | 功能 |
  | ---- | ---- |
  | `PWR` | 开关加热 |
  | `ADD` / `SUB` | 目标值加 / 减 `100` |
  | `RST` | 将目标值恢复为 `1500`（不是 MCU 复位） |
  | `DBG` | 输出当前 `TH`、每秒过零计数 `X0` 和目标值 `T` |
  | `DBG` + `RST` | 播放 LED 测试动画 |
  | `DBG` + `PWR` | 加热已启用时手动触发一次 |
  | `DBG` + `ADD` / `SUB` | 手动增加 / 减少触发周期（范围 `1–99`） |

- 控制器按 1 ms 周期根据 ADC 读数和目标值调节触发周期。传感器读数为 `4095` 时会关闭加热并点亮警告灯。

### UART 命令

使用 USART2（PA2 为 TX、PA3 为 RX），串口配置为 `115200 8N1`。发送一行命令后等待 `>>>` 提示符：

| 命令 | 功能 |
| ---- | ---- |
| `help` | 列出命令名称 |
| `ver` | 显示固件版本和日期 |
| `get th` | 查询 ADC 原始读数 |
| `get dst` | 查询目标值 |
| `get period` | 查询当前触发周期 |
| `get x0` | 查询每秒过零计数 |
| `echo <文字>` | 回显文字 |
| `set <键> <值>` | 当前仅解析并回显键和值，不会修改运行参数 |

命令以回车或换行结束；过长或溢出的输入会被拒绝。

## Flash

- USB ISP Flash
- Mounriver IDE
- wlink