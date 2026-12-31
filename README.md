# doom.virtual.health

**简体中文** · [English](README.en.md)

想让一只只有 10 点原版生命值的猪当上 5,000 HP 的首领？给它设置虚拟血量，受击后就能看到剩余血量，也能让它在血量耗尽时触发下一阶段。服务端装一份数据包即可，玩家无需安装模组或资源包。

**v3.2.2 正式版** · [下载与历史版本](https://github.com/Doom-Flare/doom.virtual.health/releases) · [服主指南](docs/README.md) · [API 参考](docs/02-用法与API.md) · [更新记录](CHANGELOG.md) · [MIT 许可](LICENSE)

> **先分清两种上限。** 虚拟血量最高 **2,147,483.647 HP**。物理血量每次回到 512 HP，配合抗性提升 IV，普通 `generic` 单击 2,559 HP 可以结算，**2,560 HP 已经致死**。绕过抗性或两次采样间的多次伤害可能让实体更早死亡。[承伤边界和测试结果](docs/04-兼容与版本.md)

## 给服务器安装

按服务端版本选一份。这两版分别在独立服务器上完成回归，其他版本的兼容性见[版本说明](docs/04-兼容与版本.md)。

| Java 服务端 | 直接安装的 ZIP | 源码 |
|---|---|---|
| 26.3 | [doom.virtual.health-v3.2.2-mc26.3.zip](https://github.com/Doom-Flare/doom.virtual.health/releases/download/v3.2.2/doom.virtual.health-v3.2.2-mc26.3.zip) | [26.3](variants/doom.virtual.health-26.3/) |
| 1.21.6 | [doom.virtual.health-v3.2.2.zip](https://github.com/Doom-Flare/doom.virtual.health/releases/download/v3.2.2/doom.virtual.health-v3.2.2.zip) | [1.21.6](doom.virtual.health/) |

1. 停服并备份整个世界。升级时先从世界的 `datapacks` 目录移走旧版 ZIP 或旧文件夹。
2. 把下载的 ZIP **直接放进去，无需解压**。从 GitHub 的 `Source code` 下载的是整个仓库，不能直接安装。
3. 启动后执行 `/datapack list enabled`，确认只出现一份 DVH。[校验下载](dist/SHA256SUMS.txt) · [安装与排错](docs/01-安装.md)

## 试一次受伤和回血

在测试世界里用有命令权限的玩家逐行执行。先生成一只带专用标签的猪，给它 5,000 HP，再让它受到一次普通伤害。

```mcfunction
/summon minecraft:pig ~ ~ ~ {Tags:["dvh_demo"],NoAI:1b,PersistenceRequired:1b}
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/create {with:{max_health:5000,health:5000}}
/damage @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] 100 minecraft:generic
```

等至少一个游戏刻再读取。两条命令的返回值应为 `4900000` 和 `98`，代表剩余 4,900 HP，即 98%。

```mcfunction
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/get_health_mhp
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/get_percentage
```

想直接看到变化，可以打开头顶血条，再给这只猪恢复 100 HP。第一条是全局开关，第二条选择显示对象。

```mcfunction
/function doom.virtual.health:api/fx_bar_on
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/fx_tag {with:{bar:1b}}
```

```mcfunction
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/add_health {points:100}
```

测试结束后，下面的命令会解除虚拟血量并保留这只猪。`kill:false` 要明确写出。

```mcfunction
/execute as @e[type=pig,tag=dvh_demo,sort=nearest,limit=1] run function doom.virtual.health:api/remove {with:{kill:false}}
```

## 地图作者常用入口

- [修改血量与读取统计](docs/02-用法与API.md) · 旧 API 继续使用 HP，小数输入建议写成 `0.125d`。`get_health_mhp` 能读到完整的毫生命值。
- [血条、飘字和死亡回调](docs/03-配置.md) · 选择头顶血条或屏幕顶部 Bossbar，设置濒死时间，在窗口内复活或结束战斗。
- [升级和回退](docs/01-安装.md) · 旧的伤害余数单位发生变化，升级前请先备份。
- [试算大数血条](https://doom-flare.github.io/doom.virtual.health/) · 对照整数百分比和虚拟余量，查看 93 mHP 连击样例。
- [实测与性能](docs/04-兼容与版本.md) · 每个版本 239 项断言。两版的空闲检测耗时都降低了，26.3 的连续受击中位耗时上升 3.3%。

遇到异常，请附上游戏版本、ZIP 文件名和能复现问题的命令，提交到 [Issues](https://github.com/Doom-Flare/doom.virtual.health/issues/new/choose)。[致谢与许可](docs/05-致谢与许可.md)
