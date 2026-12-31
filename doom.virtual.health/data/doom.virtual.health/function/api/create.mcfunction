execute if entity @s[tag=virtual_health_entity] run return fail
execute if entity @s[type=player] run return fail
execute unless data entity @s Health run return fail
$data modify storage doom.vh:ctx _ set value $(with)
function doom.virtual.health:internal/snapshot
execute unless data entity @s data.dvh_saved.hp run return fail
tag @s add virtual_health_entity
execute if data storage doom.vh:ctx _.death_ticks run data modify entity @s data.dvh.death_ticks set from storage doom.vh:ctx _.death_ticks
execute store result score @s dvh.max_health run data get storage doom.vh:ctx _.max_health 1000
execute if score @s dvh.max_health matches ..0 run scoreboard players set @s dvh.max_health 1000
execute store result score @s dvh.health run data get storage doom.vh:ctx _.health 1000
scoreboard players operation @s dvh.health < @s dvh.max_health
scoreboard players set @s dvh.total_damage 0
scoreboard players set @s dvh.total_healing 0
scoreboard players set @s dvh.eff_damage 0
scoreboard players set @s dvh.eff_healing 0
scoreboard players set @s dvh.player_damage 0
scoreboard players set @s dvh.rem_damage 0
scoreboard players set @s dvh.rem_hi 0
scoreboard players set @s dvh.rem_lo 0
scoreboard players reset @s dvh.ticket
scoreboard players set @s dvh.saddle_bonus 0
scoreboard players set @s dvh.damage_mult 1000
scoreboard players set @s dvh.rem_heal 0
data remove entity @s data.dvh.on_death
data modify entity @s data.dvh.on_death set from storage doom.vh:ctx _.on_death
attribute @s max_health base set 1024
# 护甲归零：DVH 的伤害标度（Health×2200 → ×50 → /22）只补偿了 resistance 的 0.2 倍，
# 没有补偿原版护甲削减，导致 armor 7 打出 8 点却记 7.0、armor 10 记 6.1。
# add_multiplied_total -1 把 armor 总值乘 0，player_attack 与 generic 都回到干净标度。
execute unless score @s dvh.armor0 matches 1 run attribute @s minecraft:armor modifier add dvh:zero_armor -1 add_multiplied_total
execute unless score @s dvh.armor0 matches 1 run scoreboard players set @s dvh.armor0 1
# resistance 用 infinite（duration = -1），不再写 999999
execute if data entity @s data.dvh_saved.resist run effect clear @s minecraft:resistance
effect give @s minecraft:resistance infinite 3 true
scoreboard players set @s dvh.prev_hp 1126400
data modify entity @s Health set value 512f
function doom.virtual.health:api/apply_trigger
execute if data entity @s data.dvh_saved{slot:"mainhand"} run data modify entity @s data.dvh_saved.written set from entity @s equipment.mainhand
execute if data entity @s data.dvh_saved{slot:"saddle"} run data modify entity @s data.dvh_saved.written set from entity @s equipment.saddle
execute if score @s dvh.health matches ..0 run scoreboard players set @s dvh.health 0
execute if score @s dvh.health matches 0 run function doom.virtual.health:internal/trigger_death
execute if entity @s[tag=virtual_health_entity] if entity @s[tag=dvh.bar] run function doom.virtual.health:fx/attach_bar
execute if entity @s[tag=virtual_health_entity] if entity @s[tag=dvh.dmgnum] run function doom.virtual.health:fx/attach_dmg
data remove storage doom.vh:ctx _
