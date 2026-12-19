# 信标倒计时结束：熄灭光柱并在正上方 22 格召唤可驾驶鹈鹕-1 缓缓降落
function djzc444_pd:stratagem/fx/beam_kill
execute positioned ~ ~22.0 ~ run function djzc444_pd:stratagem/entries/pelican_transport/deploy_pelican
playsound minecraft:entity.ender_dragon.flap master @a[distance=..80] ~ ~12 ~ 1.2 0.7
kill @s