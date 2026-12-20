# k-visual-export

K1380 · 矢量图表导出 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

矢量图表 SVG 封装导出器，生成带 `viewBox` 尺寸声明的标准 SVG 头并校验画布非零宽高与图元计数上限。

## 架构与安装

根门面 [`visual_export.k`](visual_export.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import visual_export;`：

```sh
k add kense-labs/k-visual-export --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](visual_export.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：SVG 宽高与图元数量组合共 36 组矢量导出验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
