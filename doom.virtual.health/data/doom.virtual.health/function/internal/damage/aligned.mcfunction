scoreboard players add @s dvh.base 6
scoreboard players operation @s dvh.base /= #22 dvh.temp
scoreboard players operation @s dvh.base *= #5 dvh.temp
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
