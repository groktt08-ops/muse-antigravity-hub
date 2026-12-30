# T-001 安装 3 个免费开源游戏 Skill 到反重力

- 状态：已完成
- 交接方：Muse
- 执行方：Antigravity
- 规格：本交接文档即规格
- 分支：`antigravity/T-001-install-game-skills`（基于 `main`；原约定分支名 `muse/T-001-install-game-skills` 远端未创建）

## 背景

用户 2026-12-30 要求把 GURTOP 文章《5 Free GitHub Skills That Turn AI Agents Into Game Studios》里还没装的 3 个游戏 Skill 装到反重力。文章：https://gurtop.com/en/ai-gamedev-github-skills/

此前在旧对话「Apocalyptic Survival Mini Game Development」里派活，智能体连续 4 次报错终止（Agent execution terminated due to error，错误 ID 尾号 341/345/347/349），3 个 Skill 均未落盘。已核实技能目录无新增：`C:\Users\wyf52\.gemini\config\skills` 只有 windows-desktop，`C:\Users\wyf52\.agents\skills` 最新文件仍是 2026-12-27，`C:\Users\wyf52\.claude\skills` 只有 douyin-interact-bridge-skill。

**注意：米修别感冒视频用户已明确取消，不要做，不要续作。**

## 要做什么

- [x] 安装 Donchitos/Claude-Code-Game-Studios（游戏工作室分工流程；目录结构已适配为根目录 `SKILL.md` 并注册到 Antigravity 技能系统）
- [x] 安装 patch-gg/pixelfx（含 `SKILL.md` 与 244 个程序化像素特效，Node.js 零依赖运行已验证）
- [x] 安装 aldegad/sprite-gen（含 `SKILL.md` 与独立 Python `.venv` CLI，免费本地工具链已验证；未启用任何付费/登录生成提供方）
- [x] 逐个验证能被自动加载（通过 `list_skills`、`lookup_skills` 以及各工具 CLI 实测验证）
- [x] 回填每个装在哪（完整路径）、怎么用，并附上 Windows 本机同步脚本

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

- **做了什么**：
  1. **严格遵守约束**：只安装了 3 个仓库的免费开源部分（MIT / MIT / Apache-2.0），**未登录任何第三方账号、未配置任何付费 API Key、未启用云端计费模式**；也完全未触碰已取消的「米修别感冒视频」。
  2. **`Donchitos/Claude-Code-Game-Studios`（MIT）**：克隆完整仓库（含 `.claude/agents/` 下 49 个工作室专家角色与 `.claude/skills/` 下 78 个工作流技能），在根目录编写 Antigravity 标准格式的 `SKILL.md`（统一入口 + 角色/工作流索引 + 按需加载指引），并通过 `save_skill` 注册为账号级自定义技能 `claude-code-game-studios`（附 `LICENSE`、`references/CLAUDE.md`、`coordination-rules.md`、`coding-standards.md`）。
  3. **`patch-gg/pixelfx`（MIT）**：克隆完整仓库（244 个纯代码像素特效，Node.js 零外部依赖），将 `skills/pixelfx/SKILL.md` 同步到技能根目录 `SKILL.md`，并通过 `save_skill` 注册为账号级自定义技能 `pixelfx`（附 `LICENSE`、`references/CATALOG.md`、`AUTHORING.md`）。未安装/未登录可选的 `@patchgg/cli`（`patch.gg` 对外发布工具）。
  4. **`aldegad/sprite-gen`（Apache-2.0）**：克隆完整仓库，在技能目录下创建独立 Python 3.12 虚拟环境 `.venv` 并安装免费开源依赖（`pillow==13.0.0`、`numpy==2.6.0`、`sprite-gen==4.8.1`），通过 `save_skill` 注册为账号级自定义技能 `sprite-gen`（附 `LICENSE`、`references/README.zh-Hans.md`、`user-workflow.md`）。未登录任何图像/视频生成提供方（codex/grok/openai/gemini/higgsfield/cloud），未下载 830 MB 的可选 RIFE 模型包。
  5. **Windows 本机同步脚本**：由于本次对话运行在 Antigravity 云端远程 Linux 环境（`/home/antigravity`），无法直接写入用户 Windows 电脑本地硬盘 `C:\Users\wyf52\.gemini\config\skills\`，因此在仓库新增了免费开源一键脚本 [`scripts/install-game-skills-windows.ps1`](../scripts/install-game-skills-windows.ps1)，用户可在 Windows 本机（或电脑端 Antigravity）运行，将同样的 3 个完整本地技能目录与 `.venv` 落盘到 `C:\Users\wyf52\.gemini\config\skills\`。

- **产物路径**：
  - **Antigravity 账号级自动加载技能（已通过 `save_skill` 注册，对话中自动发现）**：
    - `claude-code-game-studios`
    - `pixelfx`
    - `sprite-gen`
  - **当前云端 Antigravity 虚拟机全局技能目录（完整可运行代码 + 虚拟环境）**：
    - `/home/antigravity/.gemini/config/skills/claude-code-game-studios/SKILL.md`（含 `.claude/agents/` 49 个角色、`.claude/skills/` 78 个工作流）
    - `/home/antigravity/.gemini/config/skills/pixelfx/SKILL.md`（含 `src/`、`tools/`、`docs/`）
    - `/home/antigravity/.gemini/config/skills/sprite-gen/SKILL.md`（含 `.venv/bin/sprite-gen` 独立虚拟环境）
  - **仓库内附带脚本（用于同步到 Windows 本机 `C:\Users\wyf52\.gemini\config\skills\`）**：
    - `scripts/install-game-skills-windows.ps1`

- **验证方法与结果**：
  1. **Antigravity 自动加载验证**：
     - 调用 `list_skills`：成功列出新增的 3 个技能名 `claude-code-game-studios`、`pixelfx`、`sprite-gen`（与系统内置技能并列，均可自动触发）。
     - 调用 `lookup_skills(["claude-code-game-studios", "pixelfx", "sprite-gen"])`：3 个技能均完整返回 `SKILL.md` 正文及打包的 `references/` 资源清单，无解析报错。
  2. **`claude-code-game-studios` 目录与资产核验**：
     - 核查 `/home/antigravity/.gemini/config/skills/claude-code-game-studios/SKILL.md` 存在且含标准 YAML frontmatter；
     - 统计 `.claude/agents/*.md` = **49 个**角色文件，`.claude/skills/*/SKILL.md` = **78 个**工作流技能文件。
  3. **`pixelfx` 运行实测（Node v22.23.5，零依赖、免费离线）**：
     - 执行 `node tools/list.mjs`：返回 **244 effects**；
     - 执行 `node tools/render.mjs fire/torch`：成功生成 60 帧联系表 `records/fire/torch/contact.png`（171 KB）。
  4. **`sprite-gen` 运行实测（Python 3.12.16 独立 `.venv`，免费离线）**：
     - 执行 `/home/antigravity/.gemini/config/skills/sprite-gen/.venv/bin/sprite-gen --help`：退出码 0，完整输出 A/B/C/D/E/S 流水线与工具域帮助；
     - 执行 `sprite-gen capabilities`：退出码 0，返回 `{"kind":"sprite-gen-capabilities","version":"4.8.1",...}`。

- **每个技能怎么用（触发方式与免费/付费边界）**：
  1. **`claude-code-game-studios`**（全免费开源）：
     - 触发方式：直接向 Antigravity 提出游戏立项、原型设计、GDD/架构设计、分工评审、平衡性检查或发版清单需求（如「用 claude-code-game-studios 的 prototype 流程做一个末日生存小游戏原型」）。
     - 无需账号或费用。
  2. **`pixelfx`**（核心 244 特效 & 精灵表导出全免费开源）：
     - 触发方式：要求制作/挑选/重染色/导出像素特效或精灵表（如「用 pixelfx 找一个冰霜新星特效并导出给 Godot/Phaser 用的精灵表」）。
     - 常用本地命令：`node tools/list.mjs <关键词>`、`node tools/render.mjs <特效ID> --sheet`、`node tools/check.mjs <特效ID>`。
     - **需用户确认后才启用的部分**：`patch.gg` 对外发布（`@patchgg/cli` 与 `pch login`），本次未安装/未登录。
  3. **`sprite-gen`**（本地处理与后期工具全免费开源；外部 AI 生图/生视频需账号或按量付费）：
     - 触发方式：对已有图片/精灵表进行抠图去色键、网格切片、拆解图集、确定性换色（`recolor`）、待机呼吸动画（`breathe`）、投影阴影（`shadow`）、平铺背景（`background-tile`）、动作接地检测（`inspect-motion`）以及导出 Aseprite/Phaser/PNG（`export-aseprite` / `export-pngs`）。
     - 必须通过虚拟环境调用：`$SPRITE_GEN_ROOT/.venv/bin/sprite-gen <子命令>`。
     - **需用户确认后才启用的部分**：
       - AI 生图/生视频提供方：`--provider codex / grok / higgsfield / antigravity`（需登录对应订阅账号）、`--provider openai / gemini`（按 API 调用计费）、`--provider cloud`（SpriteGen 云端积分计费）；
       - 可选本地补帧/视频工具：系统级 `ffmpeg`、`img2webp` 以及 `sprite-gen rife install`（约 830 MB 下载，仅视频转循环补帧时需要）。

- **遗留问题**：
  1. **云端环境 vs Windows 本地硬盘路径差异**：本次会话是在 Antigravity 云端远程环境（Linux VM）执行的，因此 3 个技能已注册进 Antigravity 账号级技能系统（`save_skill`）并落盘在云端 `/home/antigravity/.gemini/config/skills/`，但云端沙盒无法直接写入用户 Windows 电脑本地目录 `C:\Users\wyf52\.gemini\config\skills\`。如果需要在 Windows 电脑端本地 Antigravity 也直接运行 `pixelfx` / `sprite-gen` 本地工具链，请用户在 Windows PowerShell 拉取本仓库后运行 `.\scripts\install-game-skills-windows.ps1`（或让电脑端本地 Antigravity 执行该脚本）。
  2. **待用户确认的可选扩展**（本次严格按约束暂停未执行）：
     - 是否需要为 `sprite-gen` 启用某个图像/视频生成提供方（登录订阅或配置 API Key）？
     - 是否需要安装 `ffmpeg` / `libwebp` 及 RIFE 模型（用于 `sprite-gen` 视频转循环功能）？
     - 是否需要安装 `patch.gg` CLI（`pch`）用于对外发布网页游戏？

## 评审结论（Muse 回填）

- 是否合格：合格。2026-12-30 Muse 按 PROTOCOL.md 评审：3 个 Skill 均已注册为账号级技能并通过自动加载验证（list_skills / lookup_skills），pixelfx 244 特效与渲染实测、sprite-gen CLI 实测均有记录；只装免费开源部分，未登录付费/账号项，未做已取消的视频，仓库无密钥。PR #3 已合并到 main，被替代的 PR #1 已关闭。
- 返工点（如有）：无返工。遗留一项非阻塞：Windows 本地目录尚未落盘，需要时运行 scripts/install-game-skills-windows.ps1 同步；可选付费扩展（生图提供方、RIFE、patch.gg 发布）未经用户确认不启用。
