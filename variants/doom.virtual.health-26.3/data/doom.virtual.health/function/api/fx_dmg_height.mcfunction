# doom.virtual.health:api/fx_dmg_height —— 改伤害数字的上浮终点与显示保持时长
# 用法：function doom.virtual.health:api/fx_dmg_height {with:{t:[0f,3.4f,0f],hold:8}}
# t 默认 [0f,1.5f,0f]（上浮终点，Y 偏移=方块；座位本身已在载体头顶，故数值要小）；hold 默认 4（显形保持的 tick 数，越大越容易看清）
# 只影响之后新起的数字；已在补间的实例不受影响
$data modify storage doom.vh:ctx _ set value $(with)
execute unless data storage doom.vh:ctx _.t run data modify storage doom.vh:ctx _.t set value [0f,1.5f,0f]
execute unless data storage doom.vh:ctx _.hold run data modify storage doom.vh:ctx _.hold set value 4
function doom.virtual.health:fx/dmg_height
data remove storage doom.vh:ctx _
