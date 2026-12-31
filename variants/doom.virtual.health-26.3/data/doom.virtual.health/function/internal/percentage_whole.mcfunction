scoreboard players operation #whole dvh.temp = #pct dvh.temp
scoreboard players operation #whole dvh.temp /= #100 dvh.temp
scoreboard players operation #pct dvh.temp %= #100 dvh.temp
scoreboard players set #limit dvh.temp 2147483647
scoreboard players operation #limit dvh.temp /= @s dvh.max_health
execute if score #whole dvh.temp > #limit dvh.temp run return run scoreboard players set #whole dvh.temp 2147483647
scoreboard players operation #whole dvh.temp *= @s dvh.max_health
