# k-locale-a11y

K1315 · 无障碍语义树 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

WAI-ARIA 无障碍语义树节点导出器，过滤隐藏节点并校验交互角色是否具备可读标签，防止空标签无障碍违规。

## 架构与安装

根门面 [`locale_a11y.k`](locale_a11y.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import locale_a11y;`：

```sh
k add kense-labs/k-locale-a11y --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](locale_a11y.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：ARIA 角色、隐藏标记、禁用标记与可读标签长度共 48 组语义树验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
