# doom.virtual.health:api/fx_untag —— 摘掉 @s 的显示标签（已挂的展示实体会在下一 tick 被摘除）
# 用法：execute as @e[type=zombie] run function doom.virtual.health:api/fx_untag
tag @s remove dvh.bar
tag @s remove dvh.dmgnum
function doom.virtual.health:fx/detach_all
