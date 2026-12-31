# doom.virtual.health:fx/bar_draw —— @s = 血条展示实体；用 doom.vh:fxa 重写文本
# 参数：b 条图形 / bc 条色 / pct 百分比 / hp 当前 HP / mx 上限 HP
$data modify entity @s text set value [{"text":"$(b)","color":"$(bc)"},{"text":" ","color":"white"},{"text":"$(pct)%","color":"white"},{"text":" ","color":"dark_gray"},{"text":"$(hp)/$(mx)","color":"gray"}]
