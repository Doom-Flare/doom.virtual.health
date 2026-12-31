# Server guide

[doom.virtual.health](../README.en.md) · [v3.2.2](https://github.com/Doom-Flare/doom.virtual.health/releases/tag/v3.2.2) · [简体中文](README.md)

[Download v3.2.2](https://github.com/Doom-Flare/doom.virtual.health/releases/tag/v3.2.2) and select the ZIP by server version. Use the `mc26.3` file on 26.3 and the regular build on 1.21.6.

1. [Install, upgrade or roll back](01-安装.en.md)
2. [Set health, read scores and interpret damage](02-用法与API.en.md)
3. [Configure overhead bars, Bossbar and revival](03-配置.en.md)
4. [Check physical limits and timings](04-兼容与版本.en.md)
5. [Credits and distribution](05-致谢与许可.en.md)

A normal 100 HP hit leaves a 5,000 HP boss with 4,900 HP at the next sample. A single 2,560 HP hit can kill it before the next sample. For a scripted skill, use `api/add_health {points:-3000}` to directly adjust virtual HP. This skips vanilla attack events and damage counters.

[Try the example](../README.en.md) · [Report an issue](https://github.com/Doom-Flare/doom.virtual.health/issues/new/choose)

---

Guide · [Install](01-安装.en.md) · [API](02-用法与API.en.md) · [Settings](03-配置.en.md) · [Tests](04-兼容与版本.en.md) · [Credits](05-致谢与许可.en.md)
