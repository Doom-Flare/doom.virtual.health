execute unless entity @s[tag=virtual_health_entity] run return 0
execute unless score @s dvh.max_health matches 1.. run return 0
scoreboard players operation #_gp dvh.temp = @s dvh.health
execute if score @s dvh.max_health matches 21474837.. run return run function doom.virtual.health:internal/percentage_large
scoreboard players operation #_gp dvh.temp *= #100 dvh.temp
scoreboard players operation #_gp dvh.temp /= @s dvh.max_health
return run scoreboard players get #_gp dvh.temp
