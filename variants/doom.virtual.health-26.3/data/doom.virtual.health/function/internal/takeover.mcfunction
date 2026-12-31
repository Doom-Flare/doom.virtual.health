data modify storage doom.vh:life cb.on_death set from entity @s data.dvh.on_death
function doom.virtual.health:api/remove {with:{kill:false}}
function doom.virtual.health:internal/execute_on_death with storage doom.vh:life cb
data remove storage doom.vh:life cb
