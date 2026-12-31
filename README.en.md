# doom.virtual.health

[简体中文](README.md) · **English**

Turn a pig into a 5,000 HP encounter, show its health above its head and trigger the next phase when the virtual pool runs out. Install one server-side data pack. Players need no mods or resource pack.

**v3.2.2** · [Releases](https://github.com/Doom-Flare/doom.virtual.health/releases) · [Server guide](docs/README.en.md) · [API](docs/02-用法与API.en.md) · [Changes](CHANGELOG.en.md) · [MIT](LICENSE)

> **Virtual cap and physical limit** — DVH stores up to **2,147,483.647 HP**. At a physical baseline of 512 HP with Resistance IV, a single `generic` hit of 2,559 HP settles normally. **2,560 HP is lethal**. Resistance bypasses and multiple hits between samples can kill an entity sooner.

## Install

Choose one ZIP for the server version. These are the two independently tested builds.

| Java Edition | ZIP | Source |
|---|---|---|
| 26.3 | [doom.virtual.health-v3.2.2-mc26.3.zip](https://github.com/Doom-Flare/doom.virtual.health/releases/download/v3.2.2/doom.virtual.health-v3.2.2-mc26.3.zip) | [26.3](variants/doom.virtual.health-26.3/) |
| 1.21.6 | [doom.virtual.health-v3.2.2.zip](https://github.com/Doom-Flare/doom.virtual.health/releases/download/v3.2.2/doom.virtual.health-v3.2.2.zip) | [1.21.6](doom.virtual.health/) |

1. Stop the server, back up the entire world and move the old pack out of the world's `datapacks` directory.
2. Put the matching ZIP in that directory **without extracting it**. GitHub's automatic source archives contain the repository.
3. Start the server and run `/datapack list enabled`. Check for one DVH entry. [Checksums](dist/SHA256SUMS.txt) · [Troubleshooting](docs/01-安装.en.md)

## Try a hit and a heal

Run these commands one at a time as an operator in a test world. They create a tagged pig, register it with 5,000 HP and deal 100 generic damage.

```mcfunction
/summon minecraft:pig ~ ~ ~ {Tags:["dvh_demo"],NoAI:1b,PersistenceRequired:1b}
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/create {with:{max_health:5000,health:5000}}
/damage @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] 100 minecraft:generic
```

Wait at least one tick. The next commands should return `4900000` and `98`, representing 4,900 HP and 98%.

```mcfunction
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/get_health_mhp
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/get_percentage
```

Turn on overhead bars globally, opt this pig in and heal it by 100 HP.

```mcfunction
/function doom.virtual.health:api/fx_bar_on
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/fx_tag {with:{bar:1b}}
```

```mcfunction
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/add_health {points:100}
```

To release the pig and keep it alive, explicitly set `kill:false`.

```mcfunction
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/remove {with:{kill:false}}
```

## For map makers

- [API reference](docs/02-用法与API.en.md) covers HP inputs, exact mHP reads and effective totals.
- [Displays and callbacks](docs/03-配置.en.md) explains overhead bars, Bossbar and the revive window.
- [Upgrade guide](docs/01-安装.en.md) explains how fractional carry changes and how to roll back.
- [Test results](docs/04-兼容与版本.en.md) cover 239 assertions per build. Idle detection was faster on both servers. Median small-hit time rose by 3.3% on 26.3.

Report the server version, ZIP name and a short reproduction in [Issues](https://github.com/Doom-Flare/doom.virtual.health/issues/new/choose). [Credits](docs/05-致谢与许可.en.md)
