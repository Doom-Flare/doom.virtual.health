scoreboard players set #room dvh.temp 2147483647
scoreboard players operation #room dvh.temp -= @s dvh.total_damage
scoreboard players operation #room dvh.temp < #damage dvh.temp
scoreboard players operation @s dvh.total_damage += #room dvh.temp
function doom.virtual.health:internal/count_damage
execute if data entity @s last_hurt_by_player run function doom.virtual.health:internal/damage/player
scoreboard players operation @s dvh.health -= #damage dvh.temp
execute if entity @s[tag=dvh.dmgnum] run function doom.virtual.health:fx/dmg_pop
execute if score @s dvh.health matches ..0 run scoreboard players set @s dvh.health 0
execute if score @s dvh.health matches 1.. if entity @s[tag=dvh.ok.bar] run function doom.virtual.health:fx/bar_sync
execute if score @s dvh.health matches 0 run return run function doom.virtual.health:internal/trigger_death
