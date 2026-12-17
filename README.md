# 冬季战场：极地潜兵 DLC（Dong's MC Warfare: Polardivers DLC）

> **当前版本**：`Alpha 1.9`（Git Tag：`alpha-1.9`）
> **适配 Minecraft 版本**：Java Edition `1.21.11`
> **适配冬季战场本体版本**：[**冬季战场（Dong's MC Warfare）v1.0.7.1-1213**](https://github.com/CEPT9857/Dong-s-MC-Warfare)（兼容最新 `djzc555` 大型目标射线与防化服系统）

本仓库为《冬季战场》打造的《地狱潜兵》主题玩法拓展数据包（DLC）。自 `alpha-1.9` 起，主分支 `main` 根目录直接即为可运行的 Minecraft 数据包源码（包含 `pack.mcmeta` 与 `data/`），不再采用多层“快照文件夹”管理。

---

## 仓库目录结构（`main` 分支）

```text
.
├── pack.mcmeta          # Minecraft 1.21.11 数据包清单（根目录可直接放入 datapacks/）
├── data/
│   ├── djzc444_pd/      # 极地潜兵 DLC 主命名空间（兵种、战备、载具、武器、UI、假人）
│   ├── djzc444/         # 最小化宿主界面挂载入口（成员/管理用书、选兵、传送）
│   ├── djzc555/         # 追加型标签（tall_target.json，适配原版大目标射线命中机甲/堡垒）
│   └── minecraft/       # load / tick 生命周期注册
├── docs/                # 宿主接口文档、DLC 接口说明、原版解包汇总与历史更新日志
├── scripts/             # 自动化静态校验脚本（validate_datapack.py）
├── AGENTS.md            # 多 Agent 协作与 Git 开发规范
├── CHANGELOG.md         # 版本更新日志与已知问题
├── LICENSE              # 多重许可证（LGPL-2.1-or-later + CC BY-NC-SA 4.0）
└── README.md
```

---

## 安装方式

### 方式一：下载 Release（推荐玩家使用）
1. 前往本仓库右侧 [**Releases**](https://github.com/GNOD728/Dong-s-MC-Warfare-Polardivers-DLC/releases) 页面，下载对应版本（如 `alpha-1.9`）的发行包；
2. 将解压后包含 `pack.mcmeta` 和 `data/` 的文件夹（或直接将 Release ZIP）放入你的冬季战场世界存档目录：
   `<你的世界存档>/datapacks/`
3. 进入游戏执行 `/reload`，在管理员用书或聊天栏运行 `/function djzc444_pd:dlc/menu` 启用 DLC。
   > **加载顺序说明**：若你在已有存档中**后放入/替换了新的冬战本体数据包文件夹**，Minecraft 默认会将新文件夹排在最后（最高优先级）。本 DLC 已内置 `host_sync` 双层挂载确保所有书本菜单与战备照常可用；如需同时同步 ESC 快捷菜单，可执行 `/datapack disable "file/<本DLC包名>"` 后再执行 `/datapack enable "file/<本DLC包名>" last`。

### 方式二：Git 克隆源码（推荐开发者 / 测试服使用）
```bash
git clone -b main https://github.com/GNOD728/Dong-s-MC-Warfare-Polardivers-DLC.git
```
克隆后直接将整个 `Dong-s-MC-Warfare-Polardivers-DLC` 目录放入 `<你的世界存档>/datapacks/`（因其根目录即包含 `pack.mcmeta` 与 `data/`），无需进入任何子文件夹。

---

## 资源包依赖

- **必需**：冬季战场原版配套资源包（随 [Dong's MC Warfare](https://github.com/CEPT9857/Dong-s-MC-Warfare) 提供）。
- **推荐**：极地潜兵主题配套资源包 [**Dong-s-MC-Warfare-Polardivers**](https://github.com/GNOD728/Dong-s-MC-Warfare-Polardivers)（提供超级地球风格文本与语音音效）。
- 仅安装本数据包而不加载配套资源包时，核心玩法、3D 模型（`block_display`）与战备逻辑均可正常运行，但自定义语音与部分翻译文本将回退为默认提示。

---

## 核心玩法（Alpha 1.9）

- **独立兵种「极地潜兵」**：轻 / 中 / 重三档护甲（原生属性修饰符，脱甲即失效）、高空空降（从起降至落地全程无敌）、标配 AR-23 解放者突击步枪（含左键飞扑抗性 II / 2.5s 冷却）、治疗针 ×4 与金胡萝卜 ×32。
- **全自由 3 槽战备系统（12 件战备，非潜兵单位拾取同样可用）**：
  - **进攻（红）**：飞鹰500kg、飞鹰空袭、轨道凝固汽油弹
  - **防御（绿）**：哨戒机枪、火箭哨戒炮、毒气地雷（旋转布雷器三环辐射 24 枚、全攻击/碰撞触发、整局常驻、15/s 恶心缓慢、对载具炮台 1/s、原生联动冬战防化服）
  - **支援（蓝）**：爆裂铳、反器材步枪、机炮（穿甲高爆 / 高射空爆 20 伤破片箭 + 蹲下桥夹换弹）、矛枪（快速装填 III + 毒雾）、解放者外骨骼（护甲+韧性+血量五部位双机炮机甲）、堡垒坦克歼击车（12.5×6.0×4.5 原著造型、800 HP 甲 18 韧 9、50°/s 慢速转向、左键 120mm 主炮 / 右键箭矢同轴机枪 / 空格原版冬战地对空导弹、3 人车组双副驾空格探头作战）
- **管理员专区**：一键清理载具 / 炮台、四档护甲测试假人刷怪蛋、Debug 模式无限冷却与快速装备库。

---

## 历史版本位置

为保持主分支源码整洁，早期“按文件夹快照归档”的完整历史版本（`Alpha 1.0` ~ `Alpha 1.8`、`Alpha 1.9-pre-gas` 及原始素材参考）**全部完整保留，未做删除**，可通过以下任意方式找回：
- 归档分支：`archive/legacy-versions`
- 迁移前快照备份分支：`backup/legacy-snapshot`
- 迁移前只读标签：`legacy-pre-migration`
- 正式发版记录：GitHub **Tags / Releases**（如 `alpha-1.9`）

---

## 分支与协作规范

- `main`：稳定可发布版（对应 Git Tag 与 GitHub Release）
- `dev`：日常整合开发分支
- `feature/<功能名>`：新战备 / 新机制开发分支
- `fix/<问题名>`：Bug 修复分支

参与协作的开发者与 AI Agent 请务必先阅读 [AGENTS.md](AGENTS.md) 与 [docs/DLC接口文档.md](docs/DLC接口文档.md)。

---

## 许可证（License）

本项目沿用原版《冬季战场》的多重许可证，完整原文见 [LICENSE](LICENSE)：
- **代码与数据包**：GNU Lesser General Public License v2.1 or later (`LGPL-2.1-or-later`)
- **文本、图像及其他美术资源**：Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (`CC BY-NC-SA 4.0`)
- **附带音乐与音效资源**：版权归原始权利人所有，仅作玩家体验附带，商用或二次发布请自行取得授权
