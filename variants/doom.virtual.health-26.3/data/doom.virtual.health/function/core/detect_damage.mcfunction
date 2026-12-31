execute if entity @s[tag=dvh.dying] run return run function doom.virtual.health:internal/wait
execute unless entity @s[tag=virtual_health_entity] run return fail
execute store result score @s dvh.raw run data get entity @s Health 440000
execute if score @s dvh.raw matches 225280000 if score @s dvh.prev_hp matches 1126400 run return 0
execute if score @s dvh.ticket matches 1.. run scoreboard players reset @s dvh.ticket
execute if score @s dvh.raw matches ..0 run return 0
execute if entity @s[tag=dvh.invulnerable] run return run data modify entity @s Health set value 512f
scoreboard players operation @s dvh.temp = @s dvh.raw
scoreboard players operation @s dvh.temp /= #200 dvh.temp
execute if score @s dvh.temp < @s dvh.prev_hp if score @s dvh.raw matches ..225279999 run return run function doom.virtual.health:internal/apply_damage
execute if score @s dvh.temp > @s dvh.prev_hp if score @s dvh.raw matches 225280001.. run function doom.virtual.health:internal/apply_heal
data modify entity @s Health set value 512f
scoreboard players set @s dvh.prev_hp 1126400
