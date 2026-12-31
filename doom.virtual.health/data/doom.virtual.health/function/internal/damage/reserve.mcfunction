execute unless entity @s[tag=virtual_health_entity,tag=!dvh.dying,tag=!dvh.invulnerable] run return 0
execute if score #serial dvh.temp matches 2147483647 run return 0
scoreboard players add #serial dvh.temp 1
scoreboard players operation @s dvh.ticket = #serial dvh.temp
return run scoreboard players get @s dvh.ticket
