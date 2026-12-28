# A 点原传送位过窄，改由南侧出口部署；保留宿主坐标
data modify storage djzc444_pd:pve spawn_pool append from storage djzc:map tp_a
data modify storage djzc444_pd:pve spawn_pool[-1].exit set value 1b
