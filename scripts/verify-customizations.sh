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

# ── hcj.2：spike 档位引用随五档重排 ──
check skills/spike/SKILL.md 'L4 设计取舍' 'spike：有取舍档=L4（hcj.2）'
absent skills/spike/SKILL.md 'L3 设计取舍' 'spike：旧 L3 引用已清除（hcj.2）'

# ── hcj.2：task-sizing 五档分级细则（规范表逐字同团队启动规则，跨仓核对见文末）──
check skills/task-sizing/SKILL.md 'L1 琐碎'            '分级：L1 行'
check skills/task-sizing/SKILL.md 'L2 快速'            '分级：L2 行（hcj.2）'
check skills/task-sizing/SKILL.md 'L3 常规'            '分级：L3 行（hcj.2）'
check skills/task-sizing/SKILL.md 'L4 复杂'            '分级：L4 行（hcj.2）'
check skills/task-sizing/SKILL.md 'L5 项目级'          '分级：L5 行（hcj.2）'
check skills/task-sizing/SKILL.md '判级三问'           '分级：判级三问（hcj.2）'
check skills/task-sizing/SKILL.md '拿不准按上一级走'   '分级：升级规则'
check skills/task-sizing/SKILL.md '超过 300 行'        '分级：L2 体积护栏（hcj.2）'
check skills/task-sizing/SKILL.md '无人值守会话'       '分级：无人值守出口'
check skills/task-sizing/SKILL.md '意图确认一句话'     '分级：L3 头脑风暴轻量档（hcj.2）'
check skills/task-sizing/SKILL.md '敏感配置的管理端 CRUD' '分级：判例·敏感配置升档（hcj.2，终审修复换节内独有锚点）'
absent  skills/task-sizing/SKILL.md '不超过 200 行'    '分级：行数判级已废除（hcj.2）'
absent  skills/task-sizing/SKILL.md '贴得下'           '分级：旧措辞已清除（hcj.2，终审修复扩为裸词）'
check skills/task-sizing/SKILL.md '按序定级，行数不参与判级' '分级：判级三问节独有句（终审修复）'
check skills/task-sizing/SKILL.md 'L1~L3 不等确认'     '分级：无人值守节正文（终审修复）'
check skills/task-sizing/SKILL.md '行数多所以走高档'   '分级：借口表新行（终审修复）'
check skills/task-sizing/SKILL.md '拿不准 → 升一级'    '分级：Final Rule 正文（终审修复）'
for f in skills/task-sizing/SKILL.md skills/brainstorming/SKILL.md skills/test-scoping/SKILL.md skills/spike/SKILL.md; do
  absent "$f" 'GLM-' "环境中立：$(basename "$(dirname "$f")") 无型号（终审修复扩面）"
done

# ── hcj.2：brainstorming Step 0 五档规模门 ──
check skills/brainstorming/SKILL.md 'Task Sizing (hcj custom' 'brainstorming：Step 0 规模门'
check skills/brainstorming/SKILL.md 'superpowers:task-sizing' 'brainstorming：指向 task-sizing'
check skills/brainstorming/SKILL.md '轻量档'                  'brainstorming：L3 轻量档进入（hcj.2）'
check skills/brainstorming/SKILL.md '常规档'                  'brainstorming：L4 常规档（hcj.2）'
check skills/brainstorming/SKILL.md '完整档'                  'brainstorming：L5 完整档（hcj.2）'
check skills/brainstorming/SKILL.md 'L3 → 轻量档'            'brainstorming：L3 配对轻量档（终审修复）'
check skills/brainstorming/SKILL.md 'L4 → 常规档'            'brainstorming：L4 配对常规档（终审修复）'
check skills/brainstorming/SKILL.md 'L5 → 完整档'            'brainstorming：L5 配对完整档（终审修复）'
check skills/brainstorming/SKILL.md 'leave this skill and build directly' 'brainstorming：L3 确认后离开本 skill（终审修复）'

# ── hcj.3：机械修复快速道 + 已有定案出口 + L3 确认后置 ──
check skills/task-sizing/SKILL.md '机械修复四判据' '分级：机械修复四判据（hcj.3）'
check skills/task-sizing/SKILL.md '机械修复快速道护栏' '分级：快速道护栏（hcj.3）'
check skills/task-sizing/SKILL.md '根因已有定案、单模块、把实现拉回应有语义、不碰高风险面的 bug 修复' '分级：判例·机械修复L2（hcj.3）'
absent  skills/task-sizing/SKILL.md '修非资损面 bug' '分级：旧判例行已清除（hcj.3）'
check skills/task-sizing/SKILL.md 'bug 修复怎么也得到 L3' '分级：借口表新行（hcj.3）'
check skills/task-sizing/SKILL.md '覆盖原症状的回归测试' '分级：机械修复回归测试口径（hcj.3终审）'
check skills/systematic-debugging/SKILL.md 'Prior-Verdict Exit 已有定案出口' '调试：已有定案出口节（hcj.3）'
check skills/task-sizing/SKILL.md '走道必报备（hcj.3）' '分级：快速道走道报备（hcj.3报备）'
check skills/systematic-debugging/SKILL.md 'Announce the exit before touching code' '调试：出口走道报备（hcj.3报备）'
check skills/systematic-debugging/SKILL.md 'If the first fix doesn' '调试：定案过期回闸（hcj.3终审收紧锚点）'
check skills/test-driven-development/SKILL.md 'Prior-Verdict Exit' 'TDD：出口指向括注（hcj.3终审）'
check skills/brainstorming/SKILL.md 'the confirmation may defer' 'brainstorming：L3 确认后置（hcj.3）'
check skills/brainstorming/SKILL.md 'Three exceptions' 'brainstorming：HARD-GATE 第三例外（hcj.3）'
check skills/test-scoping/SKILL.md '已有定案出口可修复后补回归' '测试：联动映射对齐（hcj.3终审）'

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
# ── hcj.2：S1 判据收窄 + 任务档联动映射 ──
check skills/test-scoping/SKILL.md '命中=修改或删除既有契约语义' '测试：S1 对外契约收窄（hcj.2）'
check skills/test-scoping/SKILL.md '任务档 × 测试档联动映射'     '测试：任务档联动映射节（hcj.2）'
check skills/test-scoping/SKILL.md '| L2 | S2 |'                '测试：联动映射 L2 行（终审修复）'
check skills/test-scoping/SKILL.md '| L4/L5 | S1 必测 |'        '测试：联动映射 L4/L5 行（终审修复）'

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
# 默认路径=主仓检出（hcj.3 报备试用期常落后于分支）；跑跨仓核对时用 TEAM_REPO 显式指向目标 worktree（如 ~/.teamai/team-repo-hcj3-bugfastlane）
TEAM_RULE="${TEAM_REPO:-$HOME/.teamai/team-repo}/rules/superpowers-bootstrap.md"
if [ -f "$TEAM_RULE" ]; then
  while IFS= read -r row; do
    check skills/task-sizing/SKILL.md "$row" '跨仓：分级表行（fork task-sizing）'
    check "$TEAM_RULE" "$row" '跨仓：分级表行（team 启动规则）'
  done <<'ROWS'
| L1 琐碎 | 零行为变化：typo、注释、配置值、纯只读探索 | 直接做，做完说一声做了什么。流程只留：验证收尾 + 轻量档终审 |
| L2 快速 | 无设计取舍、不碰高风险面的机械改动：纯新增样板活（新表增删改查与管理页、新增字段展示、新增独立接口），或机械修复（根因已有定案、单模块、把实现拉回应有语义）；被管对象为敏感配置的除外 | 先做后审：直接做，做完贴完整 diff 供核查，随时可要求回滚；终审走轻量档 subagent；新表 DDL 的部署文档/发布单义务照部署纪律独立生效；机械修复走道动手前先输出一行【快速通道】报备（细则见「机械修复快速道护栏」） |
| L3 常规 | 改既有行为但低风险、无取舍：根因未明或跨模块的 bug 修复、文案/交互调整、参数校验增强 | **头脑风暴轻量档**：澄清问题 → 意图确认一句话（改什么/影响面/怎么验证）；根因已有定案且改法与排查结论无分歧时确认后置——先做，贴 diff + 一句影响面，确认后提交；终审派 subagent；不写设计文档、不写计划文件 |
| L4 复杂 | 有设计取舍，或碰高风险面（资损/安全/权限/核心状态流转，或删除、修改既有契约语义），或跨模块行为耦合 | **头脑风暴常规档**：澄清 → 短设计文档 → 计划文件 → 先写测试再实现 → 验证；开发流程件在此全量（仅此级及以上产出计划文件） |
| L5 项目级 | 跨仓长期需求、架构整改、涉及灰度/发布单/多环境协调、外部协调 | 同 L4，设计文档升完整版 + 独立复审，另加治理件前置：验收场景、灰度三问、发布单（`qg-release-doc` skill）、文档归口（治理中心/项目仓 docs）、跨仓同名分支对齐 |
ROWS
  for p in '主会话只派发' '开工先盘点' '主干保护' '无人值守会话' 'L1~L3 不等确认'; do
    check "$TEAM_RULE" "$p" "跨仓：启动规则「$p」"
  done
  check "$TEAM_RULE" '超过 300 行' '跨仓：护栏数字（终审修复）'
  check "$TEAM_RULE" '机械修复快速道护栏' '跨仓：启动规则机械修复护栏（hcj.3终审）'
  absent "$TEAM_RULE" 'GLM-' '环境中立：启动规则无型号（hcj.2）'
else
  echo "SKIP  跨仓核对（未找到 $TEAM_RULE；设 TEAM_REPO 指向 team 仓可启用）"
fi

exit $fail
