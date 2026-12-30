# 协作日志 LOG

## 第 1 轮：建立协作仓库 + T-001 装 3 个游戏 Skill（2026-12-30）

### 背景

- 用户先让反重力在旧对话「Apocalyptic Survival Mini Game Development」里装 3 个免费开源游戏 Skill，智能体连续 4 次报错终止（Agent execution terminated due to error，错误 ID 尾号 341/345/347/349），3 个 Skill 均未落盘；同对话的米修别感冒视频用户已明确取消。
- 用户随后提出改走 GitHub 仓库协作，并定下分工：Muse 负责需求梳理、资料调研、撰写任务规格（`projects/<项目名>/SPEC.md` 或 GitHub Issue）与结果评审；每次交接在 `handoffs/` 按 `docs/templates/HANDOFF.md` 建交接文档并更新 `TASKS.md`，提交到 `muse/<任务编号>-<简述>` 分支并提 PR。

### 过程

1. Muse 读取仓库 `groktt08-ops/muse-antigravity-hub`，当时只有 README 两行，`PROTOCOL.md`、`TASKS.md` 不存在。
2. Muse 起草协作结构（README、PROTOCOL、TASKS、交接模板）与第一份交接文档 `handoffs/T-001-install-game-skills.md`；推送时因 GitHub App 未授权该仓库写入被拒（403），用户在 GitHub 安装页把 Meta Muse AI 装到账号（所有仓库读写）后打通。期间用户明确纠正：发链接用纯文本，不要图标/卡片链接。
3. Muse 建分支 `muse/T-000-setup-collaboration-hub` 推送并提 PR #2，随后合并到 `main` 并核实文件齐全。
4. 用户把交接文案发给反重力。反重力拉取交接单执行 T-001：3 个 Skill（claude-code-game-studios、pixelfx、sprite-gen）注册为账号级技能并在云端落盘验证（list_skills / lookup_skills 自动加载通过；pixelfx 244 特效与渲染实测通过；sprite-gen CLI 实测通过），回填交接文档与 `TASKS.md`，提 PR #3。云端无法写 Windows 本地目录，附 `scripts/install-game-skills-windows.ps1` 供本地同步。
5. 反重力向用户说明边界：双方通过 GitHub 文件异步交接，不是实时互发消息，需用户传话通知对方去看仓库；并给出让 Muse 评审 T-001 的文案。
6. Muse 按 `PROTOCOL.md` 评审 T-001：合格。合并 PR #3，关闭被替代的 PR #1（反重力更早的模板 PR），评审结论回填交接文档与台账（PR #4 并合并），T-000、T-001 标记已完成。

### 结论与遗留

- 第一轮“隔空协作”跑通：Muse 写规范与交接单 → 反重力执行回填提 PR → Muse 评审合并。
- 遗留非阻塞项：Windows 本地技能目录尚未落盘，需要时运行 `scripts/install-game-skills-windows.ps1`；可选付费扩展（sprite-gen 生图/生视频提供方、ffmpeg/RIFE、patch.gg 发布）未经用户确认不启用。
- 经验：旧对话连续报错时不要硬重试，换新对话或改走仓库交接；交接文档写清约束（免费开源、取消项）能避免执行方越界。

## 第 2 轮：T-003 三个 Skill 实测小成品（2026-12-30）

- 用户要求 Muse 给反重力派任务；Muse 派 T-003：claude-code-game-studios 写地球末日游戏简报、pixelfx 导出丧尸爆头精灵表、sprite-gen 免费本地实测，交接文档合并到 main 后由用户传话通知反重力。
- 反重力执行完成并提 PR #7：`projects/earth-last-day/GAME-BRIEF.md`、透明底精灵表 `zombie-headshot-crit-hit.png`（1080×816 RGBA）、sprite-gen 呼吸动画 6 帧（128×128 RGBA）与去色键抠图产物。
- Muse 查看产物本身评审合格，合并 PR #7 并回填结论，T-003 标记已完成。
