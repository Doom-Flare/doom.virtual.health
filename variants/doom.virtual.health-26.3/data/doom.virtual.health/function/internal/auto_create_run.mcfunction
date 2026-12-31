execute unless data storage doom.vh:ctx _.max_health run return 0
execute store result score #_mh dvh.temp run data get storage doom.vh:ctx _.max_health 1000
execute unless score #_mh dvh.temp matches 1.. run return 0
execute store result score #_h dvh.temp run data get storage doom.vh:ctx _.health 1000
data modify storage doom.vh:ctx with set from storage doom.vh:ctx _
execute unless score #_h dvh.temp matches 1.. run data modify storage doom.vh:ctx with.health set from storage doom.vh:ctx with.max_health
function doom.virtual.health:api/create with storage doom.vh:ctx
data remove storage doom.vh:ctx with
data remove storage doom.vh:ctx _
