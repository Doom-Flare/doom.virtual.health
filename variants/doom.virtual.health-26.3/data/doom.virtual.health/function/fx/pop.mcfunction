# doom.virtual.health:fx/pop —— 浮动伤害数字 第 1 阶段（@s = 展示实体）
# 参数：v 数值串 / c 颜色；符号是固定 GUI 图集心形（minecraft:gui / hud/heart/full），原色 #ff1313，不参与配色档位
# 分两阶段的原因：实体数据在 tick 末才同步，一帧只发一份快照。
# 同一 tick 既写起点又写终点，客户端只会收到终点，起点被合并掉 ⇒ 补间消失。
# 所以这里只写「起点 + 时长 0」，终点交给 fx/pop_end 在下一 tick 写。
# dvh.fx_t = 显示保持的 tick 数（cfg dmg.hold，默认 4）；到 0 后 pop_end 才开始上浮淡出
data modify entity @s interpolation_duration set value 0
data modify entity @s transformation.translation set from storage doom.vh:cfg dmg.t0
data modify entity @s transformation.scale set value [1f,1f,1f]
data modify entity @s text_opacity set value -1b
$data modify entity @s text set value [{"atlas":"minecraft:gui","sprite":"hud/heart/full"},{"text":"$(v)","color":"$(c)","bold":true}]
execute store result score @s dvh.fx_t run data get storage doom.vh:cfg dmg.hold
tag @s add dvh.pop.1
