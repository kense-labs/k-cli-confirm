# k-cli-confirm

K0810 · 操作确认 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

交互式操作确认解析器，识别 y/yes/n/no 及空输入默认值，非交互管道模式下无 --yes 时严格拒绝危险确认。

## 架构与安装

根门面 [`cli_confirm.k`](cli_confirm.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cli_confirm;`：

```sh
k add kense-labs/k-cli-confirm --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](cli_confirm.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：8 种输入文本 × 默认值 × 交互/管道模式共 32 组确认判定。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
