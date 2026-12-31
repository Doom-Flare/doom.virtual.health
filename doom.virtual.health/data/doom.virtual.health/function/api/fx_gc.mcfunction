# doom.virtual.health:api/fx_gc —— 手动回收孤儿展示实体并回报数量
# 孤儿 = 带 dvh.fx.bar / dvh.fx.dmg 标签，但不在任何实体 Passengers 里的展示实体
scoreboard players set #gc.ob dvh.cfg 0
scoreboard players set #gc.od dvh.cfg 0
tag @e[type=minecraft:text_display] remove dvh.gc
execute as @e on passengers if entity @s[type=minecraft:text_display] run tag @s add dvh.gc
execute store result score #gc.ob dvh.cfg run execute if entity @e[type=minecraft:text_display,tag=dvh.fx.bar,tag=!dvh.gc]
execute store result score #gc.od dvh.cfg run execute if entity @e[type=minecraft:text_display,tag=dvh.fx.dmg,tag=!dvh.gc]
execute as @e[type=minecraft:text_display,tag=dvh.fx.bar,tag=!dvh.gc] run kill @s
execute as @e[type=minecraft:text_display,tag=dvh.fx.dmg,tag=!dvh.gc] run kill @s
tag @e[type=minecraft:text_display] remove dvh.gc
execute store result score #gc.rb dvh.cfg run execute if entity @e[type=minecraft:text_display,tag=dvh.fx.bar]
execute store result score #gc.rd dvh.cfg run execute if entity @e[type=minecraft:text_display,tag=dvh.fx.dmg]
tellraw @s [{"text":"[DVH] ","color":"red"},{"text":"孤儿展示实体已回收：血条 ","color":"gray"},{"score":{"name":"#gc.ob","objective":"dvh.cfg"},"color":"yellow"},{"text":" 个 · 伤害数字 ","color":"gray"},{"score":{"name":"#gc.od","objective":"dvh.cfg"},"color":"yellow"},{"text":" 个。现存血条 ","color":"gray"},{"score":{"name":"#gc.rb","objective":"dvh.cfg"},"color":"white"},{"text":" · 伤害数字 ","color":"gray"},{"score":{"name":"#gc.rd","objective":"dvh.cfg"},"color":"white"},{"text":"。","color":"gray"}]
