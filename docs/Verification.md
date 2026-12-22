# 验证记录

日期：2026-12-23（macOS 宿主，Apple M4，wang-gui v0.4.0）。

## 已实测

- `pwsh -NoProfile -File ./run.ps1 -Mode verify`：工程图/场景校验、全部无窗口测试（VM 与 native）、离线与窗口 AOT 构建通过。
- `tests/World.test.wang`：8 项通过（VM + native）。覆盖 13 关建波、放置/铲除规则、向日葵与天降阳光、豌豆击杀、泳池睡莲、夜间墓碑、睡觉蘑菇/咖啡豆、终局冻结。
- `tests/Controls.test.wang`：4 项通过（VM + native）。覆盖菜单→帮助/选项/选卡、选满 10 卡开战、种植与铲子拖拽、暂停冻结与恢复、失败后重选。
- `tests/Locale.test.wang`：4 项通过（VM + native）。覆盖系统语言解析、回退、50 条文案三语覆盖与字形宽度。
- `tests/Presentation.test.wang`：6 项通过（VM + native）。覆盖历史主题素材已删除、原版 PNG 解码尺寸、全部卡牌、僵尸动画目录、阳光绘制、800×600 画布输出。
- `window/tests/Viewport.test.wang`：2 项通过（VM + native）。覆盖 800×600 1:1 映射、等比适配和 50 Hz 时钟累计。
- `pwsh -NoProfile -File ./run.ps1 -Mode shots -Language zh-CN`：输出并回读 `build/shots/01-Menu.png` 至 `07-Pool.png`，每张非黑像素约 27.6 万–48 万、alpha 全 255、重复绘制 CRC 一致。
- `pwsh -NoProfile -File ./run.ps1 -Mode soak`：13 个关卡各模拟 3000 tick 并绘制，确定性命中 `hash` 稳定，结果见命令输出。
- `pwsh -NoProfile -File ./run.ps1 -Mode smoke -Language zh-CN`：真实 OpenGL 800×600 窗口启动成功，GPU 读回纹理 1920000 字节与软件画布逐字节一致；稳定帧平均 `draw≈3.8 ms`、整帧 `≈8.2 ms`（不含 20 ms 节流休眠）。`window/build/shots/PlantsVsZombiesGPU.png` 已落盘。
- 鼠标输入：`window/src/main.wang --trace` 实机记录到 macOS 的 `key=513/514/516/512` 与 hover 坐标；点击菜单→帮助→返回、选卡 10 张→开战、放置植物均可用。拖拽时 `key=512` 坐标更新已接入 `Pointer(...,false,false)`，修复拖拽期间预览不跟随的问题。

## 性能改动

- 背景与主菜单使用整行字节复制（`Canvas.BlitOpaqueCrop`），替代 800×600 逐像素混合。
- 1:1 精灵绘制跳过逐像素缩放除法与重复行计算；`alpha=255` 分支避免二次除法。
- 烘焙字形采样改为定点步进，去掉逐像素整数除法。
- 实测 30 帧窗口冒烟：稳态平均 `draw=3.8 ms`，整帧 `8.2 ms`，主循环以 20 ms 周期节流（上限 50 FPS，与 50 Hz 模拟一致）。

## 已知限制 / 未验证

- 未接入 pypvz 音频文件，音量按钮仅维护 UI 数值；需后续 Wang 音频解码/播放接入。
- 未在 Windows、Linux、实体键盘/鼠标、真实多显示器缩放环境实测。
- 未执行真实用户手动完整通关；13 关当前只验证 3000 tick 模拟与绘制。
- 部分非中文界面在原版中文位图上叠加本地化文字条（英文/繁体），视觉精细度未逐像素对照原版。
- `window/wang.lock` 指向外部 `wang-gui v0.4.0`；新机器需 `-Prepare` 或已有对应缓存。
