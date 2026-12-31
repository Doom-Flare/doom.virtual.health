# doom.virtual.health:api/hb_on —— 兼容 stub：心跳脉动已从本包移除
# 旧版本命令仍可调用（不会报 Unknown function），但不再产生任何效果；血条不再缩放抖动
tellraw @s {"text":"[DVH] 心跳脉动已移除（血条不再抖动）；心形血条本身即血量指示","color":"gray"}
