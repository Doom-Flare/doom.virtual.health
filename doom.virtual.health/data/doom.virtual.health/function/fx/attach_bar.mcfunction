# doom.virtual.health:fx/attach_bar —— 给 @s 挂一条常驻 text_display 血条
# 常驻乘客：一次挂载，之后只改 text；不在每次刷新时 summon/kill（否则实体反复创建销毁）
# 高度取自 doom.vh:cfg bar.t，是渲染位移不是实体位置 ⇒ 不影响碰撞、不碰 CustomName
execute unless entity @s[tag=dvh.bar] run return 0
execute if entity @s[tag=dvh.ok.bar] run return 0
execute at @s run summon minecraft:text_display ~ ~ ~ {Tags:["dvh.fx.bar","dvh.new"],text:{"text":" "},billboard:"center",see_through:1b,text_opacity:-1b,background:0,default_background:0b,line_width:1000,shadow:0b,interpolation_duration:0,transformation:{translation:[0f,0f,0f],scale:[1f,1f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[tag=dvh.new] run data modify entity @s transformation.translation set from storage doom.vh:cfg bar.t
ride @e[tag=dvh.new,limit=1] mount @s
tag @e[tag=dvh.new] remove dvh.new
tag @s add dvh.ok.bar
scoreboard players set @s dvh.bar_h -1
scoreboard players set @s dvh.bar_m -1
function doom.virtual.health:fx/bar_sync
