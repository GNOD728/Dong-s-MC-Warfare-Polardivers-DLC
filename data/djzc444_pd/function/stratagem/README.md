# 极地潜兵 · 战备呼叫子系统（Alpha 1.1 修复版）

> 适用：Minecraft Java **1.21.11** 数据包 `Polardivers-DLC-Alpha1.1`
> 命名空间：`djzc444_pd`
> 范围：输入搓招、注册/匹配、3 个首发战备、个人 BossBar HUD、投掷物追踪、运行期清理。

---

## 1. 本次修复的关键点

1. **彻底移除鸡蛋**：飞鹰与哨戒机枪全部改用 `minecraft:snowball`，不再触发主包
   `djzc444:game/lib_jam_egg` 的“见蛋刷鸡/吃蛋”逻辑。
2. **彻底移除 `ride marker mount ...`**：投掷物与 marker 不再有载具关系。
   marker 通过唯一 `pid` 分数每 tick 追逐原版雪球/烟花，投掷物保持 100% 原版物理。
3. **1.21.11 合法 NBT**：
   - 文本组件使用 SNBT：`CustomName:{text:"...",color:"green"}`；
   - 装备使用 `equipment:{head:{...},chest:{...},legs:{...},feet:{...},mainhand:{...}}`；
   - 不再出现 `HandItems` / `ArmorItems` / `CustomName:'{"text":...}'`。
4. **真实烟花起爆**：飞鹰在落点召唤 `firework_rocket`（`LifeTime:0`）立刻爆炸，
   同时结算 54 点范围伤害。
5. **清晰可见的红/绿信标柱**：`block_display` 细长光束 + 每 tick 20 个高度采样点的
   `dust` + `end_rod` 粒子，持续 30 tick。
6. **可见哨戒机枪建模**：装甲架（发射器头 + 下界合金/金装备 + 弩）+
   黑石台阶底座 + 黄色机匣 `block_display`。
7. **R-36 12 发备弹 + 爆心直射破片**：预装 1 发 + 给予 11 发；爆心 28 点伤害，
   12 枚 `NoGravity` 高速直射破片箭，40 tick 后强制清除。
8. **BossBar 明确显示方向码**：`飞鹰 ↑→↓↓↓ [×2] │ 机枪 ↓↑→→↑ [就绪] │ 爆裂铳 ↓←↓↑→↓ [42s]`。

---

## 2. 操作与序列

| 战备 | 类型 | 序列 | HUD 方向码 | 数字编码 |
|---|---|---|---|---|
| 飞鹰 500kg | 进攻（红） | `↑ → ↓ ↓ ↓` | `↑→↓↓↓` | `14222` |
| A/MG-43 哨戒机枪 | 防御（绿） | `↓ ↑ → → ↑` | `↓↑→→↑` | `21441` |
| R-36 爆裂铳 | 支援（蓝） | `↓ ← ↓ ↑ → ↓` | `↓←↓↑→↓` | `232142` |

- 手持“战备呼叫器”，**按住 Shift 锁位**，用 `W/A/S/D` 搓招。
- `W=↑(1)`、`S=↓(2)`、`A=←(3)`、`D=→(4)`。
- 按住一个方向只计 1 位；松开所有方向键后才能输入下一位。
- 松开 Shift 或切换物品会清空未完成输入；`Shift` 本身可清除（沿用现有 `input/tick` 逻辑）。

---

## 3. 数值（GPT 平衡）

### 3.1 飞鹰 500kg

- 呼叫获得 **雪球**（`item_model=minecraft:redstone`，`custom_data.tags=["pd_ball_eagle"]`）。
- 落地后：
  - **30 tick（1.5 秒）红色信标光柱**；
  - 倒计时结束，在落点召唤真实烟花火箭（`LifeTime:0`）立即爆炸；
  - **54 点** `minecraft:explosion` 伤害，**6×6×4** 判定盒，**不分敌我**；
  - 大爆炸粒子 + 双重音效；光柱按 `pid` 立即清除。
- 弹药：**2 发**。
  - 第 1 发后 `cd_r=3`（3 秒间隔），HUD 显示 `3s`；
  - 第 2 发后 `cd_r=60`，冷却结束恢复 `uses_r=2`。
- 冷却：60 秒（两发用尽后）。

### 3.2 A/MG-43 哨戒机枪

- 呼叫获得 **雪球**（`item_model=minecraft:emerald`，`custom_data.tags=["pd_ball_sentry"]`）。
- 落地后先亮 **30 tick（1.5 秒）绿色信标光柱**，随后部署：
  - 装甲架：`CustomName:{text:"A/MG-43 哨戒机枪",color:"green"}`；
  - `equipment`：发射器头、下界合金胸甲、金护腿、下界合金靴、主手弩；
  - **60 HP**：`attribute ... minecraft:max_health base set 60` + `data merge ... {Health:60f}`；
  - **30 秒寿命**（`life=30`，每秒 -1）；
  - **单人同时 1 台**：新部署时先销毁同一 `owner` 的旧哨戒及装饰件；
  - 装饰件：黑石台阶底座 + 黄色机匣，两个 `block_display` 共用同一 `sentry_id`；
  - 对应哨戒死亡后，装饰件在下一次 tick 自动 `kill`。
- 火力：每秒 1 发（60 RPM），射程 **32 格**；优先最近敌方阵营玩家，否则最近敌对生物。
  - 转向目标后发射真实高速箭矢：`damage:12.0d`、`pickup:0b`、`crit:1b`；
  - 箭矢初速约 2.0 格/tick，垂直分量限制在约 ±0.3。
- 冷却：**90 秒**。

### 3.3 R-36 爆裂铳

- 呼叫获得：
  - `R-36 爆裂铳`：弩，快速装填 I、不可损坏、预装 1 发母弹；
  - `R-36 母弹` × **11**（合计 **12 发**）；
  - 母弹烟花星：`{shape:"small_ball",colors:[I;16755200,16776960]}`。
- 呼叫前清除旧爆裂铳与旧母弹，防止囤积；冷却 **100 秒**；阵亡由 `class/death` 清除。
- 发射后：
  - 烟花火箭被唯一 `pid` 追踪；烟花消失/引爆瞬间在爆心立即 `detonate`；
  - 爆心 **4 格内 28 点** `minecraft:explosion` 伤害，不分敌我；
  - 从爆心向 **12 个 30° 扇区**（每个扇区随机偏 0°/15°）发射 12 枚高速直射破片箭：
    - `NoGravity:1b`、`damage:15.0d`、`pickup:0b`、`crit:1b`；
    - 水平速度 **1.8 格/tick**（1.6~2.0 区间内）；
    - `Motion[1]` 由 `random value -100..150` × 0.001 得到，严格限制在 **-0.10 ~ +0.15**；
    - 每枚箭 `life` 分数 40，每 tick -1，归零立刻 `kill`，避免无重力箭飞到天边。

---

## 4. 投掷物追踪设计（无 ride）

1. 玩家使用雪球时，`minecraft.used:minecraft.snowball` 增加。
2. `projectile/throw` 在 8 格内查找刚飞出的、`tag=!pd_ball_tracked` 的雪球：
   - 优先精确匹配 `Item.components."minecraft:custom_data".tags`；
   - 组件意外丢失时，仅在“只装备了对应槽位”的情况下取 4 格内最近雪球兜底。
3. `projectile/attach_eagle/attach_sentry`：
   - 给雪球加 `pd_ball_tracked` 与唯一 `djzc444_pd.pid`；
   - **独立召唤** `marker`（`Tags:["pd_proj"]`），复制同一 `pid`，写入
     `kind`（1=飞鹰，2=哨戒，3=R-36）、`landed=0`、`fuse=0`、`owner`、`team`。
4. 每 tick `projectile/follow_snowball`：
   - 把 marker 的 `pid` 存入 `#pd_cur`；
   - 遍历 `type=snowball,tag=pd_ball_tracked`，同 `pid` 的雪球打上临时 `pd_live`；
   - `execute at` 雪球把 marker `tp` 到其真实坐标；
   - 找不到同 `pid` 雪球 → marker 停在最后一 tick 的真实落点，调用 `land`。
5. R-36 同理，但遍历 `type=firework_rocket,tag=pd_r36_tracked`。

> 因为 marker 从不骑乘投掷物，雪球的抛物线、碰撞与破碎完全由原版处理，
> 不会出现“一出手就停住/起爆”。

---

## 5. 信标光柱

- 落地时 summon `block_display`：
  - 飞鹰：`red_stained_glass`；
  - 哨戒：`lime_stained_glass`；
  - `transformation:{translation:[-0.15f,0f,-0.15f],scale:[0.3f,24f,0.3f]}`，
    形成细长、发光（`brightness` 15/15）的信标柱。
- 30 tick 内每 tick 调用 `beam_tick`：
  - 从 `y+0.5` 到 `y+19.5`，每 1 格一个采样点；
  - 每点 `minecraft:dust{color:[...],scale:2.0}` + `minecraft:end_rod`；
  - 红色 `color:[1.0,0.05,0.05]`，绿色 `color:[0.1,1.0,0.2]`。
- 飞鹰起爆 / 哨戒部署时，`fx/beam_kill` 按 `pid` 立即 `kill` 对应光柱；
  `fx/beam_second` 作为 10 秒兜底，清理异常残留。

---

## 6. BossBar HUD

个人专属 `pd:hud_<uid>`，标题示例：

```
▌ 飞鹰 ↑→↓↓↓ [×2]  │  机枪 ↓↑→→↑ [就绪]  │  爆裂铳 ↓←↓↑→↓ [42s]
```

- 名称、方向码来自注册表 `defs.r1/g1/b1.{short,arrows}`；
- 状态优先级：
  - 冷却中：`[Ns]`，如 `[42s]`；
  - 飞鹰就绪：`[×2]` / `[×1]`；
  - 哨戒 / 爆裂铳就绪：`[就绪]`；
  - 未装备：`空` + `[未装备]`。
- 进度条 = 准备度：100 全部就绪；冷却时按各自最大冷却归一化回填。
- 可见性：手持呼叫器或任意战备冷却中；旁观者/非潜水员隐藏。
- 搓招时末尾追加 `▶ 已输入方向串`。

---

## 7. 目录结构

```
data/djzc444_pd/function/stratagem/
├─ load.mcfunction                  # 计分板/常量/唯一编号/存储初始化
├─ tick.mcfunction                  # HUD、输入、投掷物、装饰件、投掷/开火
├─ second.mcfunction                # 冷却、HUD、哨戒开火/寿命、信标兜底
├─ cleanup.mcfunction               # 清理运行期实体与状态
├─ README.md
├─ api/                             # 匹配与拒绝反馈
├─ registry/load.mcfunction         # defs.r1/g1/b1（含 arrows 方向码）
├─ input/                           # 搓招输入（本次未改动 tick 逻辑）
├─ hud/                             # 个人 BossBar（含 secs 宏）
├─ projectile/
│  ├─ throw.mcfunction              # 雪球分发（飞鹰/哨戒）
│  ├─ throw_eagle/sentry.mcfunction # NBT 精确识别
│  ├─ attach_eagle/sentry/r36.mcfunction
│  ├─ follow_snowball.mcfunction    # pid 追逐雪球
│  ├─ follow_firework.mcfunction    # pid 追逐 R-36 烟花
│  ├─ tick/land/fuse/detonate.mcfunction
├─ entries/
│  ├─ eagle_500kg/{call,land,beam_tick,detonate,blast}.mcfunction
│  ├─ sentry_mg43/{call,land,beam_tick,deploy,fire,aim,expire,remove,part_tick}.mcfunction
│  └─ r36_eruptor/{call,fire,land,detonate,blast,frag,frag_motion}.mcfunction
├─ fx/{beam_kill,beam_second,beam_end}.mcfunction
└─ player/death.mcfunction
```

函数标签（未改动）：

```
#djzc444_pd:stratagem/match
#djzc444_pd:stratagem/second
#djzc444_pd:stratagem/cleanup
#djzc444_pd:sentry_hostile
```

---

## 8. 状态接口

### 8.1 玩家计分板

| 目标 | 含义 |
|---|---|
| `slot_r/g/b` | 槽位战备编号；0=空，1=首发战备 |
| `cd_r/g/b` | 冷却剩余秒数 |
| `uses_r` | 飞鹰剩余枚数（0–2） |
| `seq_len` / `seq_code` | 已输入位数 / 数字编码 |
| `in_lock` | 1=按住某方向，等待松开 |
| `uid` | 玩家唯一编号（BossBar 后缀） |
| `hud_gen` | 玩家 HUD 代次 |

### 8.2 实体/工具计分板

| 目标 | 用途 |
|---|---|
| `pid` | 投掷物与 marker 的唯一关联号；`#next_pid` 为计数器 |
| `sentry_id` | 哨戒本体与装饰件的关联号；`#next_sid` 为计数器 |
| `calc` | 瞄准/破片向量计算的临时分数 |
| `fuse` | 落地倒计时（飞鹰/哨戒 30 tick） |
| `landed` | 0=飞行，1=落地倒计时，2=已结算 |
| `kind` | 1=飞鹰，2=哨戒，3=R-36 |
| `owner` / `team` | 部署者 uid / 阵营（1=CT，2=T） |
| `life` | 哨戒剩余寿命 / 信标兜底寿命 / 破片剩余 tick |
| `snowball` / `crossbow` | `minecraft.used` 统计，用于投掷/开火检测 |
| `const` | 常量与临时值（`#10/#60/#90/#100/#2000/#neg1/#frag` 等） |
| `hud_calc` | HUD 准备度临时值 |

### 8.3 存储

```
storage djzc444_pd:stratagem
├─ defs.r1/g1/b1     # {id,type,code,len,name,short,arrows,color,cd}
├─ seq.u<uid>        # 当前输入串
├─ input / match / hud / combat
└─ frag / frag_dirs  # R-36 破片方向表与当前索引
```

---

## 9. 测试清单

1. `/reload`，确认无函数加载错误（重点：宏函数、`with storage`、`equipment`）。
2. 整备并选择三个槽位，手持呼叫器确认 HUD 显示方向码。
3. 输入 `W D S S S`，获得红色雪球；远投确认 marker 跟随、红柱 1.5 秒、54 伤害。
4. 连续呼叫两次，确认第二次需等 3 秒；第二发后 HUD 显示 60 秒冷却，结束恢复 `×2`。
5. 输入 `S W D D W`，远投绿色雪球；确认绿柱 30 tick、哨戒建模、60 HP、30 秒寿命。
6. 哨戒攻击 32 格内敌人，确认真实箭矢、12 伤害、每秒 1 发；再部署一台确认旧哨戒消失。
7. 输入 `S A S W D S`，确认弩预装 1 发 + 11 发母弹；发射后确认爆心 28 伤害与 12 枚破片。
8. 确认破片为 `NoGravity`、水平高速、垂直受限，40 tick 后消失。
9. 死亡确认爆裂铳/母弹被清空；`cleanup` 后哨戒、装饰件、光柱、marker、破片全部消失。
10. 世界中确认没有新增鸡蛋实体、没有鸡群、没有骑乘导致的投掷物骤停。

---

## 10. 已知取舍

- 雪球 `Item` 组件在极少数版本/插件环境下可能被剥离，因此保留“仅装备对应槽位时取 4 格内最近雪球”的兜底；同 tick 多人贴脸投掷仍有理论误判可能。
- 哨戒用装甲架 + 装备 + 两个 `block_display` 近似 1×1×2，没有自定义模型。
- 哨戒箭矢为真实抛射物，会受墙体遮挡；未做视线预检，箭可能打在掩体上。
- 哨戒箭矢没有把击杀记到部署者头上（未复制 `Owner` UUID）。
- 飞鹰/ R-36 的真实烟花爆炸会额外造成少量原版烟花伤害；核心伤害仍为 54 / 28。
- 信标柱在异常中断时由 `fx/beam_second` 在 10 秒内兜底清除。
