# doom.virtual.health:fx/init —— 浮动伤害数字 / 自定义血条：查找表、默认配置、开关缓存
# 由 __load__ 在 core/setup 之后调用；/reload 会再跑一次
# 配置与开关的权威来源是 doom.vh:cfg（storage 不随 /reload 清空），objective 只是热路径缓存
# bar 索引 0..10 = 实心格数，每串恒 10 个方块字符（█ 实心 9px / ░ 空心 8px，与 v3.2.0 一致）
# 满条 10 格约 88px；连后缀约 176 逻辑像素，远小于 text_display 的 line_width
data modify storage doom.vh:fx bar set value ["░░░░░░░░░░","█░░░░░░░░░","██░░░░░░░░","███░░░░░░░","████░░░░░░","█████░░░░░","██████░░░░","███████░░░","████████░░","█████████░","██████████"]
# 血条配色 0..3 = 濒死红 / 低血橙 / 中血黄 / 健康绿（按当前血量百分比选，见 bar_sync）
data modify storage doom.vh:fx bcol set value ["#FF1744","#FF6D00","#FFD600","#55FF55"]
# 伤害数字配色 0..3 = 暗红 / 红 / 亮红 / 猩红（按伤害量级选，打得越重越亮；全部为红色系）
data modify storage doom.vh:fx color set value ["#8B1A1A","#B71C1C","#E53935","#FF1744"]
# 血条静止尺寸：心跳脉动已移除，这里仍把已挂载血条的 scale 复位到 1，防止老存档卡在放大态
data modify storage doom.vh:fx hbr set value [1f,1f,1f]
# 默认全关；t0/t1 是上浮起点与终点的位移向量，bar.t 是血条相对高度
# ⚠ 这三个 y 是「相对乘客座位」的渲染位移，而 /ride 的座位本身就在载体头顶（高度随生物种类变）
#   ⇒ 数值必须小；写成 2.2 会让僵尸的血条飘到头顶两格外。默认值按「座位之上 0.25 格」定
# 逐键兜底：老存档里 cfg 可能只写了 on 而缺 t0/t1，缺哪个补哪个（data modify … set value 会自动建中间 compound）
execute unless data storage doom.vh:cfg dmg.on run data modify storage doom.vh:cfg dmg.on set value 0
execute unless data storage doom.vh:cfg dmg.t0 run data modify storage doom.vh:cfg dmg.t0 set value [0f,0.5f,0f]
execute unless data storage doom.vh:cfg dmg.t1 run data modify storage doom.vh:cfg dmg.t1 set value [0f,1.5f,0f]
execute unless data storage doom.vh:cfg dmg.hold run data modify storage doom.vh:cfg dmg.hold set value 4
execute unless data storage doom.vh:cfg bar.on run data modify storage doom.vh:cfg bar.on set value 0
execute unless data storage doom.vh:cfg bar.t run data modify storage doom.vh:cfg bar.t set value [0f,0.25f,0f]
# 一次性迁移（只跑一次，用 mig1 旗标挡住）：老存档的 cfg 已写死旧默认高度（2.2 / 1.0 / 2.4），
# 逐键兜底不会碰已存在的键，所以按「恰好等于旧值」精确匹配覆盖成新值。
# 带旗标是因为玩家可能故意设成 2.2 —— 旗标保证迁移只发生一次，之后怎么调都不会被改回去。
execute unless data storage doom.vh:cfg mig1 run function doom.virtual.health:fx/mig_heights
# 把 storage 里的开关读回 objective（objective 在 /reload 时被重建，storage 不会丢）
execute store result score #fx.dmg dvh.cfg run data get storage doom.vh:cfg dmg.on
execute store result score #fx.bar dvh.cfg run data get storage doom.vh:cfg bar.on
# 已挂着的展示实体不会因 reload 重挂，这里把外观三件套广播一遍（只改渲染，不动 Pos / 碰撞 / CustomName）
# translation 跟 cfg 走；line_width 与 default_background 是固定值 —— 早期版本建出来的实体还是 200 宽 + 默认底板，
# 不补这两条，老存档升级后血条会折行、伤害数字会带白底
execute as @e[tag=dvh.fx.bar] run data modify entity @s transformation.translation set from storage doom.vh:cfg bar.t
execute as @e[tag=dvh.fx.bar] run data modify entity @s transformation.scale set from storage doom.vh:fx hbr
execute as @e[tag=dvh.fx.bar] run data modify entity @s line_width set value 1000
execute as @e[tag=dvh.fx.bar] run data modify entity @s default_background set value 0b
execute as @e[tag=dvh.fx.dmg] run data modify entity @s line_width set value 1000
execute as @e[tag=dvh.fx.dmg] run data modify entity @s default_background set value 0b
function doom.virtual.health:fx/fxa_clear
