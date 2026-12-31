# doom.virtual.health:fx/pop_end —— 浮动伤害数字 第 2 阶段（@s 带 dvh.pop.1）
# 终点 = 上浮到 dmg.t1 + 缩放归零（淡出 16 tick = 0.8s）；补间跑完实体停在终点，不渲染、零开销
tag @s remove dvh.pop.1
data modify entity @s interpolation_duration set value 16
data modify entity @s transformation.translation set from storage doom.vh:cfg dmg.t1
data modify entity @s transformation.scale set value [0f,0f,0f]
