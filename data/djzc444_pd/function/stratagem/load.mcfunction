# ============================================================
# 极地潜兵 · 战备子系统初始化
# 由 djzc444_pd:load 调用；/reload 时重复执行是安全的。
# ============================================================

# --- 运行期计分板 ---
scoreboard objectives add djzc444_pd.const dummy
scoreboard objectives add djzc444_pd.hud_calc dummy
scoreboard objectives add djzc444_pd.hud_gen dummy
scoreboard objectives add djzc444_pd.snowball minecraft.used:minecraft.snowball
scoreboard objectives add djzc444_pd.crossbow minecraft.used:minecraft.crossbow

# 投掷物/部署物状态（实体计分）
scoreboard objectives add djzc444_pd.pid dummy
scoreboard objectives add djzc444_pd.sentry_id dummy
scoreboard objectives add djzc444_pd.calc dummy
scoreboard objectives add djzc444_pd.px dummy
scoreboard objectives add djzc444_pd.py dummy
scoreboard objectives add djzc444_pd.pz dummy
scoreboard objectives add djzc444_pd.lx dummy
scoreboard objectives add djzc444_pd.ly dummy
scoreboard objectives add djzc444_pd.lz dummy
scoreboard objectives add djzc444_pd.still dummy
scoreboard objectives add djzc444_pd.fuse dummy
scoreboard objectives add djzc444_pd.landed dummy
scoreboard objectives add djzc444_pd.kind dummy
scoreboard objectives add djzc444_pd.owner dummy
scoreboard objectives add djzc444_pd.team dummy
scoreboard objectives add djzc444_pd.life dummy
scoreboard objectives add djzc444_pd.orient dummy

# 8 件战备独立冷却与次数限制（支持纯红、一蓝二绿等任意跨色组合）
scoreboard objectives add djzc444_pd.cd_1 dummy
scoreboard objectives add djzc444_pd.cd_2 dummy
scoreboard objectives add djzc444_pd.cd_3 dummy
scoreboard objectives add djzc444_pd.cd_4 dummy
scoreboard objectives add djzc444_pd.cd_5 dummy
scoreboard objectives add djzc444_pd.cd_6 dummy
scoreboard objectives add djzc444_pd.cd_7 dummy
scoreboard objectives add djzc444_pd.cd_8 dummy
scoreboard objectives add djzc444_pd.cd_9 dummy
scoreboard objectives add djzc444_pd.cd_10 dummy
scoreboard objectives add djzc444_pd.cd_11 dummy
scoreboard objectives add djzc444_pd.cd_12 dummy
scoreboard objectives add djzc444_pd.cd_13 dummy
scoreboard objectives add djzc444_pd.cd_14 dummy
scoreboard objectives add djzc444_pd.cd_15 dummy
scoreboard objectives add djzc444_pd.cd_16 dummy
scoreboard objectives add djzc444_pd.cd_17 dummy
scoreboard objectives add djzc444_pd.u_16 dummy
scoreboard objectives add djzc444_pd.burn dummy
scoreboard objectives add djzc444_pd.u_1 dummy
scoreboard objectives add djzc444_pd.u_2 dummy
scoreboard objectives add djzc444_pd.u_8 dummy
scoreboard objectives add djzc444_pd.u_12 dummy

# AC-8 机炮运行期计分板（弹夹/备弹/射速CD/模式 0=穿甲高爆 1=高射空爆/蹲下换弹计时/弹种标记）
scoreboard objectives add djzc444_pd.ac_mag dummy
scoreboard objectives add djzc444_pd.ac_res dummy
scoreboard objectives add djzc444_pd.ac_cd dummy
scoreboard objectives add djzc444_pd.ac_mode dummy
scoreboard objectives add djzc444_pd.ac_rld dummy
scoreboard objectives add djzc444_pd.ac_rld_max dummy

# 外骨骼机甲运行期计分板（机甲ID / 左右臂弹药 / 左右臂射速CD / 部位损毁标志 / 践踏CD）
scoreboard objectives add djzc444_pd.mech_id dummy
scoreboard objectives add djzc444_pd.m_al dummy
scoreboard objectives add djzc444_pd.m_ar dummy
scoreboard objectives add djzc444_pd.m_cdl dummy
scoreboard objectives add djzc444_pd.m_cdr dummy
scoreboard objectives add djzc444_pd.m_stomp dummy
scoreboard objectives add djzc444_pd.m_flags dummy
scoreboard objectives add djzc444_pd.m_legs dummy

# --- 常量（伪玩家）---
scoreboard players set #2 djzc444_pd.const 2
scoreboard players set #3 djzc444_pd.const 3
scoreboard players set #4 djzc444_pd.const 4
scoreboard players set #7 djzc444_pd.const 7
scoreboard players set #10 djzc444_pd.const 10
scoreboard players set #20 djzc444_pd.const 20
scoreboard players set #30 djzc444_pd.const 30
scoreboard players set #32 djzc444_pd.const 32
scoreboard players set #42 djzc444_pd.const 42
scoreboard players set #45 djzc444_pd.const 45
scoreboard players set #60 djzc444_pd.const 60
scoreboard players set #75 djzc444_pd.const 75
scoreboard players set #90 djzc444_pd.const 90
scoreboard players set #100 djzc444_pd.const 100
scoreboard players set #120 djzc444_pd.const 120
scoreboard players set #165 djzc444_pd.const 165
scoreboard players set #180 djzc444_pd.const 180
scoreboard players set #240 djzc444_pd.const 240
scoreboard players set #380 djzc444_pd.const 380
scoreboard players set #1000 djzc444_pd.const 1000
scoreboard players set #2000 djzc444_pd.const 2000
scoreboard players set #2400 djzc444_pd.const 2400
scoreboard players set #neg1 djzc444_pd.const -1

# 全局唯一编号：跨 reload 保留，避免新投掷物/新哨戒与既有实体撞号。
scoreboard players add #next_pid djzc444_pd.pid 0
scoreboard players add #next_sid djzc444_pd.sentry_id 0
scoreboard players add #next_mid djzc444_pd.mech_id 0

# --- 防止统计值在 reload 后残留 ---
scoreboard players reset * djzc444_pd.snowball
scoreboard players reset * djzc444_pd.crossbow

# --- 运行时存储初始化 ---
# seq 是每位玩家输入串的父节点，必须先存在。
data modify storage djzc444_pd:stratagem seq set value {}
scoreboard players reset * djzc444_pd.seq_len
scoreboard players reset * djzc444_pd.seq_code
scoreboard players reset * djzc444_pd.in_lock

# HUD 代次：每次 reload/重启 +1，玩家凭此判断是否需要重建个人 BossBar。
scoreboard players add #hud_gen djzc444_pd.hud_gen 1

# 机甲专用无碰撞队伍（防止 4 个受击村民挤压主体马导致冰面滑行/乱颤，同时开启 friendlyFire 保证敌我火力皆可摧毁）
team add pd_mech_nocol
team modify pd_mech_nocol collisionRule never
team modify pd_mech_nocol friendlyFire true

function djzc444_pd:stratagem/registry/load
