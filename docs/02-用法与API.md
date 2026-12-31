# 血量与 API 参考

[doom.virtual.health](../README.md) · [v3.2.2](https://github.com/Doom-Flare/doom.virtual.health/releases/tag/v3.2.2) · [English](02-用法与API.en.md)

## 单位和执行者

以目标实体的身份运行 `doom.virtual.health:api/` 下的函数。玩家不能注册。Bossbar 使用独立的 `doom.bossbar:api/` 命名空间。聊天栏命令带 `/`，放进 mcfunction 文件时删去行首 `/`。

HP 参数支持小数，较大的小数建议用双精度后缀 `d`。`1 HP = 1000 mHP`。`get_health` 舍去小数，`get_health_mhp` 返回整数原值。用[首页的猪](../README.md)执行下面三条命令，最后读回 `2147483647`。

```mcfunction
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/set_max_health {max_health:2147483.647d}
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/set_health {health:2147483.647d}
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/get_health_mhp
```

## 如何读懂结果

- `get_percentage` 返回向下取整的百分比。最大血量为 2,147,483,647 mHP 时，设置 50% 得 1,073,741,823 mHP，读取为 49%。再加 1 mHP 就是 50%。
- 93 mHP 的生物先后结算 50 和 45 mHP，累计伤害是 95，有效伤害是 93。有效治疗同样只记实际补回的部分。累计分数达到 2,147,483,647 后保持饱和。
- `set_health` 直接赋值，负数 `add_health` 直接扣血，两者不产生原版受击事件。正数 `add_health` 在整数保护后计入治疗。统计接口的除数请用正整数，`scale:1` 读 mHP，`scale:1000` 读整 HP。
- `mult:500` 表示半伤，`mult:1000` 表示原倍率。百分比判定先计算 `floor(最大 mHP × 百分比 ÷ 100)` 再比较，区间判定含两个端点。
- `api/sync/equipment_bonus` 由装备触发器调用。`hb_on` 和 `hb_off` 保留给旧调用方。显示效果与死亡回调另见[配置](03-配置.md)。

### doom.virtual.health

实体操作用 `execute as` 指定目标。先调用 `api/create` 再读取血量。全局 FX 开关无需指定生物。

| 函数 | 参数 | 说明 |
| ---- | ---- | ---- |
| `api/create` | `{with:{max_health, health, on_death?, death_ticks?}}` | 注册虚拟血量（重复调用 return fail） |
| `api/remove` | `{with:{kill:false}}` | 移除虚拟血量；`kill:1b` 同时杀死实体（默认 1b） |
| `api/add_health` | `{points:number}` | 加减血量，正=治疗/负=伤害（单位 HP） |
| `api/add_health_pct` | `{pct:int}` | 按最大血量百分比加减 |
| `api/set_health` | `{health:number}` | 强制设定血量（HP 单位，≤0 触发死亡） |
| `api/set_health_pct` | `{pct:int}` | 按最大血量百分比设定（[0,100]） |
| `api/set_max_health` | `{max_health:number}` | 设定最大血量（HP 单位，结果非正时重设为 1 HP） |
| `api/add_max_health` | `{points:number}` | 增加最大血量（HP 单位，结果非正时重设为 1 HP） |
| `api/add_max_health_pct` | `{pct:int}` | 按最大血量百分比增加 |
| `api/get_health` | (无，store result) | 当前血量（HP，÷1000） |
| `api/get_health_mhp` | (无，store result) | 当前血量（mHP 原始值） |
| `api/get_max_health` | (无，store result) | 最大血量（HP） |
| `api/get_max_health_mhp` | (无，store result) | 最大血量（mHP） |
| `api/get_percentage` | (无，store result) | 当前血量百分比 [0,100] |
| `api/get_total_damage` | (无，store result) | 累计受伤 (mHP) |
| `api/get_total_healing` | (无，store result) | 累计治疗 (mHP) |
| `api/get_player_damage` | (无，store result) | 玩家造成的累计伤害 (mHP) |
| `api/get_effective_damage` / `api/get_effective_healing` | 无 | 实际扣血或回血，单位 mHP |
| `api/get_effective_stats` | `{damage_out,healing_out,scale}` | 将有效统计写到两个分数持有者，除数须为正数 |
| `api/revive` / `api/finish_death` | `{health:10}` / 无 | 濒死期间复活或立即结算死亡 |
| `api/get_stats` | `{damage_out, healing_out, scale}` | 将累计统计写入两个计分板并除以 scale |
| `api/set_invulnerable` | `{state:1b/0b}` | 设置无敌状态（阻止虚拟伤害结算，原版致死仍可能发生） |
| `api/set_damage_mult` | `{mult:int}` | 设置伤害倍率（×1000，范围 [1, 100000]） |
| `api/apply_trigger` | (无) | 按实体类型分配 vitality 附魔触发器槽位 |
| `api/debug` | (无) | 打印调试信息到聊天栏 |
| `debug` | (无) | 打印详细调试信息（含 bossbar/on_death） |
| `dvhentity` | `{target}` | 向指定玩家打印实体状态（`{target:"@s"}`） |
| `api/fx_on` / `api/fx_off` | (无) | 一次性开关血条与伤害数字（两个开关同时置位） |
| `api/fx_bar_on` / `api/fx_bar_off` | (无) | 只开关血条 |
| `api/fx_dmg_on` / `api/fx_dmg_off` | (无) | 只开关伤害数字 |
| `api/fx_tag` | `{with:{bar:1b,dmg:1b}}` | 给 `@s` 打上 `dvh.bar` / `dvh.dmgnum` 显示标签（两键可省略） |
| `api/fx_untag` | (无) | 去掉两个显示标签并立即摘掉已挂载的展示实体 |
| `api/fx_bar_height` | `{with:{t:[0f,0.25f,0f]}}` | 改血条相对座位的位移，并广播给所有已挂血条 |
| `api/fx_dmg_height` | `{with:{t:[0f,1.5f,0f],hold:4}}` | 改伤害数字的上浮终点与显形保持 tick 数 |
| `api/fx_status` | (无) | 打印开关、位移、已挂载数量 |
| `api/fx_gc` | (无) | 回收孤儿展示实体（载体消失后残留的血条/数字）并打印计数 |
| `api/hb_on` / `api/hb_off` | (无) | 兼容 stub：心跳脉动已移除，调用只回一句提示，不再产生效果 |

**单位说明**：`points`/`health`/`max_health` 均为 **HP 单位**（内部自动 ×1000 转 mHP，支持小数如 `points:-0.5`）。mHP 版本 API 直接返回原始毫值。

**参数形状有两种，混用会静默失败**：

| 写法 | 用于 | 例子 |
| ---- | ---- | ---- |
| `{with:{...}}` | `api/create` / `api/remove` / `api/fx_tag` / `api/fx_bar_height` / `api/fx_dmg_height` | `api/create {with:{max_health:100, health:100}}` |
| 裸宏键 `{...}` | 数值 API 包括 `add_health` `add_health_pct` `set_health` `set_health_pct` `set_max_health` `add_max_health` `add_max_health_pct` | `api/set_health {health:300}` |

把 `set_health` 写成 `{with:{health:400}}` 时宏 `$(health)` 拿不到值，函数**整条不实例化** —— 回包是
`Failed to instantiate function ...: Missing arguments`，连第一行的哨兵都不执行，血量不会有任何变化。

### doom.bossbar

| 函数 | 参数 | 说明 |
| ---- | ---- | ---- |
| `api/create` | `{with:{...}}` | 创建血条（重复调用 return fail） |
| `api/remove` | (无) | 移除血条 |
| `api/sync_dvh` | (无) | 手动同步血量到 Bossbar（tick 自动调用） |

`api/create` 参数：

| 参数 | 类型 | 默认值 | 说明 |
| ---- | ---- | ------ | ---- |
| `id` | string | 自动生成 | Bossbar 标识 |
| `name` | string (JSON) | `"Boss"` | 血条显示文本（JSON 字符串） |
| `color` | string | `"white"` | 颜色 |
| `style` | string | `"progress"` | 样式 |
| `visible` | string | `"true"` | 可见性 |
| `targets` | string | `"@a"` | 可见玩家选择器 |
| `persist` | bool | `false` | 实体死亡后是否保留血条 |

**persist 说明**：`persist:1b` 时实体失去 VH 标签后血条不自动删除（用于延迟清理或跨重生保留）。

### predicate 判定

predicate 类函数 `return 1` 表示条件成立。**需要预先设置 `@s dvh.pp` / `@s dvh.pp_max` 计分板**（实体级阈值，[0,100]）。

| 函数 | 判定条件 |
| ---- | ---- |
| `api/predicate/is_invulnerable` | 实体处于无敌状态 |
| `api/predicate/below_percentage` | 血量百分比 < `@s dvh.pp` |
| `api/predicate/above_percentage` | 血量百分比 > `@s dvh.pp` |
| `api/predicate/between_percentage` | 血量在 `@s dvh.pp` ~ `@s dvh.pp_max` 之间 |
| `api/predicate/below_hp` | 血量 < `#dvh.hp_threshold`（HP 单位，伪全局） |
| `api/predicate/above_hp` | 血量 > `#dvh.hp_threshold` |
| `api/predicate/between_hp` | 血量在 `#dvh.hp_threshold_low` ~ `#dvh.hp_threshold_high` 之间 |

用法示例（配合 execute if）：

```mcfunction
# 血量低于 30% 时触发
scoreboard players set @e[tag=virtual_health_entity] dvh.pp 30
execute as @e[tag=virtual_health_entity] if function doom.virtual.health:api/predicate/below_percentage run say low HP!
```

---

手册导航 · [目录](README.md) · [安装](01-安装.md) · [配置](03-配置.md) · [实测](04-兼容与版本.md) · [许可](05-致谢与许可.md)
