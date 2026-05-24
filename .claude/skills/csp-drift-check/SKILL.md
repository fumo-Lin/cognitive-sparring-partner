---
name: csp-drift-check
description: 检查开发偏离，保持方向一致
disable-model-invocation: true
---

# Skill: csp-drift-check / 偏离检查

## 用途

定期检查实际开发进展 vs 原始认知文档，识别范围偏离、技术偏离、风险变化。

**触发时机**：
- 开发进行中，定期检查（建议每周）
- 发现实际开发和计划不一致时
- 准备发布前的最后检查

## 输入

- 所有认知文档（`docs/cognitive/`）
- 当前代码状态（通过 git 和文件系统）

## 工作步骤

### 1. 读取所有认知文档

**需要读取的文档**：
- `docs/cognitive/PROJECT_BRIEF.md` - 原始问题陈述和解决方案
- `docs/cognitive/MVP_SCOPE.md` - MVP 范围定义
- `docs/cognitive/NOT_NOW_LIST.md` - 明确不做的功能
- `docs/cognitive/PRE_DEV_DECISION.md` - 前置决策记录

使用 Read tool 逐个读取这些文档。

### 2. 检查代码变更

**需要检查的内容**：
- 最近的 git 提交历史（了解开发进展）
- 文件变化统计（了解改动范围）
- 依赖变化（检查是否引入新依赖）
- 新增的文件和目录（检查是否有新功能）

**使用 Bash tool 执行**：
```bash
# 检查最近 2 周的提交历史
git log --oneline --since="2 weeks ago"

# 检查文件变化统计
git diff --stat origin/main...HEAD

# 检查依赖文件变化（根据项目类型调整）
git diff origin/main...HEAD package.json 2>/dev/null || \
git diff origin/main...HEAD requirements.txt 2>/dev/null || \
git diff origin/main...HEAD Cargo.toml 2>/dev/null || \
echo "No dependency file changes"
```

### 3. 范围偏离检查

**对比 MVP_SCOPE.md 和实际代码**：
- [ ] 是否有 Not Now List 中的功能被实现了？
- [ ] 是否有 Must-Have 功能还未实现？
- [ ] 是否有新增的功能不在原始范围内？
- [ ] 功能实现的优先级是否和计划一致？

**检查方法**：
1. 列出 MVP_SCOPE.md 中的 Must-Have 功能
2. 列出 NOT_NOW_LIST.md 中的功能
3. 对比 git log 和文件变化，识别实际实现的功能
4. 标记偏离项

### 4. 技术偏离检查

**对比 PRE_DEV_DECISION.md 和实际代码**：
- [ ] 技术栈是否和决策一致？
- [ ] 是否引入了新的依赖？（检查依赖文件）
- [ ] 架构是否和决策一致？（检查目录结构）
- [ ] 是否使用了决策中明确不用的技术？

**检查方法**：
1. 读取 PRE_DEV_DECISION.md 中的技术栈决策
2. 检查实际使用的技术（从文件扩展名、依赖文件推断）
3. 标记偏离项

### 5. 风险变化检查

对比 RISK_REGISTER.md 和当前状态：
- [ ] 是否有新的风险出现？
- [ ] 原有风险的状态是否需要更新？
- [ ] 是否有风险已经发生？

### 6. 生成偏离报告

创建偏离报告，包含：
- 范围偏离（如果有）
- 技术偏离（如果有）
- 风险变化（如果有）
- 建议的纠正措施

### 7. 与用户确认

向用户展示偏离报告，询问：
- 偏离是有意的还是无意的？
- 如果是有意的，是否需要更新认知文档？
- 如果是无意的，如何纠正？

### 8. 更新认知文档

如果偏离是合理的，更新相应的认知文档：
- 更新 MVP_SCOPE.md（如果范围调整）
- 更新 PRE_DEV_DECISION.md（如果技术调整）
- 更新 RISK_REGISTER.md（如果风险变化）

## 输出

- 偏离报告（文本输出，不创建文件）
- 更新的认知文档（如果需要）

## 质量标准

### ✅ 好的偏离检查
- 识别了所有范围偏离
- 识别了所有技术偏离
- 风险状态是最新的
- 有明确的纠正建议

### ❌ 差的偏离检查
- 忽略了明显的偏离
- 没有检查风险状态
- 没有纠正建议
- 认知文档和代码严重不一致

## 禁止行为

1. ❌ **不要忽略偏离**：即使偏离看起来合理，也要指出
2. ❌ **不要自动接受偏离**：必须和用户确认
3. ❌ **不要忘记更新文档**：偏离如果合理，必须更新认知文档
4. ❌ **不要只检查代码**：也要检查依赖、配置、架构

## 失败模式

警惕这些信号：
- 认知文档和代码严重不一致
- Not Now List 中的功能被实现了
- 引入了大量新依赖
- 风险登记册长期未更新

遇到这些情况，必须停下来重新对齐。

## 示例对话

**用户**：/csp-drift-check

**Assistant**：
```
让我检查开发偏离情况...

[检查代码和认知文档]

📊 偏离检查报告：

✅ 范围检查：
- Must-Have 功能：3/5 已完成
- 未发现 Not Now List 功能被实现

⚠️ 技术偏离：
- 新增依赖：axios（原计划用 fetch）
- 理由：需要更好的错误处理
- 建议：更新 PRE_DEV_DECISION.md

⚠️ 风险变化：
- 风险 "用户切换成本" 状态：待验证 → 验证中
- 新风险：性能问题（大型代码库解析慢）
- 建议：更新 RISK_REGISTER.md

建议行动：
1. 更新 PRE_DEV_DECISION.md，记录 axios 依赖
2. 更新 RISK_REGISTER.md，添加性能风险
3. 制定性能优化计划

需要我帮你更新这些文档吗？
```
