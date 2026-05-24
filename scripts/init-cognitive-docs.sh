#!/bin/bash

# Cognitive Sparring Partner - 初始化脚本
# 用于在目标项目中初始化认知文档目录和模板文件

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 打印带颜色的消息
print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_info() {
    echo -e "${YELLOW}ℹ${NC} $1"
}

# 检查是否在 Git 仓库中
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    print_error "当前目录不是 Git 仓库"
    print_info "请在项目根目录运行此脚本"
    exit 1
fi

# 获取项目根目录
PROJECT_ROOT=$(git rev-parse --show-toplevel)
cd "$PROJECT_ROOT"

print_info "项目根目录: $PROJECT_ROOT"

# 创建 docs/cognitive 目录
COGNITIVE_DIR="$PROJECT_ROOT/docs/cognitive"

if [ -d "$COGNITIVE_DIR" ]; then
    print_info "docs/cognitive 目录已存在"
    read -p "是否覆盖现有文件? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        print_info "取消初始化"
        exit 0
    fi
else
    mkdir -p "$COGNITIVE_DIR"
    print_success "创建 docs/cognitive 目录"
fi

# 模板文件列表
TEMPLATES=(
    "README.md"
    "IDEA_CLARIFICATION.template.md"
    "PROJECT_BRIEF.template.md"
    "PRESSURE_TEST.template.md"
    "RISK_REGISTER.template.md"
    "MVP_SCOPE.template.md"
    "NOT_NOW_LIST.template.md"
    "VALIDATION_PLAN.template.md"
    "PRE_DEV_DECISION.template.md"
)

# GitHub Raw URL 前缀
GITHUB_RAW_URL="https://raw.githubusercontent.com/your-repo/cognitive-sparring-partner/main/docs/cognitive"

# 下载模板文件
print_info "下载认知文档模板..."

for template in "${TEMPLATES[@]}"; do
    TARGET_FILE="$COGNITIVE_DIR/$template"
    SOURCE_URL="$GITHUB_RAW_URL/$template"

    # 如果是本地开发，从本地复制
    if [ -d "/path/to/cognitive-sparring-partner" ]; then
        LOCAL_SOURCE="/path/to/cognitive-sparring-partner/docs/cognitive/$template"
        if [ -f "$LOCAL_SOURCE" ]; then
            cp "$LOCAL_SOURCE" "$TARGET_FILE"
            print_success "复制 $template"
            continue
        fi
    fi

    # 从 GitHub 下载
    if command -v curl &> /dev/null; then
        if curl -sSL "$SOURCE_URL" -o "$TARGET_FILE" 2>/dev/null; then
            print_success "下载 $template"
        else
            print_error "下载 $template 失败"
        fi
    elif command -v wget &> /dev/null; then
        if wget -q "$SOURCE_URL" -O "$TARGET_FILE" 2>/dev/null; then
            print_success "下载 $template"
        else
            print_error "下载 $template 失败"
        fi
    else
        print_error "需要 curl 或 wget 来下载模板"
        exit 1
    fi
done

# 创建 .gitignore（如果不存在）
GITIGNORE="$PROJECT_ROOT/.gitignore"
if [ ! -f "$GITIGNORE" ]; then
    touch "$GITIGNORE"
    print_success "创建 .gitignore"
fi

# 确保认知文档被 Git 跟踪
if ! grep -q "docs/cognitive" "$GITIGNORE"; then
    echo "" >> "$GITIGNORE"
    echo "# Cognitive Sparring Partner - 认知文档应该被跟踪" >> "$GITIGNORE"
    echo "# docs/cognitive/" >> "$GITIGNORE"
    print_success "更新 .gitignore"
fi

# 完成
echo ""
print_success "认知文档初始化完成！"
echo ""
print_info "下一步："
echo "  1. 运行 /csp-clarify 开始澄清你的想法"
echo "  2. 或者手动填写 docs/cognitive/IDEA_CLARIFICATION.template.md"
echo ""
print_info "认知准备流程："
echo "  想法澄清 → 压力测试 → MVP 收敛 → 前置决策 → 开始开发"
echo ""
print_info "可用的 Skills："
echo "  /csp-clarify          - 澄清模糊想法"
echo "  /csp-pressure-test    - 压力测试假设"
echo "  /csp-mvp-gate         - MVP 范围收敛"
echo "  /csp-predev-decision  - 前置关键决策"
echo "  /csp-drift-check      - 检查开发偏离"
echo ""
