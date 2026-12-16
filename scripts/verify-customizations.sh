#!/usr/bin/env bash
# 定制断言脚本：官方同步合并后必须全过（SOP 见 CUSTOMIZATIONS.md「同步合并流程」第 3 步）
# 用法：bash scripts/verify-customizations.sh （任意目录可执行，自动定位仓库根）
# 规则：每落地一个定制点，在此追加对应断言；断言清单与 CUSTOMIZATIONS.md 状态列同步
# 组成：① 定制点断言（check 必须存在 / absent 必须不存在）
#       ② 上游结构测试（SKILL.md 体积上限、skill 目录不得混入开发文件）
#       ③ 跨仓核对（可选：team 仓启动规则存在时，核对分级表逐字一致与上移规则在位）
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
absent() { # absent <文件> <固定串> <说明>
  local file="$1" pattern="$2" desc="$3"
  if grep -qF -- "$pattern" "$file" 2>/dev/null; then
    echo "FAIL  $desc （仍存在于 ${file}）"
    fail=1
  else
    echo "PASS  $desc"
  fi
}

# ── 版本标识 ──
check .claude-plugin/plugin.json      '-hcj.' '定制版本后缀（plugin.json）'
check .claude-plugin/marketplace.json '-hcj.' '定制版本后缀（marketplace.json）'

# ── L1：test-scoping 分级表 ──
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

# ── L1：disciplined-commit 原子提交纪律 ──
check skills/disciplined-commit/SKILL.md 'type:中文描述'           '提交：message 格式行'
check skills/disciplined-commit/SKILL.md '一个逻辑变更一个 commit' '提交：原子性原则'
check skills/disciplined-commit/SKILL.md '硬编码密钥'              '提交：密钥残留检查'

# ── L2：receiving-code-review 反馈甄别 ──
check skills/receiving-code-review/SKILL.md 'Feedback Triage (hcj custom' '评审：甄别节'
check skills/receiving-code-review/SKILL.md 'superpowers:disciplined-commit' '评审：有效发现转原子提交'

# ── L2：dispatching-parallel-agents 并行度约束 ──
check skills/dispatching-parallel-agents/SKILL.md 'Parallelism Cap (hcj custom' '并行：上限节'
check skills/dispatching-parallel-agents/SKILL.md 'file-disjoint'               '并行：文件互斥判据'

# ── hcj.1：executing-plans 与 SDD 恢复上游原文（两条规则上移团队启动规则）──
absent skills/executing-plans/SKILL.md 'hcj custom' '执行：官方文件无定制段（开工先盘点已上移）'
absent skills/subagent-driven-development/SKILL.md 'hcj custom' 'SDD：官方文件无定制段（主会话只派发已上移）'

# ── L1：spike 技术验证与策略比选 ──
check skills/spike/SKILL.md '不进主分支、不进提交历史' 'spike：隔离纪律'
check skills/spike/SKILL.md '收敛熔断'                'spike：收敛熔断'
check skills/spike/SKILL.md '决策记录'                'spike：决策记录'

# ── L1：task-sizing 分级细则（规范表逐字同团队启动规则，跨仓核对见文末）──
check skills/task-sizing/SKILL.md 'L1 琐碎'             '分级：L1 行'
check skills/task-sizing/SKILL.md 'L3 复杂'             '分级：L3 行'
check skills/task-sizing/SKILL.md '拿不准按上一级走'    '分级：升级规则'
check skills/task-sizing/SKILL.md '不超过 200 行'       '分级：L2 上限（hcj.1）'
check skills/task-sizing/SKILL.md '「贴得下」的数法'    '分级：数法节（hcj.1）'
check skills/task-sizing/SKILL.md '无人值守会话'        '分级：无人值守出口（hcj.1）'
absent  skills/task-sizing/SKILL.md '一句话'            '分级：旧 L2 措辞已清除'

# ── L2：brainstorming Step 0 规模门 ──
check skills/brainstorming/SKILL.md 'Task Sizing (hcj custom'  'brainstorming：Step 0 规模门'
check skills/brainstorming/SKILL.md 'superpowers:task-sizing'  'brainstorming：指向 task-sizing'
check skills/brainstorming/SKILL.md 'show whole'               'brainstorming：L2 贴出改动等确认（hcj.1）'
absent  skills/brainstorming/SKILL.md 'one-line plan'         'brainstorming：旧 L2 措辞已清除'

# ── hcj.7：验收场景前置 ──
check skills/writing-plans/SKILL.md 'Acceptance Scenarios'            '计划：Acceptance Scenarios 节（hcj）'
check skills/writing-plans/SKILL.md '验收核对'                        '计划：尾部验收核对节（hcj.1）'
check skills/task-sizing/SKILL.md  '验收场景前置'                      '分级：验收场景前置节'
check skills/test-scoping/SKILL.md '从验收场景导出测试'                '分级：场景导出测试节'
# ── hcj.7：修复三态判据 ──
check skills/verification-before-completion/SKILL.md 'Fix Verdict (hcj custom' '验证：三态判据节'
check skills/verification-before-completion/SKILL.md '范围契约'                  '验证：场景即范围契约'
# ── hcj.8：测试纪律减量 ──
check skills/test-scoping/SKILL.md '高风险语义' '分级：S1 高风险语义收窄（hcj.8）'
check skills/test-scoping/SKILL.md '任务级红绿' '分级：任务级红绿批量（hcj.8）'

# ── 上游结构测试（v7.1.0 基座起随本脚本执行）──
for t in tests/skill-size/test-skill-size.sh tests/skill-layout/test-no-dev-files-in-skills.sh; do
  if [ -f "$t" ]; then
    if out=$(bash "$t" 2>&1); then
      echo "PASS  上游测试 $(basename "$t")"
    else
      echo "FAIL  上游测试 $(basename "$t")"
      echo "$out" | sed 's/^/      /'
      fail=1
    fi
  else
    echo "SKIP  上游测试 $(basename "$t")（文件不存在）"
  fi
done

# ── 跨仓核对（可选）：team 仓启动规则与本仓 task-sizing 的分级表逐字一致 ──
TEAM_RULE="${TEAM_REPO:-$HOME/.teamai/team-repo}/rules/superpowers-bootstrap.md"
if [ -f "$TEAM_RULE" ]; then
  while IFS= read -r row; do
    check skills/task-sizing/SKILL.md "$row" '跨仓：分级表行（fork task-sizing）'
    check "$TEAM_RULE" "$row" '跨仓：分级表行（team 启动规则）'
  done <<'ROWS'
| L1 琐碎 | 单点改动（typo、配置值、单行修复）、纯只读探索 | 直接做，做完说一声做了什么 |
| L2 常规 | 一条消息贴得下的改动：要改的行合计不超过 200 行（单文件多处，或少量跨文件的小改） | 贴出要改的行和一句理由，等用户说行再做；有行为先写测试；不写设计文档、不写计划文件 |
| L3 复杂 | 要改的行超过 200 行、新功能、改架构、有设计取舍、外部协调 | 完整流程（定方案 → 设计文档 → 计划文件 → 先写测试再实现 → 验证），仅此级产出计划文件 |
ROWS
  for p in '主会话只派发' '开工先盘点' '主干保护' '无人值守会话'; do
    check "$TEAM_RULE" "$p" "跨仓：启动规则「$p」"
  done
else
  echo "SKIP  跨仓核对（未找到 $TEAM_RULE；设 TEAM_REPO 指向 team 仓可启用）"
fi

exit $fail
