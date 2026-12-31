# DVH v3.2.2 + Doom Bossbar

Separate downloads cover the two tested servers, 1.21.6 and 26.3. Use a decimal HP value up to **2,147,483.647** (2,147,483,647 mHP). At 512 physical HP with Resistance IV, a single 2,560 HP generic hit is lethal. Keep each hit and all damage between samples below that boundary. Bypassing Resistance can lower the threshold. No death protection component. Idle ticks skip the Health write. Damage uses two remainder levels. Totals saturate at the score limit.

## Try it on a fresh test pig

```mcfunction
/summon minecraft:pig ~ ~ ~ {Tags:["dvh_demo"],NoAI:1b,PersistenceRequired:1b}
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/create {with:{max_health:2147483.647d,health:2147483.647d}}
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/get_health_mhp
```

## Installation and limits

Install only one ZIP in your world's `datapacks` directory, without extracting it. Remove older copies first. Use `/reload` and check `/datapack list enabled`. Make a world backup before upgrading. Use the pack for non-player living entities.

For decimal HP use a double such as `2147483.647d`. The `_mhp` getters return exact integer scores. Percentage reads round down. With an odd maximum, setting 50% rounds down by half a milli-HP and the getter may display 49%. Public HP values, damage and healing totals saturate at 2,147,483,647 mHP. A total at the cap cannot record further increases.

Sampling observes the net change to vanilla Health. Multiple hits, healing in the same tick and float rounding can hide the original amount. The 26.3 build uses integer `compute`. Both builds split products before multiplication and carry fractional damage in `dvh.rem_hi` and `dvh.rem_lo`. Existing entities start the new fractional counters at zero. The old damage remainder uses different units.

## Effective amounts and lifecycle

- `api/get_effective_damage` and `api/get_effective_healing` report actual HP lost or restored in mHP. Use `api/get_effective_stats {damage_out:"#d",healing_out:"#h",scale:1}` to store both in `dvh.temp`.
- Optional `death_ticks` inside `create`'s `with` delays virtual death. While dying, use `api/revive {health:10}` or `api/finish_death`. A callback without a delay takes over after DVH has released the entity. A lethal vanilla hit can bypass this flow.
- Display tags are optional. Large values use an exact quotient and remainder for bar percentages. Internal functions are private.

## API reference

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

[Server guide](https://github.com/Doom-Flare/doom.virtual.health/blob/v3.2.2/docs/README.en.md) · [MIT](LICENSE)
