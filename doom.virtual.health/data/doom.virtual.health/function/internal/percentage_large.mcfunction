# M = 100q+r. If q > r then p = floor(H/q) overshoots by at most 1.
# Subtract 1 exactly when 100*(H mod q) < p*r. Both products fit in int32.
scoreboard players operation #den dvh.temp = @s dvh.max_health
scoreboard players operation #den dvh.temp /= #100 dvh.temp
scoreboard players operation #_gp dvh.temp /= #den dvh.temp
scoreboard players operation #tail dvh.temp = @s dvh.health
scoreboard players operation #tail dvh.temp %= #den dvh.temp
scoreboard players operation #tail dvh.temp *= #100 dvh.temp
scoreboard players operation #cut dvh.temp = @s dvh.max_health
scoreboard players operation #cut dvh.temp %= #100 dvh.temp
scoreboard players operation #cut dvh.temp *= #_gp dvh.temp
execute if score #tail dvh.temp < #cut dvh.temp run scoreboard players remove #_gp dvh.temp 1
return run scoreboard players get #_gp dvh.temp
