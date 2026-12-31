execute unless entity @s[tag=virtual_health_entity,tag=dvh.dying] run return fail
$data modify storage doom.vh:life revive set value $(health)
execute store result score #revive dvh.temp run data get storage doom.vh:life revive 1000
data remove storage doom.vh:life revive
execute unless score #revive dvh.temp matches 1.. run return fail
function doom.virtual.health:internal/end_dying
scoreboard players set @s dvh.rem_hi 0
scoreboard players set @s dvh.rem_lo 0
scoreboard players reset @s dvh.ticket
scoreboard players operation @s dvh.health = #revive dvh.temp
scoreboard players operation @s dvh.health < @s dvh.max_health
data modify entity @s Health set value 512f
scoreboard players set @s dvh.prev_hp 1126400
execute if entity @s[tag=dvh.ok.bar] run function doom.virtual.health:fx/bar_sync
