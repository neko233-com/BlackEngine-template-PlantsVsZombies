# BlackEngine-template-PlantsVsZombies 开发约定

## 角色、画面与 UI

- 参考项目为 [wszqkzqk/pypvz](https://github.com/wszqkzqk/pypvz)。使用 BlackEngine 和 Wang 实现。
- **必须以用户上传的原版素材为准，复刻素材对应的原版角色、画面和 UI。** 保留角色造型、动画帧、场景构图、配色、控件布局及交互状态。
- 缺少对应源文件时，列出缺失项并暂停相关制作，请用户上传。仓库链接仅作参考。不得擅自重画、改成像素风、替换角色或另创主题。
- 验收时逐项对照用户上传的素材与实机回读。未核实的部分明确标注，不宣称已还原。

## 显示与语言

- 原版 pypvz 目标分辨率为 800×600。本模板保持原生 800×600 画布、50 Hz 固定模拟与 1:1 输入映射；窗口尺寸变化时等比适配并同步换算输入坐标，保留用户显式选择的尺寸。
- 游戏默认跟随系统 UI 语言，玩家手动设置优先。窗口标题、菜单、提示及结算界面均须本地化。

## 验证入口

- `pwsh -NoProfile -File ./run.ps1 -Mode verify`：工程检查、VM/native 测试与 AOT 构建。
- `pwsh -NoProfile -File ./run.ps1 -Mode shots`：生成并回读 800×600 截图。
- `pwsh -NoProfile -File ./run.ps1 -Mode smoke`：启动 OpenGL 窗口、读取 GPU 纹理并核对软件画布。
- 现状与未验证项见 `docs/Verification.md`。
