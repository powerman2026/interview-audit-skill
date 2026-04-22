---
description: 技术面试官辅助 — 输入简历/GitHub 链接，自动核查真实度并生成面试追问题
---

# /interview — 技术面试官辅助 Skill

当用户运行 `/interview` 或直接粘贴简历/GitHub 链接要求核查时，按以下流程执行：

## Step 1：读取 SOP

```
read_file /Users/rongjiale/fuye/mianshi_skill/SKILL.md
```

完整的核查标准、评分规则、报告模板全在这个文件里。

## Step 2：读取报告模板

```
read_file /Users/rongjiale/fuye/mianshi_skill/templates/report_template.md
read_file /Users/rongjiale/fuye/mianshi_skill/templates/questions_library.md
```

## Step 3：按 SOP 执行 Phase 1~6

- **Phase 1**: 从用户输入提取简历信息（项目、GitHub、博客）
  - **⚡ 关键：Phase 1.2 工作经历加权分析** —— 识别最新/最长的工作经历，定为"核查重点段"
- **Phase 2**: 对每个 GitHub 链接执行硬核查（`gh.py`）
- **Phase 3**: 对每个博客链接执行内容核查（`mcp4_fetch` 或 `curl -sL`）
- **Phase 4**: 交叉验证 + 打分（🟢🟡🔴⚫）
- **Phase 5**: 按题库生成 P0/P1/P2 追问题
  - **⚡ 关键：至少 70% 追问题围绕"核查重点段"**
  - **必问**："你在 XX 公司遇到的最头疼问题？" + "如果让你再做一次 YY 项目，你会改什么？"
- **Phase 6**: 按模板生成 Markdown 报告（含 M1.5 工作经历加权表）

## Step 4：保存报告

```
write_to_file ./面试报告_<候选人>_<YYYYMMDD>.md
```

## Step 5：总结输出

在对话里告诉用户：
- 报告保存路径
- 综合结论（✅/⚠️/❌）
- 3 个最关键的追问题

## 关键技术命令

**GitHub API（必用 gh.py，它会自动 token 轮询 + 摘要）：**
```bash
python3 /Users/rongjiale/fuye/mianshi_skill/gh.py repos/<OWNER>/<REPO>
python3 /Users/rongjiale/fuye/mianshi_skill/gh.py "repos/<OWNER>/<REPO>/contributors?per_page=20" --summary
python3 /Users/rongjiale/fuye/mianshi_skill/gh.py "repos/<OWNER>/<REPO>/commits?per_page=30" --summary
python3 /Users/rongjiale/fuye/mianshi_skill/gh.py "users/<USERNAME>/repos?per_page=100&sort=updated"
python3 /Users/rongjiale/fuye/mianshi_skill/gh.py users/<USERNAME>
# 遇到 403 时：
python3 /Users/rongjiale/fuye/mianshi_skill/gh.py --check-tokens
```

**避雷：**
- `mcp4_fetch` 访问 github.com 或 api.github.com 会被 robots.txt 拦截，**必须走 gh.py**
- 博客链接可以优先尝试 `mcp4_fetch`，失败再 `curl -sL`
- 匿名速率限制 60 次/小时耗尽时，提示用户去 https://github.com/settings/tokens 生成 token 加到 `tokens.json`

## 示例

完整 demo：`/Users/rongjiale/fuye/mianshi_skill/examples/demo_report_mock_candidate.md`
