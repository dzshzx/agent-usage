# agent-usage

统计 [Claude Code](https://docs.anthropic.com/en/docs/claude-code) 各 claude.ai 账号在 7 天限额周期内各模型的 token 用量，按 Anthropic 官方 API 价格折算成美元，再由周期已用百分比反推这个周期的总额度。非官方工具，与 Anthropic 无关。

源码已迁到 [Zeta](https://github.com/dzshzx/Zeta) 仓的 [`cmd/agent-usage`](https://github.com/dzshzx/Zeta/tree/master/cmd/agent-usage)（按 Apache License 2.0 授权），以后的开发与更新都在那边。现在这样装：

```sh
go install github.com/dzshzx/Zeta/cmd/agent-usage@latest
```

完整说明见那边的 README。本仓只保留 v0.0.6 及更早版本的 tag 与 Release 供查阅，不再出新版。

## English

agent-usage reports, per claude.ai account, the token usage of [Claude Code](https://docs.anthropic.com/en/docs/claude-code) in each 7-day limit cycle, prices it at Anthropic's public API rates (USD), and estimates the cycle's total quota from the used percentage. It is an unofficial tool, not affiliated with or endorsed by Anthropic.

The source has moved to [`cmd/agent-usage`](https://github.com/dzshzx/Zeta/tree/master/cmd/agent-usage) in the [Zeta](https://github.com/dzshzx/Zeta) repository (licensed under Apache License 2.0), where all further development happens. Install it with:

```sh
go install github.com/dzshzx/Zeta/cmd/agent-usage@latest
```

See the README there for full documentation. This repository only keeps the tags and Releases of v0.0.6 and earlier for reference; no new versions will be published here.
