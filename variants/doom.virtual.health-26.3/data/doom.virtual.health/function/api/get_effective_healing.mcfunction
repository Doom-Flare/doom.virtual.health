execute unless entity @s[tag=virtual_health_entity] run return 0
execute unless score @s dvh.eff_healing matches 1.. run return 0
return run scoreboard players get @s dvh.eff_healing
