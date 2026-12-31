# doom.virtual.health:api/fx_status —— 查看开关、位移高度与已挂载实体数
scoreboard players set #fx.nb dvh.cfg 0
execute as @e[tag=dvh.ok.bar] run scoreboard players add #fx.nb dvh.cfg 1
scoreboard players set #fx.nd dvh.cfg 0
execute as @e[tag=dvh.ok.dmg] run scoreboard players add #fx.nd dvh.cfg 1
tellraw @s ["",{"text":"=== DVH FX ===","color":"red"},{"text":"\n 血条开关 ","color":"gray"},{"nbt":"bar.on","storage":"doom.vh:cfg","color":"white"},{"text":"\n 伤害数字开关 ","color":"gray"},{"nbt":"dmg.on","storage":"doom.vh:cfg","color":"white"},{"text":"\n 血条位移 ","color":"gray"},{"nbt":"bar.t","storage":"doom.vh:cfg","color":"white"},{"text":"\n 伤害数字终点 ","color":"gray"},{"nbt":"dmg.t1","storage":"doom.vh:cfg","color":"white"},{"text":"\n 伤害数字保持 ","color":"gray"},{"nbt":"dmg.hold","storage":"doom.vh:cfg","color":"white"},{"text":" tick","color":"dark_gray"},{"text":"\n 已挂血条 ","color":"gray"},{"score":{"name":"#fx.nb","objective":"dvh.cfg"},"color":"white"},{"text":"\n 已挂伤害数字 ","color":"gray"},{"score":{"name":"#fx.nd","objective":"dvh.cfg"},"color":"white"}]
