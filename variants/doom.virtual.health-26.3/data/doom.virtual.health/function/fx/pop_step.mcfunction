# doom.virtual.health:fx/pop_step —— 浮动伤害数字的 tick 延迟器（@s 带 dvh.pop.1）
# 为什么需要它：pop 与 pop_end 若在同一 tick 内跑完，实体数据只有一份快照发到客户端，
# 起点被终点覆盖 ⇒ 补间消失、数字直接不出现。这里用 dvh.fx_t 计数把 pop_end 推到下一 tick。
execute if score @s dvh.fx_t matches 1.. run scoreboard players remove @s dvh.fx_t 1
execute if score @s dvh.fx_t matches 0 run function doom.virtual.health:fx/pop_end
