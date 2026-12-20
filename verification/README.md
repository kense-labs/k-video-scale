# 有限域契约验证

- 实现提交 `71f0586af5cb598b78bf5800261c99250a9f17f3`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 视频帧缩放与色度对齐校验器，YUV420 模式下强制输出偶宽高，计算缩放后像素与 YUV 平面总字节。
- [独立判据及枚举](model.k) 生成 6 个观察值，期望为真的有 3 个，为假的有 3 个。
- 输入边界为目标宽高(偶/奇/0)、YUV420 标志与滤波模式共 24 组缩放验证。
- 契约文件 SHA-256 为 `c2cb0d484fc54e6d3c1098c3e14b909ceee598a2f97dd75b359c7473f36d4756`。

## 结果

```text
states: 11 generated, 6 distinct, 0 left on queue, depth 2
actions (times enabled): Done=5 Evaluate=5
VERDICT: PASS
states: 13 generated, 7 distinct, 0 left on queue, depth 2
actions (times enabled): Done=6 Evaluate=6
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if req.yuv420 && ((req.dst_w % 2) != 0 || (req.dst_h % 2) != 0) {` 改为 `    if false {` 后，第 3 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
