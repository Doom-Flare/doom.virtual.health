execute unless entity @s[tag=virtual_health_entity] run return fail
$scoreboard players set #eff_scale dvh.temp $(scale)
execute unless score #eff_scale dvh.temp matches 1.. run return fail
$execute store result score $(damage_out) dvh.temp run function doom.virtual.health:api/get_effective_damage
$execute store result score $(healing_out) dvh.temp run function doom.virtual.health:api/get_effective_healing
$scoreboard players operation $(damage_out) dvh.temp /= #eff_scale dvh.temp
$scoreboard players operation $(healing_out) dvh.temp /= #eff_scale dvh.temp
