# 只处理自己写过的槽位。换装或组件发生变化时不覆盖新物品。
execute if data entity @s data.dvh_saved{slot:"mainhand"} if data entity @s equipment.mainhand run function doom.virtual.health:internal/restore_slot {key:"mainhand",slot:"weapon.mainhand"}
execute if data entity @s data.dvh_saved{slot:"saddle"} if data entity @s equipment.saddle run function doom.virtual.health:internal/restore_slot {key:"saddle",slot:"saddle"}
execute if data entity @s data.dvh_saved.max run function doom.virtual.health:internal/restore_base with entity @s data.dvh_saved
data modify entity @s Health set from entity @s data.dvh_saved.hp
execute if data entity @s active_effects[{id:"minecraft:resistance",amplifier:3b,duration:-1}] run effect clear @s minecraft:resistance
execute unless data entity @s active_effects[{id:"minecraft:resistance"}] if data entity @s data.dvh_saved.resist run data modify entity @s active_effects append from entity @s data.dvh_saved.resist
data remove entity @s data.dvh_saved
