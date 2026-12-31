# Health × 440000, baseline 225280000. Split before multiplying by 1..100000.
# Carry = rem_hi * 16384 + rem_lo, in units of 1/327680000 mHP.
# Old entities acquire the new counters on their first damage event.
execute unless score @s dvh.rem_hi matches 0..19999 run scoreboard players set @s dvh.rem_hi 0
execute unless score @s dvh.rem_lo matches 0..16383 run scoreboard players set @s dvh.rem_lo 0
execute if score @s dvh.raw matches 225279824.. run return run function doom.virtual.health:internal/damage/calc
execute if score @s dvh.raw matches ..225252499 run return run function doom.virtual.health:internal/damage/big
execute store result score @s dvh.residue run compute default integer {type:floor_mod,left:{type:sub,left:225280000,right:{type:score,target:{type:context,target:this},score:"dvh.raw"}},right:22}
execute if score @s dvh.residue matches 8..15 run return run function doom.virtual.health:internal/damage/gap
function doom.virtual.health:internal/damage/aligned
