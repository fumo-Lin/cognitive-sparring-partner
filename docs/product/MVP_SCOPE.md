# MVP Scope - Cognitive Sparring Partner

## MVP 定义

第一版（V0.1）交付物：
- 5 个核心 Skills
- 4 个 Subagents
- 8 个认知文档模板
- 1 个初始化脚本
- 完整的文档和示例

**时间目标**：2 周内完成

## Must-Have（必须有）

### 1. Skills（5 个）
- ✅ `csp-clarify`：想法澄清
- ✅ `csp-pressure-test`：压力测试
- ✅ `csp-mvp-gate`：MVP 范围收敛
- ✅ `csp-predev-decision`：前置决策
- ✅ `csp-drift-check`：偏离检查

### 2. Subagents（4 个）
- ✅ `idea-clarifier`：想法澄清师
- ✅ `red-team-critic`：红队批评家
- ✅ `mvp-scope-guardian`：MVP 守门人
- ✅ `decision-coach`：决策教练

### 3. 认知文档模板（8 个）
- ✅ `IDEA_CLARIFICATION.template.md`
- ✅ `PROJECT_BRIEF.template.md`
- ✅ `PRESSURE_TEST.template.md`
- ✅ `RISK_REGISTER.template.md`
- ✅ `MVP_SCOPE.template.md`
- ✅ `NOT_NOW_LIST.template.md`
- ✅ `VALIDATION_PLAN.template.md`
- ✅ `PRE_DEV_DECISION.template.md`

### 4. 核心文档
- ✅ `README.md`：项目说明
- ✅ `CLAUDE.md`：Claude Code 配置
- ✅ `docs/product/PROJECT_OVERVIEW.md`
- ✅ `docs/product/MVP_SCOPE.md`
- ✅ `docs/product/ROADMAP.md`
- ✅ `docs/cognitive/README.md`
- ✅ `docs/examples/example-ai-coding-project.md`

### 5. 工具脚本
- ✅ `scripts/init-cognitive-docs.sh`：初始化脚本

## Nice-to-Have（暂不做）

见 [NOT_NOW_LIST.md](NOT_NOW_LIST.md)

## 验收标准

### 功能完整性
- [ ] 所有 5 个 Skills 可以在 Claude Code 中调用
- [ ] 所有 4 个 Subagents 可以被 Skills 调用
- [ ] 所有 8 个模板可以生成有效的认知文档
- [ ] 初始化脚本可以在目标项目中正确部署

### 文档质量
- [ ] README 清晰说明项目是什么、解决什么问题、怎么用
- [ ] CLAUDE.md 包含核心原则和禁止事项
- [ ] 每个 Skill 有完整的用途、输入、步骤、输出、质量标准
- [ ] 每个 Subagent 有明确的角色、职责、边界、输出格式

### 可用性
- [ ] 用户可以在 5 分钟内完成初始化
- [ ] 用户可以在 30 分钟内完成一次完整的认知准备流程
- [ ] 生成的认知文档可以直接用于指导开发

### 示例和测试
- [ ] 至少有 1 个完整的示例项目
- [ ] 每个 Skill 都经过真实项目测试
- [ ] 文档模板都经过填写验证

## 交付清单

### 代码和配置
- [ ] `.claude/skills/` 下所有 Skill 文件
- [ ] `.claude/agents/` 下所有 Subagent 文件
- [ ] `scripts/init-cognitive-docs.sh`

### 文档
- [ ] `README.md`
- [ ] `CLAUDE.md`
- [ ] `docs/product/` 下所有产品文档
- [ ] `docs/cognitive/` 下所有模板
- [ ] `docs/examples/` 下示例项目

### 测试
- [ ] 在真实 AI Coding 项目中测试完整流程
- [ ] 验证所有 Skills 和 Subagents 正常工作
- [ ] 确认生成的文档符合质量标准

## 不包含的内容

- ❌ 网页界面
- ❌ API 服务
- ❌ 数据库
- ❌ 用户认证
- ❌ 多人协作功能
- ❌ 版本管理（Git 已足够）
- ❌ 自动化测试框架（手动测试即可）
- ❌ CI/CD 流程（暂不需要）

## 时间规划

### Week 1
- Day 1-2：创建项目骨架、核心文档
- Day 3-4：实现 5 个 Skills
- Day 5-7：实现 4 个 Subagents

### Week 2
- Day 8-9：创建 8 个认知文档模板
- Day 10-11：编写初始化脚本和示例
- Day 12-13：真实项目测试和迭代
- Day 14：文档完善和发布准备

## 风险和缓解

### 风险 1：Skills 调用复杂度
- **风险**：Skills 之间的依赖关系可能导致调用复杂
- **缓解**：保持 Skills 独立，通过文档传递状态

### 风险 2：Subagents 输出质量
- **风险**：Subagents 生成的内容可能不符合预期
- **缓解**：在 Subagent 定义中明确输出格式和质量标准

### 风险 3：模板通用性
- **风险**：模板可能不适用于所有类型的项目
- **缓解**：先聚焦 AI Coding 项目，后续扩展

### 风险 4：用户学习成本
- **风险**：用户可能不理解如何使用认知工具包
- **缓解**：提供完整示例和分步指南
