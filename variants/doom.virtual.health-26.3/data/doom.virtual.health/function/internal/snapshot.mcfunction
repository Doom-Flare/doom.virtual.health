# 先把原状态集中在 storage，再写入实体。无属性记录时读取默认基础值。
data modify storage doom.vh:life saved set value {version:1}
execute store result storage doom.vh:life saved.max double 0.000001 run attribute @s minecraft:max_health base get 1000000
execute if data entity @s attributes[{id:"minecraft:max_health"}].base run data modify storage doom.vh:life saved.max set from entity @s attributes[{id:"minecraft:max_health"}].base
data modify storage doom.vh:life saved.hp set from entity @s Health
execute if data entity @s active_effects[{id:"minecraft:resistance"}] run data modify storage doom.vh:life saved.resist set from entity @s active_effects[{id:"minecraft:resistance"}]
execute if entity @s[type=#doom.virtual.health:riding] run data modify storage doom.vh:life saved.slot set value "mainhand"
execute unless entity @s[type=#doom.virtual.health:riding] run data modify storage doom.vh:life saved.slot set value "saddle"
execute if entity @s[type=#doom.virtual.health:riding] if data entity @s equipment.mainhand run data modify storage doom.vh:life saved.old set from entity @s equipment.mainhand
execute unless entity @s[type=#doom.virtual.health:riding] if data entity @s equipment.saddle run data modify storage doom.vh:life saved.old set from entity @s equipment.saddle
data modify entity @s data.dvh_saved set from storage doom.vh:life saved
data remove storage doom.vh:life saved
