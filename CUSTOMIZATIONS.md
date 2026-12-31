# CUSTOMIZATIONS.md — superpowers 定制线登记表

> 本文件是 fork 定制线的唯一登记入口：每个定制点的位置、内容摘要、来源与状态。
> 纪律：每次官方同步合并前后各过一遍本表；合并后运行 `scripts/verify-customizations.sh` 断言全过才算交付。
> 分支：`feature/v7.1.0-hcj`（2026-12-31 自 feature/v7.0.2-hcj 更名对齐基座；内容基于上游 v7.1.0，旧名分支回卷 tag `v7.0.2-hcj.9` 保留纯 v7.0.2 状态）｜基线 tag：`v7.0.2-hcj.0`｜定制 tag：`v<官方版>-hcj.N`，编号随基座重新起算（v7.0.2-hcj.N → v7.1.0-hcj.N）

## 设计原则

1. **三层归属**：L0 全局 CLAUDE.md（零冲突，偏好收窄）＜ L1 新增文件（近零冲突）＜ L2 修改官方文件（薄改）
2. **薄改 + 新文件**：官方 SKILL.md 只留 ≤3 行 hook 指向自有 skill，正文放新文件——官方更新时冲突面最小
3. **一个定制点一个 commit**，message 说明改哪个 skill 的哪个环节、为什么
4. **反哺优先**：通用性强的定制优先 PR 回 obra/superpowers，被采纳即消除分叉

## L1 新增文件（零冲突）

| # | 路径 | 内容 | 来源 | 状态 |
|---|---|---|---|---|
| 1 | `skills/test-scoping/SKILL.md` | S0/S1/S2 测试必要性分级表（Java 企业栈特化：S0 纯 POJO/MapStruct/常量/枚举禁测；S1 高风险语义必测——资损/安全/状态一致性、非平凡算法、解析与对外契约、并发/缓存/事务边界、框架扩展点（hcj.8 由「Service 分支」收窄；hcj.2 对外契约再收窄：命中=修改或删除既有契约语义，纯新增字段/可选参数默认 S2）；S2 普通 Service 分支默认不测；任务级红绿批量执行（hcj.8）；任务档×测试档联动映射（hcj.2）；优先 Mockito 纯 Mock） | 自有 CLAUDE.md 测试铁律（全文下沉） | ✅ 已实施（v7.0.2-hcj.2；hcj.8 减量修订；hcj.2 收窄+联动映射；hcj.3 联动行对齐已有定案出口） |
| 2 | `skills/disciplined-commit/SKILL.md` | 原子提交纪律：`type:中文描述` 规范、提交前安全检查（无调试残留/硬编码密钥） | tony/skills `commit` × 自有提交规范 | ✅ 已实施（v7.0.2-hcj.4） |
| 3 | `skills/spike/SKILL.md` | worktree 中无提交技术验证 / 策略比选 / 多轮收敛 | tony/skills `spike` | ✅（v7.0.2-hcj.5）：与官方 brainstorming 轻量 spike 分工——官方管会话内随手验证，本 skill 管 L4 重档（hcj.2 档位重排：隔离纪律/结构化比选/3 轮收敛熔断/决策记录） |
| 4 | `scripts/verify-customizations.sh` | 定制断言脚本：grep 校验各 hook 行与关键表存在，合并后必跑 | 自有（tony evals 思想最小版） | ✅ 已实施（v7.0.2-hcj.2） |
| 5 | `skills/task-sizing/SKILL.md` | L1~L5 任务规模分级细则：分级表三列逐字同团队启动规则（判级三问定级：风险与取舍，行数不参与判级；L2 先做后审、L3 意图确认一句话、仅 L4 及以上产出计划文件）、护栏与数法、无人值守出口、判例与借口对照、验收场景前置 | 自有核心规则 1（与 L2 #8 brainstorming 规模门配套；规范表 2026-12-16 起以 team 仓 `rules/superpowers-bootstrap.md` 为准） | ✅ 已实施（v7.0.2-hcj.6）；hcj.1（7.1.0 基座）改写；hcj.2 五档化全文改写；hcj.3 机械修复快速道（L2 扩口+四判据护栏+判例/借口行）；hcj.3 走道报备（动手前一行报备+commit 后缀） |
| 6 | `skills/ui-reconstruction-verify/SKILL.md` | UI 还原视觉验证闸门（verification-before-completion 的 UI 场景执行形态）：实现截图×设计稿并排比对出差异清单，修一轮再验、两轮未收敛即停；差异分结构性/装饰性（装饰性≤3 项可豁免）、第 2 轮起只截差异区域、轮内禁改清单外、单轮截图数≤区域数+1；未修差异逐项列明位置+设计稿值 vs 实现值+原因交用户裁决；无截图能力显式声明未做视觉验证 | figma UI 还原纪律（2026-12-14 团队讨论定案，验证段独立成 skill） | ✅ 已实施（2026-12-14 批次 7；落地当日漏登记，12-15 补记） |

## L2 薄改（每处 ≤3 行 hook）

| # | 文件 | hook 内容 | 来源 | 状态 |
|---|---|---|---|---|
| 1 | `skills/test-driven-development/SKILL.md` | RED 之前加 Step 0：先跑 test-scoping 分级，S0 直接跳过 TDD 走实现+验证 | 自有核心规则 2 | ✅（v7.0.2-hcj.2）；hcj.3 Debugging Integration 补出口指向半句（S1 限定） |
| 2 | `skills/systematic-debugging/SKILL.md` | 根因确认后：先把 bug 固化为失败测试再修 | tony `tdd-fix` | ⛔ 取消：官方 7.0.2 已原生覆盖（Phase 4.1 Create Failing Test Case），试金石——插件已修不重复约束 |
| 3 | `skills/verification-before-completion/SKILL.md` | diff 自查清单（无无关改动、System.out/注释代码/硬编码密钥）+ AI slop 审计 + 验证=重新执行而非对照记忆 | 自有核心规则 3 × tony `slop`/`double-check` | ✅（v7.0.2-hcj.3）：diff 自查节 3 行内嵌（固定短清单，独立 skill 无价值，形态偏差已记录）；double-check 官方已原生覆盖（Iron Law fresh evidence），未重复 |
| 4 | `skills/receiving-code-review/SKILL.md` | 反馈甄别：先辨人/机器、是否有效发现，有效发现转原子提交 | tony `respond` | ✅（v7.0.2-hcj.4）：Feedback Triage 节内嵌，有效发现链到 disciplined-commit |
| 5 | `skills/subagent-driven-development/SKILL.md` | model 档位必填（机械=轻量档，终审与架构=最强档）；fix→re-review ≤2 轮熔断；briefing 必含精确接口签名；终审 subagent 不省 | 自有成本纪律（措辞去环境化） | ⛔ 取消（批次 3 复核）：官方原生覆盖第 1/3/4 项（Model Selection 强制显式档位、brief 必含接口签名、final review 强制最强档）；第 2 项熔断由官方 5 轮上限+cap 裁决机制结构性覆盖，硬改轮次数与 `references/fix-loop.md` 内部机制冲突，冲突面大于收益；熔断后去向由「升级人工」换为官方「cap 后 controller 裁决+final review 复核 parked 项」 |
| 6 | `skills/dispatching-parallel-agents/SKILL.md` | 并行度上限 3；文件互斥才并行，有共享文件/接口耦合降级串行 | 自有成本纪律 | ✅（v7.0.2-hcj.4）：Parallelism Cap 节内嵌 |
| 7 | `skills/executing-plans/SKILL.md` | 开头加态势盘点：当前分支/worktree/相关工单/项目约定 | tony `situate` | ⬆ 上移 L0（hcj.1）：上游 v7.1.0 该文件已到 19928 字节，放不下钩子；合并取上游一侧，规则正文迁入团队启动规则「执行计划的补充约定·开工先盘点」。历史：v7.0.2-hcj.4 落地为 Situate 段 |
| 8 | `skills/brainstorming/SKILL.md` | 顶部规模分级门（五档）：L1/L2 离开直接做（L2 事后贴完整 diff）、L3 轻量档意图确认一句话后离开本 skill 实施、L4 常规档/L5 完整档进全流程且仅 L4 及以上产出计划文件 | 自有核心规则 1 | ✅（v7.0.2-hcj.6）；hcj.1 改写；hcj.2 五档门+L3 出口（分级表见 L1 `task-sizing`）；hcj.3 L3 确认后置（定案无分歧先做后确认，HARD-GATE 第三例外） |
| 9 | `skills/writing-plans/SKILL.md` + `task-sizing` + `test-scoping` | L4 及以上验收场景前置：计划头强制 Acceptance Scenarios（WHEN/THEN），S1 测试从场景导出；计划尾部 `## 验收核对` 节：每个场景一条带 `Expected:` 的检查（接上游 v7.1.0 计划收尾节机制） | Spec Kit/OpenSpec 思想（2026-12 技术雷达） | ✅（v7.0.2-hcj.7）；hcj.1 扩计划尾部验收核对；hcj.2 档位引用随五档重排 |
| 10 | `skills/verification-before-completion/SKILL.md` | Fix Verdict 三态判据（verified/partial/failed，只有 verified 允许声称修好）+ 场景清单即范围契约（未验证场景显式披露） | Spec Kit converge/bug 三态（2026-12 技术雷达） | ✅（v7.0.2-hcj.7） |
| 11 | `skills/subagent-driven-development/SKILL.md` | Dispatch-only：controller 只派发/评审/裁决，主会话不写实现代码 | GSD 上下文隔离思想（2026-12 技术雷达） | ⬆ 上移 L0（hcj.1）：官方文件超 20000 字节上限，钩子删除、文件恢复上游原文；规则正文迁入团队启动规则「执行计划的补充约定·主会话只派发」。历史：v7.0.2-hcj.7 落地 |
| 12 | `skills/systematic-debugging/SKILL.md` | 已有定案出口（Prior-Verdict Exit）节：排查定案（前序会话结论/工单定案/决策记录，须有可指认来源，本会话临时判断不算）即视为根因调查完成——引用定案、核对当前代码一致即跳过取证重跑；失败测试可修复后补回归但须先红后绿（对修复前代码跑出失败再转绿；命中 test-scoping S1 语义判据仍测试先行）；首轮修复不中即定案过期回 Phase 1（升回后按原有三次上限执行） | 小 bug 修复流程税诊断（2026-12-25：人工 10 分钟的活流程 40 分钟，根因重跑与失败测试是最大两笔开销） | ✅（hcj.3 源分支，待批次发布）。形态偏离：正文 8 行直接内嵌官方文件，超「≤3 行 hook」惯例——出口是核心机制非指针，参照 #8 Step 0 先例；hcj.3 走道报备（跳取证前先一行报备，出口只免重新取证不免取证本身） |

## 留守 L0（不进 fork）

规范文本只在团队启动规则（team 仓 `rules/superpowers-bootstrap.md`，teamai 每会话注入，Claude Code / ZCode / Codex 共用），fork 不留副本：

- L1~L5 五档分级表（含护栏数法、无人值守出口）——fork `skills/task-sizing/SKILL.md` 逐字引用
- 执行计划的补充约定：主会话只派发（原 L2 #11）、开工先盘点（原 L2 #7）、主干保护——上游 v7.1.0 只在 main/master 上拦截，本团队后端仓主干 develop 同样视同主干

另有主会话 token 纪律、变更与验证最小化、/clear 会话治理、文档治理体系——跨所有活动生效、不绑 skill 触发点，ZCode AGENTS.md 与 Claude CLAUDE.md 各自保留。

## 不移植清单（防膨胀）

tony/skills 的依赖升级类（ruff/terraform/package-updater，非 Maven 体系）、写作商业类（lean/voice/business）、实验类（weave/model-cli/agent-messaging）、工单类（ticket/goal-planner，YAGNI）。

## 双事实源约定

- 分级表：规范文本在 team 仓 `rules/superpowers-bootstrap.md`（每会话注入），`skills/task-sizing/SKILL.md` 三列逐字引用——`scripts/verify-customizations.sh` 文末跨仓核对，发现 team 仓即逐行比对
- S0/S1/S2：以 fork skill 为准；CLAUDE.md 只留指针，`~/.zcode`/`~/.codex` 的 AGENTS.md 留浓缩全文（S1/S2 判据与 fork skill 收窄版同步，改判据时三处一起改）
- 上移的 #7、#11：只存启动规则，fork 不留

## 安装指向说明

- **分发通道（2026-12-10 起）**：teamai 统一分发——team-ai-config（分发仓）经 `teamai pull` 同步到 `~/.claude/skills/` 与 `~/.zcode/skills/`，Claude Code / ZCode 均从各自 skills 目录加载，不再走插件市场
- Claude Code 侧 `superpowers@claude-plugins-official`（6.4.1，hcj.6 切换时漏卸）与 `superpowers@superpowers-dev`（hcj.6 快照）已于 2026-12-10 卸载，`superpowers-dev` marketplace 注册同步移除
- `plugin.json`/`marketplace.json` 版本号随批次照常递增，仅作开发源标识；快照刷新要求（2026-11-15 实测教训）随市场通道退役而失效

## 同步合并流程（官方发版时）

1. `git checkout main && git pull upstream main && git push origin main`
2. `git checkout feature/v7.1.0-hcj && git merge main`（merge 不 rebase；`rerere.enabled=true`）
3. 冲突对照本表逐条解决 → 跑 `scripts/verify-customizations.sh`（v7.1.0 基座起内含上游体积与目录规范测试；另把可离线运行的上游测试跑一遍，结果如实记录）
4. `plugin.json`/`marketplace.json` 版本号 = 官方新版 + `-hcj.N` 后缀；打 tag `v<官方版>-hcj.N` 推送
5. CLAUDE.md / ZCode AGENTS.md 版本注记随动

注意：`executing-plans`（19928 字节）与 `subagent-driven-development`（19980 字节）已贴近 20000 上限且无定制余量——对这两个执行器的新定制一律上移团队启动规则，不再进官方文件。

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
- 2026-12-16 hcj.1（`v7.1.0-hcj.1`，基座升到上游 v7.1.0）：合并上游（冲突 3 处：两处清单版本号取 `7.1.0-hcj.1`，`executing-plans` 取上游一侧）；#8 规模门改写（L2 贴出改动等确认，仅 L3 进全流程）；#5 task-sizing 改为「一条消息贴得下」判级（要改的行不超过 200 行，用户在 50/100/200 三档里选定）并补数法与无人值守出口；#9 增设计划尾部「验收核对」节（接上游 v7.1.0 计划收尾节机制）；#7 开工先盘点、#11 主会话只派发因官方文件体积上限上移团队启动规则。簿记修正：ui-reconstruction-verify（批次 7）此前未计入，总数由 16 修正为 **17 点：13 落地 + 2 取消 + 2 上移 L0**。断言脚本改版（负向断言、接入上游结构测试、跨仓核对）。明示偏离：writing-skills 铁律要求的行为测试本批未做（子代理带现有全局指令，做不出干净对照），改为上线一周后抽样「L1 型任务入口加载了几个流程 skill」并记入本表
- 2026-12-16 hcj.1 次要清理（终审遗留 7 项）：计划/设计文档勘误（场景 5 标记口径实为官方 9 处、Task 1 Step 4 未提交保护实际在 finishing-a-development-branch 约 229 行、writing-plans 计划尾部两段记为约束例外）；task-sizing 数法句写明 200 的三处落点与两处同步、无人值守补「认不出按有人在场」；启动规则 L1 格加载触发改「真要写测试」（消同格自相矛盾）并同步补无人值守判据；disciplined-commit 双事实源去「ZCode 无 superpowers」旧说法；`~/.zcode`/`~/.codex` AGENTS.md 的 S1/S2 浓缩判据统一为 hcj.8 收窄版（codex 口诀同步改，CLAUDE.md 指针句改「高风险语义必测」）；同步合并流程补两执行器体积余量注记。仍挂账：上线一周后行为抽样、手写指令文件其余重复规则 9 条、dotfiles 提交待批
- 2026-12-22 批次 8（`v7.1.0-hcj.2`）：五档任务分级改造——分级表三级→五档（L1 琐碎/L2 快速/L3 常规/L4 复杂/L5 项目级），判级轴由行数改为判级三问（①碰高风险面→至少 L4 ②有设计取舍→至少 L4 ③纯新增→L2/改既有低风险→L3），行数退出判级、仅作 L2 护栏（diff 超 300 行升 L3 不回滚）；五档=同一条工作流渐进子集（L1⊂L2⊂L3⊂L4⊂L5），确认物随档渐进（L2 事后 diff、L3 意图一句话、L4 短设计文档、L5 完整设计+独立复审）；终审一律 subagent 分两档（L1/L2 轻量档、L3~L5 最强档），fork 规则文本零具体型号（环境中立，absent GLM- 断言钉死），档位→型号由成员本机选定一次持久沿用；test-scoping 对外契约判据收窄（纯新增字段/可选参数默认 S2，涉金额/权限/状态仍 S1）+任务档×测试档联动映射（L1→S0、L2→S2、L3→S2 默认+bug 失败测试先行、L4/L5→S1 判级三问同源保证）；brainstorming Step 0 五档门；spike 两处 L3→L4。**明示偏离**：brainstorming 相对 hcj.1 仅确认物形态变化（意图一句话取代 show-whole），L3 仍在门内。动机=治理中心 TeamAI 反馈「小需求流程重」（人工半小时、流程一小时）。断言 37→66 静态条（终审修复扩面后运行含循环展开 87 全绿，含跨仓 ROWS 五行双仓与环境中立守卫扩四文件）。设计文档 v1.5 与实施计划在 `docs/superpowers/`。**行为抽样义务（接 hcj.1 挂账）**：上线一周后抽样 3~5 个小需求任务，记录定级准确性与流程开销变化，结果记入本表
- 2026-12-25 hcj.3（源分支 `feature/hcj.3-bug-fastlane`，待批次发布）：小 bug 修复快速道——L2 扩口收「机械修复」（判级三问第 3 问加四判据支：根因已有定案/把实现拉回应有语义/单模块/不碰高风险面，缺一即按 L3/L4；定案须有可指认来源，本会话临时判断不算；快速道修复首轮不中即升回完整调试流程，升回后按原有三次上限）；L3 意图确认可后置（根因已有定案且改法与排查结论无分歧时先做，贴 diff+一句影响面，确认后提交，终审在确认之后；brainstorming HARD-GATE 第三例外）；systematic-debugging 新增已有定案出口（#12：引用排查定案即视为根因调查完成，失败测试可修复后补回归但须先红后绿，命中 S1 语义判据仍测试先行；同文件红旗清单/借口表/速查表三处加出口限定）；test-scoping 联动行对齐 + S2 行补「正在修复的 bug」豁免；TDD Debugging Integration 补出口指向。动机=hcj.2 行为抽样前身诊断：判级表把「bug 修复」按类型钉在 L3（判例表原文）、调试流程无既有定案出口、四段串行等待（确认/取证/失败测试/重档终审）把人工 10 分钟的活叠成 40 分钟。**终审一轮（最强档）修复并入**：测试义务三口径互斥（P0——S2 行「真实 bug 史升 S1」会每个 bug 修复都推回 S1 全量先行）统一为「默认补覆盖原症状的回归测试、可修复后写、先红后绿、命中 S1 判据仍先行、无测试基建豁免并写明」；测试先行例外清单由「资损/计费/发放」改为 S1 语义判据同口径（P1-1）；「非资损面小 bug」收窄措辞改回「不碰高风险面」（P1-3）；退回时机统一首轮（P1-4）；Final Rule「无分歧」补回定案前置（P1-3）；补回归测试补红绿证据要求（P1-6，同步 TDD skill 口径）；调试 skill 旧段落三处加限定（P1-5）。**终审二轮修复并入**：S1 行改宽回退（P1——恢复「S2 默认档 bug 修复」范围并补「命中 S1 判据仍 TDD 先行」限定）+ TDD 括注补 S1 限定；红绿流程补「断言失败而非编译失败/跑不出失败两分支去向/『不中』=红转绿未达成」定义（P2）；bootstrap 第四列拆分——纯新增样板活不加载调试 skill、机械修复另加（P2）；豁免顺序统一「S1 不受基建豁免，其余豁免」（P3）；锚点改唯一串并补 TDD 断言（P3）。**明示偏离**：判例「修非资损面 bug → L3」改写为按四判据分流 L2/L3；「单模块」成为准入判据（非判级轴，分级规则 1 有定义）；#12 形态偏离见状态列。断言新增 check 3 条（机械修复回归测试口径/跨仓护栏/TDD 出口括注）+ 锚点重指 5 处，终审三轮修复后运行 100 项全 PASS。**合并提示（终审二轮修正）**：与 `feature/hcj.3-db-ground-truth`（同批源先行）冲突四处——CUSTOMIZATIONS.md 三处（#1 状态列、两分支各自新增的 #12 行、更新记录末行，#12 合并时重编号并同步引用）+ test-scoping 的 S2 行（行尾相邻改动撞行，两段都保留即可）；断言脚本可自动合并；合并顺序=先 fork 合并、再重跑 publish 一次。hcj.2 设计文档已追加 v1.7 随动注记（被取代段落作废）
- 2026-12-31 hcj.3 走道报备（源分支 `feature/hcj.3-lane-marker`，待批次发布）：快速通道可见性——task-sizing 分级表 L2 行与护栏段、systematic-debugging 已有定案出口各加「走道必报备」：判定走快速道后、动手改码前必须先输出一行【快速通道】报备（定案来源+判据命中），commit message 以「（快速通道）」结尾；出口只免「重新取证」、不免「取证本身」。动机=用户要求试用期内走快速道全程可见。
- 2026-12-31 分支名对齐基座：定制主线更名 `feature/v7.1.0-hcj`（尖端不变 42149f3，内容零变化）；旧名分支 `feature/v7.0.2-hcj` 回卷至 tag `v7.0.2-hcj.9`（纯 v7.0.2 状态，落实 2026-12-23「上游出新版开新基座名分支」纪律的历史欠账）；origin 已同步（2026-12-31 推送：新分支上 remote 3def214 并设跟踪；旧名分支 force-with-lease 回推 cc9b64b→b4d8b67，用户指令）
