# 雪球投掷分发：严格按 Item.components.custom_data 精确识别 6 种投掷战备，支持纯红/双绿等任意多球组合。
tag @s remove pd_threw_ok

function djzc444_pd:stratagem/projectile/throw_eagle
execute if entity @s[tag=pd_threw_ok] run return 0

function djzc444_pd:stratagem/projectile/throw_airstrike
execute if entity @s[tag=pd_threw_ok] run return 0

function djzc444_pd:stratagem/projectile/throw_napalm
execute if entity @s[tag=pd_threw_ok] run return 0

function djzc444_pd:stratagem/projectile/throw_sentry
execute if entity @s[tag=pd_threw_ok] run return 0

function djzc444_pd:stratagem/projectile/throw_rocket_sentry
execute if entity @s[tag=pd_threw_ok] run return 0

function djzc444_pd:stratagem/projectile/throw_gas_mines
execute if entity @s[tag=pd_threw_ok] run return 0

function djzc444_pd:stratagem/projectile/throw_mech
execute if entity @s[tag=pd_threw_ok] run return 0

function djzc444_pd:stratagem/projectile/throw_bastion
execute if entity @s[tag=pd_threw_ok] run return 0

function djzc444_pd:stratagem/projectile/throw_frv
execute if entity @s[tag=pd_threw_ok] run return 0

function djzc444_pd:stratagem/projectile/throw_pelican
execute if entity @s[tag=pd_threw_ok] run return 0

function djzc444_pd:stratagem/projectile/throw_laser
execute if entity @s[tag=pd_threw_ok] run return 0

function djzc444_pd:stratagem/projectile/throw_strafing
execute if entity @s[tag=pd_threw_ok] run return 0

function djzc444_pd:stratagem/projectile/throw_flame_sentry
tag @s remove pd_threw_ok
