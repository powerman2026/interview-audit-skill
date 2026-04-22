---
name: interview-audit
description: 技术面试官辅助 skill。输入候选人简历（文字/截图/链接）和 GitHub/博客，自动核查真实度、生成追问题、输出 Markdown 面试报告。触发关键词："帮我面试"、"分析简历"、"核查候选人"、"看看这个人"。
allowed_tools:
  - run_command
  - read_file
  - write_to_file
  - mcp4_fetch
  - search_web
---

# 技术面试官辅助（Claude Code Skill 入口）

完整 SOP 见主文档：`../../SKILL.md`

## 快速触发

当用户发简历/候选人链接/明确要求核查时，按以下流程执行：

1. **读取主 SOP**：`read_file("/Users/rongjiale/fuye/mianshi_skill/SKILL.md")`（或本目录的相对路径 `../../SKILL.md`）
2. **读取报告模板**：`read_file("/Users/rongjiale/fuye/mianshi_skill/templates/report_template.md")`
3. **按 SOP 的 Phase 1~6 执行**：信息提取 → GitHub 硬核查 → 博客核查 → 评分 → 生成题目 → 输出报告
4. **报告保存到当前工作目录**：`./面试报告_<候选人>_<YYYYMMDD>.md`

## 核心命令速查（用 gh.py，不要直接 curl）

```bash
# 仓库元数据
python3 /Users/rongjiale/fuye/mianshi_skill/gh.py repos/<OWNER>/<REPO>

# 贡献者分布（识破"主导"造假的关键）
python3 /Users/rongjiale/fuye/mianshi_skill/gh.py "repos/<OWNER>/<REPO>/contributors?per_page=20" --summary

# 最近 commits（看实际主力作者 + 分布表）
python3 /Users/rongjiale/fuye/mianshi_skill/gh.py "repos/<OWNER>/<REPO>/commits?per_page=30" --summary

# 候选人全量仓库画像（fork/orig 自动标记）
python3 /Users/rongjiale/fuye/mianshi_skill/gh.py "users/<USERNAME>/repos?per_page=100&sort=updated"

# 候选人基本信息
python3 /Users/rongjiale/fuye/mianshi_skill/gh.py users/<USERNAME>

# 检查 token 有效性
python3 /Users/rongjiale/fuye/mianshi_skill/gh.py --check-tokens
```

**优势：** `gh.py` 会自动处理 token 轮询（读 `tokens.json`）、速率限制（403/429 自动换 token）、摘要输出（比 raw JSON 省 token）。

## 输出必须包含的模块

参考 `../../templates/report_template.md`，**最低要求**模块：

- M1 一句话画像
- M2 真实度评分表
- M3 硬数据核查表
- M4 简历说法 vs 实际
- M5 🚩 红旗清单
- M6 ✅ 绿旗清单
- M7 ❓ 必问追问题（P0/P1/P2）
- M8 🧠 技术深度题
- M10 🎯 综合结论 & 录用建议

## 参考示例

完整示例报告：`../../examples/demo_report_mock_candidate.md`（虚构数据演示）

---

**铁律：** 所有 GitHub 数据必须来自 `gh.py` 真实返回，博客数据走 `mcp4_fetch`/`curl`。禁止编造任何 commit 数、stars、贡献占比。
