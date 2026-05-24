# Changelog

All notable changes to Cognitive Sparring Partner will be documented in this file.

---

## v0.1.1 - UX Enhancements (2026-05-25)

### 新增功能

1. **成本敏感项目检查**
   - 在 Clarify 和 Pressure Test 阶段增加成本敏感检测
   - 自动识别涉及付费 API、LLM 大量调用、音视频转写等 9 类成本触发器
   - 输出 5 项成本判断：是否成本敏感、主要成本来源、是否影响 MVP 可行性、是否需要先做成本验证、最低成本验证方式
   - Fast Mode 控制为 3-5 条，不影响流程节奏

2. **Validate First 场景说明**
   - README 新增"Validate First 是什么？"章节（含 7 个触发场景 + 简要示例）
   - PROJECT_OVERVIEW 新增四选一决策框架与 Validate First 场景说明
   - USAGE_SCOPE_AND_CONTROLS 新增第七节"四选一决策与 Validate First"

3. **3 个真实项目示例**
   - `docs/examples/example-ai-learning-knowledge-cli.md` — Validate First 示例
   - `docs/examples/example-monthly-target-review.md` — Refine Scope 示例
   - `docs/examples/example-math-quest-drift-check.md` — Drift Check / 停止扩展示例
   - 每个示例包含 8 个章节：背景、倾向、调用、判断、决策、砍掉功能、下一步、价值

### 修改文件

- `.claude/skills/csp/SKILL.md` — Stage 1 和 Stage 2 增加成本敏感检查
- `.claude/skills/csp-clarify/SKILL.md` — 新增步骤 3"成本敏感项目检查"
- `.claude/skills/csp-pressure-test/SKILL.md` — 新增步骤 3"成本敏感项目额外压力测试"
- `README.md` — 新增 Validate First 章节
- `docs/product/PROJECT_OVERVIEW.md` — 新增四选一决策框架
- `docs/product/USAGE_SCOPE_AND_CONTROLS.md` — 新增第七节 Validate First
- `docs/product/ROADMAP.md` — P1 项标记为已完成

### Backlog 状态

**P1（已完成）**：
- ✅ 成本敏感项目检查
- ✅ Validate First 场景说明
- ✅ 补充真实项目示例

**P2（保持不变）**：
- [ ] 模板文件拆分
- [ ] 初始化脚本兼容性测试
- [ ] NOT_NOW_LIST 分类简化

---

## v0.1.0 - Initial Agent Kit Release (2026-05-24)

### 发布内容

1. **新增 `/csp` 统一入口**
   - 支持 5 种模式：Fast / Full / Drift / Status / Resume
   - Fast Mode（默认）：10-15 分钟完成，50-80 行/文档
   - Full Mode：30-40 分钟完成，150-250 行/文档

2. **5 个阶段 Skills**
   - `/csp-clarify`：澄清模糊想法，生成项目简报
   - `/csp-pressure-test`：压力测试假设，识别盲点和风险
   - `/csp-mvp-gate`：MVP 范围收敛，明确做什么和不做什么
   - `/csp-predev-decision`：前置关键决策，避免开发中返工
   - `/csp-drift-check`：检查开发偏离，保持方向一致

3. **4 个 Subagents**
   - `idea-clarifier`：想法澄清师
   - `red-team-critic`：红队批评家
   - `mvp-scope-guardian`：MVP 守门人
   - `decision-coach`：决策教练

4. **8 个认知文档模板**
   - IDEA_CLARIFICATION / PROJECT_BRIEF / PRESSURE_TEST / RISK_REGISTER
   - MVP_SCOPE / NOT_NOW_LIST / VALIDATION_PLAN / PRE_DEV_DECISION

5. **初始化脚本**
   - `scripts/init-cognitive-docs.sh`：一键初始化认知文档到目标项目

6. **所有 Skills 手动调用**
   - 所有 Skills 均设置 `disable-model-invocation: true`
   - 不会自动触发，完全由用户控制

### 验证结果

- ✅ v0.3 迁移测试：3 个真实场景，100% 决策改变率
- ✅ Fast Mode 平均完成时间：10 分钟（目标 10-15 分钟）
- ✅ 所有 Skills 表现良好，无偏重或偏泛
- ✅ csp-drift-check 可用且表现优秀
- ✅ Pre-release self-check 10/10 通过

### 已知问题 / Backlog

**P1（v0.1.1 修复）**：
- 缺少"成本敏感项目"的特殊提示
- README 缺少"Validate First"场景说明
- 只有 1 个 Dogfooding 示例，缺少更多真实项目示例

**P2（可选修复）**：
- Fast Mode / Full Mode 共用模板文件
- 初始化脚本未做跨平台兼容性测试
- NOT_NOW_LIST 分类过细（6 类），可简化为 3 类
