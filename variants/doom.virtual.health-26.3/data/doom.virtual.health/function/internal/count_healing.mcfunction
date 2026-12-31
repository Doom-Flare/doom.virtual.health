# Measure the actual increase after the max-health clamp.
scoreboard players operation #eff_delta dvh.temp = @s dvh.health
scoreboard players operation #eff_delta dvh.temp -= #eff_before dvh.temp
# Existing bindings may lack the counter. Limit the increment before adding.
scoreboard players add @s dvh.eff_healing 0
scoreboard players set #eff_room dvh.temp 2147483647
scoreboard players operation #eff_room dvh.temp -= @s dvh.eff_healing
scoreboard players operation #eff_delta dvh.temp < #eff_room dvh.temp
scoreboard players operation @s dvh.eff_healing += #eff_delta dvh.temp
