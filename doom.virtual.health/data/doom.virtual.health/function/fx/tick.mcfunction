# doom.virtual.health:fx/tick —— 每 tick 维护展示实体的挂载状态
execute unless score #fx.bar dvh.cfg matches 1 as @e[tag=dvh.ok.bar] run function doom.virtual.health:fx/detach_bar
execute unless score #fx.dmg dvh.cfg matches 1 as @e[tag=dvh.ok.dmg] run function doom.virtual.health:fx/detach_dmg
execute if score #fx.bar dvh.cfg matches 1 as @e[tag=virtual_health_entity,tag=dvh.bar,tag=!dvh.ok.bar] run function doom.virtual.health:fx/attach_bar
execute if score #fx.dmg dvh.cfg matches 1 as @e[tag=virtual_health_entity,tag=dvh.dmgnum,tag=!dvh.ok.dmg] run function doom.virtual.health:fx/attach_dmg
execute if score #fx.bar dvh.cfg matches 1 as @e[tag=dvh.ok.bar] run function doom.virtual.health:fx/bar_sync
execute as @e[tag=dvh.pop.1] run function doom.virtual.health:fx/pop_step
