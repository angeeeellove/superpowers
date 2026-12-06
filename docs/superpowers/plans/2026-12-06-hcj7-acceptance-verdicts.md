# hcj.7 批次（验收场景/三态判据/主会话纪律）实施计划

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers-subagent-driven-development (recommended) or superpowers-executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 吸收 SDD/GSD 思想三定制点：L3 验收场景前置、修复三态判据（场景即范围契约）、SDD 主会话只派发。

**Architecture:** TDD 式落地——先在断言脚本写入 6 条 FAIL 断言，再逐定制点落 hook 转绿；每定制点一个 commit；登记表与版本号随后统一收口。

**Tech Stack:** 纯 Markdown 编辑 + bash grep 断言。

**Spec:** docs/superpowers/specs/2026-12-06-hcj7-acceptance-verdicts-design.md

## Global Constraints

- 官方文件只增不改：不修改/删除任何既有行，仅插入新行；每处 hook ≤4 行
- hook 小节名必须含 `(hcj custom` 标记（断言 grep 依赖）
- 不动 YAML frontmatter；不动 S0/S1/S2、L1/L2/L3 分级表既有文本
- commit 规范：`type:中文描述`，一个定制点一个 commit；提交前设 repo-local 身份 吴保江 <470560351@qq.com>（本仓已设）
- 断言固定串逐字使用本计划 Task 1 所列（grep -F 全串匹配）
- 所有路径相对 fork 仓库根 `~/git/superpowers`

## Review Focus

- 断言固定串与 hook 文案逐字一致（grep -F 匹配失败 = 断言空转）→ Task 2-4 各步「跑断言」即测试
- 官方文件被误改既有行（diff 出现删除行）→ Task 2-4 的 commit 前 `git diff` 审查，出现 `-` 行即违规
- hook 插入位置错节（如 Fix Verdict 插进 Common Failures 表）→ Task 2-4 完成后 Read 目标文件核对节位
- 版本 bump 漏文件（plugin json 有多份副本：.agents/.antigravity/.claude/.codex/.cursor）→ Task 6 用 grep -rl 全量定位
- 断言全过但 tag 打错基线 → Task 7 先 `git log --oneline -1` 核对 HEAD 再打 tag

---

### Task 1: 断言先行（写 6 条 FAIL 断言）

**Files:**
- Modify: `scripts/verify-customizations.sh`（在 `exit $fail` 行之前插入）

- [ ] **Step 1: 插入断言块**

```bash
# ── hcj.7：验收场景前置 ──
check skills/writing-plans/SKILL.md 'Acceptance Scenarios'            '计划：Acceptance Scenarios 节（hcj）'
check skills/task-sizing/SKILL.md  '验收场景前置'                      '分级：验收场景前置节'
check skills/test-scoping/SKILL.md '从验收场景导出测试'                '分级：场景导出测试节'
# ── hcj.7：修复三态判据 ──
check skills/verification-before-completion/SKILL.md 'Fix Verdict (hcj custom' '验证：三态判据节'
check skills/verification-before-completion/SKILL.md '范围契约'                  '验证：场景即范围契约'
# ── hcj.7：SDD 主会话纪律 ──
check skills/subagent-driven-development/SKILL.md 'Dispatch-only (hcj custom' 'SDD：主会话只派发'
```

- [ ] **Step 2: 跑断言验证 6 条 FAIL**

Run: `bash scripts/verify-customizations.sh`
Expected: 原有 29 条 PASS，新增 6 条 FAIL（总 exit 非 0）。若新断言意外 PASS，说明固定串与既有内容撞车，改串后重跑。

### Task 2: 定制点 #9 验收场景前置（3 文件）

**Files:**
- Modify: `skills/writing-plans/SKILL.md`（Plan Document Header 节的模板代码块内）
- Modify: `skills/task-sizing/SKILL.md`（「分级后走向」表之后、「Common Rationalizations」之前）
- Modify: `skills/test-scoping/SKILL.md`（「测试形态（S1 适用）」节之后、「Common Rationalizations」之前）

- [ ] **Step 1: writing-plans 模板插行**——在模板代码块内 `**Spec:**` 两行条目（`executors read both]` 结尾）之后插入：

```markdown
**Acceptance Scenarios:** [hcj custom — WHEN/THEN 验收场景清单，从 spec 逐条提取，每场景一行；每个 S1 任务至少映射一个场景，verification 以场景清单为范围契约]
```

- [ ] **Step 2: task-sizing 插节**——整节插入：

```markdown
## 验收场景前置（hcj custom）

L3 进入完整流程时，需求必须在设计阶段固化为验收场景（WHEN/THEN，每场景一行），计划文件必须携带（见 `superpowers:writing-plans` 的 Acceptance Scenarios）。拿不出场景清单说明需求还没想清——先回 brainstorming，不要开工。
```

- [ ] **Step 3: test-scoping 插节**——整节插入：

```markdown
## 从验收场景导出测试（hcj custom）

计划携带 WHEN/THEN 验收场景时，S1 测试从场景直接导出：每个场景至少一条测试（WHEN/THEN → act/assert），导出后仍按本表判级。某场景判 S0/S2 必须写明豁免理由；场景在、测试无、豁免无 = 需求缺口，回报而非跳过。
```

- [ ] **Step 4: 跑断言验证 3 条转 PASS**

Run: `bash scripts/verify-customizations.sh`
Expected: 「计划：Acceptance Scenarios 节（hcj）」「分级：验收场景前置节」「分级：场景导出测试节」三条由 FAIL 转 PASS，其余 3 条新断言仍 FAIL，总 exit 仍非 0。

- [ ] **Step 5: diff 自查后提交**

Run: `git diff` 确认只有插入行（无删除行、无既有行改动），然后：

```bash
git add skills/writing-plans/SKILL.md skills/task-sizing/SKILL.md skills/test-scoping/SKILL.md
git commit -m "feat:L3 工作流强制验收场景前置（writing-plans 挂点 + task-sizing/test-scoping 增节）"
```

### Task 3: 定制点 #10 修复三态判据（verification）

**Files:**
- Modify: `skills/verification-before-completion/SKILL.md`（「Diff Audit (hcj custom …)」节之后、「Common Failures」之前）

- [ ] **Step 1: 插入整节**

```markdown
## Fix Verdict (hcj custom — 修复三态判据)

修复类工作的完成声明必须带三态结论：**verified**（原症状复现测试通过）/ **partial**（部分修复，逐条列出残留）/ **failed**（未修复）。只有 verified 允许声称「修好」；partial/failed 必须携带残留清单，不得升格为完成。

验收场景清单是范围契约（hcj custom）：完成声明前对照场景逐条对账，未验证场景 = 范围缺口，必须显式披露——悄悄砍范围与没做完同罪。
```

- [ ] **Step 2: 跑断言验证 2 条转 PASS**

Run: `bash scripts/verify-customizations.sh`
Expected: 「验证：三态判据节」「验证：场景即范围契约」转 PASS；仅剩「SDD：主会话只派发」1 条 FAIL。

- [ ] **Step 3: diff 自查后提交**

```bash
git add skills/verification-before-completion/SKILL.md
git commit -m "feat:修复完成声明强制三态判据并以验收场景为范围契约"
```

### Task 4: 定制点 #11 SDD 主会话纪律

**Files:**
- Modify: `skills/subagent-driven-development/SKILL.md`（`**Core principle:**` 行之后）

- [ ] **Step 1: 插入 hook 行**——紧跟 `**Core principle:**` 行之后：

```markdown
**Dispatch-only (hcj custom):** the controller only dispatches, reviews, and rules — it never implements subtask content in the main session. Catching yourself writing implementation code outside a subagent is a stop-and-dispatch signal: main-session implementation is the context-rot entry this skill exists to prevent.
```

- [ ] **Step 2: 跑断言验证全绿**

Run: `bash scripts/verify-customizations.sh`
Expected: 35 条全 PASS，exit 0。

- [ ] **Step 3: diff 自查后提交**

```bash
git add skills/subagent-driven-development/SKILL.md
git commit -m "feat:SDD controller 只派发不实现（主会话 context 纪律）"
```

### Task 5: 登记表收口（CUSTOMIZATIONS.md）

**Files:**
- Modify: `CUSTOMIZATIONS.md`（L2 表、更新记录、收口统计）

- [ ] **Step 1: L2 表追加 3 行**（#8 行之后）：

```markdown
| 9 | `skills/writing-plans/SKILL.md` + `task-sizing` + `test-scoping` | L3 验收场景前置：计划头强制 Acceptance Scenarios（WHEN/THEN），S1 测试从场景导出 | Spec Kit/OpenSpec 思想（2026-12 技术雷达） | ✅（v7.0.2-hcj.7） |
| 10 | `skills/verification-before-completion/SKILL.md` | Fix Verdict 三态判据（verified/partial/failed）+ 场景清单即范围契约（未验证场景显式披露） | Spec Kit converge/bug 三态（同上） | ✅（v7.0.2-hcj.7） |
| 11 | `skills/subagent-driven-development/SKILL.md` | Dispatch-only：controller 只派发/评审/裁决，主会话不写实现代码 | GSD 上下文隔离思想（同上） | ✅（v7.0.2-hcj.7） |
```

- [ ] **Step 2: 更新记录追加批次行**（文件末尾）：

```markdown
- 2026-12-12 批次 5（`v7.0.2-hcj.7`）：验收场景前置（#9，跨 writing-plans/task-sizing/test-scoping）、修复三态判据与场景范围契约（#10）、SDD 主会话纪律（#11）落地；断言扩至 35 项。来源：2026-12-06 技术雷达（Spec Kit/OpenSpec/GSD），借思想不借框架。**16 个定制点：14 落地 + 2 取消**
```

（日期以实际执行日为准，非 12-12 则照实改）

- [ ] **Step 3: 提交**

```bash
git add CUSTOMIZATIONS.md
git commit -m "docs:登记表收口 hcj.7 三定制点（16 点=14 落地+2 取消）"
```

### Task 6: 版本标识 bump

**Files:**
- Modify: 所有含 `-hcj.6` 版本串的 plugin json（`.claude-plugin/plugin.json`、`.claude-plugin/marketplace.json` 及 `.agents/` `.antigravity-plugin/` `.codex-plugin/` `.cursor-plugin/` 下的副本）

- [ ] **Step 1: 全量定位**

Run: `grep -rln 'hcj\.6' --include='*.json' .`
Expected: 列出全部版本文件（此前批次动过 6 份）。

- [ ] **Step 2: 逐文件替换** `-hcj.6` → `-hcj.7`

- [ ] **Step 3: 跑断言（含版本两条）确认全绿**

Run: `bash scripts/verify-customizations.sh`
Expected: 35 条全 PASS。

- [ ] **Step 4: 提交**

```bash
git add -A '*.json'
git commit -m "chore:定制版本标识 7.0.2-hcj.7（快照刷新纪律）"
```

### Task 7: 收口发布链（tag → push → publish → team 仓）

- [ ] **Step 1: 核对 HEAD 后打 tag**

Run: `git log --oneline -3`（核对 6 个新 commit 齐且干净）→
`git tag -a v7.0.2-hcj.7 -m "hcj.7：验收场景前置/修复三态判据/SDD 主会话纪律；断言 35 项"` → `timeout 240 git push origin feature/v7.0.2-hcj v7.0.2-hcj.7`

- [ ] **Step 2: 发布变换**

Run: `TEAM_DST=/Users/frank/Project/qianguo/team-ai-config/skills bash tools/publish-superpowers.sh`
Expected: published 19/自检两连 PASS（无冒号残留、frontmatter 前缀齐全）。

- [ ] **Step 3: team 仓分支 + 提交 + push**

```bash
cd /Users/frank/Project/qianguo/team-ai-config
git checkout -b feat/hcj7-acceptance-verdicts
git config user.name "吴保江" && git config user.email "470560351@qq.com"
git add skills/ docs/superpowers定制版优化说明.md
git commit -m "feat:hcj.7 定制批次（验收场景/三态判据/主会话纪律）及团队文档更新"
git push -u origin feat/hcj7-acceptance-verdicts
```

- [ ] **Step 4: 更新团队文档**——`docs/superpowers定制版优化说明.md` 增补三定制点行（一节「五、hcj.7 批次」或并入既有节），随 Step 3 同 commit；文档版本行改 2026-12（执行日）。

- [ ] **Step 5: MR 创建与合并**（yunxiao MCP，repo 7734929，ff-only，含删除源分支）

- [ ] **Step 6: 本机收尾**——team 仓切回 master + pull + 删本地分支；fork 无需额外动作（docs/ 设计与计划文件随本批已在库）。
