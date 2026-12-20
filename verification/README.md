# 有限域契约验证

- 实现提交 `278437a7c6c786ae98e30f8b6870b03e5837d756`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为交互式操作确认解析器，识别 y/yes/n/no 及空输入默认值，非交互管道模式下无 --yes 时严格拒绝危险确认。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 22 个，为假的有 10 个。
- 输入边界为8 种输入文本 × 默认值 × 交互/管道模式共 32 组确认判定。
- 契约文件 SHA-256 为 `f9b1160784532d2cba8c0da500a60967fc231738082253c86b97a987698461a7`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !interactive {` 改为 `    if !interactive && !default_yes {` 后，第 4 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
