# hcj.7 批次设计：验收场景前置 / 修复三态判据 / 主会话纪律

日期：2026-12-06 ｜ 状态：已批准（会话内评审）｜ 基线 tag：`v7.0.2-hcj.7-baseline`（b0b6246）

## 意图与背景

2026-12 技术雷达（Spec Kit 1.0 / OpenSpec 2.0 / GSD 归档转 open-gsd 社区 / gstack）显示 SDD 工具阵营在「工件契约」与「收敛判据」两个维度领先 superpowers：验收场景落盘（WHEN/THEN）、机器可判的收敛三态（verified/partial/failed）、以及 GSD 的上下文隔离纪律。拍板：**借思想不借框架**——以薄改/增节吸收进定制线，不引入外部工具链。

## 目标 / 非目标 / 反目标

**目标：**
1. L3 工作流强制携带 WHEN/THEN 验收场景；S1 测试从场景导出
2. 修复类完成声明强制三态（verified/partial/failed）；场景清单即范围契约（消灭「悄悄砍范围」）
3. SDD controller 只派发不实现（主会话 context 保护）

**非目标：** 不引入 SDD 工具链/模板系统；不改 S0/S1/S2 与 L1/L2/L3 分级表既有文本（无双事实源镜像义务）；不动官方正文既有语义（只增挂点）。

**反目标：** 为覆盖而覆盖——官方 verification 已有 line-by-line checklist（Common Failures 表），「scope 自查」不独立立门，并入场景契约行；不重立批次 3 已取消的 #5（model 档位/熔断，官方已覆盖）。

## 备选方案（已拍板）

| 方案 | 结论 |
|---|---|
| A. 薄改/增节进现有 skill | ✅ 采用：冲突面最小，断言可 grep，登记表纪律延续 |
| B. 引入 OpenSpec/Spec Kit 本体 | ❌ 双流程入口打架；官方模板体系与 task-sizing 门冲突 |
| C. 新建独立 acceptance-verification skill | ❌ verification 已有 Requirements checklist，独立 skill 无价值（同批次 2 形态偏差结论） |

## 定制点（3 个，收口统计 13 → 16）

### #9 验收场景前置（L2 薄改 writing-plans + L1 增节 task-sizing/test-scoping）

- `writing-plans`：计划头模板 `**Spec:**` 条目后插 1 行 `**Acceptance Scenarios:**`（hcj custom，L3 必填，WHEN/THEN 每场景一行，S1 任务映射场景，verification 以场景清单为范围契约）
- `task-sizing`：新增「验收场景前置（hcj custom）」节——L3 需求必须固化为场景，计划必须携带；拿不出场景 = 需求没想清，回 brainstorming 不开工
- `test-scoping`：新增「从验收场景导出测试（hcj custom）」节——每场景至少一条 S1 测试；判 S0/S2 须写豁免理由；场景在/测试无/豁免无 = 需求缺口，回报而非跳过

### #10 修复三态判据 + 场景即范围契约（L2 薄改 verification）

- Diff Audit 节后新增「Fix Verdict (hcj custom — 修复三态判据)」：verified（原症状复现测试通过）/ partial（列残留）/ failed；只有 verified 允许声称修好
- 附范围契约行：完成声明前对照场景逐条对账，未验证场景 = 范围缺口，显式披露

### #11 subagent 主会话纪律（L2 薄改 subagent-driven-development）

- Core principle 后加「Dispatch-only (hcj custom)」：controller 只派发/评审/裁决，从不在主会话实现子任务内容；主会话写实现代码 = 停下改派信号。与批次 3 取消的 #5 不重叠（那次是 model 档位/熔断；本条是官方只说了半句的 context 保护）

## 配套

- 断言：`verify-customizations.sh` 29 → 35 条（grep 固定串见计划）
- 登记：L2 表 +3 行（#9/#10/#11），收口统计 16 点 = 14 落地 + 2 取消，更新记录补 hcj.7 行
- 版本：全部 plugin json 的 `-hcj.6` → `-hcj.7`（快照刷新纪律）
- 双事实源：不涉及分级表文本，无 AGENTS.md 镜像义务（判定记录于此）

## 发布链

fork 每定制点一 commit + 断言/登记/版本 commit → tag `v7.0.2-hcj.7` → push → `publish-superpowers.sh` → team-ai-config 分支 + MR（含团队文档更新）→ 合并。回退：`git reset --hard v7.0.2-hcj.7-baseline` + 重放 publish。
