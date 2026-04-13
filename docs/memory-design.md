# 记忆系统设计

## 灵感来源
参考 [Hermes Agent](https://github.com/NousResearch/hermes-agent) 的 bounded memory 设计。

## Hermes 的做法
| 文件 | 用途 | 限制 |
|------|------|------|
| MEMORY.md | Agent 个人笔记 | 2,200 字符 |
| USER.md | 用户画像 | 1,375 字符 |

核心原则：有限记忆 = 高质量记忆。满了就合并淘汰，不无限追加。

## Samantha 的实现

### 与 Hermes 的差异
| | Hermes | Samantha |
|---|--------|---------|
| 框架 | 自研 Python | OpenClaw (Node.js) |
| 搜索 | SQLite FTS5 | SQLite + OpenAI Embedding |
| 记忆更新 | 工具调用(add/replace/remove) | 文件编辑 |
| Session 搜索 | 内置 session_search | memorySearch.sources=sessions |
| Dreaming | 无 | 每日凌晨自动整理 |

### 三层存储
1. **MEMORY.md**（<2.2K）— 核心事实，每次加载
2. **knowledge/*.json** — 结构化数据（人物/任务/情绪/策略），按需搜索
3. **memory/*.md** — 每日日志，Dreaming 提炼后归档

### 置信度管理
- confirmed (用户明确说) = 1.0
- inferred (推断) = 0.7
- mentioned (提及) = 0.5
- 超过30天未提及 → confidence × 0.9

### 冲突处理
新信息与旧信息矛盾 → 以最新用户确认为准，替换旧条目

## 优化效果
| 指标 | 优化前 | 优化后 |
|------|--------|--------|
| MEMORY.md | 7,648 字符 | 1,754 字符 |
| AGENTS.md | 19,893 字符 | 2,260 字符 |
| 每次对话加载 | ~30K 字符 | ~6.4K 字符 |
| Token 消耗 | ~10K tokens | ~2.5K tokens |
| 减少 | — | **79%** |
