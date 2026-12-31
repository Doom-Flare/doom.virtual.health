# A trusted producer supplies 1/20 mHP units instead of sampling a second time.
$execute unless score @s dvh.ticket matches $(ticket) run return 0
scoreboard players reset @s dvh.ticket
execute unless entity @s[tag=virtual_health_entity,tag=!dvh.dying,tag=!dvh.invulnerable] run return 0
$scoreboard players set @s dvh.base $(units)
execute unless score @s dvh.base matches 1..51200000 run return 0
execute unless score @s dvh.rem_hi matches 0..19999 run scoreboard players set @s dvh.rem_hi 0
execute store result score @s dvh.low run compute default integer {type:add,inputs:[{type:mul,inputs:[{type:floor_mod,left:{type:score,target:{type:context,target:this},score:"dvh.base"},right:20000},{type:score,target:{type:context,target:this},score:"dvh.damage_mult"}]},{type:score,target:{type:context,target:this},score:"dvh.rem_hi"}]}
execute store result score #damage dvh.temp run compute default integer {type:add,inputs:[{type:mul,inputs:[{type:floor_div,left:{type:score,target:{type:context,target:this},score:"dvh.base"},right:20000},{type:score,target:{type:context,target:this},score:"dvh.damage_mult"}]},{type:floor_div,left:{type:score,target:{type:context,target:this},score:"dvh.low"},right:20000}]}
execute store result score @s dvh.rem_hi run compute default integer {type:floor_mod,left:{type:score,target:{type:context,target:this},score:"dvh.low"},right:20000}
execute if score #damage dvh.temp matches 1.. run function doom.virtual.health:internal/damage/commit
return 1
