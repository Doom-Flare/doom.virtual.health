execute unless entity @s[tag=virtual_health_entity] run return fail
$data modify storage doom.vh:ctx _ set value $(with)
tag @s remove virtual_health_entity
scoreboard players reset @s dvh.ticket
execute if score @s dvh.armor0 matches 1 run attribute @s minecraft:armor modifier remove dvh:zero_armor
scoreboard players set @s dvh.armor0 0
function doom.virtual.health:internal/end_dying
tag @s remove dvh.invulnerable
execute unless data entity @s data.dvh_saved.hp run function doom.virtual.health:internal/legacy_release
execute if data entity @s data.dvh_saved.hp run function doom.virtual.health:internal/restore_snapshot
scoreboard players set #persist dbb.temp 0
execute if entity @s[tag=dbb.has_bossbar] if data entity @s data.dbb.persist store result score #persist dbb.temp run data get entity @s data.dbb.persist
execute if entity @s[tag=dbb.has_bossbar] if score #persist dbb.temp matches 0 run function doom.bossbar:api/remove
function doom.virtual.health:fx/detach_all
data remove entity @s data.dvh
execute unless data storage doom.vh:ctx _.kill run data modify storage doom.vh:ctx _.kill set value 1b
execute if data storage doom.vh:ctx _{kill: 1b} run damage @s 2147483647 minecraft:out_of_world
data remove storage doom.vh:ctx _
