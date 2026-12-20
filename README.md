# k-video-scale

K1593 · 视频缩放 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 视频帧缩放与色度对齐校验器，YUV420 模式下强制输出偶宽高，计算缩放后像素与 YUV 平面总字节。

## 架构与安装

根门面 [`video_scale.k`](video_scale.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import video_scale;`：

```sh
k add kense-labs/k-video-scale --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](video_scale.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：目标宽高(偶/奇/0)、YUV420 标志与滤波模式共 24 组缩放验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
