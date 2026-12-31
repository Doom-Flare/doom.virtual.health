# doom.virtual.health:fx/dmg_height —— 从 doom.vh:ctx _.t / _.hold 取伤害数字的上浮终点与保持时长
data modify storage doom.vh:cfg dmg.t1 set from storage doom.vh:ctx _.t
execute if data storage doom.vh:ctx _.hold run data modify storage doom.vh:cfg dmg.hold set from storage doom.vh:ctx _.hold
