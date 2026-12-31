data remove storage doom.vh:ctx uid_hex
data remove storage doom.vh:ctx b0
data remove storage doom.vh:ctx killer
execute if entity @s[tag=dvh.dying] if data entity @s data.dvh.killer run data modify storage doom.vh:ctx killer set from entity @s data.dvh.killer
execute unless entity @s[tag=dvh.dying] if data entity @s last_hurt_by_mob run data modify storage doom.vh:ctx killer set from entity @s last_hurt_by_mob
execute if data storage doom.vh:ctx killer[0] store result storage doom.vh:ctx uid0 int 1 run data get storage doom.vh:ctx killer[0]
execute if data storage doom.vh:ctx killer[1] store result storage doom.vh:ctx uid1 int 1 run data get storage doom.vh:ctx killer[1]
execute if data storage doom.vh:ctx killer[2] store result storage doom.vh:ctx uid2 int 1 run data get storage doom.vh:ctx killer[2]
execute if data storage doom.vh:ctx killer[3] store result storage doom.vh:ctx uid3 int 1 run data get storage doom.vh:ctx killer[3]
execute if data storage doom.vh:ctx killer[3] run function doom.virtual.health:internal/uuid_hex
execute if data storage doom.vh:ctx b0 run function doom.virtual.health:internal/uuid_join with storage doom.vh:ctx
data remove storage doom.vh:ctx killer
function doom.virtual.health:api/remove {with:{kill:false}}
execute if data storage doom.vh:ctx uid_hex run function doom.virtual.health:internal/damage_attributed with storage doom.vh:ctx
data remove storage doom.vh:ctx uid_hex
data remove storage doom.vh:ctx b0
damage @s 2147483647 minecraft:out_of_world
