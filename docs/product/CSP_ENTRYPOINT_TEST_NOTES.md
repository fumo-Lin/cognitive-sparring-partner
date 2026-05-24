# CSP Entrypoint Design & Test Notes / 入口设计与测试笔记

**版本**：v0.1  
**创建日期**：2026-05-24  
**目的**：记录 `/csp` 主入口的设计决策、实现细节和测试结果

---

## 一、设计目标

### 1.1 核心目标

**让 CSP 从"多个阶段工具"变成"一个可用的总入口 + 高级阶段入口"**

**设计原则**：
1. **降低使用门槛**：从 4 个命令减少到 1 个命令
2. **保持灵活性**：高级用户仍可单独调用阶段 Skills
3. **明确模式**：Fast Mode（默认）vs Full Mode
4. **手动调用**：所有 Skills 都是手动调用，不自动触发
5. **简洁输出**：Fast Mode 单文档 50-80 行，总流程 10-15 分钟

### 1.2 用户体验目标

**普通用户**：
- 输入：`/csp 我想做一个...`
- 输出：4 个核心认知文档（10-15 分钟）
- 体验：一次性完成认知准备，无需记忆多个命令

**高级用户**：
- 输入：`/csp-clarify`、`/csp-pressure-test` 等
- 输出：单个阶段的认知文档
- 体验：精确控制流程，只补跑需要的阶段

---

## 二、设计决策

### 2.1 入口模式设计

#### 决策 1：主入口 + 阶段入口

**选择**：保留 `/csp` 主入口 + `/csp-*` 阶段入口

**理由**：
- ✅ 普通用户只需记住 `/csp`
- ✅ 高级用户可以精确控制流程
- ✅ 不破坏现有用户习惯
- ✅ 灵活性和易用性兼顾

**备选方案**：
- ❌ 只保留主入口：高级用户失去灵活性
- ❌ 只保留阶段入口：普通用户门槛太高

#### 决策 2：Fast Mode 作为默认

**选择**：Fast Mode 作为默认，Full Mode 需要明确指定

**理由**：
- ✅ 10-15 分钟完成，符合快速验证场景
- ✅ 50-80 行/文档，降低阅读负担
- ✅ 覆盖 80% 的使用场景（个人项目、早期项目）
- ✅ Full Mode 仍可通过 `/csp full` 调用

**数据支持**：
- v0.3 迁移测试：3 个项目平均 10 分钟完成
- v0.3 迁移测试：100% 的项目发生决策改变
- v0.3 迁移测试：Fast Mode 输出足够，无需 Full Mode

#### 决策 3：5 种模式

**选择**：fast、full、drift、status、resume

**理由**：
- `fast`：默认模式，快速验证
- `full`：完整模式，正式项目
- `drift`：偏离检查，防止范围蔓延
- `status`：查看当前状态，了解进度
- `resume`：从中断处继续，避免重复工作

**备选方案**：
- ❌ 只有 fast/full：缺少偏离检查和状态查询
- ❌ 增加更多模式：增加记忆负担

#### 决策 4：手动调用（disable-model-invocation: true）

**选择**：所有 Skills 都是手动调用，不自动触发

**理由**：
- ✅ 用户完全控制何时运行
- ✅ 避免意外触发
- ✅ 符合"认知准备"的定位（开发前主动调用）
- ✅ 不会在后台消耗资源

**备选方案**：
- ❌ 自动触发：用户失去控制权，可能在不需要时触发
- ❌ Hooks 触发：增加复杂度，可能与用户现有 Hooks 冲突

---

### 2.2 输出控制设计

#### 决策 5：Fast Mode 输出篇幅

**选择**：50-80 行/文档

**理由**：
- ✅ 足够覆盖核心内容
- ✅ 阅读时间 3-5 分钟/文档
- ✅ 避免冗长模板
- ✅ v0.3 测试验证有效

**数据支持**：
- v0.3 测试项目 1：PROJECT_BRIEF 60 行，PRESSURE_TEST 65 行
- v0.3 测试项目 2：PROJECT_BRIEF 55 行，MVP_SCOPE 70 行
- v0.3 测试项目 3：DRIFT_CHECK_REPORT 80 行

#### 决策 6：Fast Mode 完成时间

**选择**：10-15 分钟

**理由**：
- ✅ 符合"快速验证"场景
- ✅ 用户可以在一次 session 内完成
- ✅ 不会因为时间过长而放弃
- ✅ v0.3 测试平均 10 分钟

**数据支持**：
- v0.3 测试项目 1：12 分钟
- v0.3 测试项目 2：10 分钟
- v0.3 测试项目 3：8 分钟（drift check）

#### 决策 7：不自动进入开发

**选择**：只生成认知文档，不自动写应用代码

**理由**：
- ✅ 认知准备和开发是两个独立阶段
- ✅ 用户需要时间消化认知文档
- ✅ 避免在认知不清晰时就开始写代码
- ✅ 符合"认知先行，代码在后"的原则

**备选方案**：
- ❌ 自动进入开发：用户可能还没消化认知文档
- ❌ 询问是否进入开发：增加交互复杂度

---

### 2.3 委派模式设计

#### 决策 8：自然语言委派

**选择**：使用自然语言描述委派，不使用 `Agent({...})` 伪代码

**理由**：
- ✅ 更符合 Claude Code 的委派模式
- ✅ 更易读，更易维护
- ✅ 避免伪代码和实际调用的混淆
- ✅ v0.2.1 已验证有效

**示例**：

```markdown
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
...
```

#### 决策 9：可选委派

**选择**：委派是可选的，不是必须的

**理由**：
- ✅ 简单场景可以直接处理，不需要委派
- ✅ 复杂场景可以委派给 subagent
- ✅ 灵活性更高
- ✅ 避免过度委派

**判断标准**：
- 简单场景：用户输入清晰，问题明确
- 复杂场景：用户输入模糊，需要多轮澄清

---

## 三、实现细节

### 3.1 文件结构

```
.claude/skills/
├── csp/
│   └── SKILL.md                    # 主入口（新增）
├── csp-clarify/
│   └── SKILL.md                    # 阶段 Skill（已有）
├── csp-pressure-test/
│   └── SKILL.md                    # 阶段 Skill（已有）
├── csp-mvp-gate/
│   └── SKILL.md                    # 阶段 Skill（已有）
├── csp-predev-decision/
│   └── SKILL.md                    # 阶段 Skill（已有）
└── csp-drift-check/
    └── SKILL.md                    # 阶段 Skill（已有）
```

### 3.2 Frontmatter 设计

**主入口 `/csp`**：

```yaml
---
name: csp
description: Run the full Cognitive Sparring Partner workflow for an AI Coding project idea, from clarification to pressure testing, MVP scoping, and pre-development decision.
argument-hint: "[fast|full|drift|status|resume] <idea-or-change-description>"
disable-model-invocation: true
---
```

**阶段 Skills `/csp-*`**：

```yaml
---
name: csp-clarify
description: 澄清模糊想法，生成清晰的项目简报
disable-model-invocation: true
---
```

### 3.3 模式识别逻辑

**Fast Mode（默认）**：
- `/csp 我想做一个...`
- `/csp fast 我想做一个...`

**Full Mode**：
- `/csp full 我想做一个...`

**Drift Check**：
- `/csp drift 我想给当前项目增加...`

**Status**：
- `/csp status`

**Resume**：
- `/csp resume`

### 3.4 流程控制

**Fast Mode 流程**：
1. Stage 1: Clarify → PROJECT_BRIEF.md
2. Stage 2: Pressure Test → PRESSURE_TEST.md
3. Stage 3: MVP Gate → MVP_SCOPE.md
4. Stage 4: Pre-dev Decision → PRE_DEV_DECISION.md

**Full Mode 流程**：
1. Stage 1: Clarify → IDEA_CLARIFICATION.md + PROJECT_BRIEF.md
2. Stage 2: Pressure Test → PRESSURE_TEST.md + RISK_REGISTER.md
3. Stage 3: MVP Gate → MVP_SCOPE.md + NOT_NOW_LIST.md
4. Stage 4: Validation Plan → VALIDATION_PLAN.md
5. Stage 5: Pre-dev Decision → PRE_DEV_DECISION.md

**Drift Check 流程**：
1. 读取已有认知文档
2. 对比新增需求或代码变更
3. 生成 DRIFT_CHECK_REPORT.md

**Status 流程**：
1. 检查 docs/cognitive/ 下的文件
2. 输出当前进度和缺失文档
3. 给出下一步建议

**Resume 流程**：
1. 读取已有文档
2. 判断停在哪一步
3. 从缺失的下一步继续

---

## 四、测试计划

### 4.1 功能测试

#### 测试 1：Fast Mode 完整流程

**输入**：
```
/csp 我想做一个任务管理工具，帮助开发者在多个项目间切换时不丢失上下文
```

**期望输出**：
- PROJECT_BRIEF.md（50-80 行）
- PRESSURE_TEST.md（50-80 行）
- MVP_SCOPE.md（50-80 行）
- PRE_DEV_DECISION.md（50-80 行）
- 总时间：10-15 分钟

**验证点**：
- ✅ 4 个文档都生成
- ✅ 每个文档篇幅在 50-80 行
- ✅ 总时间在 10-15 分钟
- ✅ 给出明确的四选一结论

#### 测试 2：Full Mode 完整流程

**输入**：
```
/csp full 我想做一个任务管理工具，帮助开发者在多个项目间切换时不丢失上下文
```

**期望输出**：
- IDEA_CLARIFICATION.md（150-250 行）
- PROJECT_BRIEF.md（150-250 行）
- PRESSURE_TEST.md（150-250 行）
- RISK_REGISTER.md（150-250 行）
- MVP_SCOPE.md（150-250 行）
- NOT_NOW_LIST.md（150-250 行）
- VALIDATION_PLAN.md（150-250 行）
- PRE_DEV_DECISION.md（150-250 行）
- 总时间：30-40 分钟

**验证点**：
- ✅ 8 个文档都生成
- ✅ 每个文档篇幅在 150-250 行
- ✅ 总时间在 30-40 分钟
- ✅ 给出明确的四选一结论

#### 测试 3：Drift Check

**输入**：
```
/csp drift 我想给当前项目增加账号系统、排行榜、多知识点扩展
```

**期望输出**：
- DRIFT_CHECK_REPORT.md（50-80 行）
- 明确哪些需求违反原 MVP
- 给出建议（继续、停止、拆分、延后）

**验证点**：
- ✅ DRIFT_CHECK_REPORT.md 生成
- ✅ 明确识别违反原 MVP 的需求
- ✅ 给出明确的建议

#### 测试 4：Status

**输入**：
```
/csp status
```

**期望输出**：
- 当前流程进度
- 已完成哪些阶段
- 缺失哪些文档
- 下一步建议

**验证点**：
- ✅ 输出当前进度
- ✅ 明确缺失文档
- ✅ 给出下一步建议

#### 测试 5：Resume

**输入**：
```
/csp resume
```

**期望输出**：
- 从缺失的下一步继续
- 不重复生成已有文档

**验证点**：
- ✅ 从正确的阶段继续
- ✅ 不重复生成已有文档

---

### 4.2 边界测试

#### 测试 6：空输入

**输入**：
```
/csp
```

**期望输出**：
- 提示用户输入想法或选择模式

#### 测试 7：无效模式

**输入**：
```
/csp invalid 我想做一个...
```

**期望输出**：
- 提示用户选择有效模式（fast、full、drift、status、resume）

#### 测试 8：中断后继续

**输入**：
```
/csp 我想做一个...
[中断]
/csp resume
```

**期望输出**：
- 从中断处继续，不重复已完成的阶段

---

### 4.3 集成测试

#### 测试 9：与阶段 Skills 的兼容性

**输入**：
```
/csp 我想做一个...
[完成 Clarify 和 Pressure Test]
/csp-mvp-gate
[手动调用 MVP Gate]
```

**期望输出**：
- `/csp` 和 `/csp-mvp-gate` 可以混用
- 不会产生冲突

#### 测试 10：多次调用

**输入**：
```
/csp 我想做一个...
[完成]
/csp 我想做另一个...
```

**期望输出**：
- 第二次调用会覆盖第一次的文档
- 或者提示用户是否覆盖

---

## 五、已知限制

### 5.1 技术限制

1. **依赖 Claude Code**：必须在 Claude Code 环境中使用
2. **手动调用**：不支持自动触发
3. **本地运行**：不支持远程运行

### 5.2 功能限制

1. **只做认知准备**：不生成应用代码
2. **不做部署**：不生成部署配置
3. **不做监控**：不持续监控项目状态

### 5.3 使用场景限制

1. **适合早期项目**：不适合大型企业项目
2. **适合个人项目**：不适合团队协作项目
3. **适合 MVP 验证**：不适合长期维护项目

---

## 六、未来改进方向

### 6.1 短期改进（v0.2）

1. **增加成本敏感项目的特殊提示**：对于涉及付费 API 的项目，增加"成本风险"专项检查
2. **增加"Validate First"场景的说明**：在 README 中增加"Validate First"场景的说明
3. **补充更多示例项目**：将 3 个迁移测试项目作为示例

### 6.2 中期改进（v0.3）

1. **模板文件拆分**：根据用户反馈决定是否拆分 Fast Mode 和 Full Mode 的独立模板
2. **初始化脚本兼容性测试**：在不同环境下测试（macOS、Linux、Windows）
3. **NOT_NOW_LIST 分类简化**：简化为 3 类（功能类、技术类、其他）

### 6.3 长期改进（v1.0）

1. **多语言支持**：支持更多语言（日语、韩语等）
2. **团队协作支持**：支持多人协作的认知文档
3. **集成其他 AI Coding 工具**：支持 Cursor、Copilot 等

---

## 七、总结

### 7.1 设计亮点

1. ✅ **降低使用门槛**：从 4 个命令减少到 1 个命令
2. ✅ **保持灵活性**：高级用户仍可单独调用阶段 Skills
3. ✅ **明确模式**：Fast Mode（默认）vs Full Mode
4. ✅ **手动调用**：所有 Skills 都是手动调用，不自动触发
5. ✅ **简洁输出**：Fast Mode 单文档 50-80 行，总流程 10-15 分钟

### 7.2 核心价值

1. ✅ **真的能改变开工前判断**：v0.3 测试 100% 决策改变率
2. ✅ **不只是生成文档**：成功阻止了 3 次"想法模糊就开工"的失败模式
3. ✅ **避免无效开发**：避免了总计 4-5 周的无效开发时间

### 7.3 发布准备

- ✅ 主入口 `/csp` 已创建
- ✅ 所有阶段 Skills 已添加 `disable-model-invocation: true`
- ✅ README 已更新
- ✅ USAGE_SCOPE_AND_CONTROLS.md 已创建
- ✅ CSP_ENTRYPOINT_TEST_NOTES.md 已创建

**下一步**：执行 pre-release self-check，确认所有文件和配置正确。
