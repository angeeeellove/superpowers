# CUSTOMIZATIONS.md — superpowers 定制线登记表

> 本文件是 fork 定制线的唯一登记入口：每个定制点的位置、内容摘要、来源与状态。
> 纪律：每次官方同步合并前后各过一遍本表；合并后运行 `scripts/verify-customizations.sh` 断言全过才算交付。
> 分支：`feature/v7.0.2-hcj`（基于官方 v7.0.2）｜基线 tag：`v7.0.2-hcj.0`｜定制 tag：`v7.0.2-hcj.N` 递进

## 设计原则

1. **三层归属**：L0 全局 CLAUDE.md（零冲突，偏好收窄）＜ L1 新增文件（近零冲突）＜ L2 修改官方文件（薄改）
2. **薄改 + 新文件**：官方 SKILL.md 只留 ≤3 行 hook 指向自有 skill，正文放新文件——官方更新时冲突面最小
3. **一个定制点一个 commit**，message 说明改哪个 skill 的哪个环节、为什么
4. **反哺优先**：通用性强的定制优先 PR 回 obra/superpowers，被采纳即消除分叉

## L1 新增文件（零冲突）

| # | 路径 | 内容 | 来源 | 状态 |
|---|---|---|---|---|
| 1 | `skills/test-scoping/SKILL.md` | S0/S1/S2 测试必要性分级表（Java 企业栈特化：S0 纯 POJO/MapStruct/常量/枚举禁测；S1 高风险语义必测——资损/安全/状态一致性、非平凡算法、解析与对外契约、并发/缓存/事务边界、框架扩展点（hcj.8 由「Service 分支」收窄）；S2 普通 Service 分支默认不测；任务级红绿批量执行（hcj.8）；优先 Mockito 纯 Mock） | 自有 CLAUDE.md 测试铁律（全文下沉） | ✅ 已实施（v7.0.2-hcj.2；hcj.8 减量修订） |
| 2 | `skills/disciplined-commit/SKILL.md` | 原子提交纪律：`type:中文描述` 规范、提交前安全检查（无调试残留/硬编码密钥） | tony/skills `commit` × 自有提交规范 | ✅ 已实施（v7.0.2-hcj.4） |
| 3 | `skills/spike/SKILL.md` | worktree 中无提交技术验证 / 策略比选 / 多轮收敛 | tony/skills `spike` | ✅（v7.0.2-hcj.5）：与官方 brainstorming 轻量 spike 分工——官方管会话内随手验证，本 skill 管 L3 重档（隔离纪律/结构化比选/3 轮收敛熔断/决策记录） |
| 4 | `scripts/verify-customizations.sh` | 定制断言脚本：grep 校验各 hook 行与关键表存在，合并后必跑 | 自有（tony evals 思想最小版） | ✅ 已实施（v7.0.2-hcj.2） |
| 5 | `skills/task-sizing/SKILL.md` | L1/L2/L3 任务规模定级（L1 直接做、L2 一句话方案、仅 L3 进全流程并产出计划文件；拿不准升一级，中途升级立即执行） | 自有核心规则 1（与 L2 #8 brainstorming 规模门配套） | ✅ 已实施（v7.0.2-hcj.6） |
| 6 | `skills/ui-reconstruction-verify/SKILL.md` | UI 还原视觉验证闸门（verification-before-completion 的 UI 场景执行形态）：实现截图×设计稿并排比对出差异清单，修一轮再验、两轮未收敛即停；差异分结构性/装饰性（装饰性≤3 项可豁免）、第 2 轮起只截差异区域、轮内禁改清单外、单轮截图数≤区域数+1；未修差异逐项列明位置+设计稿值 vs 实现值+原因交用户裁决；无截图能力显式声明未做视觉验证 | figma UI 还原纪律（2026-12-14 团队讨论定案，验证段独立成 skill） | ✅ 已实施（2026-12-14 批次 7；落地当日漏登记，12-15 补记） |

## L2 薄改（每处 ≤3 行 hook）

| # | 文件 | hook 内容 | 来源 | 状态 |
|---|---|---|---|---|
| 1 | `skills/test-driven-development/SKILL.md` | RED 之前加 Step 0：先跑 test-scoping 分级，S0 直接跳过 TDD 走实现+验证 | 自有核心规则 2 | ✅（v7.0.2-hcj.2） |
| 2 | `skills/systematic-debugging/SKILL.md` | 根因确认后：先把 bug 固化为失败测试再修 | tony `tdd-fix` | ⛔ 取消：官方 7.0.2 已原生覆盖（Phase 4.1 Create Failing Test Case），试金石——插件已修不重复约束 |
| 3 | `skills/verification-before-completion/SKILL.md` | diff 自查清单（无无关改动、System.out/注释代码/硬编码密钥）+ AI slop 审计 + 验证=重新执行而非对照记忆 | 自有核心规则 3 × tony `slop`/`double-check` | ✅（v7.0.2-hcj.3）：diff 自查节 3 行内嵌（固定短清单，独立 skill 无价值，形态偏差已记录）；double-check 官方已原生覆盖（Iron Law fresh evidence），未重复 |
| 4 | `skills/receiving-code-review/SKILL.md` | 反馈甄别：先辨人/机器、是否有效发现，有效发现转原子提交 | tony `respond` | ✅（v7.0.2-hcj.4）：Feedback Triage 节内嵌，有效发现链到 disciplined-commit |
| 5 | `skills/subagent-driven-development/SKILL.md` | model 档位必填（机械=轻量档，终审与架构=最强档）；fix→re-review ≤2 轮熔断；briefing 必含精确接口签名；终审 subagent 不省 | 自有成本纪律（措辞去环境化） | ⛔ 取消（批次 3 复核）：官方原生覆盖第 1/3/4 项（Model Selection 强制显式档位、brief 必含接口签名、final review 强制最强档）；第 2 项熔断由官方 5 轮上限+cap 裁决机制结构性覆盖，硬改轮次数与 `references/fix-loop.md` 内部机制冲突，冲突面大于收益；熔断后去向由「升级人工」换为官方「cap 后 controller 裁决+final review 复核 parked 项」 |
| 6 | `skills/dispatching-parallel-agents/SKILL.md` | 并行度上限 3；文件互斥才并行，有共享文件/接口耦合降级串行 | 自有成本纪律 | ✅（v7.0.2-hcj.4）：Parallelism Cap 节内嵌 |
| 7 | `skills/executing-plans/SKILL.md` | 开头加态势盘点：当前分支/worktree/相关工单/项目约定 | tony `situate` | ✅（v7.0.2-hcj.4）：Situate 段落入 Setup，盘点结论入 ledger（分支/worktree 官方已有，hook 补工单关联+项目约定） |
| 8 | `skills/brainstorming/SKILL.md` | 顶部规模分级门：L1 直接做、L2 一句话方案、仅 L3 进全流程且仅 L3 产出计划文件 | 自有核心规则 1 | ✅（v7.0.2-hcj.6）：Task Sizing Step 0 闸门内嵌，分级表由 L1 `task-sizing` skill 承载（brainstorming 为官方最高频改动文件，严格薄改） |
| 9 | `skills/writing-plans/SKILL.md` + `task-sizing` + `test-scoping` | L3 验收场景前置：计划头强制 Acceptance Scenarios（WHEN/THEN），S1 测试从场景导出 | Spec Kit/OpenSpec 思想（2026-12 技术雷达） | ✅（v7.0.2-hcj.7） |
| 10 | `skills/verification-before-completion/SKILL.md` | Fix Verdict 三态判据（verified/partial/failed，只有 verified 允许声称修好）+ 场景清单即范围契约（未验证场景显式披露） | Spec Kit converge/bug 三态（2026-12 技术雷达） | ✅（v7.0.2-hcj.7） |
| 11 | `skills/subagent-driven-development/SKILL.md` | Dispatch-only：controller 只派发/评审/裁决，主会话不写实现代码 | GSD 上下文隔离思想（2026-12 技术雷达） | ✅（v7.0.2-hcj.7） |

## 留守 L0（不进 fork）

主会话 token 纪律、变更与验证最小化、/clear 会话治理、文档治理体系——跨所有活动生效，不绑 skill 触发点，ZCode AGENTS.md 与 Claude CLAUDE.md 各自保留全文。

## 不移植清单（防膨胀）

tony/skills 的依赖升级类（ruff/terraform/package-updater，非 Maven 体系）、写作商业类（lean/voice/business）、实验类（weave/model-cli/agent-messaging）、工单类（ticket/goal-planner，YAGNI）。

## 双事实源约定

- S0/S1/S2 等下沉内容：**fork skill 与 ZCode AGENTS.md 各存全文**，改一处必过另一处（ZCode 无 superpowers，必须独立成立）
- 全部 L2 落地后，Claude CLAUDE.md 对应条目收缩为一句指针（沿用文件内「已由 X 内置」注记模式）

## 安装指向说明

- **分发通道（2026-12-10 起）**：teamai 统一分发——team-ai-config（分发仓）经 `teamai pull` 同步到 `~/.claude/skills/` 与 `~/.zcode/skills/`，Claude Code / ZCode 均从各自 skills 目录加载，不再走插件市场
- Claude Code 侧 `superpowers@claude-plugins-official`（6.4.1，hcj.6 切换时漏卸）与 `superpowers@superpowers-dev`（hcj.6 快照）已于 2026-12-10 卸载，`superpowers-dev` marketplace 注册同步移除
- `plugin.json`/`marketplace.json` 版本号随批次照常递增，仅作开发源标识；快照刷新要求（2026-11-15 实测教训）随市场通道退役而失效

## 同步合并流程（官方发版时）

1. `git checkout main && git pull upstream main && git push origin main`
2. `git checkout feature/v7.0.2-hcj && git merge main`（merge 不 rebase；`rerere.enabled=true`）
3. 冲突对照本表逐条解决 → 跑 `scripts/verify-customizations.sh`
4. `plugin.json`/`marketplace.json` 版本号 = 官方新版 + `-hcj.N` 后缀；打 tag `v<官方版>-hcj.N` 推送
5. CLAUDE.md / ZCode AGENTS.md 版本注记随动

## 更新记录

- 2026-11-06 初版：登记表建立；基线 `v7.0.2-hcj.0`；版本标识 `7.0.2-hcj.1`；全部定制点待实施
- 2026-11-06 批次 1（`v7.0.2-hcj.2`）：`test-scoping` skill、TDD Step 0 闸门、`verify-customizations.sh`（9 断言）落地
- 2026-11-06 批次 2（`v7.0.2-hcj.3`）：验证 skill diff 自查节落地（3 行内嵌）；systematic-debugging 定制点取消（官方原生覆盖）；断言扩至 12 项
- 2026-11-06 批次 3（`v7.0.2-hcj.4`）：`disciplined-commit` skill、receiving-code-review 反馈甄别、dispatching-parallel-agents 并行度约束、executing-plans 态势盘点落地；subagent-driven-development 成本纪律定制点取消（官方原生覆盖+机制冲突）；断言扩至 21 项。至此除 `spike`（候选）与 `brainstorming`（观察中）外全部定制点收口；「全部 L2 落地→CLAUDE.md 收缩为指针」待 #8 brainstorming 出观察结论后一并执行
- 2026-11-06 批次 3 终审修复：disciplined-commit 双事实源锚点 ②→①（diff 自查在底线①）、「两处全文」收敛为「展开版」表述；#5 取消理由编号指代修正（覆盖的是第 1/3/4 项）、熔断去向语义替换点明
- 2026-11-15 批次 4（`v7.0.2-hcj.5`）：`spike` skill 落地（与官方轻量形态分工：隔离纪律/结构化比选/3 轮收敛熔断/决策记录）；断言扩至 24 项；批次 3 曾于另一会话完成、本会话核查断言后补推送 hcj.4。**定制线仅剩 #8 brainstorming 规模门（⏸ 等观察结论）**
- 2026-11-15 规模门（`v7.0.2-hcj.6`）：实测确认 7.0.2 对 L2 仍有仪式感 → brainstorming Task Sizing Step 0 + `task-sizing` skill 落地；断言扩至 29 项。**13 个定制点全部收口：11 落地 + 2 取消（官方原生覆盖）**。后续顺序：①安装切换（卸官方版 → fork marketplace）→ ②CLAUDE.md 指针化收缩（**必须先装后缩**，避免约束真空）→ ③Actions 自动同步 workflow
- 2026-12-06 簿记修正：`task-sizing` 补入 L1 表（#5）；收口统计由「12 点：9 落地 + 3 取消」修正为「13 点：11 落地 + 2 取消」（按表实数核对，2026-12-06 对照上游 v7.0.2 审计发现）
- 2026-12-06 批次 5（`v7.0.2-hcj.7`）：验收场景前置（#9，跨 writing-plans/task-sizing/test-scoping）、修复三态判据与场景范围契约（#10）、SDD 主会话纪律（#11）落地；断言 29→35 项；顺带修复断言脚本潜伏 bug（FAIL 行多字节变量解析，bash 3.2）。来源：2026-12-06 技术雷达（Spec Kit 1.0/OpenSpec 2.0/GSD 归档转社区），借思想不借框架。**16 个定制点：14 落地 + 2 取消**
- 2026-12-10 批次 6（`v7.0.2-hcj.8`）：测试纪律减量（L1 #1 修订）——S1 判据由「Service 业务方法（分支/计算/状态流转/异常路径）」收窄为高风险语义（资损/安全/状态一致性、非平凡算法、解析与对外契约、并发/缓存/事务边界、框架扩展点），普通 Service 分支（判空/简单委托）降级 S2；红绿改任务级批量（先写完全部 S1 测试→一次验红→一次实现转绿），取消逐用例微循环，Iron Law 保留；双事实源段落据实修正（test-scoping 与 task-sizing 两处；AGENTS.md/CLAUDE.md 均仅剩指针、无全文）。动机：模型能力上升期测试边际收益集中在高风险语义，仪式性分支测试是纯税——减量不减闸。断言 35→37 项
- 2026-12-10 分发通道切换：Claude Code 卸载 `superpowers@claude-plugins-official`（6.4.1 官方旧版，hcj.6 切换时漏卸）与 `superpowers@superpowers-dev`（hcj.6 快照，hcj.7/hcj.8 均未刷新），移除 `superpowers-dev` marketplace 注册；skills 统一经 teamai 分发（team-ai-config → `~/.claude/skills` + `~/.zcode/skills`），hcj.8 内容经 `teamai pull` 验证已到两侧。插件市场快照通道退役，此后定制批次无需 marketplace update / plugin update
- 2026-12-14 批次 7：`ui-reconstruction-verify` skill 落地（9363e91 初版 + e0b67eb 成本护栏 + c618c7c 披露纪律）；经 publish 变换入 team-ai-config（superpowers-ui-reconstruction-verify，5db2d84/cdc7ce8/c3ac32b）并同步规则 #13 qg-figma-ui-reconstruction。**本行 12-15 补登记**（落地当日漏登记；批次 7 落地时漏打 tag/漏升 plugin 版本——hcj.7/hcj.8 均已照惯例执行，本批次为唯一断点，12-16 已补 tag v7.0.2-hcj.9）
- 2026-12-15 路由表接线：team-ai-config `rules/superpowers-bootstrap.md` 路由表 18→19 行，`superpowers-ui-reconstruction-verify` 排 verification-before-completion 之后（其 UI 还原场景执行形态）；触发链由「规则 #13 单线点名」升级为「bootstrap 路由表 + 规则 #13 + skill 清单描述」三层
- 2026-12-16 勘误与补齐：核实远程 tag 实际至 v7.0.2-hcj.8（hcj.7/hcj.8 均已打 tag 升号，此前「hcj.7 起未打 tag」系本地 tag 未 fetch 的误判）；批次 7 补版本标识 7.0.2-hcj.9（marketplace.json + plugin.json）与 tag v7.0.2-hcj.9，惯例恢复连续
