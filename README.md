# Plants vs. Zombies · BlackEngine 模板

用纯 [Wang](https://github.com/neko233-com/wang) 与 [BlackEngine](https://github.com/neko233-com/BlackEngine) 复刻的《植物大战僵尸》风格塔防模板。角色、动画帧、卡牌、背景与界面素材全部来自原版 [pypvz](https://github.com/wszqkzqk/pypvz) 仓库（commit `c88a018`），没有重绘或替换美术。

## 运行

准备 PowerShell 7.7+、本机 Wang 编译器和同级目录的 `BlackEngine`。首次运行会核验 `window/wang.lock` 中锁定的 `wang-gui v0.4.0`：

```powershell
pwsh -NoProfile -File ./run.ps1 -Mode play -Prepare
```

以后直接：

```powershell
pwsh -NoProfile -File ./run.ps1 -Mode play
```

原版游戏窗口为 800×600。模板保持相同分辨率与 50 Hz（20 ms/tick）固定模拟；窗口被拉伸时等比适配并换算鼠标坐标。

## 操作

| 操作 | 说明 |
| --- | --- |
| 鼠标左键 | 点击菜单、选卡、收集阳光、放置植物 |
| 鼠标右键 | 取消当前选中的植物或铲子 |
| 拖拽/选中卡片后点击草地 | 放置植物 |
| 铲子按钮 | 点击后选择要铲除的植物 |
| Esc | 游戏中暂停/继续，菜单中退出 |
| P / 空格 | 暂停/继续 |
| R | 重新选择当前关卡 |

支持冒险模式 13 关、白天/夜晚/泳池/浓雾、小游戏选卡、13 种僵尸（路障、铁桶、读报、铁门、橄榄球、撑杆跳、冰车、鸭子泳圈、潜水等）与完整植物卡池。音量按钮目前只维护界面数值，尚未接入音频播放。

## 语言

默认读取系统 UI 语言：

- `zh*` 简体中文、`zh-TW/HK/MO` 繁体中文、其他语言回退英文。
- 可用 `--lang <locale>` 显式覆盖，例如 `pwsh -NoProfile -File ./run.ps1 -Mode play -Language zh-TW`。
- 字形来自 `assets/type/DroidSansFallback.ttf`，由 `tools/BakeType.wang` 烘焙到 `assets/type/Garden.*`。

## 验证

```powershell
pwsh -NoProfile -File ./run.ps1 -Mode verify
pwsh -NoProfile -File ./run.ps1 -Mode shots  -Language zh-CN
pwsh -NoProfile -File ./run.ps1 -Mode smoke  -Language zh-CN
pwsh -NoProfile -File ./run.ps1 -Mode soak
```

- `verify`：工程/场景校验、VM 与 native 单元测试、离线与窗口 AOT 构建。
- `shots`：离线绘制并回读 `build/shots/01-Menu.png` 到 `07-Pool.png`。
- `smoke`：创建 800×600 OpenGL 窗口，播放 2200 tick 演示，读出 GPU 纹理并与软件画布逐字节核对，输出 `window/build/shots/PlantsVsZombiesGPU.png`。
- `soak`：13 个关卡各跑 3000 tick 并绘制检查。

当前实测结果与未验证项见 [docs/Verification.md](docs/Verification.md)。

## 目录

- `src/World.wang`：确定性 50 Hz 模拟。
- `src/Data.wang`：植物/僵尸数值、关卡与裁剪表。
- `src/Controls.wang`：场景状态机、鼠标/键盘输入、选卡与种植。
- `src/Draw.wang`：使用原版素材绘制全部场景。
- `src/Ink.wang`：800×600 RGBA 软件画布、缩放绘制与烘焙字形渲染。
- `src/Art.wang`：PNG 懒加载缓存与帧表。
- `src/Locale.wang`：简中/繁中/英文文案。
- `window/src/`：wang-gui OpenGL 窗口、1:1 视口与固定 50 Hz 时钟。
- `assets/art/`：原版 pypvz 素材（目录与帧文件名保留原命名，规范化首字母大写）。
- `tests/`、`window/tests/`：无窗口测试。
