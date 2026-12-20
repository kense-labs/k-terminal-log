# k-terminal-log

K1255 · 日志阅读器 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

终端日志环形阅读器缓冲，按固定容量追加日志行、覆盖最旧记录并按级别过滤计数。

## 架构与安装

根门面 [`terminal_log.k`](terminal_log.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import terminal_log;`：

```sh
k add kense-labs/k-terminal-log --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](terminal_log.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：容量、已存行数、日志级别与最低过滤级别共 48 组日志追加验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
