# k-ffi-buffer

K1027 · 外部缓冲借用 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

外部字节缓冲借用描述符，校验非空基址、长度与作用域存活标记，防止回调退出后继续借用。

## 架构与安装

根门面 [`ffi_buffer.k`](ffi_buffer.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ffi_buffer;`：

```sh
k add kense-labs/k-ffi-buffer --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ffi_buffer.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：基址 0/4096、作用域存活、总长与子切片范围共 48 组外部借用校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
