scoreboard players set @s dvh.base 225280000
scoreboard players operation @s dvh.base -= @s dvh.raw
scoreboard players operation @s dvh.residue = @s dvh.base
scoreboard players operation @s dvh.residue %= #22 dvh.temp
scoreboard players operation @s dvh.base /= #22 dvh.temp
scoreboard players operation @s dvh.base *= #5 dvh.temp
execute if score @s dvh.residue matches 8.. run scoreboard players add @s dvh.base 2
execute if score @s dvh.residue matches 12.. run scoreboard players add @s dvh.base 1
execute if score @s dvh.residue matches 16.. run scoreboard players add @s dvh.base 2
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
