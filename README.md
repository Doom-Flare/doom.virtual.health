# doom.virtual.health · 实体血量与 Bossbar

地图作者可以为怪物单独设定生命上限、伤害倍率和死亡回调。数据包按 0.001 HP 记录血量，最高支持 95,325 HP。需要向玩家展示血量时，可使用同包内的 `doom.bossbar`。

[English](README.en.md) · [许可条款](LICENSE)

## 下载与安装

| Minecraft Java 版 | 下载文件 |
|---|---|
| 1.21.5–26.2 | [doom.virtual.health-v3.1.1.zip](dist/doom.virtual.health-v3.1.1.zip) |
| 26.3 | [doom.virtual.health-v3.1.1-mc26.3.zip](dist/doom.virtual.health-v3.1.1-mc26.3.zip) |

选一份与游戏版本匹配的压缩包。可用 [SHA256SUMS.txt](dist/SHA256SUMS.txt) 核对下载文件。

1. 解压后，找到直接包含 `pack.mcmeta` 的目录。若目录名带版本后缀，可改为 `doom.virtual.health`。将它放到存档的 `datapacks/` 下。服务器使用实际世界目录。
2. 检查 目录层级，例如 `datapacks/doom.virtual.health/pack.mcmeta`。若有两层同名目录，保留含有 `pack.mcmeta` 的那一层。
3. 执行 `/reload`，再用 `/datapack list enabled` 确认已启用。

## 创建一个 40 HP 的测试目标

在允许敌对生物存在的测试世界里执行一次。示例给僵尸加了专用标签，后面的命令只选择附近带这个标签的一只僵尸。

```mcfunction
/summon minecraft:zombie ~ ~ ~ {Tags:["dvh_demo"],NoAI:1b,data:{dvh:{max_health:40d,health:40d}}}
```

等数据包完成初始化，再检查目标。下方命令能选中实体时，说明它已接入虚拟血量系统。

```mcfunction
/execute as @e[type=minecraft:zombie,tag=dvh_demo,tag=virtual_health_entity,distance=..8,limit=1] run say 已启用虚拟血量
```

创建时用 HP 表示血量，`api/add_health` 的 `points` 也用 HP，内部按 mHP 记录。下面的命令扣除 0.5 HP。

```mcfunction
/execute as @e[type=minecraft:zombie,tag=dvh_demo,tag=virtual_health_entity,distance=..8,limit=1] run function doom.virtual.health:api/add_health {points:-0.5}
```

## 接入地图

- 已有实体可用 `api/create` 初始化。需要血条时，以该实体为执行者调用 `doom.bossbar:api/create`，并指定观看玩家。
- 原版 `Health` 用于采样伤害。判断阶段转换、计算血量比例时，读取虚拟血量接口。直接改写原版值会影响下一次采样。
- 卸载前执行 `/function doom.virtual.health:__unload__`，再移除数据包并重载。若世界中已有长期保存的 Boss，先备份存档。


## 参考资料

- [安装](docs/01-安装.md)
- [用法与API](docs/02-用法与API.md)
- [配置](docs/03-配置.md)
- [兼容与版本](docs/04-兼容与版本.md)
- [致谢与许可](docs/05-致谢与许可.md)
- [更新记录](CHANGELOG.md)
