# agent-usage 开发指南

本仓为公开仓库（默认分支 `master`）：提交说明、文档、注释与测试只能使用模拟数据，不得出现本机路径、私有域名、主机名、真实邮箱或令牌。gitleaks 扫描命中测试假值时，按值登记到 `.gitleaks-test-values.toml`。

- **合入前检查**：`bash scripts/check.sh`；开发期间单独跑测试用 `go test -count=1 ./...`。`scripts/gatelib.sh` 与 `scripts/format.sh` 由 `gate-sync` 统一分发，不在本仓单独修改；启用的格式化工具配置在 `scripts/format.conf`。
- **向后兼容**：导出包 `reading`（Zeta 进程内直接调用）、`record` 的三种标准输入格式与退出码、`hook session-start`（静默执行、退出码为 0），以及数据目录中的读数与会话登记行格式（见 `README.md`「数据」）均须保持向后兼容。同步协议格式变更必须升级版本号并同步更新两端。
- **第三方依赖**：依赖清单必须与 `go-deps-allowlist.txt` 逐行一致，新增前须先在清单中写明用途。
- **发版**：`~/workspace/fleet-state/tools/rollout/rollout release agent-usage`（默认升 patch；Zeta 按 Git tag 引入本模块）。
