# AGENTS.md — 极地潜兵 DLC 多 Agent 协作与开发规范

本文件对所有参与《冬季战场：极地潜兵 DLC（Dong's MC Warfare: Polardivers DLC）》开发的 AI Agent 与协作者强制生效。修改任何代码前必须先完整阅读本文件。

---

## 1. 许可证与版权红线
- **代码与数据包（`.mcfunction`、`.json`、脚本）**：严格遵守 **GNU Lesser General Public License v2.1 or later (`LGPL-2.1-or-later`)**，详见根目录 [LICENSE](LICENSE)。
- **文本、图像及其他美术资源**：严格遵守 **Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (`CC BY-NC-SA 4.0`)**。
- **音乐与音效资源**：版权归原始权利人所有，仅作玩家体验附带；**严禁任何 Agent 自行删除或篡改 `LICENSE`、`CREDITS` 及音频资源**。

---

## 2. 命名空间与冬战本体隔离规则
- **主命名空间**：本 DLC 所有新增函数、谓词、标签、物品修饰器、计分板与 Storage 必须使用 **`djzc444_pd`** 命名空间（计分板前缀 `djzc444_pd.*`，实体标签前缀 `pd_*`）。
- **禁止命名空间冲突**：严禁在 `djzc444`、`djzc555`、`djzc666`、`djzc777`、`djzc888` 中创建与冬战本体冲突的自定义逻辑。
- **禁止手改冬战本体核心代码**：
  - 严禁修改冬战本体战斗核心、对局流程、地图坐标、导弹/射线主引擎。
  - 仅允许保留 `data/djzc444/` 下最小化的 UI 挂载入口（`userbook.json`、对话框与选兵/传送转发）及 `data/djzc555/` 下 `"replace": false` 的追加型实体标签。
  - 必须保持与冬战本体 **防化服（`djzc444:chemical_protection`）**、**导弹锁定与防空系统（`djzc666`）**、**大目标射线（`djzc555`）** 及 **雷枪/兵种计分板** 的原生兼容。

---

## 3. 代码语法与格式铁律（Minecraft Java 1.21.11）
1. **编码规范**：所有 `.mcfunction` 与 `.json` 文件必须使用 **UTF-8（无 BOM）** 与 **LF** 换行符，严禁写入 UTF-8 BOM。
2. **标点与空格**：命令、选择器、SNBT 与宏参数中**严禁出现全角符号**（如 `，。：；（）`）与**多余空格**。
3. **宏函数铁律**：Minecraft 1.21.11 宏函数中，**只有包含 `$(变量)` 的行才允许以 `$` 开头**；不含变量的行加 `$` 会导致整文件加载失败。
4. **已知平台禁区**：
   - 严禁在 DLC 中添加静态 `damage_type` JSON（会阻塞宿主 `/reload`）。
   - 严禁使用 `minecraft:egg` 作为投掷战备（会被宿主 `lib_jam_egg` 替换为诱饵鸡）。
   - 严禁使用 `jump_boost 128` 禁跳（MC 1.21.11 会生效为超高跳），必须使用 `attribute @s minecraft:jump_strength base set 0.0` 并在结束/死亡/清理时恢复 `0.42`。
5. **接口同步义务**：凡新增或修改任意 `trigger` 编号、计分板目标、Storage 键、实体标签或对话框 ID，**必须同步更新 [docs/DLC接口文档.md](docs/DLC接口文档.md)**。

---

## 4. Git 工作流与分支策略（严禁“网盘式文件夹快照”）
- **分支模型**：
  - `main`：稳定可发布版本，根目录直接包含 `pack.mcmeta` 与 `data/`；每次发版打 `alpha-x.y` Tag 并发布 GitHub Release。
  - `dev`：日常整合开发分支。
  - `feature/<功能名>`：新战备、新载具、新系统开发分支。
  - `fix/<问题名>`：Bug 修复分支。
  - `archive/legacy-versions` & `backup/legacy-snapshot`：只读历史归档分支，**严禁删除**。
- **严禁行为**：
  - 严禁用 `01_最新`、`02_历史` 或 `Polardivers-DLC-AlphaX.Y` 文件夹快照代替 Git 版本控制。
  - 严禁将整包 `.zip` / `.rar` / `.7z` 或 Minecraft 世界大存档提交到 `main` / `dev`。
  - 严禁使用无 `.git` 的 Download ZIP 直接覆盖上传。
  - 严禁多个 Agent 同时修改同一核心调度文件却不提交、不合并。

---

## 5. 多 Agent 协作与文件所有权
为避免并发冲突，各 Agent 按模块划分所有权，跨模块修改须先在 `dev` 或独立分支上完成并由人类负责人审查合并：

| 负责域 | 核心文件所有权 | 说明 |
| :--- | :--- | :--- |
| **统筹 / 核心框架 Agent** | `data/djzc444_pd/function/{load,tick,second,cleanup}.mcfunction`、`data/djzc444/`、`data/djzc444_pd/function/dialog/`、`data/djzc444_pd/function/class/` | 统一管理主循环、宿主挂载、对话框 ID、计分板与版本合并 |
| **战备与武器逻辑 Agent** | `data/djzc444_pd/function/stratagem/entries/<entry>/*`、`data/djzc444_pd/function/weapon/*` | 每个战备独立目录，新增战备只向 `registry/load`、`tags/function/stratagem/match.json` 等注册点提交最小增量 |
| **3D 建模 Agent（GPT-6.3-Astra）** | `data/djzc444_pd/function/stratagem/entries/<entry>/*_spawn.mcfunction` | 仅负责 `block_display` 模型生成文件，严禁擅自改动驾驶/伤害/注册逻辑 |
| **校验与文档 Agent** | `scripts/validate_datapack.py`、`README.md`、`CHANGELOG.md`、`docs/*` | 负责全量静态校验、接口文档同步与发版说明 |

---

## 6. 提交前强制检查清单
每次 `git commit` 前必须依次执行：
1. 运行静态校验：`python scripts/validate_datapack.py`（必须输出 `ERRORS: 0`，含 UTF-8 无 BOM 与宏语法检查）；
2. 执行 `git status` 确认无临时文件、无 `.zip`、无误改宿主文件；
3. 执行 `git diff --stat` 复核所有改动范围；
4. 使用清晰语义化提交信息（如 `feat:`、`fix:`、`docs:`、`chore:`），**禁止一次性 mega commit**；
5. 合并进 `main` 前必须经过人类主程序 / 仓库负责人审查，且仅在人类明确指令下执行 `git push`。
