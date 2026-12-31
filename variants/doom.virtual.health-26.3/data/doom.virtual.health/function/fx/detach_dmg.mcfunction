# doom.virtual.health:fx/detach_dmg —— 摘掉 @s 身上的浮动伤害数字展示实体
execute as @s on passengers if entity @s[tag=dvh.fx.dmg] run kill @s
tag @s remove dvh.ok.dmg
