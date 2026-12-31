# DVH v3.2.2 + Doom Bossbar

1.21.6 与 26.3 分包。虚拟上限 **2,147,483.647 HP**（2,147,483,647 mHP）。物理探针 512 HP，抗性提升 IV。常规 generic 单击 2,560 HP 即致死，两次采样之间的累计承伤也要留出余量。绕过抗性的伤害可能更早致死。未使用死亡保护组件。空闲时跳过 Health 回写，伤害使用两层余数，累计值到达整数上限后饱和。

## 用一只新生成的猪验证安装

```mcfunction
/summon minecraft:pig ~ ~ ~ {Tags:["dvh_demo"],NoAI:1b,PersistenceRequired:1b}
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/create {with:{max_health:2147483.647d,health:2147483.647d}}
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/get_health_mhp
```

## 安装与数值边界

把一个对应版本的 ZIP 直接放进世界的 `datapacks` 目录，移除旧副本后执行 `/reload`，再用 `/datapack list enabled` 确认。升级前建议备份世界。仅用于非玩家生物。

小数 HP 建议写成双精度数，例如 `2147483.647d`。用 `_mhp` 接口读取完整整数。百分比向下取整，上限为奇数时，设为 50% 会舍去半个 mHP，读回可能是 49%。虚拟血量和累计统计都以 2,147,483,647 mHP 为上限，累计值饱和后不再增长。

每次采样读取原版 Health 的净变化。同刻多击、回血和浮点舍入都可能让原始伤害无法唯一还原。26.3 版使用整数 `compute`，两版都先分段再乘倍率，用 `dvh.rem_hi` 和 `dvh.rem_lo` 保存两层伤害余数。旧包余数单位不同，已有实体首次使用时从零初始化新余数。

## 有效统计和死亡流程

- `api/get_effective_damage` 与 `api/get_effective_healing` 返回实际扣除和恢复的 mHP。使用 `api/get_effective_stats {damage_out:"#d",healing_out:"#h",scale:1}` 同时写入 `dvh.temp`。
- 在 `create` 的 `with` 中传入正整数 `death_ticks` 可延迟虚拟死亡。濒死期间可使用 `api/revive {health:10}` 或 `api/finish_death`。如果仅配置 `on_death` 而不延迟，DVH 会先解除托管再交给回调。原版致死伤害可能跳过这些流程。
- 显示层可选。大数血条通过商和余数校正百分比。数据包作者请使用公开 API。

## API 参考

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

[服主指南](https://github.com/Doom-Flare/doom.virtual.health/blob/v3.2.2/docs/README.md) · [MIT](LICENSE)
