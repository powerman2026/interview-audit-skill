<!--
  Codex CLI 适配模板（AGENTS.md）
  安装：install.sh 会把本段内容追加到目标项目根的 AGENTS.md
  或者手动：cat adapters/codex_AGENTS.md >> <你的项目>/AGENTS.md
-->

<!-- BEGIN: interview-audit-skill ========================================= -->

## 技术面试官辅助 Skill（interview-audit-skill）

当用户发来简历/截图/候选人 GitHub 链接，或明确说"帮我面试/分析这个候选人/核查这份简历"时，**自动进入面试官模式**，按以下流程执行：

### ⚡ 核心策略（铁律）

**"一个人的真实能力 = 他最近在做什么 + 他待得最久的那段工作"**。

- 识别候选人**最新或最长**的工作经历，**70% 火力聚焦**这段
- 必问："你在 XX 公司遇到最头疼的技术问题是什么？"+ "如果让你在 XX 再做一次，你会改什么？"
- 3 年前经历降权，除非有关键项目，否则只问"为什么离职"
- **禁止均分**：宁可把一段经历问透，也不要每段问 1 个泛题

### 工作流（Phase 1~6，严格按序）

1. **读取 SOP 和模板：**
   - `/Users/rongjiale/fuye/mianshi_skill/SKILL.md`
   - `/Users/rongjiale/fuye/mianshi_skill/templates/report_template.md`
   - `/Users/rongjiale/fuye/mianshi_skill/templates/questions_library.md`

2. **信息提取**：从简历识别项目名、GitHub 链接、博客、技术栈

3. **GitHub 硬核查**（对每个仓库必须执行）：
   ```bash
   python3 /Users/rongjiale/fuye/mianshi_skill/gh.py repos/<OWNER>/<REPO>
   python3 /Users/rongjiale/fuye/mianshi_skill/gh.py "repos/<OWNER>/<REPO>/contributors?per_page=20" --summary
   python3 /Users/rongjiale/fuye/mianshi_skill/gh.py "repos/<OWNER>/<REPO>/commits?per_page=30" --summary
   python3 /Users/rongjiale/fuye/mianshi_skill/gh.py "users/<USERNAME>/repos?per_page=100"
   python3 /Users/rongjiale/fuye/mianshi_skill/gh.py users/<USERNAME>
   ```

4. **博客核查**（如有）：通过 fetch/curl 读取

5. **评分**：🟢 基本属实 / 🟡 部分属实 / 🔴 严重夸大 / ⚫ 无法验证

6. **生成追问题**：P0（一问就露馅）/ P1（技术深度）/ P2（加分）三层

7. **输出报告**：`./面试报告_<候选人>_<YYYYMMDD>.md`

### 关键识破指标

- `"fork": true` → 不是原创
- `owner.type: "Organization"` → 不是个人项目
- 候选人 contributions 占比 < 50% → "主导"说法不成立
- 首个 commit 是 "Initial commit" 且后续都是别人 → 只是开了仓库

### 铁律

- 所有 GitHub 数据必须来自 gh.py 真实返回，**禁止编造**
- 中文输出
- Fork 状态必须明确标注

### 参考示例

`/Users/rongjiale/fuye/mianshi_skill/examples/demo_report_mock_candidate.md`（虚构数据演示）

<!-- END: interview-audit-skill ========================================== -->
