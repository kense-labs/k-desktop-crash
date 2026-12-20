# k-desktop-crash

K1340 · 崩溃报告展示 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

桌面崩溃报告摘要与栈帧截断器，校验信号编号并按最大展示深度截断栈回溯帧数并计算指纹哈希。

## 架构与安装

根门面 [`desktop_crash.k`](desktop_crash.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import desktop_crash;`：

```sh
k add kense-labs/k-desktop-crash --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](desktop_crash.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：信号编号、栈帧总数与截断深度共 48 组崩溃报告验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
