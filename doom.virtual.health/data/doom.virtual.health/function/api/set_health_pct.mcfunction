execute if entity @s[tag=dvh.dying] run return fail
execute unless entity @s[tag=virtual_health_entity] run return fail
$data modify storage doom.vh:ctx _ set value {pct:$(pct)}
scoreboard players set #ok dvh.temp 0
execute store success score #ok dvh.temp store result score #pct dvh.temp run data get storage doom.vh:ctx _.pct 1
data remove storage doom.vh:ctx _
execute if score #ok dvh.temp matches 0 run return fail
execute if score #pct dvh.temp matches 101.. run scoreboard players set #pct dvh.temp 100
execute if score #pct dvh.temp matches ..-1 run scoreboard players set #pct dvh.temp 0
scoreboard players operation #t1 dvh.temp = @s dvh.max_health
scoreboard players operation #t2 dvh.temp = @s dvh.max_health
scoreboard players operation #t1 dvh.temp /= #100 dvh.temp
scoreboard players operation #t1 dvh.temp *= #pct dvh.temp
scoreboard players operation #t2 dvh.temp %= #100 dvh.temp
scoreboard players operation #t2 dvh.temp *= #pct dvh.temp
scoreboard players operation #t2 dvh.temp /= #100 dvh.temp
scoreboard players operation @s dvh.health = #t1 dvh.temp
scoreboard players operation @s dvh.health += #t2 dvh.temp
scoreboard players operation @s dvh.health < @s dvh.max_health
execute if score @s dvh.health matches ..0 run scoreboard players set @s dvh.health 0
execute if entity @s[tag=dvh.ok.bar] run function doom.virtual.health:fx/bar_sync
execute if score @s dvh.health matches 0 run function doom.virtual.health:internal/trigger_death
