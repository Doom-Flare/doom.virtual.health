# Read the final request before subtraction. Never overwrite #damage (legacy FX).
scoreboard players operation #eff_delta dvh.temp = #damage dvh.temp
scoreboard players operation #eff_delta dvh.temp < @s dvh.health
execute unless score #eff_delta dvh.temp matches 1.. run return 0
# Existing bindings may lack the counter. Limit the increment before adding.
scoreboard players add @s dvh.eff_damage 0
scoreboard players set #eff_room dvh.temp 2147483647
scoreboard players operation #eff_room dvh.temp -= @s dvh.eff_damage
scoreboard players operation #eff_delta dvh.temp < #eff_room dvh.temp
scoreboard players operation @s dvh.eff_damage += #eff_delta dvh.temp
