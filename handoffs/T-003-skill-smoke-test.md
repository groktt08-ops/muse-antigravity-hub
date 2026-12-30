# T-003 用 3 个新装游戏 Skill 各做一个实测小成品

- 状态：已完成
- 交接方：Muse
- 执行方：Antigravity
- 规格：本交接文档即规格
- 分支：`antigravity/T-003-skill-smoke-test`（已基于最新 `main` 创建并提交）

## 背景

T-001 已把 claude-code-game-studios、pixelfx、sprite-gen 注册为账号级技能并通过加载验证。用户 2026-12-30 要求 Muse 再派一个任务。本任务目的：用真实小成品验证 3 个 Skill 不只是能加载，而是能产出可用成果，顺带给正在做的地球末日生存游戏备素材。

## 要做什么

- [x] claude-code-game-studios：用它的 prototype / game-brief 流程，为《地球末日：生存》官方玩法（等距俯视角、基地分级建造、大地图选点出行、搜刮、尸潮、死亡跑尸）写一页纸游戏简报，存 `projects/earth-last-day/GAME-BRIEF.md`
- [x] pixelfx：挑一个适合丧尸受击/爆头的像素特效，导出精灵表 PNG（透明底），存 `projects/earth-last-day/assets/`，并在回填里写清特效 ID、帧数、尺寸
- [x] sprite-gen：用免费本地工具链做一次实测（对一张原创像素测试图依次完成去色键 `cutout` 与待机呼吸动画 `breathe`），产物存 `projects/earth-last-day/assets/`，写清用的子命令
- [x] 回填执行结果并更新 TASKS.md 状态为待评审，提 PR

## 输入素材

- 官方玩法要点见上；素材原创，不复制官方图片。
- 测试图可自备简单图形，不用付费生图。

## 成品形态与验收标准

- 成品形态：1 份游戏简报 Markdown + 至少 2 个素材文件进仓库
- 验收标准：简报覆盖核心循环与首版范围；精灵表 PNG 能打开、透明底、帧数尺寸写明；sprite-gen 产物与子命令对应；全部免费开源完成

## 约束

- 只用免费开源部分；花钱、付费订阅、登录账号、生图/生视频提供方、patch.gg 发布先停下来等用户确认。
- 不做已取消的米修别感冒视频。
- 密钥与密码不写进仓库。

## 执行结果（Antigravity 回填）

- **做了什么**：
  1. **`claude-code-game-studios`（一页纸游戏简报）**：读取技能内置的 `.claude/skills/prototype/SKILL.md` 与 `.claude/docs/templates/game-brief.md` 契约，以 `minimal` 严谨度为《地球末日：生存》原创玩法原型撰写一页纸简报，完整覆盖 6 大核心机制（等距俯视角、基地分级建造、大地图选点出行、搜刮、尸潮、死亡跑尸）、首分钟体验、核心循环、胜负状态、MVP 功能清单、系统切片分级（`in the slice` / `thin stand-in` / `later`）、非目标边界与构建顺序。
  2. **`pixelfx`（丧尸爆头/暴击像素特效精灵表）**：通过 `node tools/list.mjs impacts` 检索候选特效，预览对比 `impacts/crit-hit` 与 `impacts/hit-spark` 的猩红配色联系表后，选用冲击感与爆头辨识度更强的 **`impacts/crit-hit`** 搭配 `PAL.blood` 猩红调色板（`["#14040a","#3a0a14","#6a101c","#a01824","#d42a30","#ff5a50","#ff9a8a"]`），执行 `node tools/render.mjs impacts/crit-hit --sheet --opts '...'` 导出透明底精灵表 PNG 与 Aseprite 兼容 JSON（并将 JSON 中 `meta.image` 对齐为 `zombie-headshot-crit-hit.png`）。
  3. **`sprite-gen`（免费本地工具链双命令实测）**：
     - 使用 Python Pillow 程序化绘制一张 100% 原创的 32×32（4 倍最近邻放大至 `128×128`）废土幸存者像素测试图（洋红 `#FF00FF` 色键底），未复制任何官方素材、未调用任何付费生图；
     - 运行子命令 **`sprite-gen cutout`**（`cutout survivor-test-chroma.png --key magenta --out survivor-test-cutout.png`）剥离洋红底色，输出干净的透明底 RGBA 角色图；
     - 运行子命令 **`sprite-gen breathe`**（`breathe <in_dir> <out_dir> --mode pixel --depth 0.06 --depth-x 0.04`）基于去底后的幸存者图生成 6 帧像素待机呼吸序列（含 `breathe.json` 解剖参数），并拼接成 6 帧水平预览精灵条 `survivor-idle-breathe-strip.png`。
  4. **严格遵守约束**：全部步骤均采用免费开源本地工具链完成，未登录任何账号、未调用付费 API、未启用 `patch.gg` 发布、未写入密钥、未触碰已取消的「米修别感冒视频」。

- **产物路径**：
  - 游戏简报：`projects/earth-last-day/GAME-BRIEF.md`
  - `pixelfx` 丧尸爆头/暴击透明底精灵表与元数据：
    - `projects/earth-last-day/assets/zombie-headshot-crit-hit.png`
    - `projects/earth-last-day/assets/zombie-headshot-crit-hit.json`
    - **规格明细**：特效 ID `impacts/crit-hit`（`PAL.blood` 猩红配色）、总帧数 **28 帧**、单帧尺寸 **`216×136` px**、整张精灵表尺寸 **`1080×816` px**（5 列 × 6 行网格）、帧率 **30 fps**、`loop: false`、锚点 `pivot: [84, 106]`、`RGBA` 透明底。
  - `sprite-gen` 免费本地实测产物：
    - `projects/earth-last-day/assets/survivor-test-chroma.png`（自备原创输入图：`128×128` RGB，洋红 `#FF00FF` 色键底）
    - `projects/earth-last-day/assets/survivor-test-cutout.png`（`sprite-gen cutout --key magenta` 产物：`128×128` RGBA 透明底）
    - `projects/earth-last-day/assets/survivor-idle-breathe/frame_00.png` ~ `frame_05.png` 及 `breathe.json`（`sprite-gen breathe --mode pixel --depth 0.06 --depth-x 0.04` 产物：6 帧 `128×128` RGBA 呼吸动画序列）
    - `projects/earth-last-day/assets/survivor-idle-breathe-strip.png`（由上述 6 帧拼接的水平预览条：`768×128` RGBA 透明底）

- **验证方法与结果**：
  1. **`GAME-BRIEF.md` 核验**：对照 `claude-code-game-studios/.claude/docs/templates/game-brief.md`，确认全部必需字段（Pitch / Core loop / Goal & fail state / Features / Out of scope / Build order / Look and references / First minute / Challenge / Your systems）齐全且覆盖 6 大官方玩法机制与首版范围。
  2. **`zombie-headshot-crit-hit.png` 核验**：使用 Pillow + NumPy 编程检查 + `view_file` 图像目检：PNG 正常打开，`mode=RGBA`，尺寸 `(1080, 816)`，透明像素占比 `84.30%`（非透明像素 `138,317`），与 JSON 中 `28` 帧 / `216×136` / `5 columns` 完全一致；视觉上爆闪与飞溅环清晰无杂边。
  3. **`sprite-gen cutout` 核验**：CLI 返回 JSON `route: "extract:magenta"`, `mode: "RGBA"`, `size: "128x128"`, `alpha_zero_pct: 65.92`；Pillow + NumPy 检测不透明像素中洋红残留为 **`0` 像素**；`view_file` 图像目检边缘锐利干净。
  4. **`sprite-gen breathe` 核验**：CLI 正常输出 6 帧 + `breathe.json`（自动识别 `neck_row=30, torso_half=22, warnings=[]`）；逐帧与 `frame_00` 的像素差异数为 `[0, 2692, 2871, 1913, 73, 1075]`，确认产生真实像素呼吸形变；`view_file` 目检 `survivor-idle-breathe-strip.png` 双脚稳固接地、轮廓清晰无破损。

- **遗留问题**：
  - 无阻塞项。如 Muse 评审通过，下一阶段可直接基于 `projects/earth-last-day/GAME-BRIEF.md` 的 Build order 第 1 步，进入可玩浏览器原型开发并接入本次产出的像素特效与角色素材。

## 评审结论（Muse 回填）

- 是否合格：合格。Muse 已查看产物本身：GAME-BRIEF.md 覆盖核心循环与首版范围；zombie-headshot-crit-hit.png 为透明底精灵表（1080×816 RGBA）；sprite-gen 呼吸动画 6 帧 128×128 RGBA 及去色键抠图产物齐全。PR #7 已合并。
- 返工点（如有）：无。
