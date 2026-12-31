scoreboard players set #total dvh.temp 0
function doom.virtual.health:internal/calc_slot {slot:"head"}
function doom.virtual.health:internal/calc_slot {slot:"saddle"}
function doom.virtual.health:internal/calc_slot {slot:"body"}
function doom.virtual.health:internal/calc_slot {slot:"mainhand"}
function doom.virtual.health:internal/calc_slot {slot:"offhand"}
function doom.virtual.health:internal/calc_slot {slot:"chest"}
function doom.virtual.health:internal/calc_slot {slot:"legs"}
function doom.virtual.health:internal/calc_slot {slot:"feet"}
# Keep the base max separate from equipment. Removing a capped bonus must restore the same base.
execute if score #total dvh.temp matches 2147484.. run scoreboard players set #total dvh.temp 2147483
execute if score #total dvh.temp matches ..-2147484 run scoreboard players set #total dvh.temp -2147483
scoreboard players operation #bonus dvh.temp = #total dvh.temp
scoreboard players operation #bonus dvh.temp *= #1000 dvh.temp
execute if score #bonus dvh.temp = @s dvh.saddle_bonus run return 0
scoreboard players operation #base dvh.temp = @s dvh.max_health
execute if score @s dvh.saddle_bonus matches ..-1 run function doom.virtual.health:internal/bonus_room
scoreboard players operation #base dvh.temp -= @s dvh.saddle_bonus
execute if score #base dvh.temp matches ..0 run scoreboard players set #base dvh.temp 1
scoreboard players set #room dvh.temp 2147483647
scoreboard players operation #room dvh.temp -= #base dvh.temp
scoreboard players operation #bonus dvh.temp < #room dvh.temp
scoreboard players operation @s dvh.max_health = #base dvh.temp
scoreboard players operation @s dvh.max_health += #bonus dvh.temp
execute if score @s dvh.max_health matches ..0 run scoreboard players set @s dvh.max_health 1000
scoreboard players operation @s dvh.health < @s dvh.max_health
scoreboard players operation @s dvh.saddle_bonus = @s dvh.max_health
scoreboard players operation @s dvh.saddle_bonus -= #base dvh.temp
execute if entity @s[tag=dvh.ok.bar] run function doom.virtual.health:fx/bar_sync
