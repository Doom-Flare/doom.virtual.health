function doom.virtual.health:internal/damage/run
data modify entity @s Health set value 512f
scoreboard players set @s dvh.prev_hp 1126400
execute if score #damage dvh.temp matches 1.. run return run function doom.virtual.health:internal/damage/commit
