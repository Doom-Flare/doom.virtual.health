# doom.virtual.health:fx/detach_bar —— 摘掉 @s 身上的血条展示实体
execute as @s on passengers if entity @s[tag=dvh.fx.bar] run kill @s
tag @s remove dvh.ok.bar
scoreboard players reset @s dvh.bar_h
scoreboard players reset @s dvh.bar_m
