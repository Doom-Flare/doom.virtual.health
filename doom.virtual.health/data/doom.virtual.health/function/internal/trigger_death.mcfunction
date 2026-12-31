execute if entity @s[tag=dvh.dying] run return 0
execute if data entity @s data.dvh{on_death:""} run data remove entity @s data.dvh.on_death
scoreboard players reset @s dvh.ticket
scoreboard players set @s dvh.wait 0
execute if data entity @s data.dvh.death_ticks store result score @s dvh.wait run data get entity @s data.dvh.death_ticks
execute if score @s dvh.wait matches 1.. run return run function doom.virtual.health:internal/begin_dying
execute if data entity @s data.dvh.on_death run return run function doom.virtual.health:internal/takeover
function doom.virtual.health:internal/finish_death
