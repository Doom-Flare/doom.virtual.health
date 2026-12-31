execute unless entity @s[tag=virtual_health_entity] run return fail
$data modify storage doom.vh:ctx _ set value {hp:$(max_health)}
scoreboard players set #ok dvh.temp 0
execute store success score #ok dvh.temp store result score #res dvh.temp run data get storage doom.vh:ctx _.hp 1000
data remove storage doom.vh:ctx _
execute if score #ok dvh.temp matches 0 run return fail
scoreboard players operation @s dvh.max_health = #res dvh.temp
execute if score @s dvh.max_health matches ..0 run scoreboard players set @s dvh.max_health 1000
scoreboard players operation @s dvh.health < @s dvh.max_health
execute if entity @s[tag=dvh.ok.bar] run function doom.virtual.health:fx/bar_sync
