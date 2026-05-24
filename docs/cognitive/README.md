# Cognitive Documentation Templates

这个目录包含了 Cognitive Sparring Partner 的所有认知文档模板。

## 模板列表

### 1. 想法澄清阶段
- **IDEA_CLARIFICATION.template.md**：初始想法记录
- **PROJECT_BRIEF.template.md**：项目简报（问题陈述、解决方案、目标用户）

### 2. 压力测试阶段
- **PRESSURE_TEST.template.md**：假设挑战和盲点识别
- **RISK_REGISTER.template.md**：风险登记册

### 3. MVP 收敛阶段
- **MVP_SCOPE.template.md**：MVP 范围定义
- **NOT_NOW_LIST.template.md**：暂不做清单
- **VALIDATION_PLAN.template.md**：验证计划

### 4. 前置决策阶段
- **PRE_DEV_DECISION.template.md**：开发前决策记录

## 使用方式

### 方式 1：使用初始化脚本（推荐）
```bash
# 在你的项目根目录运行
bash <(curl -s https://raw.githubusercontent.com/your-repo/cognitive-sparring-partner/main/scripts/init-cognitive-docs.sh)
```

### 方式 2：手动复制
```bash
# 复制所有模板到你的项目
cp -r /path/to/cognitive-sparring-partner/docs/cognitive/*.template.md your-project/docs/cognitive/
```

### 方式 3：在 Claude Code 中使用 Skills
```
/csp-clarify          # 自动生成 PROJECT_BRIEF.md
/csp-pressure-test    # 自动生成 PRESSURE_TEST.md + RISK_REGISTER.md
/csp-mvp-gate         # 自动生成 MVP_SCOPE.md + NOT_NOW_LIST.md
/csp-predev-decision  # 自动生成 PRE_DEV_DECISION.md
```

## 工作流程

```
1. 想法澄清
   IDEA_CLARIFICATION.md → PROJECT_BRIEF.md

2. 压力测试
   PROJECT_BRIEF.md → PRESSURE_TEST.md + RISK_REGISTER.md

3. MVP 收敛
   PRESSURE_TEST.md → MVP_SCOPE.md + NOT_NOW_LIST.md + VALIDATION_PLAN.md

4. 前置决策
   所有文档 → PRE_DEV_DECISION.md

5. 开始开发
   基于认知文档开始编码

6. 定期检查
   /csp-drift-check 检查偏离
```

## 模板填写原则

### ✅ 好的实践
- **具体可验证**：用数据和事实，不用模糊描述
- **明确决策**：每个决策都有理由和权衡
- **识别风险**：主动寻找盲点，不是自我确认
- **范围清晰**：明确做什么、不做什么

### ❌ 避免的陷阱
- **模糊描述**："提升用户体验"、"优化性能"
- **无理由决策**："用 React 因为流行"
- **忽略风险**：只看好的一面
- **范围蔓延**：Nice-to-have 混入 Must-have

## 文档维护

### 更新时机
- 发现新风险时 → 更新 RISK_REGISTER.md
- 范围变化时 → 更新 MVP_SCOPE.md 和 NOT_NOW_LIST.md
- 关键决策变化时 → 更新 PRE_DEV_DECISION.md
- 发现偏离时 → 运行 /csp-drift-check

### 版本控制
- 所有认知文档都应纳入 Git
- 重大变更应该有 commit 记录
- 保持文档和代码同步

### 文档归档
- 项目完成后，认知文档作为历史记录保留
- 可以作为复盘和经验总结的素材
- 可以作为类似项目的参考

## 常见问题

### Q: 必须填写所有模板吗？
A: 不必须。根据项目复杂度选择：
- 简单项目：PROJECT_BRIEF + MVP_SCOPE 即可
- 中等项目：+ PRESSURE_TEST + PRE_DEV_DECISION
- 复杂项目：使用全部模板

### Q: 模板可以修改吗？
A: 可以。模板是起点，不是限制。根据项目需要调整。

### Q: 认知文档写给谁看？
A: 主要是给自己看，帮助澄清思路。也可以给团队成员、Code Review 者看。

### Q: 认知文档要写多详细？
A: 够用即可。目标是澄清思路，不是写论文。通常每个文档 1-2 页足够。

### Q: 开发中发现认知文档过时了怎么办？
A: 立即更新。认知文档是活文档，不是一次性规划。
