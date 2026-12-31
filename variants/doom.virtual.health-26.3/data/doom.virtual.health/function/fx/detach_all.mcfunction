# doom.virtual.health:fx/detach_all —— 摘掉 @s 身上两个展示实体（不动 dvh.bar / dvh.dmgnum 标签）
# 标签保留：/reload 走 __unload__ → api/remove 时若把标签一并抹掉，重载后血条就再也挂不回来
function doom.virtual.health:fx/detach_bar
function doom.virtual.health:fx/detach_dmg
