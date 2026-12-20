# k-audio-wav

K1542 · 波形文件 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K RIFF/WAVE 波形文件解析器，校验 RIFF/WAVE/fmt /data 块头、声道与位宽，防截断越界并计算精确帧数。

## 架构与安装

根门面 [`audio_wav.k`](audio_wav.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import audio_wav;`：

```sh
k add kense-labs/k-audio-wav --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](audio_wav.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：声道(0/1/2)、位深(8/12/16)与数据块截断共 24 组 WAV 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
