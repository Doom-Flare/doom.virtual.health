# doom.virtual.health:api/fx_tag —— 给 @s 打上显示标签
# 用法：execute as @e[type=zombie] run function doom.virtual.health:api/fx_tag {with:{bar:1b,dmg:1b}}
# 两个键都可省略，省略即不处理该项
$data modify storage doom.vh:ctx _ set value $(with)
execute if data storage doom.vh:ctx _{bar:1b} run tag @s add dvh.bar
execute if data storage doom.vh:ctx _{bar:0b} run tag @s remove dvh.bar
execute if data storage doom.vh:ctx _{dmg:1b} run tag @s add dvh.dmgnum
execute if data storage doom.vh:ctx _{dmg:0b} run tag @s remove dvh.dmgnum
data remove storage doom.vh:ctx _
