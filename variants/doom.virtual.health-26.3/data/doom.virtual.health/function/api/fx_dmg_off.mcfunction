# doom.virtual.health:api/fx_dmg_off —— 伤害数字开关：关闭（已挂载的伤害数字实体会在下一 tick 摘除）
data modify storage doom.vh:cfg dmg.on set value 0
scoreboard players set #fx.dmg dvh.cfg 0
tellraw @s {"text":"[DVH] 伤害数字开关：关闭（已挂载的伤害数字实体会在下一 tick 摘除）","color":"gray"}
