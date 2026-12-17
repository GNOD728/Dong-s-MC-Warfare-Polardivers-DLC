# 30 秒寿命到期：烟尘 + 音效后移除本体与装饰件。
particle minecraft:smoke ~ ~1 ~ 0.3 0.5 0.3 0.02 20 force
playsound minecraft:block.beacon.deactivate master @a[distance=..32] ~ ~ ~ 0.8 1.2
function djzc444_pd:stratagem/entries/sentry_mg43/remove
