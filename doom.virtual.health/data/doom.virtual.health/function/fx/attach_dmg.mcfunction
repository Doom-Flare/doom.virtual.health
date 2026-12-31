# doom.virtual.health:fx/attach_dmg —— 给 @s 挂一个常驻浮动伤害数字展示实体
# 初始 scale 0 ⇒ 不渲染；每次命中只改 text/translation/scale，不 summon 不 kill
execute unless entity @s[tag=dvh.dmgnum] run return 0
execute if entity @s[tag=dvh.ok.dmg] run return 0
execute at @s run summon minecraft:text_display ~ ~ ~ {Tags:["dvh.fx.dmg","dvh.new"],text:{"text":"-0"},billboard:"center",see_through:1b,text_opacity:-1b,background:0,default_background:0b,line_width:1000,shadow:0b,interpolation_duration:0,transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
ride @e[tag=dvh.new,limit=1] mount @s
tag @e[tag=dvh.new] remove dvh.new
tag @s add dvh.ok.dmg
