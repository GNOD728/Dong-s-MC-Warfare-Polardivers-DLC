# 极地潜兵 DLC 接口文档（`djzc444_pd`）

> **当前版本**：`Polardivers-DLC-1.0.7.1-1219-Alpha1.9` · **适配宿主**：`Dong's MC Warfare v1.0.7.1-1219`（官方 `djzc.api` 扩展模式） · Minecraft Java `1.21.11`
> 宿主机原版接口见 [冬季战场宿主接口文档.md](冬季战场宿主接口文档.md)。凡修改下述任意 Trigger、计分板、Storage 键或对话框 ID，必须同步更新本文档。

---

## 1. 生命周期入口
在 `data/minecraft/tags/function/` 注册：
- `load.json` → `djzc444_pd:load`（初始化计分板、战备注册表、无碰撞载具队 `pd_mech_nocol` 并调用 `djzc444_pd:api/register` 向 `storage djzc:api` 注册多 Addon 分槽）
- `tick.json` → `djzc444_pd:tick`（每 tick 守护 API 注册状态、消费 `djzc.type_choose=9` / `djzc.tp=21` 与 DLC 触发器、驱动武器、空降无敌、战备、载具与假人）

在 `data/djzc999/tags/function/`（均为 `"replace": false`）挂接宿主官方生命周期标签：
- `on_game_start.json` → `djzc444_pd:api/on_game_start`（开局自动 `cleanup`）
- `on_game_end.json` → `djzc444_pd:api/on_game_end`（结算自动 `cleanup`）
- `on_class_change.json` → `djzc444_pd:api/on_class_change`（切换回原版兵种时立即清除 `pd_editing` 并执行 `class/leave`）
- `on_second.json` → `djzc444_pd:api/on_second`（同步宿主每秒时钟驱动 `djzc444_pd:second`）

---

## 2. 玩家与管理员 Trigger 接口

### 2.1 `djzc444_pd.dlc`（DLC 开关与管理员专区）
| 分值 | 对应功能 | 入口函数 |
| :--- | :--- | :--- |
| 已停用 `1` / `2` | OP 直接执行函数启用 / 禁用极地潜兵 DLC | `djzc444_pd:dlc/enable`, `disable` |
| `3` | 打开 DLC 开关与欢迎菜单 | `djzc444_pd:dlc/menu` |
| `4` / `5` | 静音 / 恢复欢迎弹窗 | `djzc444_pd:dlc/mute`, `unmute` |
| `6` | 打开测试假人刷怪蛋菜单 | `djzc444_pd:dummy/menu` |
| `7`–`10`, `14` | 发放无甲 / 轻甲 / 中甲 / 重甲 / 标准20HP 假人刷怪蛋 | `djzc444_pd:dummy/spawn_*` |
| `11` / `12` | 治愈 / 清理全部假人（12 已停用，清理由 OP 直接执行函数） | `djzc444_pd:dummy/heal_all`, `clear` |
| `13` | 一键领取无甲+轻+中+重四档假人刷怪蛋 | `djzc444_pd:dummy/spawn_trio` |
| 已停用 `15` / `16` / `17` | OP 直接执行函数一键清理载具 / 炮台 / 全部部署物 | `djzc444_pd:admin/clear_*` |
| `18` | 打开「极地潜兵管理专区」主面板 | `djzc444_pd:admin/op_panel` |
| `20` | 打开 Debug 快速装备库 | `djzc444_pd:admin/debug_gear` |
| `21`–`35` | Debug 一键领取对应战备/装备（仅 `debug djzc.option=1`） | `djzc444_pd:admin/give_debug_gear` |

### 2.2 `djzc444_pd.ui`（潜兵整备界面）
| 分值 | 对应功能 |
| :--- | :--- |
| `1` / `2` / `3` | 选择轻甲（+20%移速）/ 中甲（常速·默认）/ 重甲（-15%移速） |
| `10` | 一键清空全部 4 个战备槽 |
| `11`–`27` | 顺次向空槽填入战备 ID `1..17`（支持任意跨色自由组合） |
| `30` / `31` | 一号位主武器选择（`30`=留空，`31`=AR-23 解放者） |
| `40` / `50` | 二号位副武器 / 投掷物留空选择（待实装） |
| `99` | 确认部署并进入传送选择 |
| `100` | 返回主整备界面 |
| `101`–`105` | 打开子页面（`101`=一号位、`102`=二号位、`103`=投掷物、`104`=护甲、`105`=战备） |
| `201`–`203` | 点击预设槽 `1..3`（未锁定时保存当前整备；已锁定时读取该预设） |
| `211`–`213` | 清空预设槽 `1..3` |
| `220` | 切换预设锁定/解锁状态（`djzc444_pd.preset_lock`） |

---

## 3. 注册战备表（ID `1..17`）

| ID | 名称 | 颜色 | 代码序列 | 编码 | 冷却 / 次数 | 函数目录 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `1` | 飞鹰500kg | `red` | `↑→↓↓↓` | `14222` | 60s / 2发 | `stratagem/entries/eagle_500kg` |
| `2` | 飞鹰空袭 | `red` | `↑→↓→` | `1424` | 45s / 3发 | `stratagem/entries/eagle_airstrike` |
| `3` | 哨戒机枪 | `green` | `↓↑→→↑` | `21441` | 90s | `stratagem/entries/sentry_mg43` |
| `4` | 火箭哨戒炮 | `green` | `↓↑→→←` | `21443` | 120s | `stratagem/entries/sentry_rocket` |
| `5` | 爆裂铳 | `aqua` | `↓←↓↑→↓` | `232142` | 75s | `stratagem/entries/r36_eruptor` |
| `6` | 反器材步枪 | `aqua` | `↓←→↑↓` | `23412` | 75s | `stratagem/entries/apw1_amr` |
| `7` | 轨道凝固汽油弹 | `red` | `→→↓←→↑` | `442341` | 165s | `stratagem/entries/orbital_napalm` |
| `8` | 解放者外骨骼 | `aqua` | `←↓→↑←↓↓` | `3241322` | 180s / 限3次 | `stratagem/entries/mech_emancipator` |
| `9` | 机炮 | `aqua` | `↓←↓↑↑→` | `232114` | 120s | `stratagem/entries/ac8_autocannon` |
| `10` | 毒气地雷 | `green` | `↓←←→` | `2334` | 32s | `stratagem/entries/gas_mines` |
| `11` | 矛枪 | `aqua` | `↓→↓←↑→` | `242314` | 90s | `stratagem/entries/speargun` |
| `12` | 堡垒坦克歼击车 | `aqua` | `←↓→↓←↓↑↓↑` | `324232121` | 240s / 限2次 | `stratagem/entries/tank_bastion` |
| `13` | M-102快速侦察载具 | `aqua` | `←↓→↓→↓↑` | `3242421` | 150s / 无限次 | `stratagem/entries/frv_m102` |
| `14` | 鹈鹕二号空中运输机 | `aqua` | `←↑→↓←↑` | `314231` | 380s / 无限次 | `stratagem/entries/pelican_transport` |
| `15` | 轨道激光 | `red` | `→↓↑→↓` | `42142` | 180s / 无限次 | `stratagem/entries/orbital_laser` |
| `16` | 飞鹰扫射 | `red` | `↑→→` | `144` | 30s / 5发 | `stratagem/entries/eagle_strafing` |
| `17` | 火焰哨戒炮 | `green` | `↓↑→↓` | `2142` | 100s | `stratagem/entries/sentry_flame` |

---

## 4. 核心计分板与 Storage 键
- **玩家状态计分板**：`djzc444_pd.uid`、`armor`、`slot_r/g/b/4`、`pick_r/g/b/4`、`primary`、`pick_primary`、`secondary`、`pick_secondary`、`grenade`、`pick_grenade`、`preset_lock`、`cd_1..17`、`u_1/2/8/12/16`、`seq_len`、`seq_code`、`drop_invul`、`dive_cd`、`lib_ammo/cd/burst`、`amr_ammo/cd`、`ac_mag/res/cd/mode/rld`。
- **实体与载具计分板**：`djzc444_pd.pid`、`sentry_id`、`mech_id`（外骨骼与堡垒共享单调递增 ID）、`m_al/m_ar`、`m_cdl/m_cdr`、`m_flags`（堡垒防空导弹备弹）、`m_legs`（机甲完好腿数 / 堡垒防空导弹 CD）、`m_stomp`、`orient`（堡垒 0.1° 精度阻尼朝向）。
- **Storage 命名空间**：
  - `djzc444_pd:stratagem`：`defs.s1..s17`、`hud`、`match`、`combat`、`mech_hud`、`b_hud`、`b_rot`、`b_aim`、`bastion`
  - `djzc444_pd:ui`：`menu`、`preset_ctx`、`loaded_preset`
  - `djzc444_pd:presets`：`u_<uid>.s1..s3`（每名玩家 3 个持久化整备预设槽）
  - `djzc444_pd:drop`：`xmin/xmax/zmin/zmax/x/z`

---

## 5. 与冬季战场本体的联动契约
1. **防化服兼容**：毒气地雷与矛枪持续伤害使用 `minecraft:magic`（受 `#minecraft:witch_resistant_to` 与 `djzc444:chemical_protection` 原生免疫），Debuff（`nausea`/`blindness`/`slowness`）由宿主 `lib_chemical_protection` 自动清除。
2. **导弹锁定与防空兼容**：外骨骼与堡垒挂载 `pd_mech_lock`（`Tags:["GF"]` + `OnGround:1b` + 同步 `CT/T` 阵营）支持宿主 `djzc666` 反坦克导弹锁定；堡垒主驾按空格直接召唤原版 `CT_GA`/`T_GA` 地对空导弹。
3. **大目标射线兼容与副驾防自碰**：通过 `data/djzc555/tags/entity_type/tall_target.json`（`replace: false`）追加 `minecraft:horse` 与 `minecraft:villager`，使原版冬战射线枪械支持全高度命中机甲与堡垒；堡垒双副驾座（`pd_bastion_sub_l/r`）独立采用 `minecraft:mule` 并加入 `#djzc444_pd:ray_ignore`，确保副驾探头射击原版/DLC 任意武器均不会误碰自身隐形坐骑。
4. **官方 `djzc.api`（`djzc999`）零覆盖接入**：本 DLC **不再覆盖 `data/djzc444/` 下任何文件**，完全通过宿主官方多 Addon 分槽机制（`storage djzc:api addons` + `addon_slots.djzc444_pd.*` + `djzc999:api/build`）注入动态对话框：
   - 常驻注入：`userbook_label_api`（成员用书「极地潜兵 DLC」）、`op_label_api`（管理用书「极地潜兵管理」）、`op_body_api`（管理用书 DLC 启用状态行）；
   - 启用态注入：`type_choose_status_bar_api`、`type_choose_label_api`（「极地潜兵」）、`tp_system_label_api`（「轨道空降舱」）；关闭 DLC 时自动移除并重建聚合。
   - 启用 DLC（`dlc/enable`）时若宿主处于兼容模式（`api=0`），将自动置 `api djzc.option = 1`（不激活 `djzc999` 示例 Addon 与 `debug=1`）以确保界面立即可见。
5. **对局与兵种生命周期联动**：通过 `#djzc999:on_game_start`、`#djzc999:on_game_end`、`#djzc999:on_class_change`、`#djzc999:on_second` 原生响应开局/结算清理、切兵离队与每秒时钟。


## PVE 防守模式（冬季战场）

- 通过 djzc:api 的 map_selection_label_api、map_selection_body_api 与管理员专区挂载。djzc444_pd.pve_ui 仅保留 30 打开难度设置。玩家直接执行 /function djzc444_pd:pve/ui {id:1} 打开敌军选择，id 为 2 停用，3 停用后选图，4 启用机器人，5 启用劫掠者，11 至 20 设置难度。上述写操作要求原版 /function 权限。原 40 至 49 不再允许普通玩家直接触发。管理员使用 /function djzc444_pd:dialog/pve_eggs_dialog，pve/admin_egg 参数 id 为 41 至 47 单发、48 全套、49 清场。
- djzc444_pd.pve 存储 #enabled、#running、#diff、#wave、#wave_state、#duration、#wave_rem（剩余秒数）、#batch、#hp_mult、#rest 等。#C1 至 #D3 按半秒采样，8 次激活，争夺暂停，无进攻方每次减 1。djzc444_pd.pve_calc 为临时计算。djzc444_pd.pve_lx 记录路线 0 正面、1 北、2 南，pve_lz 记录目标 X，pve_stuck 为绕路剩余秒数，均使用 djzc444_pd 前缀。
- djzc444_pd:pve storage 存储 ui、bar、mob_hp、spawn_pool、cur_sp、dest、target、cell 和 chunks。冬季战场对局期间最多增加 255 个进攻走廊区块的强加载，仅释放本局添加的区块。BossBar 为 djzc444_pd:pve_wave。高难度 8 至 10 波间无休，所有难度共用 1024 只 PVE 怪物的存活上限，重甲与刷怪蛋计入总数。每批为 #batch 乘以非旁观 CT 人数除以 4 后向上取整的组数，零人不增援。满员跳过，不累计欠额。djzc444_pd.pve_calc 中 #players、#groups、#four、#admitted 分别为人数、组数、除数和刷怪蛋初始化时已接纳的数量。A 点前线池通过 cur_sp.exit 从南侧出口增援。
- pd_pve_mob、pd_pve_new 标记敌军和待初始化实体。兵种后缀为 assault、sanlian、berserk、witch、evoker、heavy、captain，分组为 pd_pve_capper、pd_pve_hunter。pd_pve_goal 标记路线实体，另有 pd_pve_center、pd_pve_north、pd_pve_south。pd_pve_bait 仅用于清理旧版本。
- A/B 在 0 可占，1 或 -1 已失守。C/D 在 1 可占，-1 已失守。B+ 或 C+ 为 1 时分别开放 C、D 启动器。沿用宿主 starter_x、x_occupy_by_t 和倒计时结算。

- djzc444_pd.pve_fire 记录掠夺者射击冷却秒数和本模式弹药飞行 tick 数。pd_pve_transfer 标记旧点转场单位，pd_pve_shooter、pd_pve_explosive、pd_pve_aim 用于射线判断和瞄准，pd_pve_projectile、pd_pve_fresh、pd_pve_abort 标识待处理弹药。djzc444_pd:pve 的 shot 保存 Motion 与 Owner。
- 掠夺者在 12 至 42 米内检查弹道，三连火力手在目标附近无友军时发射烟花火箭。飞行期间检查邻近友军，原版弩箭按发射者识别。此保护不覆盖女巫药水或其他范围伤害。

### 1226 mapfix 选兵与传送兼容

只要加载本数据包，PVP、PVE 和 DLC 功能关闭时都会逐人处理宿主未消费的原版请求。T 与 CT 分别使用各自的板载兵坐标和队友范围。潜兵专属 9 号选兵、21 号传送仅在 DLC 启用时处理。djzc.type_choose 的 1 至 8 复用宿主 choose 函数，9 进入潜兵整备。djzc.tp 的 1、2 分别选择最近和随机的非旁观队友，3 至 20 复用宿主对应的 tp 函数与 djzc:map 坐标，21 为潜兵空降。整备区判定仅检查请求者，保留宿主对普通兵种和传送的创造、调试例外。无效区域的请求立即重置，避免复活时意外执行。PVE 选图同步开启宿主扩展 API。手持呼叫器不再取消 PVE 整备。

### PVE 对局隔离与战线推进

- 进入 PVE 后由 djzc:api 的 map_selection_api 挂接 djzc444_pd:dialog/pve_maps。原入口暂存于 djzc444_pd:pve 的 prior_map。pve/ui 的 id 为 2 时退出，为 3 时退出并打开原地图列表。结算自动退出，恢复先前入口。#round_v2 djzc444_pd.pve 用于一次性清除旧版大厅残留开关。
- djzc444_pd:pve_kill 监听玩家击杀 pd_pve_mob，奖励函数立即撤回进度。仅正式防守局 CT 击杀调用 djzc444:score/kill_normal，计入 djzc.score 和 djzc.count_kill。djzc444_pd.pve_msg 为击杀提示剩余 tick。时间条复用 djzc_game:time，波次条同时显示 djzc.time 的分和秒。
- A、B 失守后分别替换 T1、T2 出生点，C 失守后增援集中从 C 出发。djzc444_pd.pve_x 和 djzc444_pd.pve_z 保存进度采样坐标，djzc444_pd.pve_idle 记录连续滞留秒数。远离战斗时尝试侧向绕行，pd_pve_waypoint 仅为瞬时导航标记。

- 堡垒和解放者的交互记录按点击者当前坐骑与 mech_id 校验，空座清除记录。AC-8 以点击者 uid 核对 owner，移除旧临时标签 pd_has_ac_ctrl_tmp。堡垒左键主炮，右键同轴机枪。

## 1229-preview 机械军团

- OP 通过地图选择进入 djzc444_pd:dialog/pve_enemy，先选敌军再选难度。对局中锁定敌军，难度修改仅影响新兵。#bots djzc444_pd.pve 持久记录选择，0 劫掠者，1 机器人。地图入口 id 1 不再直接启动。pve_ui 的 30 仅查看难度。
- djzc444_pd:pve/bot/menu 是管理员测试面板，bot/test 接收 unit 字符串，编号与 docs/机器人配平.md 的 ID 一致。每个单位复用 pd_pve_mob、T 队、击杀和 1024 上限。测试结束用 /function djzc444_pd:pve/admin_egg {id:49}，会清除双方阵营的所有 PVE 敌军。
- 新标签 pd_bot、pd_bot_fresh、pd_bot_skin、pd_bot_<兵种 ID>、pd_bot_<技能>。技能为 rifle、melee、rapid、rocket、deploy、flame、air、ground。ground 复用宿主 GF，air 复用 AF，空中单位不占点、不压启动器。展示部件为载体乘客，每 5 tick 更新近处动画，每 20 tick 回收孤儿。伤害和归属只看载体。重甲由 armor 达到 17 进入原有反装甲检测。
- djzc444_pd.pve_calc 新增临时分数 #skin_clock、#mounted、#pick、#cal、#drop。djzc444_pd:pve 新增 yaw、level、enemy、ui.enemy、ui.level、bar.enemy、bar.level。波次增援按 1/12 概率尝试改由统帅、运输舰或移动工厂部署一名装甲兵或蹂躏者，失败回退正常出怪，不增加总预算。
- 当前分支适配冬季战场 1.0.7.2-RC1，1229-preview 为早期测试环境。原版选兵、传送已按玩家判断，保留仅处理未消费请求的旧版兼容逻辑。未覆盖宿主文件。

### 机械军团部件动画与出场限制

djzc444_pd.bot_x、djzc444_pd.bot_z 记录坐标乘 16，djzc444_pd.bot_phase 记录步态 0 至 4。djzc444_pd.pve_calc 临时分数 #sweep、#move、#xNow、#zNow 用于清理和位移采样，#rate、#carry、#tanks 用于出场预算与限制。pd_joint_<部件> 标记每个展示乘客，pd_stride_0、pd_stride_1 交替，pd_recoil、pd_kick、pd_held 控制后坐和回弹。djzc444_pd:firing 是射击减速修饰器。pd_bot_tank、pd_bot_giant 用于波次数量控制，测试菜单可单独部署。部件使用原版方块物品，custom_model_data.strings[0] 为 pd_<兵种>_<部件>，custom_data 保存 idle、ahead、back 三个姿态。机械材质包可选，按字符串替换模型，未匹配物品回落到原版。
