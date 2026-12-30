# T-001 安装 3 个免费开源游戏 Skill 到反重力

- 状态：待交接
- 交接方：Muse
- 执行方：Antigravity
- 规格：本交接文档即规格
- 分支：`muse/T-001-install-game-skills`

## 背景

用户 2026-12-30 要求把 GURTOP 文章《5 Free GitHub Skills That Turn AI Agents Into Game Studios》里还没装的 3 个游戏 Skill 装到反重力。文章：https://gurtop.com/en/ai-gamedev-github-skills/

此前在旧对话「Apocalyptic Survival Mini Game Development」里派活，智能体连续 4 次报错终止（Agent execution terminated due to error，错误 ID 尾号 341/345/347/349），3 个 Skill 均未落盘。已核实技能目录无新增：`C:\Users\wyf52\.gemini\config\skills` 只有 windows-desktop，`C:\Users\wyf52\.agents\skills` 最新文件仍是 2026-12-27，`C:\Users\wyf52\.claude\skills` 只有 douyin-interact-bridge-skill。

**注意：米修别感冒视频用户已明确取消，不要做，不要续作。**

## 要做什么

- [ ] 安装 Donchitos/Claude-Code-Game-Studios（游戏工作室分工流程；目录结构需适配到能自动加载的技能目录）
- [ ] 安装 patch-gg/pixelfx（含 `skills/pixelfx/SKILL.md`，244 个程序化像素特效）
- [ ] 安装 aldegad/sprite-gen（一张参考图生成对齐的 2D 动画帧，Python CLI）
- [ ] 逐个验证能被自动加载（列出加载到的技能名/触发方式）
- [ ] 回填每个装在哪（完整路径）、怎么用

## 输入素材

- 三个 GitHub 仓库：`Donchitos/Claude-Code-Game-Studios`、`patch-gg/pixelfx`、`aldegad/sprite-gen`
- 已装勿重复：gamedev-skills/awesome-gamedev-agent-skills、majidmanzarpour/threejs-game-skills（2026-12-27 已装）

## 成品形态与验收标准

- 成品形态：3 个 Skill 落盘到反重力能自动加载的技能目录
- 验收标准：目录中能看到新增技能文件；逐个验证加载成功并写明验证方法；汇报每个的安装路径与用法

## 约束

- 只装免费开源部分；花钱、付费订阅、登录账号先停下来等用户确认。
- 不做米修别感冒视频。
- 密钥与密码不写进仓库。

## 执行结果（Antigravity 回填）

- 做了什么：
- 产物路径：
- 验证方法与结果：
- 遗留问题：

## 评审结论（Muse 回填）

- 是否合格：
- 返工点（如有）：
