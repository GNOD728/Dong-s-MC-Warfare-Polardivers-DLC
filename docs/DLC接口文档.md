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
| `1` / `2` | 启用 / 禁用极地潜兵 DLC | `djzc444_pd:dlc/enable`, `disable` |
| `3` | 打开 DLC 开关与欢迎菜单 | `djzc444_pd:dlc/menu` |
| `4` / `5` | 静音 / 恢复欢迎弹窗 | `djzc444_pd:dlc/mute`, `unmute` |
| `6` | 打开测试假人刷怪蛋菜单 | `djzc444_pd:dummy/menu` |
| `7`–`10`, `14` | 发放无甲 / 轻甲 / 中甲 / 重甲 / 标准20HP 假人刷怪蛋 | `djzc444_pd:dummy/spawn_*` |
| `11` / `12` | 治愈 / 清理全部假人 | `djzc444_pd:dummy/heal_all`, `clear` |
| `13` | 一键领取无甲+轻+中+重四档假人刷怪蛋 | `djzc444_pd:dummy/spawn_trio` |
| `15` / `16` / `17` | 一键清理载具 / 炮台 / 全部部署物 | `djzc444_pd:admin/clear_*` |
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
