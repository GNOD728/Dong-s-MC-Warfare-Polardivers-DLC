execute unless data storage djzc:api addons run data modify storage djzc:api addons set value []
execute unless data storage djzc:api addon_slots run data modify storage djzc:api addon_slots set value {}
execute unless data storage djzc:api addon_registered run data modify storage djzc:api addon_registered set value {}
execute unless data storage djzc:api addon_slots.djzc444_pd run data modify storage djzc:api addon_slots.djzc444_pd set value {}
execute unless data storage djzc:api addon_registered.djzc444_pd run data modify storage djzc:api addons append value "djzc444_pd"
data modify storage djzc:api addon_registered.djzc444_pd set value 1b
function djzc444_pd:api/sync_slots
