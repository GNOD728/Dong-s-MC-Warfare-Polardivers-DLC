$execute positioned $(x) $(y) $(z) run tag @e[tag=pd_pve_mob,distance=..22] add pd_pve_transfer

$execute positioned $(x) $(y) $(z) as @e[tag=pd_pve_hunter,tag=pd_pve_transfer,distance=..22] run function djzc444_pd:pve/reassign
