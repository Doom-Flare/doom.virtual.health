# Separate multiples of 100 before scaling the remaining percentage.
execute if score #pct dvh.temp matches ..-101 run scoreboard players set #pct dvh.temp -100
scoreboard players set #whole dvh.temp 0
execute if score #pct dvh.temp matches 101.. run function doom.virtual.health:internal/percentage_whole
scoreboard players operation #t1 dvh.temp = @s dvh.max_health
scoreboard players operation #t2 dvh.temp = @s dvh.max_health
scoreboard players operation #t1 dvh.temp /= #100 dvh.temp
scoreboard players operation #t1 dvh.temp *= #pct dvh.temp
scoreboard players operation #t2 dvh.temp %= #100 dvh.temp
scoreboard players operation #t2 dvh.temp *= #pct dvh.temp
scoreboard players operation #t2 dvh.temp /= #100 dvh.temp
scoreboard players operation #pts dvh.temp = #t1 dvh.temp
scoreboard players operation #pts dvh.temp += #t2 dvh.temp
execute unless score #whole dvh.temp matches 1.. run return 0
scoreboard players set #room dvh.temp 2147483647
scoreboard players operation #room dvh.temp -= #whole dvh.temp
scoreboard players operation #pts dvh.temp < #room dvh.temp
scoreboard players operation #pts dvh.temp += #whole dvh.temp
