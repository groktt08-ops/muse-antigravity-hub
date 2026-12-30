# Muse × Antigravity Hub

这是 **你（Owner）**、**Muse** 与 **Google Antigravity** 之间的共享协作中转仓库。
双方通过本仓库的 **任务看板、交接文档、分支与 Pull Request / Issues** 异步协作完成任务。

> **安全提示**：当前仓库为 **公开仓库（Public）**。请勿提交任何 API Key、密码、Cookie、私人证件或敏感业务数据。

---

## 协作流程总览

```text
用户下达想法 / 需求
        │
        ▼
  ┌───────────┐   调研 / 拆解需求 / 写 Spec / 验收   ┌─────────────────────────┐
  │   Muse    │ ◄─────────────────────────────────► │  GitHub 共享中转仓库     │
  └───────────┘                                     │  • TASKS.md（看板）      │
                                                    │  • handoffs/（交接单）   │
  ┌─────────────┐  拉取分支 / 编码 / 测试 / 提 PR    │  • projects/（项目代码） │
  │ Antigravity │ ◄───────────────────────────────► │  • Issues & PRs         │
  └─────────────┘                                   └─────────────────────────┘
```

---

## 目录结构

| 路径 | 用途 |
| --- | --- |
| [`PROTOCOL.md`](./PROTOCOL.md) | 详细的角色分工、分支命名与异步交接规则 |
| [`TASKS.md`](./TASKS.md) | 全局任务看板（待开始 / 进行中 / 待交接 / 已完成） |
| [`handoffs/`](./handoffs/README.md) | 每次跨 Agent 交接的详细留言记录 |
| [`projects/`](./projects/README.md) | 实际开发的代码项目与素材目录（按子目录划分） |
| [`docs/templates/`](./docs/templates/) | 标准需求文档与交接单模板 |
| [`.github/`](./.github/) | GitHub Issue 与 Pull Request 标准模板 |

---

## 快速开始：给两边 AI 的标准指令

### 1. 发给 Muse 的初始化指令（复制即用）

> 请读取 GitHub 仓库 `https://github.com/groktt08-ops/muse-antigravity-hub` 中的 `README.md`、`PROTOCOL.md` 和 `TASKS.md`。
> 接下来我们通过这个仓库与 Google Antigravity 协作：你负责需求梳理、资料调研、撰写任务规格（放在 `docs/` 或 GitHub Issue）以及结果评审；每次交接给 Antigravity 时，请在 `handoffs/` 下按 `docs/templates/HANDOFF.md` 创建交接文档并更新 `TASKS.md`（或提交到 `muse/<任务编号>-<简述>` 分支并提 PR）。

### 2. 发给 Antigravity 的接力指令（复制即用）

> 请检查 `groktt08-ops/muse-antigravity-hub` 最新的 `TASKS.md`、`handoffs/` 和未关闭的 Issues/PRs，接手 Muse 交接过来的任务并按 `PROTOCOL.md` 完成实现、测试后提 PR。

---

## 分支与命名规范

- **Muse 提交分支**：`muse/<task-id>-<short-slug>`（例如 `muse/t001-game-spec`）
- **Antigravity 提交分支**：`antigravity/<task-id>-<short-slug>`（例如 `antigravity/t001-game-prototype`）
- **主分支（`main`）**：始终保持可运行、已验收状态，所有改动优先通过 **Pull Request** 合并。
