# 外部缓冲借用设计

## 责任范围

在跨语言互操作场景中处理原生声明与资源句柄，仅负责外部缓冲借用，向调用方交付宿主值与所有权记录。同领域的其他功能保持独立，见[职责分工](https://github.com/kense-labs/kense/tree/main/ecosystem/tracks/ffi.md)。

## 技术路径

- 建议采用互操作适配。先核对 ffi 已提供的能力，记录可以直接复用的接口和缺口。
- 依赖评审建议为「[k-error-context](https://github.com/kense-labs/k-error-context)」。这些引用只用于设计评审，不代表运行时依赖。
- 调用 `borrow_bytes` 时的约束为「回调退出后不访问失效借用」。资源的归属、失败后的状态和释放时机须写入实现说明。

## 首版完成条件

提交最小调用示例，独立运行[验收用例](ACCEPTANCE.md)，记录 K 编译器版本、平台和失败输出。完成后在主仓库更新成熟度。
