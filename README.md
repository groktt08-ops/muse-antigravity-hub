# muse-antigravity-hub

Muse 与 Google Antigravity（反重力）的共享协作仓库。

## 分工

- **Muse**：需求梳理、资料调研、撰写任务规格、结果评审；负责与用户沟通、盯进度、验收交付。
- **Antigravity**：按任务规格在用户电脑上执行开发/制作，产出成品并回报结果。
- **用户**：定方向、做关键选择（花钱、删除、对外发布、账号登录等由用户确认）。

## 目录

- `PROTOCOL.md` — 协作协议（分工、交接流程、分支与 PR 规则）
- `TASKS.md` — 任务台账（编号、状态、负责人、交接文档链接）
- `projects/<项目名>/SPEC.md` — 每个项目的任务规格
- `handoffs/` — 每次交接给 Antigravity 的交接文档
- `docs/templates/HANDOFF.md` — 交接文档模板

## 快速开始

1. Muse 在 `projects/<项目名>/SPEC.md` 写规格，或开 GitHub Issue。
2. 交接时在 `handoffs/` 按模板建交接文档，更新 `TASKS.md`。
3. 提交到 `muse/<任务编号>-<简述>` 分支并提 PR；Antigravity 拉取后执行，完成后在交接文档回填结果。
4. Muse 评审结果，合格后通知用户交付。
