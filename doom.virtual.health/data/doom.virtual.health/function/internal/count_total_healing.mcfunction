scoreboard players set #room dvh.temp 2147483647
scoreboard players operation #room dvh.temp -= @s dvh.total_healing
scoreboard players operation #room dvh.temp < #pts dvh.temp
scoreboard players operation @s dvh.total_healing += #room dvh.temp
