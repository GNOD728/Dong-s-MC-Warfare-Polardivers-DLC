$forceload remove $(x) $(z)
data remove storage djzc444_pd:pve chunks[-1]
execute if data storage djzc444_pd:pve chunks[-1] run function djzc444_pd:pve/release with storage djzc444_pd:pve chunks[-1]
