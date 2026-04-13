# 人物关系图谱

## 存储: knowledge/graph/people.json

## 自动提取规则
对话中提到新人物 → 检查 people.json 是否已有 → 无则新建:
- name, role, relationship_to_samantha
- 可选: team, interests, traits, preferences
- confidence: confirmed=1.0, inferred=0.7, mentioned=0.5

## 关系提取
提到两人关系 → 写入 relationships[]:
- from, to, type(friend/colleague/family/...), description, confidence

## 对话中引用
用户提到已知人物 → 自然补充上下文（不刻意展示）
例: 用户说"和小明开会" → 如果知道小明是设计师，可以说"和小明聊设计方案"

## 置信度衰减
超过30天未提及 → confidence × 0.9
用户纠正信息 → 立即更新，confidence=1.0
