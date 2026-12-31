# doom.virtual.health:api/fx_bar_on —— 血条开关：打开（生物仍需带 dvh.bar 标签才会挂载）
data modify storage doom.vh:cfg bar.on set value 1
scoreboard players set #fx.bar dvh.cfg 1
tellraw @s {"text":"[DVH] 血条开关：打开（生物仍需带 dvh.bar 标签才会挂载）","color":"gray"}
