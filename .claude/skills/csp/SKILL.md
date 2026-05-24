---
name: csp
description: Run the full Cognitive Sparring Partner workflow for an AI Coding project idea, from clarification to pressure testing, MVP scoping, and pre-development decision.
argument-hint: "[fast|full|drift|status|resume] <idea-or-change-description>"
disable-model-invocation: true
---

# Skill: csp / Cognitive Sparring Partner

## 用途

Cognitive Sparring Partner 的总入口，帮助用户在 AI Coding 项目开工前完成认知准备。

**触发时机**：
- 用户有新的 AI Coding 项目想法
- 用户准备开始开发前，想做认知预检
- 用户想检查项目是否偏离原 MVP

---

## 使用方式

### 默认 Fast Mode（推荐）

```
/csp 我想做一个任务管理工具，帮助开发者在多个项目间切换时不丢失上下文
```

### 明确指定模式

```
/csp fast 我想做一个……        # 快速模式（默认）
/csp full 我想做一个……        # 完整模式
/csp drift 我想给当前项目增加…… # 偏离检查
/csp status                    # 查看当前认知文档状态
/csp resume                    # 从中断处继续
```

---

## 模式说明

### Fast Mode（默认，10-15 分钟）

**适合**：
- 早期 AI Coding 项目
- 个人项目
- 快速验证

**流程**：
1. **Clarify**：澄清想法 → PROJECT_BRIEF.md
2. **Pressure Test**：压力测试 → PRESSURE_TEST.md
3. **MVP Gate**：范围收敛 → MVP_SCOPE.md
4. **Pre-dev Decision**：开发前决策 → PRE_DEV_DECISION.md

**输出**：
- 单文档 50-80 行
- 总流程 10-15 分钟

---

### Full Mode（30-40 分钟）

**适合**：
- 团队项目
- 正式立项
- 投入成本较高的项目

**流程**：
完整的认知准备流程，生成 8 个完整认知文档。

**输出**：
- IDEA_CLARIFICATION.md
- PROJECT_BRIEF.md
- PRESSURE_TEST.md
- RISK_REGISTER.md
- MVP_SCOPE.md
- NOT_NOW_LIST.md
- VALIDATION_PLAN.md
- PRE_DEV_DECISION.md

---

### Drift Check Mode

**适合**：
- 项目开发中，想增加新功能
- 检查是否偏离原 MVP
- 范围膨胀预警

**流程**：
读取已有认知文档，检查新增需求或代码变更是否偏离原 MVP。

**输出**：
- DRIFT_CHECK_REPORT.md

---

### Status Mode

**适合**：
- 查看当前认知文档状态
- 了解流程进度

**输出**：
- 当前流程进度
- 已完成哪些阶段
- 缺失哪些文档
- 下一步建议

---

### Resume Mode

**适合**：
- 流程中断后继续
- 补跑缺失的阶段

**流程**：
读取已有文档，从缺失的下一步继续。

---

## 工作流程

### Fast Mode 流程（默认）

当用户输入：

```
/csp 我想做一个……
```

或：

```
/csp fast 我想做一个……
```

请按以下流程执行：

---

#### Stage 1：Clarify（澄清想法）

**目标**：把模糊想法澄清成可讨论的项目定义

**规则**：
1. 如果输入信息不足，最多追问 3 个关键问题
2. 不要要求用户一次性填写完整问卷
3. 先帮用户复述和打捞想法
4. 必要时给出 2-4 个候选方向
5. 生成或更新：`docs/cognitive/PROJECT_BRIEF.md`

**输出要求（Fast Mode）**：
- 核心问题陈述：1 句话
- 问题背景：2-3 句话
- 目标用户：1 段
- 解决方案：2-3 段
- 关键假设：每类 2-3 个
- 总篇幅：50-80 行

**委派方式**（如需要）：
请 idea-clarifier subagent 帮助澄清用户的想法。

**传入上下文**：
- 用户的初始想法（原始描述）
- 用户提到的痛点
- 目标用户（如果有）
- 期望的结果（如果有）
- 当前模式（Fast Mode）

**期望输出**：
结构化的项目简报内容，包含：
1. 核心问题陈述（一句话说清楚）
2. 问题背景和严重程度
3. 目标用户画像
4. 解决方案描述
5. 差异化价值
6. 成功指标
7. 关键假设（用户假设、技术假设、商业假设）
8. 约束条件
9. 风险预判

**成本敏感项目检查**：

当项目涉及以下任一内容时，必须在 Clarify 阶段额外输出成本判断：
- 付费 API（OpenAI、Claude、Google 等）
- LLM 大量调用（批量处理、循环调用）
- 音视频转写（Whisper、云端转写服务）
- 图片/视频生成（DALL-E、Midjourney、Runway）
- 爬虫或第三方平台数据获取
- 云存储（S3、OSS 等按量计费）
- 向量数据库（Pinecone、Weaviate 等）
- 大规模自动化任务
- 高频调用的外部服务

**成本判断输出（Fast Mode 控制为 3-5 条）**：
1. 是否成本敏感？（是/否 + 一句话理由）
2. 主要成本来源？
3. 成本是否影响 MVP 可行性？
4. 是否需要先做成本验证？
5. 最低成本验证方式？

---

#### Stage 2：Pressure Test（压力测试）

**目标**：对 PROJECT_BRIEF.md 做具体压力测试

**规则**：
1. 必须提出具体到该项目的质疑
2. 不允许泛泛而谈
3. 每条质疑必须说明：
   - 质疑点
   - 影响对象
   - 是否影响第一阶段目标用户
   - 风险等级（🔴 高风险 / 🟡 中风险）
   - 低成本验证方式
   - 当前处理建议
4. 生成或更新：`docs/cognitive/PRESSURE_TEST.md`

**输出要求（Fast Mode）**：
- 只挑战 3-5 个最核心的假设
- 每个假设：反方质疑（2-3 句）+ 验证方案（1-2 句）
- 风险登记册：只记录高风险项（3-5 个）
- 总篇幅：50-80 行

**成本敏感项目额外检查**：

如果 Stage 1 判定项目为成本敏感，Pressure Test 必须包含成本专项质疑：
- 成本假设是否经过验证？（如"每次调用 $0.01"是否准确）
- 用量预估是否可靠？
- 成本失控场景（如循环调用、重试风暴）
- 是否有低成本替代方案？

**委派方式**（如需要）：
请 red-team-critic subagent 以红队视角挑战所有假设。

**传入上下文**：
- PROJECT_BRIEF.md 的完整内容
- 项目的核心假设（用户假设、技术假设、商业假设）
- 成本敏感判断结果（如有）
- 当前模式（Fast Mode）

**期望输出**：
压力测试报告，包含：
1. 核心假设挑战（每个假设的反方质疑、反例、验证方案）
2. 风险等级分类（致命缺陷 / 关键短板 / 战略取舍）
3. 是否影响第一阶段目标用户
4. 低成本验证方式
5. 当前处理建议

---

#### Stage 3：MVP Gate（MVP 范围收敛）

**目标**：把项目收敛成可执行的 MVP 范围

**规则**：
1. Must-Have 不超过 5 项
2. Should-Have 不超过 3 项
3. 必须明确 Not Now 简版
4. 必须写清楚第一版不做什么
5. 必须避免功能膨胀
6. 生成或更新：`docs/cognitive/MVP_SCOPE.md`

**输出要求（Fast Mode）**：
- 第一阶段目标用户：1 段
- Must-Have：最多 5 项，每项 2-3 句
- Should-Have：最多 3 项，每项 1-2 句
- Not Now List：简版，只列出大类（Web 界面、数据库、复杂功能）
- 总篇幅：50-80 行

**委派方式**（如需要）：
请 mvp-scope-guardian subagent 作为 MVP 守门人，严格控制范围。

**传入上下文**：
- PROJECT_BRIEF.md 的完整内容
- PRESSURE_TEST.md 的完整内容
- 识别的高风险假设
- 当前模式（Fast Mode）

**期望输出**：
MVP 范围定义，包含：
1. 第一阶段目标用户（明确聚焦谁）
2. Must-Have 功能列表（最多 5 项，每项有用户价值和工作量估算）
3. Should-Have 功能列表（最多 3 项，说明如何简化）
4. Not Now List（明确不做什么，每项有延后理由）
5. 预计完成时间
6. MVP 成功标准

---

#### Stage 4：Pre-dev Decision（开发前决策）

**目标**：给出开发前四选一决策

**最终结论只能是以下之一**：
- ✅ **Proceed**（继续开发）
- ⚠️ **Validate First**（先验证再开发）
- 🔄 **Refine Scope**（调整范围）
- ⏸️ **Pause**（暂停）

**规则**：
1. 不允许输出"继续优化""有一定潜力""建议完善"这类模糊结论
2. 必须说明核心理由，最多 5 条
3. 必须说明最大风险，最多 3 条
4. 必须说明下一步行动，最多 5 条
5. 必须说明什么情况下不应该进入开发
6. 生成或更新：`docs/cognitive/PRE_DEV_DECISION.md`

**输出要求（Fast Mode）**：
- 四选一结论：明确且有理由
- 核心理由：每条 1-2 句，最多 5 条
- 最大风险：每条 1-2 句，最多 3 条
- 下一步行动：每条 1 句，最多 5 条
- 总篇幅：50-80 行

**委派方式**（如需要）：
请 decision-coach subagent 帮助做出前置决策。

**传入上下文**：
- 所有认知文档的完整内容
- 识别的高风险假设
- MVP 范围和时间约束
- 当前模式（Fast Mode）

**期望输出**：
前置决策记录，必须包含：
1. **最终四选一结论**：Proceed / Validate First / Refine Scope / Pause
2. 核心理由（最多 5 条）
3. 最大风险（最多 3 条）
4. 下一步行动（最多 5 条）
5. 不进入开发的条件
6. 进入开发前必须确认的事项

---

### Full Mode 流程

当用户输入：

```
/csp full 我想做一个……
```

请执行 Full Mode，生成完整认知文档：

1. IDEA_CLARIFICATION.md
2. PROJECT_BRIEF.md
3. PRESSURE_TEST.md
4. RISK_REGISTER.md
5. MVP_SCOPE.md
6. NOT_NOW_LIST.md
7. VALIDATION_PLAN.md
8. PRE_DEV_DECISION.md

**Full Mode 适合**：
- 团队项目
- 正式立项
- 投入成本较高的项目
- 用户明确要求深度陪练

**默认不要使用 Full Mode，默认使用 Fast Mode。**

---

### Drift Check 流程

当用户输入：

```
/csp drift 我想给当前项目增加……
```

请执行 Drift Check，不要重新跑完整流程。

**规则**：
1. 读取已有认知文档：
   - docs/cognitive/PROJECT_BRIEF.md
   - docs/cognitive/MVP_SCOPE.md
   - docs/cognitive/NOT_NOW_LIST.md
2. 如果存在 git diff，也可以参考当前变更
3. 检查新增需求或代码变更是否偏离原 MVP
4. 输出：`docs/cognitive/DRIFT_CHECK_REPORT.md`

**报告必须包含**：
1. 新增需求/变更摘要
2. 是否违反 MVP Scope
3. 是否违反 Not Now List
4. 是否属于范围膨胀
5. 建议继续、停止、拆分、延后或重构
6. 如果允许继续，只保留最小增量

**委派方式**（如需要）：
请 mvp-scope-guardian 或 decision-coach subagent 帮助检查偏离。

---

### Status 流程

当用户输入：

```
/csp status
```

请检查 docs/cognitive 下的核心认知文档状态。

**至少检查**：
- PROJECT_BRIEF.md 是否存在
- PRESSURE_TEST.md 是否存在
- MVP_SCOPE.md 是否存在
- PRE_DEV_DECISION.md 是否存在
- 如有 Full Mode 文档，也检查是否存在

**输出**：
1. 当前流程进度
2. 已完成哪些阶段
3. 缺失哪些文档
4. 当前是否可以进入开发
5. 下一步建议运行什么

**不要生成新文档，除非用户明确要求。**

---

### Resume 流程

当用户输入：

```
/csp resume
```

请读取 docs/cognitive 下已有文档，判断流程停在哪一步，然后从缺失的下一步继续。

**规则**：
1. 如果没有 PROJECT_BRIEF.md，从 Clarify 开始
2. 如果有 PROJECT_BRIEF.md，但没有 PRESSURE_TEST.md，从 Pressure Test 开始
3. 如果有 PRESSURE_TEST.md，但没有 MVP_SCOPE.md，从 MVP Gate 开始
4. 如果有 MVP_SCOPE.md，但没有 PRE_DEV_DECISION.md，从 Pre-dev Decision 开始
5. 如果核心文档都存在，输出当前状态并询问是否需要重新运行某一步
6. 不要重复生成已有文档，除非用户明确要求更新

---

## 输出控制

### Fast Mode 输出控制

- 单文档建议 50-80 行
- 总流程目标 10-15 分钟
- 不生成冗长完整模板
- 不自动进入开发
- 不开发 Web App
- 不引入数据库
- 不做 Hooks
- 不做多模型路由

### Full Mode 输出控制

- 单文档 150-250 行
- 总流程 30-40 分钟
- 生成完整认知文档
- 包含完整模板的所有字段

---

## 重要原则

1. **默认 Fast Mode**：除非用户明确说"完整模式"或"Full Mode"
2. **手动调用**：CSP 不会自动触发，必须用户手动调用
3. **不自动进入开发**：只做认知准备，不自动写代码
4. **四选一明确**：Pre-dev Decision 必须给出明确的四选一结论
5. **范围收敛**：Must-Have 不超过 5 项，避免功能膨胀
6. **具体质疑**：Pressure Test 必须提出具体到该项目的质疑，不允许泛泛而谈

---

## 与阶段 Skills 的关系

/csp 是总入口，适合普通用户。

如果用户只想补跑某一步，可以使用阶段 Skills：
- /csp-clarify：单独澄清阶段
- /csp-pressure-test：单独压力测试阶段
- /csp-mvp-gate：单独 MVP 收敛阶段
- /csp-predev-decision：单独开发前决策阶段
- /csp-drift-check：单独偏离检查阶段

阶段 Skills 是高级用法，不是普通用户默认入口。

---

## 示例

### 示例 1：Fast Mode（默认）

```
用户：/csp 我想做一个任务管理工具，帮助开发者在多个项目间切换时不丢失上下文

助手：
好的，让我帮你做认知准备。我会按 Fast Mode 执行完整流程：
1. Clarify：澄清想法
2. Pressure Test：压力测试
3. MVP Gate：范围收敛
4. Pre-dev Decision：开发前决策

预计 10-15 分钟完成。

[开始执行 Stage 1: Clarify]
...
```

### 示例 2：Drift Check

```
用户：/csp drift 我想给 Math Quest Lab 增加账号系统、排行榜、多知识点扩展

助手：
好的，让我检查这些新增需求是否偏离原 MVP。

[读取已有认知文档]
[检查新增需求]
[生成 DRIFT_CHECK_REPORT.md]

检查结果：
- 账号系统：❌ 明显违反原 MVP（原 MVP 明确不做登录系统）
- 排行榜：🟡 可以考虑本地排行榜（不跨用户）
- 多知识点扩展：❌ 明显违反原 MVP（原 MVP 只做百分数、折扣、增长率）

建议：停止所有新增需求，回归原 MVP。
```

### 示例 3：Status

```
用户：/csp status

助手：
当前认知文档状态：

✅ PROJECT_BRIEF.md 已存在
✅ PRESSURE_TEST.md 已存在
✅ MVP_SCOPE.md 已存在
❌ PRE_DEV_DECISION.md 缺失

当前流程进度：75%（3/4）
下一步建议：运行 /csp resume 继续完成 Pre-dev Decision
```

---

## 注意事项

1. **不要自动触发**：CSP 必须用户手动调用，不会自动触发
2. **不要自动进入开发**：只做认知准备，不自动写代码
3. **不要生成冗长文档**：Fast Mode 单文档 50-80 行
4. **不要模糊结论**：Pre-dev Decision 必须给出明确的四选一结论
5. **不要泛泛而谈**：Pressure Test 必须提出具体到该项目的质疑
