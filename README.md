# 09_WiFi_CAMERA — ESP32-S3 WiFi 摄像头推流

基于正点原子 ESP32-S3 开发板的 WiFi 摄像头项目。ESP32-S3 采集 OV 系列摄像头图像，以 JPEG 格式通过 TCP Socket 实时推流至 PC，PC 端用 Python + OpenCV 解码显示，并叠加实时帧率。

## 效果演示

![WiFi摄像头推流演示](演示图.png)

## 系统架构

```
ESP32-S3
  ├── OV摄像头（DVP接口）采集 VGA JPEG 帧
  ├── WiFi STA 连接路由器
  └── TCP Client → 推流至 PC（端口 8080）

PC（server.py）
  ├── TCP Server 监听端口 8080
  ├── 接收线程：持续收帧，只保留最新帧（丢弃积压旧帧）
  └── 主线程：OpenCV 解码 + 实时显示 + FPS 统计
```

## 硬件引脚

| 信号 | GPIO |
|------|------|
| VSYNC | IO47 |
| HREF | IO48 |
| PCLK | IO45 |
| SIOD（SDA） | IO39 |
| SIOC（SCL） | IO38 |
| D0 ~ D7 | IO4/5/6/7/15/16/17/18 |
| PWDN | XL9555 扩展 IO4 |
| RESET | XL9555 扩展 IO5 |
| LED | IO1 |

- **摄像头格式**：JPEG，VGA（640×480）
- **JPEG 质量**：15（0-63，值越小质量越高）
- **XCLK**：24MHz
- **帧缓冲**：PSRAM 双缓冲，CAMERA_GRAB_LATEST

## 项目结构

```
09_WiFi_CAMERA/
├── main/
│   ├── main.c                  # 摄像头初始化 + WiFi + 任务入口
│   └── APP/
│       ├── lwip_demo.c/h       # TCP Client，推送 JPEG 帧至 PC
│       └── wifi_config.c/h     # WiFi STA 连接配置
├── components/
│   └── BSP/                    # 板级驱动（LED/SPI/IIC/LCD/XL9555）
├── managed_components/
│   └── espressif__esp32-camera # 官方摄像头驱动组件
├── server.py                   # PC 端接收显示脚本
├── sdkconfig                   # ESP-IDF 工程配置
└── CMakeLists.txt
```

## 快速开始

**1. 修改 WiFi 和目标 IP**

编辑 `main/APP/wifi_config.c`：
```c
#define DEFAULT_SSID   "你的WiFi名称"
#define DEFAULT_PWD    "你的WiFi密码"
```

编辑 `main/APP/lwip_demo.c`：
```c
#define IP_ADDR   "192.168.x.x"   // PC 的局域网 IP
```

**2. 编译烧录**
```bash
idf.py build
idf.py flash monitor
```

**3. 运行 PC 端接收脚本**
```bash
pip install opencv-python numpy
python server.py
```

PC 端弹出窗口实时显示摄像头画面，左上角显示 FPS，按 `q` 退出。

## 环境要求

- ESP-IDF v5.x
- 正点原子 ESP32-S3 开发板 + OV 摄像头模块
- Python 3.x + opencv-python + numpy（PC 端）

## 作者

kuimu / 正点原子