# 🎯 interview-audit-skill · 技术面试官辅助

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-compatible-8a2be2)](https://claude.com/product/claude-code)
[![Windsurf](https://img.shields.io/badge/Windsurf-compatible-0fbf4f)](https://codeium.com/windsurf)
[![Cursor](https://img.shields.io/badge/Cursor-compatible-000000)](https://cursor.sh)
[![Gemini CLI](https://img.shields.io/badge/Gemini%20CLI-compatible-4285f4)](https://github.com/google/generative-ai-cli)
[![Codex CLI](https://img.shields.io/badge/Codex%20CLI-compatible-10a37f)](https://github.com/openai/codex)

> 给**非资深面试官**用的"简历背调助手"。发张简历截图给 AI，自动帮你核查真实度 + 生成追问题。
>
> **核心能力：** 识破简历水分（基于 GitHub 硬数据）+ 生成 P0/P1/P2 三层面试追问题 + 输出标准化 Markdown 报告。

## ⚡ 一键安装

```bash
git clone https://github.com/powerman2026/interview-audit-skill.git
cd interview-audit-skill

# 装到所有 IDE（Claude 全局 + 当前项目的 Windsurf/Cursor/Gemini/Codex）
./install.sh all

# 或单独装到某一个
./install.sh claude        # Claude Code（全局）
./install.sh windsurf      # Windsurf（当前项目）
./install.sh cursor        # Cursor（当前项目）
./install.sh gemini        # Gemini CLI（当前项目，/interview 命令）
./install.sh codex         # Codex CLI（追加到当前项目 AGENTS.md）
./install.sh check         # 只检查环境
./install.sh uninstall     # 卸载
```

装完后直接在 AI 对话里发简历截图 / GitHub 链接，就会自动触发。

---

## 🎯 这个 Skill 能做什么

1. **识破简历水分** — 自动核查 GitHub 仓库的 commit 归属、fork 状态、贡献占比，拆穿"主导架构"之类的夸大
2. **生成针对性追问题** — 基于每个项目的实际情况定制 P0/P1/P2 三层问题，一问就见深浅
3. **给录用建议** — 明确输出 ✅/⚠️/❌，附带面试策略和时间分配
4. **输出 Markdown 报告** — 自动保存到当前目录，便于归档

---

## � 目录结构

```
mianshi_skill/
├── SKILL.md                          # ⭐ 核心 SOP（AI 执行指南）
├── README.md                         # 本文件
├── gh.py                             # GitHub API 轮询客户端（token 自动轮转）
├── tokens.json                       # GitHub Personal Access Tokens（已 gitignore）
├── .gitignore                        # 屏蔽 tokens.json 和生成的报告
├── templates/
│   ├── report_template.md            # 报告输出模板
│   └── questions_library.md          # 技术追问题库（按技术栈分类）
├── examples/
│   └── demo_report_mock_candidate.md  # 虚构候选人 Demo 报告（开箱即用参考）
├── .claude/skills/interview.md       # Claude Code skill 入口
├── .windsurf/workflows/interview.md  # Windsurf 斜杠命令入口
├── .cursor/rules/interview.mdc       # Cursor Rule 入口
├── .gemini/commands/interview.toml   # Gemini CLI 斜杠命令入口
└── adapters/codex_AGENTS.md          # Codex CLI 追加模板（装到 AGENTS.md）
```

---

## 🚀 五种 IDE 支持

`install.sh` 会根据你选的目标自动处理：

| IDE | 安装位置 | 触发方式 |
|-----|---------|---------|
| **Claude Code** | `~/.claude/skills/interview-audit-skill`（软链） | 全局，任何对话发简历即触发 |
| **Windsurf** | `<当前项目>/.windsurf/workflows/interview.md` | 在该项目 Cascade 里输入 `/interview` 或直接发简历 |
| **Cursor** | `<当前项目>/.cursor/rules/interview.mdc` | Rule 自动激活，发简历即触发 |
| **Gemini CLI** | `<当前项目>/.gemini/commands/interview.toml` | 在该项目 Gemini CLI 里输入 `/interview` |
| **Codex CLI** | `<当前项目>/AGENTS.md`（追加段落） | 直接发简历即触发（Codex 会读 AGENTS.md） |

> **注：** Claude Code 是全局安装（一次装到处能用）；Windsurf/Cursor/Gemini/Codex 是 per-project 安装（到每个需要的项目里跑一次 `./install.sh`）。

### 其他通用方式

**任何支持长上下文的 AI 客户端：** 直接把 `SKILL.md` 内容作为 System Prompt 或首轮消息粘贴，之后发简历即可。

---

## 💬 怎么使用（对话示例）

### 场景 A：粘贴简历文字

> **你：**
> ```
> 帮我面试这个人：
> 张三，某某大学毕业，主导 XX 项目 github.com/xxx/xxx
> 做过 Elasticsearch CDC 插件 github.com/xxx/es-cdc
> 博客 zhangsan.blog
> ```

> **AI：**
> 好的，开始核查。识别到 2 个 GitHub 仓库 + 1 个博客。
> 
> 【Phase 2: GitHub 核查】
> - xxx/xxx: 仓库类型=组织，候选人贡献占比 15%（3/20 commits）... 🔴
> - xxx/es-cdc: 独立实现，10 commit，最后活跃 2024-xx-xx... 🟡
> 
> 【Phase 3: 博客核查】
> - zhangsan.blog: 最后更新 2023-xx，原创技术文 5 篇
> 
> 【正在生成报告...】
> 
> 报告已保存到：`./面试报告_张三_20260422.md`
> 
> **核心结论：存疑 ⚠️**，建议面试重点追问 RatuDB 的实际分工。

### 场景 B：只给 GitHub 账号

> **你：** 核查一下 github.com/someone 这个人

> **AI：** 开始扫描 `someone` 的所有公开仓库...（自动拉 API → 分析 → 输出报告）

### 场景 C：简历截图

> **你：** [贴一张简历截图] 帮我分析

> **AI：** 识别到简历里提到 3 个项目、1 个 GitHub 账号、xx 年工作经验...（先 OCR / 视觉识别，再进入核查流程）

### 场景 D：补充岗位要求

> **你：** 这个人是应聘 Go 后端 + 分布式岗，重点看他分布式深度

> **AI：** 收到，会重点针对分布式相关项目做深挖，并从题库选分布式一致性、Raft、Kafka 等深度题。

---

## 🎨 输出报告长什么样

打开 `examples/demo_report_mock_candidate.md` 看完整示例（完全虚构数据）。核心结构：

1. **一句话画像** — 30 字总结
2. **真实度评分表** — 🟢🟡🔴⚫ 逐项目
3. **硬数据核查表** — commit 数、贡献占比、stars、fork 状态
4. **简历说法 vs 实际** — 原文引用 + 数据打脸
5. **🚩 红旗清单** — 造假/夸大信号
6. **✅ 绿旗清单** — 真实亮点
7. **❓ 必问追问题** — P0/P1/P2 三层，带判定标准
8. **🧠 技术深度题** — 按技术栈
9. **🎭 陷阱题** — 硬数据追问
10. **🎯 综合结论** — ✅/⚠️/❌ + 面试策略

---

## ⚙️ 前置要求

### 必需

- 任何支持 Markdown Skill / Rule 的 AI IDE（Claude Code / Windsurf / Cursor 等）
- Python 3.7+（macOS / 大多数 Linux 自带）
- 网络能访问 `api.github.com`

### 可选（能突破速率限制）

把 GitHub Personal Access Token 加到 `tokens.json`：

```json
{
  "tokens": [
    "ghp_你的第一个token",
    "ghp_你的第二个token"
  ]
}
```

**Token 获取：** https://github.com/settings/tokens → Generate new token → 勾选 `public_repo`

**无 token 也能用** —— `gh.py` 默认匿名模式，60 次/小时，**单次面试够用**（一般耗 5~15 次）。

---

## 🛠️ 核心工具：`gh.py`

所有 GitHub API 调用都走 `gh.py`，自动处理 token 轮询、速率限制、摘要输出。

```bash
# 查仓库
python3 gh.py repos/xxx/yyy

# 查贡献者分布（识破"主导"造假的关键）
python3 gh.py "repos/xxx/yyy/contributors?per_page=20" --summary

# 查 commit 历史 + 作者分布表
python3 gh.py "repos/xxx/yyy/commits?per_page=30" --summary

# 查用户
python3 gh.py users/xxx

# 查用户所有仓库（自动标注 FORK/orig）
python3 gh.py "users/xxx/repos?per_page=100"

# 验证 token 有效性
python3 gh.py --check-tokens

# 原始 JSON
python3 gh.py repos/xxx/yyy --raw
```

---

## 🧪 快速测试

### 测试 1：gh.py 是否能跑

```bash
python3 /Users/rongjiale/fuye/mianshi_skill/gh.py users/octocat
```

应该输出类似：

```
# HTTP 200 via anonymous
# RateLimit: 59/60
User: octocat
  name:       The Octocat
  bio:        None
  company:    @github
  public_repos: 8
  followers:  19000+
  ...
```

> 提示：`octocat` 是 GitHub 官方演示账号，用它验证 `gh.py` 最安全。实际核查候选人时把 `octocat` 换成候选人的 username 即可。

### 测试 2：让 AI 跑完整流程

> **你：** 按照 `/Users/rongjiale/fuye/mianshi_skill/SKILL.md` 的流程核查 `github.com/<候选人账号>` 这个人

应该输出一份类似 `examples/demo_report_mock_candidate.md` 的报告（保存到当前目录）。

---

## 🔧 常见问题

### Q1：API 返回 403 速率限制怎么办？

A：有三个选择：
1. **等 1 小时** —— 匿名配额每小时重置
2. **加 token** —— 把新 token 加到 `tokens.json` 的 `tokens` 数组里，再 `python3 gh.py --check-tokens` 验证
3. **多个 token 轮询** —— `gh.py` 会自动用所有 valid token 轮询，每个 token 独立 5000/h 配额

### Q2：简历里的项目没 GitHub 链接能用吗？

A：能用但效果打折。SKILL.md 会把这类项目标为 ⚫ 无法验证，并建议面试现场追问。

### Q3：可以核查 GitLab / Gitee 仓库吗？

A：当前 SKILL.md 只写了 GitHub 的 API 调用。需要 GitLab / Gitee 的话，可以在 SKILL.md 的 Phase 2 里增加对应的 curl 命令。这个 skill 的设计是**可扩展的**，随时加一段就行。

### Q4：非技术岗（产品/运营）能用吗？

A：不建议。这个 skill 专门针对技术岗（靠 GitHub 数据证伪）。非技术岗需要另写。

### Q5：会不会误判真正的高手？

A：有可能，所以报告里的 ⚫ 无法验证 不扣分。另外：
- 部分真高手确实不在 GitHub 上混（做闭源商业、做学术）
- 部分高手用化名/小号
- 所以最终**以面试表现为准**，报告只是背调参考

### Q6：输出的报告保存在哪？

A：默认保存在**对话当前工作目录**的 `./面试报告_<候选人>_<YYYYMMDD>.md`。如果想改，让 AI 保存到指定路径即可。

---

## 📋 路线图（可选增强）

- [ ] 加 LinkedIn 核查
- [ ] 加 Apache / CNCF Committer 核查  
- [ ] 加公司工商信息核查
- [ ] 支持 PDF 简历直接解析（pdfplumber）
- [ ] 支持生成面试录播后的回看分析

---

## 📝 如何定制

- **改报告模块**：编辑 `templates/report_template.md`
- **加技术栈题目**：编辑 `templates/questions_library.md`
- **改核查流程**：编辑 `SKILL.md` 的 Phase 2
- **改评分标准**：编辑 `SKILL.md` 的 Phase 4

---

## 🙏 设计理念

本 skill 的核心哲学：**硬数据 + AI 分析 = 识破水分**。

- **硬数据**由 `api.github.com` 提供（客观、不可伪造）
- **AI 分析**负责交叉验证、模式识别、生成追问题
- **最终决策权**在你手里

## 🤝 贡献

欢迎提 Issue / PR：

- 🐛 发现 bug / 误判案例
- 📚 补充某个技术栈的追问题库
- 🌍 加 GitLab / Gitee / LinkedIn 等数据源
- 🎨 报告模板优化

## 📜 License

MIT © 2026 [@powerman2026](https://github.com/powerman2026)

## ⚠️ 免责声明

- 本 skill 的判定仅为**面试辅助**，不构成最终用人决策依据
- 分析基于 GitHub 公开数据，可能存在误判，**以面试实际表现为准**
- 使用本 skill 分析他人简历时，请遵守当地法律法规和职业道德
- 示例报告（`examples/demo_report_mock_candidate.md`）为**完全虚构数据**，与任何真实人员无关

---

<p align="center">
  Made with ❤️ for non-expert interviewers who don't have time to read resumes carefully.
</p>
