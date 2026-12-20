# k-web-redirector

K0456 · 短链跳转 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

短链解析与开放重定向防护：短码字符集校验、拦截 javascript:/协议相对 // 注入、有效期与点击配额控制。

## 架构与安装

根门面 [`web_redirector.k`](web_redirector.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import web_redirector;`：

```sh
k add kense-labs/k-web-redirector --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](web_redirector.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：有效短链、永久/临时跳转状态码、恶意目标 URL、过期与超配额组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
