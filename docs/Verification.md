# 本机实测记录

2026-12-22，macOS，Apple M4，PowerShell 7.7，Wang 本机编译器，wang-gui v0.4.0。

| 项目 | 实测结果 |
| --- | --- |
| 工程入口 | BE project-graph 和 read-scene 通过，main 组指向 assets/main.scene |
| 编译 | 离线和窗口入口的严格所有权检查与 native AOT 构建通过 |
| 增量回归 | [战斗](../tests/World.test.wang) 8 项、[操作](../tests/Controls.test.wang) 3 项、[窗口换算](../window/tests/Viewport.test.wang) 2 项，VM 与 native 各 13 项通过 |
| 通关回放 | 2801 tick，36 击退，3 心，VM 和 native 终局哈希均为 649863896 |
| 连续对局 | 120 局共 168930 tick，40 胜、80 负。交替运行通关、空盘和密集点击，验证重开、暂停与终局冻结 |
| 公开引擎兼容性 | 隔离提取 [BE f7f5921](https://github.com/neko233-com/BlackEngine/tree/f7f5921b009b75d4db1f488cc7e2609e14a21ae6) 所用脚本和 Wang 模块，两个入口通过检查与构建，120 局结果一致 |
| 原生窗口 | 本地 BE 工作区，OpenGL 客户区 1280×720，141 个加速回放帧，满血胜利 |
| 画面 | [第 2284 tick](Tidewatch.png) 的 921600 个像素均非黑。离线 PNG 解码回读通过，与 GPU 回读 PNG 的 SHA-256 相同 |

PNG SHA-256 为 `96B94598D37020DAB249098E90D1926B1B5C615FC1E75B85EB627D173BCE958A`。逻辑画布为 640×360，HD 使用两倍整数缩放。

测试使用脚本输入和进程内模拟。未验收实体键鼠、显示器实际呈现、Windows 或 Linux。公开引擎兼容性检查复用了已核验的本地 GUI 缓存，未测试空缓存下载。
