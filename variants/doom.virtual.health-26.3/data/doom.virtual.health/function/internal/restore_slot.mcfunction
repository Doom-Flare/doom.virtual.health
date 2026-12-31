execute unless data entity @s data.dvh_saved.written run return 0
data modify storage doom.vh:life check set from entity @s data.dvh_saved.written
$execute store success score #changed dvh.temp run data modify storage doom.vh:life check set from entity @s equipment.$(key)
data remove storage doom.vh:life check
execute if score #changed dvh.temp matches 1 run return 0
$execute unless data entity @s data.dvh_saved.old run item replace entity @s $(slot) with minecraft:air
$execute if data entity @s data.dvh_saved.old run data modify entity @s equipment.$(key) set from entity @s data.dvh_saved.old
