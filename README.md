# 潮汐花园 · Tidewatch

守住灯塔前的四条浮桥。开局有 200 颗珍珠，可以先布防再开战。机械蟹会从右侧登陆，每漏过一只掉一颗心。三颗心用完就输，撑过三波就赢。

![第三波实战，冰晶花减速重甲蟹，右侧玄武岩盾挡住前锋](docs/Tidewatch.png)

## 在桌面运行

需要 PowerShell 7.7+、Git、本机 [Wang](https://github.com/neko233-com/wang) 编译器和 OpenGL 桌面。把本项目和 [BlackEngine](https://github.com/neko233-com/BlackEngine) 放在同一父目录。编译器可放在同级 `wang/target/release/` 下，也可以将 `WANG_EXE` 设为本机可执行文件的绝对路径。

在本项目根目录运行。首次启动加 `-Prepare`，按 [wang.lock](window/wang.lock) 获取并校验 wang-gui v0.4.0。

```powershell
pwsh -NoProfile -File ./run.ps1 -Prepare
```

以后用 `pwsh -NoProfile -File ./run.ps1`。默认打开 1280×720 窗口，运行期限为 1800 秒，长时间游玩可加 `-Seconds 7200`。

## 第一次防守

先在最上路第一格放采珠贝，在第一、三、四路第二格各放一座珊瑚弩。点击 **START** 后，攒够 50 颗珍珠就给第二路补弩。第二波开始会遇到重甲蟹，把冰晶花放在弩塔前面。敌人太近时，先在它前方的空格放盾。

点击上方图标或按数字键选工具，再点击草地。当前工具可以连续使用。每 3 秒自然获得 10 颗珍珠，每击退一只机械蟹再得 5 颗。

| 按键 | 工具 | 珍珠 | 作用 |
| --- | --- | ---: | --- |
| 1 | 珊瑚弩 | 50 | 同路射击，每秒 3 点伤害 |
| 2 | 采珠贝 | 40 | 每 5 秒产出 10 颗珍珠 |
| 3 | 冰晶花 | 70 | 每 1.5 秒射击，命中减速一半，持续 2 秒 |
| 4 | 玄武岩盾 | 30 | 36 点生命，阻挡同路敌人 |
| 5 | 回收锚 | 0 | 拆除防御物，返还一半造价 |

空格开始、暂停或继续。**P** 切换暂停，**R** 随时重开，**Esc** 退出。结算后可点击 **REPLAY** 返回布防阶段。

## 修改和验证

- [World.wang](src/World.wang) 管理 30 Hz 整数模拟、资源、波次和碰撞。[Route.wang](src/Route.wang) 是一条可重放的满血通关路线。
- [main.scene](assets/main.scene) 通过 [资产图](assets/game.graph.json) 的 main 组加载。前四个节点对应四路，修改大写 RRGGBB 可调草地颜色。运行时检查 4×8 布局，改变行列数还需要同步修改模拟和输入。
- [Controls.wang](src/Controls.wang) 使用 BE Event 判断点击。[Game.wang](src/Game.wang) 使用 BE Bmath 插值弹丸位置。[Sprites.wang](src/Sprites.wang) 和 [Reef.wang](src/Reef.wang) 用 Wang 绘制精灵、灯塔和海面。
- [window](window/src/main.wang) 是交互入口。[src/main.wang](src/main.wang) 是离线验证入口。

```powershell
pwsh -NoProfile -File ./run.ps1 -Mode verify -Prepare
pwsh -NoProfile -File ./run.ps1 -Mode shots
pwsh -NoProfile -File ./run.ps1 -Mode smoke
```

`verify` 无窗口检查工程图、所有权、VM 与 native 用例，构建本机程序并连续运行 120 局。`shots` 输出离线画面。`smoke` 打开原生窗口，加速回放到胜利，在第 2284 tick 回读 OpenGL 帧。两份 PNG 均写入 `build/shots/`。详见[实测记录](docs/Verification.md)。

## 参考

本项目参考 [pypvz 的功能说明](https://github.com/wszqkzqk/pypvz) 中的分路布防、回收和波次机制。潮汐花园有独立设计的角色、关卡、数值与像素画，未引入该项目的代码、原作素材或 Python 运行时。
