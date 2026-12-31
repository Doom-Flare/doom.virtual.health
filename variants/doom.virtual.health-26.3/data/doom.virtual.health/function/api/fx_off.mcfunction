# doom.virtual.health:api/fx_off —— 血条与伤害数字一并关闭
data modify storage doom.vh:cfg bar.on set value 0
data modify storage doom.vh:cfg dmg.on set value 0
scoreboard players set #fx.bar dvh.cfg 0
scoreboard players set #fx.dmg dvh.cfg 0
tellraw @s {"text":"[DVH] 血条与伤害数字已关闭","color":"gray"}
