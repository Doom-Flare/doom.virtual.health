# Health and API reference

[doom.virtual.health](../README.en.md) · [v3.2.2](https://github.com/Doom-Flare/doom.virtual.health/releases/tag/v3.2.2) · [简体中文](02-用法与API.md)

## Units and scope

Run entity functions as the target. Use `doom.virtual.health:api/` except for the Bossbar namespace. HP inputs accept decimals. Use `d` on large fractional values and read mHP as an integer. `get_health` discards fractions. `get_percentage` rounds down. Setting 50% of an odd maximum can read back as 49%.

The following commands set the [example pig](../README.en.md) to its maximum. The integer readback is `2147483647`.

```mcfunction
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/set_max_health {max_health:2147483.647d}
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/set_health {health:2147483.647d}
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/get_health_mhp
```

## What the counters measure

A registered mob at 93 mHP takes 50 and 45 mHP of calculated damage. Total damage is 95, effective damage is 93. Effective healing counts only the amount restored. Direct setters and negative `add_health` change the pool without creating a hit. Positive `add_health` credits healing within the integer guard. Use a positive scale for stats, 1 for mHP or 1000 for whole HP. All cumulative counters saturate at the signed score limit.

`set_damage_mult` uses thousandths, so 500 means half damage. For percent predicates the threshold is the integer floor of max mHP times percent divided by 100. The `between` predicates include both endpoints. `sync/equipment_bonus` is called by the equipment trigger. The `hb_on` and `hb_off` names remain for older callers.

### doom.virtual.health

Use `execute as` for entity operations and call `api/create` before reading health. Global FX switches need no target.

| Function | Parameters | Description |
| ---- | ---- | ---- |
| `api/create` | `{with:{max_health, health, on_death?, death_ticks?}}` | Register virtual health (repeat calls return fail) |
| `api/remove` | `{with:{kill:false}}` | Remove virtual health; `kill:1b` also kills the entity (default 1b) |
| `api/add_health` | `{points:number}` | Add or subtract health; positive = heal / negative = damage |
| `api/add_health_pct` | `{pct:int}` | Add or subtract by percentage of max health (range ±100) |
| `api/set_health` | `{health:number}` | Force-set health (HP units, ≤0 triggers death) |
| `api/set_health_pct` | `{pct:int}` | Set health as a percentage of max health ([0,100]) |
| `api/set_max_health` | `{max_health:number}` | Set max health (HP units, nonpositive results reset to 1 HP) |
| `api/add_max_health` | `{points:number}` | Increase max health (HP units, nonpositive results reset to 1 HP) |
| `api/add_max_health_pct` | `{pct:int}` | Increase by a percentage of max health |
| `api/get_health` | (none, store result) | Current health (HP, ÷1000) |
| `api/get_health_mhp` | (none, store result) | Current health (raw mHP) |
| `api/get_max_health` | (none, store result) | Max health (HP) |
| `api/get_max_health_mhp` | (none, store result) | Max health (mHP) |
| `api/get_percentage` | (none, store result) | Current health percentage [0,100] |
| `api/get_total_damage` | (none, store result) | Cumulative damage taken (mHP) |
| `api/get_total_healing` | (none, store result) | Cumulative healing (mHP) |
| `api/get_player_damage` | (none, store result) | Cumulative damage dealt by players (mHP) |
| `api/get_effective_damage` / `api/get_effective_healing` | — | Actual damage or healing in mHP |
| `api/get_effective_stats` | `{damage_out,healing_out,scale}` | Store effective totals with a positive divisor |
| `api/revive` / `api/finish_death` | `{health:10}` / — | Revive or finish a dying entity |
| `api/get_stats` | `{damage_out, healing_out, scale}` | Write the cumulative stats to two scoreboards, divided by scale |
| `api/set_invulnerable` | `{state:1b/0b}` | Set invulnerability (blocks virtual settlement, vanilla lethal damage can still kill) |
| `api/set_damage_mult` | `{mult:int}` | Set the damage multiplier (×1000, range [1, 100000]) |
| `api/apply_trigger` | (none) | Assign the vitality enchantment trigger slot by entity type |
| `api/debug` | (none) | Print debug info to chat |
| `debug` | (none) | Print detailed debug info (including bossbar / on_death) |
| `dvhentity` | `{target}` | Print an entity's status to the given player (`{target:"@s"}`) |
| `api/fx_on` / `api/fx_off` | (none) | Toggle both FX health bar and damage numbers at once |
| `api/fx_bar_on` / `api/fx_bar_off` | (none) | Toggle the FX health bar only |
| `api/fx_dmg_on` / `api/fx_dmg_off` | (none) | Toggle damage numbers only |
| `api/fx_tag` | `{with:{bar:1b,dmg:1b}}` | Tag `@s` for display (either key may be omitted) |
| `api/fx_untag` | (none) | Drop the display tags and detach mounted display entities immediately |
| `api/fx_bar_height` | `{with:{t:[0f,0.25f,0f]}}` | Move the bar relative to the seat and broadcast to mounted instances |
| `api/fx_dmg_height` | `{with:{t:[0f,1.5f,0f],hold:4}}` | Set the damage number float-up end point and hold ticks |
| `api/fx_status` | (none) | Print switches, offsets and mounted counts |
| `api/fx_gc` | (none) | Reclaim orphan display entities and print counts |
| `api/hb_on` / `api/hb_off` | (none) | Compatibility stub: the heartbeat pulse is gone; the call only prints a notice and has no effect |

### Heartbeat pulse (removed)

Since v3.2.1 the bar no longer squeezes and rebounds on a cycle — the jitter is gone entirely: the four functions `fx/hb` / `fx/hb_beat` / `fx/hb_phase` / `fx/hb_release`, the two scores `dvh.hb` / `dvh.hb2`, the `doom.vh:fx hbs` squeeze endpoint and `doom.vh:cfg hb.on` / `hb.p1..p4` are all deleted.

`api/hb_on` / `api/hb_off` stay as compatibility stubs: old commands still run without an Unknown-function error, but no longer do anything; `api/hb_off` still pulls a leftover enlarged `scale` back to the resting size `doom.vh:fx hbr`.

**Units**: `points` / `health` / `max_health` are all in **HP units** (internally ×1000 into mHP, fractions such as `points:-0.5` supported). The mHP APIs return the raw milli-value.

**There are two parameter shapes, and mixing them fails silently**:

| Shape | Used by | Example |
| ---- | ---- | ---- |
| `{with:{...}}` | `api/create` / `api/remove` / `api/fx_tag` / `api/fx_bar_height` / `api/fx_dmg_height` | `api/create {with:{max_health:100, health:100}}` |
| bare macro keys `{...}` | the seven numeric APIs: `add_health` `add_health_pct` `set_health` `set_health_pct` `set_max_health` `add_max_health` `add_max_health_pct` | `api/set_health {health:300}` |

Writing `set_health` as `{with:{health:400}}` leaves `$(health)` unsupplied, so the function is **never instantiated at all** —
the reply is `Failed to instantiate function ...: Missing arguments`, not even the first sentinel line runs, and health does not change.

### doom.bossbar

| Function | Parameters | Description |
| ---- | ---- | ---- |
| `api/create` | `{with:{...}}` | Create a health bar (repeat calls return fail) |
| `api/remove` | (none) | Remove the health bar |
| `api/sync_dvh` | (none) | Manually sync health to the Bossbar (tick calls it automatically) |

`api/create` parameters:

| Parameter | Type | Default | Description |
| ---- | ---- | ------ | ---- |
| `id` | string | auto-generated | Bossbar identifier |
| `name` | string (JSON) | `"Boss"` | Health bar display text (JSON string) |
| `color` | string | `"white"` | Colour |
| `style` | string | `"progress"` | Style |
| `visible` | string | `"true"` | Visibility |
| `targets` | string | `"@a"` | Selector for the players who can see it |
| `persist` | bool | `false` | Whether to keep the health bar after the entity dies |

persist note: with `persist:1b` the health bar is not deleted automatically once the entity loses the VH tag (useful for deferred cleanup or keeping it across respawns).

### predicate checks

A predicate function `return 1`s when the condition holds. You **must set the `@s dvh.pp` / `@s dvh.pp_max` scoreboards first** (entity-level thresholds, [0,100]).

| Function | Condition |
| ---- | ---- |
| `api/predicate/is_invulnerable` | The entity is invulnerable |
| `api/predicate/below_percentage` | Health falls below the integer threshold for `@s dvh.pp` |
| `api/predicate/above_percentage` | Health exceeds the integer threshold for `@s dvh.pp` |
| `api/predicate/between_percentage` | Health between `@s dvh.pp` and `@s dvh.pp_max` |
| `api/predicate/below_hp` | Health < `#dvh.hp_threshold` (HP units, pseudo-global) |
| `api/predicate/above_hp` | Health > `#dvh.hp_threshold` |
| `api/predicate/between_hp` | Health between `#dvh.hp_threshold_low` and `#dvh.hp_threshold_high` |

Example use (with `execute if`):

```
# trigger when health drops below 30%
scoreboard players set @e[tag=virtual_health_entity] dvh.pp 30
execute as @e[tag=virtual_health_entity] if function doom.virtual.health:api/predicate/below_percentage run say low HP!
```

---

Guide · [Guide](README.en.md) · [Install](01-安装.en.md) · [Settings](03-配置.en.md) · [Tests](04-兼容与版本.en.md) · [Credits](05-致谢与许可.en.md)
