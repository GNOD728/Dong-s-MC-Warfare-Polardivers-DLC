# 极地潜兵 Alpha 1.0 · 可扩展战备呼叫子系统

> 适用：Minecraft Java 1.21.11 数据包 `Polardivers-DLC`（命名空间 `djzc444_pd`）
> 范围：战备输入、注册/匹配、3 个首发战备、个人专属 BossBar HUD、运行期清理。

---

## 1. 这套东西做了什么

- **输入**：手持“战备呼叫器”（下界合金锭）时，用 `W/A/S/D` 输入方向序列，`Shift` 清除。
  - `W = ↑ (1)`、`S = ↓ (2)`、`A = ← (3)`、`D = → (4)`
  - 每按一次方向只记 1 位；松开所有方向键后才能输入下一位（`in_lock`）。
  - 正确序列匹配后自动呼叫；6 位仍未匹配则报错并清空。
- **可扩展**：序列、显示名、颜色、冷却等元数据放在注册表；匹配入口用函数标签收集。新增战备不改核心流程。
- **3 个首发战备**：飞鹰 500kg、A/MG-43 哨戒机枪、R-36 爆裂铳。
- **个人 HUD**：每位潜水员一条只属于自己的 BossBar，显示三个槽位的战备/状态/输入进度，并在冷却时用进度条表示剩余时间。
- **清理**：投掷物、信标、哨戒机枪、破片箭、HUD 与运行期分数都能一键清理；已接入 DLC 的 `cleanup`。

---

## 2. 操作与序列

| 战备 | 类型 | 序列 | 数字编码 |
|---|---|---|---|
| 飞鹰 500kg | 进攻（红） | `↑ → ↓ ↓ ↓` | `14222` |
| A/MG-43 哨戒机枪 | 防御（绿） | `↓ ↑ → → ↑` | `21441` |
| R-36 爆裂铳 | 支援（蓝） | `↓ ← ↓ ↑ → ↓` | `232142` |

> 原版无法直接读取键盘方向键，因此沿用 DLC 已提供的 `input_w/s/a/d` 谓词，把 `W/A/S/D` 映射为 `↑/↓/←/→`。
> 建议站定输入；`Shift` 可随时清空。输入中 HUD 的 `▶` 后面会实时显示已输入的方向串。

---

## 3. 首发战备数值

### 3.1 飞鹰 500kg（进攻）

- 呼叫后获得 1 个“红石粉”（实际为 `egg` + `item_model=minecraft:redstone`，保证可投掷、不可拾取）。
- 落地后立刻出现 **红色信标柱**（红色染色玻璃 Block Display + 红色尘埃粒子）。
- 落地 **1 秒**后起爆：
  - 范围 **6 × 6 × 4**（以落点为中心，向下 1 格起算）
  - 伤害 **60**，`minecraft:explosion`，**不分敌我**
  - 烟花/爆炸粒子 + 双重爆炸音效
- **2 枚用尽后进入 60 秒冷却**；冷却结束自动补满 2 枚。
- 每次呼叫消耗 1 枚（HUD 显示 `×2 / ×1 / 冷却`）。

### 3.2 A/MG-43 哨戒机枪（防御）

- 呼叫后获得 1 个“绿宝石”（实际为 `snowball` + `item_model=minecraft:emerald`）。
- 落地部署一个 **0.5 × 1.975** 的可见装甲架（手持发射器，名字 `A/MG-43 哨戒机枪`），生命 **40**。
- 部署时亮起 **绿色信标柱**，2 秒后自动收起。
- **60 RPM**：每秒向 24 格内最近的敌方玩家开火一次；没有敌方玩家时攻击敌对生物。
  - 单发伤害 **12**，`minecraft:arrow`，击杀尽量记在部署者头上。
  - 不判定视线遮挡（Alpha 1.0 简化）。
- **冷却 90 秒**；寿命 **120 秒**，到期自动消失。
- 收到 `stratagem/cleanup`（例如“重启冬战”）时立即消失。

### 3.3 R-36 爆裂铳（支援）

- 呼叫后获得：
  - `R-36 爆裂铳`：弩，**快速装填 I**、不可损坏、默认已装填 1 发；
  - `R-36 母弹` × **8**：`flight_duration=1` 的烟花火箭。
- 发射后母弹按烟花轨迹飞行，落地/爆炸后：
  - 爆点向随机方向抛出 **8 枚破片箭**；
  - 每枚基础伤害 **15**，`crit`，不可拾取。
- **冷却 100 秒**。
- 阵亡时 `class/death` 会清除爆裂铳与母弹（符合“支援型战备死亡后消失”）。

---

## 4. 个人专属 BossBar HUD

- 每位玩家一条独立 BossBar：`pd:hud_<uid>`，`players` 只包含本人。
- 显示内容：

  ```
  ▌ 战备 ①鹰500 ×2  │  ②哨戒 就绪  │  ③爆裂 冷却   ▶ ↑→↓
  ```

  - `①/②/③` 对应 进攻/防御/支援 三个槽位；
  - 未装备显示 `空` / `未装备`；
  - 冷却中显示 `冷却`，进度条从 0% 回满；
  - 手持呼叫器时显示 `▶` + 已输入方向串。
- 进度条 = **准备度**：100 表示三件全部就绪；冷却时按各战备最大冷却归一化后取最大值回填。
- 颜色：飞鹰冷却红、哨戒冷却绿、爆裂铳冷却蓝，全部就绪黄。
- 可见性：手持呼叫器，或任意战备冷却中；非潜水员/旁观者隐藏。
- 生命周期：
  - 成为潜水员后自动创建并发送一次按键/序列提示；
  - `#hud_gen` 代次解决服务器重启/`/reload` 后 BossBar 消失但玩家 tag 仍在的问题；
  - 非潜水员/旁观者/清理时隐藏并解绑，下一次成为潜水员再重建。

---

## 5. 目录结构

```
data/djzc444_pd/function/stratagem/
├─ load.mcfunction                  # 初始化（由 djzc444_pd:load 调用）
├─ tick.mcfunction                  # 每 tick：HUD 生命周期、输入、投掷物、投掷/开火事件
├─ second.mcfunction                # 每秒：冷却、HUD、哨戒机枪、信标
├─ cleanup.mcfunction               # 清理（由 djzc444_pd:cleanup 调用）
├─ README.md
├─ api/
│  ├─ match.mcfunction              # 宏：注册表驱动的序列匹配
│  ├─ reject_equip.mcfunction       # “未装备”反馈
│  └─ reject_cd.mcfunction          # “冷却中”反馈
├─ registry/
│  └─ load.mcfunction               # 注册表：defs.r1/g1/b1
├─ input/
│  ├─ tick.mcfunction               # 输入采集/锁
│  ├─ up/down/left/right.mcfunction # 四个方向入口
│  ├─ press.mcfunction              # 宏：读取旧串
│  ├─ append.mcfunction             # 宏：拼接、推进编码、匹配
│  ├─ check.mcfunction              # 调用匹配标签 + 超长判错
│  ├─ fail.mcfunction               # 序列错误
│  ├─ clear.mcfunction              # Shift 清除
│  ├─ reset.mcfunction              # 清空序列（不解除按键锁）
│  ├─ idle.mcfunction               # 未手持呼叫器时的静默清理
│  └─ clear_storage.mcfunction      # 宏：删除 seq.u<uid>
├─ hud/
│  ├─ ensure.mcfunction             # 判断是否需要创建/重建
│  ├─ create.mcfunction             # 建条 + 帮助提示 + 首次刷新
│  ├─ create_bar.mcfunction         # 宏：bossbar remove/add/基础设置
│  ├─ refresh.mcfunction            # 组装 HUD 数据
│  ├─ refresh_all.mcfunction        # 每秒批量刷新
│  ├─ lookup.mcfunction             # 宏：从 defs 读取短名/颜色
│  ├─ charges.mcfunction            # 宏：×N 状态
│  ├─ read_code.mcfunction          # 宏：读取输入串
│  ├─ hint.mcfunction               # 宏：▶ + 输入串
│  ├─ render.mcfunction             # 宏：写 bossbar name/players/visible/color/value
│  ├─ hide.mcfunction               # 宏：visible false
│  └─ hide_forget.mcfunction        # 隐藏 + 解绑 + 清输入
├─ projectile/
│  ├─ throw_eagle.mcfunction        # 鸡蛋 → 飞鹰跟踪
│  ├─ throw_sentry.mcfunction       # 雪球 → 哨戒跟踪
│  ├─ attach_eagle/sentry/r36.mcfunction
│  ├─ tick.mcfunction               # 位置/落地判定/轨迹
│  ├─ land.mcfunction               # 按 kind 分发
│  ├─ fuse.mcfunction               # 落地倒计时
│  └─ detonate.mcfunction           # 按 kind 分发结算
├─ fx/
│  ├─ beam_second.mcfunction        # 绿色信标倒计时
│  └─ beam_end.mcfunction
├─ entries/
│  ├─ noop/call.mcfunction          # 注册表缺失时的安全占位
│  ├─ eagle_500kg/{match,call,land,detonate,blast}.mcfunction
│  ├─ sentry_mg43/{match,call,land,fire,shot,expire}.mcfunction
│  └─ r36_eruptor/{match,call,fire,land,detonate,frag}.mcfunction
└─ player/
   └─ death.mcfunction              # 阵亡清输入/刷新 HUD
```

函数标签：

```
data/djzc444_pd/tags/function/stratagem/match.json     # #djzc444_pd:stratagem/match
data/djzc444_pd/tags/function/stratagem/second.json    # #djzc444_pd:stratagem/second
data/djzc444_pd/tags/function/stratagem/cleanup.json   # #djzc444_pd:stratagem/cleanup
data/djzc444_pd/tags/entity_type/sentry_hostile.json   # #djzc444_pd:sentry_hostile
```

---

## 6. 运行流程

```
tick
 └─ hud/ensure                 建/重建个人条
 └─ input/tick                 只有手持呼叫器 + 潜水员 + 非旁观者
     └─ up/down/left/right
         └─ press (宏)          读 seq.u<uid>
             └─ append (宏)     拼串、seq_code=seq_code*10+digit、seq_len++
                 └─ check
                     └─ #stratagem/match
                         └─ entries/<id>/match
                             └─ api/match (宏)  比对 defs.<type><id>.code/len
                                 └─ entries/<id>/call
                                     ├─ input/reset
                                     ├─ 槽位/冷却检查
                                     ├─ give / 激活
                                     └─ hud/refresh
 └─ 投掷物 marker tick/fuse
 └─ egg/snowball/crossbow 统计 → throw/attach 或 r36/fire

second
 └─ 冷却 -1、飞鹰补弹、HUD 刷新
 └─ 哨戒机枪开火、寿命 -1、到期移除
 └─ 绿色信标倒计时
 └─ #stratagem/second
```

---

## 7. 状态接口

### 7.1 计分板（玩家）

| 目标 | 含义 |
|---|---|
| `djzc444_pd.slot_r/g/b` | 三个槽位的战备编号；0=空，1=首发战备 |
| `djzc444_pd.cd_r/g/b` | 冷却剩余秒数 |
| `djzc444_pd.uses_r` | 飞鹰剩余枚数（0–2） |
| `djzc444_pd.seq_len` | 已输入位数 |
| `djzc444_pd.seq_code` | 输入数字编码（1↑ 2↓ 3← 4→） |
| `djzc444_pd.in_lock` | 1=按住某键，等待松开 |
| `djzc444_pd.uid` | 玩家唯一编号（HUD bar id 后缀） |
| `djzc444_pd.hud_gen` | 玩家 HUD 所属代次 |

### 7.2 计分板（实体/工具）

| 目标 | 用途 |
|---|---|
| `djzc444_pd.px/py/pz/lx/ly/lz` | 跟踪物位置（×100）与上一 tick 位置 |
| `djzc444_pd.still` | 连续静止 tick 数 |
| `djzc444_pd.fuse` | 飞行兜底/落地倒计时 |
| `djzc444_pd.landed` | 0=飞行，1=落地倒计时，2=已结算 |
| `djzc444_pd.kind` | 1=飞鹰，2=哨戒，3=R-36 |
| `djzc444_pd.owner` | 部署者 uid |
| `djzc444_pd.team` | 1=CT，2=T，0=无队伍 |
| `djzc444_pd.life` | 哨戒机枪剩余寿命 / 信标剩余秒数 |
| `djzc444_pd.const` | 常量/临时（#10 #60 #90 #100 #frag） |
| `djzc444_pd.hud_calc` | HUD 准备度计算临时值 |
| `djzc444_pd.egg/snowball/crossbow` | `minecraft.used` 统计，用于投掷/开火检测 |

### 7.3 存储

```
storage djzc444_pd:stratagem
├─ defs.r1 / defs.g1 / defs.b1     # 注册表元数据
│    {id, type, code, len, name, short, color, cd}
├─ seq.u<uid>                      # 该玩家当前输入串（"↑→↓↓↓"）
├─ input                          # 输入宏临时参数 {uid, arrow, digit, old}
├─ match                          # 匹配宏临时参数 {id, code, len, ...}
├─ hud                            # HUD 宏参数
└─ combat                         # 伤害宏参数 {owner}
```

### 7.4 函数标签

| 标签 | 何时调用 | 用途 |
|---|---|---|
| `#djzc444_pd:stratagem/match` | 每次输入一位后 | 收集所有战备的 match 入口 |
| `#djzc444_pd:stratagem/second` | 每秒 | 新战备的周期逻辑 |
| `#djzc444_pd:stratagem/cleanup` | 清理时 | 新战备的实体清理 |
| `#djzc444_pd:sentry_hostile` | 哨戒索敌 | 敌对生物实体类型标签 |

---

## 8. 新增一件战备（扩展指南）

以新增一件 `g2`（第二件防御战备）为例：

### 第 1 步：登记元数据

编辑 `registry/load.mcfunction`：

```mcfunction
data modify storage djzc444_pd:stratagem defs.g2 set value {
  id:"new_sentry",
  type:"g",
  code:12345,
  len:5,
  name:"新哨戒",
  short:"②新哨戒",
  color:"green",
  cd:120
}
```

- `code`：方向数字编码（1↑ 2↓ 3← 4→），必须与 `len` 一致；
- `id`：入口目录名，必须与 `entries/<id>/` 一致；
- `short`：HUD 里的短名（建议 ≤6 个汉字）；
- `color`：HUD 名称颜色（`red/green/aqua/yellow/...`）；
- `cd`：文档用途，实际冷却请在 `call` 里设置。

### 第 2 步：写匹配入口

`entries/new_sentry/match.mcfunction`：

```mcfunction
data modify storage djzc444_pd:stratagem match set value {id:"noop",code:0,len:0}
data modify storage djzc444_pd:stratagem match set from storage djzc444_pd:stratagem defs.g2
function djzc444_pd:stratagem/api/match with storage djzc444_pd:stratagem match
```

### 第 3 步：写呼叫入口

`entries/new_sentry/call.mcfunction`：

```mcfunction
function djzc444_pd:stratagem/input/reset

execute unless score @s djzc444_pd.slot_g matches 2 run return run function djzc444_pd:stratagem/api/reject_equip
execute if score @s djzc444_pd.cd_g matches 1.. run return run function djzc444_pd:stratagem/api/reject_cd

# 这里给物品 / 激活效果 / 记录待部署状态
give @s minecraft:snowball[minecraft:item_model="minecraft:emerald",minecraft:custom_data={tags:["pd_new_sentry"]}]
scoreboard players set @s djzc444_pd.cd_g 120

title @s actionbar {text:"✔ 已呼叫 新哨戒",color:"green"}
function djzc444_pd:stratagem/hud/refresh
```

### 第 4 步：加入匹配标签

`tags/function/stratagem/match.json`：

```json
{
  "values": [
    "djzc444_pd:stratagem/entries/eagle_500kg/match",
    "djzc444_pd:stratagem/entries/sentry_mg43/match",
    "djzc444_pd:stratagem/entries/r36_eruptor/match",
    "djzc444_pd:stratagem/entries/new_sentry/match"
  ]
}
```

### 第 5 步：可选钩子

- 周期逻辑：写 `entries/new_sentry/second.mcfunction`，加入 `#djzc444_pd:stratagem/second` 标签；
- 清理逻辑：写 `entries/new_sentry/cleanup.mcfunction`，加入 `#djzc444_pd:stratagem/cleanup` 标签；
- 投掷物/部署物：复用 `projectile/attach_*` 思路，新增 `kind` 分支；
- 界面：在 `dialog/loadout_dialog.mcfunction` 增加按钮，并让 `class/confirm` 把 `slot_g` 设为 `2`（当前 UI 只暴露 r1/g1/b1；新增同类型第二件需要同步改 UI 与 `class/confirm`）。

> **Alpha 1.0 的槽位模型**：`slot_r/g/b` 是“战备编号”，不是布尔值；当前 UI 只会写入 1。
> 冷却 `cd_r/g/b` 与飞鹰枚数 `uses_r` 目前是**按类型共享**的；同一类型扩展第二件时，建议改为按编号独立冷却（新增 `cd_r2` 等）或在 `call` 里做区分。

---

## 9. 集成钩子（已接好）

| 文件 | 调用 |
|---|---|
| `function/load.mcfunction` | 末尾 `function djzc444_pd:stratagem/load` |
| `function/tick.mcfunction` | 已存在 `function djzc444_pd:stratagem/tick` |
| `function/second.mcfunction` | 已存在 `function djzc444_pd:stratagem/second` |
| `function/cleanup.mcfunction` | 已存在 `function djzc444_pd:stratagem/cleanup` |
| `function/class/death.mcfunction` | 末尾 `function djzc444_pd:stratagem/player/death` |

外部“重启冬战”逻辑可直接调用：

```mcfunction
function djzc444_pd:stratagem/cleanup
```

这会清除所有投掷物、信标、哨戒机枪、破片箭，隐藏并解绑个人 HUD，清零冷却/飞鹰枚数。
下一 tick 若玩家仍是潜水员，HUD 会自动重建。

---

## 10. 测试清单

1. `/reload`，确认无函数加载错误（尤其宏函数与标签）。
2. `/function djzc444_pd:dlc/menu` → 加载极地潜兵。
3. 在兵种选择里选择护甲与三个槽位，确认部署。
4. 手持战备呼叫器，HUD 出现，`▶` 后应显示输入串。
5. 输入 `W D S S S`（↑→↓↓↓），应获得“飞鹰 500kg”红石粉。
6. 投掷，确认红柱、1 秒后 6×6×4 范围 60 伤害、2 枚后 60 秒冷却。
7. 输入 `S W D D W`（↓↑→→↑），投掷雪球，确认绿色信标 + 哨戒机枪 + 每秒一发 12 伤害。
8. 输入 `S A S W D S`（↓←↓↑→↓），确认获得弩 + 8 发母弹；发射后确认 8 枚破片箭。
9. 确认 HUD 只对自己可见；其他玩家看不到你的条。
10. 死亡后确认爆裂铳/母弹被清空，HUD 仍正常。
11. 调用 `function djzc444_pd:stratagem/cleanup`，确认哨戒机枪/信标/破片/HUD 全部消失。
12. `/reload` 或重启服务器后，确认潜水员 HUD 自动重建。

---

## 11. 已知限制 / 设计取舍

- **按键映射**：原版无法直接读取方向键，使用 `W/A/S/D` 谓词映射为 `↑/←/↓/→`；移动与输入共用按键，建议站定输入、`Shift` 清除。
- **哨戒机枪外形**：使用可见装甲架 + 手持发射器近似 1×1×2，没有自定义模型；生命 40，可被攻击/爆炸摧毁。
- **哨戒机枪命中**：Alpha 1.0 为即时命中 + 粒子曳光，不判定墙体遮挡；后续可接射线检测。
- **R-36 破片**：使用真实箭实体，伤害记作环境伤害（没有把击杀记到发射者）；如需记功，可在 `detonate` 里按 owner uid 复制玩家 UUID 到箭的 `Owner`。
- **冷却粒度**：HUD 名称只显示“就绪/冷却/×N”，精确秒数由进度条表达；这是为了避免 BossBar 文本过长。
- **冷却起点**：飞鹰/哨戒的冷却在“呼叫”时开始，而不是在“投掷/部署”时开始；这样可以阻止玩家囤积多枚战备。R-36 同样在投放武器时开始冷却。
- **投掷物识别**：优先用投掷物 `Item` 的 `custom_data` 精确匹配；若组件未被保留，会退化为“3 格内最近投掷物”兜底。极少数情况下（同 tick、多人贴脸投掷）可能误判普通鸡蛋/雪球或烟花火箭。
- **同类型扩展**：当前 UI 每个类型只有一件；`slot_r/g/b` 已预留编号语义，但冷却/枚数仍按类型共享，扩展同类型第二件时需一并调整。
- **贴脸投掷**：若投掷物在命令处理前就已碎裂（贴墙/贴地瞬间），本次战备可能丢失；这是原版投掷物生命周期的边缘情况。
- **鸡蛋副作用**：飞鹰使用鸡蛋实现可投掷外观，落地有小概率孵出小鸡；`land` 会清理落点 2 格内的小鸡。
