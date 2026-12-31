execute if entity @s[tag=dvh.dying] run return fail
execute unless entity @s[tag=virtual_health_entity] run return fail
$data modify storage doom.vh:ctx _ set value {pct:$(pct)}
scoreboard players set #ok dvh.temp 0
execute store success score #ok dvh.temp store result score #pct dvh.temp run data get storage doom.vh:ctx _.pct 1
data remove storage doom.vh:ctx _
execute if score #ok dvh.temp matches 0 run return fail
function doom.virtual.health:internal/percentage_delta
scoreboard players set #max_safe dvh.temp 2147483647
scoreboard players operation #max_safe dvh.temp -= @s dvh.health
execute if score #max_safe dvh.temp matches ..-1 run scoreboard players set #max_safe dvh.temp 0
execute if score #pts dvh.temp matches 1.. if score #pts dvh.temp > #max_safe dvh.temp run scoreboard players operation #pts dvh.temp = #max_safe dvh.temp
execute if score #pts dvh.temp < #zero dvh.temp if entity @s[tag=dvh.invulnerable] run return fail
execute if score #pts dvh.temp > #zero dvh.temp run function doom.virtual.health:internal/count_total_healing
scoreboard players operation #eff_before dvh.temp = @s dvh.health
scoreboard players operation @s dvh.health += #pts dvh.temp
scoreboard players operation @s dvh.health < @s dvh.max_health
execute if score @s dvh.health > #eff_before dvh.temp run function doom.virtual.health:internal/count_healing
execute if score @s dvh.health matches ..0 run scoreboard players set @s dvh.health 0
execute if entity @s[tag=dvh.ok.bar] run function doom.virtual.health:fx/bar_sync
execute if score @s dvh.health matches 0 run function doom.virtual.health:internal/trigger_death
