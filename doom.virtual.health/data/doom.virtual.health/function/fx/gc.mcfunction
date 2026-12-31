# doom.virtual.health:fx/gc —— 回收孤儿展示实体（挂在载体上却已无人认领的那批）
# 背景：detach_bar / detach_dmg 只能杀掉「当前载体身上的乘客」。载体被 kill、区块卸载、
# 或 summon 后 ride 失败（载体已不在）时，text_display 会留在世界里永远不被回收。
# 判定：先把所有「确实挂在某个实体 Passengers 里」的展示实体打上 dvh.gc，
# 再杀掉带 dvh.fx.bar / dvh.fx.dmg 却没有 dvh.gc 的 —— 那就是孤儿。
# 只在 load 与手动 api/fx_gc 调用；不在 tick 里跑（@e on passengers 是全域扫描）。
tag @e[type=minecraft:text_display] remove dvh.gc
execute as @e on passengers if entity @s[type=minecraft:text_display] run tag @s add dvh.gc
execute as @e[type=minecraft:text_display,tag=dvh.fx.bar,tag=!dvh.gc] run kill @s
execute as @e[type=minecraft:text_display,tag=dvh.fx.dmg,tag=!dvh.gc] run kill @s
tag @e[type=minecraft:text_display] remove dvh.gc
