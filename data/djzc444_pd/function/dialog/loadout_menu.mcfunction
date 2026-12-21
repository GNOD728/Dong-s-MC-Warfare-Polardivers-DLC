function djzc444_pd:dialog/prepare_menu_data
execute if score @s djzc444_pd.preset_lock matches 1 run return run function djzc444_pd:dialog/loadout_dialog_locked with storage djzc444_pd:ui menu
function djzc444_pd:dialog/loadout_dialog with storage djzc444_pd:ui menu
