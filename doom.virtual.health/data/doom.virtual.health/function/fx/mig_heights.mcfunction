# doom.virtual.health:fx/mig_heights —— 旧默认高度一次性迁移（由 fx/init 在 mig1 未置时调用）
# 旧默认：bar.t=[0f,2.2f,0f] · dmg.t0=[0f,1f,0f] · dmg.t1=[0f,2.4f,0f]
# 新默认：bar.t=[0f,0.25f,0f] · dmg.t0=[0f,0.5f,0f] · dmg.t1=[0f,1.5f,0f]
# 为什么变：/ride 的乘客座位本身就在载体头顶（高度随生物种类变），旧值等于「头顶再往上 2 格」
execute if data storage doom.vh:cfg {bar:{t:[0.0f,2.2f,0.0f]}} run data modify storage doom.vh:cfg bar.t set value [0f,0.25f,0f]
execute if data storage doom.vh:cfg {dmg:{t0:[0.0f,1.0f,0.0f]}} run data modify storage doom.vh:cfg dmg.t0 set value [0f,0.5f,0f]
execute if data storage doom.vh:cfg {dmg:{t1:[0.0f,2.4f,0.0f]}} run data modify storage doom.vh:cfg dmg.t1 set value [0f,1.5f,0f]
data modify storage doom.vh:cfg mig1 set value 1b
