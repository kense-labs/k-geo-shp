# k-geo-shp

K1815 · 地理图层文件 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

ESRI Shapefile (.shp) 二进制文件头解析，校验大端文件码 9994、小端版本 1000、合法要素类型与文件长度。

## 架构与安装

根门面 [`geo_shp.k`](geo_shp.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geo_shp;`：

```sh
k add kense-labs/k-geo-shp --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](geo_shp.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：文件码、版本号、几何类型与截断头共 24 组 Shapefile 解析验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
