# doom.virtual.health:api/fx_bar_height —— 改血条相对高度（Y 偏移，单位=方块）
# 用法：function doom.virtual.health:api/fx_bar_height {with:{t:[0f,3f,0f]}}
# 默认 0.25f（座位之上 0.25 格；座位本身已在载体头顶）；改完立刻广播给所有已挂血条，无需重挂
$data modify storage doom.vh:ctx _ set value $(with)
execute unless data storage doom.vh:ctx _.t run data modify storage doom.vh:ctx _.t set value [0f,0.25f,0f]
function doom.virtual.health:fx/bar_height
data remove storage doom.vh:ctx _
