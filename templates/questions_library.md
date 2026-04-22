# 技术追问题库

> 按技术栈分类的"一问就看出深浅"的题目。AI 在生成 M7/M8 模块时参考本库，但**必须结合候选人实际项目定制**，不要照搬。

---

## 🔧 通用陷阱题（任何项目都可以问）

1. **"git log 里主要提交者是 XXX，你具体写了哪部分？能说一个你发的 PR / 解决过的 bug 吗？"** — 最犀利的一个问题
2. **"这个项目最后 commit 在 {date}，现在为什么停更？线上还在用吗？"**
3. **"你在简历里写'优化了 XX 效率'，能具体说优化前后的数据吗？比如 QPS 从多少到多少？"**
4. **"你说'主导架构设计'，当时做这个架构时，有哪些备选方案你们否决了？为什么？"**
5. **"如果让你从头再做一遍这个项目，你会改什么？"** — 真做过的人立刻能答
6. **"项目上线后遇到的最严重的线上事故是什么？怎么定位和恢复的？"**

---

## 🗄️ 数据库 / 存储

### MySQL / 关系型

- MySQL 的 MVCC 在 RR 隔离级别下怎么工作？为什么 RR 也可能幻读？
- 索引下推（ICP）和普通索引扫描的区别？
- 主从延迟怎么排查？GTID 和 binlog position 的优劣？
- 线上大表加字段怎么做？pt-osc / gh-ost 你用过哪个？
- explain 里的 Using filesort 和 Using temporary 分别触发什么条件？

### Elasticsearch / Lucene

- ES 主副分片同步走的是哪个 `TransportReplicationAction`？全过程怎么走？
- 倒排索引和 BKD-Tree 在 ES 里分别用在什么场景？
- `refresh_interval` 和 `flush` 的区别？改成 30s 对写入性能提升多少？
- 线上 heap 爆了怎么定位？fielddata / segment memory / request 谁吃的？
- 深分页为什么不能用 from+size？search_after 和 scroll 区别？
- ES 7 → 8 的 breaking change 你遇到过哪些？type 取消后怎么做兼容？

### Cassandra

- LWT 的开销大在哪？为什么强一致写要走 Paxos 四阶段？
- compaction 策略 STCS / LCS / TWCS 分别适合什么场景？
- 一致性级别 QUORUM 读写怎么保证最终一致？
- tombstone 过多会怎样？怎么清理？

### Redis

- Redis 主从复制的全量同步和部分同步分别在什么时候触发？
- 缓存击穿/穿透/雪崩的区别和各自的解法？
- Redis Cluster 下怎么做批量操作？MGET 能跨 slot 吗？
- Redis 6 的多线程模型是什么？和单线程有冲突吗？

### 分布式一致性

- Raft 的 Leader 选举为什么需要随机超时？
- ZAB 和 Raft 的区别是什么？
- 两阶段提交的缺陷是什么？TCC 如何补救？
- 分布式锁：基于 Redis 的 Redlock 有争议，具体争议是什么？

---

## 🌐 后端语言

### Go

- GMP 模型里 P 的作用是什么？为什么数量等于 GOMAXPROCS？
- goroutine 泄露最常见的 5 种场景？
- channel 关闭后再 send 会怎样？再 recv 呢？
- sync.Map 和 map + sync.RWMutex 的选择？
- context 取消传播机制是什么？你用过 context.WithValue 做什么？
- pprof 怎么排查 CPU / 内存飙升？

### Java

- JVM 内存分代和 G1/ZGC 回收器的选择？
- ConcurrentHashMap 1.7 到 1.8 的结构变化？
- Spring Bean 生命周期的 9 个关键步骤？
- Netty 的 Reactor 模式和 boss/worker 线程的分工？
- 为什么说 synchronized 在 JDK 6 之后"不慢"？

### Python

- GIL 对多线程的真实影响是什么？什么场景下用多线程有意义？
- asyncio 的事件循环怎么跑协程？
- metaclass 你用过吗？什么场景？
- descriptors 和 property 的关系？

---

## 📨 消息队列

### Kafka

- Kafka 分区如何保证消息顺序？跨分区呢？
- ISR 机制怎么工作？min.insync.replicas 设成多少？
- acks=-1 和 acks=1 的性能差距？
- Exactly-Once 怎么实现？事务 producer 和 consumer 分别做了什么？
- 消息积压了怎么快速消费？

### RabbitMQ

- 三种交换机（direct/topic/fanout）的使用场景？
- 消息不丢三保证（生产者/Broker/消费者）？
- 死信队列典型用法？

---

## 🔐 安全 / 渗透

- XSS 反射型 / 存储型 / DOM 型的区别和防护？
- CSRF 防护最可靠的手段？SameSite Cookie 够吗？
- SQL 注入的预编译为什么有效？存储过程会被绕过吗？
- JWT 的安全隐患有哪些？你会用 JWT 存什么不存什么？
- HTTPS 握手中最慢的是哪一步？0-RTT 的风险？

---

## 🎨 前端

### React

- Fiber 架构解决了什么问题？什么是中断渲染？
- useEffect 的依赖数组为空 vs 不写 vs 传空数组，三者区别？
- Hooks 为什么不能在条件语句里用？
- React Server Components 和传统 SSR 的区别？

### Vue

- Vue 2 的响应式系统为什么无法监听数组下标？Vue 3 怎么解决？
- diff 算法双端比较具体怎么比？
- computed 和 watch 的根本区别？

### 工程化

- Vite 的冷启动为什么比 Webpack 快？背后是什么技术？
- Tree Shaking 生效需要什么前提？为什么 require 不行？
- 为什么 esbuild 比 babel 快 10-100 倍？

---

## ☁️ 云原生 / 基础架构

### Kubernetes

- Pod 从 pending 到 running 经过哪些组件？
- HPA 怎么基于自定义指标扩缩容？metrics-server 和 custom metrics 区别？
- CNI 里 Calico 和 Flannel 的选择？
- Service 的 ClusterIP / NodePort / LoadBalancer 分别怎么实现？

### Docker

- Docker 的分层文件系统 overlay2 是怎么工作的？
- docker exec 和 docker attach 的区别？
- 为什么一般推荐多阶段构建（multi-stage build）？

### Linux

- 一次 TCP 三次握手中 accept 队列满了会发生什么？
- epoll 的 LT 和 ET 模式区别？为什么 nginx 用 ET？
- fork + exec 的写时复制（COW）机制？
- 怎么定位高 CPU 飙升？top → pidstat → perf → 火焰图 流程？

---

## 🤖 AI / LLM 相关（2025-2026 年常见）

- RAG 的核心瓶颈是什么？你怎么优化召回率？
- LLM 的上下文窗口变大之后，为什么长文档效果还是差？
- Embedding 模型的选择标准（语义 vs 检索）？
- Agent 工作流里的错误恢复怎么设计？
- 你自己做的 Skill / Plugin，**核心能力是你写的还是 LLM 给的？** ⬅️ 识破"AI 壳"项目神器
- Prompt Engineering 和 Fine-tuning 的选型依据？
- 给向量数据库选型（Milvus/Weaviate/Qdrant/pgvector）的依据？

---

## 💼 软实力陷阱（判断候选人成色）

- **"说一个你认为你解决得最漂亮的技术问题，越细节越好"**
  — 答不出细节就是水，能答出定位过程 + 方案权衡 + 线上验证就是真材实料
  
- **"你现在最不喜欢用的技术是什么？为什么？"**
  — 没有思考过技术选型的人答不上来

- **"你最近一次学新技术是什么时候？学的什么？怎么学的？"**
  — 验证持续学习能力

- **"你看过哪些技术书 / 源码 / 论文？具体说一个让你受益最大的"**
  — 水货会报一堆书名但说不出内容

- **"如果我给你一个反直觉的技术方案，你怎么评估接受还是反对？"**
  — 看有没有独立思考

---

## 📋 结构化面试建议的组合方式

AI 在生成 M7 + M8 时，推荐组合：

```
P0 层（必问）：
- 2 个陷阱题（用硬数据戳穿）
- 1 个项目细节题（验证做过）

P1 层（重要）：
- 2-3 个技术深度题（覆盖核心技术栈）
- 1 个软实力陷阱题

P2 层（加分）：
- 1-2 个场景/设计题
- 1 个反向思维题
```

一场 45 分钟面试，正常问 **6-8 题** 就够，不用全问。
