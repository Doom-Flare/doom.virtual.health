scoreboard players reset @s dvh.wait
execute if data entity @s data.dvh.lock run data modify entity @s Invulnerable set from entity @s data.dvh.lock
data remove entity @s data.dvh.lock
data remove entity @s data.dvh.killer
tag @s remove dvh.dying
