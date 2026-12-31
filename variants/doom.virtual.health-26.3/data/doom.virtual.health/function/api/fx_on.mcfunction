# doom.virtual.health:api/fx_on —— 血条与伤害数字一并打开
data modify storage doom.vh:cfg bar.on set value 1
data modify storage doom.vh:cfg dmg.on set value 1
scoreboard players set #fx.bar dvh.cfg 1
scoreboard players set #fx.dmg dvh.cfg 1
tellraw @s {"text":"[DVH] 血条与伤害数字已打开","color":"green"}
