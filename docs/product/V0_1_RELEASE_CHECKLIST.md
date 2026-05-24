# V0.1.0 Release Checklist / v0.1.0 发布检查清单

**版本**：v0.1.0  
**检查日期**：2026-05-24

---

## 1. 版本号

- **版本**：v0.1.0
- **类型**：首次正式发布（Initial Agent Kit Release）
- **Git Tag**：`v0.1`

---

## 2. 四选一结论

基于 v0.3 迁移测试（3 个真实场景，100% 决策改变率）：

**✅ Proceed — 发布 v0.1.0**

理由：
- 核心功能验证通过
- 100% 的测试项目发生实际决策改变
- Fast Mode 平均 10 分钟完成（目标 10-15 分钟）
- 无 P0 阻塞问题

---

## 3. P0 状态

**✅ 无 P0 级别阻塞问题**

---

## 4. 能力清单

| # | 能力 | 状态 | 验证方式 |
|---|------|------|----------|
| 1 | `/csp` 统一入口 | ✅ | `.claude/skills/csp/SKILL.md` 存在（533 行） |
| 2 | Fast Mode（默认，10-15 分钟） | ✅ | v0.3 迁移测试验证 |
| 3 | Full Mode（30-40 分钟） | ✅ | SKILL.md 包含完整流程 |
| 4 | Drift Check | ✅ | v0.3 测试项目 3 验证 |
| 5 | Status / Resume | ✅ | SKILL.md 包含流程定义 |
| 6 | 所有 Skills 手动调用 | ✅ | 6 个 Skills 均含 `disable-model-invocation: true` |
| 7 | 4 个 Subagents | ✅ | `.claude/agents/` 下 4 个文件 |
| 8 | 8 个认知文档模板 | ✅ | `docs/cognitive/` 下 8 个模板 |
| 9 | 初始化脚本 | ✅ | `scripts/init-cognitive-docs.sh` |
| 10 | README 快速上手 | ✅ | `/csp` 作为主入口 |

---

## 5. 测试清单

| # | 测试项目 | 类型 | 结果 | 时间 | 决策改变 |
|---|----------|------|------|------|----------|
| 1 | AI 学习资料沉淀 CLI | 完整流程 | ✅ Validate First | 12 分钟 | 是（砍 6 功能） |
| 2 | 月度目标验收 Agent Kit | 完整流程 | ✅ Refine Scope | 10 分钟 | 是（砍 5 功能） |
| 3 | Math Quest Lab | 偏离检查 | ✅ 停止新增 | 8 分钟 | 是（砍 6 功能） |

**总计避免无效开发**：4-5 周

---

## 6. 已知问题

### P1（v0.1.1 修复）

| # | 问题 | 影响 | 工作量 |
|---|------|------|--------|
| 1 | 缺少"成本敏感项目"特殊提示 | 用户可能忽略成本风险 | 0.5 天 |
| 2 | README 缺少"Validate First"场景说明 | 用户不理解何时应先验证 | 0.5 天 |
| 3 | 缺少更多示例项目 | 用户不知如何应用到不同项目 | 1 天 |

### P2（可选修复）

| # | 问题 | 影响 | 工作量 |
|---|------|------|--------|
| 1 | Fast/Full Mode 共用模板 | 用户不清楚 Fast Mode 填写字段 | 1 天 |
| 2 | 初始化脚本未做跨平台测试 | 部分用户可能无法初始化 | 0.5 天 |
| 3 | NOT_NOW_LIST 分类过细 | 填写负担略大 | 0.5 天 |

---

## 7. Backlog

详见 [ROADMAP.md](ROADMAP.md) 中的 "V0.1.1 Backlog" 章节。

---

## 8. Git 发布命令

```bash
# 确认工作区干净
git status

# 创建 tag
git tag -a v0.1 -m "Release v0.1.0: Initial Agent Kit Release - unified /csp entrypoint, Fast/Full Mode, 5 stage Skills, 4 Subagents"

# 推送 tag
git push origin v0.1

# 验证 tag
git tag -l "v0.1"
```

---

## 检查结果

| 检查项 | 状态 |
|--------|------|
| 版本号确认 | ✅ |
| 四选一结论 | ✅ Proceed |
| P0 状态 | ✅ 无 P0 |
| 能力清单（10/10） | ✅ |
| 测试清单（3/3 通过） | ✅ |
| 已知问题已记录 | ✅ |
| Backlog 已记录 | ✅ |
| Git 命令已准备 | ✅ |

**结论：v0.1.0 Ready to Release。**
