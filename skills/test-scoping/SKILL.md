---
name: test-scoping
description: Use before writing any test or starting TDD, to classify the target S0/S1/S2 and decide whether tests are required at all (S0 = no test). 测试必要性分级闸门，TDD 的前置步骤。
---

# 测试必要性分级（S0/S1/S2）

## Overview

TDD 要求先写测试再写实现，**不等于**给每个类配测试；纯数据载体写测试纯属噪音——拖慢本地与 CI，一个 bug 都测不出。

本 skill 是 `superpowers:test-driven-development` 的**前置闸门**：先定级，再决定走不走 TDD。判级结论要落进当前任务说明（级别 + 一句理由），拿不准按上一级走——误判成本不对称。

## 分级表

- **🚫 S0 禁止测试**：纯 POJO（VO/DTO/Entity/Request/Response/Param，含 Lombok 生成）、MapStruct 声明式映射、常量类、纯声明枚举
- **✅ S1 必须测试**（只测高风险语义，不按分支数铺量；命中项仍要覆盖分支与边界，不写只走 happy path 的过场）：资损/安全/状态一致性语义的方法、非平凡工具算法与手写转换逻辑（Convert）、解析与对外契约（命中=修改或删除既有契约语义；纯新增字段/新增可选参数默认 S2，涉金额、权限、状态语义仍按 S1）、并发/缓存/事务边界、策略/责任链/规则引擎等模式实现、AOP 切面/自定义注解/TypeHandler 等框架扩展点
- **⚠️ S2 酌情**：普通 Service 分支（参数判空、简单委托、不含上述高风险语义的分支组合）默认不测；纯透传 Controller 不写（集成测覆盖）；一行表达式不测。正在修复的 bug 本身不走「真实 bug 史升 S1」——其测试义务由 systematic-debugging 的失败测试纪律规定（机械修复补回归可修复后写）

## 分级后走向

| 级别 | 走向 |
|---|---|
| S0 | **不写测试**。直接实现 → `superpowers:verification-before-completion` 收尾。这是范围裁剪，不是逃避 TDD |
| S1 | 走 `superpowers:test-driven-development` RED-GREEN-REFACTOR，按**任务级红绿**批量执行（见「测试形态」）；S2 默认档的 bug 修复，失败测试走 systematic-debugging（已有定案出口可修复后写，须先红后绿），非 S1 义务；命中 S1 判据的 bug 修复仍按本行走 TDD、测试先行 |
| S2 | 默认不测；仅当该逻辑出现过真实 bug、或承载资损/安全语义时，按 S1 处理（正在修复的 bug 不走本条升档，测试义务由 systematic-debugging 规定） |

## 任务档 × 测试档联动映射

| 任务档 | 测试档默认 | 覆盖规则 |
|---|---|---|
| L1 | S0 | 零行为变化，无测试可言 |
| L2 | S2 | 纯增量样板活默认不测；机械修复（hcj.3）补一条覆盖原症状的回归测试，可修复后写、须先红后绿；命中 S1 语义判据（如新增非平凡算法、涉资金/权限/状态字段）仍测试先行（不受基建豁免），其余在无测试基建的仓库豁免并写明 |
| L3 | S2 默认 | bug 修复走 systematic-debugging 的失败测试纪律（调试流程自带，非 S1 义务；已有定案出口可修复后补回归，命中 S1 语义判据仍测试先行） |
| L4/L5 | S1 必测 | 判级三问第 1 问（高风险面）与 S1 判据**同源**（资损/安全/状态一致性/对外契约语义），「L4 ⇒ S1」结构性成立，不靠两套独立判断 |

映射保证的是**下限对齐**：档位默认只是起点，S1 语义判据始终可覆盖默认值（升档不受封顶）。

## 测试形态（S1 适用）

优先纯 Mock 单测（Mockito + 反射注入依赖），避免重量级 `@SpringBootTest`。

**任务级红绿（hcj custom）**：RED→GREEN 以任务为单位批量执行，不逐用例微循环——先写完本任务全部 S1 测试，一次运行确认失败（RED 只需一次，目的是证明每条测试真的在测东西），再一次实现转绿；GREEN 后为补边界追加的测试同样先红后绿。逐用例循环不是要求；TDD 的 Iron Law（没有失败测试不写实现）不变，批量先写测试即满足。

## 从验收场景导出测试（hcj custom）

计划携带 WHEN/THEN 验收场景时，S1 测试从场景直接导出：每个场景至少一条测试（WHEN/THEN → act/assert），导出后仍按本表判级。某场景判 S0/S2 必须写明豁免理由；场景在、测试无、豁免无 = 需求缺口，回报而非跳过。

## Common Rationalizations

| 借口 | 现实 |
|---|---|
| "S0 也补个测试更保险" | 纯数据载体的 getter/setter 测不出 bug，只有维护成本。测的是行为，不是字段 |
| "分不准，先测了再说" | 拿不准按上一级走（误判成本不对称），但结论仍要落一句理由 |
| "S2 感觉挺重要的" | 重要与否的判据是「真实 bug 史 / 资损安全语义」，不是感觉；觉得重要就写出那条具体语义，按 S1 测 |

## 双事实源

本分级表全文存于两处：本仓（开发源）与 team-ai-config 分发副本（同步到 `~/.zcode/skills/`）——**改一处必过另一处**。ZCode 侧 `~/.zcode/AGENTS.md` 仅保留指针（superpowers 流程纪律红线 1），指针表述与本表变更解耦、无需随动。登记表见仓库根 `CUSTOMIZATIONS.md`。

## Final Rule

```
S0 → no test, implement + verify
S1 → full TDD, branches & boundaries covered
S2 → default skip; upgrade to S1 only with real-bug/critical-semantic justification
```
