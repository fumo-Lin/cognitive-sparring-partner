# Example: AI Coding Project - Task Manager

这是一个使用 Cognitive Sparring Partner 完成认知准备的真实示例。

---

## 项目背景

**初始想法**：我想做一个任务管理工具，帮助开发者管理日常任务。

---

## 认知准备过程

### 1. 想法澄清（/csp-clarify）

**输入**：模糊的想法 - "做一个任务管理工具"

**输出**：PROJECT_BRIEF.md

**关键发现**：
- **核心问题**：开发者在多个项目间切换时，容易忘记上下文和待办事项
- **目标用户**：独立开发者、小团队开发者
- **解决方案**：基于项目目录的任务管理，自动关联代码上下文
- **差异化**：和 Todoist、Notion 不同，这个工具理解代码上下文

### 2. 压力测试（/csp-pressure-test）

**输入**：PROJECT_BRIEF.md

**输出**：PRESSURE_TEST.md + RISK_REGISTER.md

**关键挑战**：
- **假设挑战**：开发者真的需要另一个任务管理工具吗？现有工具（GitHub Issues、Linear）不够用吗？
- **技术盲点**：如何自动提取代码上下文？如何处理大型代码库的性能问题？
- **用户盲点**：开发者会愿意切换工具吗？学习成本是否可接受？

**识别的高风险项**：
1. **用户假设**：开发者愿意为"代码上下文"功能切换工具（需验证）
2. **技术假设**：可以高效地解析和索引代码（需原型验证）
3. **商业假设**：有足够的差异化价值（需竞品分析）

### 3. MVP 范围收敛（/csp-mvp-gate）

**输入**：PROJECT_BRIEF.md + PRESSURE_TEST.md

**输出**：MVP_SCOPE.md + NOT_NOW_LIST.md

**Must-Have（2 周内）**：
1. ✅ 基于项目目录的任务列表
2. ✅ 任务关联文件路径和行号
3. ✅ 快速添加任务（CLI 命令）
4. ✅ 任务状态管理（todo / doing / done）
5. ✅ 简单的任务查看界面

**Not Now List**：
- ❌ 团队协作功能（MVP 聚焦个人使用）
- ❌ 复杂的任务依赖关系（简单列表即可）
- ❌ 时间跟踪和统计（Nice-to-have）
- ❌ 集成 GitHub / Linear（增加复杂度）
- ❌ AI 自动生成任务（过度设计）

**关键决策**：
- 先做 CLI 工具，不做 GUI（降低复杂度）
- 任务存储在项目目录的 `.tasks/` 下（简单可靠）
- 不做云同步（避免服务器成本）

### 4. 前置决策（/csp-predev-decision）

**输入**：所有认知文档

**输出**：PRE_DEV_DECISION.md

**技术栈决策**：
- **语言**：Node.js（开发者熟悉，生态丰富）
- **CLI 框架**：Commander.js（成熟稳定）
- **数据存储**：JSON 文件（简单可靠，无需数据库）
- **代码解析**：Tree-sitter（高性能，支持多语言）

**架构决策**：
- **单体应用**：CLI 工具，无需微服务
- **本地存储**：任务数据存在 `.tasks/` 目录
- **无服务器**：纯本地工具，无需部署

**依赖决策**：
- `commander`：CLI 框架
- `tree-sitter`：代码解析
- `chalk`：终端颜色输出
- `inquirer`：交互式命令行

**风险缓解**：
- **风险**：Tree-sitter 学习成本高
- **缓解**：MVP 阶段先用简单的正则匹配，后续再优化

---

## 开发执行

### Week 1
- ✅ 项目初始化
- ✅ 基础 CLI 命令（add / list / done）
- ✅ JSON 文件存储
- ✅ 文件路径关联

### Week 2
- ✅ 任务状态管理
- ✅ 简单的代码上下文提取
- ✅ 测试和文档
- ✅ 发布 v0.1

---

## 偏离检查（/csp-drift-check）

### 第 1 周检查
- ✅ 范围未偏离：所有功能都在 Must-Have 范围内
- ⚠️ 技术调整：Tree-sitter 太复杂，改用简单的正则匹配
- ✅ 风险可控：性能满足需求

### 第 2 周检查
- ⚠️ 范围蔓延警报：想加入"任务优先级"功能
- ✅ 决策：加入 Not Now List，保持 MVP 简洁
- ✅ 按时交付：v0.1 如期发布

---

## 验证结果

### 内部验证
- ✅ 核心功能可用
- ✅ 用户旅程可以走通
- ✅ 没有阻塞性 bug

### 用户验证（5 个目标用户）
- ✅ 4/5 用户认为"代码上下文关联"有价值
- ⚠️ 3/5 用户希望有 GUI 界面
- ✅ 5/5 用户愿意持续使用

### 数据验证（2 周后）
- ✅ 日活用户 > 50%
- ✅ 平均每天添加 5+ 任务
- ⚠️ 用户反馈：希望支持团队协作

---

## 经验教训

### ✅ 做对了什么
1. **认知先行**：想清楚再动手，避免了方向跑偏
2. **压力测试**：提前识别了"用户切换成本"风险，调整了定位
3. **范围收敛**：拒绝了多个 Nice-to-have 功能，保持 MVP 简洁
4. **前置决策**：技术栈在开发前确定，没有返工

### ⚠️ 可以改进的
1. **用户验证**：应该在开发前做用户访谈，而不是开发后
2. **技术选型**：Tree-sitter 过于复杂，应该在原型阶段验证
3. **竞品分析**：对现有工具的理解不够深入

### 📝 下一步
- V0.2：根据用户反馈，添加简单的 GUI 界面
- V0.3：探索团队协作功能的可行性
- 持续验证：定期检查用户留存和使用频率

---

## 认知文档清单

- ✅ [IDEA_CLARIFICATION.md](./example-task-manager/IDEA_CLARIFICATION.md)
- ✅ [PROJECT_BRIEF.md](./example-task-manager/PROJECT_BRIEF.md)
- ✅ [PRESSURE_TEST.md](./example-task-manager/PRESSURE_TEST.md)
- ✅ [RISK_REGISTER.md](./example-task-manager/RISK_REGISTER.md)
- ✅ [MVP_SCOPE.md](./example-task-manager/MVP_SCOPE.md)
- ✅ [NOT_NOW_LIST.md](./example-task-manager/NOT_NOW_LIST.md)
- ✅ [VALIDATION_PLAN.md](./example-task-manager/VALIDATION_PLAN.md)
- ✅ [PRE_DEV_DECISION.md](./example-task-manager/PRE_DEV_DECISION.md)

---

## 总结

通过 Cognitive Sparring Partner 的认知准备流程：
- **节省时间**：避免了方向跑偏和返工，实际开发只用了 2 周
- **控制范围**：拒绝了 5+ 个 Nice-to-have 功能，保持 MVP 简洁
- **降低风险**：提前识别了 3 个高风险假设，制定了缓解方案
- **提升质量**：所有关键决策都有记录和理由，代码质量更高

**最重要的收获**：想清楚再动手，比边做边想效率高得多。
