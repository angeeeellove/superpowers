#!/usr/bin/env bash
# 定制断言脚本：官方同步合并后必须全过（SOP 见 CUSTOMIZATIONS.md「同步合并流程」第 3 步）
# 用法：bash scripts/verify-customizations.sh （任意目录可执行，自动定位仓库根）
# 规则：每落地一个定制点，在此追加对应断言；断言清单与 CUSTOMIZATIONS.md 状态列同步
set -u
cd "$(dirname "$0")/.." || exit 1

fail=0
check() { # check <文件> <固定串> <说明>
  local file="$1" pattern="$2" desc="$3"
  if grep -qF -- "$pattern" "$file" 2>/dev/null; then
    echo "PASS  $desc"
  else
    echo "FAIL  $desc （缺失于 ${file}）"
    fail=1
  fi
}

# ── 版本标识 ──
check .claude-plugin/plugin.json      '-hcj.' '定制版本后缀（plugin.json）'
check .claude-plugin/marketplace.json '-hcj.' '定制版本后缀（marketplace.json）'

# ── L1：test-scoping 分级表（与 ZCode AGENTS.md 双事实源，逐字下沉）──
check skills/test-scoping/SKILL.md 'S0 禁止测试' 'test-scoping：S0 行'
check skills/test-scoping/SKILL.md 'S1 必须测试' 'test-scoping：S1 行'
check skills/test-scoping/SKILL.md 'S2 酌情'     'test-scoping：S2 行'
check skills/test-scoping/SKILL.md 'MapStruct'   'test-scoping：S0 明细（MapStruct）'
check skills/test-scoping/SKILL.md '@SpringBootTest' 'test-scoping：测试形态行'

# ── L2：TDD Step 0 闸门 ──
check skills/test-driven-development/SKILL.md 'superpowers:test-scoping' 'TDD：Step 0 指向 test-scoping'
check skills/test-driven-development/SKILL.md 'Verdict S0'               'TDD：S0 豁免声明'

# ── L2：verification diff 自查 ──
check skills/verification-before-completion/SKILL.md 'Diff Audit'       '验证：diff 自查节'
check skills/verification-before-completion/SKILL.md 'hardcoded secrets' '验证：密钥残留检查'
check skills/verification-before-completion/SKILL.md 'AI slop'           '验证：slop 审计'

# ── L1：disciplined-commit 原子提交纪律（与 ZCode AGENTS.md 双事实源）──
check skills/disciplined-commit/SKILL.md 'type:中文描述'           '提交：message 格式行'
check skills/disciplined-commit/SKILL.md '一个逻辑变更一个 commit' '提交：原子性原则'
check skills/disciplined-commit/SKILL.md '硬编码密钥'              '提交：密钥残留检查'

# ── L2：receiving-code-review 反馈甄别 ──
check skills/receiving-code-review/SKILL.md 'Feedback Triage (hcj custom' '评审：甄别节'
check skills/receiving-code-review/SKILL.md 'superpowers:disciplined-commit' '评审：有效发现转原子提交'

# ── L2：dispatching-parallel-agents 并行度约束 ──
check skills/dispatching-parallel-agents/SKILL.md 'Parallelism Cap (hcj custom' '并行：上限节'
check skills/dispatching-parallel-agents/SKILL.md 'file-disjoint'               '并行：文件互斥判据'

# ── L2：executing-plans 态势盘点 ──
check skills/executing-plans/SKILL.md 'Situate (hcj custom' '执行：态势盘点节'
check skills/executing-plans/SKILL.md 'related ticket/issue' '执行：工单关联'

# ── L1：spike 技术验证与策略比选 ──
check skills/spike/SKILL.md '不进主分支、不进提交历史' 'spike：隔离纪律'
check skills/spike/SKILL.md '收敛熔断'                'spike：收敛熔断'
check skills/spike/SKILL.md '决策记录'                'spike：决策记录'

# ── L1：task-sizing 分级表（与 ZCode AGENTS.md 双事实源）──
check skills/task-sizing/SKILL.md 'L1 琐碎'           '分级：L1 行'
check skills/task-sizing/SKILL.md 'L3 复杂'           '分级：L3 行'
check skills/task-sizing/SKILL.md '拿不准按上一级走'  '分级：升级规则'

# ── L2：brainstorming Step 0 规模门 ──
check skills/brainstorming/SKILL.md 'Task Sizing (hcj custom'  'brainstorming：Step 0 规模门'
check skills/brainstorming/SKILL.md 'superpowers:task-sizing'  'brainstorming：指向 task-sizing'

# ── hcj.7：验收场景前置 ──
check skills/writing-plans/SKILL.md 'Acceptance Scenarios'            '计划：Acceptance Scenarios 节（hcj）'
check skills/task-sizing/SKILL.md  '验收场景前置'                      '分级：验收场景前置节'
check skills/test-scoping/SKILL.md '从验收场景导出测试'                '分级：场景导出测试节'
# ── hcj.7：修复三态判据 ──
check skills/verification-before-completion/SKILL.md 'Fix Verdict (hcj custom' '验证：三态判据节'
check skills/verification-before-completion/SKILL.md '范围契约'                  '验证：场景即范围契约'
# ── hcj.7：SDD 主会话纪律 ──
check skills/subagent-driven-development/SKILL.md 'Dispatch-only (hcj custom' 'SDD：主会话只派发'
# ── hcj.8：测试纪律减量 ──
check skills/test-scoping/SKILL.md '高风险语义' '分级：S1 高风险语义收窄（hcj.8）'
check skills/test-scoping/SKILL.md '任务级红绿' '分级：任务级红绿批量（hcj.8）'

exit $fail
