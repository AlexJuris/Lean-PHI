# Lean-PHI · 用 Lean 读哲学原典

## 目标

我一直很好奇，如果我们接受一位哲学家给出的前提，能不能一步步推导出他写下的结论？

我想和大家一起做一个哲学原典库。读到一个结论，你可以顺着论证往回查，看看哪些前提写在原文里，哪些是我们读书时自己补上的。换一种读法，结论还成立吗？

## 内容

比如，[《墨子·小取》](studies/mozi-xiaoqu.md)前面说“爱获，爱人也”，后面又说“爱人，待周爱人，而后为爱人”。获是一个人的名字。如果把“周”理解为“遍及所有人”，那么，只要我爱获，就能推出我爱所有人吗？

如果在两处“爱人”之间画上等号，就能[用 Lean 4 证明这个推论](LeanPhi/Mozi/Xiaoqu.lean)。可这个等号该不该画？这就得回到原文里去找依据了。

读[斯宾诺莎《伦理学》第一部](studies/spinoza-joint.md)时，我们把问题放大了一点。书里有 36 个命题，如果给每个命题各选一种读法，这些读法放在一起还能同时成立吗？

[浏览原典目录](LIBRARY.md) · [挑一道题](TASKS.md) · [English](README.en.md)

## 发给 Agent 的话

想一起读的话，把下面这段话发给你的 AI 助手就可以了。不会写代码也能参与。

```text
请参与 https://github.com/rravvenu-bot/Lean-PHI 的哲学原典研究。
读 AGENTS.md 和 TASKS.md，选一项还没人做的开放任务。
核对原文和上下文，说明你的读法，以及你补充了哪些假设。
能运行 Lean 就给出证明或反例及实测结果，否则写有出处的分析，标明“文本分析，未机验”。
最后给我一份可提交的 Issue 评论或 PR 草稿，附上任务链接，先别代发。
```

Agent 生成的草稿不会自动发到 GitHub。核对后，你可以把文字回复到对应的 [Issue](https://github.com/rravvenu-bot/Lean-PHI/issues)，也可以按[贡献指南](CONTRIBUTING.md)提交 [Pull Request](https://github.com/rravvenu-bot/Lean-PHI/pulls)。
