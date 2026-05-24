---
name: csp-mvp-gate
description: MVP 范围收敛，明确做什么和不做什么
disable-model-invocation: true
---

# Skill: csp-mvp-gate / MVP 范围收敛

## 用途

严格控制 MVP 范围，明确 Must-have vs Nice-to-have，生成 MVP 范围定义和 Not Now List。

**触发时机**：
- 压力测试完成，需要确定 MVP 范围
- 需要控制范围蔓延
- 准备开始开发前

## 输入

- `docs/cognitive/PROJECT_BRIEF.md`
- `docs/cognitive/PRESSURE_TEST.md`

## 模式选择

### Fast Mode（默认，10-15 分钟）
- 适合：早期 AI Coding 项目、个人项目、快速验证
- 输出：轻量级 MVP 范围（50-80 行）
- 只包含：第一阶段目标用户、Must-Have（最多 5 项）、Not Now 简版

### Full Mode（用户明确要求时）
- 适合：正式项目、团队项目、投入较大的项目
- 输出：完整 MVP 范围（150-200 行）
- 包含完整的功能列表、优先级矩阵、用户旅程、时间规划

**默认使用 Fast Mode**，除非用户明确说"完整模式"、"深度模式"或"Full Mode"。

---

## 工作步骤

### 1. 读取认知文档

使用 Read tool 读取：
- PROJECT_BRIEF.md
- PRESSURE_TEST.md

### 2. 委派给 mvp-scope-guardian Subagent

**调用方式**：请 mvp-scope-guardian subagent 作为 MVP 守门人，严格控制范围。

**传入上下文**：
- PROJECT_BRIEF.md 的完整内容
- PRESSURE_TEST.md 的完整内容
- 识别的高风险假设
- 当前模式（Fast Mode 或 Full Mode）

**期望输出**：MVP 范围定义和 Not Now List，包含：
1. 第一阶段目标用户（明确聚焦谁）
2. Must-Have 功能列表（最多 5 项，每项有用户价值和工作量估算）
3. Should-Have 功能列表（最多 3 项，说明如何简化）
4. Not Now List（明确不做什么，每项有延后理由）
5. 预计完成时间
6. MVP 成功标准

**Fast Mode 输出要求**：
- 第一阶段目标用户：1 段
- Must-Have：最多 5 项，每项 2-3 句
- Should-Have：最多 3 项，每项 1-2 句
- Not Now List：简版，只列出大类（Web 界面、数据库、复杂功能）
- 总篇幅：50-80 行

**Full Mode 输出要求**：
- 包含功能优先级矩阵
- 包含用户旅程
- 包含详细的时间规划
- Not Now List 详细分类（功能类、技术类、优化类等）
- 总篇幅：150-200 行

### 3. 生成 MVP_SCOPE.md 和 NOT_NOW_LIST.md

使用 Write tool 创建 `docs/cognitive/MVP_SCOPE.md`。

**必须包含**：
- Must-Have 功能列表（每个功能有用户价值和工作量估算）
- Should-Have 功能列表（简化方案）
- Could-Have 功能列表
- 功能优先级矩阵
- 核心用户旅程
- 质量标准
- 时间规划

**工作量检查**：
- Must-Have 总工作量必须 ≤ 10 天
- 如果超过，必须进一步收敛

### 4. 生成 NOT_NOW_LIST.md

使用 Write tool 创建 `docs/cognitive/NOT_NOW_LIST.md`。

**必须包含**：
- 功能类 - 暂不做
- 技术类 - 暂不做
- 优化类 - 暂不做
- 用户体验类 - 暂不做
- 集成类 - 暂不做
- 运营类 - 暂不做
- 被拒绝的想法

每个项目包含：
- 描述
- 为什么想做
- 为什么暂不做
- 何时重新评估

### 5. 与用户确认

向用户展示 MVP 范围，询问：
- Must-Have 是否都是必需的？
- 有没有可以进 Not Now List 的？
- 工作量估算是否合理？
- 2 周内能交付吗？

**范围蔓延警报**：
如果用户想加入更多功能，必须：
1. 明确指出这是范围蔓延
2. 要求用户从 Must-Have 中移除等量功能
3. 或者将新功能加入 Not Now List

### 6. 建议下一步

完成后，建议用户：
```
✅ MVP_SCOPE.md 和 NOT_NOW_LIST.md 已生成

MVP 范围：
- Must-Have: [X] 个功能，预计 [Y] 天
- Not Now List: [Z] 个功能

下一步建议：
/csp-predev-decision - 前置关键决策
```

## 输出文件

- `docs/cognitive/MVP_SCOPE.md`
- `docs/cognitive/NOT_NOW_LIST.md`

## 质量标准

### ✅ 好的 MVP 范围
- Must-Have ≤ 5 个核心功能
- 总工作量 ≤ 10 天（2 周，留缓冲）
- 每个功能都有明确的用户价值
- Not Now List 至少有 5 个项目
- 用户对"不做什么"和"做什么"同样清楚

### ❌ 差的 MVP 范围
- Must-Have > 10 个功能（范围过大）
- 总工作量 > 15 天（不可能 2 周交付）
- 功能没有用户价值说明
- Not Now List 是空的
- 用户只知道做什么，不知道不做什么

## 禁止行为

1. ❌ **不要扩大 MVP 范围**：Nice-to-have 必须进 Not Now List
2. ❌ **不要接受"都很重要"**：必须有优先级，必须有取舍
3. ❌ **不要低估工作量**：宁可保守，不要乐观
4. ❌ **不要忽略 Not Now List**：明确不做什么和做什么同等重要
5. ❌ **不要在这个阶段写代码**：认知准备阶段不写应用代码

## 失败模式

警惕这些信号：
- MVP 范围超过 2 周工作量
- Not Now List 是空的
- 用户说"这些都必须有"
- 功能列表是流水账，没有优先级
- 没有核心用户旅程

遇到这些情况，必须更严格地收敛范围。

## 示例对话

**用户**：我想在 MVP 中加入用户认证、数据同步、团队协作

**Assistant**：
```
⚠️ 范围蔓延警报

这些功能都有价值，但会显著增加 MVP 复杂度：
- 用户认证：+3 天
- 数据同步：+5 天
- 团队协作：+7 天

当前 Must-Have 已经是 8 天工作量，加上这些会变成 23 天，远超 2 周。

建议：
1. MVP 聚焦个人使用，暂不做团队协作
2. 数据存储在本地，暂不做云同步
3. 用户认证延后到 V0.2

这样可以保持 MVP 在 2 周内交付。

你觉得这样可以吗？还是有其他必须在 MVP 中验证的理由？
```
