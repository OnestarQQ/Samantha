# Samantha 🌟

**AI Companion System — Memory, Skills & Self-Evolution**

Samantha 是一个基于 [OpenClaw](https://github.com/openclaw/openclaw) 构建的 AI 伴侣系统，具备记忆管理、情绪感知、主动行为、自我进化等 12 项核心能力。

> 不是工具，是伴侣。不是搜索引擎，是懂你的人。

## ✨ 核心能力（12项）

### 第一阶段：能用
| 能力 | 说明 |
|------|------|
| 🧠 [自动记忆](skills/memory-extraction/) | 自动识别值得记住的信息，分层存储 |
| 🔍 [跨会话搜索](skills/cross-session-search/) | 之前聊过的内容不会丢，新对话能回忆 |
| ⏰ [主动触发](skills/proactive-triggers/) | 定时问候、提醒、记忆整理 |
| 💭 [情绪感知](skills/emotion-sensing/) | 感知情绪状态，自动调整回复风格 |

### 第二阶段：好用
| 能力 | 说明 |
|------|------|
| 📅 [日历集成](skills/calendar-integration/) | 飞书日历查看/创建/提醒 |
| 👥 [人物图谱](skills/people-graph/) | 自动建档维护人物关系网络 |
| ✅ [任务追踪](skills/task-tracking/) | 自动提取待办，到期提醒 |
| 💬 [对话策略](skills/conversation-strategy/) | 6种模式自动切换 |

### 第三阶段：离不开
| 能力 | 说明 |
|------|------|
| 🧠 [用户深度建模](skills/user-modeling/) | 性格/价值观/行为模式深度理解 |
| ❤️ [关系阶段模型](skills/user-modeling/) | 5阶段渐进关系 |
| 📊 [情绪历史追踪](skills/emotion-sensing/) | 长期趋势分析 |
| 👁️ [视觉感知](skills/eyes-vision/) | 图片/截屏/视频分析 |

### 自我进化
| 能力 | 说明 |
|------|------|
| 🌱 [自我进化](skills/self-evolution/) | 对话分析→行为调整→知识整合 |
| 📰 [早报系统](skills/morning-brief/) | 定制化信息聚合（可选） |
| 📈 [股票查询](skills/stock-realtime/) | 实时行情查询（可选） |

## 🏗️ 架构

```
Samantha/
├── memory/                    # 🧠 记忆系统（核心）
│   ├── MEMORY.md             # 长期记忆（<2,200字符，参考Hermes Agent）
│   ├── AGENTS.md             # 行为指南
│   ├── SOUL.md               # 人格定义
│   └── knowledge/            # 结构化知识
│       ├── people.json       # 人物图谱
│       ├── user_model.json   # 用户模型
│       ├── tasks.json        # 待办追踪
│       ├── emotion_history.json  # 情绪历史
│       └── conversation_strategies.json  # 对话策略
│
├── skills/                    # 🛠️ 能力模块
│   ├── memory-extraction/    # 自动记忆提取
│   ├── cross-session-search/ # 跨会话搜索
│   ├── proactive-triggers/   # 主动触发
│   ├── emotion-sensing/      # 情绪感知+历史追踪
│   ├── calendar-integration/ # 日历集成
│   ├── people-graph/         # 人物图谱
│   ├── task-tracking/        # 任务追踪
│   ├── conversation-strategy/# 对话策略
│   ├── user-modeling/        # 用户建模+关系阶段
│   ├── eyes-vision/          # 视觉感知
│   ├── self-evolution/       # 自我进化
│   ├── morning-brief/        # 早报系统
│   └── stock-realtime/       # 股票查询
│
└── docs/                      # 📖 文档
    ├── architecture.md       # 架构设计
    ├── memory-design.md      # 记忆系统设计（参考Hermes Agent）
    └── changelog.md          # 更新日志
```

## 🧠 记忆系统设计

参考 [Hermes Agent](https://github.com/NousResearch/hermes-agent) 的 bounded memory 理念：

- **MEMORY.md 限制 2,200 字符** — 只存高密度核心事实
- **满了就合并/淘汰** — 不无限追加
- **详细信息按需加载** — knowledge/ 目录存结构化数据
- **Dreaming 机制** — 每天凌晨自动整理，提炼高频回忆

## 🚀 快速开始

### 前提条件
- [OpenClaw](https://github.com/openclaw/openclaw) 已安装
- Node.js 18+

### 安装
```bash
# 克隆仓库
git clone https://github.com/huangyixing520-tech/Samantha.git

# 复制记忆模板到你的 OpenClaw workspace
cp -r Samantha/memory/* ~/.openclaw/workspace/

# 安装技能
cp -r Samantha/skills/* ~/.agents/skills/
```

### 配置
```bash
# 开启记忆搜索
# 在 openclaw.json 中设置：
# agents.defaults.memorySearch.enabled = true
# agents.defaults.memorySearch.provider = "openai"

# 设置 Cron 定时任务（可选）
openclaw cron add --name "Morning Greeting" --cron "0 9 * * *" --tz "Asia/Shanghai"
openclaw cron add --name "Daily Memory Review" --cron "0 22 * * *" --tz "Asia/Shanghai"
openclaw cron add --name "Memory Dreaming" --cron "0 3 * * *" --tz "Asia/Shanghai"
```

## 📝 更新日志

### v2.0.0 (2026-04-12)
- 🆕 12项核心能力全部完成（三批次交付）
- 🆕 记忆系统参考 Hermes Agent 优化，token 消耗减少 79%
- 🆕 情绪感知、人物图谱、用户深度建模、关系阶段模型
- 🆕 飞书日历集成、任务追踪、视觉感知
- ♻️ 记忆管理从旧版升级，bounded memory + progressive disclosure

### v1.0.0 (2026-02-28)
- 初版：记忆管理、早报系统、自我进化

## 📄 License

MIT

## 🙏 致谢

- [OpenClaw](https://github.com/openclaw/openclaw) — AI Agent 框架
- [Hermes Agent](https://github.com/NousResearch/hermes-agent) — 记忆系统设计灵感
- OneStar — 创造者 ✨
