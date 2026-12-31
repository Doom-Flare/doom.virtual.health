effect clear @s minecraft:resistance
execute if data entity @s equipment.saddle.components."minecraft:enchantments"."doom.virtual.health:vitality" run data modify storage doom.vh:ctx trigger set from entity @s equipment.saddle
execute if data entity @s equipment.saddle.components."minecraft:enchantments"."doom.virtual.health:vitality" run data remove storage doom.vh:ctx trigger.components."minecraft:enchantments"."doom.virtual.health:vitality"
execute if data entity @s equipment.saddle.components."minecraft:enchantments"."doom.virtual.health:vitality" run data remove storage doom.vh:ctx trigger.components."minecraft:item_model"
execute if data entity @s equipment.saddle.components."minecraft:enchantments"."doom.virtual.health:vitality" run data modify entity @s equipment.saddle set from storage doom.vh:ctx trigger
execute if data entity @s equipment.saddle.components."minecraft:enchantments"."doom.virtual.health:vitality" run data remove storage doom.vh:ctx trigger
execute if data entity @s equipment.mainhand.components."minecraft:enchantments"."doom.virtual.health:vitality" run data modify storage doom.vh:ctx trigger set from entity @s equipment.mainhand
execute if data entity @s equipment.mainhand.components."minecraft:enchantments"."doom.virtual.health:vitality" run data remove storage doom.vh:ctx trigger.components."minecraft:enchantments"."doom.virtual.health:vitality"
execute if data entity @s equipment.mainhand.components."minecraft:enchantments"."doom.virtual.health:vitality" run data remove storage doom.vh:ctx trigger.components."minecraft:item_model"
execute if data entity @s equipment.mainhand.components."minecraft:enchantments"."doom.virtual.health:vitality" run data modify entity @s equipment.mainhand set from storage doom.vh:ctx trigger
execute if data entity @s equipment.mainhand.components."minecraft:enchantments"."doom.virtual.health:vitality" run data remove storage doom.vh:ctx trigger
