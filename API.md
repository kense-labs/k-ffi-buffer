# 外部缓冲借用接口草案

建议导入名为 `ffi_buffer`。以下为讨论用伪签名，未承诺 K ABI。

```text
borrow_bytes(input, options) -> Result
buffer_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 原生声明与资源句柄，首个夹具使用「为外部缓冲借用构造最小有效原生声明与资源句柄，调用 borrow_bytes。对照组覆盖空指针和可释放的测试对象」 |
| 成功 | 返回宿主值与所有权记录，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。回调退出后不访问失效借用 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
