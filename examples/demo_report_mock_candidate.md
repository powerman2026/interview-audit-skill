# Demo 报告 — 虚构候选人 Alex Wang

> ⚠️ **本报告为完全虚构数据，用于演示 `interview-audit-skill` 的工作方式。**
> 所有候选人姓名、GitHub 账号、项目、公司名、Commit 数据均为编造，与任何真实人员无关。
>
> 报告生成时间：2026-04-22 10:00
> 目标岗位：高级后端工程师（Go + 消息队列）
> 报告生成：技术面试官辅助 Skill

---

## 📌 M1. 一句话画像

简历写"主导消息队列 + 高性能 ORM + RocketMQ 贡献者"，实际 GitHub 数据显示 2 个项目是 fork 或挂名、1 个是小规模 POC、1 个无法验证，**典型蹭大厂项目 + 包装个人玩具**的简历套路。

**重点核查段：** **fake-tech 公司（2024.01-至今，2.3 年）** —— 最新 + 简历篇幅最重，70% 面试火力聚焦此段。

---

## 🎯 M1.5 工作经历加权表

> **核心策略**：最新的工作反映当前能力，最长的工作反映核心能力。聚焦这两段，不要平均分散火力。

| # | 公司 | 起止时间 | 时长 | 职位 | 权重 | 核查重点 |
|---|------|---------|------|------|------|---------|
| 1 | **fake-tech（虚构）** | 2024.01 - 至今 | 2.3 年 | 高级后端工程师 | ⭐⭐⭐ | **最新**，openmq-x 核心战场 |
| 2 | some-mid-company | 2021.06 - 2023.12 | 2.5 年 | 后端工程师 | ⭐⭐ | 中等权重，简历描述较少 |
| 3 | 早期创业公司 | 2019.03 - 2021.05 | 2.2 年 | 全栈工程师 | ⭐ | 降权，仅问"为什么离开" |

**加权模式判定：**

- [x] **A 情况：最新 = 最长**（最新段是最长段的候选，且简历篇幅占 60%）→ **火力全集中在 fake-tech**
- [ ] B 情况
- [ ] C 情况

**深挖目标（从加权最高段选 1-2 个项目）：**

1. **openmq-x** —— 简历篇幅最多，自称"主导架构"，但 GitHub 核查贡献 1.07%。⬅️ 最优先
2. **kafka-connect-custom** —— 也在最新段产出，但是 fork 仓库，戳穿成本低

---

## 📊 M2. 真实度评分表

| # | 项目/经历 | 简历说法（节选） | 实际数据 | 评分 |
|---|----------|----------------|---------|------|
| 1 | **fake-tech/openmq-x** | "主导下一代消息队列的架构设计与核心开发，支持事务消息、秒级百万 TPS" | 仓库归属 fake-tech 组织，候选人只有 2 个 commit（Initial + README 修改），核心作者另有其人 | 🔴 |
| 2 | **alex/gorm-plus** | "开源 ORM 性能增强库，相比原生 GORM 提升 3 倍" | 独立原创，48 commits 全本人；但无 benchmark 数据、未接入任何项目、star 5 | 🟡 |
| 3 | **alex/kafka-connect-custom** | "独立开发 Kafka Connector，支持 MySQL CDC" | `"fork": true`，是 apache/kafka 的 fork，只改了 3 行 README | 🔴 |
| 4 | **apache/rocketmq（Go SDK 贡献）** | "RocketMQ Go SDK 核心贡献者" | 已查 contributors，无 `alex` 用户名；可能是私仓/他人仓库 | ⚫ |

**评分说明：** 🟢 基本属实 / 🟡 部分属实但拔高 / 🔴 严重夸大 / ⚫ 无法验证

---

## 🔍 M3. 硬数据核查表

### 项目 1：fake-tech/openmq-x

| 指标 | 数值 | 说明 |
|------|------|------|
| 仓库类型 | 原创 | `fork: false` |
| 仓库归属 | **组织**（fake-tech） | `owner.type = Organization`，非个人 |
| 创建时间 | 2024-03-10 | |
| 最后活跃 | 2025-11-20 | 仍在维护 |
| 总 commit 数 | 187 | |
| **候选人贡献** | **2 commits（1.07%）** | **只有 Initial commit + 一次 README typo 修复** |
| 实际主力作者 | `zhangwei_tech`（占 82%）+ `liu_backend`（占 12%） | 候选人不是 Top 3 之一 |
| Stars | 312 | 项目本身有影响力，但候选人蹭 |
| Forks | 47 | |
| 代码语言 | Go (85%) + Java (12%) + Shell (3%) | |

### 项目 2：alex/gorm-plus

| 指标 | 数值 |
|------|------|
| 仓库类型 | 原创 |
| 归属 | 个人 |
| 创建时间 | 2023-08-15 |
| 最后活跃 | 2024-05-02 |
| 总 commit 数 | 48（100% 候选人本人） |
| Stars | 5 |
| Forks | 1 |
| README 有 benchmark？ | ❌ 无任何性能数据 |
| 是否被其他项目引用？ | ❌ 未发现 |

### 项目 3：alex/kafka-connect-custom

| 指标 | 数值 |
|------|------|
| 仓库类型 | **Fork** (`"fork": true`) ⚠️ |
| 上游 | apache/kafka |
| 创建时间 | 2024-06-01 |
| 候选人修改量 | 3 行（README.md） |
| 候选人在 apache/kafka 的贡献 | 0 commits |

### 候选人整体画像（mock-candidate-alex）

| 指标 | 数值 |
|------|------|
| GitHub 账号注册 | 2020-03-15（6 年） |
| 公开仓库数 | 18（原创 4 / Fork 14） |
| Followers | 12 |
| bio | "全栈工程师 | Go/Java | 消息队列 | 分布式系统" |
| company | `@some-mid-company` |
| location | Shanghai |
| 技术聚焦度 | 中（主要在 Go/Java 后端） |

---

## 🔄 M4. 简历说法 vs 实际数据

### 项目 1：fake-tech/openmq-x

**简历原文：**
> "主导 fake-tech openmq-x 下一代消息队列的架构设计与核心开发，支持事务消息、顺序消息、秒级百万 TPS，服务 50+ 企业客户"

**实际情况：**
- 候选人在该项目 commit 占比 **1.07%（2/187）**
- 真实主力是 `zhangwei_tech`（82%）和 `liu_backend`（12%）
- 项目归属 **fake-tech 组织**，候选人只是参与团队成员之一
- "50+ 客户"无公开引用，README 未提及
- "百万 TPS"无 benchmark 代码

**落差判定：** 🔴 严重夸大

### 项目 2：alex/gorm-plus

**简历原文：**
> "独立开源 gorm-plus，通过 SQL 语义分析 + 预编译缓存，相比原生 GORM 性能提升 3 倍"

**实际情况：**
- 确实是候选人独立开发（48 commits 100% 本人）
- **但仓库里没有任何 benchmark 代码或性能数据证明"3倍"说法**
- 5 stars，1 fork，**未被任何生产项目引用**
- 最后更新于 2024-05，**近 2 年未维护**
- 代码量较小（约 1200 行 Go），本质是 GORM 的简单包装

**落差判定：** 🟡 真实存在但"3 倍提升"缺乏证据

### 项目 3：alex/kafka-connect-custom

**简历原文：**
> "独立开发 Kafka Connect 插件，支持 MySQL 实时 CDC 同步到 ES"

**实际情况：**
- `"fork": true` —— 是 apache/kafka 的 fork
- 候选人只修改了 3 行 **README.md**，没有任何代码贡献
- apache/kafka 官方 contributors 列表里无此用户名

**落差判定：** 🔴 严重夸大（本质是 fork 后加 3 行说明）

### 项目 4：RocketMQ Go SDK

**简历原文：**
> "Apache RocketMQ Go SDK 核心贡献者"

**实际情况：**
- 在 apache/rocketmq-clients 和 apache/rocketmq-go 的 contributors 列表里均**未找到该用户名**
- 可能指某个 fork 或私有项目，无法验证

**落差判定：** ⚫ 无法验证（面试时需要让候选人出示具体 PR 链接）

---

## 🚩 M5. 红旗清单

1. **openmq-x "主导"说法与 1% 贡献率严重不符** — 最严重造假信号
2. **kafka-connect 是 fork 仓库冒充原创** — 诚信问题
3. **Apache RocketMQ 贡献者身份无法验证** — 要求候选人面试时当场出示 PR
4. **"3 倍性能"无 benchmark 支持** — 技术声明需要数据
5. **"50+ 企业客户"无公开证据** — 要求举出 2-3 家具体客户
6. **个人仓库中 Fork:原创 = 14:4** — 显示多数是学习/追热点，非原创产出

---

## ✅ M6. 绿旗清单

1. **gorm-plus 确实是独立实现** — 虽然规模小，但代码质量尚可，说明有动手能力
2. **技术栈相对聚焦（Go/Java 后端）** — 不像有些候选人到处追热点
3. **GitHub 账号 6 年历史 + 持续活跃** — 不是临时号
4. **bio 信息完整（含公司/城市）** — 有基本职业信息

---

## ❓ M7. 必问追问题（按工作经历分组 + 优先级）

> 至少 70% 的题目聚焦 **fake-tech 最新工作经历**，因为那里产出了 3 个需要核查的项目。

### 🔥 针对加权最高段（fake-tech，2.3 年）—— 核心战场

#### 🎯 P0（必问，一问就露馅）

**1. [openmq-x 硬数据追问] "git log 显示主要提交者是 zhangwei_tech（82%）和 liu_backend（12%），你在 openmq-x 里具体负责什么模块？能说一个你发的 PR 的设计思路吗？"**
- 判定：答不出具体 PR / 说"一起做的" / "我负责测试" → 🔴 造假实锤

**2. [kafka-connect fork 戳穿] "你的 kafka-connect-custom 仓库是 fork 自 apache/kafka 的，而且只修改了 README.md 的 3 行，这个怎么算'独立开发'？"**
- 判定：承认"只是学习用" → 简历夸大；强行辩解 → 失信

**3. [RocketMQ 贡献者验证] "Apache RocketMQ 的 contributors 列表里没有你，能提供你的 PR 链接或 JIRA ticket 吗？"**
- 判定：拿不出 → ⚫ 立即降级为未验证

**4. [最头疼的问题 ★必问] "你在 fake-tech 这 2 年多，遇到过最头疼的技术问题是什么？怎么定位和解决的？"**
- 判定：能讲出"现象 → 排查过程 → 根因 → 修复 + 预防"完整链路 = 真做过；讲不出 = 🔴 全段经历造假

#### 🎯 P1（重要，判断深度）

**5. [消息队列深度] "你提到 openmq-x 支持事务消息，RocketMQ 和 Kafka 的事务消息实现机制有什么区别？你在 openmq-x 里用的是哪种？"**
- 判定：能讲清 2PC / Half-Message / TransactionCoordinator = 🟢；含糊 = 🟡

**6. [线上事故] "fake-tech 这 2 年你们线上最严重的一次事故是什么？你的角色？事后复盘做了什么？"**
- 判定：有具体指标/事故等级/恢复手段 = 可信；讲不出 = 🔴

**7. [架构决策] "openmq-x 最大的一次架构调整是什么？当时有哪些备选方案你们否决了？为什么？"**
- 判定：能讲权衡 = 🟢；只说"我选了 X" = 🟡

#### 🎯 场景/反思题

**8. [假设题 ★必问] "如果让你在 fake-tech 从零再做一遍 openmq-x，你会改什么技术决策？"**
- 判定：能具体到某个技术决策 + 解释为什么改 = 真材实料；空泛回答 = 🔴 没真做过

---

### 📎 针对次要段（some-mid-company + 早期）—— 简短追问

**9. [跳槽原因] "你为什么从 some-mid-company 离职加入 fake-tech？新公司吸引你的是什么？"**
- 判定：答得流畅 + 有正向理由 = �；支吾或甩锅 = �🟡

**10. [gorm-plus 性能数据] "gorm-plus 你声称 3 倍性能提升，是哪种场景的 benchmark？QPS 从多少到多少？"**
- 判定：能给具体场景和数字 = 可能真做过；笼统 = 🔴 虚假宣传

---

### 🎭 陷阱/反问题（随机插入）

**11. [zhangwei_tech 身份] "zhangwei_tech 是你 fake-tech 的同事还是外部贡献者？他负责 openmq-x 的哪块？"** — 刨根问底
**12. [客户列表] "你说 openmq-x 服务 50+ 客户，能举 3 家具体的吗？你负责对接哪家？"**

---

## 🧠 M8. 技术深度题（按技术栈）

### 消息队列（Kafka / RocketMQ）

1. **基础：** Kafka 的 ISR（In-Sync Replica）机制怎么工作？acks=-1 + min.insync.replicas=2 能否保证不丢？
2. **进阶：** Kafka 的 Exactly-Once 语义怎么实现？事务 producer 和 consumer 分别要做什么？
3. **压力：** 消息积压 1 亿条，怎么快速消费？横向扩 consumer 有什么前提？

### Go 后端

1. **基础：** GMP 模型里 P 的作用？为什么 P 的数量默认等于 GOMAXPROCS？
2. **进阶：** goroutine 泄露最常见的 5 种场景？怎么用 pprof 定位？
3. **压力：** 高并发下 sync.Map 和 sync.RWMutex 的选择？

### ORM / 数据库

1. **基础：** GORM 的 Preload 和 Joins 底层分别生成什么 SQL？什么场景下性能天差地别？
2. **进阶：** 你说的"预编译缓存"在连接池场景下有什么风险？（如 MySQL 的 max_prepared_stmt_count）
3. **压力：** 线上突发慢查询怎么排查？从应用到数据库的完整链路？

### 分布式

1. Raft 的 Leader Election 为什么需要随机超时？
2. 分布式事务的 2PC vs TCC vs Saga 分别适合什么场景？
3. 消息队列的顺序消息和全局有序怎么实现？代价是什么？

---

## 🎭 M9. 陷阱题

1. **"zhangwei_tech 是你同事吗？他在 openmq-x 里是什么角色？你们公司现在还在做这个项目吗？"** — 刨根问底
2. **"gorm-plus 最后一次 commit 是 2024-05，为什么不维护了？你换了技术方向？还是项目失败？"**
3. **"你简历里写 50+ 客户，能举 3 家具体的吗？你负责哪家的对接？那家用了什么技术栈？"**

---

## 🎯 M10. 综合结论 & 录用建议

### 综合评分

- **真实度：** 4/10（4 个项目中 2 🔴 + 1 🟡 + 1 ⚫）
- **技术水平（可验证部分）：** 中级（gorm-plus 显示有基础 Go 能力）
- **简历与实际匹配度：** ≈ 35%

### 录用建议

⚠️ **存疑 / 需二面深挖**

**核心理由：**
1. openmq-x 虚标"主导"角色，硬数据 1% 贡献率直接打脸
2. Kafka Connect fork 冒充原创，诚信有瑕疵
3. 但 gorm-plus 显示有独立动手能力，不是完全空壳
4. 消息队列和 Go 技术栈面试时可能有真实技能，需要现场验证

### 面试策略建议

**建议时长：** 45 分钟

**时间分配：**
- **10 分钟**：P0 的 3 个问题连续追问（openmq-x + kafka-connect + RocketMQ）
  - 如果这 3 个回答全部含糊 → 礼貌结束
  - 如果至少 1 个回答清晰 → 继续
- **15 分钟**：P1 技术深度（消息队列 + Go）
- **15 分钟**：现场 coding（可以是 Go 的 channel 并发模型题，或 SQL 优化题）
- **5 分钟**：反问环节

**重点验证方向：**
1. 消息队列实战经验（不是面经）
2. Go 并发模型理解深度
3. 是否真的独立交付过生产级项目

**快速淘汰信号：**
- 对 openmq-x 里 zhangwei_tech 的角色答不出
- 承认 kafka-connect 只是 fork 学习用
- 讲不出 gorm-plus 的 benchmark 数据

---

## 📎 附录：核查原始数据

<details>
<summary>（虚构数据示例，仅供参考）</summary>

### openmq-x contributors
```
Total contributions: 187
  zhangwei_tech                      153 (81.8%)
  liu_backend                         23 (12.3%)
  chen_devops                          7 ( 3.7%)
  mock-candidate-alex                  2 ( 1.1%)
  dependabot[bot]                      2 ( 1.1%)
```

### openmq-x 最近 20 条 commit
```
zhangwei_tech | 2025-11-20 | feat: 事务消息二阶段提交重构
zhangwei_tech | 2025-11-15 | fix: ISR 同步逻辑死锁
liu_backend   | 2025-11-10 | refactor: consumer 组 rebalance 优化
...
mock-candidate-alex | 2024-03-10 | docs: fix typo in README
mock-candidate-alex | 2024-03-10 | Initial commit
```

### mock-candidate-alex 用户信息
```json
{
  "login": "mock-candidate-alex",
  "bio": "全栈工程师 | Go/Java | 消息队列 | 分布式系统",
  "company": "@some-mid-company",
  "location": "Shanghai",
  "public_repos": 18,
  "followers": 12,
  "created_at": "2020-03-15"
}
```

</details>

---

**⚠️ 免责声明：**

1. **本报告完全为虚构数据**，用于演示 `interview-audit-skill` 的工作流程和输出格式
2. 所有姓名、账号、公司、项目名均为编造，与任何真实人员无关
3. 真实使用时，请基于候选人本人简历和公开的 GitHub 账号生成报告
4. 本 skill 的判定仅为面试辅助，不构成最终用人决策依据
