# doom.virtual.health:api/fx_bar_off —— 血条开关：关闭（已挂载的血条会在下一 tick 摘除）
data modify storage doom.vh:cfg bar.on set value 0
scoreboard players set #fx.bar dvh.cfg 0
tellraw @s {"text":"[DVH] 血条开关：关闭（已挂载的血条会在下一 tick 摘除）","color":"gray"}
