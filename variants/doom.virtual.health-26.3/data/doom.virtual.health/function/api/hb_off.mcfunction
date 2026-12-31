# doom.virtual.health:api/hb_off —— 兼容 stub：心跳脉动已从本包移除
# 旧存档调用它仍然安全；顺手把残留的放大 scale 复位成静止尺寸
execute as @e[tag=dvh.ok.bar] on passengers if entity @s[tag=dvh.fx.bar] run data modify entity @s transformation.scale set from storage doom.vh:fx hbr
tellraw @s {"text":"[DVH] 心跳脉动已移除（血条不再抖动）","color":"gray"}
