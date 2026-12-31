# 服主指南

[doom.virtual.health](../README.md) · [v3.2.2](https://github.com/Doom-Flare/doom.virtual.health/releases/tag/v3.2.2) · [English](README.en.md)

先按服务端版本选包。26.3 用文件名带 `mc26.3` 的 ZIP，1.21.6 用另一份。两份都直接放进世界的 `datapacks` 目录。[下载 v3.2.2](https://github.com/Doom-Flare/doom.virtual.health/releases/tag/v3.2.2)

| 想做什么 | 从哪里开始 |
|---|---|
| 首次安装、替换旧版、回退或排查未加载 | [安装、升级和回退](01-安装.md) |
| 给首领设置大额血量、读整数、区分累计和有效伤害 | [血量与 API 参考](02-用法与API.md) |
| 显示头顶血条、制作转阶段和延迟复活 | [血条、飘字与死亡流程](03-配置.md) |
| 确定安全伤害范围、查验两版实测和性能波动 | [兼容性和实测结果](04-兼容与版本.md) |
| 二次分发和反馈 | [致谢与许可](05-致谢与许可.md) |

## 先看一个战斗例子

5,000 HP 的首领受到一次 100 HP 普通伤害，下一次采样后剩 4,900 HP，显示 98%。换成 2,560 HP 的单击时，原版可能先杀死它。制作高伤技能时，可以用 `api/add_health {points:-3000}` 直接改虚拟血量。直接扣血不经过原版攻击事件，也不会算进受击统计。

[复制测试命令](../README.md) · [网页试算](https://doom-flare.github.io/doom.virtual.health/) · [报告问题](https://github.com/Doom-Flare/doom.virtual.health/issues/new/choose)

---

手册导航 · [安装](01-安装.md) · [API](02-用法与API.md) · [配置](03-配置.md) · [实测](04-兼容与版本.md) · [许可](05-致谢与许可.md)
