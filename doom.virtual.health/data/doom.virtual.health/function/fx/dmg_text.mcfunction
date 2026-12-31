# doom.virtual.health:fx/dmg_text —— 拼数值串 $(i).$(f)，把配色搬到 c 供 pop 使用
$data modify storage doom.vh:fxa c set value "$(col)"
$data modify storage doom.vh:fxa v set value "$(i).$(f)"
