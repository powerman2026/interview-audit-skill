#!/bin/bash
# interview-audit-skill 一键安装脚本
# 支持：Claude Code / Windsurf / Cursor

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   interview-audit-skill 安装脚本                          ║${NC}"
echo -e "${BLUE}║   技术面试官辅助 - 简历核查 + 面试题生成                   ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo

usage() {
    cat <<EOF
用法: $0 [claude|windsurf|cursor|gemini|codex|all|check|uninstall]

  claude      安装到 Claude Code（全局，~/.claude/skills/）
  windsurf    安装到当前项目（\$PWD/.windsurf/workflows/）
  cursor      安装到当前项目（\$PWD/.cursor/rules/）
  gemini      安装到当前项目（\$PWD/.gemini/commands/）
  codex       追加到当前项目的 AGENTS.md（\$PWD/AGENTS.md）
  all         同时安装到 Claude 全局 + 当前项目的 Windsurf/Cursor/Gemini/Codex
  check       只检查环境，不安装
  uninstall   卸载（移除所有安装痕迹）

示例:
  cd ~/your-project
  $0 all              # 在这个项目安装全部

  $0 claude           # 只装到 Claude Code 全局
  $0 gemini           # 只装 Gemini CLI 斜杠命令
  $0 codex            # 只追加到当前项目 AGENTS.md

环境变量:
  INSTALL_MODE=symlink  使用软链接（默认，更新 skill 后立即生效）
  INSTALL_MODE=copy     使用复制（固定版本，更新 skill 不自动生效）
EOF
}

check_env() {
    echo -e "${BLUE}[检查] 运行环境...${NC}"

    # Python
    if command -v python3 >/dev/null 2>&1; then
        echo -e "  ${GREEN}✓${NC} python3: $(python3 --version 2>&1)"
    else
        echo -e "  ${RED}✗${NC} python3 未安装（必需）"
        return 1
    fi

    # gh.py 能跑
    if python3 "$SCRIPT_DIR/gh.py" --check-tokens >/dev/null 2>&1; then
        echo -e "  ${GREEN}✓${NC} gh.py 可执行"
    else
        echo -e "  ${RED}✗${NC} gh.py 无法运行"
        return 1
    fi

    # GitHub API 连通性
    if curl -s --max-time 5 "https://api.github.com/zen" >/dev/null 2>&1; then
        echo -e "  ${GREEN}✓${NC} api.github.com 可访问"
    else
        echo -e "  ${YELLOW}⚠${NC} api.github.com 不可访问（可能需要代理）"
    fi

    echo
}

install_claude() {
    local mode="${INSTALL_MODE:-symlink}"
    local target_base="$HOME/.claude/skills"
    local target="$target_base/interview-audit-skill"

    echo -e "${BLUE}[Claude Code] 安装...${NC}"
    mkdir -p "$target_base"

    if [ -e "$target" ] || [ -L "$target" ]; then
        echo -e "  ${YELLOW}已存在，先清理${NC}"
        rm -rf "$target"
    fi

    if [ "$mode" = "copy" ]; then
        cp -R "$SCRIPT_DIR" "$target"
        echo -e "  ${GREEN}✓${NC} 已复制到: $target"
    else
        ln -s "$SCRIPT_DIR" "$target"
        echo -e "  ${GREEN}✓${NC} 已创建软链接: $target -> $SCRIPT_DIR"
    fi

    echo -e "  用法：在 Claude Code 中发简历/GitHub 链接即可触发"
    echo
}

install_windsurf() {
    local mode="${INSTALL_MODE:-copy}"
    local target_base=".windsurf/workflows"
    local target="$target_base/interview.md"

    echo -e "${BLUE}[Windsurf] 安装到当前项目: $(pwd)${NC}"
    mkdir -p "$target_base"

    if [ -e "$target" ] || [ -L "$target" ]; then
        echo -e "  ${YELLOW}已存在，先清理${NC}"
        rm -f "$target"
    fi

    if [ "$mode" = "symlink" ]; then
        ln -s "$SCRIPT_DIR/.windsurf/workflows/interview.md" "$target"
        echo -e "  ${GREEN}✓${NC} 软链接: $target"
    else
        cp "$SCRIPT_DIR/.windsurf/workflows/interview.md" "$target"
        echo -e "  ${GREEN}✓${NC} 已复制: $target"
    fi

    echo -e "  用法：在这个项目的 Cascade 里输入 ${YELLOW}/interview${NC}"
    echo
}

install_cursor() {
    local mode="${INSTALL_MODE:-copy}"
    local target_base=".cursor/rules"
    local target="$target_base/interview.mdc"

    echo -e "${BLUE}[Cursor] 安装到当前项目: $(pwd)${NC}"
    mkdir -p "$target_base"

    if [ -e "$target" ] || [ -L "$target" ]; then
        echo -e "  ${YELLOW}已存在，先清理${NC}"
        rm -f "$target"
    fi

    if [ "$mode" = "symlink" ]; then
        ln -s "$SCRIPT_DIR/.cursor/rules/interview.mdc" "$target"
        echo -e "  ${GREEN}✓${NC} 软链接: $target"
    else
        cp "$SCRIPT_DIR/.cursor/rules/interview.mdc" "$target"
        echo -e "  ${GREEN}✓${NC} 已复制: $target"
    fi

    echo -e "  用法：直接发简历给 Cursor Chat，Rule 会自动激活"
    echo
}

install_gemini() {
    local mode="${INSTALL_MODE:-copy}"
    local target_base=".gemini/commands"
    local target="$target_base/interview.toml"

    echo -e "${BLUE}[Gemini CLI] 安装到当前项目: $(pwd)${NC}"
    mkdir -p "$target_base"

    if [ -e "$target" ] || [ -L "$target" ]; then
        echo -e "  ${YELLOW}已存在，先清理${NC}"
        rm -f "$target"
    fi

    if [ "$mode" = "symlink" ]; then
        ln -s "$SCRIPT_DIR/.gemini/commands/interview.toml" "$target"
        echo -e "  ${GREEN}✓${NC} 软链接: $target"
    else
        cp "$SCRIPT_DIR/.gemini/commands/interview.toml" "$target"
        echo -e "  ${GREEN}✓${NC} 已复制: $target"
    fi

    echo -e "  用法：在这个项目的 Gemini CLI 里输入 ${YELLOW}/interview${NC}"
    echo
}

install_codex() {
    local source="$SCRIPT_DIR/adapters/codex_AGENTS.md"
    local target="AGENTS.md"
    local marker="BEGIN: interview-audit-skill"

    echo -e "${BLUE}[Codex CLI] 追加到当前项目 AGENTS.md: $(pwd)/$target${NC}"

    if [ -f "$target" ] && grep -q "$marker" "$target" 2>/dev/null; then
        echo -e "  ${YELLOW}⚠${NC} 已存在 interview-audit-skill 段落，跳过"
        echo -e "  如需更新，先手动删除 AGENTS.md 里 BEGIN/END 之间的内容再重跑"
    elif [ -f "$target" ]; then
        echo "" >> "$target"
        cat "$source" >> "$target"
        echo -e "  ${GREEN}✓${NC} 已追加到现有 AGENTS.md"
    else
        cat "$source" > "$target"
        echo -e "  ${GREEN}✓${NC} 已创建 AGENTS.md"
    fi

    echo -e "  用法：在这个项目的 Codex CLI 里发简历即触发"
    echo
}

uninstall() {
    echo -e "${BLUE}[卸载] 清理安装痕迹...${NC}"
    [ -e "$HOME/.claude/skills/interview-audit-skill" ] \
      && rm -rf "$HOME/.claude/skills/interview-audit-skill" \
      && echo -e "  ${GREEN}✓${NC} 已移除 Claude Code 全局安装" \
      || echo -e "  ${YELLOW}~${NC} Claude Code 全局未安装"
    [ -e "./.windsurf/workflows/interview.md" ] \
      && rm -f "./.windsurf/workflows/interview.md" \
      && echo -e "  ${GREEN}✓${NC} 已移除当前项目的 Windsurf workflow" \
      || echo -e "  ${YELLOW}~${NC} 当前项目未安装 Windsurf workflow"
    [ -e "./.cursor/rules/interview.mdc" ] \
      && rm -f "./.cursor/rules/interview.mdc" \
      && echo -e "  ${GREEN}✓${NC} 已移除当前项目的 Cursor rule" \
      || echo -e "  ${YELLOW}~${NC} 当前项目未安装 Cursor rule"
    [ -e "./.gemini/commands/interview.toml" ] \
      && rm -f "./.gemini/commands/interview.toml" \
      && echo -e "  ${GREEN}✓${NC} 已移除当前项目的 Gemini command" \
      || echo -e "  ${YELLOW}~${NC} 当前项目未安装 Gemini command"
    # Codex：只移除我们追加的片段，保留其他内容
    if [ -f "./AGENTS.md" ] && grep -q "BEGIN: interview-audit-skill" "./AGENTS.md"; then
        local tmp=$(mktemp)
        awk '/<!-- BEGIN: interview-audit-skill/,/<!-- END: interview-audit-skill/{next} {print}' "./AGENTS.md" > "$tmp"
        # 同时删除紧邻的空行
        awk 'BEGIN{blank=0} /^$/{blank++; next} {if(blank>0 && NR>1) print ""; blank=0; print}' "$tmp" > "./AGENTS.md"
        rm -f "$tmp"
        echo -e "  ${GREEN}✓${NC} 已从 AGENTS.md 移除 interview-audit-skill 片段"
    else
        echo -e "  ${YELLOW}~${NC} 当前项目 AGENTS.md 未包含 interview-audit-skill"
    fi
}

main() {
    local cmd="${1:-}"
    case "$cmd" in
        claude)
            check_env && install_claude
            ;;
        windsurf)
            check_env && install_windsurf
            ;;
        cursor)
            check_env && install_cursor
            ;;
        gemini)
            check_env && install_gemini
            ;;
        codex)
            check_env && install_codex
            ;;
        all)
            check_env && install_claude && install_windsurf && install_cursor && install_gemini && install_codex
            ;;
        check)
            check_env
            ;;
        uninstall)
            uninstall
            ;;
        ""|"-h"|"--help")
            usage
            ;;
        *)
            echo -e "${RED}未知命令: $cmd${NC}"
            usage
            exit 1
            ;;
    esac

    echo -e "${GREEN}✓ 完成${NC}"
}

main "$@"
