# doom.virtual.health:fx/bar_height —— 从 doom.vh:ctx _.t 取新的血条位移，广播给所有已挂血条
# 位移只是渲染偏移：实体 Pos、碰撞体、CustomName 全部不动
data modify storage doom.vh:cfg bar.t set from storage doom.vh:ctx _.t
execute as @e[tag=dvh.ok.bar] on passengers if entity @s[tag=dvh.fx.bar] run data modify entity @s transformation.translation set from storage doom.vh:cfg bar.t
