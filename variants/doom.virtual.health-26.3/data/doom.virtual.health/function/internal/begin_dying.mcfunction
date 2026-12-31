# 先锁定，再发一次回调。回调可同步复活或结束。
tag @s add dvh.dying
scoreboard players set @s dvh.health 0
execute if score @s dvh.wait matches 72001.. run scoreboard players set @s dvh.wait 72000
data modify entity @s data.dvh.lock set from entity @s Invulnerable
execute if data entity @s last_hurt_by_mob run data modify entity @s data.dvh.killer set from entity @s last_hurt_by_mob
data modify entity @s Invulnerable set value 1b
data modify entity @s Health set value 512f
execute if data entity @s data.dvh.on_death at @s run function doom.virtual.health:internal/execute_on_death with entity @s data.dvh
