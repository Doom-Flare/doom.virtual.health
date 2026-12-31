scoreboard players operation #heal_val dvh.temp = @s dvh.temp
scoreboard players operation #heal_val dvh.temp -= #baseline dvh.temp
scoreboard players operation #heal_val dvh.temp *= #t50 dvh.temp
scoreboard players add #heal_val dvh.temp 11
scoreboard players operation #heal_val dvh.temp += @s dvh.rem_heal
scoreboard players operation #rem dvh.temp = #heal_val dvh.temp
scoreboard players operation #rem dvh.temp %= #t22 dvh.temp
scoreboard players operation @s dvh.rem_heal = #rem dvh.temp
scoreboard players operation #heal_val dvh.temp /= #t22 dvh.temp
execute if score #heal_val dvh.temp matches ..0 run return 0
scoreboard players set #room dvh.temp 2147483647
scoreboard players operation #room dvh.temp -= @s dvh.total_healing
scoreboard players operation #room dvh.temp < #heal_val dvh.temp
scoreboard players operation @s dvh.total_healing += #room dvh.temp
scoreboard players operation #room dvh.temp = @s dvh.max_health
scoreboard players operation #room dvh.temp -= @s dvh.health
scoreboard players operation #heal_val dvh.temp < #room dvh.temp
scoreboard players operation #eff_before dvh.temp = @s dvh.health
scoreboard players operation @s dvh.health += #heal_val dvh.temp
scoreboard players operation @s dvh.health < @s dvh.max_health
execute if score @s dvh.health > #eff_before dvh.temp run function doom.virtual.health:internal/count_healing
execute if entity @s[tag=dvh.ok.bar] run function doom.virtual.health:fx/bar_sync
