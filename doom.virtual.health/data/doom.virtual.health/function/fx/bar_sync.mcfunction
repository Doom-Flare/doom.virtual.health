# doom.virtual.health:fx/bar_sync —— 把 @s 的 health/max_health 渲染进它的血条乘客
# 签名 = 上次渲染时用的 health/max_health（mHP 原值）。两者都没变就一条都不写。
# 主路径在改血处直接调用（同 tick 精度）；fx/tick 里还有一条兜底调用，用于外部包直接改记分板的情况。
execute unless entity @s[tag=dvh.ok.bar] run return 0
scoreboard players set #bar.h dvh.temp 0
scoreboard players set #bar.m dvh.temp 0
scoreboard players operation #bar.h dvh.temp = @s dvh.health
scoreboard players operation #bar.m dvh.temp = @s dvh.max_health
execute if score #bar.m dvh.temp matches ..0 run return 0
execute if score #bar.h dvh.temp = @s dvh.bar_h if score #bar.m dvh.temp = @s dvh.bar_m run return 0
scoreboard players operation @s dvh.bar_h = #bar.h dvh.temp
scoreboard players operation @s dvh.bar_m = #bar.m dvh.temp
# 防溢出：health×100 会越过 int32 时，把 health 与 max 同除以 10（比例不变，误差 <1%）
execute store result score #bar.p dvh.temp run function doom.virtual.health:api/get_percentage
scoreboard players operation #bar.f dvh.temp = #bar.p dvh.temp
scoreboard players operation #bar.f dvh.temp /= #t10 dvh.temp
scoreboard players set #bar.c dvh.temp 3
execute if score #bar.p dvh.temp matches ..74 run scoreboard players set #bar.c dvh.temp 2
execute if score #bar.p dvh.temp matches ..49 run scoreboard players set #bar.c dvh.temp 1
execute if score #bar.p dvh.temp matches ..24 run scoreboard players set #bar.c dvh.temp 0
execute store result storage doom.vh:fxa f int 1 run scoreboard players get #bar.f dvh.temp
execute store result storage doom.vh:fxa c int 1 run scoreboard players get #bar.c dvh.temp
function doom.virtual.health:fx/bar_pick with storage doom.vh:fxa
function doom.virtual.health:fx/bar_col with storage doom.vh:fxa
scoreboard players operation #bar.h dvh.temp /= #1000 dvh.temp
scoreboard players operation #bar.m dvh.temp /= #1000 dvh.temp
execute store result storage doom.vh:fxa hp int 1 run scoreboard players get #bar.h dvh.temp
execute store result storage doom.vh:fxa mx int 1 run scoreboard players get #bar.m dvh.temp
execute store result storage doom.vh:fxa pct int 1 run scoreboard players get #bar.p dvh.temp
execute as @s on passengers if entity @s[tag=dvh.fx.bar] run function doom.virtual.health:fx/bar_draw with storage doom.vh:fxa
function doom.virtual.health:fx/fxa_clear
