# A trusted producer supplies 1/20 mHP units instead of sampling a second time.
$execute unless score @s dvh.ticket matches $(ticket) run return 0
scoreboard players reset @s dvh.ticket
execute unless entity @s[tag=virtual_health_entity,tag=!dvh.dying,tag=!dvh.invulnerable] run return 0
$scoreboard players set @s dvh.base $(units)
execute unless score @s dvh.base matches 1..51200000 run return 0
execute unless score @s dvh.rem_hi matches 0..19999 run scoreboard players set @s dvh.rem_hi 0
scoreboard players operation #damage dvh.temp = @s dvh.base
scoreboard players operation #damage dvh.temp /= #20000 dvh.temp
scoreboard players operation #damage dvh.temp *= @s dvh.damage_mult
scoreboard players operation @s dvh.low = @s dvh.base
scoreboard players operation @s dvh.low %= #20000 dvh.temp
scoreboard players operation @s dvh.low *= @s dvh.damage_mult
scoreboard players operation @s dvh.low += @s dvh.rem_hi
scoreboard players operation @s dvh.rem_hi = @s dvh.low
scoreboard players operation @s dvh.rem_hi %= #20000 dvh.temp
scoreboard players operation @s dvh.low /= #20000 dvh.temp
scoreboard players operation #damage dvh.temp += @s dvh.low
execute if score #damage dvh.temp matches 1.. run function doom.virtual.health:internal/damage/commit
return 1
