# k-video-vp9

K1590 · 网页视频后端 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K VP9 未压缩帧头解析器，校验 2 位帧标记(0b10)、Profile(0..3)与关键帧同步字(0x49 0x83 0x42)。

## 架构与安装

根门面 [`video_vp9.k`](video_vp9.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import video_vp9;`：

```sh
k add kense-labs/k-video-vp9 --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](video_vp9.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：帧标记、Profile(0..4)、关键帧标志与同步字匹配共 24 组 VP9 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
