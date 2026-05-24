# Usage Scope and Controls / 使用范围与控制

**版本**：v0.1  
**更新日期**：2026-05-24

---

## 一、安装范围

### 1.1 安装位置

Cognitive Sparring Partner 是一个 **Claude Code Agent Kit**，安装在用户的本地文件系统中。

**推荐安装方式**：

```bash
# 方式 1：克隆到本地（推荐）
git clone https://github.com/your-repo/cognitive-sparring-partner.git
cd cognitive-sparring-partner

# 方式 2：在目标项目中初始化认知文档
cd your-ai-coding-project
bash <(curl -s https://raw.githubusercontent.com/your-repo/cognitive-sparring-partner/main/scripts/init-cognitive-docs.sh)
```

### 1.2 文件结构

安装后的文件结构：

```
cognitive-sparring-partner/
├── .claude/skills/          # Skills（手动调用）
│   ├── csp/                 # 主入口
│   ├── csp-clarify/         # 阶段 Skill
│   ├── csp-pressure-test/   # 阶段 Skill
│   ├── csp-mvp-gate/        # 阶段 Skill
│   ├── csp-predev-decision/ # 阶段 Skill
│   └── csp-drift-check/     # 阶段 Skill
├── docs/cognitive/          # 认知模板
└── scripts/                 # 初始化脚本
```

### 1.3 依赖

- **Claude Code**：需要 Claude Code CLI 或 Desktop App
- **Git**（可选）：用于版本控制认知文档
- **Bash**（可选）：用于运行初始化脚本

---

## 二、调用模式

### 2.1 手动调用（唯一模式）

**所有 Skills 都是手动调用，不会自动触发。**

所有 Skills 的 frontmatter 都包含：

```yaml
disable-model-invocation: true
```

这意味着：
- ✅ 用户必须手动输入 `/csp` 或 `/csp-*` 才会触发
- ❌ Claude 不会自动调用这些 Skills
- ❌ 不会在后台自动运行
- ❌ 不会通过 Hooks 自动触发

### 2.2 调用方式

#### 主入口（推荐）

```
/csp 我想做一个...              # Fast Mode（默认）
/csp fast 我想做一个...         # 明确指定 Fast Mode
/csp full 我想做一个...         # Full Mode
/csp drift 我想给当前项目增加... # 偏离检查
/csp status                     # 查看当前认知文档状态
/csp resume                     # 从中断处继续
```

#### 阶段 Skills（高级用法）

```
/csp-clarify          # 单独澄清阶段
/csp-pressure-test    # 单独压力测试阶段
/csp-mvp-gate         # 单独 MVP 收敛阶段
/csp-predev-decision  # 单独开发前决策阶段
/csp-drift-check      # 单独偏离检查阶段
```

### 2.3 不支持的调用方式

❌ **不支持自动触发**：
- 不会在用户输入某些关键词时自动触发
- 不会在文件变化时自动触发
- 不会在 git commit 时自动触发

❌ **不支持 Hooks**：
- 不会通过 Claude Code Hooks 自动触发
- 不会在特定事件时自动运行

❌ **不支持后台运行**：
- 不会在后台持续监控
- 不会定时自动运行

---

## 三、输出范围

### 3.1 输出位置

所有认知文档输出到：

```
your-ai-coding-project/
└── docs/cognitive/
    ├── PROJECT_BRIEF.md
    ├── PRESSURE_TEST.md
    ├── MVP_SCOPE.md
    ├── PRE_DEV_DECISION.md
    └── DRIFT_CHECK_REPORT.md
```

### 3.2 输出内容

**Fast Mode（默认）**：
- 单文档：50-80 行
- 总流程：10-15 分钟
- 输出文档：4 个核心文档

**Full Mode**：
- 单文档：150-250 行
- 总流程：30-40 分钟
- 输出文档：8 个完整文档

### 3.3 不会输出的内容

❌ **不会生成应用代码**：
- 只生成认知文档，不生成应用代码
- 不会自动进入开发阶段
- 不会自动写代码

❌ **不会生成 Web App**：
- 不会生成 Web 界面
- 不会生成 API 服务
- 不会生成数据库

❌ **不会生成部署配置**：
- 不会生成 Dockerfile
- 不会生成 CI/CD 配置
- 不会生成部署脚本

---

## 四、如何关闭

### 4.1 临时关闭

**不调用即不运行**：

由于所有 Skills 都是手动调用，只要不输入 `/csp` 或 `/csp-*`，就不会运行。

### 4.2 永久关闭

**删除 Skills 目录**：

```bash
# 删除所有 CSP Skills
rm -rf .claude/skills/csp*
```

**或者移动到其他位置**：

```bash
# 移动到备份目录
mkdir -p .claude/skills-backup
mv .claude/skills/csp* .claude/skills-backup/
```

### 4.3 部分关闭

**只保留需要的 Skills**：

```bash
# 只保留主入口，删除阶段 Skills
rm -rf .claude/skills/csp-clarify
rm -rf .claude/skills/csp-pressure-test
rm -rf .claude/skills/csp-mvp-gate
rm -rf .claude/skills/csp-predev-decision
rm -rf .claude/skills/csp-drift-check
```

---

## 五、数据隐私

### 5.1 本地存储

所有认知文档都存储在本地文件系统中，不会上传到任何服务器。

### 5.2 不收集数据

Cognitive Sparring Partner 不收集任何用户数据：
- ❌ 不收集用户输入
- ❌ 不收集认知文档内容
- ❌ 不收集使用统计
- ❌ 不发送任何网络请求

### 5.3 Git 版本控制

认知文档可以纳入 Git 版本控制：

```bash
# 将认知文档纳入版本控制
git add docs/cognitive/
git commit -m "Add cognitive documents"
```

**注意**：如果认知文档包含敏感信息，请不要推送到公开仓库。

---

## 六、使用限制

### 6.1 技术限制

- **依赖 Claude Code**：必须在 Claude Code 环境中使用
- **手动调用**：不支持自动触发
- **本地运行**：不支持远程运行

### 6.2 功能限制

- **只做认知准备**：不生成应用代码
- **不做部署**：不生成部署配置
- **不做监控**：不持续监控项目状态

### 6.3 适用场景限制

✅ **适合**：
- AI Coding 项目
- 个人项目、Side Project
- MVP 验证

❌ **不适合**：
- 大型企业项目
- 纯研究型项目
- 已经开发到一半的项目

---

## 七、四选一决策与 Validate First

### 7.1 决策框架

CSP 流程结束时会给出四选一结论：

- ✅ **Proceed**：继续开发
- ⚠️ **Validate First**：先验证再开发（最常见）
- 🔄 **Refine Scope**：调整范围
- ⏸️ **Pause**：暂停

### 7.2 什么时候会触发 Validate First？

1. 核心假设未经验证（如"用户愿意为此付费"）
2. 涉及付费 API 且成本未调研
3. 目标用户需求来自猜测而非真实反馈
4. 技术可行性未确认（如"LLM 能准确完成此任务"）
5. 市场上已有成熟替代品
6. 依赖第三方服务且未测试
7. 项目规模可能超出预期

### 7.3 Validate First 会输出什么？

1. 需要验证的核心假设列表
2. 每个假设的最低成本验证方式
3. 验证所需时间估算（通常 1-3 天）
4. 验证通过的标准
5. 验证失败后的替代方案

### 7.4 为什么 Validate First 很重要？

- 避免在未验证假设上投入 2-4 周开发时间
- 用最低成本发现项目方向问题
- 让开发决策基于证据而非猜测

---

## 八、常见问题

### Q1：CSP 会自动运行吗？

**不会。** 所有 Skills 都是手动调用，不会自动触发。

### Q2：CSP 会生成应用代码吗？

**不会。** CSP 只生成认知文档，不生成应用代码。

### Q3：CSP 会上传我的数据吗？

**不会。** CSP 不收集任何用户数据，所有文档都存储在本地。

### Q4：如何关闭 CSP？

**不调用即不运行。** 如果想永久关闭，删除 `.claude/skills/csp*` 目录即可。

### Q5：CSP 会影响我的项目吗？

**不会。** CSP 只生成认知文档到 `docs/cognitive/`，不会修改你的应用代码。

### Q6：CSP 支持哪些语言？

**中文和英文。** Skills 内部使用中文，但可以处理英文输入。

### Q7：CSP 需要联网吗？

**不需要。** CSP 完全本地运行，不需要联网（除了初始化脚本需要下载模板）。

---

## 九、更新与维护

### 8.1 更新方式

```bash
# 如果是 git clone 安装
cd cognitive-sparring-partner
git pull origin main

# 如果是脚本安装
bash <(curl -s https://raw.githubusercontent.com/your-repo/cognitive-sparring-partner/main/scripts/init-cognitive-docs.sh)
```

### 8.2 版本检查

查看当前版本：

```bash
cat .claude/skills/csp/SKILL.md | head -n 10
```

### 8.3 卸载

```bash
# 删除 Skills
rm -rf .claude/skills/csp*

# 删除认知文档（可选）
rm -rf docs/cognitive/
```

---

## 总结

Cognitive Sparring Partner 是一个：
- ✅ **手动调用**的 Claude Code Agent Kit
- ✅ **本地运行**，不上传数据
- ✅ **只生成认知文档**，不生成应用代码
- ✅ **不自动触发**，不后台运行
- ✅ **易于关闭**，删除目录即可

如果你想关闭 CSP，只需不调用即可。如果想永久关闭，删除 `.claude/skills/csp*` 目录即可。
