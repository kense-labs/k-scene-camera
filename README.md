# k-scene-camera

K1487 · 相机投影 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 相机透视投影矩阵参数校验与视锥近/远平面比计算器，验证 FOV(1..179°)、宽高比与 0 < near < far。

## 架构与安装

根门面 [`scene_camera.k`](scene_camera.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import scene_camera;`：

```sh
k add kense-labs/k-scene-camera --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](scene_camera.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：视场角(0..180)、近平面与远平面关系共 24 组投影验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
