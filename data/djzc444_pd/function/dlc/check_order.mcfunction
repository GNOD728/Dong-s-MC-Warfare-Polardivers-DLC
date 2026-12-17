scoreboard players set #order_chk djzc444_pd.dlc 0
execute if data storage djzc666:flame {caster_team:"pd_order_probe"} run return run data remove storage djzc666:flame caster_team
tellraw @a[tag=!pd_no_prompt] [{text:"▌ 极地潜兵 ",color:"gold",bold:true},{text:"检测到冬战本体数据包排在本 DLC 之后，已自动启用双保险菜单挂载；若需同步 ESC 快捷菜单，可将本 DLC 移至最后 ",color:"yellow"},{text:"[查看数据包顺序]",color:"aqua",underlined:true,click_event:{action:"suggest_command",command:"/datapack list enabled"}}]
