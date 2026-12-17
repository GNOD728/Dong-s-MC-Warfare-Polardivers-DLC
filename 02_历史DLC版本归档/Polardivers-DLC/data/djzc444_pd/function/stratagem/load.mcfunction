# ============================================================
# 极地潜兵 Alpha 1.0 · 战备子系统初始化
# 由 djzc444_pd:load 调用；/reload 时重复执行是安全的。
# ============================================================

# --- 运行期计分板 ---
scoreboard objectives add djzc444_pd.const dummy
scoreboard objectives add djzc444_pd.hud_calc dummy
scoreboard objectives add djzc444_pd.hud_gen dummy
scoreboard objectives add djzc444_pd.egg minecraft.used:minecraft.egg
scoreboard objectives add djzc444_pd.snowball minecraft.used:minecraft.snowball
scoreboard objectives add djzc444_pd.crossbow minecraft.used:minecraft.crossbow

# 投掷物/部署物状态（实体计分）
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

# --- 常量（伪玩家）---
scoreboard players set #10 djzc444_pd.const 10
scoreboard players set #60 djzc444_pd.const 60
scoreboard players set #90 djzc444_pd.const 90
scoreboard players set #100 djzc444_pd.const 100

# --- 防止统计值在 reload 后残留 ---
scoreboard players reset * djzc444_pd.egg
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

function djzc444_pd:stratagem/registry/load
