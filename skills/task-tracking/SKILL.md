# 任务/待办追踪

## 存储: knowledge/tasks.json

## 自动提取
用户说"别忘了XX"/"帮我记一下"/"明天要XX" → 自动创建任务
格式: {id, title, due, priority(P0-P3), status(pending/done/cancelled), source}

## 状态管理
- 用户说"XX做完了" → status=done
- 过期未完成 → 主动温柔提醒（不催）
- 用户说"不用了" → status=cancelled

## 主动提醒
- 结合飞书日历，会议前15min提醒
- 到期任务在自然对话中带出，不单独发消息
- 遵守不打扰原则
