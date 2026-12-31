scoreboard players set #room dvh.temp 2147483647
scoreboard players operation #room dvh.temp -= @s dvh.player_damage
scoreboard players operation #room dvh.temp < #damage dvh.temp
scoreboard players operation @s dvh.player_damage += #room dvh.temp
