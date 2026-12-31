# doom.virtual.health:api/fx_dmg_on —— 伤害数字开关：打开（生物仍需带 dvh.dmgnum 标签才会显示）
data modify storage doom.vh:cfg dmg.on set value 1
scoreboard players set #fx.dmg dvh.cfg 1
tellraw @s {"text":"[DVH] 伤害数字开关：打开（生物仍需带 dvh.dmgnum 标签才会显示）","color":"gray"}
