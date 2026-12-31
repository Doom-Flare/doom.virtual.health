# doom.virtual.health:fx/dmg_pop —— 把本次伤害渲染成浮动数字（@s = 受伤生物，入参 #damage = mHP）
# 双门：全局开关 #fx.dmg=1 + 生物带 dvh.dmgnum 标签；任一不满足则一条都不跑
execute unless score #fx.dmg dvh.cfg matches 1 run return 0
execute unless entity @s[tag=dvh.dmgnum] run return 0
execute if entity @s[tag=!dvh.ok.dmg] run function doom.virtual.health:fx/attach_dmg
execute unless entity @s[tag=dvh.ok.dmg] run return 0
# mHP -> 显示值：整数位 = mHP/1000，十分位 = (mHP/100)%10
scoreboard players set #dp.i dvh.temp 0
scoreboard players set #dp.f dvh.temp 0
scoreboard players set #dp.q dvh.temp 0
scoreboard players set #dp.c dvh.temp 0
scoreboard players operation #dp.q dvh.temp = #damage dvh.temp
scoreboard players operation #dp.q dvh.temp /= #100 dvh.temp
scoreboard players operation #dp.i dvh.temp = #dp.q dvh.temp
scoreboard players operation #dp.i dvh.temp /= #t10 dvh.temp
scoreboard players operation #dp.f dvh.temp = #dp.q dvh.temp
scoreboard players operation #dp.f dvh.temp %= #t10 dvh.temp
# 配色四档（十分位口径）：<0.5 暗红 / 0.5-1.9 红 / 2.0-4.9 亮红 / >=5.0 猩红（符号是固定 GUI 图集心形 hud/heart/full（原色），不随档位变）
execute if score #dp.q dvh.temp matches 5000.. run scoreboard players set #dp.c dvh.temp 3
execute if score #dp.q dvh.temp matches 2000..4999 run scoreboard players set #dp.c dvh.temp 2
execute if score #dp.q dvh.temp matches 500..1999 run scoreboard players set #dp.c dvh.temp 1
execute store result storage doom.vh:fxa c int 1 run scoreboard players get #dp.c dvh.temp
function doom.virtual.health:fx/dmg_pick with storage doom.vh:fxa
execute store result storage doom.vh:fxa i int 1 run scoreboard players get #dp.i dvh.temp
execute store result storage doom.vh:fxa f int 1 run scoreboard players get #dp.f dvh.temp
function doom.virtual.health:fx/dmg_text with storage doom.vh:fxa
execute as @s on passengers if entity @s[tag=dvh.fx.dmg] run function doom.virtual.health:fx/pop with storage doom.vh:fxa
function doom.virtual.health:fx/fxa_clear
