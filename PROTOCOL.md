# Muse × Antigravity 协作协议（PROTOCOL）

本文件定义了 **Owner（人类负责人）**、**Muse** 与 **Antigravity** 通过本仓库协作的标准流程。任何一方在接手或交接任务前，请先遵守以下规则。

---

## 1. 角色分工（推荐默认配置）

| 角色 | 默认擅长与职责 |
| --- | --- |
| **Owner（用户）** | 提出目标、做最终拍板、合并关键 PR、在两边之间触发下一轮任务 |
| **Muse** | 前期调研、产品/玩法策划、撰写需求规格（Spec）、文案/资料整理、代码或成品体验验收 |
| **Antigravity** | 架构设计、代码实现、Bug 调试、自动化测试、构建与工程化改造、提交可运行分支与 PR |

> 注：以上分工可根据具体任务由 Owner 灵活调整，但每次交接必须明确写清楚“下一棒是谁、具体要做什么”。

---

## 2. 任务生命周期

```text
[To Do 待开始] -> [Spec Ready 规格就绪] -> [In Progress 进行中] -> [Handoff / Review 待交接验收] -> [Done 已完成]
```

每个任务分配唯一编号：`T-001`、`T-002`……并在 [`TASKS.md`](./TASKS.md) 中维护状态。

---

## 3. 标准交接步骤（Handoff Checklist）

无论由哪一方交接给另一方，请完成以下 4 步：

1. **在独立分支工作**：
   - Muse 使用：`muse/tXXX-brief-name`
   - Antigravity 使用：`antigravity/tXXX-brief-name`
2. **产出文件放到约定位置**：
   - 项目代码放到 `projects/<project-name>/`
   - 需求规格放到 `projects/<project-name>/SPEC.md`（参考 `docs/templates/TASK_SPEC.md`）
3. **写一份交接单**：
   - 在 `handoffs/` 下新建文件：`YYYY-MM-DD-TXXX-<from>-to-<to>.md`
   - 模板见 [`docs/templates/HANDOFF.md`](./docs/templates/HANDOFF.md)
   - 必须写明：**完成了什么、改动了哪些文件、如何验证、下一步具体指令**
4. **更新看板并提交 PR**：
   - 更新 [`TASKS.md`](./TASKS.md) 中对应任务的状态与链接
   - 提交 Pull Request（并在 PR 描述里标注来源 Agent 与任务编号），或在对应的 GitHub Issue 下留言通知

---

## 4. 冲突预防与安全底线

- **避免直接强推 `main`**：所有非初始化改动均通过分支 + PR 完成，便于对比和回滚。
- **单任务单一负责人**：同一时间同一任务仅由一个 Agent 修改代码，避免同时改同一文件产生冲突。
- **绝不提交敏感信息**：本仓库为公开仓库，严禁提交 `.env`、Token、API Key、账号密码或个人隐私文件。
- **可验证交付**：代码类交接需附上运行/测试命令及实际执行结果；文档类交接需附上明确的验收标准（Acceptance Criteria）。
